#ifndef ZERO_DCE_H
#define ZERO_DCE_H

#include <hls_math.h>

#include <algorithm>
#include <cmath>

#include "ap_fixed.h"
#include "ap_int.h"
#include "hls_stream.h"
#include "weights_fixed_pruned.h"

typedef ap_fixed<16, 8, AP_RND, AP_SAT> fm_t;       // 7位整数+7位小数
typedef ap_fixed<16, 8, AP_RND, AP_SAT> enhance_t;  // 与fm_t保持相同精度

using mem_t = ap_uint<128>;

// ================ 配置 ================
#define MAX_HEIGHT 720
#define MAX_WIDTH 1280
#define IMG_CHANNELS 3
#define NUM_FILTERS 16
#define MAX_CHANNELS 16
#define PIXEL_CH 16
#define KERNEL 3
#define ENHANCE_ITERS 8

#define MAX_LOW_H ((MAX_HEIGHT + 2) / 3)
#define MAX_LOW_W ((MAX_WIDTH + 3) / 4)

// Depth constants for m_axi interfaces (mem_t = 128-bit)
// lowres_ddr, x*_store_ddr: packed 16ch => 2 mem_t per pixel
#define DEPTH_LOWRES (MAX_LOW_H * MAX_LOW_W * 2)
// curve_buf_low_ddr: low_npix * IMG_CHANNELS
#define DEPTH_CURVE_LOW ((MAX_LOW_H * MAX_LOW_W * IMG_CHANNELS + 7) / 8)
// curve_buf_high_ddr, img_buf_ddr: height * width * IMG_CHANNELS
#define DEPTH_HIGHRES ((MAX_HEIGHT * MAX_WIDTH * IMG_CHANNELS + 7) / 8)

// ================= DDR layout for reduced top-level congestion =================
// Merge multiple intermediate DDR buffers into a single base pointer per AXI bundle.
// This reduces AXI-Lite address registers and control/route congestion at top level.

// gmem1 holds: lowres + x1..x6 (each uses DEPTH_LOWRES words)
#define GMEM1_NUM_BANKS 7
#define DEPTH_GMEM1 (GMEM1_NUM_BANKS * DEPTH_LOWRES)

// gmem2 holds: curve_low + curve_high + img_buf
#define DEPTH_GMEM2 (DEPTH_CURVE_LOW + (2 * DEPTH_HIGHRES))

// Offsets in mem_t words
#define GMEM1_OFF_LOWRES 0
#define GMEM1_OFF_X1 (GMEM1_OFF_LOWRES + DEPTH_LOWRES)
#define GMEM1_OFF_X2 (GMEM1_OFF_X1 + DEPTH_LOWRES)
#define GMEM1_OFF_X3 (GMEM1_OFF_X2 + DEPTH_LOWRES)
#define GMEM1_OFF_X4 (GMEM1_OFF_X3 + DEPTH_LOWRES)
#define GMEM1_OFF_X5 (GMEM1_OFF_X4 + DEPTH_LOWRES)
#define GMEM1_OFF_X6 (GMEM1_OFF_X5 + DEPTH_LOWRES)

#define GMEM2_OFF_CURVE_LOW 0
#define GMEM2_OFF_CURVE_HIGH (GMEM2_OFF_CURVE_LOW + DEPTH_CURVE_LOW)
#define GMEM2_OFF_IMG_BUF (GMEM2_OFF_CURVE_HIGH + DEPTH_HIGHRES)

#define SYSTOLIC_PE 4
#define PW_OUT_BLOCK 2

void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // Merged DDR buffers (base pointers)
                    // gmem1_base layout: [lowres][x1][x2][x3][x4][x5][x6]
                    mem_t* gmem1_base,
                    // gmem2_base layout: [curve_low][curve_high][img_buf]
                    mem_t* gmem2_base,
                    int height, int width);

#endif