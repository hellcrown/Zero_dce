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
#define MAX_HEIGHT 480
#define MAX_WIDTH 800
#define IMG_CHANNELS 3
#define NUM_FILTERS 32
#define MAX_CHANNELS 64
#define PIXEL_CH 64
#define KERNEL 3
#define ENHANCE_ITERS 6

#define MAX_LOW_H (MAX_HEIGHT / 12)
#define MAX_LOW_W (MAX_WIDTH / 12)

// Depth constants for m_axi interfaces (mem_t = 128-bit)
// lowres_ddr: each low-res pixel stores RGB in one 128-bit word (low 48 bits used)
#define DEPTH_LOWRES_PIX (MAX_LOW_H * MAX_LOW_W)
// feature_maps/x1..x6: 32 channels, 16-bit each => 4 mem_t words per pixel
#define DEPTH_FEATURE_MAP (MAX_LOW_H * MAX_LOW_W * 4)
// Legacy alias kept for backward compatibility with old host code.
#define DEPTH_LOWRES DEPTH_FEATURE_MAP
// curve_buf_low_ddr: low_npix * IMG_CHANNELS
#define DEPTH_CURVE_LOW ((MAX_LOW_H * MAX_LOW_W * IMG_CHANNELS + 7) / 8)
// curve_buf_high_ddr, img_buf_ddr: height * width * IMG_CHANNELS
#define DEPTH_HIGHRES ((MAX_HEIGHT * MAX_WIDTH * IMG_CHANNELS + 7) / 8)

// RGB565 buffers (u32 words). Each u32 packs two RGB565 pixels.
#define DEPTH_IMG ((MAX_HEIGHT * MAX_WIDTH) >> 1)

#define SYSTOLIC_PE 4
#define PW_OUT_BLOCK 2

void zero_dce_accel(ap_uint<32>* in_img,   // input image
                    ap_uint<32>* out_img,  // output enhanced image
                    // DDR buffers (must be allocated in PS and their base addrs passed in)
                    mem_t* lowres_ddr,          // packed: 8 x 16-bit per 128-bit word
                    mem_t* feature_maps,        // storage for x1..x6
                    mem_t* curve_buf_low_ddr,   // packed enhance_t
                    mem_t* curve_buf_high_ddr,  // packed enhance_t
                    fm_t* img_buf_ddr,         // packed enhance_t (fm_t elements)
                    int height, int width);

#endif