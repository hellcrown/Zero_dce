#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

#include <cassert>
#include <chrono>
#include <iomanip>
#include <iostream>
#include <opencv2/opencv.hpp>
#include <sstream>

#include "ap_int.h"
// 必须包含新版的头文件以获取 mem_t 的定义
#include "zero_dce.h"

bool directory_exists(const std::string& path) {
    struct stat info;
    return (stat(path.c_str(), &info) == 0 && (info.st_mode & S_IFDIR));
}

bool create_directory(const std::string& path) {
    int result = mkdir(path.c_str(), 0777);
    if (result == 0) return true;
    if (errno == EEXIST) return directory_exists(path);
    return false;
}

// 助手函数：计算存放指定数量元素所需的 mem_t (128-bit) 数组大小
// 每个 mem_t 存放 8 个 16-bit 的 fm_t 元素
size_t calc_mem_words(size_t num_elements) {
    return (num_elements + 7) / 8;
}

int main() {
    std::cout << "Testbench started." << std::endl;

    auto now        = std::chrono::system_clock::now();
    auto now_time_t = std::chrono::system_clock::to_time_t(now);
    auto ms         = std::chrono::duration_cast<std::chrono::milliseconds>(now.time_since_epoch()) % 1000;

    std::stringstream timestamp;
    timestamp << std::put_time(std::localtime(&now_time_t), "%Y%m%d_%H%M%S") << "_" << std::setfill('0') << std::setw(3)
              << ms.count();

    // --- 路径配置 (保持与您的要求一致) ---
    std::string input_filename = "/home/mingya/zero_dce/images/1.png";
    std::string output_dir     = "/home/mingya/zero_dce/images/output/";
    if (!directory_exists(output_dir)) {
        create_directory(output_dir);
    }
    std::string output_filename = output_dir + "enhanced_11_" + timestamp.str() + ".png";

    std::cout << "Attempting to load image: " << input_filename << std::endl;

    // 1. 加载图像
    cv::Mat img = cv::imread(input_filename, cv::IMREAD_COLOR);
    if (img.empty()) {
        std::cerr << "Error: Could not load " << input_filename << std::endl;
        return -1;
    }
    std::cout << "Image loaded successfully: " << img.cols << "x" << img.rows << std::endl;

    int height = img.rows;
    int width  = img.cols;
    int size   = height * width;
    std::cout << "Loaded image: " << width << "x" << height << " = " << size << " pixels\n";

    // 2. Allocate padded buffers based on MAX dimensions to satisfy HLS interface depth requirements
    // Even if input image is smaller, HLS Co-sim wrapper copies the amount defined in depth pragma.
    // Allocating full size prevents SIGSEGV.
    size_t       max_pixels  = MAX_HEIGHT * MAX_WIDTH;
    ap_uint<32>* ddr_in_buf  = new ap_uint<32>[max_pixels];
    ap_uint<32>* ddr_out_buf = new ap_uint<32>[max_pixels];

    // 3. Allocate intermediate buffers using MAX dimensions
    // These must match the DEPTH_* macros in zero_dce.h used in pragmas
    mem_t* lowres_ddr         = new mem_t[DEPTH_LOWRES];
    mem_t* x1_store_ddr       = new mem_t[DEPTH_LOWRES];
    mem_t* x2_store_ddr       = new mem_t[DEPTH_LOWRES];
    mem_t* x3_store_ddr       = new mem_t[DEPTH_LOWRES];
    mem_t* curve_buf_low_ddr  = new mem_t[DEPTH_CURVE_LOW];
    mem_t* curve_buf_high_ddr = new mem_t[DEPTH_HIGHRES];
    mem_t* img_buf_ddr        = new mem_t[DEPTH_HIGHRES];

    std::cout << "Buffers allocated." << std::endl;

    // 4. 将 OpenCV BGR 转换为 ap_uint<32> 打包格式
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < width; j++) {
            cv::Vec3b   pixel         = img.at<cv::Vec3b>(i, j);
            ap_uint<32> px            = 0;
            px.range(23, 16)          = (ap_uint<8>)pixel[0];  // B
            px.range(15, 8)           = (ap_uint<8>)pixel[1];  // G
            px.range(7, 0)            = (ap_uint<8>)pixel[2];  // R
            ddr_in_buf[i * width + j] = px;
        }
    }
    std::cout << "Input data packed." << std::endl;

    // 5. 调用新版 HLS 顶层函数
    auto t0 = std::chrono::high_resolution_clock::now();

    std::cout << "Calling zero_dce_accel..." << std::endl;
    zero_dce_accel(ddr_in_buf, ddr_out_buf, lowres_ddr, x1_store_ddr, x2_store_ddr, x3_store_ddr, curve_buf_low_ddr,
                   curve_buf_high_ddr, img_buf_ddr, height, width);
    std::cout << "zero_dce_accel completed." << std::endl;

    auto t1      = std::chrono::high_resolution_clock::now();
    auto elapsed = std::chrono::duration_cast<std::chrono::milliseconds>(t1 - t0);
    std::cout << "Processing time: " << elapsed.count() << " ms\n";

    // 6. 将输出数据回填至 OpenCV Mat
    cv::Mat enhanced_img(height, width, CV_8UC3);
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < width; j++) {
            ap_uint<32>   px                 = ddr_out_buf[i * width + j];
            unsigned char b                  = (unsigned char)px.range(23, 16);
            unsigned char g                  = (unsigned char)px.range(15, 8);
            unsigned char r                  = (unsigned char)px.range(7, 0);
            enhanced_img.at<cv::Vec3b>(i, j) = cv::Vec3b(b, g, r);
        }
    }

    // 7. 保存图像 (保持您的命名格式)
    if (cv::imwrite(output_filename, enhanced_img)) {
        std::cout << "Saved enhanced image to: " << output_filename << std::endl;
    } else {
        std::cerr << "Failed to save enhanced image to: " << output_filename << std::endl;
    }

    // 8. 统计信息：亮度范围
    cv::Mat gray_input, gray_output;
    cv::cvtColor(img, gray_input, cv::COLOR_BGR2GRAY);
    cv::cvtColor(enhanced_img, gray_output, cv::COLOR_BGR2GRAY);
    double min_val_in, max_val_in, min_val_out, max_val_out;
    cv::minMaxLoc(gray_input, &min_val_in, &max_val_in);
    cv::minMaxLoc(gray_output, &min_val_out, &max_val_out);
    std::cout << "Input image intensity range: [" << min_val_in << ", " << max_val_in << "]\n";
    std::cout << "Enhanced image intensity range: [" << min_val_out << ", " << max_val_out << "]\n";

    // 9. 释放内存
    delete[] ddr_in_buf;
    delete[] ddr_out_buf;
    delete[] lowres_ddr;
    delete[] x1_store_ddr;
    delete[] x2_store_ddr;
    delete[] x3_store_ddr;
    delete[] curve_buf_low_ddr;
    delete[] curve_buf_high_ddr;
    delete[] img_buf_ddr;

    std::cout << "Testbench completed." << std::endl;
    return 0;
}