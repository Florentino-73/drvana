#include "DriverAnalyzerPass.hh"

using namespace llvm;

/* -------------------------- Fuction identify ---------------------------- */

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
  // errs() << "------------------------------------------\n";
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
    // errs() << "Found func warpper for probe func: " 
    //        << f->getName().str() << "()\n";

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

    // errs() << "-----------------------------------\n";
    // errs() << dbgutils::getSourceLevelTypeName(*gv_di_type, false) << " "
    //        << global_var.getName().str() << "\n";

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
        // errs() << "skip none struct type.\n"; // 跳过非结构体指针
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
  // errs() << "Depth: " << depth << "\n";
  // errs() << "Handling " << dbgutils::getSourceLevelTypeName(*struct_di_type, false) << "\n";

  // 检查递归条件
  if (depth >= ProbeSearchDepth 
      || struct_di_type == nullptr 
      || struct_init == nullptr) 
    return 0;

  // 检查结构体初始化是否为空值（指针全为空值）
  if (isNullInitializer(struct_init)) 
  {
    // errs() << dbgutils::getSourceLevelVariableName(*struct_di_type) 
    //        << " has null initilizer, skip.\n";
    return 0;
  }

  // 检查是否是复合类型（结构体类型）
  auto *compType = dyn_cast<DICompositeType>(struct_di_type);
  if (!compType) 
  {
    // errs() << "DIType is not a DICompositeType.\n";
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

  // errs() << "Handling struct elements total num: " << typeArrRef.size() << "\n";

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
        // errs() << "(" << ele_di_type_name << ")" << " has null initilizer, skip.\n";
        continue;
      }

      // errs() << "Handling element[" << i + cur_padding_num << "]: " 
      //        << dbgutils::getSourceLevelTypeName(*ele_di_type, false) << " "
      //        << dbgutils::getSourceLevelVariableName(*ele_di_type) << "\n";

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
        // errs() << ele_di_type_name << " is a struct.\n";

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

    // errs() << "analyzing " << func->getName().str() << "() callees.\n";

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
          // errs() << "checking " << f->getName().str() << "\n";

          /* skip checked ones */
          if (checked_funcs.find(f) != checked_funcs.end())
            continue;
          
          /* add callee into final/checked set and push it into work_queue */
          checked_funcs.insert(f);
          func_queue.push(f);
          markFunction(set, f, t);

          // errs() << "init callee: " << f->getName().str() << "()\n";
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