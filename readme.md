# DriverAnalyzerPass

## 运行

```shell
# 编译 demo.ll
cd ./test
clang -S -g -c -fno-discard-value-names -O0 -emit-llvm demo.c -o demo.ll
llvm-as demo.ll -o demo.bc
# 查看 Point-to set
export PATH=../SVF/build/bin:$PATH
wpa -nander -print-pts ./test/demo.ll # flow no-sensetive
wpa -fspta -print-pts ./test/demo.ll # flow sensetive
# 运行
./run.sh
```

## 主要文件

别名分析主要涉及的文件包括：

- `DriverAnalyzerPass.hh`
- `DriverAnalyzerPass.cpp`
- `AliasAnalysis.cpp`
- `Tree.hh`
- `Tree.cpp`

## 主要逻辑

以 `drvana::DriverAnalyzerPass::analyzeGlobalAliases` 作为入口，对全局变量 VT-Tree 进行别名分析，包括内部节点的别名分析和局部变量别名分析两部分。

- 处理树节点的别名关系：
  - `handleTreeNodeAliases` 函数获取树的所有节点，并两两比较它们的 point-to set 。
  - 如果两个节点的 point-to set 有交集，则认为它们存在别名关系。
  - 在别名节点之间增加一条别名边，并在 TreeNode* 结构中增加对于别名边的处理。 

- 处理局部变量的别名关系：
  - `handleLocalVarAliases` 函数处理树节点中的局部变量别名关系。
  - 若局部变量与全局变量结构体某个域互为别名，则将该局部变量作为新节点加入到 VT-Tree 中。

- 打印树的信息：
  - `printTreeInfo` 函数遍历 VT-Tree 的所有节点，打印每个节点的信息，包括其指向集信息。

### 样例

这里出现了 S.x = &local_var 的情形，即局部变量指针指向结构体的域的别名。 

```cpp
struct device_regs {
  char *reg_char_ptr1;
  char *reg_char_ptr2;
  int *reg_int_ptr1;
  int *reg_int_ptr2;
  void *reg_void_ptr1;
  void *reg_void_ptr2;
};

struct device_wrapper {
  int a;
  int b;
  struct device_regs regs;  
};

struct device_wrapper dev_wrapper;

int main() 
{
  ...
  int temp_value = 0x9999;
  dev_wrapper.regs.reg_int_ptr2 = &temp_value; 
  ...

  return 0;
}
```

### 实现结果

运行分析得到：

- 全局变量 dev_wrapper 树中的节点 [struct device_wrapper*] [device_wrapper] (1) (null type) 与 [int*] [a] (3) (null type) 是一对别名（有共同指向集{10}），添加别名边。

- 局部变量 temp_value 与全局变量结构体域 reg_int_ptr2 是一对别名关系，为该局部变量生成节点加入到 VT-Tree 中，即 [int] [int] (1)

- 运行别名分析之后的 VT-Tree:

Printing Tree for [struct device_wrapper*] [device_wrapper] 
[struct device_wrapper*] [device_wrapper] (1) (null type)
  [struct device_wrapper] [device_wrapper] (0) 
    [int*] [a] (3) (null type)
      [int] [a] (1) 
    [int*] [b] (3) (null type)
      [int] [b] (1) 
    [struct device_regs] [regs] (0) 
      [char**] [reg_char_ptr1] (6) (null type)
        [char*] [reg_char_ptr1] (5) 
          [char] [char] (1) 
      [int**] [reg_int_ptr1] (6) (null type)
        [int*] [reg_int_ptr1] (5) 
          [int] [int] (1) 
      [int**] [reg_int_ptr2] (5) (null type)
        [int*] [reg_int_ptr2] (3) 
          [int] [int] (1) 
        [int] [int] (1) 



