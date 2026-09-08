# Linux 驱动分析输入

[返回项目首页](../readme.md) · [构建与运行](../docs/build.md)

本目录收录 Linux 驱动源码及历史生成的模块 bitcode（`.ko.bc`）和文本 IR（`.ko.ll`），供静态分析实验使用。

| 目录 | 内容 |
| --- | --- |
| `demodrv/`、`hellodrv/` | 演示驱动与简单模块 |
| `dm-zero/`、`null_blk/` | 块设备相关驱动样例 |
| `imx_thermal/` | i.MX 温度相关驱动 |
| `isl29023/`、`mpl3115/`、`mxc_mag3110/`、`mxc_mma8451/` | 传感器驱动样例 |
| `ipu/` | i.MX IPU 相关源码、头文件及分析输入 |

## 分析已有 bitcode

先完成主项目构建，再从仓库根目录执行：

```sh
mkdir -p build/examples
opt -load ./build/libdrvana.so -drvana -disable-output \
  drivers/demodrv/demo_drv.ko.bc \
  > build/examples/driver.stdout.log 2> build/examples/driver.analysis.log
```

这些输入不是可直接安装的内核模块。已提交 IR 可能携带旧内核、目标架构和源码路径信息；例如 `demodrv/demo_drv.ko.ll` 标记为 ARMv7，编译器为 Clang 10.0.1。不要据此假设所有目录都能在当前主机或任意内核上重新构建。

## 重新生成驱动 IR

现有 `build.sh` 和 `Makefile` 是原开发环境的构建模板，主要流程是：

```text
驱动源码 + 匹配且已配置的内核构建目录
  → kbuild，以 wllvm 作为 CC
  → 模块 .ko
  → extract-bc 生成 .ko.bc
  → llvm-dis 生成 .ko.ll
```

需要准备与目标匹配的内核构建树、LLVM 10.0.1、`wllvm` / `extract-bc`，以及目标架构对应的交叉编译和 binutils 工具。

调整模板时需核对：

- `LINUX_BUILD` / `KDIR`：内核构建目录。
- `LLVMPROJPATH`：LLVM 工具链路径。
- `LLVM_GCC_TOOLCHAIN`、`ARCH`、`CROSS_COMPILE`、`BINUTILS_TARGET_PREFIX`：当前脚本固定为 ARM 环境。
- `MOD_NAME`：模块名，当前脚本为 `demo_drv`。
- `$(MOD_NAME)-objs`：当前 Makefile 固定为 `demo_driver.o`，多文件驱动需要对应的对象列表。
- `M=$PWD`：kbuild 在当前目录寻找模块源码；模板位于 `drivers/`，而 `demo_driver.c` 位于 `demodrv/`，直接在 `drivers/` 执行脚本不能匹配该布局。需为选定源码目录准备相应 Makefile 并从那里构建，或调整构建路径。

模板传入 `-g -O1`，重新生成时应保留调试信息。上述脚本不提供全目录批量构建流程；内核版本、配置和多文件依赖需要针对选定驱动确认。生成后的输入仍通过 `opt -load … -drvana` 分析，当前工具不会产出拆分后的驱动。
