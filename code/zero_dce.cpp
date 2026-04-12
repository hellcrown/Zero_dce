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
  // assumes pruned fixed_t weights (small values zeroed)

// 增加参数化深度宏 (基于MAX_*计算安全值)
// Align interface depths with testbench allocations
#define SAFE_DEPTH_LOWRES DEPTH_LOWRES_PIX
#define SAFE_DEPTH_FMAP DEPTH_FEATURE_MAP
#define SAFE_DEPTH_CURVE_LOW DEPTH_CURVE_LOW
#define SAFE_DEPTH_HIGH DEPTH_HIGHRES

// Stream depth for DATAFLOW FIFOs.
// Keep depth modest to control resource overhead.
#define IN_STREAM_DEPTH 8

// NOTE: Array partition pragmas for weight arrays are applied inside
// `zero_dce_accel` function scope (below) to satisfy HLS requirement that
// '#pragma HLS' appears in function scope.

// `zero_dce.h` supplies common typedefs, configuration macros and `mem_t`.

// ================= Data Structures =================
template <int CH>
struct PixelFM_t {
    fm_t ch[CH];
};

struct CurvePix3_t {
    enhance_t ch[3];
};

// 拆分为两种类型
using PixelFM3  = PixelFM_t<3>;   // 用于 downsample/curve/enhance 操作
using PixelFM32 = PixelFM_t<32>;  // 单层输出（32通道）
using PixelFM64 = PixelFM_t<64>;  // Concat 层输出（64通道）
using PixelFM   = PixelFM32;      // 默认单层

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
void upsample_curves_to_stream(const mem_t* curve_buf_low, hls::stream<CurvePix3_t>& curve_stream, int low_h,
                               int low_w, int high_h, int high_w);
void input_to_stream(const ap_uint<32>* in_img, hls::stream<PixelFM3>& out_str, int height, int width);
void enhance_image_stream(hls::stream<PixelFM3>& img_in, hls::stream<CurvePix3_t>& curve_in,
                          hls::stream<PixelFM3>& img_out, int npix);
void output_from_stream(hls::stream<PixelFM3>& in_str, ap_uint<32>* out_img, int height, int width);

// ================= tanh LUT (static 128 entries, reduced from 256) =================
// Range: input x in [-2,2] sampled at x = -2 + i * (4/127) for i=0..127
// Optimized for ~140% LUT utilization target with minimal quality impact
static enhance_t tanh_table[128] = {
    enhance_t(-0.96402758),  // x = -2.000000
    enhance_t(-0.96340770),  // x = -1.968504
    enhance_t(-0.96274250),  // x = -1.937008
    enhance_t(-0.96202860),  // x = -1.905512
    enhance_t(-0.96126230),  // x = -1.874016
    enhance_t(-0.96043970),  // x = -1.842520
    enhance_t(-0.95955640),  // x = -1.811024
    enhance_t(-0.95860770),  // x = -1.779528
    enhance_t(-0.95758850),  // x = -1.748031
    enhance_t(-0.95649330),  // x = -1.716535
    enhance_t(-0.95531610),  // x = -1.685039
    enhance_t(-0.95405030),  // x = -1.653543
    enhance_t(-0.95268870),  // x = -1.622047
    enhance_t(-0.95122340),  // x = -1.590551
    enhance_t(-0.94964570),  // x = -1.559055
    enhance_t(-0.94794600),  // x = -1.527559
    enhance_t(-0.94611370),  // x = -1.496063
    enhance_t(-0.94413700),  // x = -1.464567
    enhance_t(-0.94200300),  // x = -1.433071
    enhance_t(-0.93969760),  // x = -1.401575
    enhance_t(-0.93720520),  // x = -1.370079
    enhance_t(-0.93450860),  // x = -1.338583
    enhance_t(-0.93158880),  // x = -1.307087
    enhance_t(-0.92842500),  // x = -1.275591
    enhance_t(-0.92499460),  // x = -1.244094
    enhance_t(-0.92127280),  // x = -1.212598
    enhance_t(-0.91723230),  // x = -1.181102
    enhance_t(-0.91284290),  // x = -1.149606
    enhance_t(-0.90807150),  // x = -1.118110
    enhance_t(-0.90288160),  // x = -1.086614
    enhance_t(-0.89723300),  // x = -1.055118
    enhance_t(-0.89108140),  // x = -1.023622
    enhance_t(-0.88437810),  // x = -0.992126
    enhance_t(-0.87706980),  // x = -0.960630
    enhance_t(-0.86909830),  // x = -0.929134
    enhance_t(-0.86039980),  // x = -0.897638
    enhance_t(-0.85090490),  // x = -0.866142
    enhance_t(-0.84053810),  // x = -0.834646
    enhance_t(-0.82921760),  // x = -0.803150
    enhance_t(-0.81685520),  // x = -0.771654
    enhance_t(-0.80335600),  // x = -0.740157
    enhance_t(-0.78862000),  // x = -0.708661
    enhance_t(-0.77254290),  // x = -0.677165
    enhance_t(-0.75501700),  // x = -0.645669
    enhance_t(-0.73593220),  // x = -0.614173
    enhance_t(-0.71517780),  // x = -0.582677
    enhance_t(-0.69264530),  // x = -0.551181
    enhance_t(-0.66822970),  // x = -0.519685
    enhance_t(-0.64183150),  // x = -0.488189
    enhance_t(-0.61336040),  // x = -0.456693
    enhance_t(-0.58273790),  // x = -0.425197
    enhance_t(-0.54989910),  // x = -0.393701
    enhance_t(-0.51479570),  // x = -0.362205
    enhance_t(-0.47739880),  // x = -0.330709
    enhance_t(-0.43769990),  // x = -0.299213
    enhance_t(-0.39571310),  // x = -0.267717
    enhance_t(-0.35147630),  // x = -0.236220
    enhance_t(-0.30505180),  // x = -0.204724
    enhance_t(-0.25652680),  // x = -0.173228
    enhance_t(-0.20601280),  // x = -0.141732
    enhance_t(-0.15364390),  // x = -0.110236
    enhance_t(-0.09957487),  // x = -0.078740
    enhance_t(-0.04398012),  // x = -0.047244
    enhance_t( 0.01295972),  // x = -0.015748
    enhance_t( 0.07105427),  // x =  0.015748
    enhance_t( 0.13010460),  // x =  0.047244
    enhance_t( 0.18990450),  // x =  0.078740
    enhance_t( 0.25024180),  // x =  0.110236
    enhance_t( 0.31089980),  // x =  0.141732
    enhance_t( 0.37165910),  // x =  0.173228
    enhance_t( 0.43229880),  // x =  0.204724
    enhance_t( 0.49259760),  // x =  0.236220
    enhance_t( 0.55233540),  // x =  0.267717
    enhance_t( 0.61129470),  // x =  0.299213
    enhance_t( 0.66926170),  // x =  0.330709
    enhance_t( 0.72602730),  // x =  0.362205
    enhance_t( 0.78138860),  // x =  0.393701
    enhance_t( 0.83514990),  // x =  0.425197
    enhance_t( 0.88712400),  // x =  0.456693
    enhance_t( 0.93713390),  // x =  0.488189
    enhance_t( 0.98501430),  // x =  0.519685
    enhance_t( 0.99659980),  // x =  0.551181
    enhance_t( 0.99926610),  // x =  0.582677
    enhance_t( 0.99986120),  // x =  0.614173
    enhance_t( 0.99997170),  // x =  0.645669
    enhance_t( 0.99999410),  // x =  0.677165
    enhance_t( 0.99999880),  // x =  0.708661
    enhance_t( 0.99999980),  // x =  0.740157
    enhance_t( 1.00000000),  // x =  0.771654
    enhance_t( 1.00000000),  // x =  0.803150
    enhance_t( 1.00000000),  // x =  0.834646
    enhance_t( 1.00000000),  // x =  0.866142
    enhance_t( 1.00000000),  // x =  0.897638
    enhance_t( 1.00000000),  // x =  0.929134
    enhance_t( 1.00000000),  // x =  0.960630
    enhance_t( 1.00000000),  // x =  0.992126
    enhance_t( 1.00000000),  // x =  1.023622
    enhance_t( 1.00000000),  // x =  1.055118
    enhance_t( 1.00000000),  // x =  1.086614
    enhance_t( 1.00000000),  // x =  1.118110
    enhance_t( 1.00000000),  // x =  1.149606
    enhance_t( 1.00000000),  // x =  1.181102
    enhance_t( 1.00000000),  // x =  1.212598
    enhance_t( 1.00000000),  // x =  1.244094
    enhance_t( 1.00000000),  // x =  1.275591
    enhance_t( 1.00000000),  // x =  1.307087
    enhance_t( 1.00000000),  // x =  1.338583
    enhance_t( 1.00000000),  // x =  1.370079
    enhance_t( 1.00000000),  // x =  1.401575
    enhance_t( 1.00000000),  // x =  1.433071
    enhance_t( 1.00000000),  // x =  1.464567
    enhance_t( 1.00000000),  // x =  1.496063
    enhance_t( 1.00000000),  // x =  1.527559
    enhance_t( 1.00000000),  // x =  1.559055
    enhance_t( 1.00000000),  // x =  1.590551
    enhance_t( 1.00000000),  // x =  1.622047
    enhance_t( 1.00000000),  // x =  1.653543
    enhance_t( 1.00000000),  // x =  1.685039
    enhance_t( 1.00000000),  // x =  1.716535
    enhance_t( 1.00000000),  // x =  1.748031
    enhance_t( 1.00000000),  // x =  1.779528
    enhance_t( 1.00000000),  // x =  1.811024
    enhance_t( 1.00000000),  // x =  1.842520
    enhance_t( 1.00000000),  // x =  1.874016
    enhance_t( 1.00000000),  // x =  1.905512
    enhance_t( 1.00000000),  // x =  1.937008
    enhance_t( 1.00000000),  // x =  1.968504
    enhance_t( 1.00000000)   // x =  2.000000
};

static_assert(128 == (sizeof(tanh_table) / sizeof(tanh_table[0])), "tanh_table must have 128 entries");

// ================= tanh LUT Function =================
// tanh_lut: fixed-point only, linear interpolation

inline enhance_t tanh_lut(fm_t x) {
#pragma HLS INLINE
#pragma HLS BIND_STORAGE variable = tanh_table type = ram_2p impl = bram
    // Partition table to allow concurrent reads from unrolled loops
    // #pragma HLS ARRAY_PARTITION variable = tanh_table complete

    if (x <= fm_t(-2.0)) return tanh_table[0];
    if (x >= fm_t(2.0)) return tanh_table[127];

    fm_t pos = (x + fm_t(2.0)) * fm_t(31.75);  // 127 entries over range of 4: 127/4 = 31.75
    int  idx = pos.to_int();
    if (idx < 0) idx = 0;
    if (idx > 126) idx = 126;

    fm_t frac = pos - fm_t(idx);
    // read v0 and v1 from separate ROM copies to allow concurrent reads
    enhance_t v0   = tanh_table[idx];
    enhance_t v1   = tanh_table[idx + 1];
    enhance_t diff = v1 - v0;

    // Explicitly use DSP for multiplication to improve timing
    enhance_t product;
#pragma HLS BIND_OP variable = product op = mul impl = dsp
    product = diff * (enhance_t)frac;

    return v0 + product;
}

// ================= Downsampling Function =================
static inline void read_rgb565_pixel(const ap_uint<32>* in_img, int pixel_idx, fm_t& r, fm_t& g, fm_t& b) {
#pragma HLS INLINE
    int         word_idx  = pixel_idx >> 1;
    ap_uint<32> data      = in_img[word_idx];
    ap_uint<16> pix16_raw = (pixel_idx & 1) ? data.range(31, 16) : data.range(15, 0);
    ap_uint<16> pix16     = (pix16_raw.range(7, 0), pix16_raw.range(15, 8));

    r = fm_t((pix16 >> 11) & 0x1F) / fm_t(31.0);
    g = fm_t((pix16 >> 5) & 0x3F) / fm_t(63.0);
    b = fm_t(pix16 & 0x1F) / fm_t(31.0);
}

void downsample_12x(const ap_uint<32>* in_img, mem_t* lowres_ddr, int out_height, int out_width, int height,
                    int width) {
#pragma HLS INLINE off
    int x_map[MAX_LOW_W];
    int y_map[MAX_LOW_H];
    int low_idx = 0;

    // Precompute source coordinates to avoid division in pixel loop.
    for (int oy = 0; oy < out_height; oy++) {
#pragma HLS PIPELINE II = 1
        int src_y = ((2 * oy + 1) * height) / (2 * out_height);
        if (src_y < 0) src_y = 0;
        if (src_y >= height) src_y = height - 1;
        y_map[oy] = src_y;
    }

    for (int ox = 0; ox < out_width; ox++) {
#pragma HLS PIPELINE II = 1
        int src_x = ((2 * ox + 1) * width) / (2 * out_width);
        if (src_x < 0) src_x = 0;
        if (src_x >= width) src_x = width - 1;
        x_map[ox] = src_x;
    }

    for (int oy = 0; oy < out_height; oy++) {
        int src_y = y_map[oy];
        for (int ox = 0; ox < out_width; ox++) {
#pragma HLS PIPELINE II = 1
            int src_x = x_map[ox];

            fm_t r, g, b;
            read_rgb565_pixel(in_img, src_y * width + src_x, r, g, b);

            ap_uint<128> w0 = 0;
            w0.range(15, 0)  = fm_to_bits(r);
            w0.range(31, 16) = fm_to_bits(g);
            w0.range(47, 32) = fm_to_bits(b);

            lowres_ddr[low_idx] = w0;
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
    const int CH = 3;
    enhance_t line_buf_0[MAX_LOW_W][CH];
    enhance_t line_buf_1[MAX_LOW_W][CH];
#pragma HLS BIND_STORAGE variable = line_buf_0 type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf_0 complete dim = 2
#pragma HLS BIND_STORAGE variable = line_buf_1 type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf_1 complete dim = 2

    int cur_r0 = -1;
    int cur_r1 = -1;

    float scale_y = (float)low_h / (float)high_h;
    float scale_x = (float)low_w / (float)high_w;

    for (int hi = 0; hi < high_h; hi++) {
        // Pseudo-bilinear mapping: typical align_corners=False
        // In PyTorch: x_src = (x_dst + 0.5) * (low / high) - 0.5
        float y_f = (hi + 0.5f) * scale_y - 0.5f;
        if (y_f < 0.0f) y_f = 0.0f;
        int r0 = (int)y_f;
        if (r0 >= low_h - 1) r0 = low_h - 1;
        int r1 = r0 + 1;
        if (r1 >= low_h) r1 = low_h - 1;
        enhance_t w_y = (enhance_t)(y_f - (float)r0);

        if (r0 != cur_r0 && r0 != cur_r1) { // need to load r0
            for (int lw = 0; lw < low_w; lw++) {
#pragma HLS PIPELINE II=1
                for (int c = 0; c < CH; c++) line_buf_0[lw][c] = read_mem_enhance(curve_buf_low, (r0 * low_w + lw) * CH + c);
            }
            cur_r0 = r0;
        } else if (r0 == cur_r1) { 
            // swap buffers manually
            for (int lw = 0; lw < low_w; lw++) {
#pragma HLS PIPELINE II=1
                for (int c = 0; c < CH; c++) line_buf_0[lw][c] = line_buf_1[lw][c];
            }
            cur_r0 = r0;
        }
        
        if (r1 != cur_r1) {
            for (int lw = 0; lw < low_w; lw++) {
#pragma HLS PIPELINE II=1
                for (int c = 0; c < CH; c++) line_buf_1[lw][c] = read_mem_enhance(curve_buf_low, (r1 * low_w + lw) * CH + c);
            }
            cur_r1 = r1;
        }

        for (int hj = 0; hj < high_w; hj++) {
#pragma HLS PIPELINE II=1
            float x_f = (hj + 0.5f) * scale_x - 0.5f;
            if (x_f < 0.0f) x_f = 0.0f;
            int c0 = (int)x_f;
            if (c0 >= low_w - 1) c0 = low_w - 1;
            int c1 = c0 + 1;
            if (c1 >= low_w) c1 = low_w - 1;
            enhance_t w_x = (enhance_t)(x_f - (float)c0);

            for (int c = 0; c < CH; c++) {
#pragma HLS UNROLL factor = 1
                enhance_t v00 = line_buf_0[c0][c];
                enhance_t v01 = line_buf_0[c1][c];
                enhance_t v10 = line_buf_1[c0][c];
                enhance_t v11 = line_buf_1[c1][c];
                
                enhance_t interp0 = v00 * (enhance_t(1.0) - w_x) + v01 * w_x;
                enhance_t interp1 = v10 * (enhance_t(1.0) - w_x) + v11 * w_x;
                enhance_t v = interp0 * (enhance_t(1.0) - w_y) + interp1 * w_y;
                
                write_mem_enhance(curve_buf_high, (hi * high_w + hj) * CH + c, v);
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

void depthwise_3x3_ddr(mem_t* lowres_ddr, hls::stream<PixelFM_t<16>>& out, const fixed_t* weights, const fixed_t* bias,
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

            PixelFM_t<16> outp;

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
                        int p_ky = ky;
                        if (y == 0 && ky == 0) p_ky = 1;
                        if (y == height - 1 && ky == 2) p_ky = 1;
                        
                        int r_idx = (p_ky == 0) ? idx_top : (p_ky == 1) ? idx_mid : idx_bot;
                        
                        int p_kx = kx;
                        if (x == 0 && kx == 0) p_kx = 1;
                        if (x == width - 1 && kx == 2) p_kx = 1;
                        
                        int c_idx = x + p_kx - 1;
                        pixel_val = line_buf[r_idx][c_idx][c];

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

    // 2. Core pipeline over pixels (with one extra row/col to flush)
    for (int r = 0; r < height + 1; r++) {
        for (int c = 0; c < width + 1; c++) {
            // #pragma HLS PIPELINE II

            // A. shift window left
            for (int ch = 0; ch < CH; ch++) {
// #pragma HLS UNROLL factor = 2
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
// #pragma HLS UNROLL factor = 2
                window[0][2].ch[ch] = top_pixel.ch[ch];
                window[1][2].ch[ch] = mid_pixel.ch[ch];
                window[2][2].ch[ch] = new_pixel.ch[ch];
            }

            // C. compute when center is valid
            if (r >= 1 && c >= 1) {
                PixelFM_t<CH> out_pixel;

                for (int ch = 0; ch < CH; ch++) {
// #pragma HLS UNROLL factor = 2
                    if (ch < active_channels) {
                        fm_t acc    = (fm_t)bias[ch];
                        int  w_base = ch * 9;

                        for (int wy = 0; wy < 3; wy++) {
                            for (int wx = 0; wx < 3; wx++) {
#pragma HLS UNROLL factor = 1
                                int r_coord = r - 1 + wy - 1; // Center is at r-1
                                int c_coord = c - 1 + wx - 1; // Center is at c-1
                                int p_wy = wy;
                                int p_wx = wx;
                                if (r - 1 == 0 && wy == 0) p_wy = 1;
                                if (r - 1 == height - 1 && wy == 2) p_wy = 1;
                                if (c - 1 == 0 && wx == 0) p_wx = 1;
                                if (c - 1 == width - 1 && wx == 2) p_wx = 1;
                                
                                fm_t val = window[p_wy][p_wx].ch[ch];
                                fm_t w   = (fm_t)weights[w_base + wy * 3 + wx];
                                acc += val * w;
                            }
                        }
                        out_pixel.ch[ch] = acc; // NO RELU HERE! PyTorch CSDN_Tem has no ReLU between depthwise and pointwise!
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
template<int IN_CH>
void depthwise_3x3_stream(hls::stream<PixelFM_t<IN_CH>>& in, hls::stream<PixelFM_t<IN_CH>>& out, const fixed_t* weights,
                          const fixed_t* bias, int height, int width, int channels) {
    depthwise_3x3_linebuffer<LOW_TILE_W, IN_CH>(in, out, weights, bias, height, width, channels);
}

// ================= Pointwise 1x1 Convolution =================
template<int IN_CH, int OUT_CH>
void pointwise_1x1_stream(hls::stream<PixelFM_t<IN_CH>>& in, hls::stream<PixelFM_t<OUT_CH>>& out, const fixed_t* weights,
                          const fixed_t* bias, int height, int width) {
#pragma HLS INLINE off

    const int npix = height * width;

    for (int pix = 0; pix < npix; pix++) {
        PixelFM_t<IN_CH> p = in.read();

        fm_t local_out[OUT_CH];
    #pragma HLS BIND_STORAGE variable = local_out type = ram_1p impl = lutram

        for (int oc = 0; oc < OUT_CH; oc++) {
    #pragma HLS UNROLL factor = 1
            local_out[oc] = (fm_t)bias[oc];
        }

        for (int ic = 0; ic < IN_CH; ic++) {
    #pragma HLS PIPELINE off
            fm_t in_v = p.ch[ic];
            for (int oc = 0; oc < OUT_CH; oc++) {
#pragma HLS UNROLL factor = 1
                int     widx = oc * IN_CH + ic;
                fixed_t w    = weights[widx];
                local_out[oc] += (fm_t)w * in_v;
            }
        }

        PixelFM_t<OUT_CH> o;
        for (int oc = 0; oc < OUT_CH; oc++) {
#pragma HLS PIPELINE II = 1
            o.ch[oc] = local_out[oc];
        }
        out.write(o);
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
    int total_elements = height * width * 3;
    for (int i = 0; i < total_elements; i++) {
#pragma HLS PIPELINE II=1
#pragma HLS DEPENDENCE variable=img_buf type=inter false
        enhance_t x = img_buf[i];
        enhance_t r = read_mem_enhance(curve_buf, i);

        for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
            x = x + r * x * (x - enhance_t(1.0));
        }

        if (x < enhance_t(0))
            x = enhance_t(0);
        else if (x > enhance_t(1))
            x = enhance_t(1);

        img_buf[i] = x;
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

static void load_curve_row_cached(const mem_t* curve_buf_low, enhance_t line_buf[MAX_LOW_W][3], int row, int low_w) {
#pragma HLS INLINE off
    int row_base = row * low_w * 3;
    int lw       = 0;
    int ch       = 0;

    int          cached_word_idx = -1;
    ap_uint<128> cached_word     = 0;

    for (int e = 0; e < low_w * 3; e++) {
#pragma HLS PIPELINE II = 1
        int idx = row_base + e;
        int w   = idx >> 3;
        int off = idx & 7;

        if (w != cached_word_idx) {
            cached_word     = curve_buf_low[w];
            cached_word_idx = w;
        }

        ap_uint<16> b = cached_word.range(off * 16 + 15, off * 16);
        line_buf[lw][ch] = bits_to_enhance(b);

        if (ch == 2) {
            ch = 0;
            lw++;
        } else {
            ch++;
        }
    }
}

// ================= Stream Post-Processing =================
template<int CH>
void activation_and_pack(hls::stream<PixelFM_t<CH>>& in, hls::stream<PixelFM_t<CH>>& out, int npix, int out_ch,
                         bool apply_relu) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<CH> p = in.read();

        if (apply_relu) {
            for (int c = 0; c < CH; c++) {
#pragma HLS UNROLL factor=1
                if (c < out_ch) {
                    fm_t v  = p.ch[c];
                    p.ch[c] = (v > fm_t(0)) ? v : fm_t(0);
                } else {
                    p.ch[c] = fm_t(0);
                }
            }
        }
        out.write(p);
    }
}

// ================= Stream -> DDR Writer =================
template<int CH>
void write_and_store_ddr(hls::stream<PixelFM_t<CH>>& in, hls::stream<PixelFM_t<CH>>& out, mem_t* store, int npix, bool do_store,
                         bool do_forward) {
#pragma HLS INLINE off
    int words_per_pixel = CH / 8;
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<CH> p = in.read();

        if (do_store) {
            for (int w = 0; w < words_per_pixel; w++) {
                mem_t m = 0;
                for (int j = 0; j < 8; j++) {
                    m.range(j * 16 + 15, j * 16) = fm_to_bits(p.ch[w * 8 + j]);
                }
                store[i * words_per_pixel + w] = m;
            }
        }

        if (do_forward) {
            out.write(p);
        }
    }
}

// ================= Fused Convolution Block =================
template<int IN_CH, int OUT_CH>
void fused_conv_block(hls::stream<PixelFM_t<IN_CH>>& in, hls::stream<PixelFM_t<OUT_CH>>& out, const fixed_t* dw_weights,
                      const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias, int height, int width, bool apply_relu) {
#pragma HLS DATAFLOW

    hls::stream<PixelFM_t<IN_CH>> temp_s1("dw_to_pw_stream");
#pragma HLS STREAM variable = temp_s1 depth = 4
#pragma HLS BIND_STORAGE variable = temp_s1 type = fifo impl = srl

    hls::stream<PixelFM_t<OUT_CH>> temp_s2("pw_to_act_stream");
#pragma HLS STREAM variable = temp_s2 depth = 4
#pragma HLS BIND_STORAGE variable = temp_s2 type = fifo impl = srl

    depthwise_3x3_stream<IN_CH>(in, temp_s1, dw_weights, dw_bias, height, width, IN_CH);
    pointwise_1x1_stream<IN_CH, OUT_CH>(temp_s1, temp_s2, pw_weights, pw_bias, height, width);

    int npix = height * width;
    activation_and_pack<OUT_CH>(temp_s2, out, npix, OUT_CH, apply_relu);
}

// ================= Buffer Conversion Helpers =================

void curve_to_buf(hls::stream<PixelFM_t<3>>& s_curve_pw, mem_t* curve_buf, int npix) {
    // 保持网络原始曲线输出，不做额外的 RGB 偏置修正
    static const enhance_t rgb_gain[3] = {enhance_t(1.0), enhance_t(1.0), enhance_t(1.0)};

    // Intermediate streams for DATAFLOW: compute -> pack -> DDR write
    hls::stream<enhance_t> s_enh;
#pragma HLS STREAM variable = s_enh depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_enh type = fifo impl = srl

    hls::stream<ap_uint<128>> s_words;
#pragma HLS STREAM variable = s_words depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_words type = fifo impl = srl

    int total_elements = npix * 3;
    int num_words      = (total_elements + 7) / 8;

#pragma HLS DATAFLOW
    // 1) Compute stage: PixelFM16 -> enhance_t stream
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<3> p = s_curve_pw.read();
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
    int npix = height * width;
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        int         word_idx  = i >> 1;
        ap_uint<32> data      = in_img[word_idx];
        ap_uint<16> pix16_raw = (i & 1) ? data.range(31, 16) : data.range(15, 0);
        ap_uint<16> pix16     = (pix16_raw.range(7, 0), pix16_raw.range(15, 8));

        fm_t r = fm_t((pix16 >> 11) & 0x1F) / (fm_t)31.0;
        fm_t g = fm_t((pix16 >> 5) & 0x3F) / (fm_t)63.0;
        fm_t b = fm_t(pix16 & 0x1F) / (fm_t)31.0;

        img_buf[i * 3 + 0] = r;
        img_buf[i * 3 + 1] = g;
        img_buf[i * 3 + 2] = b;
    }
}

void output_from_buf(fm_t* img_buf, ap_uint<32>* out_img, int height, int width) {
#pragma HLS INLINE off
    int         npix = height * width;
    ap_uint<32> word = 0;
    int         cnt  = 0;
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        enhance_t r = img_buf[i * 3], g = img_buf[i * 3 + 1], b = img_buf[i * 3 + 2];
        // clamp + quantize to RGB565
        r = (r < 0) ? (enhance_t)0 : (r > 1) ? (enhance_t)1 : r;
        g = (g < 0) ? (enhance_t)0 : (g > 1) ? (enhance_t)1 : g;
        b = (b < 0) ? (enhance_t)0 : (b > 1) ? (enhance_t)1 : b;

        ap_uint<16> pix   = 0;
        pix.range(15, 11) = (ap_uint<5>)(r * (enhance_t)31.0 + (enhance_t)0.5);
        pix.range(10, 5)  = (ap_uint<6>)(g * (enhance_t)63.0 + (enhance_t)0.5);
        pix.range(4, 0)   = (ap_uint<5>)(b * (enhance_t)31.0 + (enhance_t)0.5);

        ap_uint<16> swapped = (pix.range(7, 0), pix.range(15, 8));

        if (cnt == 0)
            word.range(15, 0) = swapped;
        else
            word.range(31, 16) = swapped;

        cnt++;
        if (cnt == 2 || i == npix - 1) {
            out_img[(i >> 1)] = word;
            cnt               = 0;
        }
    }
}

void input_to_stream(const ap_uint<32>* in_img, hls::stream<PixelFM3>& out_str, int height, int width) {
#pragma HLS INLINE off
    int npix       = height * width;
    int full_words = npix >> 1;

    for (int w = 0; w < full_words; w++) {
#pragma HLS PIPELINE II = 1
        ap_uint<32> data = in_img[w];

        ap_uint<16> pix16_raw0 = data.range(15, 0);
        ap_uint<16> pix16_0    = (pix16_raw0.range(7, 0), pix16_raw0.range(15, 8));
        PixelFM3    p0;
        p0.ch[0] = fm_t((pix16_0 >> 11) & 0x1F) / (fm_t)31.0;
        p0.ch[1] = fm_t((pix16_0 >> 5) & 0x3F) / (fm_t)63.0;
        p0.ch[2] = fm_t(pix16_0 & 0x1F) / (fm_t)31.0;
        out_str.write(p0);

        ap_uint<16> pix16_raw1 = data.range(31, 16);
        ap_uint<16> pix16_1    = (pix16_raw1.range(7, 0), pix16_raw1.range(15, 8));
        PixelFM3    p1;
        p1.ch[0] = fm_t((pix16_1 >> 11) & 0x1F) / (fm_t)31.0;
        p1.ch[1] = fm_t((pix16_1 >> 5) & 0x3F) / (fm_t)63.0;
        p1.ch[2] = fm_t(pix16_1 & 0x1F) / (fm_t)31.0;
        out_str.write(p1);
    }

    if (npix & 1) {
        ap_uint<32> data      = in_img[full_words];
        ap_uint<16> pix16_raw = data.range(15, 0);
        ap_uint<16> pix16     = (pix16_raw.range(7, 0), pix16_raw.range(15, 8));
        PixelFM3    p;
        p.ch[0] = fm_t((pix16 >> 11) & 0x1F) / (fm_t)31.0;
        p.ch[1] = fm_t((pix16 >> 5) & 0x3F) / (fm_t)63.0;
        p.ch[2] = fm_t(pix16 & 0x1F) / (fm_t)31.0;
        out_str.write(p);
    }
}

void output_from_stream(hls::stream<PixelFM3>& in_str, ap_uint<32>* out_img, int height, int width) {
#pragma HLS INLINE off
    int npix       = height * width;
    int full_words = npix >> 1;

    for (int w = 0; w < full_words; w++) {
#pragma HLS PIPELINE II = 1
        PixelFM3 p0 = in_str.read();
        PixelFM3 p1 = in_str.read();

        fm_t r0 = p0.ch[0], g0 = p0.ch[1], b0 = p0.ch[2];
        r0 = (r0 < 0) ? (fm_t)0 : (r0 > 1) ? (fm_t)1 : r0;
        g0 = (g0 < 0) ? (fm_t)0 : (g0 > 1) ? (fm_t)1 : g0;
        b0 = (b0 < 0) ? (fm_t)0 : (b0 > 1) ? (fm_t)1 : b0;
        ap_uint<16> pix0 = 0;
        pix0.range(15, 11) = (ap_uint<5>)(r0 * fm_t(31.0) + fm_t(0.5));
        pix0.range(10, 5)  = (ap_uint<6>)(g0 * fm_t(63.0) + fm_t(0.5));
        pix0.range(4, 0)   = (ap_uint<5>)(b0 * fm_t(31.0) + fm_t(0.5));
        ap_uint<16> swapped0 = (pix0.range(7, 0), pix0.range(15, 8));

        fm_t r1 = p1.ch[0], g1 = p1.ch[1], b1 = p1.ch[2];
        r1 = (r1 < 0) ? (fm_t)0 : (r1 > 1) ? (fm_t)1 : r1;
        g1 = (g1 < 0) ? (fm_t)0 : (g1 > 1) ? (fm_t)1 : g1;
        b1 = (b1 < 0) ? (fm_t)0 : (b1 > 1) ? (fm_t)1 : b1;
        ap_uint<16> pix1 = 0;
        pix1.range(15, 11) = (ap_uint<5>)(r1 * fm_t(31.0) + fm_t(0.5));
        pix1.range(10, 5)  = (ap_uint<6>)(g1 * fm_t(63.0) + fm_t(0.5));
        pix1.range(4, 0)   = (ap_uint<5>)(b1 * fm_t(31.0) + fm_t(0.5));
        ap_uint<16> swapped1 = (pix1.range(7, 0), pix1.range(15, 8));

        ap_uint<32> word = 0;
        word.range(15, 0)  = swapped0;
        word.range(31, 16) = swapped1;
        out_img[w] = word;
    }

    if (npix & 1) {
        PixelFM3 p = in_str.read();
        fm_t     r = p.ch[0], g = p.ch[1], b = p.ch[2];
        r = (r < 0) ? (fm_t)0 : (r > 1) ? (fm_t)1 : r;
        g = (g < 0) ? (fm_t)0 : (g > 1) ? (fm_t)1 : g;
        b = (b < 0) ? (fm_t)0 : (b > 1) ? (fm_t)1 : b;

        ap_uint<16> pix = 0;
        pix.range(15, 11) = (ap_uint<5>)(r * fm_t(31.0) + fm_t(0.5));
        pix.range(10, 5)  = (ap_uint<6>)(g * fm_t(63.0) + fm_t(0.5));
        pix.range(4, 0)   = (ap_uint<5>)(b * fm_t(31.0) + fm_t(0.5));
        ap_uint<16> swapped = (pix.range(7, 0), pix.range(15, 8));

        ap_uint<32> word = 0;
        word.range(15, 0) = swapped;
        out_img[full_words] = word;
    }
}

void enhance_image_stream(hls::stream<PixelFM3>& img_in, hls::stream<CurvePix3_t>& curve_in,
                          hls::stream<PixelFM3>& img_out, int npix) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM3 p = img_in.read();
    CurvePix3_t curve_pack = curve_in.read();
        PixelFM3 o;
        for (int c = 0; c < 3; c++) {
#pragma HLS UNROLL factor = 3
            enhance_t x = p.ch[c];
        enhance_t r = curve_pack.ch[c];
            for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
#pragma HLS UNROLL factor = 1
                x = x + r * x * (x - enhance_t(1.0));
            }
            if (x < enhance_t(0))
                x = enhance_t(0);
            else if (x > enhance_t(1))
                x = enhance_t(1);
            o.ch[c] = x;
        }
        img_out.write(o);
    }
}

void upsample_curves_to_stream(const mem_t* curve_buf_low, hls::stream<CurvePix3_t>& curve_stream, int low_h,
                               int low_w, int high_h, int high_w) {
#pragma HLS INLINE off
    const int CH = 3;
    enhance_t line_buf_0[MAX_LOW_W][CH];
    enhance_t line_buf_1[MAX_LOW_W][CH];
#pragma HLS BIND_STORAGE variable = line_buf_0 type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf_0 complete dim = 2
#pragma HLS BIND_STORAGE variable = line_buf_1 type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = line_buf_1 complete dim = 2

    int   cur_r0  = -1;
    int   cur_r1  = -1;
    float scale_y = (float)low_h / (float)high_h;
    float scale_x = (float)low_w / (float)high_w;

    for (int hi = 0; hi < high_h; hi++) {
        float y_f = (hi + 0.5f) * scale_y - 0.5f;
        if (y_f < 0.0f) y_f = 0.0f;
        int r0 = (int)y_f;
        if (r0 >= low_h - 1) r0 = low_h - 1;
        int r1 = r0 + 1;
        if (r1 >= low_h) r1 = low_h - 1;
        enhance_t w_y = (enhance_t)(y_f - (float)r0);

        if (r0 != cur_r0 && r0 != cur_r1) {
            load_curve_row_cached(curve_buf_low, line_buf_0, r0, low_w);
            cur_r0 = r0;
        } else if (r0 == cur_r1) {
            for (int lw = 0; lw < low_w; lw++) {
#pragma HLS PIPELINE II = 1
                for (int c = 0; c < CH; c++) line_buf_0[lw][c] = line_buf_1[lw][c];
            }
            cur_r0 = r0;
        }

        if (r1 != cur_r1) {
            load_curve_row_cached(curve_buf_low, line_buf_1, r1, low_w);
            cur_r1 = r1;
        }

        for (int hj = 0; hj < high_w; hj++) {
#pragma HLS PIPELINE II = 1
            float x_f = (hj + 0.5f) * scale_x - 0.5f;
            if (x_f < 0.0f) x_f = 0.0f;
            int c0 = (int)x_f;
            if (c0 >= low_w - 1) c0 = low_w - 1;
            int c1 = c0 + 1;
            if (c1 >= low_w) c1 = low_w - 1;
            enhance_t w_x = (enhance_t)(x_f - (float)c0);

            CurvePix3_t curve_pix;
            for (int c = 0; c < CH; c++) {
#pragma HLS UNROLL
                enhance_t v00 = line_buf_0[c0][c];
                enhance_t v01 = line_buf_0[c1][c];
                enhance_t v10 = line_buf_1[c0][c];
                enhance_t v11 = line_buf_1[c1][c];
                enhance_t interp0 = v00 * (enhance_t(1.0) - w_x) + v01 * w_x;
                enhance_t interp1 = v10 * (enhance_t(1.0) - w_x) + v11 * w_x;
                curve_pix.ch[c] = interp0 * (enhance_t(1.0) - w_y) + interp1 * w_y;
            }
            curve_stream.write(curve_pix);
        }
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
template<int CH>
void read_mem_to_stream(const mem_t* in_ddr, hls::stream<PixelFM_t<CH>>& out, int npix) {
#pragma HLS INLINE off
    int words_per_pixel = (CH > 8) ? (CH / 8) : 1; 
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<CH> p;
        for (int w = 0; w < words_per_pixel; w++) {
            ap_uint<128> word = in_ddr[i * words_per_pixel + w];
            for (int c = 0; c < 8; c++) {
                if (w * 8 + c < CH) {
                    p.ch[w * 8 + c] = bits_to_fm(word.range(c * 16 + 15, c * 16));
                }
            }
        }
        out.write(p);
    }
}
void read_mem_to_stream_3_from_32(const mem_t* in_ddr, hls::stream<PixelFM_t<3>>& out, int npix) {
#pragma HLS INLINE off
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<3> p;
        ap_uint<128> word = in_ddr[i];
        p.ch[0] = bits_to_fm(word.range(15, 0));
        p.ch[1] = bits_to_fm(word.range(31, 16));
        p.ch[2] = bits_to_fm(word.range(47, 32));
        out.write(p);
    }
}

// Read Two DDRs -> Add -> Stream
template<int CH1, int CH2, int OUT_CH>
void concat_mems_to_stream(const mem_t* m1, const mem_t* m2, hls::stream<PixelFM_t<OUT_CH>>& out, int npix) {
#pragma HLS INLINE off
    int words1 = CH1 / 8;
    int words2 = CH2 / 8;
    for (int i = 0; i < npix; i++) {
#pragma HLS PIPELINE II = 1
        PixelFM_t<OUT_CH> p;
        for (int w = 0; w < words1; w++) {
            ap_uint<128> word = m1[i * words1 + w];
            for (int c = 0; c < 8; c++) {
                p.ch[w * 8 + c] = bits_to_fm(word.range(c * 16 + 15, c * 16));
            }
        }
        for (int w = 0; w < words2; w++) {
            ap_uint<128> word = m2[i * words2 + w];
            for (int c = 0; c < 8; c++) {
                p.ch[CH1 + w * 8 + c] = bits_to_fm(word.range(c * 16 + 15, c * 16));
            }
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

// Wrapper for standard layer: DDR -> Conv -> DDR
template<int IN_CH, int OUT_CH>
void run_layer_ddr_to_ddr(const mem_t* in_ddr, mem_t* out_ddr, const fixed_t* dw_w, const fixed_t* dw_b,
                          const fixed_t* pw_w, const fixed_t* pw_b, int height, int width,
                          bool apply_relu, bool first_layer=false) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM_t<IN_CH>> s_in;
    hls::stream<PixelFM_t<OUT_CH>> s_comp;
    hls::stream<PixelFM_t<OUT_CH>> s_dummy;

#pragma HLS STREAM variable = s_in depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_in type = fifo impl = srl
#pragma HLS STREAM variable = s_comp depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = srl
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = srl

    int npix = height * width;
    if (first_layer && IN_CH == 3) {
        read_mem_to_stream_3_from_32(in_ddr, (hls::stream<PixelFM_t<3>>&)s_in, npix);
    } else {
        read_mem_to_stream<IN_CH>(in_ddr, s_in, npix);
    }

    fused_conv_block<IN_CH, OUT_CH>(s_in, s_comp, dw_w, dw_b, pw_w, pw_b, height, width, apply_relu);

    write_and_store_ddr<OUT_CH>(s_comp, s_dummy, out_ddr, npix, true, false);
}

template<int IN_CH, int OUT_CH>
void run_layer_ddr_to_ddr_hidden(mem_t* mem_base, int in_off, int out_off, const fixed_t* dw_w, const fixed_t* dw_b,
                                 const fixed_t* pw_w, const fixed_t* pw_b, int height, int width,
                                 bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    hls::stream<PixelFM_t<IN_CH>> s_in;
    hls::stream<PixelFM_t<OUT_CH>> s_comp;
    hls::stream<PixelFM_t<OUT_CH>> s_dummy;

#pragma HLS STREAM variable = s_in depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_in type = fifo impl = srl
#pragma HLS STREAM variable = s_comp depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = srl
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = srl

    int npix = height * width;
    read_mem_to_stream<IN_CH>(mem_base + in_off, s_in, npix);

    fused_conv_block<IN_CH, OUT_CH>(s_in, s_comp, dw_w, dw_b, pw_w, pw_b, height, width, apply_relu);

    write_and_store_ddr<OUT_CH>(s_comp, s_dummy, mem_base + out_off, npix, true, false);
}

// Wrapper for Skip Connection Layer: (Main + Skip) -> Conv -> DDR
template<int MAIN_CH, int SKIP_CH, int OUT_CH>
void run_concat_layer_ddr(mem_t* mem_base, int main_off, int skip_off, int out_off, const fixed_t* dw_w,
                          const fixed_t* dw_b, const fixed_t* pw_w, const fixed_t* pw_b,
                          int height, int width, bool apply_relu) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    const int SUM_CH = MAIN_CH + SKIP_CH;

    hls::stream<PixelFM_t<SUM_CH>> s_sum;
    hls::stream<PixelFM_t<OUT_CH>> s_comp;
    hls::stream<PixelFM_t<OUT_CH>> s_dummy;

#pragma HLS STREAM variable = s_sum depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = srl
#pragma HLS STREAM variable = s_comp depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_comp type = fifo impl = srl
#pragma HLS STREAM variable = s_dummy depth = 2
#pragma HLS BIND_STORAGE variable = s_dummy type = fifo impl = srl

    int npix = height * width;
    concat_mems_to_stream<MAIN_CH, SKIP_CH, SUM_CH>(mem_base + main_off, mem_base + skip_off, s_sum, npix);

    fused_conv_block<SUM_CH, OUT_CH>(s_sum, s_comp, dw_w, dw_b, pw_w, pw_b, height, width, apply_relu);

    write_and_store_ddr<OUT_CH>(s_comp, s_dummy, mem_base + out_off, npix, true, false);
}

// Wrapper for Final Curve Layer: (Main + Skip) -> Conv -> CurveToBuf -> DDR
template<int MAIN_CH, int SKIP_CH, int OUT_CH>
void run_curve_layer_ddr(const mem_t* main_ddr, const mem_t* skip_ddr, mem_t* out_ddr, const fixed_t* dw_w,
                         const fixed_t* dw_b, const fixed_t* pw_w, const fixed_t* pw_b,
                         int height, int width) {
#pragma HLS INLINE off
#pragma HLS DATAFLOW

    const int SUM_CH = MAIN_CH + SKIP_CH;

    hls::stream<PixelFM_t<SUM_CH>> s_sum;
    hls::stream<PixelFM_t<OUT_CH>> s_curve_pw;

#pragma HLS STREAM variable = s_sum depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_sum type = fifo impl = srl
#pragma HLS STREAM variable = s_curve_pw depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_curve_pw type = fifo impl = srl

    int npix = height * width;
    concat_mems_to_stream<MAIN_CH, SKIP_CH, SUM_CH>(main_ddr, skip_ddr, s_sum, npix);

    fused_conv_block<SUM_CH, OUT_CH>(s_sum, s_curve_pw, dw_w, dw_b, pw_w, pw_b, height, width, false);

    curve_to_buf(s_curve_pw, out_ddr, npix);
}

// Wrapper for Upsample + Enhance + Output
void upsample_and_enhance(mem_t* curve_low, mem_t* curve_high, fm_t* img_buf, ap_uint<32>* in_img, ap_uint<32>* out_img,
                          int low_h, int low_w, int high_h, int high_w) {
#pragma HLS INLINE off
    int high_npix = high_h * high_w;

    hls::stream<PixelFM3>  s_img_in("s_img_in");
    hls::stream<PixelFM3>  s_img_out("s_img_out");
    hls::stream<CurvePix3_t> s_curve("s_curve");

#pragma HLS STREAM variable = s_img_in depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_img_in type = fifo impl = srl
#pragma HLS STREAM variable = s_img_out depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_img_out type = fifo impl = srl
#pragma HLS STREAM variable = s_curve depth = IN_STREAM_DEPTH
#pragma HLS BIND_STORAGE variable = s_curve type = fifo impl = srl

#pragma HLS DATAFLOW
    upsample_curves_to_stream(curve_low, s_curve, low_h, low_w, high_h, high_w);
    input_to_stream(in_img, s_img_in, high_h, high_w);
    enhance_image_stream(s_img_in, s_curve, s_img_out, high_npix);
    output_from_stream(s_img_out, out_img, high_h, high_w);
}

// Optimization: Isolate scalar calculation to break critical path from AXI reads to all sub-modules
static void calc_low_dims(int height, int width, int& low_height, int& low_width) {
#pragma HLS INLINE off
    low_height = height / 12;
    low_width  = width / 12;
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

#pragma HLS INTERFACE m_axi port = in_img offset = slave bundle = gmem0 depth = DEPTH_IMG \
    max_read_burst_length = 64 num_read_outstanding = 32
#pragma HLS INTERFACE s_axilite port = in_img bundle = control

#pragma HLS INTERFACE m_axi port = out_img offset = slave bundle = gmem3 depth = DEPTH_IMG \
    max_write_burst_length = 64 num_write_outstanding = 32
#pragma HLS INTERFACE s_axilite port = out_img bundle = control

#pragma HLS INTERFACE m_axi port = lowres_ddr offset = slave bundle = gmem4 depth = SAFE_DEPTH_LOWRES \
    max_read_burst_length = 64 num_read_outstanding = 32 max_write_burst_length = 64 num_write_outstanding = 32
#pragma HLS INTERFACE s_axilite port = lowres_ddr bundle = control

#pragma HLS INTERFACE m_axi port = feature_maps offset = slave bundle = gmem1 depth = SAFE_DEPTH_FMAP * 6 \
    max_read_burst_length = 64 num_read_outstanding = 32 max_write_burst_length = 64 num_write_outstanding = 32
#pragma HLS INTERFACE s_axilite port = feature_maps bundle = control

#pragma HLS INTERFACE m_axi port = curve_buf_low_ddr offset = slave bundle = gmem2 depth = SAFE_DEPTH_CURVE_LOW \
    max_read_burst_length = 64 num_read_outstanding = 32 max_write_burst_length = 64 num_write_outstanding = 32
#pragma HLS INTERFACE s_axilite port = curve_buf_low_ddr bundle = control

#pragma HLS INTERFACE m_axi port = curve_buf_high_ddr offset = slave bundle = gmem5 depth = SAFE_DEPTH_HIGH \
    max_read_burst_length = 64 num_read_outstanding = 32 max_write_burst_length = 64 num_write_outstanding = 32
#pragma HLS INTERFACE s_axilite port = curve_buf_high_ddr bundle = control

#pragma HLS INTERFACE m_axi port = img_buf_ddr offset = slave bundle = gmem6 depth = SAFE_DEPTH_HIGH \
    max_widen_bitwidth = 128 max_read_burst_length = 64 num_read_outstanding = 16 max_write_burst_length = 64 num_write_outstanding = 16
#pragma HLS INTERFACE s_axilite port = img_buf_ddr bundle = control

    // Defined offsets
    mem_t* x1_store_ddr = feature_maps;
    mem_t* x2_store_ddr = feature_maps + SAFE_DEPTH_FMAP;
    mem_t* x3_store_ddr = feature_maps + 2 * SAFE_DEPTH_FMAP;
    mem_t* x4_store_ddr = feature_maps + 3 * SAFE_DEPTH_FMAP;
    mem_t* x5_store_ddr = feature_maps + 4 * SAFE_DEPTH_FMAP;
    mem_t* x6_store_ddr = feature_maps + 5 * SAFE_DEPTH_FMAP;

    // 面积优先：启用关键函数实例复用以降低 LUT
#pragma HLS ALLOCATION function instances = run_layer_ddr_to_ddr limit = 1
#pragma HLS ALLOCATION function instances = run_layer_ddr_to_ddr_hidden limit = 1
#pragma HLS ALLOCATION function instances = run_concat_layer_ddr limit = 1
#pragma HLS ALLOCATION function instances = run_curve_layer_ddr limit = 1
#pragma HLS ALLOCATION function instances = depthwise_3x3_stream limit = 1
#pragma HLS ALLOCATION function instances = pointwise_1x1_stream limit = 1
#pragma HLS ALLOCATION function instances = fused_conv_block limit = 1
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
        run_layer_ddr_to_ddr<3, 32>(lowres_ddr, x1_store_ddr,  e_conv1_depth_w,  e_conv1_depth_b, e_conv1_point_w,
                             e_conv1_point_b, low_height, low_width, true, true);

        // Layer 2
        run_layer_ddr_to_ddr_hidden<32, 32>(feature_maps, 0, SAFE_DEPTH_FMAP,  e_conv2_depth_w,  e_conv2_depth_b, e_conv2_point_w,
                                    e_conv2_point_b, low_height, low_width, true);
        // Layer 3
        run_layer_ddr_to_ddr_hidden<32, 32>(feature_maps, SAFE_DEPTH_FMAP, 2 * SAFE_DEPTH_FMAP,  e_conv3_depth_w,  e_conv3_depth_b,
                                    e_conv3_point_w, e_conv3_point_b, low_height, low_width, true);
        // Layer 4
        run_layer_ddr_to_ddr_hidden<32, 32>(feature_maps, 2 * SAFE_DEPTH_FMAP, 3 * SAFE_DEPTH_FMAP,  e_conv4_depth_w, 
                                    e_conv4_depth_b, e_conv4_point_w, e_conv4_point_b, low_height, low_width, true);

        // Layer 5 (Decoder 1)
        // PyTorch: torch.cat([x3, x4], 1) => x3 is first, x4 is second
        run_concat_layer_ddr<32, 32, 32>(feature_maps, 2 * SAFE_DEPTH_FMAP, 3 * SAFE_DEPTH_FMAP, 4 * SAFE_DEPTH_FMAP,  e_conv5_depth_w, 
                             e_conv5_depth_b, e_conv5_point_w, e_conv5_point_b, low_height, low_width, true);

        // Layer 6 (Decoder 2)
        // PyTorch: torch.cat([x2, x5], 1) => x2 is first, x5 is second
        run_concat_layer_ddr<32, 32, 32>(feature_maps, 1 * SAFE_DEPTH_FMAP, 4 * SAFE_DEPTH_FMAP, 5 * SAFE_DEPTH_FMAP,  e_conv6_depth_w, 
                             e_conv6_depth_b, e_conv6_point_w, e_conv6_point_b, low_height, low_width, true);

        // Final Curve Layer
        // PyTorch: torch.cat([x1, x6], 1) => x1 is first, x6 is second
        run_curve_layer_ddr<32, 32, 3>(x1_store_ddr, x6_store_ddr, curve_buf_low_ddr,  e_conv7_depth_w,  e_conv7_depth_b,
                            e_conv7_point_w, e_conv7_point_b, low_height, low_width);

        // 4. Upsample and Enhance
        upsample_and_enhance(curve_buf_low_ddr, curve_buf_high_ddr, img_buf_ddr, in_img, out_img, low_height, low_width,
                             height, width);
    } else {
        // Fallback (原始代码)
        // No explicitly defined fallback
    }
}
