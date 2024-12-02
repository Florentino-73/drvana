#include <llvm/IR/Module.h>
#include "DriverAnalyzerPass.hh"
#include "DriverAnalyzerEnums.hh"
#include "FunctionWrapper.hh"
#include "DataAccessState.hh"
#include "LLVMEssentials.hh"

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
  
  // 全局变量别名分析
  analyzeGlobalAliases(M);

  // 构建并打印全局变量 Access Status
  // analyzeGlobalVarExternalFuncAccessStatus(M);
  // analyzeGlobalVarDataAccessStatus(M);
  // printGlobalVarTypeTreeAccessStatus();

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

/**
 * @brief Identifies and prints information about non-constant global variables in the given LLVM module.
 *
 * This function iterates through all global variables in the provided LLVM module and identifies those
 * that are not constant. For each identified global variable, it prints the following information:
 * 1. Source-level type name and variable name.
 * 2. Whether the variable is initialized.
 * 3. Whether the variable is of struct type.
 *
 * Additionally, it inserts the identified global variables into the `_global_vars` set for further analysis.
 *
 * @param M The LLVM module to analyze.
 */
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
    // errs() << "Global Variable Name: " << global_var_name << "\n";
    DIType *global_var_di_type = dbgutils::getGlobalVarDIType(global_var);

    if (global_var_di_type == nullptr)
      continue;
    
    auto global_var_di_type_name = 
       dbgutils::getSourceLevelTypeName(*global_var_di_type, false);
    // errs() << "Global Variable Source Level Type Name: " << global_var_di_type_name << "\n";
    
    /**
     * Note that there might be multiple global var definitions of the same
     * global var type, such as IMX IPU driver.
     */
    _global_vars.insert(&global_var);

    /** 
     * 打印全局变量信息：
     * 1）结构体名称+变量名称
     * 2）是否初始化
     * 3）是否是结构体类型
     * 4）在指令中的调用情况
     */
    
    errs() << global_var_di_type_name << " " << global_var_name
           << (has_initializer ? " (initialized)" : " (uninitialized)")
           << (is_struct_type ? " (struct)" : " (non-struct)") << "\n\n";

    for (auto user : global_var.users()) 
    {
      user->print(errs());
      errs() << "\n";
    }
    errs() << "--------------------------------------------\n";
  }   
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
 * Note that expand node funcs also take care of value update propagation.
 * 
 * 在 drvana 中，我们为所有非常量全局变量构建树，包括 int 等常规类型的变量。
 * 对于不同类型的 gv，我们相应地选择不同的树构建策略，如下所示。
 * 
 * 在 llvm 中，值被视为其类型的 ptr。因此，我们用值类型树表示每个 gv，每个节点记录其值信息以及类型信息。
 * 如果树节点具有类型信息，则它是类型节点，否则它是值节点（主要用于结构类型展开）。
 * 对于值节点（无类型信息），它是其子节点类型的 ptr。
 
 * 最终树的所有叶节点都应为类型节点。
 * 扩展节点函数还负责值更新传播。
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

    gv_di_type = dbgutils::stripAttributes(*gv_di_type);

    /* value-type tree starting point */
    /*
      以该全局变量为根节点建树，包括三个步骤：
      1.创建并设置根节点
      2.将全局变量的值与根节点绑定，更新映射
      3.将复杂类型的成员展开，递归构造子节点
     */
    Tree *gv_dt_tree = new Tree(*gv); /* gv as base value */
    TreeNode *root_node = new TreeNode(nullptr, 0, nullptr, gv_dt_tree, 
                                      GraphNodeType::GLOBAL_TYPE);
    
    gv_dt_tree->setRootNode(*root_node);
    addValueToTreeNode(root_node, gv);
    expandNode(root_node, gv_di_type);

    /* maintain tree info */
    gv_dt_tree->markTreeAsGlobalVariableTree();
    _gv_tree_map.insert(std::make_pair(gv, gv_dt_tree));

    // Debug输出：打印每个节点的信息
    errs() << "-----------------------------------\n";
    errs() << "Global variable: " << gv->getName().str() << "\n";
    printNodeInfo(root_node);

    // 比较节点两两之间的 point-to set 是否有交集
    // comparePointToSets(root_node, M);

  }

  // errs() << "-----------------------------------\n";

  return 0;
}

void drvana::DriverAnalyzerPass::printNodeInfo(TreeNode *node) 
{
  if (!node) return;

  std::queue<TreeNode *> node_queue;
  node_queue.push(node);

  while (!node_queue.empty()) 
  {
    TreeNode *node = node_queue.front();
    node_queue.pop();

    node->dump();

    errs() << "Printing Point-to Info for ";
    DIType* dt = node->getDIType();
    if (dt == nullptr) 
    {
      errs() << "null type node.\n";
      continue;
    }

    auto struct_name = dbgutils::getSourceLevelTypeName(*dt);
    auto var_name = dbgutils::getSourceLevelVariableName(*dt);
    errs() << "[" << struct_name << "] [" << var_name << "]\n";

    errs() << "Node at depth " << node->getDepth() << ": ";
    errs() << "Is root: " << (node->isRootNode() ? "Yes" : "No") << ", ";
    errs() << "Has " << node->numOfChild() << " children.\n";

    errs() << "Values: ";
    for (auto val : node->getValues()) 
    {
      if (auto inst = dyn_cast<llvm::Instruction>(val)) 
      {
        errs() << inst->getOpcodeName() << " ";
      } 
      else if (auto gv = dyn_cast<llvm::GlobalVariable>(val)) 
      {
        errs() << gv->getName().str() << " ";
      }

      printPointToInfo(val, *_module);
    
    }
    errs() << "\n";

    if (node->isStruct()) 
    {
      errs() << "Node represents a struct type.\n";
    }
    errs() << "\n";

    for (auto &child : node->getChildNodes()) 
    {
      node_queue.push(child);
    }
  }
}

/**
 * @brief Compares the point-to sets of all nodes in a tree and adds alias edges if intersections are found.
 * 
 * This function traverses a tree starting from the given root node, collects all nodes,
 * and then compares the point-to sets of each pair of nodes. If an intersection is detected
 * between the point-to sets of any two nodes, an alias edge is added between those nodes.
 * 
 * @param root The root node of the tree to be analyzed.
 * @param M The LLVM module being analyzed.
 */
void drvana::DriverAnalyzerPass::comparePointToSets(TreeNode *root, llvm::Module &M) 
{
  if (!root) return;

  std::queue<TreeNode *> node_queue;
  node_queue.push(root);

  std::vector<TreeNode *> nodes;
  while (!node_queue.empty()) 
  {
    TreeNode *node = node_queue.front();
    node_queue.pop();
    nodes.push_back(node);

    for (auto &child : node->getChildNodes()) 
    {
      node_queue.push(child);
    }
  }

  for (size_t i = 0; i < nodes.size(); ++i) 
  {
    for (size_t j = i + 1; j < nodes.size(); ++j) 
    {
      vector<NodeID> pts1 = getPointToSetNodeID(*nodes[i]->getValues().begin(), *_module);
      vector<NodeID> pts2 = getPointToSetNodeID(*nodes[j]->getValues().begin(), *_module);

      if (pts1.empty() || pts2.empty()) 
      {
        continue;
      }

      // 比较两个点集是否有交集
      if (haveIntersection(pts1, pts2)) 
      {
        errs() << "Intersection detected between nodes " << i << " and " << j << "\n";
        
        // add alias egde
        nodes[i]->addAliasEdge(nodes[j]);
        nodes[j]->addAliasEdge(nodes[i]);
      }
    }
  }

}

/**
 * @brief Adds a value to the specified tree node.
 *
 * This function creates a new value-tree reverse map entry for the given value
 * if it does not already exist in the tree node's value set. It then adds the 
 * value to the tree node's value set.
 *
 * @param tree_node Pointer to the TreeNode to which the value will be added.
 * @param v Pointer to the llvm::Value to be added to the tree node.
 */
void drvana::DriverAnalyzerPass::addValueToTreeNode(drvana::TreeNode *tree_node, llvm::Value *v)
{
  /* create a new value-tree reverse map entry for new value */
  // 为新的值创建一个 value-tree 的反向映射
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
int drvana::DriverAnalyzerPass::expandStructPtrNodeWithGep(TreeNode *cur_node,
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
int drvana::DriverAnalyzerPass::expandStructPtrNode(TreeNode *value_node, DIType *di_type)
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
int drvana::DriverAnalyzerPass::expandNonStructPtrNode(TreeNode *value_node, DIType *di_type)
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
 * 此函数只能应用于值节点，因为嵌套结构类型的类型节点本身不会扩展。
 */
int drvana::DriverAnalyzerPass::expandNode(TreeNode *value_node, DIType *di_type) 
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

void drvana::DriverAnalyzerPass::printGlobalVarTrees(llvm::Module &M) 
{
  // 打印到文件中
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

  // 打印到控制台中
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

static void inline printIndent(int times) 
{
  for (int i = 0; i < times; i++) 
    errs() << "  ";
}

static RegisterPass<drvana::DriverAnalyzerPass>
    PDG("drvana", "Driver Analyzer Pass", false, true);