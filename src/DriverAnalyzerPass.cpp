#include <llvm/IR/Module.h>
#include "DriverAnalyzerPass.hh"
#include "DriverAnalyzerEnums.hh"
#include "FunctionWrapper.hh"
#include "DataAccessState.hh"

#include "LLVMEssentials.hh"
#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include "WPA/Andersen.h"

using namespace llvm;
using namespace SVF;

char drvana::DriverAnalyzerPass::ID = 0;
unsigned int drvana::DriverAnalyzerPass::ProbeSearchDepth = 4; /* start from 1 */

void drvana::DriverAnalyzerPass::getAnalysisUsage(AnalysisUsage &AU) const
{
  AU.addRequired<ProgramDependencyGraphPass>();
  AU.setPreservesAll();
}

/**
 * @brief Analyzes the given module to identify and analyze various aspects of driver code.
 *
 * This function performs several analyses on the provided LLVM module, including:
 * - Identifying driver state variables.
 * - Building and printing a tree for global variables.
 * - Analyzing the external function access status of global variables.
 * - Analyzing the data access status of global variables.
 * - Printing the access status of the global variable type tree.
 * - Performing global variable alias analysis.
 * - Identifying various types of driver functions (initialization, configuration, etc.).
 *
 * @param M The LLVM module to be analyzed.
 * @return Always returns false.
 */
bool drvana::DriverAnalyzerPass::runOnModule(Module &M)
{
  _module = &M;
  _PDG = &ProgramGraph::getInstance();

  if (!_PDG->isBuild()) 
  {
    errs() << "PDG has not been built yet.\n";
    return false;
  }

  // 标识驱动程序的状态变量
  identifyStateVars(M);

  // 构建并打印全局变量 VT-Tree 
  buildTreeForGlobalVar(M);
  printGlobalVarTrees(M);

  // // 分析全局变量的外部函数访问状态
  // analyzeGlobalVarExternalFuncAccessStatus(M);
  // // 分析全局变量的数据访问状态
  // analyzeGlobalVarDataAccessStatus(M);
  // // 打印全局变量类型树访问状态
  // printGlobalVarTypeTreeAccessStatus();

  // 全局变量别名分析
  analyzeGlobalAliases(M);
  

  // 识别驱动程序各类函数
  // identifyInitConfigFuncs(M);
  // identifyExitFuncs(M);
  // identifyIRQHandlers(M);
  // identifyVFSFuncs(M);
  // identifyIOFuncs(M);
  // identifyUtilityFuncs(M);

  // printFuncs();

  return false;
}

void drvana::DriverAnalyzerPass::identifyInitConfigFuncs(llvm::Module &M)
{
  /* identify init() functions */
  for (GlobalAlias &GA : M.aliases()) 
  {
    // Check if the alias is for module_init
    /* This applies to both module_init() and subsys_initcall() */
    if (GA.getName() == "init_module") 
    {
      // 如果别名的目标是函数，标记为 INIT 类型
      if (Function *F = dyn_cast<Function>(GA.getAliasee())) 
      {
        std::string init_func_name = F->getName().str();
        init_func_name = pdgutils::stripFuncNameVersionNumber(init_func_name);
        errs() << "module_init function: " << init_func_name << "\n";

        /* mark func as INIT */
        markFunction(_init_config_funcs, F, FuncType::INIT);
      }
    }
  }

  /* identify .probe() function */
  identifyFuncPtr(M, "", "probe", _init_config_funcs, FuncType::INIT);

  // identify functions recursively in _init_config_funcs
  identifyRecursiveTypeFuncs(_init_config_funcs, drvana::FuncType::INIT);
}

void drvana::DriverAnalyzerPass::identifyExitFuncs(llvm::Module &M) 
{
  /* identify exit() functions */
  for (GlobalAlias &GA : M.aliases()) 
  {
    // Check if the alias is for module_exit
    if (GA.getName() == "cleanup_module") 
    {
      if (Function *F = dyn_cast<Function>(GA.getAliasee())) 
      {
        std::string exit_func_name = F->getName().str();
        exit_func_name = pdgutils::stripFuncNameVersionNumber(exit_func_name);
        errs() << "module_exit function: " << exit_func_name << "\n";

        /* mark func as EXIT */
        markFunction(_exit_funcs, F, FuncType::EXIT);
      }
    }
  }

  /* identify .remove() function */
  identifyFuncPtr(M, "", "remove", _exit_funcs, FuncType::EXIT);
  
  // identify functions recursively in _exit_funcs
  identifyRecursiveTypeFuncs(_exit_funcs, drvana::FuncType::EXIT);
}

void drvana::DriverAnalyzerPass::identifyStateVars(llvm::Module &M)
{
  // print all of the no-constant global vars 
  errs() << "\n************** Identify State Variables **************\n";
  errs() << "-------------------------------------------------------\n";
  
  for (auto &global_var : M.getGlobalList()) 
  {
    if (global_var.isConstant())
      continue;

    bool has_initializer = global_var.hasInitializer();
    bool is_struct_type = global_var.getValueType()->isStructTy();

    auto global_var_name = global_var.getName().str();
    DIType *global_var_di_type = dbgutils::getGlobalVarDIType(global_var);

    if (global_var_di_type == nullptr)
      continue;
    
    auto global_var_di_type_name = 
         dbgutils::getSourceLevelTypeName(*global_var_di_type, false);
    
    /**
     * Note that there might be multiple global var definitions of the same
     * global var type, such as IMX IPU driver.
     */
    _global_vars.insert(&global_var);

    /** 
     * 打印全局变量信息：
     * 1）源级别名称+变量名称
     * 2）是否初始化
     * 3）是否是结构体类型
     * 4）在指令中的调用情况
     */
    
    errs() << global_var_di_type_name << " " << global_var_name
           << (has_initializer ? " (initialized)" : " (uninitialized)")
           << (is_struct_type ? " (struct)" : " (non-struct)") << "\n\n";

    // for (auto user : global_var.users()) 
    // {
    //   user->print(errs());
    //   errs() << "\n";
    // }

    // errs() << "----------------------------------\n";
  }   

}

static void inline printIndent(int times) 
{
  for (int i = 0; i < times; i++) 
    errs() << "  ";
}

// 将一个值变量添加到树节点中
void drvana::DriverAnalyzerPass::addValueToTreeNode(
    drvana::TreeNode *tree_node, 
    llvm::Value *v)
{
  /* create a new value-tree reverse map entry for new value */
  // 一个 TreeNode 节点中维护了一个 values_map 存储值-节点的映射
  // 检查新值是否存在该映射中并更新映射
  if (tree_node->getValues().find(v) == tree_node->getValues().end()) 
  {
    _v_tn_reverse_map.insert(std::make_pair(v, tree_node));

    /* add value to tree node's value set */
    tree_node->addValue(v);
  }
}

/**
 * The main purpose of this function is 
 * 1) expand tree node of struct ptr type according to value node's val users
 * 2) add gep inst as leaf node's value
 * 
 * Note that this function may be invoked for multiple times for a single
 * leaf node since there are multiple gep inst operating on the same field.
 * Therefore, we do not do futher leaf node expansion (ptr type) until all
 * addr var users (all gep inst) have been examined and the whole (sub) tree
 * construction finishes.
 * 
 * 此函数的主要目的是
 * 1) 根据值节点的 val users 扩展结构体指针类型的树节点
 * 2) 添加 gep inst 作为叶节点的值
 * 
 * 由于有多个 gep inst 对同一字段进行操作，因此可能对单个叶节点多次调用此函数。
 * 因此，在检查完所有 addr var users（所有 gep inst）并且整个（子）树构造完成之前，我们
 * 不会进行进一步的叶节点扩展（ptr 类型）。
 */
int drvana::DriverAnalyzerPass::expandStructPtrNodeWithGep(
    TreeNode *cur_node,
    llvm::GetElementPtrInst *gep_i,
    std::set<TreeNode *> *leaf_nodes)
{

  // 根据 GetElementPtrInst (GEP) 指令来扩展结构体指针的节点树 (TreeNode)。
  // 通过遍历 GEP 指令的索引列表来访问结构体中的特定元素，并根据需要创建新的子节点。
  // 最后，将 GEP 指令所指向的最终节点添加到 leaf_nodes 集合中。 
  DIType *cur_dt = cur_node->getDIType();
  TreeNode *child_node = nullptr;

  /** 
   * traverse struct subtree following indice list, create any nodes 
   * if encountering a missing one.
   * 按照索引列表遍历结构子树，如果遇到缺失节点则创建节点。
   */

  // GEP 指令的第一个索引通常是偏移量或者数组索引，在结构体的情况下可以忽略
  auto idx = gep_i->idx_begin();
  idx++; /* skip first indice */

  // 指向 GEP 指令索引列表中的最后一个元素，用于标记叶节点
  auto leaf_idx = gep_i->idx_end();
  leaf_idx--;

  /* handle all internal nodes which are assured of struct type
     处理所有确定为struct类型的内部节点 */
  for (; idx != gep_i->idx_end(); idx++) 
  {
    /*
    * 遍历索引：对于 GEP 指令中的每个索引，确定当前结构体的哪个元素需要被访问。
    * 如果 cur_node 已经有与当前索引对应的子节点，则将 cur_node 更新为这个子节点，并继续遍历。
    * 如果没有对应的子节点，解析当前节点的调试信息 (DIType)，并为缺失的元素创建新节点，然后更新 cur_node。
    */
    if (auto i = dyn_cast<ConstantInt>(*idx)) 
    {
      int ele_i = i->getValue().getZExtValue(); /* ele pos in struct def */

      if (cur_node->hasChildWithEleIdx(ele_i)) 
      {
        child_node = cur_node->getChildWithEleIdx(ele_i);
        cur_node = child_node;
        cur_dt = cur_node->getDIType();
      } 
      else 
      {
        /* retrieve child debug info */
        DIType *current_dt = cur_dt;

        /* never modify DIType of cur node */
        // 通过 dbgutils::stripMemberTag 和 dbgutils::stripAttributes 清除不必要的调试信息标签
        // 确保 DIType 是一个 DICompositeType，并检索子元素的 DIType。
        current_dt = dbgutils::stripMemberTag(*current_dt);
        current_dt = dbgutils::stripAttributes(*current_dt);
        
        auto compType = dyn_cast<DICompositeType>(current_dt);
        if (!compType) 
        {
          errs() << "cur node is not of DICompositeType.\n";
          return -1;
        }

        const auto &typeArrRef = compType->getElements();
        if (ele_i >= typeArrRef.size()) 
        {
          errs() << "idx exceeds struct element num.\n";
          return -1;
        }

        /* child node shall have original DIType */
        auto ele_dt = dyn_cast<DIType>(typeArrRef[ele_i]);
        if (ele_dt == nullptr) 
        {
          errs() << "cast ele DIType fails.\n";
          return -1;
        }

        /* create new child node */
        TreeNode *new_child_node = new TreeNode(ele_dt, 
                                    cur_node->getDepth() + 1,
                                    cur_node, 
                                    cur_node->getTree(), 
                                    cur_node->getNodeType());

        /* set child element index inside of struct definition */
        new_child_node->setStructEleIdx(ele_i);

        /* add child node to current node */
        cur_node->addChildWithEleIdx(new_child_node, ele_i);

        /* mark child node as struct node if it is not leaf node */
        if (idx != leaf_idx)
          new_child_node->markNodeAsStructType();

        /* update current node info */
        cur_node = new_child_node;
        cur_dt = cur_node->getDIType();
      }
    } 
    else 
    {
      errs() << "gep indice casting fails.\n";
    }
  }

  /* after tranversal, cur_node is the gep-ed element 
   * We only add value to gep-ed nodes while internal linking nodes 
   * have no associated values.
   *  
   * 遍历后，cur_node 是 gep 元素
   * 我们只向 gep 节点添加值，而内部链接节点没有关联值。
   */
  addValueToTreeNode(cur_node, gep_i);

  leaf_nodes->insert(cur_node);

  return 0;
}

/** 
 * expand a node of struct ptr type according to its struct type info (child)
 * as well as value node's (current node) usage [users()] info.
 * 
 * Note that a node of struct type shall
 * 1) create node for all its internal elements associated with some
 *    value users, including nested structs and elements.
 * 2) a further child node expansion only happens on value nodes.
 * 
 * Note that both expand funcs (for struct type or ptr type) is responsible for 
 * 1) new tree node creation as well as 2) existing tree node value updating.
 * 
 * 根据结构类型信息 (子节点) 展开结构 ptr 类型的节点以及值节点 (当前节点) 的使用者 [users()] 信息。
 * 
 * 结构类型的节点应
 * 1) 为与某些值使用者相关联的所有内部元素创建节点，包括嵌套结构和元素。
 * 2) 进一步的子节点扩展仅发生在值节点上。
 *
 * 请注意，两个扩展函数（针对结构类型或 ptr 类型）都负责
 * 1) 创建新树节点以及 2) 现有树节点值更新。
 */
int drvana::DriverAnalyzerPass::expandStructPtrNode(
    TreeNode *value_node,
    DIType *di_type)
{
  TreeNode *child_node = nullptr;
  DIType *child_dt = nullptr;
  bool is_expand = false;

  /**
   * Our original design was value node of struct ptr is only expanded if 
   * there is users of gep inst. However, such design would lead to type
   * info loss for some value node of struct ptr. Therefore, we create
   * a type node for struct ptr value node which has no values for any
   * struct ptr value node.
   * 
   * 我们最初的设计是，只有当有 gep inst 的调用时，struct ptr 的值节点才会被扩展。
   * 然而，这样的设计会导致 struct ptr 的某些值节点的类型信息丢失。因此，我们为 
   * struct ptr 值节点创建了一个类型节点，该节点没有任何 struct ptr 值节点的值。
   */

  /* Expand or update the current struct ptr value node */

  /* fetch child node if there is */
  // 获取当前值节点的子结点
  if (value_node->numOfChild() == 1) 
  {
    child_node = value_node->getChildNodes()[0];
  } 
  else if (value_node->numOfChild() > 1) 
  {
    // 如果有多个子节点，则认为节点已损坏
    errs() << "Err: corrupted value node with multiple child nodes.\n";
    return -1;
  }

  /* no existing child node, create a new one */
  // 没有子结点，则新建一个：child_dt -> child_node
  if (child_node == nullptr) 
  {
    /* value node and child type info has been validated, no need here */
    if (di_type) 
    {
      child_dt = di_type;
    } 
    else 
    { 
      /* get child type info */
      if (auto value_dt = value_node->getDIType()) 
      {
        if (dbgutils::isStructPointerType(*value_dt)) 
        {
          /**
           * To print struct element names in a coherent way, we preserve
           * the direct DIType* of a struct element or some typedefs which 
           * still contain some llvm tags, making the direct DIType* as 
           * DIDerivedType. Therefore, we need to strip those tags on node
           * expansion without modifying the current node's (value node) 
           * type info.
           * 
           * 为了以一致的方式打印结构元素名称，我们保留了结构元素的直接 DIType* 或仍包含一些
           * llvm 标签的 typedef，从而使直接 DIType* 成为 DIDerivedType。因此，我们需要
           * 在节点扩展时删除这些标签，而无需修改当前节点（值节点）的类型信息。
           */

          // 获取子节点的基础类型
          child_dt = value_dt;
          child_dt = dbgutils::stripMemberTag(*child_dt);
          child_dt = dbgutils::stripAttributes(*child_dt);

          if (child_dt == nullptr || !isa<DIDerivedType>(child_dt)) 
          {
            errs() << "get ptr type derived DIType fails.\n";
            return -1;
          }
          child_dt = (dyn_cast<DIDerivedType>(child_dt))->getBaseType();
        } 
        else 
        {
          errs() << "Err: try to expand a non-struct ptr type "
                 << "     in " << __func__ << "().\n";
          return -1;
        }
      }
    }

    /* validate child type info is struct type */
    if (child_dt) 
    {
      if (!isa<DICompositeType>(child_dt)) 
      {
        errs() << "Err: child node is of struct type.\n";
        return -1;
      }
    } 

    else 
    {
      errs() << "Err: null child node type info.\n";
      return -1;
    }

    /* create struct type node for the current value node */
    child_node = new TreeNode(child_dt,
                              value_node->getDepth() + 1,
                              value_node,
                              value_node->getTree(),
                              value_node->getNodeType());

    /* mark as struct type node */
    child_node->markNodeAsStructType();

    /* add child node as value node's child */
    value_node->insertChildNode(child_node);
  }

  /**
   * Expand struct type node by creating 
   * 1) nested struct type nodes and 
   * 2) value leaf nodes.
   * 
   * 通过创建以下内容来扩展结构类型节点：
   * 1) 嵌套结构类型节点
   * 2) 值叶节点
   */

  std::set<TreeNode *> leaf_nodes;
  leaf_nodes.clear();

  // 通过检查 value_node 的 GEP 指令 user ，扩展或创建必要的子节点。
  for (auto value : value_node->getValues()) 
  {
    /* check its usage info and create child nodes if necessary */
    for (auto user : value->users()) 
    {
      /* for struct ptr type, only consider gep ins */
      if (auto gep_i = dyn_cast<GetElementPtrInst>(user)) 
      {
        expandStructPtrNodeWithGep(child_node, gep_i, &leaf_nodes);
      }
    }
  }

  /**
   * After struct type node expansion, the leaf nodes contain both gep-ed
   * ptr values as well as the value types they point to. Therefore, we
   * need to split the leaf nodes by creating a new child node with the
   * value node's type and clearing the value node's type info.
   * 
   * Note that the corresponding type of the final leaf nodes won't be of 
   * struct type. They shall be of either ptr types or regular types.
   * 
   * 在结构体类型节点扩展之后，叶节点既包含 gep-ed ptr 值，也包含它们指向的值类型。因此，
   * 我们需要通过创建一个具有值节点类型的新子节点并清除值节点的类型信息来拆分叶节点。
   *
   * 请注意，最终叶节点的对应类型不会是结构体类型。它们应该是 ptr 类型或常规类型。
   */

  for (auto leaf_node : leaf_nodes) 
  {
    TreeNode *type_node = nullptr;

    /*
    * 创建新类型节点：对于每个叶节点，如果它有调试信息但没有子节点，则清除它的类型信息，并创建
    一个新类型节点作为其子节点。
    * 更新叶节点：如果叶节点没有类型信息但有一个子节点，则将该子节点作为类型节点进行更新。
    * 处理 Load 指令：对于每个叶节点，检查其用户是否为 LoadInst，并将这些用户值添加到类型节点中。
    * 进一步扩展：如果类型节点中存在值，则递归调用 expandNode 进一步扩展节点。
    */

    /* create new type node only for newly created leaf nodes */
    if (leaf_node->getDIType() && leaf_node->numOfChild() == 0) 
    {
      DIType *type_node_dt = leaf_node->getDIType();

      /* clear leaf node type info */
      leaf_node->clearDIType();

      /* create a new type node for leaf node */
      type_node = new TreeNode(type_node_dt,
                               leaf_node->getDepth() + 1,
                               leaf_node,
                               leaf_node->getTree(),
                               leaf_node->getNodeType());
      
      /* add new type node as leaf node's child */
      leaf_node->insertChildNode(type_node);
    } 
    else if (leaf_node->getDIType() == nullptr && leaf_node->numOfChild() == 1) 
    {
      /* update existing leaf nodes */
      type_node = leaf_node->getChildNodes()[0];
    } 
    else 
    {
      errs() << "Err: corrupted struct leaf node.\n";
      return -1;
    }

    /* add leaf node's load-inst users to type node */
    for (auto value : leaf_node->getValues()) 
    {
      for (auto user : value->users()) 
      {
        /* for ptr type, only consider Load ins */
        if (auto load_i = dyn_cast<LoadInst>(user)) 
        {
          addValueToTreeNode(type_node, load_i);
        }
      }
    }

    if (!(type_node->getValues().empty())) 
    {
      expandNode(type_node);
    }
  }

  return 0;
}

/* non-(struct ptr) node */
int drvana::DriverAnalyzerPass::expandNonStructPtrNode(
    TreeNode *value_node,
    DIType *di_type)
{
  TreeNode *child_node = nullptr;
  DIType *child_dt = nullptr;

  /* the non-struct ptr value node must have a child node to store type info */

  std::unordered_set<llvm::Value *> &value_set = value_node->getValues();

  // /* for ptr values, further trace cast ops on it and update value set */
  // for (auto value : value_set) {
  //   if (auto cast_i = dyn_cast<CastInst>(value)) {
  //     /* add all cast inst users */
  //     for (auto cast_i_user : cast_i->users()) {
  //       value_set.insert(cast_i_user);
  //     }

  //     /* remove cast from value set */
  //     value_set.erase(cast_i);
  //   }
  // }

  /**
   * Non-struct ptr includes 
   * 1) type of ptrs to non-struct type
   * 2) regular type. 
  */
  std::set<Value *> child_values;
  child_values.clear();

  // 对每个值的 user 进行检查，如果 user 是一个 LoadInst 指令，将其添加到 child_values 集合中。
  for (auto value : value_set) 
  {
    for (auto user : value->users()) 
    {
      /* for struct ptr type, only consider Load ins */
      if (auto load_i = dyn_cast<LoadInst>(user)) 
      {
        child_values.insert(load_i);
      }
    }
  }

  /**
   * Skip type nodes that 1) have no values or 2) whose values have no load
   * users, making it as a leaf node in the final vt-tree.
  */
  if (child_values.empty() /* no further users */
      && value_node->getDIType() /* current node has type info */
      && di_type == nullptr) /* no child type specfied */
  {
    return 0;
  }

  /* fetch child node if there is */
  if (value_node->numOfChild() == 1) 
  {
    child_node = value_node->getChildNodes()[0];
  } 
  else if (value_node->numOfChild() > 1) 
  {
    errs() << "Err: corrupted value node with multiple child nodes.\n";
    return -1;
  }

  /* no existing child node, create a new one */
  if (child_node == nullptr) 
  {
    /* value node and child type info has been validated, no need here */
    if (di_type) 
    {
      child_dt = di_type;
    } 
    else 
    { 
      /* get child type info */
      if (auto value_dt = value_node->getDIType()) 
      {
        if (dbgutils::isPointerType(*value_dt)) 
        {
          /**
           * To print struct element names in a coherent way, we preserve
           * the direct DIType* of a struct element or some typedefs which 
           * still contain some llvm tags, making the direct DIType* as 
           * DIDerivedType. Therefore, we need to strip those tags on node
           * expansion without modifying the current node's (value node) 
           * type info.
           * 
           * 为了以一致的方式打印结构元素名称，我们保留了结构元素的直接 DIType* 或仍包含一些
           * llvm 标签的 typedef，从而使直接 DIType* 成为 DIDerivedType。因此，我们需要
           * 在节点扩展时删除这些标签，而无需修改当前节点（值节点）的类型信息。
           */
          child_dt = value_dt;
          child_dt = dbgutils::stripMemberTag(*child_dt);
          child_dt = dbgutils::stripAttributes(*child_dt);

          if (child_dt == nullptr || !isa<DIDerivedType>(child_dt)) 
          {
            errs() << "get ptr type derived DIType fails.\n";
            return -1;
          }

          child_dt = (dyn_cast<DIDerivedType>(child_dt))->getBaseType();
          if (child_dt == nullptr) 
          {
            /* void* has null base type but it is legal, just skip it */
            return 0;

            /**
             * TODO: scan any cast inst and use it as addr var
             * 
             * Since void* ptr may be casted to multiple types. We may create a 
             * separate type node for each casted type ptr.
            */

          }
        } 
        else 
        {
          /* leaf type node is legal */
          return 0;
        }
      }
    }

    /* create type node for the current value node */
    child_node = new TreeNode(child_dt,
                              value_node->getDepth() + 1,
                              value_node,
                              value_node->getTree(),
                              value_node->getNodeType());

    /* add child node as value node's child */
    value_node->insertChildNode(child_node);
  }

  /* add values for selected child value node */
  for (auto c_v : child_values) 
  {
    addValueToTreeNode(child_node, c_v);
  }

  /* expand child node if it has load values */
  expandNode(child_node);

  return 0;
}

/**
 * Expand a node based on whether the child is of struct type.
 * 
 * @param di_type: dt of child node
 * 
 * This function can only be applied to value nodes, since type nodes for 
 * nested struct types are not expanded themselves.
 * 
 * 根据子节点是否为结构类型来扩展节点。
 * 
 * 此函数只能应用于值节点，因为嵌套结构类型的类型节点本身不会扩展。
 */
int drvana::DriverAnalyzerPass::expandNode(
    TreeNode *value_node,
    DIType *di_type) 
{
  /* dispatch func, validate node state in specific expansion funcs */
  DIType *value_dt = value_node->getDIType();
  DIType *child_dt = di_type;

  // 根据子结点是否为结构体类型调用不同的expand函数
  if (value_dt == nullptr && child_dt) 
  {
    // 对根节点的扩展
    /* this case shall only be used for root node expansion */
    if (dbgutils::isStructType(*child_dt)) /* struct type */    
      expandStructPtrNode(value_node, child_dt); 
   
    else /* non-struct type */     
      expandNonStructPtrNode(value_node, child_dt); 
  } 

  else if (value_dt && child_dt == nullptr) 
  {
    // 已有类型的节点扩展
    if (dbgutils::isStructPointerType(*value_dt)) /* struct type */
      expandStructPtrNode(value_node); 
    
    else /* non-struct type */
      expandNonStructPtrNode(value_node); 
  } 

  else 
  {
    errs() << "Err: invalid value node type and child node type info.\n";
    return -1;
  }

  return 0;
}

/** 
 * Note that in drvana, we build a tree for all non-constant global vars
 * including those of regular types like int. For gvs of various types, we
 * choose different tree build strategies accordingly, shown as follows.
 * 
 * Note that in llvm, a value is reperented as a ptr of its type.
 * Therefore, we represent each gv with value-type tree with each node
 * records its value info as well as its type info. If a tree node
 * has type info, then it is a type node otherwise it is a value node
 * (mostly for struct type unwind). For a value node (w/o type info), 
 * it is a ptr to the type of its child node.
 * 
 * All leaf nodes of the final tree shall be type nodes.
 * 
 * Note that expand node funcs also take care of value update propagation.
 * 
 * 在 drvana 中，我们为所有非常量全局变量构建树，包括 int 等常规类型的变量。
 * 对于不同类型的 gv，我们相应地选择不同的树构建策略，如下所示。
 * 
 * 在 llvm 中，值被视为其类型的 ptr。因此，我们用值类型树表示每个 gv，每个节点记录其值信息以及类型信息。
 * 如果树节点具有类型信息，则它是类型节点，否则它是值节点（主要用于结构类型展开）。
 * 对于值节点（无类型信息），它是其子节点类型的 ptr。
 
 * 最终树的所有叶节点都应为类型节点。
 
 * 请注意，扩展节点函数还负责值更新传播。
 */
int drvana::DriverAnalyzerPass::buildTreeForGlobalVar(Module &M) 
{
  for (auto gv : _global_vars)   
  {
    // 获取全局变量调试信息类型
    DIType *gv_di_type = dbgutils::getGlobalVarDIType(*gv);
    if (gv_di_type == nullptr)
      continue;

    // errs() << "-----------------------------------\n";
    // errs() << "Building tree for "
    //        << dbgutils::getSourceLevelTypeName(*gv_di_type) 
    //        << " " << gv->getName().str() << "\n";

    /* unwind typedef alike derived types */
    // 展开派生类型(e.g. typedef)，获取原始类型
    gv_di_type = dbgutils::stripAttributes(*gv_di_type);

    /* value-type tree starting point */
    /*
      以该全局变量为根节点建树，包括三个步骤：
      1.创建新的树结构及根节点
      2.将全局变量的值添加到根节点
      3.将复杂类型的成员展开，形成子结点
     */
    Tree *gv_dt_tree = new Tree(*gv); /* gv as base value */
    TreeNode *root_node = new TreeNode(nullptr, 0, nullptr, gv_dt_tree, 
                                        GraphNodeType::GLOBAL_TYPE);
    
    gv_dt_tree->setRootNode(*root_node);
    
    addValueToTreeNode(root_node, gv);
    
    expandNode(root_node, gv_di_type);

    /* maintain tree info */
    // 标记树的类型，并存储到对应的数据结构中
    gv_dt_tree->markTreeAsGlobalVariableTree();
    _gv_tree_map.insert(std::make_pair(gv, gv_dt_tree));
  }

  // errs() << "-----------------------------------\n";

  return 0;
}

void drvana::DriverAnalyzerPass::printGlobalVarTrees(llvm::Module &M) 
{
  // 打印全局变量树到文件中
  // std::error_code EC;
  // llvm::raw_fd_ostream output_file("output.txt", EC, llvm::sys::fs::OF_Text);

  // output_file << "--------- Printing Tree Nodes .... ---------\n\n\n";

  // for (auto gv : _global_vars) 
  // {
  //   _gv_tree_map[gv]->print(output_file);
  // }

  // output_file << "--------- Printing Type Tree Nodes .... ---------\n\n\n";

  // for (auto gv : _global_vars) 
  // {
  //   _gv_tree_map[gv]->printTypeTree(output_file);
  // }

  // 打印全局变量树到控制台中
  errs() << "------------ Printing Tree Nodes -------------\n\n";

  for (auto gv : _global_vars) 
  {
    _gv_tree_map[gv]->print();
  }

  errs() << "------------ Printing Type Tree Nodes --------------\n\n";

  for (auto gv : _global_vars) 
  {
    _gv_tree_map[gv]->printTypeTree();
  }
}

int drvana::DriverAnalyzerPass::addGVInitializerStatus(Module &M) 
{
  // TODO
  return 0;
}

drvana::Tree* drvana::DriverAnalyzerPass::retrieveGVStructTree(llvm::GlobalVariable *gv) 
{
  if (_gv_tree_map.find(gv) != _gv_tree_map.end()) 
  {
    return _gv_tree_map[gv];
  }

  return nullptr;
}

drvana::TreeNode* drvana::DriverAnalyzerPass::retrieveGVStructTreeNode(
          llvm::GlobalVariable *gv,
          llvm::GetElementPtrInst *gep_i)
{
  Tree *gv_type_tree = nullptr;
  TreeNode *cur_node = nullptr;
  TreeNode *child_node = nullptr;

  if (gv == nullptr || gep_i == nullptr) 
  {
    errs() << "null gv or gep instruction.\n";
    return nullptr;
  }

  gv_type_tree = retrieveGVStructTree(gv);
  if (gv_type_tree == nullptr) 
  {
    errs() << "Err: no struct type tree for gv " 
           << gv->getName().str() << "\n";
    return nullptr;
  }

  cur_node = gv_type_tree->getRootNode();
  if (cur_node == nullptr) 
  {
    errs() << "Err: no root node for gv tree " 
           << gv->getName().str() << "\n";
    return nullptr;
  }

  // errs() << dbgutils::getSourceLevelTypeName(*gv_di_type) << "\n";

  /* locate element (tree node) through gep indices */
  auto idx = gep_i->idx_begin();
  idx++; /* skip first indice */

  for (; idx != gep_i->idx_end(); idx++) 
  {
    if (auto i = dyn_cast<ConstantInt>(*idx)) 
    {
      int ele_i = i->getValue().getZExtValue();

      if (cur_node == nullptr) 
      {
        errs() << "Err: corrupted struct type tree for gv "
               << gv->getName().str() << "\n";
        return nullptr;
      }

      if (!cur_node->hasChildWithEleIdx(ele_i)) 
      {
        errs() << "gv struct element "
                << gv->getName().str() 
                << "has no child with indice (" 
                << ele_i << ")\n";
        return nullptr;
      }

      child_node = cur_node->getChildWithEleIdx(ele_i);
      cur_node = child_node;
      // cur_node->printTreeNodeAccessInfo();
    }
  }

  if (cur_node == nullptr) 
  {
    errs() << "Err: corrupted struct type tree for gv "
           << gv->getName().str() << "\n";
  }

  return cur_node;
}

/* get node's access tag according to its values */
/*
 * Note that forward tracing is always simpler than backward tracing and
 * this is why we start from struct element address variables to identify
 * 1) read, 2) write, and 3) call_arg tags. For return access 
 * status, we start from the call instruction (ret value) and trace 
 * forwards.
 * 
 * 根据节点的值获取节点的访问标记 
 * 
 * 注意到正向跟踪总是比反向跟踪更简单，所以我们从结构元素地址变量开始识别
 * 1) 读取、2) 写入和 3) call_arg 标记。
 * 对于返回访问状态，我们从调用指令（ret 值）开始正向跟踪。
 */

int drvana::DriverAnalyzerPass::analyzeGlobalVarExternalFuncAccessStatus
    (llvm::Module &M) 
{
  /* analyze func call arg status */
  for (auto gv : _global_vars) 
  {
    if (!_gv_tree_map[gv]) 
    {
      continue;
    }

    // DIType *gv_dt = dbgutils::getGlobalVarDIType(*gv);
    // errs() << "Analyzing (" 
    //        << dbgutils::getSourceLevelTypeName(*gv_dt)
    //        << ") func arg access ... \n";

    Tree *gv_tree = _gv_tree_map[gv];
    markGlobalVarFieldFuncCallArgTag(gv_tree->getRootNode());

    // errs() << "\n++++++++++++++++++++++++++++++++++++++++++++\n";
    
  }

  /* analyze func call ret status */
  for (Function &F : M) 
  {
    if (F.isDeclaration())
      continue;

    for (auto ii = inst_begin(F); ii != inst_end(F); ii++) 
    {
      if (CallInst *call_i = dyn_cast<CallInst>(&*ii)) 
      {
        Function *callee = call_i->getCalledFunction();
        if (callee == nullptr)
          continue;

        if(_PDG->hasFuncWrapper(*callee)) 
        {
          /* we only consider external func calls */
          continue;
        }

        /**
         * skip void ret funcs including 
         *  1) llvm dbg info declaration funcs 
         *  2) non-llvm void funcs like mutex_lock() and mutex_unlock()
         * 
         * 跳过以下 void ret funcs：
         * 1) LLVM 调试信息声明函数
         * 2) 非llvm void funcs，如 mutex_lock() 和 mutex_unlock()
         */
        if (callee->getReturnType()->isVoidTy()) 
        {
          continue;
        }

        markGlobalVarFieldFuncCallRetTag(call_i, callee);
      }
    }
  }

  return 0;
}

/** 
 * judge whether a treenode is used as func arg.
 * 判断一个树节点是否用于函数参数
*/
int drvana::DriverAnalyzerPass::markGlobalVarFieldFuncCallArgTag(TreeNode *tree_node) 
{
  if (tree_node == nullptr) 
  {
    return 0;
  }
  
  /* only conduct func arg state analysis on value nodes */
  /* 仅对值节点进行函数参数状态分析 */
  for (auto value : tree_node->getValues()) 
  {
    std::queue<Value *> users;

    /* create initial user set */
    for (auto user : value->users()) 
    {
      users.push(&*user);
    }

    /* Note that all users should be checked for all possible calls */
    while (!users.empty()) 
    {
      Value *v = users.front();
      users.pop();

      if (auto call_i = dyn_cast<CallInst>(v)) 
      {
        /* retrieve called func */
        Function *callee = call_i->getCalledFunction();
        if (callee == nullptr) 
        {
          errs() << "fail to retrieve callee.\n";
          continue;
        }

        if (_PDG->hasFuncWrapper(*callee)) 
        {
          /* skip internal funcs, only consider external funcs */
          continue;
        }

        /* retrieve arg idx */
        int arg_pos;
        for (int i = 0; i < call_i->getNumArgOperands(); i++) 
        {
          if (call_i->getArgOperand(i) == v)
          {
            arg_pos = i;
            break;
          }
        }

        /* attach func arg info to tree node */
        CallArgTag *arg_tag = new CallArgTag(call_i, callee, arg_pos);
        tree_node->addFuncArgTag(arg_tag);
        tree_node->addAccessTag(AccessTag::FUNC_ARG);
      }

      /* further analyze cast instruction */
      if (auto cast_i = dyn_cast<CastInst>(v)) 
      {
        for (auto cast_user : cast_i->users()) 
        {
          users.push(&*cast_user);
        }
      }
    }
  }

  /* further analyze child nodes */
  for (auto child_node : tree_node->getChildNodes()) 
  {
    markGlobalVarFieldFuncCallArgTag(child_node);
  }

  return 0;
}

/* 判断一个value类型是否是指向结构体的指针 */
static inline bool isValueOfStructType(Value *v) 
{
  bool is_struct = false;

  if (auto ptrType = dyn_cast<PointerType>(v->getType()))
  {
    if (isa<StructType>(ptrType->getElementType()))
    {
      is_struct = true;
    }   
  }
  
  return is_struct;
}

/** 
 * judge whether a function ret value can trace forwards to some global var.
 * 判断一个函数的return值是否可以追踪到全局变量
*/
int drvana::DriverAnalyzerPass::markGlobalVarFieldFuncCallRetTag(
    Value *ret_v,
    Function *func)
{
  /* identify sv fields assigned with func return value */
  /** 
   * Store inst should be sufficent since all following inst on gv
   * have to initiate from a load or gep inst.
  */
  std::set<llvm::StoreInst *> ret_v_store_set;
  for (auto user : ret_v->users()) 
  { 
    /* all users should be checked */
    if (isa<StoreInst>(user)) 
    { 
      /* direct store */
      ret_v_store_set.insert(dyn_cast<StoreInst>(user));
    } 
    else if (isa<CastInst>(user)) 
    { 
      /* handle bitcast inst */
      auto cast_i = dyn_cast<CastInst>(user);
      
      for (auto cast_user : cast_i->users()) 
      {
        if (isa<StoreInst>(cast_user)) 
        { 
          ret_v_store_set.insert(dyn_cast<StoreInst>(cast_user));
        }
      }
    } 
    else 
    {
      // errs() << "unknown case: ";
      // user->print(errs());
      // errs()<< "\n";
    }
  }

  for (auto store_i : ret_v_store_set) 
  {
    Value *store_ptr_oprand = store_i->getPointerOperand();

    if (auto cast_i = dyn_cast<CastInst>(store_ptr_oprand)) 
    {
      store_ptr_oprand = cast_i->getOperand(0);
    } 
    else if (auto const_exp = dyn_cast<ConstantExpr>(store_ptr_oprand)) 
    {
      /* oprand insts (no regs) exist as constant expressions */
      if (const_exp->getOpcode() == Instruction::BitCast) 
      {
        store_ptr_oprand = const_exp->getOperand(0);
      }
    }

    /* check whether ptr oprand relates to some vt-tree node */
    if (auto tree_node = _v_tn_reverse_map[store_ptr_oprand]) 
    {
      /**
       * store ptr oprand is ensured to be addr of some value, meaning that
       * its corresponding vt-tree node must have one and only one child node
      */
      if (tree_node->numOfChild() != 1) 
      {
        errs() << "Err: corrupted vt-tree state for func ret analysis.\n";
        return -1;
      }

      /* attach func ret info to tree node */
      TreeNode *child_node = tree_node->getChildNodes()[0];
      CallRetTag *ret_tag = new CallRetTag(ret_v, func, store_i);
      child_node->addFuncRetTag(ret_tag);
      child_node->addAccessTag(AccessTag::FUNC_RET);
    }
  }

  return 0;
}

int drvana::DriverAnalyzerPass::analyzeGlobalVarDataAccessStatus(Module &M)
{
  for (auto gv : _global_vars) 
  {
    if (!_gv_tree_map[gv]) 
    {
      continue;
    }

    // DIType *gv_dt = dbgutils::getGlobalVarDIType(*gv);
    // errs() << "Analyzing (" 
    //        << dbgutils::getSourceLevelTypeName(*gv_dt)
    //        << ") data access ... \n";

    Tree *gv_tree = _gv_tree_map[gv];

    markGlobalVarFieldDataReadTag(gv_tree->getRootNode());

    markGlobalVarFieldDataWriteTag(gv_tree->getRootNode());

    // errs() << "\n||||||||||||||||||||||||||||||||||||||||||\n";

  }

  return 0;
}

/**
 * For ptr values, this func attach a read tag to it if this ptr value is 
 * treated either as an obj ptr (non-arg user) or an array (gep).
 */
int drvana::DriverAnalyzerPass::markGlobalVarFieldDataReadTag(TreeNode *tree_node) 
{
  if (tree_node == nullptr) 
  {
    return 0;
  }

  TreeNode *parent_node = tree_node->getParentNode();

  /**
   * criteria:
   * 1) current node is loaded from parent (parent is a value node)
   *    Note that vt-tree construction algorithm ensures that child value 
   *    nodes of a parent value node is derived using a load inst.
   * 
   * 2) current node has any user that is not of type callinst
   * 3) exclude gep users on struct ptr, they are to fetch addr not read
  */
  if (parent_node && !(parent_node->getValues().empty())) 
  {
    std::set<drvana::CallArgTag *>& arg_tags = tree_node->getFuncArgTags();

    /* exclude type node (no values) */
    for (auto value : tree_node->getValues()) 
    {
      std::queue<Value *> users;
      /* create initial user set */
      for (auto user : value->users())       
      {
        users.push(&*user);
      }

      /* exclude value node w/o users */
      while (!users.empty()) 
      {
        Value *v = users.front();
        users.pop();

        bool is_arg = false;

        /* check whether user is used as func arg */
        for (auto arg_tag : arg_tags) 
        {
          if (arg_tag->getCallInst() == v) 
          {
            is_arg = true;
            break;
          }
        }

        /* current user NOT used as func call arg */
        if (!is_arg) 
        {
          /* exclude gep users on struct ptr */
          if (!isa<GetElementPtrInst>(v)) 
          {
            /* attach data read info to tree node */
            ReadTag *read_tag = new ReadTag(v);
            tree_node->addReadTag(read_tag);
            tree_node->addAccessTag(AccessTag::DATA_READ);
          }
        }

        /* further analyze cast instruction */
        if (auto cast_i = dyn_cast<CastInst>(v)) 
        {
          for (auto cast_user : cast_i->users()) 
          {
            users.push(&*cast_user);
          }
        }
      }
    }
  }

  /* further analyze child nodes */
  for (auto child_node : tree_node->getChildNodes()) 
  {
    markGlobalVarFieldDataReadTag(child_node);
  }

  return 0;
}

/**
 * For ptr values, this func attach a write tag to its child node if this ptr
 * value is used as ptr operand of a store inst.
 */
int drvana::DriverAnalyzerPass::markGlobalVarFieldDataWriteTag(TreeNode *tree_node) 
{
  if (tree_node == nullptr) 
  {
    return 0;
  }

  /**
   * criteria:
   * 1) current node is value node that has store users
   * 2) store inst on current node is not func ret
  */

  /**
   * store ptr oprand is ensured to be addr of some value, meaning that
   * its corresponding vt-tree node must have one and only one child node
  */
  if (tree_node->numOfChild() == 1) 
  {
    /* fetch child node to which value is stored to */
    TreeNode *child_node = tree_node->getChildNodes()[0];
    std::set<drvana::CallRetTag *>& ret_tags = child_node->getFuncRetTags();

    /* exclude type node (no values) */
    for (auto value : tree_node->getValues()) 
    {
      /* get all store users */
      std::set<llvm::StoreInst *> store_set;
      store_set.clear();

      for (auto user : value->users()) 
      { 
        /* all users should be checked */
        if (isa<StoreInst>(user)) 
        { 
          /* direct store */
          store_set.insert(dyn_cast<StoreInst>(user));
        } 
        else if (isa<CastInst>(user)) 
        { 
          /* handle bitcast inst */
          auto cast_i = dyn_cast<CastInst>(user);
          for (auto cast_user : cast_i->users()) 
          {
            if (isa<StoreInst>(cast_user))
            { 
              store_set.insert(dyn_cast<StoreInst>(cast_user));
            }
          }
        }
      }

      for (auto store_i : store_set) 
      {
        bool is_ret = false;
        
        /* check whether store_i is used to store func ret value */
        for (auto ret_tag : ret_tags) 
        {
          if (ret_tag->getStoreInst() == store_i) 
          {
            is_ret = true;
            break;
          }
        }

        /* current store NOT to store func call ret */
        if (!is_ret) 
        {
          /* attach data write info to child node */
          WriteTag *write_tag = new WriteTag(store_i);
          child_node->addWriteTag(write_tag);
          child_node->addAccessTag(AccessTag::DATA_WRITE);
        }
      }
    }
  }

  /* further analyze child nodes */
  for (auto child_node : tree_node->getChildNodes()) 
  {
    markGlobalVarFieldDataWriteTag(child_node);
  }

  return 0;
}

void drvana::DriverAnalyzerPass::printGlobalVarTypeTreeAccessStatus()
{
  for (auto gv : _global_vars) 
  {
    if (!_gv_tree_map[gv]) 
    {
      continue;
    }

    DIType *gv_dt = dbgutils::getGlobalVarDIType(*gv);
    
    errs() << "Print Global Variable {" 
           << dbgutils::getSourceLevelTypeName(*gv_dt) << "} {"
           << gv->getName().str() << "} access status:\n";

    Tree *gv_tree = _gv_tree_map[gv];
    printGlobalVarTypeTreeAccessStatusHelper(gv_tree->getRootNode());
    errs() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printGlobalVarTypeTreeAccessStatusHelper
    (TreeNode *tree_node)
{
  tree_node->printTreeNodeAccessInfo();

  /* further analyze child nodes */
  for (auto child_node : tree_node->getChildNodes()) 
  {
    printGlobalVarTypeTreeAccessStatusHelper(child_node);
  }
}

void drvana::DriverAnalyzerPass::analyzeGlobalAliases(Module &M) 
{
  errs() << "\n************** Analyze Global Variables Aliases **************\n";
  errs() << "--------------------------------------------------------------\n";

  // aliasesAnalysis(M);

  // andersonAnalysis(M);

  // // 遍历模块中的所有函数
  // for (Function &F : M) 
  // {
  //   if (F.getName() == "mmio_func1") 
  //   {
  //     analyzeFunctionAliases(F);
  //   }
  // }

}


// 分析函数中的指针别名
void drvana::DriverAnalyzerPass::analyzeFunctionAliases(Function &F) 
{
  // 使用SVF获取函数中的指针分析结果
  for (auto &I : instructions(F)) 
  {
    if (LoadInst *loadInst = dyn_cast<LoadInst>(&I)) 
    {
      Value *ptr = loadInst->getPointerOperand();
      analyzePointerAlias(ptr);
    } 
    
    else if (StoreInst *storeInst = dyn_cast<StoreInst>(&I)) 
    {
      Value *ptr = storeInst->getPointerOperand();
      analyzePointerAlias(ptr);
    }
  }
}

// 分析特定的指针别名
void drvana::DriverAnalyzerPass::analyzePointerAlias(Value *ptr) 
{
  if (!ptr) return;

  // 获取指针分析结果
  PTAWrapper &ptaw = PTAWrapper::getInstance();




}

void drvana::DriverAnalyzerPass::aliasesAnalysis(llvm::Module &M)
{
  // 遍历模块中的所有全局别名
  for (GlobalAlias &GA : M.aliases())
  {
    errs() << "Found alias: " << GA.getName() << "\n";

    // 获取别名指向的对象（aliasee）
    if (llvm::Constant *aliasee = dyn_cast<GlobalObject>(GA.getAliasee()))
    {
      // 检查是否是全局变量
      if (const GlobalVariable *GV = dyn_cast<GlobalVariable>(aliasee))
        errs() << "  Alias points to global variable: " << GV->getName() << "\n\n";
      // 检查是否是函数
      else if (const Function *F = dyn_cast<Function>(aliasee))
        errs() << "  Alias points to function: " << F->getName() << "\n\n";
      else
        errs() << "  Alias points to an unknown global object.\n";
    }
    else
      errs() << "  Could not resolve aliasee for alias: " << GA.getName() << "\n\n";
  }
}

void drvana::DriverAnalyzerPass::andersonAnalysis(llvm::Module &M)
{
  // 创建Andersen指针分析对象
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
  {
    ptaw.setupPTA(M);
  }
  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();

  // 遍历模块中的全局变量
  for (auto &global : M.globals())
  {
    if (global.isConstant())
      continue;

    if (!global.hasName())
      continue;

    errs() << "Global variable: " << global.getName() << "\n";

    // 获取全局变量的 ander 指针信息并进行别名分析
    NodeID node = ander->getPAG()->getValueNode(&global);
    errs() << "NodeID: " << node << "\n";

    // 通过 PAG 获取该 NodeID 的更多信息
    PAGNode *pagNode = ander->getPAG()->getGNode(node);
    if (pagNode)
    {
      ICFGPrinter icfgPrinter;
      std::string node_type = icfgPrinter.getPAGNodeKindValue(pagNode->getNodeKind());
      errs() << "PAG Node Type: " << node_type << "\n";
      errs() << "PAG Node Value: ";
      if (pagNode->hasValue())
      {
        if (const Value *v = pagNode->getValue())
          errs() << *v << "\n"; // 打印节点关联的LLVM IR值
      }
      else
        errs() << "No associated LLVM value\n";
    }

    // 获取全局变量的指向集 points-to set
    const PointsTo &pts = ander->getPts(node);

    // 输出 Points-to 集合大小和节点编号
    errs() << "Points-to set size: " << pts.count() << "\n";
    for (PointsTo::iterator it = pts.begin(), eit = pts.end(); it != eit; ++it)
    {
      // 打印每个指向节点的信息
      errs() << "Points-to NodeID: " << *it << "\n";
      PAGNode *ptsNode = ander->getPAG()->getGNode(*it);
      if (ptsNode)
      {
        ICFGPrinter icfgPrinter;
        std::string pt_node_type = icfgPrinter.getPAGNodeKindValue(ptsNode->getNodeKind());
        errs() << "Points-to PAG Node Type: " << pt_node_type << "\n";
        if (ptsNode->hasValue())
        {
          if (const Value *v = ptsNode->getValue())
            errs() << "Points-to PAG Node Value: " << *v << "\n";
        }
        else
          errs() << "No associated LLVM value\n";
      }

      // 进一步检查该 Points-to 节点是否与其他全局变量指向同一位置（别名分析）
      for (auto &otherGlobal : M.globals())
      {
        if (&global != &otherGlobal && otherGlobal.hasName())
        {
          NodeID otherNode = ander->getPAG()->getValueNode(&otherGlobal);
          const PointsTo &otherPts = ander->getPts(otherNode);

          // 检查当前指向的节点是否也在其他全局变量的Points-to集合中
          if (otherPts.test(*it))
          {
            errs() << "Alias detected between "
                   << global.getName() << " and "
                   << otherGlobal.getName() << "\n";
          }
        }
      }
      errs() << "\n";
    }
  }
}

/* -------------------------- Fuction identify ---------------------------- */

/**
 * The 1st irq registration interface: "include/linux/interrupt.h".
 * The 2nd is through struct irqaction declared in "include/linux/interrupt.h"
 * but mostly used in "include/linux/irq.h".
*/
static std::set<std::string> irq_reg_funcs = {
  "request_threaded_irq",
  "request_any_context_irq",
  "__request_percpu_irq",
  "devm_request_threaded_irq",
  "devm_request_any_context_irq",
};

void drvana::DriverAnalyzerPass::identifyIRQHandlers(llvm::Module &M) 
{
  /* Case 1: identify funcs passed to irq registration interface */
  for (auto f : _init_config_funcs) 
  {
    for (BasicBlock &BB : *f) 
    {
      for (Instruction &I : BB) 
      {
        if (CallInst *call_i = dyn_cast<CallInst>(&I)) 
        {
          Function *callee = call_i->getCalledFunction();
          if (callee == nullptr)
            continue;
          
          auto callee_name = callee->getName().str();
          
          /* skip no irq reg funcs */
          if (irq_reg_funcs.find(callee_name) == irq_reg_funcs.end()) 
            continue;
          
          // errs() << "Handling callee " << callee_name << "() ...\n";

          /* scanning args */
          for (unsigned i = 0; i < call_i->getNumArgOperands(); i++) 
          {
            Value *arg = call_i->getArgOperand(i);
            Type *arg_type = arg->getType();
            Function *irq_handler = nullptr;

            /* locate first function ptr arg */
            /*
             * This is quite heuristic since all reg funcs' first func ptr 
             * satisfies this condition.
             */
            if (PointerType *ptr_type = dyn_cast<PointerType>(arg_type)) 
            {
              Type *t = ptr_type->getElementType();

              if (isa<FunctionType>(t)) 
              {
                if (isa<Function>(arg)) 
                {
                  /* directly retrieve passed func */
                  irq_handler = dyn_cast<Function>(arg);
                } 
                else if (auto load_i = dyn_cast<LoadInst>(arg)) 
                {
                  /*
                   * handle inline cases with -O0
                   * (specific assignment using regs w/o optimization) 
                   */
                  Value *reg = load_i->getPointerOperand();
                  
                  /* This should work just fine considering llvm ssa. */
                  for (User *u : reg->users()) 
                  {
                    if (auto store_i = dyn_cast<StoreInst>(u)) 
                    {                    
                      Value *v = store_i->getValueOperand();
                      if (auto *ce = dyn_cast<ConstantExpr>(v)) 
                      {
                        if (ce->isCast())
                          irq_handler = dyn_cast<Function>(ce->getOperand(0));
                      } 
                      else 
                      {
                        irq_handler = dyn_cast<Function>(v);
                      }
                    }
                  }
                }
              }

              if (irq_handler) 
              {
                errs() << "irq handler: " << irq_handler->getName().str() << "().\n";
                
                /* mark func as irq handler */
                markFunction(_irq_handlers, irq_handler, drvana::FuncType::IRQ_HANDLER);
                
                /* only first arg of func ptr type */
                break; 
              }
            }
          }
        }
      }
    }
  }

  /* Case 2: identify funcs assigned to struct irqaction.handler */
  // errs() << "------------------------------------------\n";
  identifyFuncPtr(M, "irqaction", "handler", 
                  _irq_handlers, drvana::FuncType::IRQ_HANDLER);

  identifyRecursiveTypeFuncs(_irq_handlers, drvana::FuncType::IRQ_HANDLER);
}

static std::set<std::string> vfs_ops_struct_names = {
  "file_operations",
  "net_device_ops",
  "block_device_operations",
  "device_attribute",
  "dev_pm_ops",
};

void drvana::DriverAnalyzerPass::identifyVFSFuncs(llvm::Module &M) 
{
  // errs() << "------------------------------------------\n";

  for (auto struct_name : vfs_ops_struct_names) 
  {
    identifyFuncPtr(M, struct_name, "", 
                    _vfs_funcs, drvana::FuncType::VFS);
  }

  identifyRecursiveTypeFuncs(_vfs_funcs, drvana::FuncType::VFS);
}

static std::set<std::string> bus_io_funcs = {
  "i2c_smbus_write_byte_data",
  "i2c_smbus_read_byte_data",
};

void drvana::DriverAnalyzerPass::identifyIOFuncs(llvm::Module &M) 
{
  errs() << "------------------------------------------\n";
  identifyMMIOStateVars();

  for (Function &F : M) 
  {
    /* skip init & config funcs */
    if (_init_config_funcs.find(&F) != _init_config_funcs.end()) 
      continue;

    if (!_PDG->hasFuncWrapper(F))
      continue;

    // errs() << "checking " << F.getName().str() << "() ...\n";

    auto *fw = _PDG->getFuncWrapper(F);
    bool found = false;

    /* Case 1: identify funcs using bus io */
    for (auto call_i : fw->getCallInsts()) 
    {
      Function *callee = call_i->getCalledFunction();
      if (callee == nullptr)
        continue;

      auto callee_name = callee->getName().str();
      
      /* skip no irq reg funcs */
      if (bus_io_funcs.find(callee_name) != bus_io_funcs.end()) 
      {
        markFunction(_io_funcs, &F, drvana::FuncType::IO);
        found = true;
        break;
      }
    }

    if (found)
      continue;

    /* Case 2: identify funcs using mmio */
    for (auto load_i : fw->getLoadInsts()) 
    {
      if (auto gep = dyn_cast<GetElementPtrInst>(load_i->getPointerOperand())) 
      {
        if (auto gv = dyn_cast<GlobalVariable>(gep->getPointerOperand())) 
        {
          for (auto mmio_sv : _mmio_sv) 
          {
            if (mmio_sv->gv == gv && mmio_sv->matchIndiceList(gep)) 
            {
              Value *user = dyn_cast<Value>(*(gep->user_begin()));
              if (user == nullptr) 
              {
                errs() << "User to Value cast fails.\n";
                continue;
              }

              int offset = 0; /* offset from mmio base va */

              while (!(isa<StoreInst>(user) || isa<LoadInst>(user))) 
              {
                if (auto gep_i = dyn_cast<GetElementPtrInst>(user)) 
                {
                  offset = pdgutils::getGEPAccessFieldOffset(*gep_i);
                }

                user = dyn_cast<Value>(*(user->user_begin()));
                if (user == nullptr) 
                {
                  errs() << "User to Value cast fails.\n";
                  break;
                }
              }

              if (offset < mmio_sv->mapping_length) 
              {
                markFunction(_io_funcs, &F, drvana::FuncType::IO);
                found = true;
                break;
              }
            }
          }
          if (found)
            break;
        }
      }
    }
  }

  /* no need to identify io func callees */
}

void drvana::DriverAnalyzerPass::identifyUtilityFuncs(llvm::Module &M) 
{
  for (Function &F : M) 
  {
    if (!_PDG->hasFuncWrapper(F))
      continue;
    
    auto *fw = _PDG->getFuncWrapper(F);

    if (fw->getFuncType().empty())
    {
      markFunction(_utility_funcs, &F, drvana::FuncType::UTILITY);
    }
  }

  /* no need to identify io func callees since all remaining func are included. */
}

void drvana::DriverAnalyzerPass::printInitFuncs(void) 
{
  errs() << "Init & Config Functions: \n";
  for (auto f : _init_config_funcs) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printExitFuncs(void) 
{
  errs() << "Exit Functions: \n";
  for (auto f : _exit_funcs) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printVFSFuncs(void) 
{
  errs() << "VFS Functions: \n";
  for (auto f : _vfs_funcs) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printIOFuncs(void) 
{
  errs() << "IO Functions: \n";
  for (auto f : _io_funcs) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printIRQHandlers(void) 
{
  errs() << "IRQ Handlers: \n";
  for (auto f : _irq_handlers) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printUtilityFuncs(void) 
{
  errs() << "Utility Functions: \n";
  for (auto f : _utility_funcs) 
  {
    errs() << "  " << f->getName().str() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printFuncs(void) 
{
  errs() << "------------------------------------------\n";
  printInitFuncs();
  errs() << "------------------------------------------\n";
  printExitFuncs();
  errs() << "------------------------------------------\n";
  printIRQHandlers();
  errs() << "------------------------------------------\n";
  printVFSFuncs();
  errs() << "------------------------------------------\n";
  printIOFuncs();
  errs() << "------------------------------------------\n";
  printUtilityFuncs();
}

void drvana::DriverAnalyzerPass::markFunction(std::set<Function *> &set, 
                                              Function *f, 
                                              drvana::FuncType t) 
{
  if (auto *fw = _PDG->getFuncWrapper(*f)) 
  {
    errs() << "Found func warpper for probe func: " 
           << f->getName().str() << "()\n";

    fw->addFuncType(t);
    set.insert(f);
  } 

  else 
    errs() << "No func warpper for exit func: " << f->getName().str() << "\n";
}

/**
 * Iterate through all global vars of M and try to find any function ptrs 
 * with each name matching func_name while belonging to struch named
 * struct_name.
 * 
 * 遍历模块中所有全局变量，找到匹配函数名func_name且属于结构体struct_name的函数指针
 * 
 * @param M           : module in hand
 * @param struct_name : name of specified struct type (optional)
 * @param func_name   : name of specified function (optional)
 * @param set         : function set to hold identified funcs
 * @param func_type   : func type marker for identified funcs
 * 
 * |---------------|-------------|---------------------------------------------|
 * |  struct_name  |  func_name  |                  Description                |
 * |---------------|-------------|---------------------------------------------|
 * |       0       |      0      | any func ptr                                |
 * |       0       |      1      | func ptr with name func_name                |
 * |       1       |      0      | func ptr inside struct struct_name          |
 * |       1       |      1      | func ptr inside struct_name with func_name  |
 * |---------------|-------------|---------------------------------------------|
*/
int drvana::DriverAnalyzerPass::identifyFuncPtr(
    llvm::Module &M,
    const std::string &struct_name,
    const std::string &func_name,
    std::set<llvm::Function *> &set,
    drvana::FuncType func_type)
{
  for (auto &global_var : M.getGlobalList()) 
  {
    // if (global_var.isConstant()) 
    //   continue;
    if (!global_var.hasInitializer()) // 跳过没有定义的全局变量
      continue;
    
    DIType *gv_di_type = dbgutils::getGlobalVarDIType(global_var);
    if (gv_di_type == nullptr)
      continue;

    errs() << "-----------------------------------\n";
    errs() << dbgutils::getSourceLevelTypeName(*gv_di_type, false) << " "
           << global_var.getName().str() << "\n";

    Constant *init;
    DIType *final_di_type;
    DIType *dt;
    Type *type, *t = global_var.getType();

    /**
     * Note that global variables in LLVM are always pointers to their 
     * actual data (dso_local global). This allows for better memory 
     * management and optimization by the LLVM backend.
     * 
     * LLVM 中的全局变量都是指针形式的（IR 中的dso_local）
    */
    if (auto ptr_type = dyn_cast<PointerType>(t)) 
    {
      Type *ele_type = ptr_type->getPointerElementType(); // 获取全局变量指针

      if (!ele_type->isStructTy()) 
      {
        errs() << "skip none struct type.\n"; // 跳过非结构体指针
        continue;
      }
      
      // 跳过非结构体且非常量的 gv
      if (!dbgutils::isStructType(*gv_di_type)) 
      {
        if (!dbgutils::isConstantType(*gv_di_type)) 
        {
          continue;
        }
      }

      type = ele_type;
    }

    /* directly get global var object */
    init = global_var.getInitializer(); // 全局变量的初始化值

    /* get global var di type */
    dt = dbgutils::stripMemberTag(*gv_di_type);
    dt = dbgutils::stripAttributes(*dt);
    final_di_type = dt; // 获取剥离成员标签和派生类型的最终调试信息类型

    /* get obj type */
    if (auto t = dyn_cast<StructType>(type)) 
    {
      // errs() << t->getName().str() << "\n";
      identifyFuncPtrHelper(struct_name, func_name, set, func_type,
                            init, final_di_type, t, 1);
    }
    else
      errs() << "cast fails.\n";
  }

  return 0;
}

// 判断给定常量是否为零值或指针是否指向空值（是否应该命名为zero？）
static bool isNullInitializer(Constant *C) 
{
  if (isa<ConstantAggregateZero>(C)) 
  {
    // e.g. int arr[10] = {0};
    return true;
  } 
  else if (isa<ConstantPointerNull>(C)) 
  {
    // e.g. int *ptr = nullptr;
    return true;
  } 
  else if (ConstantInt *CI = dyn_cast<ConstantInt>(C)) 
  {    
    // int x = 0;
    return CI->isZero();
  } 
  else if (ConstantFP *CFP = dyn_cast<ConstantFP>(C)) 
  {
    // float x = 0.0f;
    return CFP->isZero();
  } 
  else if (ConstantArray *CA = dyn_cast<ConstantArray>(C)) 
  {
    for (unsigned i = 0; i < CA->getNumOperands(); ++i) 
    {
      if (!isNullInitializer(CA->getOperand(i))) 
      {
        // int arr[3] = {0, 0, 0};
        return false;
      }
    }
    return true;
  } 
  else if (ConstantStruct *CS = dyn_cast<ConstantStruct>(C)) 
  {
    for (unsigned i = 0; i < CS->getNumOperands(); ++i) 
    {
      if (!isNullInitializer(CS->getOperand(i))) 
      {
        /**
         * struct S {
            int a;
            float b;
          } s = {0, 0.0};
         */
        return false;
      }
    }
    return true;
  }
  return false;
}

bool isPaddingArray(ConstantArray *array) 
{
  // Check if the array element type is i8
  if (array->getType()->getElementType()->isIntegerTy(8)) 
  {
    // Check if the array is undefined (undef)
    if (isa<UndefValue>(array->getOperand(0))) 
    {
      // 未定义的、元素类型为8字节整型的数组被认为是 padding 数组
      return true;
    }
  }
  return false;
}

/**
 * Handle global vars of struct type, iterate through its fields and nested
 * structs to identify any assigned function ptr value with @func_name.
 * 
 * 递归遍历全局变量中的结构体及其嵌套结构体字段，查找指定名称的函数指针
 * 
 * @param struct_name : name of specified struct type, can be null (optional)
 * @param func_name   : name of specified function (optional)
 * @param set         : function set to hold identified funcs
*/
int drvana::DriverAnalyzerPass::identifyFuncPtrHelper(
    const std::string &struct_name,
    const std::string &func_name,
    std::set<llvm::Function *> &set,
    drvana::FuncType func_type,
    llvm::Constant *struct_init, 
    llvm::DIType *struct_di_type, 
    llvm::StructType *struct_type,
    unsigned depth)
{
  int ret;
  errs() << "Depth: " << depth << "\n";
  errs() << "Handling " << dbgutils::getSourceLevelTypeName(*struct_di_type, false) << "\n";

  // 检查递归条件
  if (depth >= ProbeSearchDepth 
      || struct_di_type == nullptr 
      || struct_init == nullptr) 
    return 0;

  // 检查结构体初始化是否为空值（指针全为空值）
  if (isNullInitializer(struct_init)) 
  {
    errs() << dbgutils::getSourceLevelVariableName(*struct_di_type) 
           << " has null initilizer, skip.\n";
    return 0;
  }

  // 检查是否是复合类型（结构体类型）
  auto *compType = dyn_cast<DICompositeType>(struct_di_type);
  if (!compType) 
  {
    errs() << "DIType is not a DICompositeType.\n";
    return -1;
  }

  const auto &typeArrRef = compType->getElements(); // 结构体成员数组
  int total_padding_num = 0;
  int cur_padding_num = 0;

  if (struct_type->getNumElements() != typeArrRef.size()) 
  {
    /* we need to handle compiler added internal paddings */
    // 处理编译器增加的内部填充字段
    if (struct_type->getNumElements() < typeArrRef.size()) 
    {
      errs() << "Err: Type num less than DIType num.\n";
      errs() << "inconsistent struct_type(" << struct_type->getNumElements()
             << ") and struct_di_type(" << typeArrRef.size() << ") "
             << dbgutils::getSourceLevelTypeName(*struct_di_type, false)
             << "\n";
      return -1;
    }

    // 结构体的元素数量包括实际成员数量和填充字段数量
    total_padding_num = struct_type->getNumElements() - typeArrRef.size();
  }

  errs() << "Handling struct elements total num: " << typeArrRef.size() << "\n";

  for (unsigned i = 0; i < typeArrRef.size(); i++) 
  {
    /* skip padding array */
    auto tmp_init = struct_init->getAggregateElement(i + cur_padding_num);

    if (isa<UndefValue>(tmp_init)) 
    {
      // errs() << "array i: " << i << "\n";
      // errs() << "padding array i: " << i + cur_padding_num << "\n";

      cur_padding_num++; /* one padding identified */

      /**
       * Note that since we take typeArrRef.size() as the loop time,
       * the final padding array, if any, will always be skipped.
      */

      if (cur_padding_num > total_padding_num) 
      {
        errs() << "Err: cur_padding_num(" << cur_padding_num << ") "
               << "more than total_padding_num(" << total_padding_num << ")\n";
        return -1;
      }
    }

    // errs() << "cur i: " << i + cur_padding_num << "\n";

    auto ele_init = struct_init->getAggregateElement(i + cur_padding_num);
    auto ele_type = struct_type->getElementType(i + cur_padding_num);

    if (auto ele_di_type = dyn_cast<DIType>(typeArrRef[i])) 
    {
      auto ele_di_type_name 
            = dbgutils::getSourceLevelVariableName(*ele_di_type);
      auto struct_di_type_name
            = dbgutils::getSourceLevelTypeName(*struct_di_type, true);

      // 检查元素的初始化值是否为零值或指针为空值
      if (isNullInitializer(ele_init)) 
      {
        errs() << "(" << ele_di_type_name << ")" << " has null initilizer, skip.\n";
        continue;
      }

      errs() << "Handling element[" << i + cur_padding_num << "]: " 
             << dbgutils::getSourceLevelTypeName(*ele_di_type, false) << " "
             << dbgutils::getSourceLevelVariableName(*ele_di_type) << "\n";

      /* handle function ptr and identify specified func */
      // 处理函数指针识别指定函数
      if (dbgutils::isFuncPointerType(*ele_di_type)) 
      {
        bool isStructNameMatch = !struct_name.empty() && struct_di_type_name == struct_name;
        bool isFuncNameMatch = !func_name.empty() && ele_di_type_name == func_name;

        if ((struct_name.empty() && func_name.empty()) ||
            (isStructNameMatch && func_name.empty()) ||
            (struct_name.empty() && isFuncNameMatch) ||
            (isStructNameMatch && isFuncNameMatch)) 
        {
          Function *f;

          if (auto *FnPtr = dyn_cast<ConstantExpr>(ele_init)) 
          {
            if (FnPtr->isCast() && isa<Function>(FnPtr->getOperand(0))) 
            {
              f = cast<Function>(FnPtr->getOperand(0));
              errs() << "." << func_name << "(): " << f->getName().str() << "\n";
            }
          } 

          else if (f = dyn_cast<llvm::Function>(ele_init)) 
          {
            errs() << "." << func_name << "(): " << f->getName().str() << "\n";
          }

          markFunction(set, f, func_type);
        }
      }

      /* handle nested struct field recursively */
      // 处理嵌套结构体（使用递归）
      if (ele_type->isStructTy()) 
      {
        errs() << ele_di_type_name << " is a struct.\n";

        // if (auto comp_dt = dyn_cast<DICompositeType>(ele_di_type)) 
        // {
        //   errs() << ele_di_type_name << " is of DICompositeType.\n";
        // } 
        // else if (auto deri_dt = dyn_cast<DIDerivedType>(ele_di_type)) 
        // {
        //   errs() << ele_di_type_name << " is of DIDerivedType.\n";
        // }

        // 获取最底层的类型（递归移除派生类型，直到找到最基础的类型）
        auto lowest_di_type = dbgutils::getLowestDIType(*ele_di_type);

        if (auto t = dyn_cast<StructType>(ele_type)) 
        {
          ret = identifyFuncPtrHelper(struct_name, func_name, set, func_type,
                                      ele_init, lowest_di_type, t, depth + 1);
        } 
        else 
        {
          errs() << "cast fails.\n";
          return -1;
        }
      }

      /* handle nested struct ptr field */
      /**
       * As for this case, we actually need to do nothing about it. We assume
       * that all .probe() functions should be explicitly assigned to some sv
       * fields during compilation time. For struct ops that has ops.probe(),
       * if there is another struct sv that has a (struct ops *) field, then 
       * there should be a global var, being part of sv, of type struct ops 
       * that is covered by the two logics above.
       * 
       * 对于这种情况，我们实际上不需要做任何事情。我们假设所有 .probe() 函数都应该在编译
       * 时显式分配给某些 sv 字段。对于具有 ops.probe() 的 struct ops，如果有另一个 
       * struct sv 具有 (struct ops *) 字段，那么应该有一个全局变量，作为 sv 的一部分，
       * 类型为 struct ops，上述两种逻辑涵盖了该变量。
      */

      /**
       * Warning: Corner Case
       * There would be a corner case where .probe() function gets assigned
       * in init() function. However, such cases would be rare and we will
       * handle it when encountered.
       * 
       * 警告：极端情况
       * 可能存在极端情况，即 .probe() 函数在 init() 函数中被赋值。但是，这种情况很少见，
       * 我们会在遇到时进行处理。
      */
    }
  }

  return ret;
}


// 识别递归类型函数
int drvana::DriverAnalyzerPass::identifyRecursiveTypeFuncs (
    std::set<Function *> &set,
    drvana::FuncType t) 
{
  if (set.empty())
    return 0;

  std::set<llvm::Function *> checked_funcs = set;
  std::queue<llvm::Function *> func_queue;

  for (auto f : set) 
  {
    checked_funcs.insert(f);
    func_queue.push(f);
  }

  while (!func_queue.empty()) 
  {
    Function *func = func_queue.front();
    func_queue.pop();

    errs() << "analyzing " << func->getName().str() << "() callees.\n";

    /* get all callee from PDG */
    if (!_PDG->hasFuncWrapper(*func)) 
    {
      errs() << "PDG Node does not exist for " << func->getName().str() << "\n";
      return -1;
    }

    /* Each Function in set has a corresponding FuncWrapper */
    FunctionWrapper *func_wrapper = _PDG->getFuncWrapper(*func);

    /* iterate through all call instructions */
    for (auto call_i : func_wrapper->getCallInsts()) 
    {

      /**
       * Since we only have driver code (Ksplit merges driver code together 
       * with Linux kernel), only invocations on driver internal funcs
       * has corresponding CallWrapper and we don't concern with external
       * Linux kernel functions.
       * 
       * 我们只考虑对驱动程序内部函数的调用，不考虑外部linux内核函数
      */

      CallWrapper *call_wrapper = _PDG->getCallWrapper(*call_i);
      if (call_wrapper != nullptr) 
      {
        Function *f = call_wrapper->getCalledFunc();

        if (f != nullptr) 
        {
          errs() << "checking " << f->getName().str() << "\n";

          /* skip checked ones */
          if (checked_funcs.find(f) != checked_funcs.end())
            continue;
          
          /* add callee into final/checked set and push it into work_queue */
          checked_funcs.insert(f);
          func_queue.push(f);
          markFunction(set, f, t);

          errs() << "init callee: " << f->getName().str() << "()\n";
        }

        else 
        {
          errs() << "invalid Function node.\n";
          continue;
        }
      }
    }
  }

  return 0;
}

/* <mmio mapping func, mapping length param position (0-based)> */
static std::map<std::string, int> mmio_map_funcs = {
  {"devm_ioremap", 2},
};

int drvana::DriverAnalyzerPass::identifyMMIOStateVars() 
{
  for (auto f : _init_config_funcs) 
  {
    for (BasicBlock &BB : *f) 
    {
      for (Instruction &I : BB) 
      {
        if (CallInst *call_i = dyn_cast<CallInst>(&I)) 
        {
          Function *callee = call_i->getCalledFunction();
          if (callee == nullptr)
            continue;
          
          auto callee_name = callee->getName().str();
          bool found = false;
          int length_idx;
          int mapping_length;

          for (auto i : mmio_map_funcs) 
          {
            if (i.first == callee_name) 
            {
              found = true;
              length_idx = i.second;
            }
          }

          if (!found) /* skip no mmio mapping funcs */
            continue;
          
          // errs() << "Handling callee " << callee_name << "() ...\n";

          Value *ret_v = call_i;

          /* retrieve mmio length */
          if (length_idx >= call_i->getNumArgOperands()) 
          {
            errs() << "Err: length idx exceeds mmio func param num.\n";
            return -1;
          }

          Value *arg = call_i->getArgOperand(length_idx);
          Type *arg_type = arg->getType();

          if (arg_type->isIntegerTy()) 
          {
            mapping_length = dyn_cast<ConstantInt>(arg)->getValue().getZExtValue();
          } 
          else 
          {
            errs() << "Err: mapping length none int type.\n";
            return -1;
          }

          /* identify sv fields assigned with mmio va */
          std::set<llvm::StoreInst *> mmio_store_set;

          for (auto user : ret_v->users())          
          { 
            /* all users should be checked */
            if (isa<StoreInst>(user)) 
            { 
              /* direct store */
              mmio_store_set.insert(dyn_cast<StoreInst>(user));
            } 
            else if (isa<CastInst>(user)) 
            { 
              /* handle bitcast inst */
              auto cast_i = dyn_cast<CastInst>(user);
              for (auto cast_user : cast_i->users()) 
              {
                if (isa<StoreInst>(cast_user)) 
                { 
                  mmio_store_set.insert(dyn_cast<StoreInst>(cast_user));
                }
              }
            } 
            else 
            {
              errs() << "unknown case: " << user << "\n";
            }
          }

          for (auto store_i : mmio_store_set) 
          {
            if (auto gep = dyn_cast<GetElementPtrInst>
                              (store_i->getPointerOperand())) 
            {
              /**
               * In LLVM IR, structures are treated as arrays of their fields, 
               * so i32 4 means the fifth field within the structure regs.
              */
              if (auto gv = dyn_cast<GlobalVariable>(gep->getPointerOperand())) 
              {
                auto mmio_sv = new MMIOStateVariable(gv, mapping_length);

                for (auto idx = gep->idx_begin(); idx != gep->idx_end(); idx++) 
                {
                  if (auto i = dyn_cast<ConstantInt>(*idx)){
                    mmio_sv->addIndice(i->getValue().getZExtValue());
                  } 
                  else 
                  {
                    errs() << "cast fails for gep indice.\n";
                  }
                }

                // mmio_sv->print();
                _mmio_sv.insert(mmio_sv);
              }
            }
          }
        }
      }
    }
  }

  return 0;
}

static RegisterPass<drvana::DriverAnalyzerPass>
    PDG("drvana", "Driver Analyzer Pass", false, true);