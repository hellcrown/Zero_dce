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

// Depth constants for m_axi interfaces (calculated as num_elements / 8 for mem_t packed)
// lowres_ddr, x*_store_ddr: low_npix * MAX_CHANNELS
#define DEPTH_LOWRES ((MAX_LOW_H * MAX_LOW_W * MAX_CHANNELS + 7) / 8)
// curve_buf_low_ddr: low_npix * IMG_CHANNELS
#define DEPTH_CURVE_LOW ((MAX_LOW_H * MAX_LOW_W * IMG_CHANNELS + 7) / 8)
// curve_buf_high_ddr, img_buf_ddr: height * width * IMG_CHANNELS
#define DEPTH_HIGHRES ((MAX_HEIGHT * MAX_WIDTH * IMG_CHANNELS + 7) / 8)

#define SYSTOLIC_PE 4
#define PW_OUT_BLOCK 2

void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // DDR buffers (must be allocated in PS and their base addrs passed in)
                    mem_t* lowres_ddr,          // packed: 8 x 16-bit per 128-bit word
                    mem_t* x1_store_ddr,        // packed store
                    mem_t* x2_store_ddr,        // packed store
                    mem_t* x3_store_ddr,        // packed store
                    mem_t* x4_store_ddr,        // packed store
                    mem_t* x5_store_ddr,        // packed store
                    mem_t* x6_store_ddr,        // packed store
                    mem_t* curve_buf_low_ddr,   // packed enhance_t
                    mem_t* curve_buf_high_ddr,  // packed enhance_t
                    mem_t* img_buf_ddr,         // packed enhance_t
                    int height, int width);

#endif