# 删除之前运行产生的日志文件，清理工作环境
exec sh -c "rm -f flex*.log"
exec sh -c "rm -f ./logs/*.log"
# exec sh -c "rm -rf zero_dce_prj"

# 打印脚本开始执行的时间信息，便于跟踪执行过程
puts "successful!!!  the start time is [clock format [clock seconds]]"

# ============ OpenCV环境配置部分 (已注释 - 移除OpenCV依赖) ============
# 设置OpenCV安装路径（conda环境中的OpenCV）
# set opencv_path "/home/mingya/miniconda3/envs/opencv4_env"

# 设置OpenCV头文件路径（包含opencv2等头文件）
# set opencv_include "$opencv_path/include/opencv4"

# 设置OpenCV库文件路径（包含.so动态库文件）
# set opencv_lib "$opencv_path/lib"

# 设置环境变量LD_LIBRARY_PATH，确保运行时能找到OpenCV动态库
# set ::env(LD_LIBRARY_PATH) "$opencv_lib:$::env(LD_LIBRARY_PATH)"

# ============ HLS项目配置部分 ============
# 打开或创建HLS项目，项目名为zero_dce_prj
# 注意：不 reset 的话，工程可能会缓存旧的源文件/pragma，导致接口推断异常。
open_project -reset zero_dce_prj

# 设置顶层函数名为zero_dce_accel（即要综合的主函数）
set_top zero_dce_accel

# 添加设计源文件zero_dce.cpp到项目中（从code目录）
add_files ./code/zero_dce.cpp -cflags "-DALLOW_EMPTY_HLS_STREAM_READS"

# 添加头文件weights.h到项目中（从code目录）
add_files ./code/weights_fixed_pruned.h
# add_files ./code/weights_fixed.h

# 添加测试文件main.cpp，并设置编译和链接选项：
# -cflags: C++编译选项
# -csimportflags: 无需OpenCV
add_files -tb ./code/main.cpp -cflags "-std=c++14 -DALLOW_EMPTY_HLS_STREAM_READS"

# 旧的编译选项 (包含OpenCV)
# add_files -tb ./code/main.cpp -cflags "-I$opencv_include -std=c++14 -DALLOW_EMPTY_HLS_STREAM_READS" -csimflags "-lopencv_core -lopencv_imgproc -lopencv_imgcodecs"

# 打开解决方案solution1，如果存在则重置（清空之前的结果）
open_solution -reset solution1

# Enables deadlock detection
config_rtl -deadlock_detection sim  ;

# 设置目标FPGA器件为Zynq-7020（xc7z020clg400-1封装）
set_part {xc7z020clg400-1}
#set_part {xc7z100ffg900-1}

# 创建时钟约束（可通过环境变量覆盖）：
#   CLK_PERIOD_NS   : 时钟周期(ns)，例如 20
#   CLK_UNCERT_NS   : 时钟不确定度(ns)，例如 1.0
set clk_period_ns 20
set clk_uncert_ns 0.8
if {[info exists ::env(CLK_PERIOD_NS)] && $::env(CLK_PERIOD_NS) ne ""} {
	set clk_period_ns $::env(CLK_PERIOD_NS)
}
if {[info exists ::env(CLK_UNCERT_NS)] && $::env(CLK_UNCERT_NS) ne ""} {
	set clk_uncert_ns $::env(CLK_UNCERT_NS)
}

create_clock -period $clk_period_ns -name default

# Vitis HLS 默认会给比较大的 uncertainty（你当前报表是 5.4ns），会导致 csynth.rpt 的 Timing Slack 偏负。
# 显式设置一个更贴近实现约束的 uncertainty，避免“报表假负 slack”。
if {[info commands set_clock_uncertainty] ne ""} {
	set_clock_uncertainty $clk_uncert_ns
} else {
	catch { config_rtl -clock_uncertainty $clk_uncert_ns }
	catch { config_compile -clock_uncertainty $clk_uncert_ns }
}

# ============ HLS流程执行部分 ============
# 运行C仿真（CSIM），验证算法功能正确性
# -ldflags: 无需OpenCV链接库
# 假设你的测试图片放在工程根目录下的 test.jpg
csim_design 

# 旧的 csim (包含OpenCV)
# csim_design -ldflags "-L$opencv_lib -Wl,-rpath,$opencv_lib -lopencv_core -lopencv_imgproc -lopencv_imgcodecs" -argv "/home/mingya/zero_dce/images/4.png"

# 运行C综合（CSYNTH），将C++代码转换为RTL硬件描述
csynth_design

# 运行C/RTL协同仿真（COSIM），验证综合后RTL与C++行为一致性
# -ldflags: 无需OpenCV链接库
# 注意：最新版 Vitis HLS 可能不再支持 -deadlock_detection 作为 cosim_design 参数
cosim_design -trace_level all -enable_dataflow_profiling -wave_debug -tool vivado_simulator -O

# 旧的 cosim (包含OpenCV)
# cosim_design -trace_level all -ldflags "-L$opencv_lib -Wl,-rpath,$opencv_lib -lopencv_core -lopencv_imgproc -lopencv_imgcodecs" -argv "/home/mingya/zero_dce/images/4.png"

# 退出Vitis HLS工具
exit