// zero_dce_hls_winograd_optimized.cpp
// Optimized for Zynq-7020 with skip-zero, systolic array, layer fusion

#include <hls_math.h>

#include <algorithm>
#include <cmath>

#include "ap_fixed.h"
#include "ap_int.h"
#include "hls_stream.h"
#include "weights_fixed_pruned.h"  // assumes pruned fixed_t weights (small values zeroed)

// NOTE: Array partition pragmas for weight arrays are applied inside
// `zero_dce_accel` function scope (below) to satisfy HLS requirement that
// '#pragma HLS' appears in function scope.

// ================= Configuration =================
#define MAX_HEIGHT 720
#define MAX_WIDTH 1280
#define IMG_CHANNELS 3
#define NUM_FILTERS 16  // reduced to fit MAX_CHANNELS
#define MAX_CHANNELS 16
#define KERNEL 3
#define ENHANCE_ITERS 4

#define MAX_LOW_H ((MAX_HEIGHT + 2) / 3)  // 240
#define MAX_LOW_W ((MAX_WIDTH + 3) / 4)   // 320
#define SYSTOLIC_PE 2                     // original value

// Time-multiplex block size for pointwise 1x1 (increase time-multiplexing)
#define PW_OUT_BLOCK 1

// ================= Type Definitions =================
// Reduced bitwidth
typedef ap_fixed<16, 8, AP_RND, AP_SAT> fm_t;
typedef ap_fixed<16, 8, AP_RND, AP_SAT> enhance_t;  // (DDR storage uses fm_t in this variant)
typedef fm_t                            fm_mid_t;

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

// 前向声明 conv_state_machine（在 zero_dce_accel 中调用）
void conv_state_machine(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, fm_t* store, int low_height,
                        int low_width, int layer_idx);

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
    // keep tanh_table in ROM to reduce LUT/FF usage
#pragma HLS RESOURCE variable = tanh_table core = ROM_1P

    if (x <= fm_t(-2.0)) return tanh_table[0];
    if (x >= fm_t(2.0)) return tanh_table[255];

    fm_t pos = (x + fm_t(2.0)) * fm_t(63.75);
    int  idx = pos.to_int();
    if (idx < 0) idx = 0;
    if (idx > 254) idx = 254;

    fm_t      frac   = pos - fm_t(idx);
    enhance_t v0     = tanh_table[idx];
    enhance_t v1     = tanh_table[idx + 1];
    enhance_t diff   = v1 - v0;
    enhance_t interp = v0 + diff * (enhance_t)frac;

    return interp;
}

// ================= Downsampling Function =================
// 12x downsampling - fixed for burst-friendly access: uses on-chip line buffer
// in_img: input RGB packed 24-bit (AXI m_axi in top-level)
// lowres_ddr: pointer in DDR to store low-res pixels, layout: [low_h*low_w*MAX_CHANNELS]
// each pixel stores channels interleaved: pixel_idx*MAX_CHANNELS + c
void downsample_12x(ap_uint<32>* in_img, fm_t* lowres_ddr, int& out_height, int& out_width, int height, int width) {
#pragma HLS INLINE off

    out_height = (height + 2) / 3;
    out_width  = (width + 3) / 4;

    // Increase burst-friendly attributes for top-level AXI (pragma here is advisory)
    ap_uint<32> line_buf[4][MAX_WIDTH];  // On-chip buffer for up to 3 rows (pad uses 4)

    int low_idx = 0;

    // Process 3 input rows per iteration to compute rows of lowres
    for (int i = 0; i < height; i += 3) {
        // Read up to 3 rows into line_buf (pad with zeros when beyond image H)
        for (int row = 0; row < 3; row++) {
            int actual_row = i + row;
            if (actual_row >= height) {
                // pad entire row with zeros
                for (int j = 0; j < width; j++) {
                    line_buf[row][j] = 0;
                }
            } else {
                // Burst read in chunks of 16 for throughput
                for (int j = 0; j < width; j += 16) {
                    for (int k = 0; k < 16; k++) {
                        if (j + k < width)
                            line_buf[row][j + k] = in_img[actual_row * width + j + k];
                        else
                            line_buf[row][j + k] = 0;
                    }
                }
            }
        }

        // For each lowres column produced from these 3 rows
        for (int j = 0; j < out_width; j++) {
            // center-sample from the 3x4 patch to preserve brightness distribution
            int         cy = 1;          // middle row of the 3 rows
            int         cx = j * 4 + 1;  // center column of the 4 cols
            ap_uint<32> px = 0;

            if (cx < width) {
                px = line_buf[cy][cx];
            }

            fm_t r = fm_t((ap_uint<8>)px.range(7, 0)) / fm_t(255.0);
            fm_t g = fm_t((ap_uint<8>)px.range(15, 8)) / fm_t(255.0);
            fm_t b = fm_t((ap_uint<8>)px.range(23, 16)) / fm_t(255.0);

            // write to DDR lowres buffer at pixel-major layout
            lowres_ddr[low_idx * MAX_CHANNELS + 0] = r;
            lowres_ddr[low_idx * MAX_CHANNELS + 1] = g;
            lowres_ddr[low_idx * MAX_CHANNELS + 2] = b;

            for (int c = 3; c < MAX_CHANNELS; c++) {
                lowres_ddr[low_idx * MAX_CHANNELS + c] = fm_t(0);
            }
            low_idx++;
        }
    }
}

// ================= Upsampling Function =================
// Upsampling curve parameters (nearest-neighbor copy)
void upsample_curves(enhance_t* curve_buf_low, enhance_t* curve_buf_high, int low_h, int low_w, int high_h,
                     int high_w) {
#pragma HLS INLINE off

    // Use integer nearest-neighbor sampling — Zero-DCE doesn't need bilinear complexity.
    int scale_h = (high_h + low_h - 1) / low_h;
    int scale_w = (high_w + low_w - 1) / low_w;

    for (int i = 0; i < high_h; i++) {
        for (int j = 0; j < high_w; j++) {
            int li = i / scale_h;
            int lj = j / scale_w;
            if (li >= low_h) li = low_h - 1;
            if (lj >= low_w) lj = low_w - 1;

            int src_idx = (li * low_w + lj) * 3;
            int dst_idx = (i * high_w + j) * 3;

            for (int c = 0; c < IMG_CHANNELS; c++) {
                curve_buf_high[dst_idx + c] = curve_buf_low[src_idx + c];
            }
        }
    }
}

// ================= Depthwise 3x3 Convolution (DDR-backed) =================
// DDR-backed naive depthwise 3x3:
// lowres_ddr layout: pixel-major, each pixel stores MAX_CHANNELS channels interleaved:
// lowres_ddr[(y*width + x) * MAX_CHANNELS + c]
void depthwise_3x3_ddr(fm_t* lowres_ddr, hls::stream<PixelFM16>& out, const fixed_t* weights, const fixed_t* bias,
                       int channels, int height, int width) {
#pragma HLS INLINE off

    if (height <= 0 || width <= 0) return;

    // For each output pixel (y,x), compute depthwise 3x3 for each channel independently.
    // Simple boundary checks (zero padding).
    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
            PixelFM16 p_out;

            int pix_idx_center = y * width + x;

            // For each channel
            for (int c = 0; c < channels; c++) {
                // tripcount hint retained
#pragma HLS LOOP_TRIPCOUNT min = 1 max = 64
                fm_t acc   = (fm_t)bias[c];
                int  wbase = c * KERNEL * KERNEL;

                for (int ky = -1; ky <= 1; ky++) {
                    int yy = y + ky;
                    for (int kx = -1; kx <= 1; kx++) {
                        int xx = x + kx;
                        if (yy >= 0 && yy < height && xx >= 0 && xx < width) {
                            int     pix_idx = yy * width + xx;
                            fm_t    in_v    = lowres_ddr[pix_idx * MAX_CHANNELS + c];
                            fixed_t w       = weights[wbase + (ky + 1) * 3 + (kx + 1)];
                            acc += (fm_t)in_v * (fm_t)w;
                        }
                    }
                }
                p_out.ch[c] = acc;
            }

            for (int c = channels; c < 16; c++) {
                p_out.ch[c] = fm_t(0);
            }
            out.write(p_out);
        }
    }
}

// ================= Depthwise 3x3 Convolution (Streaming) =================
#ifndef LINE_CH
#    define LINE_CH NUM_FILTERS  // adjust if you want different on-chip line-channel budget
#endif

#ifndef LOW_TILE_W
#    define LOW_TILE_W MAX_LOW_W  // keep original max width for safe sizing
#endif

void depthwise_3x3_stream(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* weights,
                          const fixed_t* bias, int channels, int height, int width) {
#pragma HLS INLINE off
#pragma HLS RESOURCE variable = weights core = ROM_1P

    if (height <= 0 || width <= 0) return;  // sanity

    if (channels > LINE_CH) {
        channels = LINE_CH;
    }

    // --- Small 3-line circular buffer but only store LINE_CH channels (LUTRAM-backed) ---
    // layout: line_buf[row(0..2)][x(0..LOW_TILE_W-1)][ch(0..LINE_CH-1)]
    static fm_t line_buf[3][LOW_TILE_W][LINE_CH];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_1p impl = bram

    // indices for circular buffer
    int idx_top = 0, idx_mid = 1, idx_bot = 2;

    // Clear only the necessary area (LOW_TILE_W x LINE_CH) — LUTRAM zeroing is cheap.
    for (int r = 0; r < 3; r++) {
#pragma HLS PIPELINE II = 1
        for (int x = 0; x < width; x++) {
            for (int c = 0; c < LINE_CH; c++) {
                line_buf[r][x][c] = fm_t(0);
            }
        }
    }

    // Read row 0 into mid (if exists), row 1 into bot (if exists).
    // We must read 'width' pixels from 'in' stream per row.
    // Store only CHANNELS (<= LINE_CH) components into the LUTRAM-backed buffers.
    if (height >= 1) {
        for (int x = 0; x < width; x++) {
            PixelFM16 p = in.read();

            for (int c = 0; c < channels; c++) {
                line_buf[idx_mid][x][c] = p.ch[c];
            }

            // zero-pad the remaining stored channels (if any)
            for (int c = channels; c < LINE_CH; c++) {
                line_buf[idx_mid][x][c] = fm_t(0);
            }
        }
    } else {
        // no input rows, mid stays zero
    }

    if (height >= 2) {
        for (int x = 0; x < width; x++) {
            PixelFM16 p = in.read();

            for (int c = 0; c < channels; c++) {
                line_buf[idx_bot][x][c] = p.ch[c];
            }

            for (int c = channels; c < LINE_CH; c++) {
                line_buf[idx_bot][x][c] = fm_t(0);
            }
        }
    } else {
        // bot remains zero
    }

    // produce outputs for each logical y = 0..height-1 (middle row is idx_mid)
    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
            PixelFM16 outp;

            // compute per-channel depthwise 3x3 only for needed channels
            for (int c = 0; c < channels; c++) {
#pragma HLS LOOP_TRIPCOUNT min = 1 max = 64
                fm_t acc   = (fm_t)bias[c];
                int  wbase = c * KERNEL * KERNEL;

                // top row ky = -1
                for (int kx = -1; kx <= 1; kx++) {
                    int xx = x + kx;
                    if (xx >= 0 && xx < width) {
                        fm_t    v = line_buf[idx_top][xx][c];
                        fixed_t w = weights[wbase + 0 * 3 + (kx + 1)];
                        acc += (fm_t)v * (fm_t)w;
                    }
                }

                // mid row ky = 0
                for (int kx = -1; kx <= 1; kx++) {
                    int xx = x + kx;
                    if (xx >= 0 && xx < width) {
                        fm_t    v = line_buf[idx_mid][xx][c];
                        fixed_t w = weights[wbase + 1 * 3 + (kx + 1)];
                        acc += (fm_t)v * (fm_t)w;
                    }
                }

                // bot row ky = +1
                for (int kx = -1; kx <= 1; kx++) {
                    int xx = x + kx;
                    if (xx >= 0 && xx < width) {
                        fm_t    v = line_buf[idx_bot][xx][c];
                        fixed_t w = weights[wbase + 2 * 3 + (kx + 1)];
                        acc += (fm_t)v * (fm_t)w;
                    }
                }
                outp.ch[c] = acc;
            }

            // zero remaining channels in the PixelFM output
            for (int c = channels; c < 16; c++) {
                outp.ch[c] = fm_t(0);
            }
            out.write(outp);
        }  // x

        // prepare next physical row to become the new 'bot' for next y+1:
        // logical next input row index = y + 2
        if (y + 2 < height) {
            // read row y+2 into physical row idx_top (overwrite oldest)
            for (int x = 0; x < width; x++) {
                PixelFM16 p = in.read();

                for (int c = 0; c < channels; c++) {
                    line_buf[idx_top][x][c] = p.ch[c];
                }

                for (int c = channels; c < LINE_CH; c++) {
                    line_buf[idx_top][x][c] = fm_t(0);
                }
            }
        } else {
            // beyond image: fill zeros (padding)
            for (int x = 0; x < width; x++) {
                for (int c = 0; c < channels; c++) {
                    line_buf[idx_top][x][c] = fm_t(0);
                }

                for (int c = channels; c < LINE_CH; c++) {
                    line_buf[idx_top][x][c] = fm_t(0);
                }
            }
        }

        // rotate indices: top <- mid, mid <- bot, bot <- top (old)
        int old_top = idx_top;
        idx_top     = idx_mid;
        idx_mid     = idx_bot;
        idx_bot     = old_top;
    }  // y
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
#pragma HLS BIND_STORAGE variable = local_out type = RAM_T2P impl = BRAM

            // init
            // #pragma HLS UNROLL factor = 4
            for (int oc = 0; oc < out_ch; oc++) {
                local_out[oc] = (fm_t)bias[oc];
            }

            for (int oc = out_ch; oc < 16; oc++) {
                local_out[oc] = fm_t(0);
            }

            // process in_ch serially, but inner block does PW_OUT_BLOCK multiplies at a time
            for (int ic = 0; ic < in_ch; ic++) {
#pragma HLS PIPELINE II = 1
                fm_t in_v = p.ch[ic];

                for (int oc_base = 0; oc_base < out_ch; oc_base += PW_OUT_BLOCK) {
                    int blk = (oc_base + PW_OUT_BLOCK <= out_ch) ? PW_OUT_BLOCK : (out_ch - oc_base);

                    for (int k = 0; k < blk; k++) {
                        int     widx = (oc_base + k) * in_ch + ic;
                        fixed_t w    = weights[widx];
                        local_out[oc_base + k] += (fm_t)w * in_v;
                    }
                }
            }

            PixelFM16 o;

            // copy results
            // #pragma HLS UNROLL factor = 4
            for (int oc = 0; oc < out_ch; oc++) {
                o.ch[oc] = local_out[oc];
            }

            for (int oc = out_ch; oc < 16; oc++) {
                o.ch[oc] = fm_t(0);
            }
            out.write(o);
        }
    }  // pix
}

// ================= Image Enhancement =================
void enhance_image(enhance_t* img_buf, enhance_t* curve_buf, int height, int width) {
#pragma HLS INLINE off

    int npix = height * width;

    for (int i = 0; i < npix; i++) {
        enhance_t x_r = img_buf[i * 3 + 0];
        enhance_t x_g = img_buf[i * 3 + 1];
        enhance_t x_b = img_buf[i * 3 + 2];

        enhance_t r_r = curve_buf[i * 3 + 0];
        enhance_t r_g = curve_buf[i * 3 + 1];
        enhance_t r_b = curve_buf[i * 3 + 2];

        for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
            x_r = x_r + r_r * x_r * (x_r - 1);
            x_g = x_g + r_g * x_g * (x_g - 1);
            x_b = x_b + r_b * x_b * (x_b - 1);
        }

        x_r = (x_r < enhance_t(0)) ? enhance_t(0) : (x_r > enhance_t(1)) ? enhance_t(1) : x_r;
        x_g = (x_g < enhance_t(0)) ? enhance_t(0) : (x_g > enhance_t(1)) ? enhance_t(1) : x_g;
        x_b = (x_b < enhance_t(0)) ? enhance_t(0) : (x_b > enhance_t(1)) ? enhance_t(1) : x_b;

        img_buf[i * 3 + 0] = x_r;
        img_buf[i * 3 + 1] = x_g;
        img_buf[i * 3 + 2] = x_b;
    }
}

// ================= Helper Functions =================
void process_x1_to_ddr(hls::stream<PixelFM16>& s1_pw, hls::stream<PixelFM16>& s2, fm_t* x1_store_ddr, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s1_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            fm_t v                             = relu(p.ch[c]);
            p.ch[c]                            = v;
            x1_store_ddr[i * MAX_CHANNELS + c] = v;  // AXI write to DDR using MAX_CHANNELS stride
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            p.ch[c] = fm_t(0);
        }
        s2.write(p);
    }
}

void process_x2(hls::stream<PixelFM16>& s2_pw, hls::stream<PixelFM16>& s4, fm_t* x2_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s2_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            p.ch[c]                        = relu(p.ch[c]);
            x2_store[i * MAX_CHANNELS + c] = p.ch[c];
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            p.ch[c] = fm_t(0);
        }
        s4.write(p);
    }
}

void process_x3(hls::stream<PixelFM16>& s4_pw, hls::stream<PixelFM16>& s6, fm_t* x3_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s4_pw.read();

        for (int c = 0; c < NUM_FILTERS; c++) {
            p.ch[c]                        = relu(p.ch[c]);
            x3_store[i * MAX_CHANNELS + c] = p.ch[c];
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            p.ch[c] = fm_t(0);
        }
        s6.write(p);
    }
}

// Replace concat with simple per-channel residual add (x_store + stream)
void add_x3_x4(hls::stream<PixelFM16>& s_x4_pw, hls::stream<PixelFM16>& s_add34, fm_t* x3_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 x4 = s_x4_pw.read();

        PixelFM16 o;

        for (int c = 0; c < NUM_FILTERS; c++) {
            o.ch[c] = x3_store[i * MAX_CHANNELS + c] + x4.ch[c];
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            o.ch[c] = fm_t(0);
        }
        s_add34.write(o);
    }
}

void add_x2_x5(hls::stream<PixelFM16>& s_x5_pw, hls::stream<PixelFM16>& s_add25, fm_t* x2_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 x5 = s_x5_pw.read();

        PixelFM16 o;

        for (int c = 0; c < NUM_FILTERS; c++) {
            o.ch[c] = x2_store[i * MAX_CHANNELS + c] + x5.ch[c];
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            o.ch[c] = fm_t(0);
        }
        s_add25.write(o);
    }
}

void add_x1_x6(hls::stream<PixelFM16>& s_x6_pw, hls::stream<PixelFM16>& s_add16, fm_t* x1_store, int npix) {
    for (int i = 0; i < npix; i++) {
        PixelFM16 x6 = s_x6_pw.read();

        PixelFM16 o;

        for (int c = 0; c < NUM_FILTERS; c++) {
            o.ch[c] = x1_store[i * MAX_CHANNELS + c] + x6.ch[c];
        }

        for (int c = NUM_FILTERS; c < 16; c++) {
            o.ch[c] = fm_t(0);
        }
        s_add16.write(o);
    }
}

// 注意：这里curve_to_buf需要从PixelFM16（16通道）中提取前3个通道
void curve_to_buf(hls::stream<PixelFM16>& s_curve_pw, enhance_t* curve_buf, int npix) {
    static const enhance_t rgb_gain[3] = {enhance_t(1.0), enhance_t(0.92), enhance_t(1.05)};

    for (int i = 0; i < npix; i++) {
        PixelFM16 p = s_curve_pw.read();

        for (int c = 0; c < IMG_CHANNELS; c++) {
            fm_t x = p.ch[c];
            // clamp to tanh LUT range
            if (x > fm_t(2.0)) x = fm_t(2.0);
            if (x < fm_t(-2.0)) x = fm_t(-2.0);
            curve_buf[i * 3 + c] = tanh_lut(x) * rgb_gain[c];
        }
    }
}

void input_to_img_buf(ap_uint<32>* in_img, enhance_t* img_buf, int npix) {
    for (int i = 0; i < npix; i++) {
        // in_img stores RGB565 packed as two 16-bit pixels per 32-bit word
        int win = i >> 1;
        ap_uint<32> w = in_img[win];
        ap_uint<16> raw16 = (i & 1) ? w.range(31, 16) : w.range(15, 0);

        ap_uint<8> r8 = (ap_uint<8>)(((raw16 >> 11) & 0x1F) << 3);
        ap_uint<8> g8 = (ap_uint<8>)(((raw16 >> 5) & 0x3F) << 2);
        ap_uint<8> b8 = (ap_uint<8>)((raw16 & 0x1F) << 3);

        img_buf[i * 3 + 0] = (enhance_t)r8 / enhance_t(255.0);
        img_buf[i * 3 + 1] = (enhance_t)g8 / enhance_t(255.0);
        img_buf[i * 3 + 2] = (enhance_t)b8 / enhance_t(255.0);
    }
}

void output_from_buf(enhance_t* img_buf, ap_uint<32>* out_img, int npix) {
    ap_uint<16> pack16[2];
#pragma HLS ARRAY_PARTITION variable = pack16 complete
    int pack_cnt = 0;
    int out_word_idx = 0;

    auto quantize = [](enhance_t v) -> ap_uint<8> {
        v             = (v < enhance_t(0)) ? enhance_t(0) : (v > enhance_t(1)) ? enhance_t(1) : v;
        enhance_t tmp = v * enhance_t(255.0) + enhance_t(0.5);
        int       iv  = tmp.to_int();
        iv            = (iv < 0) ? 0 : (iv > 255) ? 255 : iv;
        return (ap_uint<8>)iv;
    };

    for (int i = 0; i < npix; i++) {
        enhance_t r_val = img_buf[i * 3 + 0];
        enhance_t g_val = img_buf[i * 3 + 1];
        enhance_t b_val = img_buf[i * 3 + 2];

        ap_uint<8> r = quantize(r_val);
        ap_uint<8> g = quantize(g_val);
        ap_uint<8> b = quantize(b_val);

        ap_uint<16> pix16 = 0;
        pix16.range(15, 11) = (r >> 3);
        pix16.range(10, 5)  = (g >> 2);
        pix16.range(4, 0)   = (b >> 3);

        pack16[pack_cnt++] = pix16;
        if (pack_cnt == 2) {
            ap_uint<32> w = (pack16[1], pack16[0]);
            out_img[out_word_idx++] = w;
            pack_cnt = 0;
        }
    }

    if (pack_cnt > 0) {
        ap_uint<32> w = 0;
        w.range(15, 0) = pack16[0];
        out_img[out_word_idx] = w;
    }
}

// ================= Fused Convolution Block =================
// Fused DW + PW + optional ReLU + store (fusion for conv blocks)
// - Uses depthwise_3x3_stream + pointwise_1x1_stream
// - If store != nullptr && store_x == true, we read output pixels, apply relu,
// store into BRAM (store) and write the relu'd pixels back to the same output stream.
void fused_conv_block(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, const fixed_t* dw_weights,
                      const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias, int in_ch, int out_ch,
                      int height, int width, fm_t* store = nullptr, bool store_x = false, bool apply_relu = false) {
#pragma HLS INLINE off

    // temp stream between depthwise and pointwise
    hls::stream<PixelFM16> temp_stream;
#pragma HLS STREAM variable = temp_stream depth = 4

    // second temp stream: pointwise writes here, this module consumes it and writes to 'out'
    hls::stream<PixelFM16> temp_stream2;
#pragma HLS STREAM variable = temp_stream2 depth = 4

    // Run depthwise (naive 3x3) -> writes into temp_stream
    depthwise_3x3_stream(in, temp_stream, dw_weights, dw_bias, in_ch, height, width);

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

        // If requested, store the (possibly ReLU'd) outputs to DDR
        if (store != nullptr && store_x) {
            for (int c = 0; c < out_ch; c++) {
                store[i * MAX_CHANNELS + c] = p.ch[c];
            }
        }

        // Zero remaining channels for cleanliness
        for (int c = out_ch; c < 16; c++) {
            p.ch[c] = fm_t(0);
        }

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
void fused_conv_block_ddr(fm_t* lowres_ddr, fm_t* store, const fixed_t* dw_weights, const fixed_t* dw_bias,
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
            store[i * MAX_CHANNELS + c] = p.ch[c];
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
void fused_conv_block_ddr_to_stream(fm_t* lowres_ddr, hls::stream<PixelFM16>& out, const fixed_t* dw_weights,
                                    const fixed_t* dw_bias, const fixed_t* pw_weights, const fixed_t* pw_bias,
                                    int in_ch, int out_ch, int height, int width, bool apply_relu = false) {
#pragma HLS INLINE off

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

        for (int c = out_ch; c < 16; c++) {
            p.ch[c] = 0;
        }
        out.write(p);
    }
}

// ================= Top-Level Function =================
// Top-level: zero_dce_accel - with 12x downsampling and Winograd
void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // DDR buffers (must be allocated in PS and their base addrs passed in)
                    fm_t*      lowres_ddr,          // size: MAX_LOW_H*MAX_LOW_W*MAX_CHANNELS
                    fm_t*      x1_store_ddr,        // size: MAX_LOW_H*MAX_LOW_W*MAX_CHANNELS
                    fm_t*      x2_store_ddr,        // size: MAX_LOW_H*MAX_LOW_W*MAX_CHANNELS
                    fm_t*      x3_store_ddr,        // size: MAX_LOW_H*MAX_LOW_W*MAX_CHANNELS
                    enhance_t* curve_buf_low_ddr,   // size: MAX_LOW_H*MAX_LOW_W*IMG_CHANNELS
                    enhance_t* curve_buf_high_ddr,  // size: MAX_HEIGHT*MAX_WIDTH*IMG_CHANNELS
                    enhance_t* img_buf_ddr,         // size: MAX_HEIGHT*MAX_WIDTH*IMG_CHANNELS
                    int height, int width) {
    // ================= AXI Interface Pragmas =================
#pragma HLS INTERFACE m_axi port = in_img offset = slave bundle = gmem0 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = out_img offset = slave bundle = gmem0 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64

// Group lowres and intermediate feature stores into a single AXI bundle to reduce
// the number of AXI controllers generated by HLS.
#pragma HLS INTERFACE m_axi port = lowres_ddr offset = slave bundle = gmem1 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = x1_store_ddr offset = slave bundle = gmem1 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = x2_store_ddr offset = slave bundle = gmem1 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = x3_store_ddr offset = slave bundle = gmem1 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64

// Group curve/img buffers into a single bundle
#pragma HLS INTERFACE m_axi port = curve_buf_low_ddr offset = slave bundle = gmem2 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = curve_buf_high_ddr offset = slave bundle = gmem2 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = img_buf_ddr offset = slave bundle = gmem2 max_widen_bitwidth = \
    128 max_read_burst_length = 64 max_write_burst_length = 64

#pragma HLS INTERFACE s_axilite port = in_img bundle = control
#pragma HLS INTERFACE s_axilite port = out_img bundle = control
#pragma HLS INTERFACE s_axilite port = lowres_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = x1_store_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = x2_store_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = x3_store_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = curve_buf_low_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = curve_buf_high_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = img_buf_ddr bundle = control
#pragma HLS INTERFACE s_axilite port = height bundle = control
#pragma HLS INTERFACE s_axilite port = width bundle = control
#pragma HLS INTERFACE ap_ctrl_chain          port   = return

// Force resource-sharing of convolution hardware: allow only one instance
// of the fused convolution implementations so HLS will time-multiplex calls
// and reuse the same logic instead of instantiating multiple large blocks.
// Request a single hardware instance for these functions so HLS will reuse logic
#pragma HLS ALLOCATION function instances = fused_conv_block_ddr limit = 1
#pragma HLS ALLOCATION function instances = fused_conv_block limit = 1
#pragma HLS ALLOCATION function instances = fused_conv_block_ddr_to_stream limit = 1

// Apply partitioning to weight arrays (in function scope to satisfy HLS)
#pragma HLS ARRAY_PARTITION variable = e_conv1_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv2_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv3_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv4_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv5_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv6_point_w cyclic factor = 4 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv7_point_w cyclic factor = 4 dim = 1

#pragma HLS ARRAY_PARTITION variable = e_conv1_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv2_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv3_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv4_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv5_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv6_depth_w cyclic factor = 8 dim = 1
#pragma HLS ARRAY_PARTITION variable = e_conv7_depth_w cyclic factor = 8 dim = 1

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
    hls::stream<PixelFM16> s_cat34("s_cat34");
#pragma HLS STREAM variable = s_cat34 depth = 4
    hls::stream<PixelFM16> s_x5_pw("s_x5_pw");
#pragma HLS STREAM variable = s_x5_pw depth = 4
    hls::stream<PixelFM16> s_cat25("s_cat25");
#pragma HLS STREAM variable = s_cat25 depth = 4
    hls::stream<PixelFM16> s_x6_pw("s_x6_pw");
#pragma HLS STREAM variable = s_x6_pw depth = 4
    hls::stream<PixelFM16> s_cat16("s_cat16");
#pragma HLS STREAM variable = s_cat16 depth = 4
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

        // CONV4: DDR -> stream
        fused_conv_block_ddr_to_stream(x3_store_ddr, s_x4_pw, e_conv4_depth_w, e_conv4_depth_b, e_conv4_point_w,
                                       e_conv4_point_b, NUM_FILTERS, NUM_FILTERS, low_height, low_width, true);

        // conv5: add x3 and x4 -> s_cat34, then use conv_state_machine (stream->stream)
        add_x3_x4(s_x4_pw, s_cat34, x3_store_ddr, low_npix);
        conv_state_machine(s_cat34, s_x5_pw, nullptr, low_height, low_width, 4);

        // conv6: add x2 and x5 -> s_cat25, then conv_state_machine
        add_x2_x5(s_x5_pw, s_cat25, x2_store_ddr, low_npix);
        conv_state_machine(s_cat25, s_x6_pw, nullptr, low_height, low_width, 5);

        // conv7: add x1 and x6 -> s_cat16, then conv_state_machine producing s_curve_pw
        add_x1_x6(s_x6_pw, s_cat16, x1_store_ddr, low_npix);
        conv_state_machine(s_cat16, s_curve_pw, nullptr, low_height, low_width, 6);

        // 3) curve and image buffers live in DDR now
        curve_to_buf(s_curve_pw, curve_buf_low_ddr, low_npix);
        upsample_curves(curve_buf_low_ddr, curve_buf_high_ddr, low_height, low_width, height, width);
        input_to_img_buf(in_img, img_buf_ddr, high_npix);
        enhance_image(img_buf_ddr, curve_buf_high_ddr, height, width);
        output_from_buf(img_buf_ddr, out_img, high_npix);
    } else {
        // Fallback: avoid calling conv chain when low res is empty. Use neutral (zero) curves.
        for (int i = 0; i < high_npix; i++) {
            for (int c = 0; c < IMG_CHANNELS; c++) {
                curve_buf_high_ddr[i * 3 + c] = enhance_t(0);
            }
        }

        input_to_img_buf(in_img, img_buf_ddr, high_npix);
        enhance_image(img_buf_ddr, curve_buf_high_ddr, height, width);
        output_from_buf(img_buf_ddr, out_img, high_npix);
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
    while (!s_cat34.empty()) s_cat34.read(__tmp_ddr);
    while (!s_x5_pw.empty()) s_x5_pw.read(__tmp_ddr);
    while (!s_cat25.empty()) s_cat25.read(__tmp_ddr);
    while (!s_x6_pw.empty()) s_x6_pw.read(__tmp_ddr);
    while (!s_cat16.empty()) s_cat16.read(__tmp_ddr);
    while (!s_curve_pw.empty()) s_curve_pw.read(__tmp_ddr);
#    endif

#endif
}

// ================= Conv State Machine Wrapper =================
void conv_state_machine(hls::stream<PixelFM16>& in, hls::stream<PixelFM16>& out, fm_t* store, int low_height,
                        int low_width, int layer_idx) {
#pragma HLS INTERFACE ap_ctrl_none port = return
#pragma HLS INTERFACE s_axilite    port = layer_idx
#pragma HLS INTERFACE s_axilite    port = low_height
#pragma HLS INTERFACE s_axilite    port = low_width
#pragma HLS constant layer_idx

    // 通用卷积块
    fused_conv_block(in, out, conv_layers[layer_idx].dw_weights, conv_layers[layer_idx].dw_bias,
                     conv_layers[layer_idx].pw_weights, conv_layers[layer_idx].pw_bias, conv_layers[layer_idx].in_ch,
                     conv_layers[layer_idx].out_ch, low_height, low_width, store, conv_layers[layer_idx].store,
                     conv_layers[layer_idx].apply_relu);
}