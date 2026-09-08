# 分析流程与实现状态

[返回项目首页](../readme.md)

## 默认执行流程

入口是注册名为 `drvana` 的 `DriverAnalyzerPass`，采用 LLVM legacy `ModulePass`，声明保留原有分析并返回 `false`，不修改输入模块。

```text
LLVM IR / bitcode（保留调试信息）
  → 前置数据依赖、控制依赖和程序依赖图分析
  → DriverAnalyzerPass::runOnModule
      → 确认 PDG 已构建，初始化或复用 SVF 指针分析
      → identifyStateVars：收集有调试类型的非常量全局变量
      → identifyInsts：收集模块中的指令
      → buildTreeForGlobalVar：构建全局变量 VT-Tree
      → analyzeGlobalVarAliases：查询别名并建立并查集
      → printGlobalVarTrees：打印值类型树与类型树
```

`ProgramDependencyGraphPass` 依赖数据依赖和控制依赖 Pass，连接过程内、过程间依赖及全局变量相关节点。`PTAWrapper::setupPTA` 将 LLVM 模块交给 SVF 构建 PAG，并使用 `AndersenWaveDiff`。

## 值类型树（VT-Tree）

VT-Tree 将 LLVM 值和源码类型组织在一起。节点可以关联多个 LLVM 值；结构体和指针的展开会结合调试信息、GEP 与 load 等指令。

- **类型节点**保存 `DIType`，用于表示源代码类型或字段。
- **值节点**可以没有直接的 `DIType`，由子节点推导类型；全局变量的根节点就是这种情况。
- `_gv_tree_map` 记录全局变量到树的映射，`_v_tn_reverse_map` 记录值到树节点的反向映射。

标准树输出的形式为：

```text
[类型] [类型或字段名称] (关联 LLVM 值的数量) (null type)
```

其中 `(null type)` 仅出现在没有直接调试类型的值节点上，不表示 C 指针值为 `NULL`；括号内数字也不是指向集大小。显示名称通过调试类型推导，不保证等于全局变量的标识符。缩进表示节点深度。

## 当前别名分析

`analyzeGlobalVarAliases` 获取 `AndersenWaveDiff` 实例，调用 `aliasAnalysis` 和 `analyzeAliasesSet`。前者当前为空函数，实际工作由后者完成：

1. 两两查询模块指令之间的别名关系。
2. 查询已收集全局变量与指令之间的别名关系。
3. 对非 `NoAlias` 的结果，将对应 PAG 节点并入同一集合。
4. 输出 `Node: … Parent: …`，表示并查集节点与当前父节点。

`aliasQuery` 先调用 SVF 查询；SVF 返回 `NoAlias` 时，再应用项目自定义规则，包括 alloca 与相关 load/store、相同地址的 load、全局变量与直接访问它的 load/store、bitcast 和全零索引 GEP 等情形。部分规则还联系指令及其使用者，因此输出应按本项目的分析语义理解。

并查集合并具有传递性，`aliasNodeQuery` 对同组节点返回 `MayAlias`。同一集合并不证明所有成员两两必定别名；`Parent` 也不一定是最终根节点。节点编号和打印顺序不宜作为稳定的回归标准。

指令比较约为 `O(I² + G × I)` 次查询，其中 `I` 为指令数，`G` 为已收集全局变量数；该估计不包含单次查询与前置图分析的开销。

## 实验代码与默认行为的区别

| 代码 | 当前状态 |
| --- | --- |
| `setPointToSetforTree` | 有实现，默认调用已注释；取节点关联值集合中的首个值查询指向集 |
| `handleTreeNodeAliases` | 核心循环及添加别名边的代码已注释 |
| `handleLocalVarAliases` | 有局部变量查询和别名边代码，默认未调用；插入父节点子列表的语句也已注释 |
| `AccessStatus.cpp` | 数据读写及函数参数、返回值访问状态实现，默认入口调用已注释 |
| `FunctionIdentify.cpp` | 驱动函数分类实现，默认入口调用已注释 |
| `driverIsolation` | 只打印标题，无拆分实现，默认也未调用 |

因此，不能把历史 README 中“局部变量节点已经加入 VT-Tree”或“树内别名边已生成”的实验结果视为当前默认输出。相关功能也没有独立的运行时开关；恢复调用前需要检查实现完整性和输入假设。

## 关键源码

| 文件 | 职责 |
| --- | --- |
| [DriverAnalyzerPass.cpp](../src/DriverAnalyzerPass.cpp)、[DriverAnalyzerPass.hh](../include/DriverAnalyzerPass.hh) | 总入口、状态变量识别、建树、分析状态与并查集定义 |
| [AliasAnalysis.cpp](../src/AliasAnalysis.cpp) | 别名集合、自定义查询规则及实验性树别名处理 |
| [PTAWrapper.cpp](../src/PTAWrapper.cpp) | SVF PAG / AndersenWaveDiff 初始化与查询封装 |
| [Tree.cpp](../src/Tree.cpp)、[Tree.hh](../include/Tree.hh) | 树节点、值绑定、指向集、别名边和打印 |
| [ProgramDependencyGraphPass.cpp](../src/ProgramDependencyGraphPass.cpp) | 程序依赖图及过程间连接 |
| [DataDependencyGraphPass.cpp](../src/DataDependencyGraphPass.cpp)、[ControlDependencyGraphPass.cpp](../src/ControlDependencyGraphPass.cpp) | 数据依赖和控制依赖分析 |
| [DebugInfoUtils.cpp](../src/DebugInfoUtils.cpp) | 调试信息中的类型和名称提取 |
| [AccessStatus.cpp](../src/AccessStatus.cpp)、[FunctionIdentify.cpp](../src/FunctionIdentify.cpp) | 默认未启用的访问状态分析与函数分类 |
| [DriverIsolation.cpp](../src/DriverIsolation.cpp) | 驱动拆分占位入口 |

修改分析逻辑后，可先按[构建指南](build.md)运行小样例，检查退出状态、识别到的变量和树结构，再分析驱动输入。仓库根目录的 `output.txt` 与 `test/` 图文件只适合作为历史参考。
