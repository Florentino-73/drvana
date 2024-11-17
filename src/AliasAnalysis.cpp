#include "DriverAnalyzerPass.hh"

#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include "WPA/Andersen.h"

using namespace llvm;
using namespace SVF;

// 分析全局变量别名
void drvana::DriverAnalyzerPass::analyzeGlobalAliases(Module &M) 
{
  errs() << "\n************** Analyze Global Variables Aliases **************\n";
  errs() << "--------------------------------------------------------------\n";

  // aliasesAnalysis(M);
  // andersonAnalysis(M);

  for (Function &F : M) 
  {
    analyzeFunctionAliases(F);
  }
  
}

// 分析函数中的别名
void drvana::DriverAnalyzerPass::analyzeFunctionAliases(Function &F) 
{
  // errs() << "Function: " << F.getName() << "\n";

  for (auto &inst1 : instructions(F)) 
  {
    if (!inst1.getType()->isPointerTy()) continue;

    for (auto &inst2 : instructions(F)) 
    {
      if (&inst1 == &inst2 || !inst2.getType()->isPointerTy()) continue;

      AliasResult result = queryAlias(inst1, inst2);
      if (result != NoAlias) 
      {
        errs() << "Alias detected in function " << F.getName() << ":\n";
        errs() << "  Instruction 1: ";
        inst1.print(errs());
        errs() << "\n  Instruction 2: ";
        inst2.print(errs());
        errs() << "\n  Alias result: " 
               << (result == MustAlias ? "MustAlias" : "MayAlias") << "\n";
      }
    }
  }
}

// 分析特定的指针别名
void drvana::DriverAnalyzerPass::analyzePointerAlias(Value *ptr) 
{
  if (!ptr) return;

}

void drvana::DriverAnalyzerPass::aliasesAnalysis(llvm::Module &M)
{
  // 遍历模块中的所有全局别名
  for (GlobalAlias &GA : M.aliases())
  {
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

llvm::AliasResult drvana::DriverAnalyzerPass::queryAlias(llvm::Value &v1, llvm::Value &v2)
{
  if (!v1.getType()->isPointerTy() || !v2.getType()->isPointerTy())
    return NoAlias;

  // check bit cast
  if (BitCastInst *bci = dyn_cast<BitCastInst>(&v1))
  {
    if (bci->getOperand(0) == &v2)
      return MustAlias;
  }

  // handle load instruction
  if (LoadInst *li = dyn_cast<LoadInst>(&v1))
  {
    auto load_addr = li->getPointerOperand();
    // errs() << "Load address: " << *load_addr << "\n";
    for (auto user : load_addr->users())
    {
      // errs() << "User: " << *user << "\n";
      if (LoadInst *li = dyn_cast<LoadInst>(user))
      {
        if (li == &v2)
          return MustAlias;
      }

      if (StoreInst *si = dyn_cast<StoreInst>(user))
      {
        if (si->getPointerOperand() == load_addr)
        {
          if (si->getValueOperand() == &v2)
            return MustAlias;
        }
      }
    }
  }

  // handle gep
  if (GetElementPtrInst *gep = dyn_cast<GetElementPtrInst>(&v1))
  {
    if (gep->getPointerOperand() == &v2)
      return MustAlias;
  }

  return NoAlias;
}