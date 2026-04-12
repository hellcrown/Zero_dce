#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

#include <cassert>
#include <chrono>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <vector>
#include <cmath>
#include <algorithm>

// stb header-only libraries
#define STB_IMAGE_IMPLEMENTATION
#define STB_IMAGE_WRITE_IMPLEMENTATION
#define STBI_NO_SIMD
#include "stb_image.h"
#include "stb_image_write.h"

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

void get_min_max_gray(const unsigned char* data, int width, int height, int channels, double& min_val, double& max_val) {
    min_val = 255.0;
    max_val = 0.0;
    for (int i = 0; i < width * height; ++i) {
        int idx = i * channels;
        unsigned char r = data[idx];
        unsigned char g = data[idx + 1];
        unsigned char b = data[idx + 2];
        // Standard grayscale conversion
        double gray = 0.299 * r + 0.587 * g + 0.114 * b;
        if (gray < min_val) min_val = gray;
        if (gray > max_val) max_val = gray;
    }
}

int main() {
    std::cout << "Testbench started (No OpenCV version)." << std::endl;

    auto now        = std::chrono::system_clock::now();
    auto now_time_t = std::chrono::system_clock::to_time_t(now);
    auto ms         = std::chrono::duration_cast<std::chrono::milliseconds>(now.time_since_epoch()) % 1000;

    std::stringstream timestamp;
    timestamp << std::put_time(std::localtime(&now_time_t), "%Y%m%d_%H%M%S") << "_" << std::setfill('0') << std::setw(3)
              << ms.count();

    // --- 路径配置 (保持与您的要求一致) ---
    std::string input_filename = "/home/mingya/Zero_dce/Zero_dce/images/4.png";
    std::string output_dir     = "/home/mingya/Zero_dce/Zero_dce/images/output/";
    if (!directory_exists(output_dir)) {
        create_directory(output_dir);
    }
    std::string output_filename = output_dir + "enhanced_1_" + timestamp.str() + ".png";

    std::cout << "Attempting to load image: " << input_filename << std::endl;

    // 1. 加载图像 (using stb_image)
    int width, height, channels;
    // Force 3 channels (RGB)
    unsigned char* img_data = stbi_load(input_filename.c_str(), &width, &height, &channels, 3);
    
    if (img_data == NULL) {
        std::cerr << "Error: Could not load " << input_filename << std::endl;
        return -1;
    }
    // Update channels to 3 because we requested 3
    channels = 3;

    std::cout << "Image loaded successfully: " << width << "x" << height << std::endl;

    int size   = height * width;
    std::cout << "Loaded image: " << width << "x" << height << " = " << size << " pixels\n";

    // 2. Allocate padded buffers based on MAX dimensions to satisfy HLS interface depth requirements
    size_t max_pixels = MAX_HEIGHT * MAX_WIDTH;
    ap_uint<32>* ddr_in_buf  = new ap_uint<32>[max_pixels];
    ap_uint<32>* ddr_out_buf = new ap_uint<32>[max_pixels];

    // 3. Allocate intermediate buffers using MAX dimensions
    // lowres_ddr: one mem_t per low-res pixel, RGB in low 48 bits.
    static_assert(DEPTH_LOWRES_PIX >= (MAX_LOW_H * MAX_LOW_W), "DEPTH_LOWRES_PIX too small");
    // feature_maps: 32 channels -> 4 mem_t words per pixel, six feature buffers total.
    static_assert(DEPTH_FEATURE_MAP >= (MAX_LOW_H * MAX_LOW_W * 4), "DEPTH_FEATURE_MAP too small");
    mem_t* lowres_ddr         = new mem_t[DEPTH_LOWRES_PIX];
    mem_t* feature_maps       = new mem_t[DEPTH_FEATURE_MAP * 6];
    mem_t* curve_buf_low_ddr  = new mem_t[DEPTH_CURVE_LOW];
    mem_t* curve_buf_high_ddr = new mem_t[DEPTH_HIGHRES];
    // img_buf_ddr stores per-channel fm_t elements (height*width*channels),
    // so allocate by element count, not by mem_t words (DEPTH_HIGHRES).
    size_t max_fm_elements = (size_t)MAX_HEIGHT * (size_t)MAX_WIDTH * (size_t)IMG_CHANNELS;
    fm_t* img_buf_ddr        = new fm_t[max_fm_elements];

    std::cout << "Buffers allocated." << std::endl;

    // ------------------- 替换原有的步骤 4 -------------------
    std::cout << "Packing input image into ddr_in_buf (from 1.png)..." << std::endl;

    // 初始化为 0
    for (size_t i = 0; i < max_pixels; i++) ddr_in_buf[i] = 0;

    // 将加载的 RGB8 图像打包为 RGB565 并写入 ddr_in_buf（每个 32-bit 含 2 像素）
    int npix = width * height;
    for (int pix = 0; pix < npix; pix++) {
        int word_idx = pix >> 1;
        int p = pix & 1; // 0 -> low 16, 1 -> high 16 (VDMA ordering)
        int idx = pix * 3;
        unsigned char r8 = img_data[idx];
        unsigned char g8 = img_data[idx + 1];
        unsigned char b8 = img_data[idx + 2];

        ap_uint<16> pix16 = 0;
        pix16.range(15,11) = (ap_uint<5>)(r8 >> 3);
        pix16.range(10,5)  = (ap_uint<6>)(g8 >> 2);
        pix16.range(4,0)   = (ap_uint<5>)(b8 >> 3);

        // 与 HLS 侧的强制字节交换对应：先在 testbench 侧做一次交换，
        // 这样 HLS 输入再交换一次后恢复为原始 pix16
        ap_uint<16> pix16_swapped = (pix16.range(7,0), pix16.range(15,8));

        if (p == 0) {
            ddr_in_buf[word_idx].range(15, 0) = pix16_swapped;
        } else {
            ddr_in_buf[word_idx].range(31, 16) = pix16_swapped;
        }
    }
    std::cout << "Packed image into ddr_in_buf." << std::endl;

    // 5. 调用新版 HLS 顶层函数
    auto t0 = std::chrono::high_resolution_clock::now();

    std::cout << "Calling zero_dce_accel..." << std::endl;
    zero_dce_accel(ddr_in_buf, ddr_out_buf, lowres_ddr, feature_maps,
                   curve_buf_low_ddr, curve_buf_high_ddr, img_buf_ddr, height, width);
    std::cout << "zero_dce_accel completed." << std::endl;

    auto t1      = std::chrono::high_resolution_clock::now();
    auto elapsed = std::chrono::duration_cast<std::chrono::milliseconds>(t1 - t0);
    std::cout << "Processing time: " << elapsed.count() << " ms\n";

    // ------------------- 在步骤 5 之后插入 -------------------
    std::cout << "[CSIM ENH] first 10 pixels (words): " << std::hex;
    for (int i = 0; i < 10; i++) {
        std::cout << "0x" << std::setw(8) << std::setfill('0') << (unsigned int)ddr_out_buf[i] << " ";
        if (i == 4) std::cout << "\n[CSIM ENH] first 10 pixels (words): ";
    }
    std::cout << std::dec << std::endl;
    // --------------------------------------------------------

    // 自动对比：将 CSIM 第一个输出 word 与硬件日志期望值比较
    unsigned int hw_expected = 0x56abf602u;
    if ((unsigned int)ddr_out_buf[0] == hw_expected) {
        std::cout << "SUCCESS: CSIM matches Hardware Log!" << std::endl;
    } else {
        std::cout << "STILL MISMATCH: CSIM 0x" << std::hex << (unsigned int)ddr_out_buf[0]
                  << " vs HW 0x" << hw_expected << std::dec << std::endl;
    }

    // 6. 将输出从 RGB565 解包回 RGB8 并保存到 enhanced_data
    std::vector<unsigned char> enhanced_data(width * height * 3);
    for (int i = 0; i < height; i++) {
        for (int j = 0; j < width; j++) {
            int pix_idx = i * width + j;
            int word_idx = pix_idx >> 1;
            ap_uint<32> w = ddr_out_buf[word_idx];
            ap_uint<16> raw16 = (pix_idx & 1) ? w.range(31, 16) : w.range(15, 0);

            // HLS 在写回前做了强制字节交换，这里把 16-bit 交换回原始顺序再解包
            ap_uint<16> raw16_un = (raw16.range(7,0), raw16.range(15,8));

            unsigned char r8 = (unsigned char)(((raw16_un >> 11) & 0x1F) << 3);
            unsigned char g8 = (unsigned char)(((raw16_un >> 5) & 0x3F) << 2);
            unsigned char b8 = (unsigned char)((raw16_un & 0x1F) << 3);

            int idx = pix_idx * 3;
            enhanced_data[idx]     = r8;
            enhanced_data[idx + 1] = g8;
            enhanced_data[idx + 2] = b8;
        }
    }

    // 7. 保存图像 (using stb_image_write)
    // stbi_write_png(char const *filename, int w, int h, int comp, const void *data, int stride_in_bytes);
    int stride = width * 3;
    if (stbi_write_png(output_filename.c_str(), width, height, 3, enhanced_data.data(), stride)) {
        std::cout << "Saved enhanced image to: " << output_filename << std::endl;
    } else {
        std::cerr << "Failed to save enhanced image to: " << output_filename << std::endl;
    }

    // 8. 统计信息：亮度范围
    double min_val_in, max_val_in, min_val_out, max_val_out;
    get_min_max_gray(img_data, width, height, 3, min_val_in, max_val_in);
    get_min_max_gray(enhanced_data.data(), width, height, 3, min_val_out, max_val_out);
    
    std::cout << "Input image intensity range: [" << min_val_in << ", " << max_val_in << "]\n";
    std::cout << "Enhanced image intensity range: [" << min_val_out << ", " << max_val_out << "]\n";

    // 9. 释放内存
    stbi_image_free(img_data); // Free stb loaded image
    delete[] ddr_in_buf;
    delete[] ddr_out_buf;
    delete[] lowres_ddr;
    delete[] feature_maps;
    delete[] curve_buf_low_ddr;
    delete[] curve_buf_high_ddr;
    delete[] img_buf_ddr;

    std::cout << "Testbench completed." << std::endl;
    return 0;
}
