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

  aliasesAnalysis(M);
  andersonAnalysis(M);

  // for (Function &F : M) 
  // {
  //   analyzeFunctionAliases(F);
  // }
  
}

void drvana::DriverAnalyzerPass::analyzeFunctionAliases(Function &F) 
{
  // errs() << "Function: " << F.getName() << "\n";
  PTAWrapper &ptaw = PTAWrapper::getInstance();

  for (auto &inst1 : instructions(F)) 
  {
    if (!inst1.getType()->isPointerTy()) 
      continue;

    for (auto &inst2 : instructions(F)) 
    {
      if (&inst1 == &inst2) 
      continue;
      if (!inst2.getType()->isPointerTy())
      continue;

      AliasResult anders_aa_result = ptaw.queryAlias(inst1, inst2);
      AliasResult aa_result = queryAliasUnderApporximate(inst1, inst2);

      if (anders_aa_result != NoAlias || aa_result != NoAlias) 
      {
        errs() << "Alias detected in function " << F.getName() << ":\n";
        errs() << "  Instruction 1: ";
        inst1.print(errs());
        errs() << "\n  Instruction 2: ";
        inst2.print(errs());
        errs() << "\n  Alias result: ";

        if (anders_aa_result == MustAlias || aa_result == MustAlias) 
          errs() << "MustAlias\n";
        else 
          errs() << "MayAlias\n";
      }
    }
  }
}

llvm::AliasResult drvana::DriverAnalyzerPass::queryAliasUnderApporximate(llvm::Value &v1, llvm::Value &v2)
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
  // case 1: v1 and v2 both load inst to same addr
  // case 2: v1 is load and (one user of addr is store inst && v2 is operand of this user)
  if (LoadInst* li = dyn_cast<LoadInst>(&v1))
  {
    auto load_addr = li->getPointerOperand();
    for (auto user : load_addr->users())
    {
      if (isa<LoadInst>(user))
      {
        if (user == &v2)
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
    if (gep->getPointerOperand() == &v2 && gep->hasAllZeroIndices())
      return MustAlias;
  }

  return NoAlias;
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
  // 遍历模块中的全局变量
  for (auto &global : M.globals())
  {
    if (global.isConstant())
      continue;

    if (!global.hasName())
      continue;

    errs() << "Global variable: " << global.getName() << "\n";
    printPointToInfo(&global, M);  
  
  }
}

void drvana::DriverAnalyzerPass::printPointToInfo(llvm::Value *V, llvm::Module &M)
{
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
    ptaw.setupPTA(M);

  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  
  // 获取给定llvm::Value的NodeID
  NodeID node = ander->getPAG()->getValueNode(V);
  errs() << "NodeID: " << node << "\n";
  
  // 获取对应的PAG节点
  PAGNode *pagNode = ander->getPAG()->getGNode(node);
  if (pagNode)
  {
    ICFGPrinter icfgPrinter;
    std::string node_type = icfgPrinter.getPAGNodeKindValue(pagNode->getNodeKind());
    errs() << "PAG Node Type: " << node_type << "\n";
    errs() << "PAG Node Value: ";
    
    if (pagNode->hasValue())
    {
      if (const llvm::Value *v = pagNode->getValue())
      {
        errs() << *v << "\n"; 
      }
    }
    else
    {
      errs() << "No associated LLVM value\n";
    }
  }

  // 获取该Node的Point-to set
  const PointsTo &pts = ander->getPts(node);
  errs() << "Points-to set size: " << pts.count() << "\n";

  // 输出Points-to set中的节点信息
  for (PointsTo::iterator it = pts.begin(), eit = pts.end(); it != eit; ++it)
  {
    errs() << "Points-to NodeID: " << *it << "\n";
    PAGNode *ptsNode = ander->getPAG()->getGNode(*it);
    if (ptsNode)
    {
      ICFGPrinter icfgPrinter;
      std::string pt_node_type = icfgPrinter.getPAGNodeKindValue(ptsNode->getNodeKind());
      errs() << "Points-to PAG Node Type: " << pt_node_type << "\n";
      if (ptsNode->hasValue())
      {
        if (const llvm::Value *v = ptsNode->getValue())
        {
          errs() << "Points-to PAG Node Value: " << *v << "\n";
        }
      }
      else
      {
        errs() << "No associated LLVM value\n";
      }
    }
    errs() << "\n";
  }
}

const PointsTo& drvana::DriverAnalyzerPass::getPointToSet(llvm::Value *V, llvm::Module &M)
{
  // 创建Andersen指针分析对象
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
    ptaw.setupPTA(M);

  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  NodeID node = ander->getPAG()->getValueNode(V);

  return ander->getPts(node);
}

std::vector<NodeID> drvana::DriverAnalyzerPass::getPointToSetNodeID(llvm::Value *V, llvm::Module &M)
{
  // 创建Andersen指针分析对象
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
    ptaw.setupPTA(M);

  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  NodeID node = ander->getPAG()->getValueNode(V);
  const PointsTo &pts = ander->getPts(node);
  
  std::vector<NodeID> node_ids;
  for (PointsTo::iterator it = pts.begin(), eit = pts.end(); it != eit; ++it)
  {
    node_ids.push_back(*it);
  }
  return node_ids;
}

bool drvana::DriverAnalyzerPass::haveIntersection(const PointsTo &pts1, const PointsTo &pts2)
{
  for (auto it1 = pts1.begin(); it1 != pts1.end(); ++it1)
  {
    for (auto it2 = pts2.begin(); it2 != pts2.end(); ++it2)
    {
      if (*it1 == *it2)
        return true;
    }
  }
  return false; 
}

bool drvana::DriverAnalyzerPass::haveIntersection(vector<NodeID> pts1, vector<NodeID> pts2)
{
  for (auto it1 = pts1.begin(); it1 != pts1.end(); ++it1)
  {
    for (auto it2 = pts2.begin(); it2 != pts2.end(); ++it2)
    {
      if (*it1 == *it2)
        return true;
    }
  }
  return false; 
}
