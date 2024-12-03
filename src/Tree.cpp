#include "Tree.hh"
#include "DriverAnalyzerPass.hh"

using namespace llvm;

// 拷贝构造函数
drvana::TreeNode::TreeNode(const TreeNode &tree_node) : Node(tree_node.getNodeType())
{
  _func = tree_node.getFunc();
  _node_di_type = tree_node.getDIType();
  _node_type = tree_node.getNodeType();
}

/* 调试信息类型、深度、父节点、树对象、节点类型 */
drvana::TreeNode::TreeNode(DIType *di_type, int depth, TreeNode *parent_node, Tree *tree, GraphNodeType node_type) : Node(node_type)
{
  _node_di_type = di_type;
  _depth = depth;
  _parent_node = parent_node;
  _tree = tree;
  if (parent_node != nullptr)
    _func = parent_node->getFunc();
}

/* 函数、调试信息类型、深度、父节点、树对象和节点类型 */
drvana::TreeNode::TreeNode(Function &f, DIType *di_type, int depth, TreeNode *parent_node, Tree *tree, GraphNodeType node_type) : Node(node_type)
{
  _node_di_type = di_type;
  _depth = depth;
  _parent_node = parent_node;
  _tree = tree;
  _func = &f;
}

int drvana::TreeNode::expandNode()
{
  // expand debugging information here
  if (_node_di_type == nullptr)
    return 0;

  DIType* dt = dbgutils::stripMemberTag(*_node_di_type);
  dt = dbgutils::stripAttributes(*dt);

  // iterate through all the child nodes, build a tree node for each of them.
  if (!dbgutils::isPointerType(*dt) && !dbgutils::isProjectableType(*dt))
    return 0;

  /* no need to expand func ptr */
  if (dbgutils::isFuncPointerType(*dt))
    return 0;

  if (dbgutils::isPointerType(*dt))
  {
    DIType* pointed_obj_dt = dbgutils::getLowestDIType(*dt);
    TreeNode *new_child_node = new TreeNode(*_func, pointed_obj_dt, _depth + 1,
                                            this, _tree, getNodeType());
    new_child_node->computeDerivedAddrVarsFromParent();
    _children.push_back(new_child_node);
    this->addNeighbor(*new_child_node, EdgeType::PARAMETER_FIELD);
    return 1;
  }

  // TODO: should change to aggregate type later
  if (dbgutils::isProjectableType(*dt))
  {
    auto di_node_arr = dyn_cast<DICompositeType>(dt)->getElements();
    for (unsigned i = 0; i < di_node_arr.size(); i++)
    {
      DIType *field_di_type = dyn_cast<DIType>(di_node_arr[i]);
      TreeNode *new_child_node = new TreeNode(*_func, field_di_type, _depth + 1, this, _tree, getNodeType());
      new_child_node->computeDerivedAddrVarsFromParent();
      _children.push_back(new_child_node);
      this->addNeighbor(*new_child_node, EdgeType::PARAMETER_FIELD);
    }
    return di_node_arr.size();
  }

  return 0;
}

void drvana::TreeNode::computeDerivedAddrVarsFromParent()
{
  if (!_parent_node)
    return;
  if (!_node_di_type)
    return;
    
  // where parent or grandparent node is used
  std::unordered_set<llvm::Value *> base_node_addr_vars;
  // handle struct pointer
  auto grand_parent_node = _parent_node->getParentNode();
  // TODO: now hanlde struct specifically, but should also verify on other aggregate pointer types

  
  if (grand_parent_node != nullptr && 
      dbgutils::isStructType(*_parent_node->getDIType()) && 
      dbgutils::isStructPointerType(*grand_parent_node->getDIType()))
  {
    base_node_addr_vars = grand_parent_node->getAddrVars();
  }
  else
    base_node_addr_vars = _parent_node->getAddrVars();

  // 判断父节点是否是结构体类型
  bool is_struct_field = false;
  if (dbgutils::isStructType(*_parent_node->getDIType()))
    is_struct_field = true;

  /**
   * 遍历地址变量，对他们的 user 分类讨论：
   * Load 指令 (LoadInst)：用于从内存地址加载数据。
   * GetElementPtr 指令 (GetElementPtrInst)：用于计算结构体或数组中的元素的地址。
   * 
   * Load 指令是数据访问指令，它不改变地址，只是从给定的地址中提取数据。
   * 在结构体字段的情况下，程序不希望把父级指针的 Load 指令继承下来，因为字段（例如 p->b） 
   * 应该只从特定的内存位置加载数据，而不应直接从父结构体指针处加载。
   * 
   * GEP 是一种用于计算地址的指令。它用于导航到结构体的特定字段。
   * 对于一个结构体指针，如果我们要访问某个字段（例如 p->b），我们首先需要通过 GEP 来计算偏
   * 移，然后再使用这个偏移访问内存。如果某个GEP指令的偏移量与当前节点的调试信息偏移量相匹
   * 配，则说明该GEP指令是在处理我们感兴趣的字段，因此需要记录下来。
   */
  for (auto base_node_addr_var : base_node_addr_vars)
  {
    if (base_node_addr_var == nullptr)
      continue;
    for (auto user : base_node_addr_var->users())
    {
      // handle load instruction, field should not inherit the load inst from the struct pointer.
      if (LoadInst *li = dyn_cast<LoadInst>(user))
      {
        if (!is_struct_field)
          _addr_vars.insert(li);
      }
      // handle gep instruction
      if (GetElementPtrInst *gep = dyn_cast<GetElementPtrInst>(user))
      {
        if (pdgutils::isGEPOffsetMatchDIOffset(*_node_di_type, *gep))
          _addr_vars.insert(gep);
      }
    }
  }
}

void drvana::TreeNode::dump()
{
  errs() << "TreeNode Dump:\n";
  errs() << "  Depth: " << _depth << "\n";
  errs() << "  Node Type: " << static_cast<int>(_node_type) << "\n";
  errs() << "  Function: " << (_func ? _func->getName().str() : "null") << "\n";
  errs() << "  DIType: " << (_node_di_type ? dbgutils::getSourceLevelTypeName(*_node_di_type) : "null") << "\n";
  errs() << "  Parent Node: " << (_parent_node ? "exists" : "null") << "\n";
  errs() << "  Number of Children: " << _children.size() << "\n";
  errs() << "  Number of values: " << _values.size() << "\n";
  errs() << "  Address Variables: " << _addr_vars.size() << "\n";
  errs() << "  Alias Edges: " << aliasEdges.size() << "\n";
}

//  ====== Tree =======
drvana::Tree::Tree(const Tree &src_tree)
{
  TreeNode *src_tree_root_node = src_tree.getRootNode();
  TreeNode *new_root_node = new TreeNode(*src_tree_root_node);
  _root_node = new_root_node;
  _size = 0;
}

void drvana::Tree::build(int max_tree_depth)
{
  int current_tree_depth = 0;
  std::queue<TreeNode *> node_queue;
  node_queue.push(_root_node);

  while (!node_queue.empty()) // have more child to expand
  {
    current_tree_depth++;
    if (current_tree_depth > max_tree_depth)
      break;
    int queue_size = node_queue.size();

    // one layer for each loop until max depth
    while (queue_size > 0)
    {
      queue_size--;
      TreeNode *current_node = node_queue.front();
      node_queue.pop();
      _size++;

      if (current_node->expandNode() > 0)
      {
        for (auto child_node : current_node->getChildNodes())
        {
          node_queue.push(child_node);
        }
      }
    }
  }
}

void drvana::Tree::addAccessForAllNodes(AccessTag acc_tag)
{
  std::queue<TreeNode *> node_queue;
  node_queue.push(_root_node);

  while (!node_queue.empty()) // have more child to expand
  {
    auto current_node = node_queue.front();
    node_queue.pop();
    current_node->addAccessTag(acc_tag);
    for (auto child_node : current_node->getChildNodes())
    {
      node_queue.push(child_node);
    }
  }
}

bool drvana::TreeNode::isStructMember()
{
  if (_node_di_type != nullptr)
    return (_node_di_type->getTag() == llvm::dwarf::DW_TAG_member);
  return false;
}

/**
 * @param idx: element's position index in original struct definition.
*/
bool drvana::TreeNode::hasChildWithEleIdx(int idx) 
{
  for (auto child : _children) 
  {
    if (child->getStructEleIdx() == idx)
      return true;
  }

  return false;
}

drvana::TreeNode* drvana::TreeNode::getChildWithEleIdx(int idx) 
{
  for (auto child : _children) 
  {
    if (child->getStructEleIdx() == idx)
      return child;
  }

  return nullptr;
}

void drvana::TreeNode::addChildWithEleIdx(TreeNode *new_child_node, int idx)
{
  int ele_idx = new_child_node->getStructEleIdx();
  if (!_is_struct_type || ele_idx < 0) 
  {
    insertChildNode(new_child_node);
    return;
  }

  int i, pos = 0;

  for (i = 0; i < _children.size(); i++) 
  {
    if (_children[i]->getStructEleIdx() < ele_idx)
      pos = i + 1;
    else
      break;
  }

  _children.insert(_children.begin() + pos, new_child_node);
}

static void inline printIndent(int times) 
{
  for (int i = 0; i < times; i++) 
  {
    errs() << "  ";
  }
}

void drvana::Tree::print(llvm::raw_fd_ostream &output_file)
{
  // 获取根节点的调试信息类型，进一步得到类型名称和变量名称
  auto root_di_type = _root_node->getChildNodes()[0]->getDIType();
  auto root_struct_name = dbgutils::getSourceLevelTypeName(*root_di_type);
  auto root_var_name = dbgutils::getSourceLevelVariableName(*root_di_type);

  // 打印根节点（由于 LLVM IR 中每个变量都是由指向该变量的指针表示，所以根节点是 * ）
  output_file << "Printing Tree for [" 
              << root_struct_name << "*] ["
              << root_var_name << "] \n";

  // 递归打印子节点
  _root_node->print(output_file);

  output_file << "\n\n";
}

// 递归打印树节点的信息
void drvana::TreeNode::print(llvm::raw_fd_ostream &output_file) 
{
  DIType *dt = nullptr;       // 当前节点的调试信息类型
  bool extra_star = false;    // 表示是否是从子节点推导而来 

  if (_node_di_type == nullptr) 
  {
    if (_children.empty()) 
    {
      errs() << "Err: cannot derive node type info.\n";
      return;
    }
    dt = _children[0]->getDIType();
    extra_star = true;
  } 
  else 
  {
    dt = _node_di_type;
  }

  auto type_name = dbgutils::getSourceLevelTypeName(*dt);
  auto var_name = dbgutils::getSourceLevelVariableName(*dt);

  for (int i = 0; i < _depth; i++) 
  {
    output_file << "  ";
  }

  output_file << "[" << type_name 
              << (extra_star ? "*" : "")
              << "] [" << var_name << "] (" 
              << this->getValues().size() << ") "
              << (extra_star ? "(null type)" : "")
              << "\n";

  for (auto child : _children) 
  {
    child->print(output_file);
  }
}

void drvana::Tree::print()
{
  // 获取根节点的调试信息类型，进一步得到类型名称和变量名称
  auto root_di_type = _root_node->getChildNodes()[0]->getDIType();
  auto root_struct_name = dbgutils::getSourceLevelTypeName(*root_di_type);
  auto root_var_name = dbgutils::getSourceLevelVariableName(*root_di_type);

  // 打印根节点（由于 LLVM IR 中每个变量都是由指向该变量的指针表示，所以根节点是 * ）
  errs() << "Printing Tree for [" 
         << root_struct_name << "*] ["
         << root_var_name << "] \n";

  // 递归打印子节点
  _root_node->print();

  errs() << "\n\n";
}

void drvana::TreeNode::print() 
{
  DIType *dt = nullptr;       // 当前节点的调试信息类型
  bool extra_star = false;    // 表示是否是从子节点推导而来 

  if (_node_di_type == nullptr) 
  {
    if (_children.empty()) 
    {
      errs() << "Err: cannot derive node type info.\n";
      return;
    }
    dt = _children[0]->getDIType();
    extra_star = true;
  } 
  else 
  {
    dt = _node_di_type;
  }

  auto type_name = dbgutils::getSourceLevelTypeName(*dt);
  auto var_name = dbgutils::getSourceLevelVariableName(*dt);

  for (int i = 0; i < _depth; i++) 
  {
    errs() << "  ";
  }

  errs() << "[" << type_name 
         << (extra_star ? "*" : "")
         << "] [" << var_name << "] (" 
         << this->getValues().size() << ") "
         << (extra_star ? "(null type)" : "")
         << "\n";

  for (auto child : _children) 
  {
    child->print();
  }
}

void drvana::Tree::printTypeTree(llvm::raw_fd_ostream &output_file)
{
  auto root_di_type = _root_node->getChildNodes()[0]->getDIType();
  auto root_struct_name = dbgutils::getSourceLevelTypeName(*root_di_type);
  auto root_var_name = dbgutils::getSourceLevelVariableName(*root_di_type);

  output_file << "Printing Type Tree for [" 
              << root_struct_name << "*] ["
              << root_var_name << "] \n";

  _root_node->printTypeNode(output_file, 0);

  output_file << "\n\n";
}

void drvana::TreeNode::printTypeNode(
    llvm::raw_fd_ostream &output_file,
    int indent) 
{
  /* skip value node */
  DIType *dt = nullptr;
  bool extra_star = false;

  if (_node_di_type == nullptr) 
  {
    for (auto child : _children) 
    {
      child->printTypeNode(output_file, indent);
    }
    return;
  } 
  else 
  {
    dt = _node_di_type;
  }

  auto type_name = dbgutils::getSourceLevelTypeName(*dt);
  auto var_name = dbgutils::getSourceLevelVariableName(*dt);

  for (int i = 0; i < indent; i++) 
  {
    output_file << "  ";
  }

  output_file << "[" << type_name 
              << (extra_star ? "*" : "")
              << "] [" << var_name << "] (" 
              << this->getValues().size() << ")\n";

  for (auto child : _children) 
  {
    child->printTypeNode(output_file, indent + 1);
  }
}

void drvana::Tree::printTypeTree()
{
  auto root_di_type = _root_node->getChildNodes()[0]->getDIType();
  auto root_struct_name = dbgutils::getSourceLevelTypeName(*root_di_type);
  auto root_var_name = dbgutils::getSourceLevelVariableName(*root_di_type);

  errs() << "Printing Type Tree for [" 
              << root_struct_name << "*] ["
              << root_var_name << "] \n";

  _root_node->printTypeNode(0);

  errs() << "\n\n";
}

void drvana::TreeNode::printTypeNode(int indent) 
{
  /* skip value node */
  DIType *dt = nullptr;
  bool extra_star = false;

  if (_node_di_type == nullptr) 
  {
    for (auto child : _children) 
    {
      child->printTypeNode(indent);
    }
    return;
  } 
  else 
  {
    dt = _node_di_type;
  }

  auto type_name = dbgutils::getSourceLevelTypeName(*dt);
  auto var_name = dbgutils::getSourceLevelVariableName(*dt);

  for (int i = 0; i < indent; i++) 
  {
    errs() << "  ";
  }

  errs() << "[" << type_name << (extra_star ? "*" : "")
         << "] [" << var_name << "] (" 
         << this->getValues().size() << ")\n";

  for (auto child : _children) 
  {
    child->printTypeNode(indent + 1);
  }
}

void drvana::TreeNode::printTreeNodeAccessInfo() 
{
  DIType *dt = nullptr;
  bool extra_star = false;

  if (_node_di_type == nullptr) 
  {
    if (_children.empty()) 
    {
      errs() << "Err: cannot derive node type info.\n";
      return;
    }

    dt = _children[0]->getDIType();
    extra_star = true;
  } 
  else 
  {
    dt = _node_di_type;
  }

  auto struct_name = dbgutils::getSourceLevelTypeName(*dt);
  auto var_name = dbgutils::getSourceLevelVariableName(*dt);

  printIndent(_depth);

  errs() << "[" << struct_name << (extra_star ? "*" : "")
         << "] [" << var_name << "] ";
  
  /** 
   * Now we only consider ptr and regular type r/w access since whole struct
   * assignment is rare in linux kernel but possible.
  */
  if (!dbgutils::isFuncPointerType(*dt)) 
  {
    if (hasReadAccess() || hasWriteAccess()) 
    {
      if (hasReadAccess())
        errs() << "(r";
      else
        errs() << "(-";

      errs() << "/";
      
      if (hasWriteAccess())
        errs() << "w)";
      else
        errs() << "-)";
    }

    if (hasFuncArgAccess() || hasFuncRetAccess()) 
    {
      if (hasFuncArgAccess())
        errs() << "(arg";
      else
        errs() << "(---";

      errs() << "/";
      
      if (hasFuncRetAccess())
        errs() << "ret)";
      else
        errs() << "---)";
    }
  }

  errs() << "\n";
}
