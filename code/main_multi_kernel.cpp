// testbench_zero_dce.cpp
// 用于 Vitis HLS C Simulation 的完整 testbench
// 支持一次性跑完整个 Zero-DCE 流程

#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

#include <cassert>
#include <chrono>
#include <iomanip>
#include <iostream>
#include <opencv2/opencv.hpp>
#include <sstream>

#include "ap_fixed.h"
#include "ap_int.h"

// 从原始代码中获取类型定义
typedef ap_fixed<16, 8, AP_RND, AP_SAT> fm_t;

// 从原始代码中获取常量定义
#define MAX_HEIGHT 720
#define MAX_WIDTH 1280
#define IMG_CHANNELS 3
#define NUM_FILTERS 32
#define MAX_CHANNELS 32

// 原始代码中定义的 kernel 函数声明
extern "C" void kernel_downsample(ap_uint<32>* in_img, fm_t* lowres_ddr, int height, int width, int* out_h, int* out_w);

extern "C" void kernel_conv1(fm_t* lowres_ddr, fm_t* x1_store_ddr, int height, int width);

extern "C" void kernel_conv2(fm_t* x1_store_ddr, fm_t* x2_store_ddr, int height, int width);

extern "C" void kernel_conv3(fm_t* x2_store_ddr, fm_t* x3_store_ddr, int height, int width);

extern "C" void kernel_conv4_add_x3(fm_t* x3_store_ddr, fm_t* x4_store_ddr, int height, int width);

extern "C" void kernel_conv5_add_x2(fm_t* x4_store_ddr, fm_t* x2_store_ddr, fm_t* x5_store_ddr, int height, int width);

extern "C" void kernel_conv6_add_x1(fm_t* x5_store_ddr, fm_t* x1_store_ddr, fm_t* curve_buf_low_ddr, int height,
                                    int width);

extern "C" void kernel_upsample_enhance(fm_t* curve_buf_low_ddr, fm_t* curve_buf_high_ddr, ap_uint<32>* in_img,
                                        fm_t* img_buf_ddr, ap_uint<32>* out_img, int low_h, int low_w, int high_h,
                                        int high_w);

// 用于检查目录是否存在
bool directory_exists(const std::string& path) {
    struct stat info;
    return (stat(path.c_str(), &info) == 0 && (info.st_mode & S_IFDIR));
}

// 用于创建目录
bool create_directory(const std::string& path) {
    int result = mkdir(path.c_str(), 0777);
    if (result == 0) return true;
    if (errno == EEXIST) return directory_exists(path);
    return false;
}

int main() {
    // 设置输入图像路径和输出目录
    std::string input_filename = "/home/mingya/zero_dce/images/4.png";
    std::string output_dir     = "/home/mingya/zero_dce/images/output/";

    // 创建输出目录（如果不存在）
    if (!directory_exists(output_dir)) {
        if (!create_directory(output_dir)) {
            std::cerr << "Error: Failed to create output directory\n";
            return -1;
        }
    }

    // 获取当前时间作为输出文件名的一部分
    auto now        = std::chrono::system_clock::now();
    auto now_time_t = std::chrono::system_clock::to_time_t(now);
    auto ms         = std::chrono::duration_cast<std::chrono::milliseconds>(now.time_since_epoch()) % 1000;

    std::stringstream timestamp;
    timestamp << std::put_time(std::localtime(&now_time_t), "%Y%m%d_%H%M%S") << "_" << std::setfill('0') << std::setw(3)
              << ms.count();

    std::string output_filename = output_dir + "enhanced_10_" + timestamp.str() + ".png";

    // 加载输入图像
    cv::Mat img = cv::imread(input_filename, cv::IMREAD_COLOR);
    if (img.empty()) {
        std::cerr << "Error: Could not load " << input_filename << std::endl;
        return -1;
    }

    int height = img.rows;
    int width  = img.cols;
    int size   = height * width;

    std::cout << "Loaded image: " << width << "x" << height << " = " << size << " pixels\n";

    // 分配 DDR 缓冲区
    ap_uint<32>* ddr_in_buf  = new ap_uint<32>[size];
    ap_uint<32>* ddr_out_buf = new ap_uint<32>[size];

    // 计算下采样后的尺寸
    int low_height = (height + 2) / 3;
    int low_width  = (width + 3) / 4;
    int low_npix   = low_height * low_width;

    // 分配所有需要的中间缓冲区
    fm_t* lowres_ddr         = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* x1_store_ddr       = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* x2_store_ddr       = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* x3_store_ddr       = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* x4_store_ddr       = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* x5_store_ddr       = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* curve_buf_low_ddr  = new fm_t[low_npix * MAX_CHANNELS];
    fm_t* curve_buf_high_ddr = new fm_t[size * MAX_CHANNELS];
    fm_t* img_buf_ddr        = new fm_t[size * MAX_CHANNELS];

    // 将 OpenCV BGR 图像转换为 32 位格式（BGR 顺序）
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < width; j++) {
            cv::Vec3b   pixel = img.at<cv::Vec3b>(i, j);
            ap_uint<32> px    = 0;
            // 注意：OpenCV 使用 BGR 顺序，映射为低位->高位：B,G,R
            px.range(7, 0)            = (ap_uint<8>)pixel[0];  // B -> bits 7:0
            px.range(15, 8)           = (ap_uint<8>)pixel[1];  // G -> bits 15:8
            px.range(23, 16)          = (ap_uint<8>)pixel[2];  // R -> bits 23:16
            ddr_in_buf[i * width + j] = px;
        }
    }

    // 调用 Zero-DCE 处理流程
    auto t0 = std::chrono::high_resolution_clock::now();

    // 1. 下采样
    int out_h, out_w;
    kernel_downsample(ddr_in_buf, lowres_ddr, height, width, &out_h, &out_w);
    std::cout << "Downsample: " << out_h << "x" << out_w << std::endl;

    // 2. 卷积层处理
    kernel_conv1(lowres_ddr, x1_store_ddr, out_h, out_w);
    kernel_conv2(x1_store_ddr, x2_store_ddr, out_h, out_w);
    kernel_conv3(x2_store_ddr, x3_store_ddr, out_h, out_w);
    kernel_conv4_add_x3(x3_store_ddr, x4_store_ddr, out_h, out_w);
    kernel_conv5_add_x2(x4_store_ddr, x2_store_ddr, x5_store_ddr, out_h, out_w);
    kernel_conv6_add_x1(x5_store_ddr, x1_store_ddr, curve_buf_low_ddr, out_h, out_w);

    // 3. 上采样和增强
    // --- Debug: 检查 curve_buf_low_ddr 是否有值 ---
    std::cout << "Debug: Checking Curve Values (first 100 pixels)..." << std::endl;
    int non_zero_count = 0;
    int check_pixels   = std::min(low_npix, 100);
    for (int pi = 0; pi < check_pixels; ++pi) {
        int base = pi * IMG_CHANNELS;  // kernel_conv6 写入时使用 IMG_CHANNELS stride
        for (int c = 0; c < IMG_CHANNELS; ++c) {
            if (curve_buf_low_ddr[base + c] != fm_t(0)) non_zero_count++;
        }
    }
    if (non_zero_count == 0)
        std::cout << "ERROR: Curve is ALL ZEROS!" << std::endl;
    else
        std::cout << "OK: Curve has " << non_zero_count << " non-zero samples in first " << check_pixels << " pixels."
                  << std::endl;

    kernel_upsample_enhance(curve_buf_low_ddr, curve_buf_high_ddr, ddr_in_buf, img_buf_ddr, ddr_out_buf, out_h, out_w,
                            height, width);

    auto t1      = std::chrono::high_resolution_clock::now();
    auto elapsed = std::chrono::duration_cast<std::chrono::milliseconds>(t1 - t0);
    std::cout << "Processing time: " << elapsed.count() << " ms\n";

    // 保存结果图像
    cv::Mat enhanced_img(height, width, CV_8UC3);
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < width; j++) {
            ap_uint<32> px = ddr_out_buf[i * width + j];
            // 提取 BGR 分量并转换为 OpenCV 格式（与打包一致）
            unsigned char b                  = (unsigned char)px.range(7, 0);
            unsigned char g                  = (unsigned char)px.range(15, 8);
            unsigned char r                  = (unsigned char)px.range(23, 16);
            enhanced_img.at<cv::Vec3b>(i, j) = cv::Vec3b(b, g, r);
        }
    }

    // 保存结果
    if (cv::imwrite(output_filename, enhanced_img)) {
        std::cout << "Saved enhanced image to: " << output_filename << std::endl;
    } else {
        std::cerr << "Failed to save enhanced image to: " << output_filename << std::endl;
    }

    // 打印一些调试信息
    std::cout << "\nFirst 8 pixels (BGR):" << std::endl;
    for (int i = 0; i < std::min(8, size); ++i) {
        ap_uint<32>   px = ddr_out_buf[i];
        unsigned char b  = (unsigned char)px.range(7, 0);
        unsigned char g  = (unsigned char)px.range(15, 8);
        unsigned char r  = (unsigned char)px.range(23, 16);
        std::cout << "Pixel " << i << ": B=" << (int)b << ", G=" << (int)g << ", R=" << (int)r << std::endl;
    }

    // ==================== 新增代码开始 ====================
    // 统计输入图像强度范围
    cv::Mat gray_input;
    cv::cvtColor(img, gray_input, cv::COLOR_BGR2GRAY);
    double min_val_in, max_val_in;
    cv::minMaxLoc(gray_input, &min_val_in, &max_val_in);

    // 统计输出图像强度范围
    cv::Mat gray_output;
    cv::cvtColor(enhanced_img, gray_output, cv::COLOR_BGR2GRAY);
    double min_val_out, max_val_out;
    cv::minMaxLoc(gray_output, &min_val_out, &max_val_out);

    std::cout << "Input image intensity range: [" << min_val_in << ", " << max_val_in << "]\n";
    std::cout << "Enhanced image intensity range: [" << min_val_out << ", " << max_val_out << "]\n";
    // ==================== 新增代码结束 ====================

    // 释放内存
    delete[] ddr_in_buf;
    delete[] ddr_out_buf;
    delete[] lowres_ddr;
    delete[] x1_store_ddr;
    delete[] x2_store_ddr;
    delete[] x3_store_ddr;
    delete[] x4_store_ddr;
    delete[] x5_store_ddr;
    delete[] curve_buf_low_ddr;
    delete[] curve_buf_high_ddr;
    delete[] img_buf_ddr;

    std::cout << "Processing completed successfully!\n";
    return 0;
}