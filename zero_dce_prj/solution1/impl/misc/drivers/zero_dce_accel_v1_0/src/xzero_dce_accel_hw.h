// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// control
// 0x00 : reserved
// 0x04 : reserved
// 0x08 : reserved
// 0x0c : reserved
// 0x10 : Data signal of in_img
//        bit 31~0 - in_img[31:0] (Read/Write)
// 0x14 : Data signal of in_img
//        bit 31~0 - in_img[63:32] (Read/Write)
// 0x18 : reserved
// 0x1c : Data signal of out_img
//        bit 31~0 - out_img[31:0] (Read/Write)
// 0x20 : Data signal of out_img
//        bit 31~0 - out_img[63:32] (Read/Write)
// 0x24 : reserved
// 0x28 : Data signal of lowres_ddr
//        bit 31~0 - lowres_ddr[31:0] (Read/Write)
// 0x2c : Data signal of lowres_ddr
//        bit 31~0 - lowres_ddr[63:32] (Read/Write)
// 0x30 : reserved
// 0x34 : Data signal of x1_store_ddr
//        bit 31~0 - x1_store_ddr[31:0] (Read/Write)
// 0x38 : Data signal of x1_store_ddr
//        bit 31~0 - x1_store_ddr[63:32] (Read/Write)
// 0x3c : reserved
// 0x40 : Data signal of x2_store_ddr
//        bit 31~0 - x2_store_ddr[31:0] (Read/Write)
// 0x44 : Data signal of x2_store_ddr
//        bit 31~0 - x2_store_ddr[63:32] (Read/Write)
// 0x48 : reserved
// 0x4c : Data signal of x3_store_ddr
//        bit 31~0 - x3_store_ddr[31:0] (Read/Write)
// 0x50 : Data signal of x3_store_ddr
//        bit 31~0 - x3_store_ddr[63:32] (Read/Write)
// 0x54 : reserved
// 0x58 : Data signal of x4_store_ddr
//        bit 31~0 - x4_store_ddr[31:0] (Read/Write)
// 0x5c : Data signal of x4_store_ddr
//        bit 31~0 - x4_store_ddr[63:32] (Read/Write)
// 0x60 : reserved
// 0x64 : Data signal of x5_store_ddr
//        bit 31~0 - x5_store_ddr[31:0] (Read/Write)
// 0x68 : Data signal of x5_store_ddr
//        bit 31~0 - x5_store_ddr[63:32] (Read/Write)
// 0x6c : reserved
// 0x70 : Data signal of x6_store_ddr
//        bit 31~0 - x6_store_ddr[31:0] (Read/Write)
// 0x74 : Data signal of x6_store_ddr
//        bit 31~0 - x6_store_ddr[63:32] (Read/Write)
// 0x78 : reserved
// 0x7c : Data signal of curve_buf_low_ddr
//        bit 31~0 - curve_buf_low_ddr[31:0] (Read/Write)
// 0x80 : Data signal of curve_buf_low_ddr
//        bit 31~0 - curve_buf_low_ddr[63:32] (Read/Write)
// 0x84 : reserved
// 0x88 : Data signal of curve_buf_high_ddr
//        bit 31~0 - curve_buf_high_ddr[31:0] (Read/Write)
// 0x8c : Data signal of curve_buf_high_ddr
//        bit 31~0 - curve_buf_high_ddr[63:32] (Read/Write)
// 0x90 : reserved
// 0x94 : Data signal of img_buf_ddr
//        bit 31~0 - img_buf_ddr[31:0] (Read/Write)
// 0x98 : Data signal of img_buf_ddr
//        bit 31~0 - img_buf_ddr[63:32] (Read/Write)
// 0x9c : reserved
// 0xa0 : Data signal of height
//        bit 31~0 - height[31:0] (Read/Write)
// 0xa4 : reserved
// 0xa8 : Data signal of width
//        bit 31~0 - width[31:0] (Read/Write)
// 0xac : reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XZERO_DCE_ACCEL_CONTROL_ADDR_IN_IMG_DATA             0x10
#define XZERO_DCE_ACCEL_CONTROL_BITS_IN_IMG_DATA             64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_OUT_IMG_DATA            0x1c
#define XZERO_DCE_ACCEL_CONTROL_BITS_OUT_IMG_DATA            64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_LOWRES_DDR_DATA         0x28
#define XZERO_DCE_ACCEL_CONTROL_BITS_LOWRES_DDR_DATA         64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X1_STORE_DDR_DATA       0x34
#define XZERO_DCE_ACCEL_CONTROL_BITS_X1_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X2_STORE_DDR_DATA       0x40
#define XZERO_DCE_ACCEL_CONTROL_BITS_X2_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X3_STORE_DDR_DATA       0x4c
#define XZERO_DCE_ACCEL_CONTROL_BITS_X3_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X4_STORE_DDR_DATA       0x58
#define XZERO_DCE_ACCEL_CONTROL_BITS_X4_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X5_STORE_DDR_DATA       0x64
#define XZERO_DCE_ACCEL_CONTROL_BITS_X5_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_X6_STORE_DDR_DATA       0x70
#define XZERO_DCE_ACCEL_CONTROL_BITS_X6_STORE_DDR_DATA       64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_CURVE_BUF_LOW_DDR_DATA  0x7c
#define XZERO_DCE_ACCEL_CONTROL_BITS_CURVE_BUF_LOW_DDR_DATA  64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_CURVE_BUF_HIGH_DDR_DATA 0x88
#define XZERO_DCE_ACCEL_CONTROL_BITS_CURVE_BUF_HIGH_DDR_DATA 64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_IMG_BUF_DDR_DATA        0x94
#define XZERO_DCE_ACCEL_CONTROL_BITS_IMG_BUF_DDR_DATA        64
#define XZERO_DCE_ACCEL_CONTROL_ADDR_HEIGHT_DATA             0xa0
#define XZERO_DCE_ACCEL_CONTROL_BITS_HEIGHT_DATA             32
#define XZERO_DCE_ACCEL_CONTROL_ADDR_WIDTH_DATA              0xa8
#define XZERO_DCE_ACCEL_CONTROL_BITS_WIDTH_DATA              32

