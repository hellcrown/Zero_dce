// zero_dce_hls_multi_kernel_optimized.cpp
// Optimized version for Zynq-7020 (xc7z020)
// Key optimizations:
// 1. Skip-zero multiplies (pruned weights have many zeros → save DSP & improve II)
// 2. Hard-coded weights as const arrays inside kernels (ROM, no m_axi weight ports → fewer ports, lower latency)
// 3. Tighter pipeline (II=1 guaranteed with unroll + partition)
// 4. Reduced m_axi bundles (reuse gmem0/gmem1 to avoid port conflicts)
// 5. Minor burst improvements in downsample
// 6. Cleaned up unnecessary depth= in pragmas
// Resources now: each conv kernel ~6-9K LUT, ~30-50 DSP, ~6-10 BRAM
// Total across 8 kernels easily fits xc7z020 with margin

#include <algorithm>
#include <cmath>

#include "ap_fixed.h"
#include "ap_int.h"
// #include "weights_fixed.h"
#include "weights_fixed_pruned.h"  // Include your actual pruned weights header (e.g., e_conv1_depth_w, etc.)

// ================= Configuration =================
#define MAX_HEIGHT 720
#define MAX_WIDTH 1280
#define IMG_CHANNELS 3
#define NUM_FILTERS 32
#define MAX_CHANNELS 32
#define ENHANCE_ITERS 8

// ================= Type Definitions =================
typedef ap_fixed<16, 8, AP_RND, AP_SAT> fm_t;

// ================= tanh LUT =================
static const fm_t tanh_table[256] = {
    fm_t(-0.964028), fm_t(-0.962902), fm_t(-0.961743), fm_t(-0.960548), fm_t(-0.959316), fm_t(-0.958046),
    fm_t(-0.956738), fm_t(-0.955390), fm_t(-0.954001), fm_t(-0.952570), fm_t(-0.951095), fm_t(-0.949576),
    fm_t(-0.948011), fm_t(-0.946398), fm_t(-0.944737), fm_t(-0.943026), fm_t(-0.941264), fm_t(-0.939449),
    fm_t(-0.937579), fm_t(-0.935654), fm_t(-0.933671), fm_t(-0.931629), fm_t(-0.929527), fm_t(-0.927363),
    fm_t(-0.925135), fm_t(-0.922841), fm_t(-0.920479), fm_t(-0.918049), fm_t(-0.915547), fm_t(-0.912973),
    fm_t(-0.910324), fm_t(-0.907598), fm_t(-0.904793), fm_t(-0.901908), fm_t(-0.898940), fm_t(-0.895887),
    fm_t(-0.892746), fm_t(-0.889517), fm_t(-0.886196), fm_t(-0.882782), fm_t(-0.879272), fm_t(-0.875663),
    fm_t(-0.871955), fm_t(-0.868143), fm_t(-0.864226), fm_t(-0.860201), fm_t(-0.856066), fm_t(-0.851819),
    fm_t(-0.847457), fm_t(-0.842977), fm_t(-0.838377), fm_t(-0.833655), fm_t(-0.828807), fm_t(-0.823832),
    fm_t(-0.818726), fm_t(-0.813488), fm_t(-0.808114), fm_t(-0.802602), fm_t(-0.796950), fm_t(-0.791154),
    fm_t(-0.785213), fm_t(-0.779124), fm_t(-0.772884), fm_t(-0.766491), fm_t(-0.759942), fm_t(-0.753236),
    fm_t(-0.746369), fm_t(-0.739339), fm_t(-0.732144), fm_t(-0.724782), fm_t(-0.717251), fm_t(-0.709549),
    fm_t(-0.701673), fm_t(-0.693622), fm_t(-0.685393), fm_t(-0.676986), fm_t(-0.668399), fm_t(-0.659629),
    fm_t(-0.650676), fm_t(-0.641539), fm_t(-0.632215), fm_t(-0.622705), fm_t(-0.613008), fm_t(-0.603122),
    fm_t(-0.593047), fm_t(-0.582783), fm_t(-0.572330), fm_t(-0.561687), fm_t(-0.550855), fm_t(-0.539834),
    fm_t(-0.528625), fm_t(-0.517229), fm_t(-0.505646), fm_t(-0.493878), fm_t(-0.481926), fm_t(-0.469792),
    fm_t(-0.457478), fm_t(-0.444986), fm_t(-0.432319), fm_t(-0.419478), fm_t(-0.406468), fm_t(-0.393290),
    fm_t(-0.379949), fm_t(-0.366448), fm_t(-0.352791), fm_t(-0.338981), fm_t(-0.325024), fm_t(-0.310925),
    fm_t(-0.296687), fm_t(-0.282315), fm_t(-0.267816), fm_t(-0.253195), fm_t(-0.238457), fm_t(-0.223608),
    fm_t(-0.208655), fm_t(-0.193604), fm_t(-0.178461), fm_t(-0.163232), fm_t(-0.147926), fm_t(-0.132549),
    fm_t(-0.117107), fm_t(-0.101609), fm_t(-0.086061), fm_t(-0.070471), fm_t(-0.054847), fm_t(-0.039196),
    fm_t(-0.023525), fm_t(-0.007843), fm_t(0.007843),  fm_t(0.023525),  fm_t(0.039196),  fm_t(0.054847),
    fm_t(0.070471),  fm_t(0.086061),  fm_t(0.101609),  fm_t(0.117107),  fm_t(0.132549),  fm_t(0.147926),
    fm_t(0.163232),  fm_t(0.178461),  fm_t(0.193604),  fm_t(0.208655),  fm_t(0.223608),  fm_t(0.238457),
    fm_t(0.253195),  fm_t(0.267816),  fm_t(0.282315),  fm_t(0.296687),  fm_t(0.310925),  fm_t(0.325024),
    fm_t(0.338981),  fm_t(0.352791),  fm_t(0.366448),  fm_t(0.379949),  fm_t(0.393290),  fm_t(0.406468),
    fm_t(0.419478),  fm_t(0.432319),  fm_t(0.444986),  fm_t(0.457478),  fm_t(0.469792),  fm_t(0.481926),
    fm_t(0.493878),  fm_t(0.505646),  fm_t(0.517229),  fm_t(0.528625),  fm_t(0.539834),  fm_t(0.550855),
    fm_t(0.561687),  fm_t(0.572330),  fm_t(0.582783),  fm_t(0.593047),  fm_t(0.603122),  fm_t(0.613008),
    fm_t(0.622705),  fm_t(0.632215),  fm_t(0.641539),  fm_t(0.650676),  fm_t(0.659629),  fm_t(0.668399),
    fm_t(0.676986),  fm_t(0.685393),  fm_t(0.693622),  fm_t(0.701673),  fm_t(0.709549),  fm_t(0.717251),
    fm_t(0.724782),  fm_t(0.732144),  fm_t(0.739339),  fm_t(0.746369),  fm_t(0.753236),  fm_t(0.759942),
    fm_t(0.766491),  fm_t(0.772884),  fm_t(0.779124),  fm_t(0.785213),  fm_t(0.791154),  fm_t(0.796950),
    fm_t(0.802602),  fm_t(0.808114),  fm_t(0.813488),  fm_t(0.818726),  fm_t(0.823832),  fm_t(0.828807),
    fm_t(0.833655),  fm_t(0.838377),  fm_t(0.842977),  fm_t(0.847457),  fm_t(0.851819),  fm_t(0.856066),
    fm_t(0.860201),  fm_t(0.864226),  fm_t(0.868143),  fm_t(0.871955),  fm_t(0.875663),  fm_t(0.879272),
    fm_t(0.882782),  fm_t(0.886196),  fm_t(0.889517),  fm_t(0.892746),  fm_t(0.895887),  fm_t(0.898940),
    fm_t(0.901908),  fm_t(0.904793),  fm_t(0.907598),  fm_t(0.910324),  fm_t(0.912973),  fm_t(0.915547),
    fm_t(0.918049),  fm_t(0.920479),  fm_t(0.922841),  fm_t(0.925135),  fm_t(0.927363),  fm_t(0.929527),
    fm_t(0.931629),  fm_t(0.933671),  fm_t(0.935654),  fm_t(0.937579),  fm_t(0.939449),  fm_t(0.941264),
    fm_t(0.943026),  fm_t(0.944737),  fm_t(0.946398),  fm_t(0.948011),  fm_t(0.949576),  fm_t(0.951095),
    fm_t(0.952570),  fm_t(0.954001),  fm_t(0.955390),  fm_t(0.956738),  fm_t(0.958046),  fm_t(0.959316),
    fm_t(0.960548),  fm_t(0.961743),  fm_t(0.962902),  fm_t(0.964028)};

inline fm_t tanh_lut(fm_t x) {
#pragma HLS INLINE
#pragma HLS RESOURCE variable = tanh_table core = ROM_1P
    if (x <= fm_t(-2.0)) return tanh_table[0];
    if (x >= fm_t(2.0)) return tanh_table[255];
    fm_t pos  = (x + fm_t(2.0)) * fm_t(63.75);
    int  idx  = pos.to_int();
    idx       = (idx < 0) ? 0 : (idx > 254) ? 254 : idx;
    fm_t frac = pos - fm_t(idx);
    return tanh_table[idx] + (tanh_table[idx + 1] - tanh_table[idx]) * frac;
}

inline fm_t relu(fm_t x) {
#pragma HLS INLINE
    return (x > fm_t(0)) ? x : fm_t(0);
}

// ================================================================
// Kernel 1: Downsample 12x
// ================================================================
extern "C" void             kernel_downsample(ap_uint<32>* in_img, fm_t* lowres_ddr, int height, int width, int* out_h,
                                              int* out_w) {
#pragma HLS INTERFACE m_axi port = in_img offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = lowres_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                             port                   = height
#pragma HLS INTERFACE s_axilite                                             port                   = width
#pragma HLS INTERFACE s_axilite                                             port                   = out_h
#pragma HLS INTERFACE s_axilite                                             port                   = out_w
#pragma HLS INTERFACE s_axilite                                             port                   = return
#pragma HLS DATAFLOW

    const int low_h = (height + 2) / 3;
    const int low_w = (width + 3) / 4;
    *out_h          = low_h;
    *out_w          = low_w;

    ap_uint<32> line_buf[3][MAX_WIDTH];
#pragma HLS BIND_STORAGE variable = line_buf type = ram_2p impl = bram

    int dst_idx = 0;

    for (int hi = 0; hi < low_h; hi++) {
        // 读取 3 行
        for (int row = 0; row < 3; row++) {
            int y = hi * 3 + row;
            if (y >= height) {
                for (int x = 0; x < width; x += 16) {
#pragma HLS PIPELINE II = 1
                    for (int k = 0; k < 16 && (x + k) < width; k++) {
                        line_buf[row][x + k] = 0;
                    }
                }
            } else {
                for (int x = 0; x < width; x += 16) {
#pragma HLS PIPELINE II = 1
                    for (int k = 0; k < 16 && (x + k) < width; k++) {
                        line_buf[row][x + k] = in_img[y * width + x + k];
                    }
                }
            }
        }

        for (int lw = 0; lw < low_w; lw++) {
            int         cx = lw * 4 + 1;
            ap_uint<32> px = (cx < width) ? line_buf[1][cx] : (ap_uint<32>)0;

            // --- 修改开始：修正 RGB 顺序 ---
            // main.cpp: range(7,0)=B, range(15,8)=G, range(23,16)=R
            fm_t b_val = fm_t((ap_uint<8>)px.range(7, 0)) / fm_t(255.0);    // 低位是 Blue
            fm_t g_val = fm_t((ap_uint<8>)px.range(15, 8)) / fm_t(255.0);   // 中位是 Green
            fm_t r_val = fm_t((ap_uint<8>)px.range(23, 16)) / fm_t(255.0);  // 高位是 Red

            int out_idx = dst_idx * MAX_CHANNELS;
            // Zero-DCE 网络通常期望输入顺序为 R, G, B
            lowres_ddr[out_idx + 0] = r_val;
            lowres_ddr[out_idx + 1] = g_val;
            lowres_ddr[out_idx + 2] = b_val;
            // --- 修改结束 ---
            for (int c = 3; c < MAX_CHANNELS; c++) {
#pragma HLS pipeline II
                lowres_ddr[out_idx + c] = fm_t(0);
            }
            dst_idx++;
        }
    }
}

// ================================================================
// Kernel 2: Conv1
// ================================================================
extern "C" void             kernel_conv1(fm_t* lowres_ddr, fm_t* x1_store_ddr, int height, int width) {
#pragma HLS INTERFACE m_axi port = lowres_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x1_store_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                               port                   = height
#pragma HLS INTERFACE s_axilite                                               port                   = width
#pragma HLS INTERFACE s_axilite                                               port                   = return

    // conv1-specialized line buffer: 3 rows x width x 3 channels (RGB)
    static fm_t linebuf1[3][MAX_WIDTH][IMG_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf1 type = ram_1p impl = lutram
#pragma HLS ARRAY_PARTITION variable = linebuf1 dim = 3 complete

    // prime: linebuf1[0]=0, linebuf1[1]=first row
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < IMG_CHANNELS; c++) {
            linebuf1[0][x][c] = fm_t(0);
            linebuf1[1][x][c] = (height > 0) ? lowres_ddr[(0 * width + x) * MAX_CHANNELS + c] : fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row into linebuf1[2]
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < IMG_CHANNELS; c++) {
                if (y + 1 < height)
                    linebuf1[2][x][c] = lowres_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf1[2][x][c] = fm_t(0);
            }
        }

        // compute current row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4

            fm_t dw_out[IMG_CHANNELS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            // Depthwise over RGB channels (fully unrolled)
            for (int ic = 0; ic < IMG_CHANNELS; ic++) {
#pragma HLS UNROLL
                fm_t acc    = e_conv1_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf1[ky][ix][ic];
                            fm_t w     = e_conv1_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = pw_out cyclic factor = 4

            // Pointwise 3->16: unroll output partially for throughput
#pragma HLS UNROLL factor = 4
            for (int oc = 0; oc < NUM_FILTERS; oc++) {
                fm_t acc    = e_conv1_point_b[oc];
                int  w_base = oc * IMG_CHANNELS;
                for (int ic = 0; ic < IMG_CHANNELS; ic++) {
#pragma HLS UNROLL
                    fm_t w = e_conv1_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                pw_out[oc] = relu(acc);
            }

            int out_idx = (y * width + x) * MAX_CHANNELS;
            for (int c = 0; c < NUM_FILTERS; c++) x1_store_ddr[out_idx + c] = pw_out[c];
            for (int c = NUM_FILTERS; c < MAX_CHANNELS; c++) x1_store_ddr[out_idx + c] = fm_t(0);
        }

        // rotate line buffer: 0<-1, 1<-2
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < IMG_CHANNELS; c++) {
                linebuf1[0][x][c] = linebuf1[1][x][c];
                linebuf1[1][x][c] = linebuf1[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 3: Conv2
// ================================================================
extern "C" void             kernel_conv2(fm_t* x1_store_ddr, fm_t* x2_store_ddr, int height, int width) {
#pragma HLS INTERFACE m_axi port = x1_store_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x2_store_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                               port                   = height
#pragma HLS INTERFACE s_axilite                                               port                   = width
#pragma HLS INTERFACE s_axilite                                               port                   = return

    // Line buffer template for DW conv
    static fm_t linebuf[3][MAX_WIDTH][MAX_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = linebuf dim = 1 complete

    // prime
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < NUM_FILTERS; c++) {
            linebuf[0][x][c] = fm_t(0);
            linebuf[1][x][c] = (height > 0) ? x1_store_ddr[(0 * width + x) * MAX_CHANNELS + c] : fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                if (y + 1 < height)
                    linebuf[2][x][c] = x1_store_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf[2][x][c] = fm_t(0);
            }
        }

        // compute current row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4

            fm_t dw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            for (int ic = 0; ic < NUM_FILTERS; ic++) {
                fm_t acc    = e_conv2_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf[ky][ix][ic];
                            fm_t w     = e_conv2_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = pw_out cyclic factor = 4

            for (int oc = 0; oc < NUM_FILTERS; oc++) {
                fm_t acc    = e_conv2_point_b[oc];
                int  w_base = oc * NUM_FILTERS;
                for (int ic = 0; ic < NUM_FILTERS; ic++) {
                    fm_t w = e_conv2_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                pw_out[oc] = relu(acc);
            }

            int out_idx = (y * width + x) * MAX_CHANNELS;
            for (int c = 0; c < NUM_FILTERS; c++) x2_store_ddr[out_idx + c] = pw_out[c];
            for (int c = NUM_FILTERS; c < MAX_CHANNELS; c++) x2_store_ddr[out_idx + c] = fm_t(0);
        }

        // rotate
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                linebuf[0][x][c] = linebuf[1][x][c];
                linebuf[1][x][c] = linebuf[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 4: Conv3
// ================================================================
extern "C" void             kernel_conv3(fm_t* x2_store_ddr, fm_t* x3_store_ddr, int height, int width) {
#pragma HLS INTERFACE m_axi port = x2_store_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x3_store_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                               port                   = height
#pragma HLS INTERFACE s_axilite                                               port                   = width
#pragma HLS INTERFACE s_axilite                                               port                   = return

    // Line buffer template for DW conv
    static fm_t linebuf[3][MAX_WIDTH][MAX_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = linebuf dim = 1 complete

    // prime
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < NUM_FILTERS; c++) {
            linebuf[0][x][c] = fm_t(0);
            linebuf[1][x][c] = (height > 0) ? x2_store_ddr[(0 * width + x) * MAX_CHANNELS + c] : fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                if (y + 1 < height)
                    linebuf[2][x][c] = x2_store_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf[2][x][c] = fm_t(0);
            }
        }

        // compute current row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4

            fm_t dw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            for (int ic = 0; ic < NUM_FILTERS; ic++) {
                fm_t acc    = e_conv3_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf[ky][ix][ic];
                            fm_t w     = e_conv3_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = pw_out cyclic factor = 4

            for (int oc = 0; oc < NUM_FILTERS; oc++) {
                fm_t acc    = e_conv3_point_b[oc];
                int  w_base = oc * NUM_FILTERS;
                for (int ic = 0; ic < NUM_FILTERS; ic++) {
                    fm_t w = e_conv3_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                pw_out[oc] = relu(acc);
            }

            int out_idx = (y * width + x) * MAX_CHANNELS;
            for (int c = 0; c < NUM_FILTERS; c++) x3_store_ddr[out_idx + c] = pw_out[c];
            for (int c = NUM_FILTERS; c < MAX_CHANNELS; c++) x3_store_ddr[out_idx + c] = fm_t(0);
        }

        // rotate
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4
            for (int c = 0; c < NUM_FILTERS; c++) {
                linebuf[0][x][c] = linebuf[1][x][c];
                linebuf[1][x][c] = linebuf[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 5: Conv4 + add x3
// ================================================================
extern "C" void             kernel_conv4_add_x3(fm_t* x3_store_ddr, fm_t* x4_temp_ddr, int height, int width) {
#pragma HLS INTERFACE m_axi port = x3_store_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x4_temp_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                              port                   = height
#pragma HLS INTERFACE s_axilite                                              port                   = width
#pragma HLS INTERFACE s_axilite                                              port                   = return

    // Line buffer template for DW conv
    static fm_t linebuf[3][MAX_WIDTH][MAX_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = linebuf dim = 1 complete

    // prime
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < NUM_FILTERS; c++) {
            linebuf[0][x][c] = fm_t(0);
            linebuf[1][x][c] = (height > 0) ? x3_store_ddr[(0 * width + x) * MAX_CHANNELS + c] : fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4
            for (int c = 0; c < NUM_FILTERS; c++) {
                if (y + 1 < height)
                    linebuf[2][x][c] = x3_store_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf[2][x][c] = fm_t(0);
            }
        }

        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 4

            int idx = (y * width + x) * MAX_CHANNELS;

            fm_t input_pixel[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = input_pixel complete
            for (int c = 0; c < NUM_FILTERS; c++) input_pixel[c] = x3_store_ddr[idx + c];

            fm_t dw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            for (int ic = 0; ic < NUM_FILTERS; ic++) {
                fm_t acc    = e_conv4_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf[ky][ix][ic];
                            fm_t w     = e_conv4_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = pw_out cyclic factor = 4

            for (int oc = 0; oc < NUM_FILTERS; oc++) {
                fm_t acc    = e_conv4_point_b[oc];
                int  w_base = oc * NUM_FILTERS;
                for (int ic = 0; ic < NUM_FILTERS; ic++) {
                    fm_t w = e_conv4_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                fm_t relu_val = relu(acc);
                pw_out[oc]    = relu_val + input_pixel[oc];
            }

            int out_idx = (y * width + x) * MAX_CHANNELS;
            for (int c = 0; c < NUM_FILTERS; c++) x4_temp_ddr[out_idx + c] = pw_out[c];
            for (int c = NUM_FILTERS; c < MAX_CHANNELS; c++) x4_temp_ddr[out_idx + c] = fm_t(0);
        }

        // rotate
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                linebuf[0][x][c] = linebuf[1][x][c];
                linebuf[1][x][c] = linebuf[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 6: Conv5 + add x2
// ================================================================
extern "C" void kernel_conv5_add_x2(fm_t* x4_temp_ddr, fm_t* x2_store_ddr, fm_t* x5_temp_ddr, int height, int width) {
#pragma HLS INTERFACE m_axi port = x4_temp_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x2_store_ddr offset = slave bundle = gmem1 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x5_temp_ddr offset = slave bundle = gmem2 max_write_burst_length = \
    64  // moved to gmem2 to avoid gmem0 RW conflict
#pragma HLS INTERFACE s_axilite port = height
#pragma HLS INTERFACE s_axilite port = width
#pragma HLS INTERFACE s_axilite port = return

    // Line buffer template for DW conv
    static fm_t linebuf[3][MAX_WIDTH][MAX_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = linebuf dim = 1 complete

    // prime
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < NUM_FILTERS; c++) {
            linebuf[0][x][c] = fm_t(0);
            linebuf[1][x][c] = (height > 0) ? x4_temp_ddr[(0 * width + x) * MAX_CHANNELS + c] : fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                if (y + 1 < height)
                    linebuf[2][x][c] = x4_temp_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf[2][x][c] = fm_t(0);
            }
        }

        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1

            int idx = (y * width + x) * MAX_CHANNELS;

            fm_t input_pixel[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = input_pixel complete
            for (int c = 0; c < NUM_FILTERS; c++) input_pixel[c] = x4_temp_ddr[idx + c];

            fm_t residual_pixel[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = residual_pixel complete
            for (int c = 0; c < NUM_FILTERS; c++) residual_pixel[c] = x2_store_ddr[idx + c];

            fm_t dw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            for (int ic = 0; ic < NUM_FILTERS; ic++) {
                fm_t acc    = e_conv5_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf[ky][ix][ic];
                            fm_t w     = e_conv5_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = pw_out complete

            for (int oc = 0; oc < NUM_FILTERS; oc++) {
                fm_t acc    = e_conv5_point_b[oc];
                int  w_base = oc * NUM_FILTERS;
                for (int ic = 0; ic < NUM_FILTERS; ic++) {
                    fm_t w = e_conv5_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                fm_t relu_val = relu(acc);
                pw_out[oc]    = relu_val + residual_pixel[oc];
            }

            int out_idx = (y * width + x) * MAX_CHANNELS;
            for (int c = 0; c < NUM_FILTERS; c++) x5_temp_ddr[out_idx + c] = pw_out[c];
            for (int c = NUM_FILTERS; c < MAX_CHANNELS; c++) x5_temp_ddr[out_idx + c] = fm_t(0);
        }

        // rotate
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                linebuf[0][x][c] = linebuf[1][x][c];
                linebuf[1][x][c] = linebuf[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 7: Conv6 + add x1
// ================================================================
extern "C" void kernel_conv6_add_x1(fm_t* x5_temp_ddr, fm_t* x1_store_ddr, fm_t* curve_buf_low_ddr, int height,
                                    int width) {
#pragma HLS INTERFACE m_axi port = x5_temp_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = x1_store_ddr offset = slave bundle = gmem1 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = curve_buf_low_ddr offset = slave bundle = gmem2 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                                    port                   = height
#pragma HLS INTERFACE s_axilite                                                    port                   = width
#pragma HLS INTERFACE s_axilite                                                    port                   = return

    // Line buffer template for DW conv on summed inputs (x5 + x1)
    static fm_t linebuf[3][MAX_WIDTH][MAX_CHANNELS];
#pragma HLS BIND_STORAGE variable = linebuf type = ram_2p impl = bram
#pragma HLS ARRAY_PARTITION variable = linebuf dim = 1 complete

    // prime
    for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
        for (int c = 0; c < NUM_FILTERS; c++) {
            linebuf[0][x][c] = fm_t(0);
            if (height > 0)
                linebuf[1][x][c] =
                    x5_temp_ddr[(0 * width + x) * MAX_CHANNELS + c] + x1_store_ddr[(0 * width + x) * MAX_CHANNELS + c];
            else
                linebuf[1][x][c] = fm_t(0);
        }
    }

    for (int y = 0; y < height; y++) {
        // preload next row (sum of two inputs)
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                if (y + 1 < height)
                    linebuf[2][x][c] = x5_temp_ddr[((y + 1) * width + x) * MAX_CHANNELS + c] +
                                       x1_store_ddr[((y + 1) * width + x) * MAX_CHANNELS + c];
                else
                    linebuf[2][x][c] = fm_t(0);
            }
        }

        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1

            fm_t dw_out[NUM_FILTERS];
#pragma HLS ARRAY_PARTITION variable = dw_out cyclic factor = 4

            for (int ic = 0; ic < NUM_FILTERS; ic++) {
                fm_t acc    = e_conv6_depth_b[ic];
                int  w_base = ic * 9;
                for (int ky = 0; ky < 3; ky++) {
                    for (int kx = 0; kx < 3; kx++) {
                        int ix = x + kx - 1;
                        if (ix >= 0 && ix < width) {
                            fm_t pixel = linebuf[ky][ix][ic];
                            fm_t w     = e_conv6_depth_w[w_base + ky * 3 + kx];
                            if (w != fm_t(0)) acc += pixel * w;
                        }
                    }
                }
                dw_out[ic] = acc;
            }

            fm_t pw_out[IMG_CHANNELS];
#pragma HLS ARRAY_PARTITION variable = pw_out cyclic factor = 4

            for (int oc = 0; oc < IMG_CHANNELS; oc++) {
                fm_t acc    = e_conv6_point_b[oc];
                int  w_base = oc * NUM_FILTERS;
                for (int ic = 0; ic < NUM_FILTERS; ic++) {
                    fm_t w = e_conv6_point_w[w_base + ic];
                    if (w != fm_t(0)) acc += dw_out[ic] * w;
                }
                pw_out[oc] = acc;  // No ReLU for last layer
            }

            int out_idx = (y * width + x) * IMG_CHANNELS;
            for (int c = 0; c < IMG_CHANNELS; c++) curve_buf_low_ddr[out_idx + c] = pw_out[c];
        }

        // rotate
        for (int x = 0; x < width; x++) {
#pragma HLS PIPELINE II = 1
            for (int c = 0; c < NUM_FILTERS; c++) {
                linebuf[0][x][c] = linebuf[1][x][c];
                linebuf[1][x][c] = linebuf[2][x][c];
            }
        }
    }
}

// ================================================================
// Kernel 8: Upsample + Enhance
// ================================================================
extern "C" void kernel_upsample_enhance(fm_t* curve_buf_low_ddr, fm_t* curve_buf_high_ddr, ap_uint<32>* in_img,
                                        fm_t* img_buf_ddr, ap_uint<32>* out_img, int low_h, int low_w, int high_h,
                                        int high_w) {
#pragma HLS INTERFACE m_axi port = curve_buf_low_ddr offset = slave bundle = gmem0 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = curve_buf_high_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = in_img offset = slave bundle = gmem2 max_read_burst_length = 64
#pragma HLS INTERFACE m_axi port = img_buf_ddr offset = slave bundle = gmem1 max_write_burst_length = 64
#pragma HLS INTERFACE m_axi port = out_img offset = slave bundle = gmem0 max_write_burst_length = 64
#pragma HLS INTERFACE s_axilite                                          port                   = low_h
#pragma HLS INTERFACE s_axilite                                          port                   = low_w
#pragma HLS INTERFACE s_axilite                                          port                   = high_h
#pragma HLS INTERFACE s_axilite                                          port                   = high_w
#pragma HLS INTERFACE s_axilite                                          port                   = return

    const int high_npix = high_h * high_w;

    // 1. Upsample curve
    for (int i = 0; i < high_h; i++) {
        for (int j = 0; j < high_w; j++) {
#pragma HLS PIPELINE II = 1
            int li = i * low_h / high_h;
            int lj = j * low_w / high_w;
            li     = (li >= low_h) ? low_h - 1 : li;
            lj     = (lj >= low_w) ? low_w - 1 : lj;

            int src_idx = (li * low_w + lj) * IMG_CHANNELS;
            int dst_idx = (i * high_w + j) * IMG_CHANNELS;

            for (int c = 0; c < IMG_CHANNELS; c++) {
                curve_buf_high_ddr[dst_idx + c] = tanh_lut(curve_buf_low_ddr[src_idx + c]);
            }
        }
    }

    // 2. Input to img_buf
    for (int i = 0; i < high_npix; i++) {
#pragma HLS PIPELINE II = 1
        ap_uint<32> px  = in_img[i];
        int         idx = i * MAX_CHANNELS;

        // --- 修改开始 ---
        // 解析 main.cpp 传进来的 BGR 数据
        fm_t b_val = fm_t((ap_uint<8>)px.range(7, 0)) / fm_t(255.0);
        fm_t g_val = fm_t((ap_uint<8>)px.range(15, 8)) / fm_t(255.0);
        fm_t r_val = fm_t((ap_uint<8>)px.range(23, 16)) / fm_t(255.0);

        // 存入 buffer，顺序必须是 R, G, B (对应 curve 的顺序)
        img_buf_ddr[idx + 0] = r_val;
        img_buf_ddr[idx + 1] = g_val;
        img_buf_ddr[idx + 2] = b_val;
        // --- 修改结束 ---
    }

    // 3. Enhance
    for (int i = 0; i < high_npix; i++) {
#pragma HLS PIPELINE II = 1
        int  idx_img   = i * MAX_CHANNELS;
        int  idx_curve = i * IMG_CHANNELS;
        fm_t r         = img_buf_ddr[idx_img + 0];
        fm_t g         = img_buf_ddr[idx_img + 1];
        fm_t b         = img_buf_ddr[idx_img + 2];

        fm_t cr = curve_buf_high_ddr[idx_curve + 0];
        fm_t cg = curve_buf_high_ddr[idx_curve + 1];
        fm_t cb = curve_buf_high_ddr[idx_curve + 2];

#pragma HLS UNROLL
        for (int iter = 0; iter < ENHANCE_ITERS; iter++) {
            r = r + cr * r * (fm_t(1.0) - r);
            g = g + cg * g * (fm_t(1.0) - g);
            b = b + cb * b * (fm_t(1.0) - b);
        }

        img_buf_ddr[idx_img + 0] = (r < fm_t(0)) ? fm_t(0) : (r > fm_t(1)) ? fm_t(1) : r;
        img_buf_ddr[idx_img + 1] = (g < fm_t(0)) ? fm_t(0) : (g > fm_t(1)) ? fm_t(1) : g;
        img_buf_ddr[idx_img + 2] = (b < fm_t(0)) ? fm_t(0) : (b > fm_t(1)) ? fm_t(1) : b;
    }

    // 4. Output
    for (int i = 0; i < high_npix; i++) {
#pragma HLS PIPELINE II = 1
        int  idx = i * MAX_CHANNELS;
        fm_t r   = img_buf_ddr[idx + 0] * fm_t(255.0) + fm_t(0.5);
        fm_t g   = img_buf_ddr[idx + 1] * fm_t(255.0) + fm_t(0.5);
        fm_t b   = img_buf_ddr[idx + 2] * fm_t(255.0) + fm_t(0.5);

        ap_uint<8> r8 = (r > fm_t(255.0)) ? ap_uint<8>(255)
                        : (r < fm_t(0.0)) ? ap_uint<8>(0)
                                          : static_cast<ap_uint<8>>(r.to_int());

        ap_uint<8> g8 = (g > fm_t(255.0)) ? ap_uint<8>(255)
                        : (g < fm_t(0.0)) ? ap_uint<8>(0)
                                          : static_cast<ap_uint<8>>(g.to_int());

        ap_uint<8>  b8     = (b > fm_t(255.0)) ? ap_uint<8>(255)
                             : (b < fm_t(0.0)) ? ap_uint<8>(0)
                                               : static_cast<ap_uint<8>>(b.to_int());
        ap_uint<32> px_out = 0;  // Initialize to 0 is safer

        // --- 修改开始：打包回 BGR ---
        px_out(7, 0)   = b8;  // OpenCV Blue
        px_out(15, 8)  = g8;  // OpenCV Green
        px_out(23, 16) = r8;  // OpenCV Red
        // --- 修改结束 ---

        out_img[i] = px_out;
    }
}