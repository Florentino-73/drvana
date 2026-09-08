# drvana

基于 LLVM 与 SVF 的 Linux 驱动静态分析原型，用于构建全局状态变量的值类型树并分析别名关系。

`drvana` 以 LLVM legacy ModulePass 的形式加载到 `opt`，接收 LLVM IR / bitcode，结合调试类型信息、程序依赖图（PDG）和 SVF 指针分析，辅助研究驱动状态变量及其关联指令。仓库也包含独立 C 样例和 Linux 驱动分析输入。

## 当前功能

以下状态以 `src/DriverAnalyzerPass.cpp` 和 `src/AliasAnalysis.cpp` 中实际启用的调用为准。

| 能力 | 当前状态 |
| --- | --- |
| 构建程序依赖图，连接过程内与过程间依赖 | 作为前置分析执行 |
| 识别非常量全局变量 | 已启用；跳过缺少调试类型信息的变量 |
| 构建并打印值类型树（VT-Tree）和类型树 | 已启用 |
| SVF AndersenWaveDiff 指针分析 | 已启用 |
| 指令之间、全局变量与指令之间的别名集合分析 | 已启用；结合 SVF 查询和项目自定义规则，以并查集记录 |
| 树节点指向集填充、局部变量别名扩展 | 保留实验代码，默认调用已注释 |
| 树节点之间添加别名边 | 保留接口，当前处理函数的核心逻辑已注释 |
| 数据读写、外部函数访问状态分析 | 保留实现，默认未启用 |
| 初始化、退出、IRQ、VFS、I/O 等函数分类 | 保留实现，默认未启用 |
| 驱动拆分 | 占位函数，尚未实现 |

别名集合表示实现中的关联分组；同组不等于任意两个值都经过 `MustAlias` 证明。当前项目是研究原型，不提供完整的驱动隔离产物或稳定的机器可读报告。

## 快速开始

构建配置要求 LLVM **10.0.1**、C++14 和仓库内的 SVF。先按[构建与运行指南](docs/build.md)编译 `SVF/build/lib/libSvf.a` 和 `build/libdrvana.so`，并将同一套 LLVM 工具加入 `PATH`。

以下命令在仓库根目录执行，生成文件写入 `build/`：

```sh
mkdir -p build/examples
clang -S -g -O0 -fno-discard-value-names -emit-llvm \
  test/demo.c -o build/examples/demo.ll
llvm-as build/examples/demo.ll -o build/examples/demo.bc
opt -load ./build/libdrvana.so -drvana -disable-output \
  build/examples/demo.bc > build/examples/demo.stdout.log \
  2> build/examples/demo.analysis.log
```

分析器自身通过 `llvm::errs()` 输出全局变量信息、别名集合、值类型树和类型树；查看 `build/examples/demo.analysis.log`。`-disable-output` 用于关闭 `opt` 的 bitcode 输出。这里仅编译样例并分析 IR，不执行样例程序。

现有 `build.sh`、`run.sh` 使用原开发环境的绝对路径，不能直接当作通用入口；`run.sh` 默认读取 `test/test.bc`。路径说明和故障排查见[构建指南](docs/build.md)。

## 目录与文档

| 路径 | 内容 |
| --- | --- |
| `src/`、`include/` | 分析 Pass、图结构、VT-Tree、调试信息及 SVF 封装 |
| `SVF/` | 随仓库提供的 SVF 源码及其上游文档 |
| `test/` | C 实验样例、历史 IR / bitcode 和图文件；见[样例说明](test/README.md) |
| `drivers/` | Linux 驱动源码和已生成的模块 IR / bitcode；见[驱动输入说明](drivers/README.md) |
| `docs/build.md` | 依赖、构建、运行与故障排查 |
| `docs/architecture.md` | 当前分析流程、关键源码与结果解读 |
| `output.txt` | 历史树输出，仅作格式参考，不是当前运行的验证结果 |

## 使用边界

- 全局变量建树依赖调试类型信息，输入应保留 `-g`；优先使用同一套 LLVM 10.0.1 工具生成和读取 IR。
- 默认别名分析会两两遍历指令，大型驱动可能耗时较长。
- 样例、历史输出和当前源码并非全部同步，仓库没有为主分析器配置自动化回归测试。
- `test/demo.c` 包含实验性指针赋值，直接执行会走到对栈地址的 `free`；`test/test.c` 当前存在语法错误。详见[样例说明](test/README.md)。

## 第三方代码

SVF 的介绍、引用信息和许可证见 [SVF/README.md](SVF/README.md) 与 [SVF/LICENSE.TXT](SVF/LICENSE.TXT)。驱动源码中的版权和许可声明见各文件。仓库根目录当前没有独立许可证文件，不应将 SVF 的许可证自动视为整个项目的许可证。
