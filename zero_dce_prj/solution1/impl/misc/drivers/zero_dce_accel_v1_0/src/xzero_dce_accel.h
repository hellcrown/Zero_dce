// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XZERO_DCE_ACCEL_H
#define XZERO_DCE_ACCEL_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xzero_dce_accel_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XZero_dce_accel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XZero_dce_accel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XZero_dce_accel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XZero_dce_accel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XZero_dce_accel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XZero_dce_accel_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XZero_dce_accel_Initialize(XZero_dce_accel *InstancePtr, UINTPTR BaseAddress);
XZero_dce_accel_Config* XZero_dce_accel_LookupConfig(UINTPTR BaseAddress);
#else
int XZero_dce_accel_Initialize(XZero_dce_accel *InstancePtr, u16 DeviceId);
XZero_dce_accel_Config* XZero_dce_accel_LookupConfig(u16 DeviceId);
#endif
int XZero_dce_accel_CfgInitialize(XZero_dce_accel *InstancePtr, XZero_dce_accel_Config *ConfigPtr);
#else
int XZero_dce_accel_Initialize(XZero_dce_accel *InstancePtr, const char* InstanceName);
int XZero_dce_accel_Release(XZero_dce_accel *InstancePtr);
#endif


void XZero_dce_accel_Set_in_img(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_in_img(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_out_img(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_out_img(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_lowres_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_lowres_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x1_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x1_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x2_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x2_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x3_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x3_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x4_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x4_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x5_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x5_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_x6_store_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_x6_store_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_curve_buf_low_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_curve_buf_low_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_curve_buf_high_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_curve_buf_high_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_img_buf_ddr(XZero_dce_accel *InstancePtr, u64 Data);
u64 XZero_dce_accel_Get_img_buf_ddr(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_height(XZero_dce_accel *InstancePtr, u32 Data);
u32 XZero_dce_accel_Get_height(XZero_dce_accel *InstancePtr);
void XZero_dce_accel_Set_width(XZero_dce_accel *InstancePtr, u32 Data);
u32 XZero_dce_accel_Get_width(XZero_dce_accel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
