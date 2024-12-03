#include "DriverAnalyzerPass.hh"
#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include "WPA/Andersen.h"

using namespace llvm;
using namespace SVF;
using namespace std;

void drvana::DriverAnalyzerPass::analyzeGlobalAliases(Module &M) 
{
  errs() << "\n************** Analyze Global Variables Aliases **************\n";
  errs() << "--------------------------------------------------------------\n";

  aliasesAnalysis(M);

  for (auto gv_var : _global_vars) 
  {
    if (!_gv_tree_map[gv_var]) 
    {
      continue;
    }

    errs() << "Global variable: " << gv_var->getName().str() << "\n";
    Tree *gv_tree = _gv_tree_map[gv_var];
    TreeNode *root_node = gv_tree->getRootNode();
    
    setPointToSetforTree(root_node, M);
    
    handleTreeNodeAliases(root_node, M);
    handleLocalVarAliases(root_node, M);

    printTreeInfo(root_node);

  }
}

void drvana::DriverAnalyzerPass::setPointToSetforTree(TreeNode *root, llvm::Module &M)
{
  vector<TreeNode *> nodes = getAllNodes(root);
  for (auto node : nodes) 
  {
    for (auto val : node->getValues()) 
    {
      const PointsTo &pts = getPointToSet(val, M);
      node->setPointToSet(pts);
    }
  }
}

void drvana::DriverAnalyzerPass::handleTreeNodeAliases(TreeNode *root, Module &M)
{
  vector<TreeNode *> nodes = getAllNodes(root);

  for (size_t i = 0; i < nodes.size(); ++i) 
  {
    for (size_t j = i + 1; j < nodes.size(); ++j) 
    {
      PointsTo pts1 = nodes[i]->getPointToSet();
      PointsTo pts2 = nodes[j]->getPointToSet();

      // 基于 SVF 重载的操作符&，计算两个Point-to Set的交集
      PointsTo intersection = pts1 & pts2;
      if (!intersection.empty()) 
      {
        errs() << "Found Intersection between nodes " << i << " and " << j << ".\n";
        
        errs() << "Point-to Set 1: ";
        for (auto NodeID : pts1) 
        {
          errs() << NodeID << " ";
        }
        errs() << "\n";

        errs() << "Point-to Set 2: ";
        for (auto NodeID : pts2) 
        {
          errs() << NodeID << " ";
        }
        errs() << "\n";
        
        errs() << "Intersection: ";
        for (auto NodeID : intersection) 
        {
          errs() << NodeID << " ";
        }
        errs() << "\n\n";

        // add alias edge
        nodes[i]->addAliasEdge(nodes[j]);
        nodes[j]->addAliasEdge(nodes[i]);

      }
    }
  }
}

void drvana::DriverAnalyzerPass::handleLocalVarAliases(TreeNode *root, llvm::Module &M)
{
  for (Function &F : M)
  {
    for (BasicBlock &BB : F) 
    {
      for (Instruction &I : BB) 
      {  
        // 每条 dbg.declare 指令 (DbgDeclareInst) 对应一个 local var
        if (auto *DbgDeclare = dyn_cast<DbgDeclareInst>(&I)) 
        {
          // errs() << "Function: " << F.getName() << "\n";

          Value *localVarAddr = DbgDeclare->getAddress();
          DILocalVariable *localVar = DbgDeclare->getVariable();
          if (!localVar) continue;

          // errs() << "Local variable: " << localVar->getName() << "\n";
          // errs() << "Type: " << localVar->getType()->getName() << "\n";
          // errs() << "Address: " << *localVarAddr << "\n";
          // printPointToInfo(localVarAddr, M);
          // errs() << "\n";
          
          // Todo: 比较局部变量与全局变量结构体域，point-to set有交集则将该局部变量作为新节点加入到 VT-Tree 中
          const PointsTo &local_var_pts = getPointToSet(localVarAddr, M);
          vector<TreeNode *> nodes = getAllNodes(root);
          for (auto node : nodes) 
          {
            PointsTo node_pts = node->getPointToSet();
            PointsTo intersection = local_var_pts & node_pts;
            if (!intersection.empty()) 
            {
              // 考虑到 null type node 的情况
              DIType *nodeDIType = node->getDIType();
              if (!nodeDIType) 
              {
                errs() << "Found Intersection between local var " << localVar->getName() << " and node " << "null" << ".\n";
              } 
              else 
              {
                errs() << "Found Intersection between local var " << localVar->getName() << " and node " << nodeDIType->getName() << ".\n";
              }
              errs() << "Local var point-to set: ";
              for (auto NodeID : local_var_pts) 
              {
                errs() << NodeID << " ";
              }
              errs() << "\n";

              errs() << "Node point-to set: ";
              for (auto NodeID : node_pts) 
              {
                errs() << NodeID << " ";
              }
              errs() << "\n";

              errs() << "Intersection: ";
              for (auto NodeID : intersection) 
              {
                errs() << NodeID << " ";
              }
              errs() << "\n\n";

              // 构建局部变量的 VT-Tree 节点
              DIType *localVarDIType = localVar->getType();
              int depth = node->getDepth();
              TreeNode *parent = node->getParentNode();
              Tree *tree = node->getTree();
              TreeNode *local_var_node = new TreeNode(localVarDIType, depth, parent, tree, GraphNodeType::LOCAL_VAR);
              
              // 将局部变量的值与节点绑定，更新映射
              local_var_node->setDILocalVariable(*localVar);
              local_var_node->addAddrVar(*localVarAddr);
              local_var_node->setPointToSet(local_var_pts);
              local_var_node->addValue(localVarAddr);

              // 将局部变量节点加入到 VT-Tree 中
              parent->insertChildNode(local_var_node);
            
              // 添加别名边
              node->addAliasEdge(local_var_node);
              local_var_node->addAliasEdge(node);
            }
          }

        }
      }
    }
  }
}

void drvana::DriverAnalyzerPass::aliasesAnalysis(llvm::Module &M)
{
  for (GlobalAlias &GA : M.aliases())
  {
    if (llvm::Constant *aliasee = dyn_cast<GlobalObject>(GA.getAliasee()))
    {
      if (const GlobalVariable *GV = dyn_cast<GlobalVariable>(aliasee))
        errs() << "  Alias points to global variable: " << GV->getName() << "\n\n";
      else if (const Function *F = dyn_cast<Function>(aliasee))
        errs() << "  Alias points to function: " << F->getName() << "\n\n";
      else
        errs() << "  Alias points to an unknown global object.\n";
    }
    else
      errs() << "  Could not resolve aliasee for alias: " << GA.getName() << "\n\n";
  }
}

void drvana::DriverAnalyzerPass::analyzeFunctionAliases(Function &F) 
{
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

vector<drvana::TreeNode *> drvana::DriverAnalyzerPass::getAllNodes(TreeNode *root)
{
  vector<TreeNode *> nodes; 
  if (!root)
    return nodes;
  
  queue<TreeNode *> node_queue;
  node_queue.push(root);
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
  return nodes;
}

const PointsTo &drvana::DriverAnalyzerPass::getPointToSet(llvm::Value *V, llvm::Module &M)
{
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
    ptaw.setupPTA(M);

  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  NodeID node = ander->getPAG()->getValueNode(V);
  const PointsTo &pts = ander->getPts(node);

  return pts;
}

vector<NodeID> drvana::DriverAnalyzerPass::getPointToSetNodeID(llvm::Value *V, llvm::Module &M)
{
  const PointsTo &pts = getPointToSet(V, M);
  vector<NodeID> node_ids;
  for (PointsTo::iterator it = pts.begin(), eit = pts.end(); it != eit; ++it)
  {
    node_ids.push_back(*it);
  }
  return node_ids;
}

void drvana::DriverAnalyzerPass::printTreeInfo(TreeNode *root) 
{
  vector<TreeNode *> nodes = getAllNodes(root);
  for (auto node : nodes) 
  {
    node->dump();

    DIType* dt = node->getDIType();
    if (dt != nullptr) 
    {
      errs() << "Printing Point-to Info for type node.\n";
      auto struct_name = dbgutils::getSourceLevelTypeName(*dt);
      auto var_name = dbgutils::getSourceLevelVariableName(*dt);
      errs() << "[" << struct_name << "] [" << var_name << "]\n";
    }
 
    for (auto val : node->getValues()) 
    {
      errs() << "Values: ";
      if (auto inst = dyn_cast<llvm::Instruction>(val)) 
      {
        errs() << inst->getOpcodeName() << "\n";
      } 
      else if (auto gv = dyn_cast<llvm::GlobalVariable>(val)) 
      {
        errs() << gv->getName().str() << "\n";
      }

      printPointToInfo(val, *_module);
    
    }
    errs() << "\n";
  }
}

void drvana::DriverAnalyzerPass::printPointToInfo(llvm::Value *V, llvm::Module &M)
{
  const PointsTo &pts = getPointToSet(V, M);

  PTAWrapper &ptaw = PTAWrapper::getInstance();
  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();

  NodeID nodeID = ander->getPAG()->getValueNode(V);
  errs() << "NodeID: " << nodeID << "\n";
  printPAGNodeInfo(nodeID, ander);

  errs() << "Points-to set size: " << pts.count() << "\n";
  for (const auto &ptNodeID : pts)
  {
    errs() << "Points-to NodeID: " << ptNodeID << "\n";
    printPAGNodeInfo(ptNodeID, ander);
  }
}

void drvana::DriverAnalyzerPass::printPAGNodeInfo(NodeID node, AndersenWaveDiff *ander)
{
  PAGNode *pagNode = ander->getPAG()->getGNode(node);
  if (pagNode)
  {
    ICFGPrinter icfgPrinter;
    string node_type = icfgPrinter.getPAGNodeKindValue(pagNode->getNodeKind());
    errs() << "PAG Node Type: " << node_type << "\n";
    errs() << "PAG Node Value: ";
    
    if (pagNode->hasValue())
    {
      const llvm::Value *v = pagNode->getValue();
      if (v)
      {
        errs() << *v << "\n"; 
      }
      else
      {
        errs() << "No LLVM value associated with this PAG node.\n";
      }
    }
    else
    {
      errs() << "No value associated with this PAG node.\n";
    }
  }
}