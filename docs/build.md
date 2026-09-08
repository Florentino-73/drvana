# 构建与运行

[返回项目首页](../readme.md)

## 环境约定

以下步骤面向 Linux，在仓库根目录执行。它们依据当前 CMake 配置整理；不代表所有平台都已完成构建验证。

- LLVM / Clang **10.0.1**：主项目和 SVF 的 `CMakeLists.txt` 都指定此版本；需要 `clang`、`clang++`、`opt`、`llvm-as`、`llvm-dis`、`llvm-config` 和 LLVM 开发文件。
- C++14 编译环境及 Make。
- CMake：源码声明最低 3.4.3；下文使用 `-S` / `-B` 和 `--parallel`，因此命令要求至少 3.13。旧工程策略在 CMake 4.x 上可能阻止配置，复现时可使用 CMake 3.x。
- 使用本仓库的 `SVF/` 源码。主项目通过固定路径链接 `SVF/build/lib/libSvf.a`。

这里的 `.so` 路径和 `LD_LIBRARY_PATH` 按 Linux 环境编写；macOS，尤其 Apple Silicon，未验证。

## 1. 指定 LLVM 工具链

将示例路径替换成 LLVM 10.0.1 的实际安装或构建目录：

```sh
export LLVM_ROOT=/path/to/llvm-10.0.1
export PATH="$LLVM_ROOT/bin:$PATH"
export LLVM_DIR="$LLVM_ROOT/lib/cmake/llvm"
export LD_LIBRARY_PATH="$LLVM_ROOT/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

clang --version
opt --version
llvm-config --version
```

确认输出属于同一套 10.0.1 工具链，且 `LLVM_DIR` 包含 `LLVMConfig.cmake`。更换 LLVM 后应使用干净的构建目录，避免旧 CMake 缓存混入。

## 2. 编译仓库内的 SVF

```sh
cmake -S SVF -B SVF/build \
  -DLLVM_DIR="$LLVM_DIR" \
  -DCMAKE_C_COMPILER="$LLVM_ROOT/bin/clang" \
  -DCMAKE_CXX_COMPILER="$LLVM_ROOT/bin/clang++" \
  -DCMAKE_BUILD_TYPE=Release
cmake --build SVF/build --parallel 4
```

构建完成后应有：

```text
SVF/build/lib/libSvf.a
SVF/build/bin/wpa
```

不要将 `SVF/build.sh` 的默认输出目录与上述目录混用：该脚本通常生成 `Release-build/` 或 `Debug-build/`，而主项目固定链接 `SVF/build/lib/libSvf.a`。它还包含下载 LLVM 和克隆测试集的流程；上面的显式 CMake 命令只配置本地源码与指定工具链。

## 3. 编译 drvana

```sh
cmake -S . -B build \
  -DLLVM_DIR="$LLVM_DIR" \
  -DCMAKE_C_COMPILER="$LLVM_ROOT/bin/clang" \
  -DCMAKE_CXX_COMPILER="$LLVM_ROOT/bin/clang++" \
  -DCMAKE_BUILD_TYPE=Debug
cmake --build build --parallel 4
```

Linux 下预期得到 `build/libdrvana.so`。主项目不会自动构建 SVF，必须先完成上一步。

## 4. 编译并分析输入

```sh
mkdir -p build/examples
clang -S -g -O0 -fno-discard-value-names -emit-llvm \
  test/demo.c -o build/examples/demo.ll
llvm-as build/examples/demo.ll -o build/examples/demo.bc

opt -load ./build/libdrvana.so -drvana -disable-output \
  build/examples/demo.bc > build/examples/demo.stdout.log \
  2> build/examples/demo.analysis.log
```

也可将输入替换成 `.ll`，或仓库中的驱动 bitcode：

```sh
opt -load ./build/libdrvana.so -drvana -disable-output \
  drivers/demodrv/demo_drv.ko.bc \
  > build/examples/driver.stdout.log 2> build/examples/driver.analysis.log
```

这些命令使用 LLVM 10 的 legacy Pass 加载方式。加载插件并完成分析后，主要文本结果位于 `*.analysis.log`；SVF 的其他输出保留在 `*.stdout.log`。不要用 `-f` 将二进制 bitcode 强制输出到终端。

## 单独查看 SVF 指向集

```sh
./SVF/build/bin/wpa -ander -print-pts build/examples/demo.ll
./SVF/build/bin/wpa -fspta -print-pts build/examples/demo.ll
```

`-ander` 对应主分析器使用的 AndersenWaveDiff；`-fspta` 用于单独运行流敏感分析。执行第二条命令不会改变 `drvana` 内部的指针分析算法。SVF 工具可能在当前目录生成图等辅助文件。

## 现有脚本说明

| 文件 | 使用前需要处理的内容 |
| --- | --- |
| `build.sh` | 将固定的 `/home/swb/llvm-project/build` 改为实际工具链目录；脚本会覆盖同名环境变量，并调用 `nproc` |
| `run.sh` | 除 LLVM 路径外，还固定 `BASE_DIR=/home/swb/drvana`；默认分析 `test/test.bc`，先调用根目录 Makefile |
| 根目录 `Makefile` | 只配置和编译主项目，不会生成所需的 SVF 静态库 |
| `drivers/build.sh` | 固定 Linux 内核目录、ARM 工具链与模块名；需要按驱动构建环境调整 |

使用上述显式命令可以直接指定环境，无需先修改这些脚本。

## 故障排查

| 现象 | 检查方向 |
| --- | --- |
| 找不到 `LLVMConfig.cmake` | 检查 `LLVM_DIR` 和 LLVM 开发文件，确认版本为 10.0.1 |
| CMake 报旧版本兼容策略已移除 | 使用兼容的 CMake 3.x，或另行评估升级工程策略 |
| 找不到 `SVF/build/lib/libSvf.a` | 先按指定目录构建 SVF；默认 SVF 脚本输出目录不同 |
| 插件加载失败或出现 LLVM 符号问题 | 核对插件、SVF 和 `opt` 是否来自兼容的同一套 LLVM 构建，检查动态库路径 |
| 读取 IR / bitcode 报错 | 用 LLVM 10.0.1 重新生成输入，避免混用新版 IR |
| 缺少全局变量或类型树 | 检查 `-g` 和全局变量调试类型；常量及缺少类型信息的变量会被跳过 |
| 终端没有预期日志 | 分析器使用 stderr，单独重定向 stdout 无法收集主要结果 |
| 分析大型模块很慢 | 当前别名集合分析包含指令两两比较，先用小输入确认流程 |
| `test/test.c` 无法编译 | 当前结构体声明后缺少分号，见[样例说明](../test/README.md) |

本次文档核对环境只有 Apple Clang 21，未发现可直接调用的 `opt` 或 `llvm-config`，因此没有完成 LLVM 10.0.1 下的端到端构建与运行验证。
