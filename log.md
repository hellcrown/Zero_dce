# ZERO_DCE
## 关于 fm_t 和 enhance_t 的位宽
这个图片是<16,8>位宽 ![16,18图片](./images/output/enhanced_5_20260103_105825_079.png)

这个图片是<18,10>位宽 ![18,10图片](./images/output/enhanced_5_20260103_112616_470.png)

这个图片是<16,10>位宽 ![16,10图片](./images/output/enhanced_5_20260103_113228_057.png)

## HLS 优化说明

- 减少 BRAM：`depthwise_3x3_stream` 将 `line_buf[3][MAX_LOW_W][MAX_CHANNELS]` 重塑为 1D `fm_t line_buf[3*MAX_LOW_W*MAX_CHANNELS]`，并使用线性索引访问，结合 `#pragma HLS ARRAY_RESHAPE variable=line_buf cyclic factor=4 dim=1` 进行银行化；综合报告预期单模块 BRAM 从约 60 降到约 30。
- 提高并行度：在深度卷积外层 `x` 循环增加 `#pragma HLS PIPELINE II=4`，并对通道循环按 4 并行展开（`UNROLL factor=4`）。
- Pointwise 1x1 优化：将输出通道循环按 8 并行展开，`p.ch` 与 `o.ch` 进行 `block factor=8` 的分区，并在像素循环与内层 `ic` 循环使用 `#pragma HLS PIPELINE II=1` 以降低 II（报告目标接近 ~4）。
- 这些改动在 [code/zero_dce.cpp](code/zero_dce.cpp) 与 [code/zero_dce_classic_version.cpp](code/zero_dce_classic_version.cpp) 中保持一致，便于对比与回退。

## 运行 HLS（Vitis HLS）

在安装好 Vitis HLS 的环境下，执行：

```
vitis_hls -f run_hls.tcl
```

脚本会自动进行 `csim_design` 和 `csynth_design`，并链接 OpenCV（路径配置见 `run_hls.tcl`）。若设备/版本不同，请调整 `set_part` 与 OpenCV 路径。

这个图片是<16,6>位宽 ![16,6图片](./images/output/enhanced_5_20260103_113445_146.png)

这个图片是<12,6>位宽 ![12,6图片](images/output/enhanced_5_20260103_114440_046.png)

## 2026-01-03 12:17:36 更新
使用tanh表来生成增强后图片 ![tanh表](./images/output/enhanced_5_20260103_121553_653.png)


## 2026-03-01 09:05:07 添加
经过许多尝试后，最终在7020上成功部署，使用半流式来适当加速，最终达到0.3FPS。
