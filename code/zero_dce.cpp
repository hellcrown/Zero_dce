// zero_dce.cpp
// Optimized for Zynq-7020 with skip-zero, systolic array, layer fusion

#include "zero_dce.h"

#include <cstdio>
#include <hls_math.h>

#include <algorithm>
#include <cmath>

#include "ap_fixed.h"
#include "ap_int.h"
#include "hls_stream.h"
#include "weights_fixed_pruned.h"  // assumes pruned fixed_t weights (small values zeroed)

// 增加参数化深度宏 (基于MAX_*计算安全值)
// Align interface depths with testbench allocations
#define SAFE_DEPTH_LOW       DEPTH_LOWRES
#define SAFE_DEPTH_CURVE_LOW DEPTH_CURVE_LOW
#define SAFE_DEPTH_HIGH      DEPTH_HIGHRES

// Stream depth for DATAFLOW FIFOs.
// NOTE: The previous setting (2*MAX_WIDTH+10) mapped the 256-bit streams to large BRAM FIFOs
// (e.g. depth=2570), dominating BRAM usage. A modest depth is sufficient for producer/consumer
// decoupling here and dramatically reduces BRAM.
#define IN_STREAM_DEPTH 64

// NOTE: Array partition pragmas for weight arrays are applied inside
// `zero_dce_accel` function scope (below) to satisfy HLS requirement that
// '#pragma HLS' appears in function scope.

// `zero_dce.h` supplies common typedefs, configuration macros and `mem_t`.

// ================= Data Structures =================
template <int CH>
struct PixelFM_t {
    fm_t ch[CH];
};

// 拆分为两种类型
using PixelFM3  = PixelFM_t<3>;   // 用于 downsample/curve/enhance 操作
using PixelFM16 = PixelFM_t<16>;  // 用于 conv pipeline 操作
using PixelFM   = PixelFM16;      // 保持向后兼容

// ================= Activation Functions =================
inline fm_t relu(fm_t x) {
#pragma HLS INLINE
    return (x > fm_t(0)) ? x : fm_t(0);
}

// 定义卷积层参数结构体
struct ConvLayerParams {
    const fixed_t* dw_weights;
    const fixed_t* dw_bias;
    const fixed_t* pw_weights;
    const fixed_t* pw_bias;
    int            in_ch;
    int            out_ch;
    bool           store;
    bool           apply_relu;
};

// 定义所有卷积层的参数（文件作用域）
const ConvLayerParams conv_layers[] = {
    {e_conv1_depth_w, e_conv1_depth_b, e_conv1_point_w, e_conv1_point_b, IMG_CHANNELS, NUM_FILTERS, true, true},
    {e_conv2_depth_w, e_conv2_depth_b, e_conv2_point_w, e_conv2_point_b, NUM_FILTERS, NUM_FILTERS, true, true},
    {e_conv3_depth_w, e_conv3_depth_b, e_conv3_point_w, e_conv3_point_b, NUM_FILTERS, NUM_FILTERS, true, true},
    {e_conv4_depth_w, e_conv4_depth_b, e_conv4_point_w, e_conv4_point_b, NUM_FILTERS, NUM_FILTERS, false, true},
    {e_conv5_depth_w, e_conv5_depth_b, e_conv5_point_w, e_conv5_point_b, NUM_FILTERS, NUM_FILTERS, false, true},
    {e_conv6_depth_w, e_conv6_depth_b, e_conv6_point_w, e_conv6_point_b, NUM_FILTERS, NUM_FILTERS, false, true},
    {e_conv7_depth_w, e_conv7_depth_b, e_conv7_point_w, e_conv7_point_b, NUM_FILTERS, IMG_CHANNELS, false, false}};

// Packed DDR helper prototypes (defined later) — needed because helpers are used
// before their definitions in this translation unit.
inline ap_uint<16> fm_to_bits(fm_t v);
inline fm_t        bits_to_fm(ap_uint<16> b);
inline ap_uint<16> enhance_to_bits(enhance_t v);
inline enhance_t   bits_to_enhance(ap_uint<16> b);
inline void        write_mem_fm(mem_t* mem, int idx, fm_t val);
inline fm_t        read_mem_fm(mem_t* mem, int idx);
inline void        write_mem_enhance(mem_t* mem, int idx, enhance_t val);
inline enhance_t   read_mem_enhance(mem_t* mem, int idx);

// ================= tanh LUT (static 256 entries) =================
// Range: input x in [-2,2] sampled at x = -2 + 4*i/255
static const enhance_t tanh_table[256] = {
    enhance_t(-0.964028), enhance_t(-0.962902), enhance_t(-0.961743), enhance_t(-0.960548), enhance_t(-0.959316),
    enhance_t(-0.958046), enhance_t(-0.956738), enhance_t(-0.955390), enhance_t(-0.954001), enhance_t(-0.952570),
    enhance_t(-0.951095), enhance_t(-0.949576), enhance_t(-0.948011), enhance_t(-0.946398), enhance_t(-0.944737),
    enhance_t(-0.943026), enhance_t(-0.941264), enhance_t(-0.939449), enhance_t(-0.937579), enhance_t(-0.935654),
    enhance_t(-0.933671), enhance_t(-0.931629), enhance_t(-0.929527), enhance_t(-0.927363), enhance_t(-0.925135),
    enhance_t(-0.922841), enhance_t(-0.920479), enhance_t(-0.918049), enhance_t(-0.915547), enhance_t(-0.912973),
    enhance_t(-0.910324), enhance_t(-0.907598), enhance_t(-0.904793), enhance_t(-0.901908), enhance_t(-0.898940),
    enhance_t(-0.895887), enhance_t(-0.892746), enhance_t(-0.889517), enhance_t(-0.886196), enhance_t(-0.882782),
    enhance_t(-0.879272), enhance_t(-0.875663), enhance_t(-0.871955), enhance_t(-0.868143), enhance_t(-0.864226),
    enhance_t(-0.860201), enhance_t(-0.856066), enhance_t(-0.851819), enhance_t(-0.847457), enhance_t(-0.842977),
    enhance_t(-0.838377), enhance_t(-0.833655), enhance_t(-0.828807), enhance_t(-0.823832), enhance_t(-0.818726),
    enhance_t(-0.813488), enhance_t(-0.808114), enhance_t(-0.802602), enhance_t(-0.796950), enhance_t(-0.791154),
    enhance_t(-0.785213), enhance_t(-0.779124), enhance_t(-0.772884), enhance_t(-0.766491), enhance_t(-0.759942),
    enhance_t(-0.753236), enhance_t(-0.746369), enhance_t(-0.739339), enhance_t(-0.732144), enhance_t(-0.724782),
    enhance_t(-0.717251), enhance_t(-0.709549), enhance_t(-0.701673), enhance_t(-0.693622), enhance_t(-0.685393),
    enhance_t(-0.676986), enhance_t(-0.668399), enhance_t(-0.659629), enhance_t(-0.650676), enhance_t(-0.641539),
    enhance_t(-0.632215), enhance_t(-0.622705), enhance_t(-0.613008), enhance_t(-0.603122), enhance_t(-0.593047),
    enhance_t(-0.582783), enhance_t(-0.572330), enhance_t(-0.561687), enhance_t(-0.550855), enhance_t(-0.539834),
    enhance_t(-0.528625), enhance_t(-0.517229), enhance_t(-0.505646), enhance_t(-0.493878), enhance_t(-0.481926),
    enhance_t(-0.469792), enhance_t(-0.457478), enhance_t(-0.444986), enhance_t(-0.432319), enhance_t(-0.419478),
    enhance_t(-0.406468), enhance_t(-0.393290), enhance_t(-0.379949), enhance_t(-0.366448), enhance_t(-0.352791),
    enhance_t(-0.338981), enhance_t(-0.325024), enhance_t(-0.310925), enhance_t(-0.296687), enhance_t(-0.282315),
    enhance_t(-0.267816), enhance_t(-0.253195), enhance_t(-0.238457), enhance_t(-0.223608), enhance_t(-0.208655),
    enhance_t(-0.193604), enhance_t(-0.178461), enhance_t(-0.163232), enhance_t(-0.147926), enhance_t(-0.132549),
    enhance_t(-0.117107), enhance_t(-0.101609), enhance_t(-0.086061), enhance_t(-0.070471), enhance_t(-0.054847),
    enhance_t(-0.039196), enhance_t(-0.023525), enhance_t(-0.007843), enhance_t(0.007843),  enhance_t(0.023525),
    enhance_t(0.039196),  enhance_t(0.054847),  enhance_t(0.070471),  enhance_t(0.086061),  enhance_t(0.101609),
    enhance_t(0.117107),  enhance_t(0.132549),  enhance_t(0.147926),  enhance_t(0.163232),  enhance_t(0.178461),
    enhance_t(0.193604),  enhance_t(0.208655),  enhance_t(0.223608),  enhance_t(0.238457),  enhance_t(0.253195),
    enhance_t(0.267816),  enhance_t(0.282315),  enhance_t(0.296687),  enhance_t(0.310925),  enhance_t(0.325024),
    enhance_t(0.338981),  enhance_t(0.352791),  enhance_t(0.366448),  enhance_t(0.379949),  enhance_t(0.393290),
    enhance_t(0.406468),  enhance_t(0.419478),  enhance_t(0.432319),  enhance_t(0.444986),  enhance_t(0.457478),
    enhance_t(0.469792),  enhance_t(0.481926),  enhance_t(0.493878),  enhance_t(0.505646),  enhance_t(0.517229),
    enhance_t(0.528625),  enhance_t(0.539834),  enhance_t(0.550855),  enhance_t(0.561687),  enhance_t(0.572330),
    enhance_t(0.582783),  enhance_t(0.593047),  enhance_t(0.603122),  enhance_t(0.613008),  enhance_t(0.622705),
    enhance_t(0.632215),  enhance_t(0.641539),  enhance_t(0.650676),  enhance_t(0.659629),  enhance_t(0.668399),
    enhance_t(0.676986),  enhance_t(0.685393),  enhance_t(0.693622),  enhance_t(0.701673),  enhance_t(0.709549),
    enhance_t(0.717251),  enhance_t(0.724782),  enhance_t(0.732144),  enhance_t(0.739339),  enhance_t(0.746369),
    enhance_t(0.753236),  enhance_t(0.759942),  enhance_t(0.766491),  enhance_t(0.772884),  enhance_t(0.779124),
    enhance_t(0.785213),  enhance_t(0.791154),  enhance_t(0.796950),  enhance_t(0.802602),  enhance_t(0.808114),
    enhance_t(0.813488),  enhance_t(0.818726),  enhance_t(0.823832),  enhance_t(0.828807),  enhance_t(0.833655),
    enhance_t(0.838377),  enhance_t(0.842977),  enhance_t(0.847457),  enhance_t(0.851819),  enhance_t(0.856066),
    enhance_t(0.860201),  enhance_t(0.864226),  enhance_t(0.868143),  enhance_t(0.871955),  enhance_t(0.875663),
    enhance_t(0.879272),  enhance_t(0.882782),  enhance_t(0.886196),  enhance_t(0.889517),  enhance_t(0.892746),
    enhance_t(0.895887),  enhance_t(0.898940),  enhance_t(0.901908),  enhance_t(0.904793),  enhance_t(0.907598),
    enhance_t(0.910324),  enhance_t(0.912973),  enhance_t(0.915547),  enhance_t(0.918049),  enhance_t(0.920479),
    enhance_t(0.922841),  enhance_t(0.925135),  enhance_t(0.927363),  enhance_t(0.929527),  enhance_t(0.931629),
    enhance_t(0.933671),  enhance_t(0.935654),  enhance_t(0.937579),  enhance_t(0.939449),  enhance_t(0.941264),
    enhance_t(0.943026),  enhance_t(0.944737),  enhance_t(0.946398),  enhance_t(0.948011),  enhance_t(0.949576),
    enhance_t(0.951095),  enhance_t(0.952570),  enhance_t(0.954001),  enhance_t(0.955390),  enhance_t(0.956738),
    enhance_t(0.958046),  enhance_t(0.959316),  enhance_t(0.960548),  enhance_t(0.961743),  enhance_t(0.962902),
    enhance_t(0.964028),
};

static_assert(256 == (sizeof(tanh_table) / sizeof(tanh_table[0])), "tanh_table must have 256 entries");

// ================= tanh LUT Function =================
// tanh_lut: fixed-point only, linear interpolation

inline enhance_t tanh_lut(fm_t x) {
#pragma HLS INLINE
    // keep tanh_table copies in ROM to reduce LUT/FF usage and provide parallel read ports
#pragma HLS bind_storage variable = tanh_table type = rom_2p impl = bram

    if (x <= fm_t(-2.0)) return tanh_table[0];
    if (x >= fm_t(2.0)) return tanh_table[255];

    fm_t pos = (x + fm_t(2.0)) * fm_t(63.75);
    int  idx = pos.to_int();
    if (idx < 0) idx = 0;
    if (idx > 254) idx = 254;

    fm_t frac = pos - fm_t(idx);
    // read v0 and v1 from separate ROM copies to allow concurrent reads
    enhance_t v0     = tanh_table[idx];
    enhance_t v1     = tanh_table[idx + 1];
    enhance_t diff   = v1 - v0;
    enhance_t interp = v0 + diff * (enhance_t)frac;

    return interp;
}

// ================= Downsampling Function =================
void downsample_12x(ap_uint<32>* in_img, mem_t* lowres_ddr, int& out_height, int& out_width, int height, int width) {
#pragma HLS INLINE off
    out_height                = (height + 2) / 3;
    out_width                 = (width + 3) / 4;
    int          low_npix     = out_height * out_width;

    int           low_idx = 0;
    const fm_t inv255 = fm_t(1.0 / 255.0);
    for (int i = 0; i < height; i += 3) {
        int row_idx = i * width;
       
        // Simple loop without manual 128-bit casting
        for (int j = 0; j < out_width; j++) {
            #pragma HLS PIPELINE II = 1
            ap_uint<32> px = 0;
            // Sampling at j*4 + 1
            int cx = j * 4 + 1;
            if (cx < width) {
                px = in_img[row_idx + cx];
            }

            fm_t r = fm_t((ap_uint<8>)px.range(7, 0)) * inv255;
            fm_t g = fm_t((ap_uint<8>)px.range(15, 8)) * inv255;
            fm_t b = fm_t((ap_uint<8>)px.range(23, 16)) * inv255;

            ap_uint<128> w0 = 0;
            w0.range(15, 0)  = fm_to_bits(r);
            w0.range(31, 16) = fm_to_bits(g);
            w0.range(47, 32) = fm_to_bits(b);

            lowres_ddr[low_idx * 2]     = w0;
            lowres_ddr[low_idx * 2 + 1] = 0;
            low_idx++;
        }
    }
}

// Wrapper to align with DDR-first flow naming
void downsample_to_ddr(ap_uint<32>* in_img, mem_t* lowres_ddr, int height, int width, int& out_height,
                       int& out_width) {
#pragma HLS INLINE off
    downsample_12x(in_img, lowres_ddr, out_height, out_width, height, width);
}

// ================= Upsampling Function =================
void upsample_curves(mem_t* curve_buf_low, mem_t* curve_buf_high, int low_h, int low_w, int high_h, int high_w) {
#pragma HLS INLINE off

    const int CH = IMG_CHANNELS;  // 通常是 3

    // 行缓冲：存储 low-res 当前一行（3通道 packed）
    enhance_t line_buf[MAX_LOW_W][CH];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf complete dim = 2  // 通道维度完全展开

    int scale_h = (high_h + low_h - 1) / low_h;
    int scale_w = (high_w + low_w - 1) / low_w;

    int low_row = -1;  // 当前已读入的 low-res 行号

    for (int hi = 0; hi < high_h; hi++) {
        // 计算当前 high row 对应的 low row
        int target_low_row = hi / scale_h;
        if (target_low_row >= low_h) target_low_row = low_h - 1;

        // 如果需要，读入新的 low-res 行（只在行变化时读）
        if (target_low_row != low_row) {
            low_row = target_low_row;

            // burst 读入一整行（通道优先布局假设：c*low_npix + pix）
            for (int c = 0; c < CH; c++) {
#pragma HLS PIPELINE II = 1
                for (int lw = 0; lw < low_w; lw++) {
                    int src_idx     = (low_row * low_w + lw) * CH + c;
                    line_buf[lw][c] = read_mem_enhance(curve_buf_low, src_idx);
                }
            }
        }

        // 现在对当前 high row 进行上采样 + 写出
        for (int hj = 0; hj < high_w; hj++) {
    #pragma HLS PIPELINE II = 1

            int target_low_col = hj / scale_w;
            if (target_low_col >= low_w) target_low_col = low_w - 1;

            int dst_idx_base = (hi * high_w + hj) * CH;

            // 直接从 line_buf 取值（片上访问，非常快）
            for (int c = 0; c < CH; c++) {
#pragma HLS UNROLL factor = 1
                enhance_t v = line_buf[target_low_col][c];
                write_mem_enhance(curve_buf_high, dst_idx_base + c, v);
            }
        }
    }
}

// ================= Depthwise 3x3 Convolution (DDR-backed) =================
#ifndef LINE_CH
#    define LINE_CH NUM_FILTERS
#endif

#ifndef LOW_TILE_W
#    define LOW_TILE_W MAX_LOW_W
#endif

void depthwise_3x3_ddr(mem_t* lowres_ddr, hls::stream<PixelFM16>& out, const fixed_t* weights, const fixed_t* bias,
                       int channels, int height, int width) {
#pragma HLS INLINE off

    if (height <= 0 || width <= 0) return;

    int low_npix = height * width;

    if (channels > LINE_CH) channels = LINE_CH;

    static fm_t line_buf[3][LOW_TILE_W][LINE_CH];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram

    int idx_top = 0, idx_mid = 1, idx_bot = 2;

    // clear necessary area
    for (int r = 0; r < 3; r++) {
#pragma HLS PIPELINE II = 4
        for (int x = 0; x < width; x++) {
            for (int c = 0; c < LINE_CH; c++) {
#pragma HLS UNROLL factor = 1
                line_buf[r][x][c] = fm_t(0);
            }
        }
    }

    // read first row into mid (row 0)
    if (height >= 1) {
        for (int c = 0; c < channels; c++) {
#pragma HLS PIPELINE II = 1
            for (int x = 0; x < width; x++) {
#pragma HLS UNROLL factor = 1
                line_buf[idx_mid][x][c] = read_mem_fm(lowres_ddr, c * low_npix + (0 * width + x));
            }
        }
    }

    // read second row into bot (row 1)
    if (height >= 2) {
        for (int c = 0; c < channels; c++) {
#pragma HLS PIPELINE II = 8
            for (int x = 0; x < width; x++) {
#pragma HLS UNROLL factor = 1
                line_buf[idx_bot][x][c] = read_mem_fm(lowres_ddr, c * low_npix + (1 * width + x));
            }
        }
    }

    // produce outputs for each logical y
    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            // 关键：增加 II (Initiation Interval)。
            // 如果 II=1，HLS 必须并行做 9 次乘法。
            // 如果 II=9，HLS 可以用 1 个乘法器串行做 9 次。
            // 这里设为 4 或 9，以牺牲速度换取面积。

            PixelFM16 outp;

            for (int c = 0; c < channels; c++) {
#pragma HLS PIPELINE off
                // 关闭内部流水线，强制完全串行执行这个通道的 9 次计算

                fm_t acc   = (fm_t)bias[c];
                int  wbase = c * KERNEL * KERNEL;

                // 使用循环代替手动展开
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        // 这里的逻辑是简单的 MUX，消耗 LUT 很少
                        fm_t pixel_val;
                        int  r_idx = (ky == 0) ? idx_top : (ky == 1) ? idx_mid : idx_bot;
                        int  c_idx = x + kx - 1;  // 3x3 window: x-1, x, x+1

                        if (c_idx >= 0 && c_idx < width) {
                            pixel_val = line_buf[r_idx][c_idx][c];
                        } else {
                            pixel_val = fm_t(0);
                        }

                        fixed_t w = weights[wbase + ky * 3 + kx];
                        if (w != fixed_t(0)) {
                            acc += pixel_val * (fm_t)w;
                        }
                    }
                }
                outp.ch[c] = acc;
            }

            // Zero remaining channels
            for (int c = 0; c < 16; c++) {
                outp.ch[c] = (c < channels) ? outp.ch[c] : fm_t(0);
            }
            out.write(outp);
        }

        // prepare next row y+2 into idx_top (if exists)
        if (y + 2 < height) {
            int next_row = y + 2;
            for (int c = 0; c < channels; c++) {
#pragma HLS LOOP_TRIPCOUNT min = 1 max = 64
                for (int x = 0; x < width; x++) {
                    line_buf[idx_top][x][c] = read_mem_fm(lowres_ddr, c * low_npix + (next_row * width + x));
                }
            }
        } else {
            for (int x = 0; x < width; x++) {
                for (int c = 0; c < channels; c++) line_buf[idx_top][x][c] = fm_t(0);
            }
        }

        // rotate indices
        int old_top = idx_top;
        idx_top     = idx_mid;
        idx_mid     = idx_bot;
        idx_bot     = old_top;
    }
}

// ================= Depthwise 3x3 Convolution (Streaming) =================
#ifndef LINE_CH
#    define LINE_CH 16  // Constant 16 to avoid dynamic logic
#endif

// ================= Depthwise 3x3 Stream Optimized =================
void depthwise_3x3_stream(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* weights,
                          const fixed_t* bias, int height, int width, int channels) {
#pragma HLS INLINE off

    // Line Buffer: 存储 3 行数据以实现 3x3 窗口
    // Optimization: Remove partition to avoid Muxes (uses BRAM block reads)
    static PixelFM16 line_buf[3][LOW_TILE_W];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram
    //    #pragma HLS ARRAY_PARTITION variable = line_buf complete dim = 1

    int idx_top = 0, idx_mid = 1, idx_bot = 2;

    // 逐行处理
    for (int y = 0; y < height + 1; y++) {
        for (int x = 0; x < width; x++) {
// Optimization: Disable pipeline completely to force resource sharing across x,y
// This is the most aggressive area optimization (minimizes control logic and DSPs)
#pragma HLS PIPELINE off
            // 1. 读取新像素到 Line Buffer 的底行
            if (y < height) {
                PixelFM16 pin = in.read();
                // Write entire structure at once (wide write)
                line_buf[idx_bot][x] = pin;
            } else {
                // 最后一行填充 0
                PixelFM16 zero_p;
                for (int c = 0; c < 16; c++) zero_p.ch[c] = fm_t(0);
                line_buf[idx_bot][x] = zero_p;
            }

            // 2. 当有足够行数时开始产生输出 (从 y=1 开始)
            if (y >= 1) {
                PixelFM16 outp;

                // 对每个通道进行计算
                for (int c = 0; c < 16; c++) {
                    // Turn off pipelining again to ensure serial execution
#pragma HLS PIPELINE off

                    fm_t acc    = (c < channels) ? (fm_t)bias[c] : fm_t(0);
                    int  w_base = c * 9;

                    if (c < channels) {
                        // 使用嵌套循环强制串行化 3x3 卷积
                        // 这样只会消耗 1 个乘法器逻辑，极大降低 LUT
                        for (int ky = 0; ky < 3; ky++) {
                            for (int kx = 0; kx < 3; kx++) {
#pragma HLS PIPELINE off
                                int cur_y_idx;
                                // Use switch/if with constant indices to help generic logic opt
                                if (ky == 0)
                                    cur_y_idx = idx_top;
                                else if (ky == 1)
                                    cur_y_idx = idx_mid;
                                else
                                    cur_y_idx = idx_bot;

                                int  cur_x_idx = x + kx - 1;
                                fm_t val;

                                // 边界处理
                                if (cur_x_idx >= 0 && cur_x_idx < width) {
                                    // Read wide word then extract channel
                                    val = line_buf[cur_y_idx][cur_x_idx].ch[c];
                                } else {
                                    val = fm_t(0);
                                }

                                fixed_t w = weights[w_base + ky * 3 + kx];
                                // Remove conditional check to simplify control flow
                                acc += val * (fm_t)w;
                            }
                        }
                        outp.ch[c] = relu(acc);
                    } else {
                        outp.ch[c] = fm_t(0);
                    }
                }
                out.write(outp);
            }
        }

        // 3. 轮转 Line Buffer 指针 (行滑动窗口)
        int temp = idx_top;
        idx_top  = idx_mid;
        idx_mid  = idx_bot;
        idx_bot  = temp;
    }
}

// ================= Pointwise 1x1 Convolution =================
void pointwise_1x1_stream(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* weights,
                          const fixed_t* bias, int in_ch, int out_ch, int height, int width) {
#pragma HLS INLINE off

    const int npix = height * width;

    // local accumulator buffer for a block of output channels
    // choose a small compile-time upper bound to help tools (use PW_OUT_BLOCK)
    for (int pix = 0; pix < npix; pix++) {
        PixelFM16 p = in.read();

        // (removed small-block accumulation — use full `local_out` accumulation below)

        // --- Better: accumulate full outputs in local buffer then write once ---
        {
            // Full accumulation in chunks -> produce single PixelFM output
            // We'll redo above but store into local_out accumulators
            // local_out sized to out_ch but 16 sized storage for safety
            fm_t local_out[16];
// Use LUTRAM to save Mux logic (vs registers) at the cost of II (which is serial anyway here)
#pragma HLS BIND_STORAGE variable = local_out type = ram_1p impl = lutram
            // init (single unrolled conditional loop)

            for (int oc = 0; oc < 16; oc++) {
#pragma HLS UNROLL factor = 1
                local_out[oc] = (oc < out_ch) ? (fm_t)bias[oc] : fm_t(0);
            }

            // process in_ch serially, but inner block does PW_OUT_BLOCK multiplies at a time
            for (int ic = 0; ic < in_ch; ic++) {
#pragma HLS PIPELINE off
                // 关闭流水线，让 DSP 复用。
                // 虽然这会变慢，但此时面积是第一优先级。
                fm_t in_v = p.ch[ic];
                for (int oc = 0; oc < out_ch; oc++) {
                    // 简单的串行乘加
                    int     widx = oc * in_ch + ic;
                    fixed_t w    = weights[widx];
                    // Remove zero check to reduce control logic (MUX/Enable)
                    // if (w != fixed_t(0)) {
                    local_out[oc] += (fm_t)w * in_v;
                    // }
                }
            }

            PixelFM16 o;

            // copy results (single unrolled conditional loop)
            for (int oc = 0; oc < 16; oc++) {
#pragma HLS PIPELINE II = 1
                o.ch[oc] = (oc < out_ch) ? local_out[oc] : fm_t(0);
            }
            out.write(o);
        }
    }  // pix
}

// ================= Image Enhancement =================
void enhance_image(mem_t* img_buf, mem_t* curve_buf, int height, int width) {
#pragma HLS INLINE off

    int npix           = height * width;
    int total_elements = npix * 3;
    int num_words      = (total_elements + 7) / 8;

    for (int w = 0; w < num_words; w++) {
        const int base_idx = w << 3;
        ap_uint<128> data_img = img_buf[w];
        ap_uint<128> data_crv = curve_buf[w];

        enhance_t x_lane[8];
        enhance_t r_lane[8];
        bool      v_lane[8];
        ap_uint<16> out_lane[8];
#pragma HLS ARRAY_PARTITION variable = x_lane complete
#pragma HLS ARRAY_PARTITION variable = r_lane complete
#pragma HLS ARRAY_PARTITION variable = v_lane complete
#pragma HLS ARRAY_PARTITION variable = out_lane complete

        // load 8 lanes
        for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
            int idx = base_idx + k;
            if (idx >= total_elements) {
                v_lane[k]   = false;
                x_lane[k]   = enhance_t(0);
                r_lane[k]   = enhance_t(0);
                out_lane[k] = 0;
            } else {
                v_lane[k] = true;
                ap_uint<16> raw_img = data_img.range(k * 16 + 15, k * 16);
                ap_uint<16> raw_crv = data_crv.range(k * 16 + 15, k * 16);
                x_lane[k] = bits_to_enhance(raw_img);
                r_lane[k] = bits_to_enhance(raw_crv);
            }
        }

        // Iterate enhancement; 2-lane parallel keeps Fmax high and area reasonable
        for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
            for (int k = 0; k < 8; k += 2) {
#pragma HLS PIPELINE II = 1
                if (v_lane[k]) {
                    enhance_t x0 = x_lane[k];
                    enhance_t r0 = r_lane[k];
                    x_lane[k]    = x0 + r0 * x0 * (x0 - enhance_t(1));
                }
                if (v_lane[k + 1]) {
                    enhance_t x1 = x_lane[k + 1];
                    enhance_t r1 = r_lane[k + 1];
                    x_lane[k + 1] = x1 + r1 * x1 * (x1 - enhance_t(1));
                }
            }
        }

        // clamp + pack
        for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
            if (v_lane[k]) {
                enhance_t x = x_lane[k];
                if (x < enhance_t(0))
                    x = enhance_t(0);
                else if (x > enhance_t(1))
                    x = enhance_t(1);
                out_lane[k] = enhance_to_bits(x);
            }
        }

        ap_uint<128> data_out = 0;
        for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
            data_out.range(k * 16 + 15, k * 16) = out_lane[k];
        }
        img_buf[w] = data_out;
    }
}

// ================= Helper Functions =================
inline ap_uint<16> fm_to_bits(fm_t v) {
#pragma HLS INLINE
    return v.range(15, 0);
}

inline fm_t bits_to_fm(ap_uint<16> b) {
#pragma HLS INLINE
    fm_t v = 0;
    v.range(15, 0) = b;
    return v;
}

inline ap_uint<16> enhance_to_bits(enhance_t v) {
#pragma HLS INLINE
    return v.range(15, 0);
}

inline enhance_t bits_to_enhance(ap_uint<16> b) {
#pragma HLS INLINE
    enhance_t v = 0;
    v.range(15, 0) = b;
    return v;
}

inline void write_mem_fm(mem_t* mem, int idx, fm_t val) {
#pragma HLS INLINE
    int          word                = idx >> 3;  // divide by 8
    int          off                 = idx & 7;   // mod 8
    ap_uint<128> w                   = mem[word];
    ap_uint<16>  b                   = fm_to_bits(val);
    w.range(off * 16 + 15, off * 16) = b;
    mem[word]                        = w;
}

inline fm_t read_mem_fm(mem_t* mem, int idx) {
#pragma HLS INLINE
    int          word = idx >> 3;
    int          off  = idx & 7;
    ap_uint<128> w    = mem[word];
    ap_uint<16>  b    = w.range(off * 16 + 15, off * 16);
    return bits_to_fm(b);
}

inline void write_mem_enhance(mem_t* mem, int idx, enhance_t val) {
#pragma HLS INLINE
    int          word                = idx >> 3;
    int          off                 = idx & 7;
    ap_uint<128> w                   = mem[word];
    ap_uint<16>  b                   = enhance_to_bits(val);
    w.range(off * 16 + 15, off * 16) = b;
    mem[word]                        = w;
}

inline enhance_t read_mem_enhance(mem_t* mem, int idx) {
#pragma HLS INLINE
    int          word = idx >> 3;
    int          off  = idx & 7;
    ap_uint<128> w    = mem[word];
    ap_uint<16>  b    = w.range(off * 16 + 15, off * 16);
    return bits_to_enhance(b);
}

// ================= Stream Post-Processing =================
void activation_and_pack(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, int npix, int out_ch,
                         bool apply_relu) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM16 p = in.read();

        if (apply_relu) {
            for (int c = 0; c < out_ch; c++) {
                fm_t v  = p.ch[c];
                p.ch[c] = (v > fm_t(0)) ? v : fm_t(0);
            }
        }

        for (int c = 0; c < 16; c++) {
            p.ch[c] = (c < out_ch) ? p.ch[c] : fm_t(0);
        }

        out.write(p);
    }
}

// ================= Stream -> DDR Writer =================
void write_and_store_ddr(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, mem_t* store, int npix,
                         bool do_store, bool do_forward) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 2
        PixelFM16 p = in.read();

        if (do_store) {
            mem_t m1 = 0;
            mem_t m2 = 0;
            for (int j = 0; j < 8; j++) {
                m1.range(j * 16 + 15, j * 16) = fm_to_bits(p.ch[j]);
                m2.range(j * 16 + 15, j * 16) = fm_to_bits(p.ch[j + 8]);
            }
            store[i * 2]     = m1;
            store[i * 2 + 1] = m2;
        }

        if (do_forward) {
            out.write(p);
        }
    }
}

// ================= Fused Convolution Block =================
void fused_conv_block(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* dw_weights,
                      const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias, int in_ch, int out_ch,
                      int height, int width, bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> temp_s1;
#pragma HLS STREAM variable = temp_s1 depth = 16
    #pragma HLS BIND_STORAGE variable = temp_s1 type = fifo impl = lutram

    hls::stream<PixelFM16> temp_s2;
#pragma HLS STREAM variable = temp_s2 depth = 16
    #pragma HLS BIND_STORAGE variable = temp_s2 type = fifo impl = lutram

    depthwise_3x3_stream(in, temp_s1, dw_weights, dw_bias, height, width, in_ch);
    pointwise_1x1_stream(temp_s1, temp_s2, pw_weights, pw_bias, in_ch, out_ch, height, width);

    int npix = height * width;
    activation_and_pack(temp_s2, out, npix, out_ch, apply_relu);
}

// ================= Buffer Conversion Helpers =================

void curve_to_buf(hls::stream<PixelFM16>& s_curve_pw, mem_t* curve_buf, int npix) {
    static const enhance_t rgb_gain[3] = {enhance_t(1.0), enhance_t(0.92), enhance_t(1.05)};
    
    // Internal buffer to pack 8x 16-bit values into one 128-bit word
    // Eliminates Read-Modify-Write operations on the AXI bus
    ap_uint<16> pack_buf[8];
    #pragma HLS ARRAY_PARTITION variable=pack_buf complete
    
    int pack_idx = 0;
    int word_idx = 0;

    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II=1
        PixelFM16 p = s_curve_pw.read();
        
        for (int c = 0; c < 3; c++) {
            fm_t x = p.ch[c];
            // Clamp
            if (x > fm_t(2.0)) x = fm_t(2.0);
            if (x < fm_t(-2.0)) x = fm_t(-2.0);
            // LUT and Gain
            enhance_t val = tanh_lut(x) * rgb_gain[c];
            
            pack_buf[pack_idx++] = enhance_to_bits(val);
            
            // When we have 8 elements, flush to DDR
            if (pack_idx == 8) {
                ap_uint<128> w;
                for(int k=0; k<8; k++) w.range(k*16+15, k*16) = pack_buf[k];
                curve_buf[word_idx++] = w;
                pack_idx = 0;
            }
        }
    }
    
    // Flush remainder (if any)
    // Note: Since we own the buffer, zero-padding the last word is acceptable
    if (pack_idx > 0) {
        ap_uint<128> w = 0;
        for(int k=0; k<pack_idx; k++) w.range(k*16+15, k*16) = pack_buf[k];
        curve_buf[word_idx] = w;
    }
}

void input_to_img_buf(ap_uint<32>* in_img, mem_t* img_buf, int npix) {
    #pragma HLS INLINE off

    const enhance_t inv255 = enhance_t(1.0 / 255.0);

    // Tight pack (RGB lanes) into 128-bit words: 8 lanes/word.
    // Layout must match `enhance_image` / `output_from_buf` expectations.
    mem_t wbuf     = 0;
    int   lane     = 0;  // next 16-bit lane to fill in wbuf [0..7]
    int   word_idx = 0;  // index into img_buf (mem_t words)

    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II = 1
        ap_uint<32> px = in_img[i];

        ap_uint<8> r8 = (ap_uint<8>)px.range(7, 0);
        ap_uint<8> g8 = (ap_uint<8>)px.range(15, 8);
        ap_uint<8> b8 = (ap_uint<8>)px.range(23, 16);

        ap_uint<16> br = enhance_to_bits(enhance_t(r8) * inv255);
        ap_uint<16> bg = enhance_to_bits(enhance_t(g8) * inv255);
        ap_uint<16> bb = enhance_to_bits(enhance_t(b8) * inv255);

        if (lane <= 5) {
            wbuf.range((lane + 0) * 16 + 15, (lane + 0) * 16) = br;
            wbuf.range((lane + 1) * 16 + 15, (lane + 1) * 16) = bg;
            wbuf.range((lane + 2) * 16 + 15, (lane + 2) * 16) = bb;
            lane += 3;
        } else if (lane == 6) {
            wbuf.range(6 * 16 + 15, 6 * 16) = br;
            wbuf.range(7 * 16 + 15, 7 * 16) = bg;
            img_buf[word_idx++]              = wbuf;
            wbuf                             = 0;
            wbuf.range(15, 0)                = bb;
            lane                             = 1;
        } else {  // lane == 7
            wbuf.range(7 * 16 + 15, 7 * 16) = br;
            img_buf[word_idx++]             = wbuf;
            wbuf                            = 0;
            wbuf.range(15, 0)               = bg;
            wbuf.range(31, 16)              = bb;
            lane                            = 2;
        }
    }

    if (lane != 0) {
        img_buf[word_idx] = wbuf;
    }
}

void output_from_buf(mem_t* img_buf, ap_uint<32>* out_img, int height, int width) {
    #pragma HLS INLINE off

    const int npix = height * width;
    if (npix <= 0) return;

    const int total_vals = npix * 3;
    const int nwords     = (total_vals + 7) / 8;

    hls::stream<mem_t> s_words;
    #pragma HLS STREAM variable=s_words depth=IN_STREAM_DEPTH
    #pragma HLS BIND_STORAGE variable=s_words type=fifo impl=lutram

    // Split DDR reads from pixel writes to keep the output loop II low.
    #pragma HLS DATAFLOW

    // Producer: sequential burst reads
    for (int i = 0; i < nwords; i++) {
        #pragma HLS PIPELINE II = 1
        s_words.write(img_buf[i]);
    }

    auto quantize = [](enhance_t v) -> ap_uint<8> {
        v             = (v < enhance_t(0)) ? enhance_t(0) : (v > enhance_t(1)) ? enhance_t(1) : v;
        enhance_t tmp = v * enhance_t(255.0) + enhance_t(0.5);
        int       iv  = tmp.to_int();
        iv            = (iv < 0) ? 0 : (iv > 255) ? 255 : iv;
        return (ap_uint<8>)iv;
    };

    // Consumer: unpack sequential words and write 1 pixel per cycle.
    mem_t w0 = s_words.read();
    int   words_left = nwords - 1;
    mem_t w1 = (words_left > 0) ? s_words.read() : mem_t(0);
    if (words_left > 0) words_left--;
    int lane = 0;  // next 16-bit lane to consume from w0 [0..7]

    for (int idx = 0; idx < npix; idx++) {
        #pragma HLS PIPELINE II = 1

        ap_uint<16> br, bg, bb;

        if (lane <= 5) {
            br = w0.range((lane + 0) * 16 + 15, (lane + 0) * 16);
            bg = w0.range((lane + 1) * 16 + 15, (lane + 1) * 16);
            bb = w0.range((lane + 2) * 16 + 15, (lane + 2) * 16);
            lane += 3;
        } else if (lane == 6) {
            br = w0.range(6 * 16 + 15, 6 * 16);
            bg = w0.range(7 * 16 + 15, 7 * 16);
            bb = w1.range(15, 0);
            lane = 1;
            w0   = w1;
            w1   = (words_left > 0) ? s_words.read() : mem_t(0);
            if (words_left > 0) words_left--;
        } else {  // lane == 7
            br = w0.range(7 * 16 + 15, 7 * 16);
            bg = w1.range(15, 0);
            bb = w1.range(31, 16);
            lane = 2;
            w0   = w1;
            w1   = (words_left > 0) ? s_words.read() : mem_t(0);
            if (words_left > 0) words_left--;
        }

        enhance_t r_val = bits_to_enhance(br);
        enhance_t g_val = bits_to_enhance(bg);
        enhance_t b_val = bits_to_enhance(bb);

        ap_uint<8> rr  = quantize(r_val);
        ap_uint<8> gg  = quantize(g_val);
        ap_uint<8> bb8 = quantize(b_val);

        ap_uint<32> px_out   = 0;
        px_out.range(23, 16) = bb8;
        px_out.range(15, 8)  = gg;
        px_out.range(7, 0)   = rr;

        out_img[idx] = px_out;

        if (lane >= 8) {
            lane -= 8;
            w0   = w1;
            w1   = (words_left > 0) ? s_words.read() : mem_t(0);
            if (words_left > 0) words_left--;
        }
    }
}

// ================= Fused High-Res Enhance + Output (Streamed) =================

static void input_to_img_words(ap_uint<32>* in_img, hls::stream<mem_t>& s_words, int npix) {
    #pragma HLS INLINE off

    const enhance_t inv255 = enhance_t(1.0 / 255.0);
    const int       total_vals = npix * 3;
    const int       nwords     = (total_vals + 7) / 8;

    mem_t wbuf     = 0;
    int   lane     = 0;
    int   produced = 0;

    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II = 1
        ap_uint<32> px = in_img[i];

        ap_uint<8> r8 = (ap_uint<8>)px.range(7, 0);
        ap_uint<8> g8 = (ap_uint<8>)px.range(15, 8);
        ap_uint<8> b8 = (ap_uint<8>)px.range(23, 16);

        ap_uint<16> br = enhance_to_bits(enhance_t(r8) * inv255);
        ap_uint<16> bg = enhance_to_bits(enhance_t(g8) * inv255);
        ap_uint<16> bb = enhance_to_bits(enhance_t(b8) * inv255);

        if (lane <= 5) {
            wbuf.range((lane + 0) * 16 + 15, (lane + 0) * 16) = br;
            wbuf.range((lane + 1) * 16 + 15, (lane + 1) * 16) = bg;
            wbuf.range((lane + 2) * 16 + 15, (lane + 2) * 16) = bb;
            lane += 3;
        } else if (lane == 6) {
            wbuf.range(6 * 16 + 15, 6 * 16) = br;
            wbuf.range(7 * 16 + 15, 7 * 16) = bg;
            s_words.write(wbuf);
            produced++;
            wbuf              = 0;
            wbuf.range(15, 0) = bb;
            lane              = 1;
        } else {  // lane == 7
            wbuf.range(7 * 16 + 15, 7 * 16) = br;
            s_words.write(wbuf);
            produced++;
            wbuf                = 0;
            wbuf.range(15, 0)   = bg;
            wbuf.range(31, 16)  = bb;
            lane                = 2;
        }
    }

    if (lane != 0) {
        s_words.write(wbuf);
        produced++;
    }

#ifndef __SYNTHESIS__
    if (produced != nwords) {
        std::fprintf(stderr, "input_to_img_words: produced=%d expected=%d\n", produced, nwords);
    }
#endif
}

static void enhance_words(hls::stream<mem_t>& s_img_in, mem_t* curve_buf, hls::stream<mem_t>& s_img_out, int height,
                          int width) {
    #pragma HLS INLINE off

    int npix           = height * width;
    int total_elements = npix * 3;
    int num_words      = (total_elements + 7) / 8;

    for (int w = 0; w < num_words; w++) {
        #pragma HLS LOOP_FLATTEN off
    ap_uint<128> data_img = s_img_in.read();
    ap_uint<128> data_crv = curve_buf[w];

        enhance_t  x_lane[8];
        enhance_t  r_lane[8];
        ap_uint<16> out_lane[8];
        #pragma HLS ARRAY_PARTITION variable = x_lane complete
        #pragma HLS ARRAY_PARTITION variable = r_lane complete
        #pragma HLS ARRAY_PARTITION variable = out_lane complete

        for (int k = 0; k < 8; k++) {
            #pragma HLS UNROLL
            // Treat any padding lanes as zeros; downstream only consumes total_elements values.
            ap_uint<16> raw_img = data_img.range(k * 16 + 15, k * 16);
            ap_uint<16> raw_crv = data_crv.range(k * 16 + 15, k * 16);
            x_lane[k] = bits_to_enhance(raw_img);
            r_lane[k] = bits_to_enhance(raw_crv);
            out_lane[k] = 0;
        }

        for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
            #pragma HLS LOOP_FLATTEN off
            for (int k = 0; k < 8; k += 2) {
                #pragma HLS PIPELINE II = 1
                enhance_t x0 = x_lane[k];
                enhance_t r0 = r_lane[k];
                x_lane[k]    = x0 + r0 * x0 * (x0 - enhance_t(1));

                enhance_t x1  = x_lane[k + 1];
                enhance_t r1  = r_lane[k + 1];
                x_lane[k + 1] = x1 + r1 * x1 * (x1 - enhance_t(1));
            }
        }

        for (int k = 0; k < 8; k++) {
            #pragma HLS UNROLL
            enhance_t x = x_lane[k];
            if (x < enhance_t(0))
                x = enhance_t(0);
            else if (x > enhance_t(1))
                x = enhance_t(1);
            out_lane[k] = enhance_to_bits(x);
        }

        ap_uint<128> data_out = 0;
        for (int k = 0; k < 8; k++) {
            #pragma HLS UNROLL
            data_out.range(k * 16 + 15, k * 16) = out_lane[k];
        }
        s_img_out.write((mem_t)data_out);
    }
}

static void output_from_words(hls::stream<mem_t>& s_words, ap_uint<32>* out_img, int height, int width) {
    #pragma HLS INLINE off

    const int npix = height * width;
    if (npix <= 0) return;

    const int total_vals = npix * 3;
    const int nwords     = (total_vals + 7) / 8;

    auto quantize = [](enhance_t v) -> ap_uint<8> {
        v             = (v < enhance_t(0)) ? enhance_t(0) : (v > enhance_t(1)) ? enhance_t(1) : v;
        enhance_t tmp = v * enhance_t(255.0) + enhance_t(0.5);
        int       iv  = tmp.to_int();
        iv            = (iv < 0) ? 0 : (iv > 255) ? 255 : iv;
        return (ap_uint<8>)iv;
    };

    mem_t w0 = s_words.read();
    int  words_left = nwords - 1;
    mem_t w1 = (words_left > 0) ? s_words.read() : mem_t(0);
    if (words_left > 0) words_left--;
    int lane = 0;

    for (int idx = 0; idx < npix; idx++) {
        #pragma HLS PIPELINE II = 1

        ap_uint<16> br, bg, bb;

        if (lane <= 5) {
            br = w0.range((lane + 0) * 16 + 15, (lane + 0) * 16);
            bg = w0.range((lane + 1) * 16 + 15, (lane + 1) * 16);
            bb = w0.range((lane + 2) * 16 + 15, (lane + 2) * 16);
            lane += 3;
        } else if (lane == 6) {
            br = w0.range(6 * 16 + 15, 6 * 16);
            bg = w0.range(7 * 16 + 15, 7 * 16);
            bb = w1.range(15, 0);
            lane = 1;
        } else {  // lane == 7
            br = w0.range(7 * 16 + 15, 7 * 16);
            bg = w1.range(15, 0);
            bb = w1.range(31, 16);
            lane = 2;
        }

        enhance_t r_val = bits_to_enhance(br);
        enhance_t g_val = bits_to_enhance(bg);
        enhance_t b_val = bits_to_enhance(bb);

        ap_uint<8> rr  = quantize(r_val);
        ap_uint<8> gg  = quantize(g_val);
        ap_uint<8> bb8 = quantize(b_val);

        ap_uint<32> px_out   = 0;
        px_out.range(23, 16) = bb8;
        px_out.range(15, 8)  = gg;
        px_out.range(7, 0)   = rr;
        out_img[idx]         = px_out;

        if (lane >= 8) {
            lane -= 8;
            w0 = w1;
            w1 = (words_left > 0) ? s_words.read() : mem_t(0);
            if (words_left > 0) words_left--;
        }
    }
}

static void enhance_and_output_fused(ap_uint<32>* in_img, mem_t* curve_buf, ap_uint<32>* out_img, int height,
                                     int width) {
    #pragma HLS INLINE off
    #pragma HLS DATAFLOW

    hls::stream<mem_t> s_img_words;
    hls::stream<mem_t> s_enh_words;
    #pragma HLS STREAM variable = s_img_words depth = 64
    #pragma HLS STREAM variable = s_enh_words depth = 64
    #pragma HLS BIND_STORAGE variable = s_img_words type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_enh_words type = fifo impl = lutram

    int npix = height * width;
    input_to_img_words(in_img, s_img_words, npix);
    enhance_words(s_img_words, curve_buf, s_enh_words, height, width);
    output_from_words(s_enh_words, out_img, height, width);
}

// ================= Manual DDR Management Wrappers =================

// Read DDR (packed 16-channel per pixel) -> Stream
void read_mem_to_stream(mem_t* in_ddr, hls::stream<PixelFM16>& out, int npix) {
    #pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II=1
        ap_uint<128> w0 = in_ddr[i * 2];
        ap_uint<128> w1 = in_ddr[i * 2 + 1];

        PixelFM16 p;
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b = w0.range(c * 16 + 15, c * 16);
            p.ch[c] = bits_to_fm(b);
        }
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b = w1.range(c * 16 + 15, c * 16);
            p.ch[c + 8] = bits_to_fm(b);
        }
        out.write(p);
    }
}

// Read Two DDRs -> Add -> Stream
void read_add_mems_to_stream(mem_t* m1, mem_t* m2, hls::stream<PixelFM16>& out, int npix) {
    #pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II=1
        
        ap_uint<128> w1_0 = m1[i * 2];
        ap_uint<128> w1_1 = m1[i * 2 + 1];
        
        ap_uint<128> w2_0 = m2[i * 2];
        ap_uint<128> w2_1 = m2[i * 2 + 1];

        PixelFM16 p;
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b1 = w1_0.range(c * 16 + 15, c * 16);
            ap_uint<16> b2 = w2_0.range(c * 16 + 15, c * 16);
            p.ch[c] = bits_to_fm(b1) + bits_to_fm(b2);
        }
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b1 = w1_1.range(c * 16 + 15, c * 16);
            ap_uint<16> b2 = w2_1.range(c * 16 + 15, c * 16);
            p.ch[c + 8] = bits_to_fm(b1) + bits_to_fm(b2);
        }
        out.write(p);
    }
}

// Write Stream -> DDR (packed 16-channel per pixel)
void write_stream_to_mem(hls::stream<PixelFM16>& in, mem_t* out_ddr, int npix) {
    #pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
        #pragma HLS PIPELINE II=1
        PixelFM16 p = in.read();

        ap_uint<128> w0 = 0;
        ap_uint<128> w1 = 0;
        for (int c = 0; c < 8; c++) {
            w0.range(c * 16 + 15, c * 16) = fm_to_bits(p.ch[c]);
        }
        for (int c = 0; c < 8; c++) {
            w1.range(c * 16 + 15, c * 16) = fm_to_bits(p.ch[c + 8]);
        }

        out_ddr[i * 2] = w0;
        out_ddr[i * 2 + 1] = w1;
    }
}

// Skip connection combine op (element-wise add)
void concat_op(hls::stream<PixelFM16>& s1, hls::stream<PixelFM16>& s2, hls::stream<PixelFM16>& out, int n) {
    for(int i=0; i<n; i++) {
        #pragma HLS PIPELINE II=1
        PixelFM16 p1 = s1.read();
        PixelFM16 p2 = s2.read();
        PixelFM16 po;
        for(int c=0; c<16; c++) po.ch[c] = p1.ch[c] + p2.ch[c];
        out.write(po);
    }
}

// Wrapper for standard layer: DDR -> Conv -> DDR
void run_layer_ddr_to_ddr(mem_t* in_ddr, mem_t* out_ddr,
                          const fixed_t* dw_w, const fixed_t* dw_b,
                          const fixed_t* pw_w, const fixed_t* pw_b,
                          int in_ch, int out_ch,
                          int height, int width, bool apply_relu) {
    #pragma HLS INLINE off
    #pragma HLS DATAFLOW
    
    hls::stream<PixelFM16> s_in;
    hls::stream<PixelFM16> s_comp;
    hls::stream<PixelFM16> s_dummy;
    
    #pragma HLS STREAM variable=s_in depth=IN_STREAM_DEPTH
    #pragma HLS STREAM variable=s_comp depth=16
    #pragma HLS STREAM variable=s_dummy depth=2
    #pragma HLS BIND_STORAGE variable = s_in type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = lutram
    
    int npix = height * width;
    read_mem_to_stream(in_ddr, s_in, npix);

    fused_conv_block(s_in, s_comp, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, apply_relu);

    write_and_store_ddr(s_comp, s_dummy, out_ddr, npix, true, false);
}

// Wrapper for Skip Connection Layer: (Main + Skip) -> Conv -> DDR
void run_concat_layer_ddr(mem_t* main_ddr, mem_t* skip_ddr, mem_t* out_ddr,
                          const fixed_t* dw_w, const fixed_t* dw_b,
                          const fixed_t* pw_w, const fixed_t* pw_b,
                          int in_ch, int out_ch,
                          int height, int width, bool apply_relu) {
    #pragma HLS INLINE off
    #pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_sum;
    hls::stream<PixelFM16> s_comp;
    hls::stream<PixelFM16> s_dummy;
    
    #pragma HLS STREAM variable=s_sum depth=IN_STREAM_DEPTH
    #pragma HLS STREAM variable=s_comp depth=16
    #pragma HLS STREAM variable=s_dummy depth=2
    #pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = lutram

    int npix = height * width;
    read_add_mems_to_stream(main_ddr, skip_ddr, s_sum, npix);

    fused_conv_block(s_sum, s_comp, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, apply_relu);

    write_and_store_ddr(s_comp, s_dummy, out_ddr, npix, true, false);
}

// Wrapper for Final Curve Layer: (Main + Skip) -> Conv -> CurveToBuf -> DDR
void run_curve_layer_ddr(mem_t* main_ddr, mem_t* skip_ddr, mem_t* out_ddr,
                         const fixed_t* dw_w, const fixed_t* dw_b,
                         const fixed_t* pw_w, const fixed_t* pw_b,
                         int in_ch, int out_ch,
                         int height, int width) {
    #pragma HLS INLINE off
    #pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_sum;
    hls::stream<PixelFM16> s_curve_pw;
    
    #pragma HLS STREAM variable=s_sum depth=16
    #pragma HLS STREAM variable=s_curve_pw depth=16
    #pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = lutram
    #pragma HLS BIND_STORAGE variable = s_curve_pw type = fifo impl = lutram

    int npix = height * width;
    read_add_mems_to_stream(main_ddr, skip_ddr, s_sum, npix);

    fused_conv_block(s_sum, s_curve_pw, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, false);

    curve_to_buf(s_curve_pw, out_ddr, npix);
}

// Wrapper for Upsample + Enhance + Output
void upsample_and_enhance(mem_t* curve_low, mem_t* curve_high, mem_t* img_buf, ap_uint<32>* in_img, ap_uint<32>* out_img, int low_h, int low_w, int high_h, int high_w) {
    #pragma HLS INLINE off
    int high_npix = high_h * high_w;
    
    upsample_curves(curve_low, curve_high, low_h, low_w, high_h, high_w);
    (void)img_buf;  // fused path bypasses img_buf DDR to reduce bandwidth
    enhance_and_output_fused(in_img, curve_high, out_img, high_h, high_w);
}

// ================= Top-Level Function =================
void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // Merged DDR buffers (base pointers)
                    mem_t* gmem1_base,
                    mem_t* gmem2_base,
                    int height, int width) {
    #pragma HLS INTERFACE ap_ctrl_hs port=return
    
    #pragma HLS INTERFACE s_axilite port=height bundle=control
    #pragma HLS INTERFACE s_axilite port=width bundle=control

    #pragma HLS INTERFACE m_axi port=in_img offset=slave bundle=gmem0 \
        depth=SAFE_DEPTH_HIGH max_widen_bitwidth=128 \
        max_read_burst_length=64 num_read_outstanding=8
    #pragma HLS INTERFACE s_axilite port=in_img bundle=control

    // Put output on a dedicated AXI master to avoid read/write arbitration on gmem0
    // (important for the fused DATAFLOW path where input and output overlap).
    #pragma HLS INTERFACE m_axi port=out_img offset=slave bundle=gmem3 \
        depth=SAFE_DEPTH_HIGH max_widen_bitwidth=128 \
        max_write_burst_length=64 num_write_outstanding=8
    #pragma HLS INTERFACE s_axilite port=out_img bundle=control

    #pragma HLS INTERFACE s_axilite port=gmem1_base bundle=control
    #pragma HLS INTERFACE m_axi port=gmem1_base offset=slave bundle=gmem1 \
        depth=DEPTH_GMEM1 max_read_burst_length=64 max_write_burst_length=64 \
        num_read_outstanding=8 num_write_outstanding=8

    #pragma HLS INTERFACE s_axilite port=gmem2_base bundle=control
    #pragma HLS INTERFACE m_axi port=gmem2_base offset=slave bundle=gmem2 \
        depth=DEPTH_GMEM2 max_read_burst_length=64 max_write_burst_length=64 \
        num_read_outstanding=8 num_write_outstanding=8

    // 强制资源复用
    #pragma HLS ALLOCATION function instances=run_layer_ddr_to_ddr limit=1
    #pragma HLS ALLOCATION function instances=run_concat_layer_ddr limit=1
    #pragma HLS ALLOCATION function instances=run_curve_layer_ddr limit=1
    #pragma HLS ALLOCATION function instances=depthwise_3x3_stream limit=1
    #pragma HLS ALLOCATION function instances=pointwise_1x1_stream limit=1
    #pragma HLS ALLOCATION function instances=fused_conv_block limit=1

    // Derive internal buffer pointers from merged base pointers
    mem_t* lowres_ddr         = gmem1_base + GMEM1_OFF_LOWRES;
    mem_t* x1_store_ddr       = gmem1_base + GMEM1_OFF_X1;
    mem_t* x2_store_ddr       = gmem1_base + GMEM1_OFF_X2;
    mem_t* x3_store_ddr       = gmem1_base + GMEM1_OFF_X3;
    mem_t* x4_store_ddr       = gmem1_base + GMEM1_OFF_X4;
    mem_t* x5_store_ddr       = gmem1_base + GMEM1_OFF_X5;
    mem_t* x6_store_ddr       = gmem1_base + GMEM1_OFF_X6;

    mem_t* curve_buf_low_ddr  = gmem2_base + GMEM2_OFF_CURVE_LOW;
    mem_t* curve_buf_high_ddr = gmem2_base + GMEM2_OFF_CURVE_HIGH;
    mem_t* img_buf_ddr        = gmem2_base + GMEM2_OFF_IMG_BUF;

    if (height > MAX_HEIGHT) height = MAX_HEIGHT;
    if (width > MAX_WIDTH) width = MAX_WIDTH;
    if (height <= 0 || width <= 0) return;

    int low_height = (height + 2) / 3;
    int low_width  = (width + 3) / 4;

    // 1. Downsample
    downsample_to_ddr(in_img, lowres_ddr, height, width, low_height, low_width);

    if (low_height > 0 && low_width > 0) {
        // 2. Encoder Layers (Sequential)
        run_layer_ddr_to_ddr(lowres_ddr, x1_store_ddr,
                             e_conv1_depth_w, e_conv1_depth_b,
                             e_conv1_point_w, e_conv1_point_b,
                             IMG_CHANNELS, NUM_FILTERS,
                             low_height, low_width, true);

        run_layer_ddr_to_ddr(x1_store_ddr, x2_store_ddr,
                             e_conv2_depth_w, e_conv2_depth_b,
                             e_conv2_point_w, e_conv2_point_b,
                             NUM_FILTERS, NUM_FILTERS,
                             low_height, low_width, true);

        run_layer_ddr_to_ddr(x2_store_ddr, x3_store_ddr,
                             e_conv3_depth_w, e_conv3_depth_b,
                             e_conv3_point_w, e_conv3_point_b,
                             NUM_FILTERS, NUM_FILTERS,
                             low_height, low_width, true);

        run_layer_ddr_to_ddr(x3_store_ddr, x4_store_ddr,
                             e_conv4_depth_w, e_conv4_depth_b,
                             e_conv4_point_w, e_conv4_point_b,
                             NUM_FILTERS, NUM_FILTERS,
                             low_height, low_width, true);

        // 3. Decoder Layers (Skip + Conv)
        run_concat_layer_ddr(x4_store_ddr, x3_store_ddr, x5_store_ddr,
                             e_conv5_depth_w, e_conv5_depth_b,
                             e_conv5_point_w, e_conv5_point_b,
                             NUM_FILTERS, NUM_FILTERS,
                             low_height, low_width, true);

        run_concat_layer_ddr(x5_store_ddr, x2_store_ddr, x6_store_ddr,
                             e_conv6_depth_w, e_conv6_depth_b,
                             e_conv6_point_w, e_conv6_point_b,
                             NUM_FILTERS, NUM_FILTERS,
                             low_height, low_width, true);

        // Final Curve Layer
        run_curve_layer_ddr(x6_store_ddr, x1_store_ddr, curve_buf_low_ddr,
                            e_conv7_depth_w, e_conv7_depth_b,
                            e_conv7_point_w, e_conv7_point_b,
                            NUM_FILTERS, IMG_CHANNELS,
                            low_height, low_width);

        // 4. Upsample and Enhance
        upsample_and_enhance(curve_buf_low_ddr, curve_buf_high_ddr, img_buf_ddr, in_img, out_img, low_height, low_width,
                             height, width);
    } else {
        // Fallback (原始代码)
        // No explicitly defined fallback
    }
}

