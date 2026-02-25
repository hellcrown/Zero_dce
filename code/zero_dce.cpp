// zero_dce.cpp
// Optimized for Zynq-7020 with skip-zero, systolic array, layer fusion

#include "zero_dce.h"

#include <hls_math.h>

#include <algorithm>
#include <cmath>
#include <cstdio>

#include "ap_fixed.h"
#include "ap_int.h"
#include "hls_stream.h"
#include "weights_fixed_pruned.h"  // assumes pruned fixed_t weights (small values zeroed)

// 增加参数化深度宏 (基于MAX_*计算安全值)
// Align interface depths with testbench allocations
#define SAFE_DEPTH_LOW DEPTH_LOWRES
#define SAFE_DEPTH_CURVE_LOW DEPTH_CURVE_LOW
#define SAFE_DEPTH_HIGH DEPTH_HIGHRES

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
inline fm_t        read_mem_fm(const mem_t* mem, int idx);
inline void        write_mem_enhance(mem_t* mem, int idx, enhance_t val);
inline enhance_t   read_mem_enhance(const mem_t* mem, int idx);
// pack helper forward declarations
void pack_16_to_128(hls::stream<enhance_t>& in_str, hls::stream<ap_uint<128>>& out_str, int total_elements);
void write_128_stream_to_ddr(hls::stream<ap_uint<128>>& in_str, mem_t* curve_buf, int num_words);

// ================= tanh LUT (static 256 entries) =================
// Range: input x in [-2,2] sampled at x = -2 + 4*i/255
static enhance_t tanh_table[256] = {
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
#pragma HLS BIND_STORAGE variable = tanh_table type = ram_2p impl = bram
    // Partition table to allow concurrent reads from unrolled loops
    // #pragma HLS ARRAY_PARTITION variable = tanh_table complete

    if (x <= fm_t(-2.0)) return tanh_table[0];
    if (x >= fm_t(2.0)) return tanh_table[255];

    fm_t pos = (x + fm_t(2.0)) * fm_t(63.75);
    int  idx = pos.to_int();
    if (idx < 0) idx = 0;
    if (idx > 254) idx = 254;

    fm_t frac = pos - fm_t(idx);
    // read v0 and v1 from separate ROM copies to allow concurrent reads
    enhance_t v0   = tanh_table[idx];
    enhance_t v1   = tanh_table[idx + 1];
    enhance_t diff = v1 - v0;

    // Explicitly use DSP for multiplication to improve timing
    enhance_t product;
#pragma HLS BIND_OP variable = product op = mul impl = dsp
    product = diff * (enhance_t)frac;

    enhance_t interp = v0 + product;

    return interp;
}

// ================= Downsampling Function =================
void downsample_12x(const ap_uint<32>* in_img, mem_t* lowres_ddr, int out_height, int out_width, int height,
                    int width) {
#pragma HLS INLINE off
    // 引入行缓存，先进行整行突发读取，再从 BRAM 中采样，避免在 DDR 上随机读取

    // 假设 width 不超过 MAX_WIDTH
    const int   WORDS_PER_ROW = (MAX_WIDTH + 1) / 2;  // 每个32-bit含2像素
    ap_uint<32> row_buffer[WORDS_PER_ROW];
#pragma HLS BIND_STORAGE variable = row_buffer type = ram_1p impl = bram

    int low_idx = 0;
    for (int i = 0; i < out_height; i++) {
        // 计算原图行索引 (近似等分采样)
        int src_r = i * (height / out_height);

        // 整行突发读取到 BRAM（按32-bit word）
        int row_start_addr = (src_r * width) / 2;
        int row_words      = (width + 1) / 2;  // 使用运行时 width，支持奇数宽度
        for (int w = 0; w < row_words; w++) {
#pragma HLS PIPELINE II = 1
            row_buffer[w] = in_img[row_start_addr + w];
        }

        // 从 BRAM 采样
        for (int j = 0; j < out_width; j++) {
#pragma HLS PIPELINE II = 3
            int         src_c  = j * (width / out_width);
            ap_uint<32> word32 = row_buffer[src_c / 2];
            // Pixel 0 应位于低 16 位，先取出 raw，然后进行字节交换
            ap_uint<16> pix16_raw =
                (src_c % 2 == 0) ? (ap_uint<16>)word32.range(15, 0) : (ap_uint<16>)word32.range(31, 16);
            // 字节交换
            ap_uint<16> pix16 = (pix16_raw.range(7, 0), pix16_raw.range(15, 8));

            // 直接按原始逻辑展开到 8-bit 再归一化
            fm_t r = (fm_t)((pix16 >> 11) & 0x1F) / fm_t(31.0);
            fm_t g = (fm_t)((pix16 >> 5) & 0x3F) / fm_t(63.0);
            fm_t b = (fm_t)(pix16 & 0x1F) / fm_t(31.0);

            // 打包为两个128-bit 字中的第一个，第二个置0（复用原有 lowres 格式）
            ap_uint<128> w0 = 0;
            ap_uint<128> w1 = 0;
            for (int c = 0; c < 8; c++) {
#pragma HLS UNROLL factor = 1
                fm_t v                        = (c == 0) ? r : (c == 1) ? g : (c == 2) ? b : fm_t(0);
                w0.range(c * 16 + 15, c * 16) = fm_to_bits(v);
            }
            for (int c = 0; c < 8; c++) {
#pragma HLS UNROLL factor = 1
                w1.range(c * 16 + 15, c * 16) = fm_to_bits(fm_t(0));
            }
            lowres_ddr[low_idx * 2]     = w0;
            lowres_ddr[low_idx * 2 + 1] = w1;
            low_idx++;
        }
    }
}

// Wrapper to align with DDR-first flow naming
void downsample_to_ddr(const ap_uint<32>* in_img, mem_t* lowres_ddr, int height, int width, int out_height,
                       int out_width) {
#pragma HLS INLINE off
    downsample_12x(in_img, lowres_ddr, out_height, out_width, height, width);
}

// ================= Upsampling Function =================
void upsample_curves(const mem_t* curve_buf_low, mem_t* curve_buf_high, int low_h, int low_w, int high_h, int high_w) {
#pragma HLS INLINE off

    const int CH = IMG_CHANNELS;  // 3

    // 行缓冲：存储 low-res 当前一行
    enhance_t line_buf[MAX_LOW_W][CH];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf complete dim = 2

    int scale_h = (high_h + low_h - 1) / low_h;
    int scale_w = (high_w + low_w - 1) / low_w;

    int low_row        = -1;
    int target_low_row = 0;
    int row_cnt        = 0;

    // --- 修改点 1: 定义写缓存变量 ---
    ap_uint<16> pack_cache[8];
#pragma HLS ARRAY_PARTITION variable = pack_cache complete
    int pack_cnt = 0;
    int word_idx = 0;  // DDR 的 128-bit 字地址索引
    // ----------------------------

    for (int hi = 0; hi < high_h; hi++) {
        int safe_low_row = (target_low_row >= low_h) ? (low_h - 1) : target_low_row;

        // 读入新行 logic 保持不变
        if (safe_low_row != low_row) {
            low_row = safe_low_row;
            for (int c = 0; c < CH; c++) {
#pragma HLS PIPELINE II = 1
                for (int lw = 0; lw < low_w; lw++) {
                    int src_idx     = (low_row * low_w + lw) * CH + c;
                    line_buf[lw][c] = read_mem_enhance(curve_buf_low, src_idx);
                }
            }
        }

        int target_low_col = 0;
        int col_cnt        = 0;

        for (int hj = 0; hj < high_w; hj++) {
            // #pragma HLS PIPELINE II = 1
            int safe_low_col = (target_low_col >= low_w) ? (low_w - 1) : target_low_col;

            for (int c = 0; c < CH; c++) {
#pragma HLS UNROLL factor = 1
                enhance_t v = line_buf[safe_low_col][c];

                // --- 修改点 2: 写入缓存而不是直接写 DDR ---
                pack_cache[pack_cnt] = enhance_to_bits(v);
                pack_cnt++;

                // 攒满 8 个 (128-bit)，执行一次 Burst Write
                if (pack_cnt == 8) {
                    ap_uint<128> val_out;
                    for (int k = 0; k < 8; k++) {
                        val_out.range(k * 16 + 15, k * 16) = pack_cache[k];
                    }
                    curve_buf_high[word_idx] = val_out;  // 纯写操作，无 Read
                    word_idx++;
                    pack_cnt = 0;
                }
                // ----------------------------------------
            }

            col_cnt++;
            if (col_cnt == scale_w) {
                target_low_col++;
                col_cnt = 0;
            }
        }

        row_cnt++;
        if (row_cnt == scale_h) {
            target_low_row++;
            row_cnt = 0;
        }
    }

    // --- 修改点 3: 处理剩余的尾部数据 (Flush) ---
    if (pack_cnt > 0) {
        ap_uint<128> val_out = 0;
        for (int k = 0; k < pack_cnt; k++) {
            val_out.range(k * 16 + 15, k * 16) = pack_cache[k];
        }
        // 剩余部分补 0 即可，因为后面读取时不会用到
        curve_buf_high[word_idx] = val_out;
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

// ================= Depthwise 3x3 Stream (LineBuffer II=1 Template) =================
template <int MAX_W, int CH>
void depthwise_3x3_linebuffer(hls::stream<PixelFM_t<CH>>& in_stream, hls::stream<PixelFM_t<CH>>& out_stream,
                              const fixed_t* weights, const fixed_t* bias, int height, int width, int active_channels) {
#pragma HLS INLINE off

    // 1. Line Buffer and 3x3 Window
    static PixelFM_t<CH> line_buf[2][MAX_W];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf complete dim = 1

    PixelFM_t<CH> window[3][3];
#pragma HLS ARRAY_PARTITION variable = window complete dim = 0

    // 2. Core pipeline over pixels (with one extra row/col to flush)
    for (int r = 0; r < height + 1; r++) {
        for (int c = 0; c < width + 1; c++) {
            // #pragma HLS PIPELINE II

            // A. shift window left
            for (int ch = 0; ch < CH; ch++) {
#pragma HLS UNROLL factor = 2
                for (int i = 0; i < 3; i++) {
                    window[i][0].ch[ch] = window[i][1].ch[ch];
                    window[i][1].ch[ch] = window[i][2].ch[ch];
                }
            }

            // B. read new pixel (or zero pad)
            PixelFM_t<CH> new_pixel;
            if (r < height && c < width) {
                new_pixel = in_stream.read();
            } else {
                for (int ch = 0; ch < CH; ch++) new_pixel.ch[ch] = fm_t(0);
            }

            PixelFM_t<CH> top_pixel = (r > 1 && c < width) ? line_buf[0][c] : PixelFM_t<CH>{0};
            PixelFM_t<CH> mid_pixel = (r > 0 && c < width) ? line_buf[1][c] : PixelFM_t<CH>{0};

            if (c < width) {
                line_buf[0][c] = mid_pixel;
                line_buf[1][c] = new_pixel;
            }

            for (int ch = 0; ch < CH; ch++) {
#pragma HLS UNROLL factor = 2
                window[0][2].ch[ch] = top_pixel.ch[ch];
                window[1][2].ch[ch] = mid_pixel.ch[ch];
                window[2][2].ch[ch] = new_pixel.ch[ch];
            }

            // C. compute when center is valid
            if (r >= 1 && c >= 1) {
                PixelFM_t<CH> out_pixel;

                for (int ch = 0; ch < CH; ch++) {
#pragma HLS UNROLL factor = 2
                    if (ch < active_channels) {
                        fm_t acc    = (fm_t)bias[ch];
                        int  w_base = ch * 9;

                        for (int wy = 0; wy < 3; wy++) {
                            for (int wx = 0; wx < 3; wx++) {
                                fm_t val = window[wy][wx].ch[ch];
                                fm_t w   = (fm_t)weights[w_base + wy * 3 + wx];
                                acc += val * w;
                            }
                        }
                        out_pixel.ch[ch] = (acc > fm_t(0)) ? acc : fm_t(0);
                    } else {
                        out_pixel.ch[ch] = fm_t(0);
                    }
                }
                out_stream.write(out_pixel);
            }
        }
    }
}

// Thin wrapper to keep legacy signature and instantiate template with compile-time sizes
void depthwise_3x3_stream(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* weights,
                          const fixed_t* bias, int height, int width, int channels) {
    depthwise_3x3_linebuffer<LOW_TILE_W, 16>(in, out, weights, bias, height, width, channels);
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
#pragma HLS BIND_STORAGE variable = local_out type = ram_1p impl = bram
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
// void enhance_image(mem_t* img_buf, mem_t* curve_buf, int height, int width) {
// #pragma HLS INLINE off

//     int npix           = height * width;
//     int total_elements = npix * 3;
//     int num_words      = (total_elements + 7) / 8;

//     for (int w = 0; w < num_words; w++) {
//         ap_uint<128> data_img = img_buf[w];
//         ap_uint<128> data_crv = curve_buf[w];
//         ap_uint<128> data_out = 0;

//         for (int k = 0; k < 8; k++) {
//             // Serial processing to save area.
//             // HLS will use a single DSP block for the quadratic iteration across all 8 scalar pairs.
//             // Disabling pipeline forces sequential execution -> minimum area.
// // #pragma HLS PIPELINE off

//             if (w * 8 + k >= total_elements) break;

//             // Extract 16 bits. Since k is loop variable, HLS generates a Mux (cheaper than shifter)
//             ap_uint<16> raw_img = data_img.range(k * 16 + 15, k * 16);
//             ap_uint<16> raw_crv = data_crv.range(k * 16 + 15, k * 16);

//             enhance_t x = bits_to_enhance(raw_img);
//             enhance_t r = bits_to_enhance(raw_crv);

//             for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
//                 // x + r * x * (x - 1)
//                 // This complex expression will be mapped to DSPs.
//                 // Since this loop is inside the serial k loop, we instantiate ONLY 1 set of DSPs for the whole
//                 // function.
// #pragma HLS PIPELINE off
//                 x = x + r * x * (x - enhance_t(1));
//             }

//             if (x < enhance_t(0))
//                 x = enhance_t(0);
//             else if (x > enhance_t(1))
//                 x = enhance_t(1);

//             data_out.range(k * 16 + 15, k * 16) = enhance_to_bits(x);
//         }
//         img_buf[w] = data_out;
//     }
// }

// ================= Image Enhancement =================
void enhance_image(fm_t* img_buf, mem_t* curve_buf, int height, int width) {
#pragma HLS INLINE off
    int npix = height * width;
    for (int i = 0; i < npix; i++) {
        for (int c = 0; c < 3; c++) {
            enhance_t x = img_buf[i * 3 + c];
            enhance_t r = read_mem_enhance(curve_buf, i * 3 + c);
            for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
                x = x + r * x * (x - enhance_t(1));
            }
            img_buf[i * 3 + c] = x;
        }
    }
}

// ================= Helper Functions =================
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

inline fm_t read_mem_fm(const mem_t* mem, int idx) {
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

inline enhance_t read_mem_enhance(const mem_t* mem, int idx) {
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
#pragma HLS PIPELINE II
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
void write_and_store_ddr(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, mem_t* store, int npix, bool do_store,
                         bool do_forward) {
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
// #pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> temp_s1("dw_to_pw_stream");
#pragma HLS STREAM variable = temp_s1 depth = 4
#pragma HLS BIND_STORAGE variable = temp_s1 type = fifo impl = bram

    hls::stream<PixelFM16> temp_s2("pw_to_act_stream");
#pragma HLS STREAM variable = temp_s2 depth = 4
#pragma HLS BIND_STORAGE variable = temp_s2 type = fifo impl = bram

    depthwise_3x3_stream(in, temp_s1, dw_weights, dw_bias, height, width, in_ch);
    pointwise_1x1_stream(temp_s1, temp_s2, pw_weights, pw_bias, in_ch, out_ch, height, width);

    int npix = height * width;
    activation_and_pack(temp_s2, out, npix, out_ch, apply_relu);
}

// ================= Buffer Conversion Helpers =================

void curve_to_buf(hls::stream<PixelFM16>& s_curve_pw, mem_t* curve_buf, int npix) {
    static const enhance_t rgb_gain[3] = {enhance_t(1.0), enhance_t(0.92), enhance_t(1.05)};

    // Intermediate streams for DATAFLOW: compute -> pack -> DDR write
    hls::stream<enhance_t> s_enh;
#pragma HLS STREAM variable = s_enh depth = 32
#pragma HLS BIND_STORAGE variable = s_enh type = fifo impl = bram

    hls::stream<ap_uint<128>> s_words;
#pragma HLS STREAM variable = s_words depth = 16
#pragma HLS BIND_STORAGE variable = s_words type = fifo impl = bram

    int total_elements = npix * 3;
    int num_words      = (total_elements + 7) / 8;

#pragma HLS DATAFLOW
    // 1) Compute stage: PixelFM16 -> enhance_t stream
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM16 p = s_curve_pw.read();
        for (int c = 0; c < 3; c++) {
#pragma HLS UNROLL factor = 3
            fm_t x = p.ch[c];
            if (x > fm_t(2.0)) x = fm_t(2.0);
            if (x < fm_t(-2.0)) x = fm_t(-2.0);
            enhance_t val = tanh_lut(x) * rgb_gain[c];
            s_enh.write(val);
        }
    }

    // 2) Pack stage: enhance_t stream -> 128-bit word stream
    pack_16_to_128(s_enh, s_words, total_elements);

    // 3) Write stage: 128-bit word stream -> DDR buffer
    write_128_stream_to_ddr(s_words, curve_buf, num_words);
}

// Pack helper: only does bit packing (no math), writes 128-bit words to stream
void pack_16_to_128(hls::stream<enhance_t>& in_str, hls::stream<ap_uint<128>>& out_str, int total_elements) {
    ap_uint<128> tmp_word = 0;
    int          pack_idx = 0;

    for (int i = 0; i < total_elements; i++) {
#pragma HLS PIPELINE II = 1
        enhance_t   v                       = in_str.read();
        ap_uint<16> b                       = enhance_to_bits(v);
        int         offset                  = pack_idx * 16;
        tmp_word.range(offset + 15, offset) = b;

        pack_idx++;
        if (pack_idx == 8 || i == total_elements - 1) {
            out_str.write(tmp_word);
            tmp_word = 0;
            pack_idx = 0;
        }
    }
}

// Write 128-bit words from stream into DDR buffer
void write_128_stream_to_ddr(hls::stream<ap_uint<128>>& in_str, mem_t* curve_buf, int num_words) {
    for (int w = 0; w < num_words; w++) {
#pragma HLS PIPELINE II = 1
        ap_uint<128> word = in_str.read();
        curve_buf[w]      = word;
    }
}

void input_to_img_buf(const ap_uint<32>* in_img, fm_t* img_buf, int height, int width) {
#pragma HLS INLINE off
    int npix        = height * width;
    int total_words = (npix + 1) / 2;  // 每个32-bit包含最多2个像素
    int buf_ptr     = 0;
Loop_Burst_Read:
    for (int w = 0; w < total_words; w++) {
        ap_uint<32> data = in_img[w];

        // ================== 新增调试打印 ==================
#ifndef __SYNTHESIS__
        if (w < 2) {  // 只打印前 2 个 Word 进行观察
            printf("\n[DEBUG HLS] Reading Word %d: 0x%08X\n", w, (unsigned int)data);
        }
#endif
        // ================================================
        for (int p = 0; p < 2; p++) {
            int pix_idx = w * 2 + p;
            if (pix_idx >= npix) break;

            // 1. 像素拆解 (对齐 Zynq VDMA: Pixel 0 在低 16 位)
            ap_uint<16> pix16_raw = (p == 0) ? (ap_uint<16>)data.range(15, 0) : (ap_uint<16>)data.range(31, 16);

            // 2. 字节交换（强制）：提取后立即交换高低字节以匹配板卡端序
            ap_uint<16> pix16 = (pix16_raw.range(7, 0), pix16_raw.range(15, 8));

            fm_t r = (fm_t)((pix16 >> 11) & 0x1F) / fm_t(31.0);
            fm_t g = (fm_t)((pix16 >> 5) & 0x3F) / fm_t(63.0);
            fm_t b = (fm_t)(pix16 & 0x1F) / fm_t(31.0);

// ================== 新增解析结果打印 ==================
#ifndef __SYNTHESIS__
            if (w < 2) {
                printf("  -> Pixel %d (pix16: 0x%04X): R_raw=%d, G_raw=%d, B_raw=%d (Float: R=%.2f, G=%.2f, B=%.2f)\n",
                       p, (unsigned int)pix16, (int)((pix16 >> 11) & 0x1F), (int)((pix16 >> 5) & 0x3F),
                       (int)(pix16 & 0x1F), (float)r, (float)g, (float)b);
            }
#endif
            // ================================================
            img_buf[buf_ptr++] = r;
            img_buf[buf_ptr++] = g;
            img_buf[buf_ptr++] = b;
        }
    }
}

void output_from_buf(fm_t* img_buf, ap_uint<32>* out_img, int height, int width) {
#pragma HLS INLINE off
    int         npix = height * width;
    ap_uint<16> pix_pair[2];
#pragma HLS ARRAY_PARTITION variable = pix_pair complete
    int pair_cnt = 0;
    int out_ptr  = 0;

    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 3
        // 读取增强后值（存储在 fm_t 数组中）
        enhance_t r_e = img_buf[i * 3 + 0];
        enhance_t g_e = img_buf[i * 3 + 1];
        enhance_t b_e = img_buf[i * 3 + 2];

        // 量化到 RGB565 的位宽（clamp + 四舍五入）
        enhance_t r_c = (r_e < enhance_t(0)) ? enhance_t(0) : ((r_e > enhance_t(1)) ? enhance_t(1) : r_e);
        enhance_t g_c = (g_e < enhance_t(0)) ? enhance_t(0) : ((g_e > enhance_t(1)) ? enhance_t(1) : g_e);
        enhance_t b_c = (b_e < enhance_t(0)) ? enhance_t(0) : ((b_e > enhance_t(1)) ? enhance_t(1) : b_e);

        ap_uint<16> pix16   = 0;
        pix16.range(15, 11) = (ap_uint<5>)((r_c * enhance_t(31.0) + enhance_t(0.5)).to_int());
        pix16.range(10, 5)  = (ap_uint<6>)((g_c * enhance_t(63.0) + enhance_t(0.5)).to_int());
        pix16.range(4, 0)   = (ap_uint<5>)((b_c * enhance_t(31.0) + enhance_t(0.5)).to_int());

        // 在写回 DDR 之前强制字节交换，恢复到板卡可识别的字节序
        pix_pair[pair_cnt++] = (pix16.range(7, 0), pix16.range(15, 8));

        if (pair_cnt == 2) {
            // 修正：Pixel 0 放在低 16 位，Pixel 1 放在高 16 位
            ap_uint<32> word32 = ((ap_uint<32>)pix_pair[1] << 16) | (ap_uint<32>)pix_pair[0];
            out_img[out_ptr++] = word32;  // 连续 Burst 写
            pair_cnt           = 0;
        }
    }

    // Flush 单数像素
    if (pair_cnt == 1) {
        ap_uint<32> word32  = 0;
        word32.range(15, 0) = pix_pair[0];
        out_img[out_ptr++]  = word32;
    }
}

// ================= Manual DDR Management Wrappers =================

// Read DDR (packed 16-channel per pixel) -> Stream
// 读取内存到流，适配 VDMA 32-bit 像素 [X R G B]，输出 PixelFM3
void read_mem_to_stream(const mem_t* in_img, hls::stream<PixelFM3>& out_str, int height, int width) {
    int npix = height * width;
    for (int i = 0; i < (npix + 3) / 4; i++) {
#pragma HLS PIPELINE II = 4
        mem_t val = in_img[i];
        for (int j = 0; j < 4; j++) {
            if (i * 4 + j < npix) {
                ap_uint<32> pixel32 = val.range(j * 32 + 31, j * 32);
                PixelFM3    p;
                // OV5640 / VDMA 小端：LSB = R, 中位 = G, MSB = B
                p.ch[0] = (fm_t)((ap_uint<8>)pixel32.range(7, 0)) / fm_t(255.0);    // R
                p.ch[1] = (fm_t)((ap_uint<8>)pixel32.range(15, 8)) / fm_t(255.0);   // G
                p.ch[2] = (fm_t)((ap_uint<8>)pixel32.range(23, 16)) / fm_t(255.0);  // B
                out_str.write(p);
            }
        }
    }
}

// 原始接口：读取内存到流（packed 16-channel per pixel）-> Stream
void read_mem_to_stream(const mem_t* in_ddr, hls::stream<PixelFM16>& out, int npix) {
    // #pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II
        ap_uint<128> w0 = in_ddr[i * 2];
        ap_uint<128> w1 = in_ddr[i * 2 + 1];

        PixelFM16 p;
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b = w0.range(c * 16 + 15, c * 16);
            p.ch[c]       = bits_to_fm(b);
        }
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b = w1.range(c * 16 + 15, c * 16);
            p.ch[c + 8]   = bits_to_fm(b);
        }
        out.write(p);
    }
}

// Read Two DDRs -> Add -> Stream
void read_add_mems_to_stream(const mem_t* m1, const mem_t* m2, hls::stream<PixelFM16>& out, int npix) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1

        ap_uint<128> w1_0 = m1[i * 2];
        ap_uint<128> w1_1 = m1[i * 2 + 1];

        ap_uint<128> w2_0 = m2[i * 2];
        ap_uint<128> w2_1 = m2[i * 2 + 1];

        PixelFM16 p;
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b1 = w1_0.range(c * 16 + 15, c * 16);
            ap_uint<16> b2 = w2_0.range(c * 16 + 15, c * 16);
            p.ch[c]        = bits_to_fm(b1) + bits_to_fm(b2);
        }
        for (int c = 0; c < 8; c++) {
            ap_uint<16> b1 = w1_1.range(c * 16 + 15, c * 16);
            ap_uint<16> b2 = w2_1.range(c * 16 + 15, c * 16);
            p.ch[c + 8]    = bits_to_fm(b1) + bits_to_fm(b2);
        }
        out.write(p);
    }
}

// Write Stream -> DDR (packed 16-channel per pixel)
// 写流到内存，适配 VDMA 32-bit 像素 [X R G B]，输入 PixelFM3
void write_stream_to_mem(hls::stream<PixelFM3>& in_str, mem_t* out_img, int height, int width) {
    int npix = height * width;
    for (int i = 0; i < (npix + 3) / 4; i++) {
#pragma HLS PIPELINE II = 4
        mem_t val = 0;
        for (int j = 0; j < 4; j++) {
            if (i * 4 + j < npix) {
                PixelFM3    p       = in_str.read();
                ap_uint<32> pixel32 = 0;
                // Pack in same small-endian order: bits[7:0]=R, [15:8]=G, [23:16]=B
                pixel32.range(7, 0)            = (ap_uint<8>)(p.ch[0] * fm_t(255.0));  // R
                pixel32.range(15, 8)           = (ap_uint<8>)(p.ch[1] * fm_t(255.0));  // G
                pixel32.range(23, 16)          = (ap_uint<8>)(p.ch[2] * fm_t(255.0));  // B
                pixel32.range(31, 24)          = 0xFF;                                 // Alpha/Reserved
                val.range(j * 32 + 31, j * 32) = pixel32;
            }
        }
        out_img[i] = val;
    }
}

// 原始接口：写流到内存（packed 16-channel per pixel）
void write_stream_to_mem(hls::stream<PixelFM16>& in, mem_t* out_ddr, int npix) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM16 p = in.read();

        ap_uint<128> w0 = 0;
        ap_uint<128> w1 = 0;
        for (int c = 0; c < 8; c++) {
            w0.range(c * 16 + 15, c * 16) = fm_to_bits(p.ch[c]);
        }
        for (int c = 0; c < 8; c++) {
            w1.range(c * 16 + 15, c * 16) = fm_to_bits(p.ch[c + 8]);
        }

        out_ddr[i * 2]     = w0;
        out_ddr[i * 2 + 1] = w1;
    }
}

// Skip connection combine op (element-wise add)
void concat_op(hls::stream<PixelFM16>& s1, hls::stream<PixelFM16>& s2, hls::stream<PixelFM16>& out, int n) {
    for (int i = 0; i < n; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM16 p1 = s1.read();
        PixelFM16 p2 = s2.read();
        PixelFM16 po;
        for (int c = 0; c < 16; c++) po.ch[c] = p1.ch[c] + p2.ch[c];
        out.write(po);
    }
}

// Wrapper for standard layer: DDR -> Conv -> DDR
void run_layer_ddr_to_ddr(const mem_t* in_ddr, mem_t* out_ddr, const fixed_t* dw_w, const fixed_t* dw_b,
                          const fixed_t* pw_w, const fixed_t* pw_b, int in_ch, int out_ch, int height, int width,
                          bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_in;
    hls::stream<PixelFM16> s_comp;
    hls::stream<PixelFM16> s_dummy;

#pragma HLS STREAM variable = s_in depth = IN_STREAM_DEPTH
#pragma HLS STREAM variable = s_comp depth = 16
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_in type = fifo impl = bram
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = lutram
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = lutram

    int npix = height * width;
    read_mem_to_stream(in_ddr, s_in, npix);

    fused_conv_block(s_in, s_comp, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, apply_relu);

    write_and_store_ddr(s_comp, s_dummy, out_ddr, npix, true, false);
}

void run_layer_ddr_to_ddr_hidden(mem_t* mem_base, int in_off, int out_off, const fixed_t* dw_w, const fixed_t* dw_b,
                                 const fixed_t* pw_w, const fixed_t* pw_b, int in_ch, int out_ch, int height, int width,
                                 bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_in;
    hls::stream<PixelFM16> s_comp;
    hls::stream<PixelFM16> s_dummy;

#pragma HLS STREAM variable = s_in depth = IN_STREAM_DEPTH
#pragma HLS STREAM variable = s_comp depth = 16
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_in type = fifo impl = bram
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = lutram
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = lutram

    int npix = height * width;
    read_mem_to_stream(mem_base + in_off, s_in, npix);

    fused_conv_block(s_in, s_comp, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, apply_relu);

    write_and_store_ddr(s_comp, s_dummy, mem_base + out_off, npix, true, false);
}

// Wrapper for Skip Connection Layer: (Main + Skip) -> Conv -> DDR
void run_concat_layer_ddr(mem_t* mem_base, int main_off, int skip_off, int out_off, const fixed_t* dw_w,
                          const fixed_t* dw_b, const fixed_t* pw_w, const fixed_t* pw_b, int in_ch, int out_ch,
                          int height, int width, bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_sum;
    hls::stream<PixelFM16> s_comp;
    hls::stream<PixelFM16> s_dummy;

#pragma HLS STREAM variable = s_sum depth = IN_STREAM_DEPTH
#pragma HLS STREAM variable = s_comp depth = 16
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = bram
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = lutram
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = lutram

    int npix = height * width;
    read_add_mems_to_stream(mem_base + main_off, mem_base + skip_off, s_sum, npix);

    fused_conv_block(s_sum, s_comp, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, apply_relu);

    write_and_store_ddr(s_comp, s_dummy, mem_base + out_off, npix, true, false);
}

// Wrapper for Final Curve Layer: (Main + Skip) -> Conv -> CurveToBuf -> DDR
void run_curve_layer_ddr(const mem_t* main_ddr, const mem_t* skip_ddr, mem_t* out_ddr, const fixed_t* dw_w,
                         const fixed_t* dw_b, const fixed_t* pw_w, const fixed_t* pw_b, int in_ch, int out_ch,
                         int height, int width) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM16> s_sum;
    hls::stream<PixelFM16> s_curve_pw;

#pragma HLS STREAM variable = s_sum depth = 16
#pragma HLS STREAM variable = s_curve_pw depth = 16
#pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = bram
#pragma HLS BIND_STORAGE variable = s_curve_pw type = fifo impl = lutram

    int npix = height * width;
    read_add_mems_to_stream(main_ddr, skip_ddr, s_sum, npix);

    fused_conv_block(s_sum, s_curve_pw, dw_w, dw_b, pw_w, pw_b, in_ch, out_ch, height, width, false);

    curve_to_buf(s_curve_pw, out_ddr, npix);
}

// Wrapper for Upsample + Enhance + Output
void upsample_and_enhance(mem_t* curve_low, mem_t* curve_high, fm_t* img_buf, ap_uint<32>* in_img, ap_uint<32>* out_img,
                          int low_h, int low_w, int high_h, int high_w) {
#pragma HLS INLINE off
    int high_npix = high_h * high_w;

    upsample_curves(curve_low, curve_high, low_h, low_w, high_h, high_w);
    input_to_img_buf(in_img, img_buf, high_h, high_w);
    enhance_image(img_buf, curve_high, high_h, high_w);
    output_from_buf(img_buf, out_img, high_h, high_w);
}

// Optimization: Isolate scalar calculation to break critical path from AXI reads to all sub-modules
static void calc_low_dims(int height, int width, int& low_height, int& low_width) {
#pragma HLS INLINE off
    // Manual optimization for division to avoid slow divider/logic
    // (height + 2) / 3
    ap_uint<12> h_cast    = (ap_uint<12>)height;
    ap_uint<24> h_process = h_cast + 2;
    ap_uint<24> h_mul     = h_process * 21846;  // 1/3 approx 21846/65536
    low_height            = (int)(h_mul >> 16);

    // (width + 3) / 4 -> Shift
    low_width = (width + 3) >> 2;
}

// ================= Top-Level Function =================
void                            zero_dce_accel(ap_uint<32>* in_img,   // input image
                                               ap_uint<32>* out_img,  // output enhanced image
                                               // DDR buffers (must be allocated in PS and their base addrs passed in)
                                               mem_t* lowres_ddr,          // packed: 8 x 16-bit per 128-bit word
                                               mem_t* feature_maps,        // storage for x1..x6
                                               mem_t* curve_buf_low_ddr,   // packed enhance_t
                                               mem_t* curve_buf_high_ddr,  // packed enhance_t
                                               fm_t*  img_buf_ddr,         // packed enhance_t (fm_t elements)
                                               int height, int width) {
#pragma HLS INTERFACE s_axilite port = return bundle = control

#pragma HLS INTERFACE s_axilite port = height bundle = control
#pragma HLS INTERFACE s_axilite port = width bundle = control

#pragma HLS INTERFACE m_axi port = in_img offset = slave bundle = gmem0 depth = DEPTH_IMG
#pragma HLS INTERFACE s_axilite port = in_img bundle = control

#pragma HLS INTERFACE m_axi port = out_img offset = slave bundle = gmem0 depth = DEPTH_IMG
#pragma HLS INTERFACE s_axilite port = out_img bundle = control

#pragma HLS INTERFACE m_axi port = lowres_ddr offset = slave bundle = gmem1 depth = SAFE_DEPTH_LOW
#pragma HLS INTERFACE s_axilite port = lowres_ddr bundle = control

#pragma HLS INTERFACE m_axi port = feature_maps offset = slave bundle = gmem1 depth = SAFE_DEPTH_LOW * 6
#pragma HLS INTERFACE s_axilite port = feature_maps bundle = control

#pragma HLS INTERFACE m_axi port = curve_buf_low_ddr offset = slave bundle = gmem2 depth = SAFE_DEPTH_CURVE_LOW
#pragma HLS INTERFACE s_axilite port = curve_buf_low_ddr bundle = control

#pragma HLS INTERFACE m_axi port = curve_buf_high_ddr offset = slave bundle = gmem2 depth = SAFE_DEPTH_HIGH
#pragma HLS INTERFACE s_axilite port = curve_buf_high_ddr bundle = control

#pragma HLS INTERFACE m_axi port = img_buf_ddr offset = slave bundle                            = gmem2 depth = \
    SAFE_DEPTH_HIGH                                                          max_widen_bitwidth = 128
#pragma HLS INTERFACE s_axilite port = img_buf_ddr bundle = control

    // Defined offsets
    mem_t* x1_store_ddr = feature_maps;
    mem_t* x2_store_ddr = feature_maps + SAFE_DEPTH_LOW;
    mem_t* x3_store_ddr = feature_maps + 2 * SAFE_DEPTH_LOW;
    mem_t* x4_store_ddr = feature_maps + 3 * SAFE_DEPTH_LOW;
    mem_t* x5_store_ddr = feature_maps + 4 * SAFE_DEPTH_LOW;
    mem_t* x6_store_ddr = feature_maps + 5 * SAFE_DEPTH_LOW;

    // 强制资源复用 - REMOVED for Timing Optimization
    // #pragma HLS ALLOCATION function instances = run_layer_ddr_to_ddr limit = 1
#pragma HLS ALLOCATION function instances = run_layer_ddr_to_ddr_hidden limit = 1
    // #pragma HLS ALLOCATION function instances = run_concat_layer_ddr limit = 1
    // #pragma HLS ALLOCATION function instances = run_curve_layer_ddr limit = 1
    // #pragma HLS ALLOCATION function instances = depthwise_3x3_stream limit = 1
    // #pragma HLS ALLOCATION function instances = pointwise_1x1_stream limit = 1
    // #pragma HLS ALLOCATION function instances = fused_conv_block limit = 1
    if (height > MAX_HEIGHT) height = MAX_HEIGHT;
    if (width > MAX_WIDTH) width = MAX_WIDTH;
    if (height <= 0 || width <= 0) return;

    int low_height, low_width;
    // Break timing path by function call boundary
    calc_low_dims(height, width, low_height, low_width);

    // 1. Downsample
    downsample_to_ddr(in_img, lowres_ddr, height, width, low_height, low_width);

    if (low_height > 0 && low_width > 0) {
        // 2. Encoder Layers (Sequential)
        run_layer_ddr_to_ddr(lowres_ddr, x1_store_ddr, e_conv1_depth_w, e_conv1_depth_b, e_conv1_point_w,
                             e_conv1_point_b, IMG_CHANNELS, NUM_FILTERS, low_height, low_width, true);

        // Layer 2
        run_layer_ddr_to_ddr_hidden(feature_maps, 0, SAFE_DEPTH_LOW, e_conv2_depth_w, e_conv2_depth_b, e_conv2_point_w,
                                    e_conv2_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width, true);
        // Layer 3
        run_layer_ddr_to_ddr_hidden(feature_maps, SAFE_DEPTH_LOW, 2 * SAFE_DEPTH_LOW, e_conv3_depth_w, e_conv3_depth_b,
                                    e_conv3_point_w, e_conv3_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width,
                                    true);
        // Layer 4
        run_layer_ddr_to_ddr_hidden(feature_maps, 2 * SAFE_DEPTH_LOW, 3 * SAFE_DEPTH_LOW, e_conv4_depth_w,
                                    e_conv4_depth_b, e_conv4_point_w, e_conv4_point_b, NUM_FILTERS, NUM_FILTERS,
                                    low_height, low_width, true);

        // Layer 5 (Decoder 1)
        // main=x4 (3*off), skip=x3 (2*off), out=x5 (4*off)
        run_concat_layer_ddr(feature_maps, 3 * SAFE_DEPTH_LOW, 2 * SAFE_DEPTH_LOW, 4 * SAFE_DEPTH_LOW, e_conv5_depth_w,
                             e_conv5_depth_b, e_conv5_point_w, e_conv5_point_b, NUM_FILTERS, NUM_FILTERS, low_height,
                             low_width, true);

        // Layer 6 (Decoder 2)
        // main=x5 (4*off), skip=x2 (1*off), out=x6 (5*off)
        run_concat_layer_ddr(feature_maps, 4 * SAFE_DEPTH_LOW, 1 * SAFE_DEPTH_LOW, 5 * SAFE_DEPTH_LOW, e_conv6_depth_w,
                             e_conv6_depth_b, e_conv6_point_w, e_conv6_point_b, NUM_FILTERS, NUM_FILTERS, low_height,
                             low_width, true);

        // Final Curve Layer
        run_curve_layer_ddr(x6_store_ddr, x1_store_ddr, curve_buf_low_ddr, e_conv7_depth_w, e_conv7_depth_b,
                            e_conv7_point_w, e_conv7_point_b, NUM_FILTERS, IMG_CHANNELS, low_height, low_width);

        // 4. Upsample and Enhance
        upsample_and_enhance(curve_buf_low_ddr, curve_buf_high_ddr, img_buf_ddr, in_img, out_img, low_height, low_width,
                             height, width);
    } else {
        // Fallback (原始代码)
        // No explicitly defined fallback
    }
}
