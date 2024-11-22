#include "DriverAnalyzerPass.hh"

using namespace llvm;

/* -------------------------- Access status ---------------------------- */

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
  errs() << "------------ Printing Tree Nodes Access Status -------------\n\n";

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