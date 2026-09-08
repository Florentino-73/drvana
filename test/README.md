# 分析样例

[返回项目首页](../readme.md) · [构建与运行](../docs/build.md)

本目录保存手工实验输入与历史生成文件，没有为主分析器配置自动化断言或回归测试。

| 文件 | 用途与状态 |
| --- | --- |
| `demo.c` | 嵌套全局结构体、堆分配、字段读写及局部变量地址赋值样例；可作为 IR 分析入口 |
| `demo.ll`、`demo.bc` | 已提交的历史 IR / bitcode，不能默认视为当前 C 源码的同步构建产物 |
| `test.c` | 小型指针实验，当前结构体定义后缺少分号，不能直接重新编译；还包含未初始化指针赋值 |
| `test.ll`、`test.bc` | 历史输入；根目录 `run.sh` 默认读取 `test.bc` |
| `*.dot`、`*.png` | 历史 PAG、ICFG、调用图、值流图等实验产物，不保证由当前默认 Pass 自动生成 |

## 重新生成 demo 输入

在仓库根目录使用 LLVM 10.0.1 工具链执行：

```sh
mkdir -p build/examples
clang -S -g -O0 -fno-discard-value-names -emit-llvm \
  test/demo.c -o build/examples/demo.ll
llvm-as build/examples/demo.ll -o build/examples/demo.bc
opt -load ./build/libdrvana.so -drvana -disable-output \
  build/examples/demo.bc > build/examples/demo.stdout.log \
  2> build/examples/demo.analysis.log
```

检查进程是否成功退出，并在分析日志中查看状态变量识别、`Node: … Parent: …`、值类型树和类型树。不要依赖固定的 PAG 节点编号或打印顺序。

## demo 的实验语义

`main` 中有以下赋值：

```c
int temp_value = 0x9999;
dev_wrapper.regs.reg_int_ptr2 = &temp_value;
```

这可用于研究全局结构体指针字段与局部变量的关联。但后续 `free_device_resources()` 会对这个字段调用 `free`，此时它指向栈变量；之前的堆指针也已被覆盖。因此，本样例用于静态分析，不应当作可正常执行的驱动生命周期演示。

当前默认流程会建立别名集合并打印全局变量树，不会自动把 `temp_value` 作为新增子节点插入树中；相关实验代码的状态见[分析流程](../docs/architecture.md)。

本次文档核对使用本机 Clang 进行语法检查：`demo.c` 通过，`test.c` 报结构体后缺少分号。此检查不等同于 LLVM 10.0.1 下的分析器运行验证。
