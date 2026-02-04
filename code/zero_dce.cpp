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
#define SAFE_DEPTH_LOW  ((MAX_LOW_H * MAX_LOW_W * MAX_CHANNELS + 7) / 8 * 2)  // *2 margin
#define SAFE_DEPTH_HIGH ((MAX_HEIGHT * MAX_WIDTH * IMG_CHANNELS + 7) / 8 * 2)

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
    enhance_t(-0.632215), enhance_t(-0.622705), enhance_t(-0.613008), enhance_t(-0.603122), enhance_t(-0.603047),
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
// 12x downsampling - fixed for burst-friendly access: uses on-chip line buffer
// in_img: input RGB packed 24-bit (AXI m_axi in top-level)
// lowres_ddr: pointer in DDR to store low-res pixels, layout: [MAX_CHANNELS][low_h*low_w]
// channel-major layout: lowres_ddr[c*low_npix + pix] to enable contiguous per-channel bursts

void downsample_12x(ap_uint<32>* in_img, mem_t* lowres_ddr, int& out_height, int& out_width, int height, int width) {
#pragma HLS INLINE off
    out_height                = (height + 2) / 3;
    out_width                 = (width + 3) / 4;
    int          low_npix     = out_height * out_width;

    int           low_idx = 0;
    for (int i = 0; i < height; i += 3) {
        int row_idx = i * width;
       
        // Simple loop without manual 128-bit casting
        for (int j = 0; j < out_width; j++) {
            ap_uint<32> px = 0;
            // Sampling at j*4 + 1
            int cx = j * 4 + 1;
            if (cx < width) {
                px = in_img[row_idx + cx];
            }

            fm_t r = fm_t((ap_uint<8>)px.range(7, 0)) * fm_t(1.0 / 255.0);
            fm_t g = fm_t((ap_uint<8>)px.range(15, 8)) * fm_t(1.0 / 255.0);
            fm_t b = fm_t((ap_uint<8>)px.range(23, 16)) * fm_t(1.0 / 255.0);

            for (int c = 0; c < IMG_CHANNELS; c++) {
#pragma HLS UNROLL factor = 1
                fm_t v = (c == 0) ? r : (c == 1) ? g : (c == 2) ? b : fm_t(0);
                write_mem_fm(lowres_ddr, c * low_npix + low_idx, v);
            }
            low_idx++;
        }
    }
}

// ================= Upsampling Function =================
// Upsampling curve parameters (nearest-neighbor copy)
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
#pragma HLS PIPELINE II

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
// DDR-backed depthwise 3x3 implemented as line-buffer + row-burst reads.
// lowres_ddr layout: channel-major for burst-friendly access:
// lowres_ddr[c*low_npix + (y*width + x)]

// Provide fallbacks for LINE_CH and LOW_TILE_W when used by the DDR-backed depthwise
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
#pragma HLS PIPELINE II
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

#ifndef LOW_TILE_W
#    define LOW_TILE_W MAX_LOW_W  // keep original max width for safe sizing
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
// Time-multiplexed pointwise 1x1
// weights layout: out_ch x in_ch (row-major: weight[oc*in_ch + ic])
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
        ap_uint<128> data_img = img_buf[w];
        ap_uint<128> data_crv = curve_buf[w];
        ap_uint<128> data_out = 0;

        for (int k = 0; k < 8; k++) {
            // Serial processing to save area.
            // HLS will use a single DSP block for the quadratic iteration across all 8 scalar pairs.
            // Disabling pipeline forces sequential execution -> minimum area.
#pragma HLS PIPELINE off

            if (w * 8 + k >= total_elements) break;

            // Extract 16 bits. Since k is loop variable, HLS generates a Mux (cheaper than shifter)
            ap_uint<16> raw_img = data_img.range(k * 16 + 15, k * 16);
            ap_uint<16> raw_crv = data_crv.range(k * 16 + 15, k * 16);

            enhance_t x = bits_to_enhance(raw_img);
            enhance_t r = bits_to_enhance(raw_crv);

            for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
                // x + r * x * (x - 1)
                // This complex expression will be mapped to DSPs.
                // Since this loop is inside the serial k loop, we instantiate ONLY 1 set of DSPs for the whole
                // function.
#pragma HLS PIPELINE off
                x = x + r * x * (x - enhance_t(1));
            }

            if (x < enhance_t(0))
                x = enhance_t(0);
            else if (x > enhance_t(1))
                x = enhance_t(1);

            data_out.range(k * 16 + 15, k * 16) = enhance_to_bits(x);
        }
        img_buf[w] = data_out;
    }
}

// ================= Helper Functions =================
// Packed DDR helpers: pack 8 x 16-bit fixed values into one 128-bit word
using mem_t = ap_uint<128>;

inline ap_uint<16> fm_to_bits(fm_t v) {
#pragma HLS INLINE
    return *((ap_uint<16>*)(&v));
}

inline fm_t bits_to_fm(ap_uint<16> b) {
#pragma HLS INLINE
    fm_t v                = 0;
    *((ap_uint<16>*)(&v)) = b;
    return v;
}

inline ap_uint<16> enhance_to_bits(enhance_t v) {
#pragma HLS INLINE
    return *((ap_uint<16>*)(&v));
}

inline enhance_t bits_to_enhance(ap_uint<16> b) {
#pragma HLS INLINE
    enhance_t v           = 0;
    *((ap_uint<16>*)(&v)) = b;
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

void process_x1_to_ddr(hls::stream<PixelFM16>& s1_pw, hls::stream<PixelFM16>& s2, mem_t* x1_store_ddr, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s1_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            // #pragma HLS UNROLL factor = 1
            fm_t v  = relu(p.ch[c]);
            p.ch[c] = v;
            write_mem_fm(x1_store_ddr, c * npix + i, v);  // channel-major: c*npix + pix
        }

        for (int c = 0; c < 16; c++) {
#pragma HLS PIPELINE II = 1
            p.ch[c] = (c < NUM_FILTERS) ? p.ch[c] : fm_t(0);
        }
        s2.write(p);
    }
}

void process_x2(hls::stream<PixelFM16>& s2_pw, hls::stream<PixelFM16>& s4, mem_t* x2_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s2_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            p.ch[c] = relu(p.ch[c]);
            write_mem_fm(x2_store, c * npix + i, p.ch[c]);
        }

#pragma HLS UNROLL
        for (int c = 0; c < 16; c++) p.ch[c] = (c < NUM_FILTERS) ? p.ch[c] : fm_t(0);
        s4.write(p);
    }
}

void process_x3(hls::stream<PixelFM16>& s4_pw, hls::stream<PixelFM16>& s6, mem_t* x3_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s4_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            p.ch[c] = relu(p.ch[c]);
            write_mem_fm(x3_store, c * npix + i, p.ch[c]);
        }

#pragma HLS UNROLL
        for (int c = 0; c < 16; c++) p.ch[c] = (c < NUM_FILTERS) ? p.ch[c] : fm_t(0);
        s6.write(p);
    }
}

// 注意：这里curve_to_buf需要从PixelFM16（16通道）中提取前3个通道
void curve_to_buf(hls::stream<PixelFM16>& s_curve_pw, mem_t* curve_buf, int npix) {
    static const enhance_t rgb_gain[3] = {enhance_t(1.0), enhance_t(0.92), enhance_t(1.05)};
    // Tile size trades BRAM usage for fewer, burst-friendly DDR writes.
    const int TILE = 16;
    enhance_t local_buf[TILE * 3];
#pragma HLS BIND_STORAGE variable = local_buf type = ram_1p impl = lutram

    for (int i = 0; i < npix; i += TILE) {
        // #pragma HLS PIPELINE II = 8
        int chunk = (npix - i > TILE) ? TILE : (npix - i);

        // Read a tile from the input stream into local BRAM buffer
        for (int j = 0; j < chunk; j++) {
            // #pragma HLS PIPELINE II = 1
            PixelFM16 p = s_curve_pw.read();
            for (int c = 0; c < IMG_CHANNELS; c++) {
#pragma HLS PIPELINE II = 1
                fm_t x = p.ch[c];
                if (x > fm_t(2.0)) x = fm_t(2.0);
                if (x < fm_t(-2.0)) x = fm_t(-2.0);
                local_buf[j * 3 + c] = tanh_lut(x) * rgb_gain[c];
            }
        }

        // Write the tile to DDR in channel-major, contiguous order to enable bursts
        for (int c = 0; c < IMG_CHANNELS; c++) {
#pragma HLS PIPELINE II = 1
            for (int j = 0; j < chunk; j++) {
                write_mem_enhance(curve_buf, (i + j) * 3 + c, local_buf[j * 3 + c]);
            }
        }
    }
}

void input_to_img_buf(ap_uint<32>* in_img, mem_t* img_buf, int npix) {
    // Optimization: Buffer writes to eliminate RMW on 128-bit words.
    // Logic: Pack sequential enhances into 128-bit words and burst write.
    // Reduces LUTs by removing read_mem_enhance logic and Barrel Shifters.

    ap_uint<16> chunks[8];
#pragma HLS ARRAY_PARTITION variable = chunks complete

    int count    = 0;
    int word_idx = 0;

    for (int i = 0; i < npix; i++) {
// Optimization: Serialized processing to reduce resources (II=3)
// Recycles the same hardware (Divider logic) for 3 channels
#pragma HLS PIPELINE II = 3
        ap_uint<32> px = in_img[i];
        for (int c = 0; c < 3; c++) {
            ap_uint<8> sub = px.range((c + 1) * 8 - 1, c * 8);
            enhance_t  v   = (enhance_t)sub / enhance_t(255.0);

            chunks[count] = enhance_to_bits(v);
            count++;

            if (count == 8) {
                ap_uint<128> w =
                    (chunks[7], chunks[6], chunks[5], chunks[4], chunks[3], chunks[2], chunks[1], chunks[0]);
                img_buf[word_idx++] = w;
                count               = 0;
            }
        }
    }
    // Flush remainder
    if (count > 0) {
        // Pad remainder with zeros
        for (int k = count; k < 8; k++) chunks[k] = 0;
        ap_uint<128> w_rem = (chunks[7], chunks[6], chunks[5], chunks[4], chunks[3], chunks[2], chunks[1], chunks[0]);
        img_buf[word_idx]  = w_rem;
    }
}

// Write output image from packed img_buf to out_img using per-line burst writes
void output_from_buf(mem_t* img_buf, ap_uint<32>* out_img, int height, int width) {
    const int   TILE_W = MAX_WIDTH;
    ap_uint<32> line_buf[TILE_W];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram

    auto quantize = [](enhance_t v) -> ap_uint<8> {
        v             = (v < enhance_t(0)) ? enhance_t(0) : (v > enhance_t(1)) ? enhance_t(1) : v;
        enhance_t tmp = v * enhance_t(255.0) + enhance_t(0.5);
        int       iv  = tmp.to_int();
        iv            = (iv < 0) ? 0 : (iv > 255) ? 255 : iv;
        return (ap_uint<8>)iv;
    };

    for (int r = 0; r < height; r++) {
        int base = r * width;
        for (int c = 0; c < width; c++) {
#pragma HLS PIPELINE II = 1
            int       idx   = base + c;
            enhance_t r_val = read_mem_enhance(img_buf, idx * 3 + 0);
            enhance_t g_val = read_mem_enhance(img_buf, idx * 3 + 1);
            enhance_t b_val = read_mem_enhance(img_buf, idx * 3 + 2);

            ap_uint<8> rr = quantize(r_val);
            ap_uint<8> gg = quantize(g_val);
            ap_uint<8> bb = quantize(b_val);

            ap_uint<32> px_out   = 0;
            px_out.range(23, 16) = bb;
            px_out.range(15, 8)  = gg;
            px_out.range(7, 0)   = rr;

            out_img[idx] = px_out;
        }
    }
}

// ================= Fused Convolution Block =================
// Fused DW + PW + optional ReLU + store (fusion for conv blocks)
// - Uses depthwise_3x3_stream + pointwise_1x1_stream
// - If store != nullptr && store_x == true, we read output pixels, apply relu,
// store into BRAM (store) and write the relu'd pixels back to the same output stream.
void fused_conv_block(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* dw_weights,
                      const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias, int in_ch, int out_ch,
                      int height, int width, mem_t* store = nullptr, bool store_x = false, bool apply_relu = false) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    // temp stream between depthwise and pointwise
    hls::stream<PixelFM16> temp_stream;
#pragma HLS STREAM variable = temp_stream depth = 4

    // second temp stream: pointwise writes here, this module consumes it and writes to 'out'
    hls::stream<PixelFM16> temp_stream2;
#pragma HLS STREAM variable = temp_stream2 depth = 4

    // Run depthwise (naive 3x3) -> writes into temp_stream
    depthwise_3x3_stream(in, temp_stream, dw_weights, dw_bias, height, width, in_ch);

    // Run pointwise 1x1: writes into temp_stream2 (NOT directly into 'out')
    pointwise_1x1_stream(temp_stream, temp_stream2, pw_weights, pw_bias, in_ch, out_ch, height, width);

    // Now consume temp_stream2 exactly once here, optionally store + apply ReLU,
    // and write the final pixels to 'out'.
    int npix = height * width;

    for (int i = 0; i < npix; i++) {
        PixelFM16 p = temp_stream2.read();  // read what pointwise wrote

        // Always apply ReLU to outputs if requested
        if (apply_relu) {
            for (int c = 0; c < out_ch; c++) {
                fm_t v  = p.ch[c];
                p.ch[c] = (v > fm_t(0)) ? v : fm_t(0);
            }
        }

        // If requested, store the (possibly ReLU'd) outputs to DDR (channel-major)
        if (store != nullptr && store_x) {
            for (int c = 0; c < out_ch; c++) {
                write_mem_fm(store, c * npix + i, p.ch[c]);
            }
        }

        // Zero remaining channels for cleanliness
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < 16; c++) p.ch[c] = (c < out_ch) ? p.ch[c] : fm_t(0);

        out.write(p);
    }

#ifndef __SYNTHESIS__
    // Drain any leftover data in the internal temp streams (simulation only)
    PixelFM16 __tmp_local;
    while (!temp_stream.empty()) temp_stream.read(__tmp_local);
    while (!temp_stream2.empty()) temp_stream2.read(__tmp_local);
#endif
}

// DDR-backed version: read lowres from DDR (or ignore 'in'), compute DW+PW and store outputs into DDR.
// This variant does not expose streams at top-level, preventing illegal FIFO connections.
void fused_conv_block_ddr(mem_t* lowres_ddr, mem_t* store, const fixed_t* dw_weights, const fixed_t* dw_bias,
                          const fixed_t* pw_weights, const fixed_t* pw_bias, int in_ch, int out_ch, int height,
                          int width, bool apply_relu = false) {
#pragma HLS INLINE off

    hls::stream<PixelFM16> temp_stream;
#pragma HLS STREAM variable = temp_stream depth = 4

    hls::stream<PixelFM16> temp_stream2;
#pragma HLS STREAM variable = temp_stream2 depth = 4

    // Depthwise from DDR -> temp_stream
    depthwise_3x3_ddr(lowres_ddr, temp_stream, dw_weights, dw_bias, in_ch, height, width);

    // Pointwise: temp_stream -> temp_stream2
    pointwise_1x1_stream(temp_stream, temp_stream2, pw_weights, pw_bias, in_ch, out_ch, height, width);

    // Consume temp_stream2 and write to DDR store (apply ReLU if requested)
    int npix = height * width;

    for (int i = 0; i < npix; i++) {
        PixelFM16 p = temp_stream2.read();

        if (apply_relu) {
            for (int c = 0; c < out_ch; c++) {
                fm_t v  = p.ch[c];
                p.ch[c] = (v > fm_t(0)) ? v : fm_t(0);
            }
        }

        for (int c = 0; c < out_ch; c++) {
#pragma HLS UNROLL factor = 1
            write_mem_fm(store, c * npix + i, p.ch[c]);
        }
    }

#ifndef __SYNTHESIS__
    // Drain any leftover data in the internal temp streams (simulation only)
    PixelFM16 __tmp_local2;
    while (!temp_stream.empty()) temp_stream.read(__tmp_local2);
    while (!temp_stream2.empty()) temp_stream2.read(__tmp_local2);
#endif
}

// DDR -> stream variant: read lowres from DDR, run DW+PW and emit stream (no dummy FIFO)
void fused_conv_block_ddr_to_stream(mem_t* lowres_ddr, hls::stream<PixelFM16>& out, const fixed_t* dw_weights,
                                    const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias,
                                    int in_ch, int out_ch, int height, int width, bool apply_relu = false) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_dw;
#pragma HLS STREAM variable = s_dw depth = 4

    hls::stream<PixelFM16> s_pw;
#pragma HLS STREAM variable = s_pw depth = 4

    // Depthwise from DDR -> s_dw
    depthwise_3x3_ddr(lowres_ddr, s_dw, dw_weights, dw_bias, in_ch, height, width);

    // Pointwise: s_dw -> s_pw
    pointwise_1x1_stream(s_dw, s_pw, pw_weights, pw_bias, in_ch, out_ch, height, width);

    int npix = height * width;

    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s_pw.read();

        if (apply_relu) {
            for (int c = 0; c < out_ch; c++) {
                if (p.ch[c] < fm_t(0)) p.ch[c] = fm_t(0);
            }
        }

        for (int c = 0; c < 16; c++)
#pragma HLS UNROLL factor = 1
            p.ch[c] = (c < out_ch) ? p.ch[c] : fm_t(0);
        out.write(p);
    }
}

// 减少stream：融合add和conv
void fused_add_conv(hls::stream<PixelFM16>& in_pw, hls::stream<PixelFM16>& out_pw, mem_t* store_ddr, int low_npix,
                    int low_height, int low_width, const fixed_t* dw_weights, const fixed_t* dw_bias,
                    const fixed_t* pw_weights, const fixed_t* pw_bias, int in_ch, int out_ch, bool apply_relu) {
    #pragma HLS INLINE off
    #pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_cat("s_cat");
    #pragma HLS STREAM variable=s_cat depth=64  // 小depth

    // add操作
    {
        for (int i = 0; i < low_npix; i++) {
            #pragma HLS PIPELINE II=1
            PixelFM16 px_in = in_pw.read();
            PixelFM16 px_store;
            for (int c = 0; c < in_ch; c++) {
                #pragma HLS UNROLL factor=4
                px_store.ch[c] = read_mem_fm(store_ddr, i * in_ch + c);
                px_in.ch[c] += px_store.ch[c];
            }
            s_cat.write(px_in);
        }
    }

    // 直接conv
    fused_conv_block(s_cat, out_pw, dw_weights, dw_bias, pw_weights, pw_bias, in_ch, out_ch, low_height, low_width,
                     nullptr, false, apply_relu);
}

// ================= Top-Level Function =================
// Top-level: zero_dce_accel - with 12x downsampling
void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // DDR buffers (must be allocated in PS and their base addrs passed in)
                    mem_t* lowres_ddr,         // packed: 8 x 16-bit per 128-bit word. layout: c*low_npix + pix (packed)
                    mem_t* x1_store_ddr,       // packed store
                    mem_t* x2_store_ddr,       // packed store
                    mem_t* x3_store_ddr,       // packed store
                    mem_t* curve_buf_low_ddr,  // packed enhance_t
                    mem_t* curve_buf_high_ddr,  // packed enhance_t
                    mem_t* img_buf_ddr,         // packed enhance_t
                    int height, int width) {
#ifndef __SYNTHESIS__
    printf("DEBUG: Entering zero_dce_accel with H=%d, W=%d\n", height, width);
#endif
    // ================= AXI Interface Pragmas =================
    #pragma HLS INTERFACE ap_ctrl_hs port=return
    #pragma HLS INTERFACE s_axilite port=return bundle=control
    
    #pragma HLS INTERFACE s_axilite port=height bundle=control
    #pragma HLS INTERFACE s_axilite port=width bundle=control

    #pragma HLS INTERFACE m_axi port=in_img offset=slave bundle=gmem0 depth=DEPTH_HIGHRES
    #pragma HLS INTERFACE s_axilite port=in_img bundle=control

    #pragma HLS INTERFACE m_axi port=out_img offset=slave bundle=gmem1 depth=DEPTH_HIGHRES
    #pragma HLS INTERFACE s_axilite port=out_img bundle=control

    #pragma HLS INTERFACE m_axi port=lowres_ddr offset=slave bundle=gmem2 depth=DEPTH_LOWRES
    #pragma HLS INTERFACE s_axilite port=lowres_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=x1_store_ddr offset=slave bundle=gmem3 depth=DEPTH_LOWRES
    #pragma HLS INTERFACE s_axilite port=x1_store_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=x2_store_ddr offset=slave bundle=gmem4 depth=DEPTH_LOWRES
    #pragma HLS INTERFACE s_axilite port=x2_store_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=x3_store_ddr offset=slave bundle=gmem5 depth=DEPTH_LOWRES
    #pragma HLS INTERFACE s_axilite port=x3_store_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=curve_buf_low_ddr offset=slave bundle=gmem6 depth=DEPTH_CURVE_LOW
    #pragma HLS INTERFACE s_axilite port=curve_buf_low_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=curve_buf_high_ddr offset=slave bundle=gmem7 depth=DEPTH_HIGHRES
    #pragma HLS INTERFACE s_axilite port=curve_buf_high_ddr bundle=control

    #pragma HLS INTERFACE m_axi port=img_buf_ddr offset=slave bundle=gmem8 depth=DEPTH_HIGHRES
    #pragma HLS INTERFACE s_axilite port=img_buf_ddr bundle=control

// Force resource-sharing of convolution hardware: allow only one instance
// of the fused convolution implementations so HLS will time-multiplex calls
// and reuse the same logic instead of instantiating multiple large blocks.
// Request a single hardware instance for these functions so HLS will reuse logic
// #pragma HLS DATAFLOW
// #pragma HLS ALLOCATION function instances = fused_conv_block limit = 1
// #pragma HLS ALLOCATION function instances = fused_conv_block_ddr limit = 1
// #pragma HLS ALLOCATION function instances = fused_conv_block_ddr_to_stream limit = 1
// #pragma HLS ALLOCATION function instances = depthwise_3x3_ddr limit = 1
// #pragma HLS ALLOCATION function instances = depthwise_3x3_stream limit = 1
// #pragma HLS ALLOCATION function instances = fused_add_conv limit = 1
// #pragma HLS ALLOCATION function instances = pointwise_1x1_stream limit = 1


    // Apply partitioning to weight arrays (in function scope to satisfy HLS)
    // Optimization: Removed partitioning to reduce LUT usage (Mux complexity)
    // #pragma HLS ARRAY_PARTITION variable = e_conv1_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv2_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv3_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv4_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv5_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv6_point_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv7_point_w cyclic factor = 2 dim = 1

    // #pragma HLS ARRAY_PARTITION variable = e_conv1_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv2_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv3_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv4_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv5_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv6_depth_w cyclic factor = 2 dim = 1
    // #pragma HLS ARRAY_PARTITION variable = e_conv7_depth_w cyclic factor = 2 dim = 1

    // Enable task-level dataflow will be applied inside the processing branch
    // guards
    if (height > MAX_HEIGHT) height = MAX_HEIGHT;
    if (width > MAX_WIDTH) width = MAX_WIDTH;
    if (height <= 0 || width <= 0) return;

    int low_height = (height + 2) / 3;
    int low_width  = (width + 3) / 4;
    int low_npix   = low_height * low_width;
    int high_npix  = height * width;

    // ================= Stream Declarations =================
    // streams as before...
    hls::stream<PixelFM16> s0("s0");
// 减少 FIFO 深度以节省 LUT (SRL)
#pragma HLS STREAM variable = s0 depth = 4
    hls::stream<PixelFM16> s2("s2");
#pragma HLS STREAM variable = s2 depth = 4
    hls::stream<PixelFM16> s4("s4");
#pragma HLS STREAM variable = s4 depth = 4
    hls::stream<PixelFM16> s6("s6");
#pragma HLS STREAM variable = s6 depth = 4

    // Note: dummy streams for DDR-backed blocks will be declared locally
    // near each call to avoid illegal FIFO connections across modules.
    hls::stream<PixelFM16> s_x4_pw("s_x4_pw");
#pragma HLS STREAM variable = s_x4_pw depth = 4
    hls::stream<PixelFM16> s_x5_pw("s_x5_pw");
#pragma HLS STREAM variable = s_x5_pw depth = 4
    hls::stream<PixelFM16> s_x6_pw("s_x6_pw");
#pragma HLS STREAM variable = s_x6_pw depth = 4
    hls::stream<PixelFM16> s_curve_pw("s_curve_pw");
#pragma HLS STREAM variable = s_curve_pw depth = 4

    // ================= Main Processing Pipeline =================
    // 1) create lowres in DDR
    downsample_12x(in_img, lowres_ddr, low_height, low_width, height, width);

    // 2) fused conv blocks: process conv1..conv4 sequentially using DDR-backed lowres inputs
    // Guard calls by low_height/low_width to avoid generating streams with only reader/writer removed
    if (low_height > 0 && low_width > 0) {
        // Use DDR-backed fused blocks for the initial stages that operate on DDR buffers
        fused_conv_block_ddr(lowres_ddr, x1_store_ddr, e_conv1_depth_w, e_conv1_depth_b, e_conv1_point_w,
                             e_conv1_point_b, IMG_CHANNELS, NUM_FILTERS, low_height, low_width, true);

        fused_conv_block_ddr(x1_store_ddr, x2_store_ddr, e_conv2_depth_w, e_conv2_depth_b, e_conv2_point_w,
                             e_conv2_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width, true);

        fused_conv_block_ddr(x2_store_ddr, x3_store_ddr, e_conv3_depth_w, e_conv3_depth_b, e_conv3_point_w,
                             e_conv3_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width, true);

        {
#pragma HLS DATAFLOW
            // CONV4: DDR -> stream
            fused_conv_block_ddr_to_stream(x3_store_ddr, s_x4_pw, e_conv4_depth_w, e_conv4_depth_b, e_conv4_point_w,
                                           e_conv4_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width, true);

            // 融合add+conv
            fused_add_conv(s_x4_pw, s_x5_pw, x3_store_ddr, low_npix, low_height, low_width, e_conv5_depth_w,
                           e_conv5_depth_b, e_conv5_point_w, e_conv5_point_b, NUM_FILTERS, NUM_FILTERS, true);
            fused_add_conv(s_x5_pw, s_x6_pw, x2_store_ddr, low_npix, low_height, low_width, e_conv6_depth_w,
                           e_conv6_depth_b, e_conv6_point_w, e_conv6_point_b, NUM_FILTERS, NUM_FILTERS, true);
            fused_add_conv(s_x6_pw, s_curve_pw, x1_store_ddr, low_npix, low_height, low_width, e_conv7_depth_w,
                           e_conv7_depth_b, e_conv7_point_w, e_conv7_point_b, NUM_FILTERS, IMG_CHANNELS, false);

            // 3) curve and image buffers live in DDR now
            curve_to_buf(s_curve_pw, curve_buf_low_ddr, low_npix);
        }
        upsample_curves(curve_buf_low_ddr, curve_buf_high_ddr, low_height, low_width, height, width);
        input_to_img_buf(in_img, img_buf_ddr, high_npix);
        enhance_image(img_buf_ddr, curve_buf_high_ddr, height, width);
        output_from_buf(img_buf_ddr, out_img, height, width);
    } else {
        // Fallback: avoid calling conv chain when low res is empty. Use neutral (zero) curves.
        for (int i = 0; i < high_npix; i++) {
            for (int c = 0; c < IMG_CHANNELS; c++) {
                write_mem_enhance(curve_buf_high_ddr, i * 3 + c, enhance_t(0));
            }
        }

        input_to_img_buf(in_img, img_buf_ddr, high_npix);
        enhance_image(img_buf_ddr, curve_buf_high_ddr, height, width);
        output_from_buf(img_buf_ddr, out_img, height, width);
    }

#ifndef __SYNTHESIS__
    // Drain top-level dummy DDR streams in C-simulation to avoid "leftover data" warnings.
    PixelFM16 __tmp_ddr;

#    if 1
    // Also drain other top-level streams used in simulation to ensure nothing is left
    // These reads are for C-simulation only and are excluded from synthesis.
    while (!s0.empty()) s0.read(__tmp_ddr);
    while (!s2.empty()) s2.read(__tmp_ddr);
    while (!s4.empty()) s4.read(__tmp_ddr);
    while (!s6.empty()) s6.read(__tmp_ddr);
    while (!s_x4_pw.empty()) s_x4_pw.read(__tmp_ddr);
    while (!s_x5_pw.empty()) s_x5_pw.read(__tmp_ddr);
    while (!s_x6_pw.empty()) s_x6_pw.read(__tmp_ddr);
    while (!s_curve_pw.empty()) s_curve_pw.read(__tmp_ddr);
#    endif

#endif
}

