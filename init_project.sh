#!/bin/bash

# 初始化脚本，用于创建 HLS 项目所需的标准配置文件

echo "正在创建项目配置文件..."

# 创建 .vscode 目录
mkdir -p .vscode

# 创建 .vscode/settings.json
cat > .vscode/settings.json << 'EOF'
{
    "editor.formatOnSave": true,
    "[cpp]": {
        "editor.defaultFormatter": "xaver.clang-format",
        "editor.formatOnSave": true
    },
    "[c]": {
        "editor.defaultFormatter": "xaver.clang-format",
        "editor.formatOnSave": true
    },
    "emeraldwalk.runonsave": {
        "commands": [
            {
                "match": "\\.([ch]pp|c|cc|cpp|h)$",
                "cmd": "clang-format -i \"${file}\" && python3 \"${workspaceFolder}/tools/fix_pragmas.py\" \"${file}\""
            }
        ]
    }
}
EOF

# 创建 .vscode/c_cpp_properties.json
cat > .vscode/c_cpp_properties.json << 'EOF'
{
    "configurations": [
        {
            "name": "Linux",
            "compilerPath": "/usr/bin/gcc",
            "cStandard": "c11",
            "cppStandard": "c++14",
            "intelliSenseMode": "linux-clang-x64",
            "includePath": [
                "${workspaceFolder}/**",
                "/home/mingya/miniconda3/envs/opencv4_env/include/opencv4",
                "/tools/Xilinx/Vitis/2024.2/include",
                "/usr/include",
                "/usr/local/include"
            ],
            "defines": [
                "HLS_TEST"
            ],
            "browse": {
                "path": [
                    "${workspaceFolder}/**",
                    "/home/mingya/miniconda3/envs/opencv4_env/include/opencv4",
                    "/tools/Xilinx/Vitis/2024.2/include"
                ],
                "limitSymbolsToIncludedHeaders": true,
                "databaseFilename": ""
            }
        }
    ],
    "version": 4
}
EOF

# 创建 .vscode/launch.json
cat > .vscode/launch.json << 'EOF'
{
    // 使用 IntelliSense 了解相关属性。 
    // 悬停以查看现有属性的描述。
    // 欲了解更多信息，请访问: https://go.microsoft.com/fwlink/?linkid=830387
    "version": "0.2.0",
    "configurations": []
}
EOF

# 创建 .clang-format
cat > .clang-format << 'EOF'
BasedOnStyle: Google
IndentWidth: 4
UseTab: Never
ColumnLimit: 120
AllowShortFunctionsOnASingleLine: Empty
PointerBindsToType: false
DerivePointerAlignment: false
IndentPPDirectives: AfterHash

# HLS-friendly tweaks
AlignConsecutiveAssignments: true
AlignConsecutiveDeclarations: true
PointerAlignment: Left
IndentGotoLabels: true
EOF

# 创建 README.md
cat > README.md << 'EOF'

EOF

# 创建 run_hls.tcl
cat > run_hls.tcl << 'EOF'
# 删除之前运行产生的日志文件，清理工作环境
exec sh -c "rm -f flex*.log"

puts "=========开始综合========="
open_project FIR_prj
set_top fir
add_files FIR.cpp
open_solution "solution1" -flow_target vivado
set_part {xc7z020clg400-1}
create_clock -period 20 -name default
csynth_design
close_project
puts "综合完成！"
EOF

echo "项目配置文件创建完成!"
echo "使用方法："
echo "  1. 将此脚本复制到目标目录"
echo "  2. 运行 ./init_project.sh"
echo "  3. 脚本会自动创建所有配置文件和目录"