#include "DriverAnalyzerPass.hh"
#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include "Graphs/SVFG.h"
#include "WPA/Andersen.h"

using namespace llvm;
using namespace SVF;
using namespace std;

void drvana::DriverAnalyzerPass::analyzeGlobalVarAliases(Module &M) 
{
  errs() << "\n************** Analyze Global Variables Aliases **************\n";
  errs() << "--------------------------------------------------------------\n";

  // set up SVF
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
  {
    ptaw.setupPTA(M);
  }
  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  
  aliasAnalysis(ander, M);
  
  analyzeAliasesSet(ander, M);  
  // for (auto gv_var : _global_vars) 
  // {
  //   if (!_gv_tree_map[gv_var]) 
  //     continue;

  //   errs() << "Global variable: " << gv_var->getName().str() << "\n\n";
  //   Tree *gv_tree = _gv_tree_map[gv_var];
  //   TreeNode *root_node = gv_tree->getRootNode();
    
  //   setPointToSetforTree(root_node, M);   // 为树中每个结构体的域添加指向集
  //   //handleTreeNodeAliases(ander, root_node, M);  // 处理树中结点之间的别名关系
  //   handleLocalVarAliases(ander, root_node, M);  // 处理局部变量与全局变量结点之间的别名关系

  //   printTreeInfo(root_node);

  // }
}

void drvana::DriverAnalyzerPass::aliasAnalysis(PointerAnalysis* pta, Module &M)
{
  

}

void drvana::DriverAnalyzerPass::analyzeAliasesSet(PointerAnalysis *pta, Module &M)
{
  set<Instruction *> all_insts = getAllInst();
  for (auto inst1 : all_insts) 
  {
    for (auto inst2 : all_insts) 
    {
      if (inst1 == inst2) 
        continue;
      AliasResult aa_result = aliasQuery(pta, inst1, inst2);
      if (aa_result != NoAlias) 
      {
        NodeID node1 = pta->getPAG()->getValueNode(inst1);
        NodeID node2 = pta->getPAG()->getValueNode(inst2);
        UnionFind &alias_set = getAliasSet();
        alias_set.unite(node1, node2);
      }
    }
  }
  // 加入全局变量的IR指令
  for (auto gv_var: _global_vars) 
  {
    for (auto inst : all_insts) 
    {
      AliasResult aa_result = aliasQuery(pta, gv_var, inst);
      if (aa_result != NoAlias) 
      {
        NodeID gv_node = pta->getPAG()->getValueNode(gv_var);
        NodeID inst_node = pta->getPAG()->getValueNode(inst);
        UnionFind &alias_set = getAliasSet();
        alias_set.unite(gv_node, inst_node);
      }
    }
  }

  UnionFind &alias_set = getAliasSet();
  alias_set.dump();

  // for (auto inst: all_insts) 
  // {
  //   NodeID inst_node = pta->getPAG()->getValueNode(inst);
  //   errs() << "Inst: " << *inst << "\n";
  //   errs() << "NodeID: " << inst_node << "\n";
  //   errs() << "Parent: " << alias_set.find(inst_node) << "\n";
  // }

}

AliasResult drvana::DriverAnalyzerPass::aliasQuery(PointerAnalysis* pta, Value *v1, Value *v2)
{
  // svf alias query
  AliasResult svf_aa_result = SVFAliasQuery(pta, v1, v2);
  if (svf_aa_result != NoAlias)
    return svf_aa_result;
  
  // 对于 SVF 中未标记为别名的情况，考虑以下情况：
  // 一条为 alloca 指令，另一条为 load/store 指令，且 load/store 指令为 alloca 的user, 则认为两者可能别名
  if (isa<AllocaInst>(v1) && isa<LoadInst>(v2))
  {
    AllocaInst *alloca = dyn_cast<AllocaInst>(v1);
    LoadInst *load = dyn_cast<LoadInst>(v2);
    for(auto user : alloca->users())
    {
      if (user == load)
      {
        errs() << "-----------------------------------\n"
               << "Alloca: " << *alloca << "\n"
               << "Load: " << *load << "\n"
               << "is alias\n"
               << "-----------------------------------\n";
        return MayAlias;
      }     
    }
  }

  if (isa<AllocaInst>(v1) && isa<StoreInst>(v2))
  {
    AllocaInst *alloca = dyn_cast<AllocaInst>(v1);
    StoreInst *store = dyn_cast<StoreInst>(v2);
    for(auto user : alloca->users())
    {
      if (user == store)
      {
        errs() << "-----------------------------------\n"
               << "Alloca: " << *alloca << "\n"
               << "Store: " << *store << "\n"
               << "is alias\n"
               << "-----------------------------------\n";
        return MayAlias;
      }
    }
  }
 
  // 两条 load 指令，且两者的地址操作数相同，则认为两者必定别名
  // 一条 load 指令，另一条为 store 指令，且 store 指令的值操作数为 load 指令的地址操作数，则认为两者必定别名
  if (LoadInst* li = dyn_cast<LoadInst>(v1))
  {
    auto load_addr = li->getPointerOperand();
    for (auto user : load_addr->users())
    {
      if (isa<LoadInst>(user) && user == v2)
      {
        errs() << "-----------------------------------\n"
               << "Load 1: " << *li << "\n"
               << "Load 2: " << *dyn_cast<LoadInst>(v2) << "\n"
               << "is alias\n"
               << "-----------------------------------\n";
        return MustAlias;
      }
      if (StoreInst *si = dyn_cast<StoreInst>(user))
      {
        if (si->getPointerOperand() == load_addr && si->getValueOperand() == v2)
        {
          errs() << "-----------------------------------\n"
                 << "Load: " << *li << "\n"
                 << "Store: " << *si << "\n"
                 << "is alias\n"
                 << "-----------------------------------\n";
          return MustAlias;
        }
      }
    }
  }

  if (LoadInst* li = dyn_cast<LoadInst>(v1))
  {
    for (auto user: li->users())
    {
      if (isa<StoreInst>(user) && user == v2)
      {
        errs() << "-----------------------------------\n"
                << "Load: " << *li << "\n"
                << "Store: " << *dyn_cast<StoreInst>(v2) << "\n"
                << "is alias\n"
                << "-----------------------------------\n";
        return MayAlias;
      }
    }
  }

  // 全局变量与 load/store 指令，且 load/store 指令的地址操作数为全局变量，则认为两者必定别名
  if (isa<GlobalVariable>(v1) && isa<LoadInst>(v2))
  {
    GlobalVariable *gv = dyn_cast<GlobalVariable>(v1);
    LoadInst *load = dyn_cast<LoadInst>(v2);
    if (load->getPointerOperand() == gv)
    {
      errs() << "-----------------------------------\n"
             << "Global Variable: " << gv->getName() << "\n"
             << "Load: " << *load << "\n"
             << "is alias\n"
             << "-----------------------------------\n";
      return MustAlias;
    }
  }

  if (isa<GlobalVariable>(v1) && isa<StoreInst>(v2))
  {
    GlobalVariable *gv = dyn_cast<GlobalVariable>(v1);
    StoreInst *store = dyn_cast<StoreInst>(v2);
    if (store->getPointerOperand() == gv)
    {
      errs() << "-----------------------------------\n"
             << "Global Variable: " << gv->getName() << "\n"
             << "Store: " << *store << "\n"
             << "is alias\n"
             << "-----------------------------------\n";
      return MustAlias;
    }
  }

  // handle bit cast
  if (BitCastInst *bci = dyn_cast<BitCastInst>(v1))
  {
    if (bci->getOperand(0) == v2)
    {
      errs() << "-----------------------------------\n"
             << "BitCast: " << *bci << "\n"
             << "Value: " << *v2 << "\n"
             << "is alias\n"
             << "-----------------------------------\n";
      return MustAlias;
    }
  }

  // handle gep
  if (GetElementPtrInst *gep = dyn_cast<GetElementPtrInst>(v1))
  {
    if (gep->getPointerOperand() == v2 && gep->hasAllZeroIndices())
    {
      errs() << "-----------------------------------\n"
             << "GEP: " << *gep << "\n"
             << "Value: " << *v2 << "\n"
             << "is alias\n"
             << "-----------------------------------\n";
      return MustAlias;
    }
  }

  return NoAlias;
}

void drvana::DriverAnalyzerPass::setPointToSetforTree(TreeNode *root, Module &M)
{
  vector<TreeNode *> nodes = getAllNodes(root);
  for (auto node : nodes) 
  {
    if (!node->getValues().empty()) 
    {
      auto it = node->getValues().begin();
      Value *val = *it;
      const PointsTo &pts = getPointToSet(val, M);
      node->setPointToSet(pts);
    }
  }
}

void drvana::DriverAnalyzerPass::handleTreeNodeAliases(PointerAnalysis* pta, TreeNode *root, Module &M)
{
  vector<TreeNode *> nodes = getAllNodes(root);

  // for (size_t i = 0; i < nodes.size()-1; ++i) 
  // {
  //   for (size_t j = i + 1; j < nodes.size(); ++j) 
  //   {
  //     // Todo: handle alias between nodes[i] and nodes[j]
  //     Value *val1 = *nodes[i]->getValues().begin();
  //     Value *val2 = *nodes[j]->getValues().begin();
  //     NodeID node1 = pta->getPAG()->getValueNode(val1);
  //     NodeID node2 = pta->getPAG()->getValueNode(val2);
  //     AliasResult aa_result = aliasNodeQuery(node1, node2);
  //     if (aa_result != NoAlias) 
  //     {
  //       errs() << "Node 1: " << nodes[i]->getDIType()->getName() << "\n";
  //       errs() << "Node 2: " << nodes[j]->getDIType()->getName() << "\n";
  //       errs() << "Alias result: ";
  //       if (aa_result == MustAlias) 
  //         errs() << "MustAlias\n";
  //       else 
  //         errs() << "MayAlias\n";
  //       errs() << "\n";

  //       // add alias edge
  //       nodes[i]->addAliasEdge(nodes[j]);
  //       nodes[j]->addAliasEdge(nodes[i]);
  //     }
  //   }
  // }
}

void drvana::DriverAnalyzerPass::handleLocalVarAliases(PointerAnalysis* pta, TreeNode *root, llvm::Module &M)
{
  // 创建一个数据结构保存所有局部变量及地址构成的对
  set<pair<Value *, DILocalVariable *>> localVarPairs;
  for (auto I : getAllInst()) 
  {  
    // 每条 dbg.declare 指令 (DbgDeclareInst) 对应一个 local var
    if (auto *DbgDeclare = dyn_cast<DbgDeclareInst>(I)) 
    {
      Value *localVarAddr = DbgDeclare->getAddress();
      DILocalVariable *localVar = DbgDeclare->getVariable();
      if (!localVar) continue;

      errs() << "Local variable: " << localVar->getName() << "\n";
      errs() << "Type: " << localVar->getType()->getName() << "\n";
      errs() << "Address: " << *localVarAddr << "\n";
      printPointToInfo(localVarAddr, M);
      errs() << "\n";
      
      localVarPairs.insert(pair<Value *, DILocalVariable *>(localVarAddr, localVar));
    }
  }

  // 处理局部变量之间的别名
  for(auto localVarPair1 : localVarPairs)
  {
    Value *localVarAddr1 = localVarPair1.first;
    DILocalVariable *localVar1 = localVarPair1.second;
    NodeID node1 = pta->getPAG()->getValueNode(localVarAddr1);
    for(auto localVarPair2 : localVarPairs)
    {
      Value *localVarAddr2 = localVarPair2.first;
      DILocalVariable *localVar2 = localVarPair2.second;
      NodeID node2 = pta->getPAG()->getValueNode(localVarAddr2);
      if(localVarAddr1 == localVarAddr2)
        continue;
      AliasResult aa_result = aliasNodeQuery(node1, node2);

      if (aa_result != NoAlias) 
      {
        errs() << "Local variable 1: " << localVar1->getName() << "\n";
        errs() << "Local variable 2: " << localVar2->getName() << "\n";
        errs() << "Alias result: ";
        if (aa_result == MustAlias) 
          errs() << "MustAlias\n";
        else 
          errs() << "MayAlias\n";
        errs() << "\n";
      }
    }
  }
      
  // 比较局部变量与全局变量各个域之间的 point-to set
  // 如果有交集则将该局部变量作为新节点加入到 VT-Tree 中
  for(auto localVarPair : localVarPairs) 
  {
    Value *localVarAddr = localVarPair.first;
    DILocalVariable *localVar = localVarPair.second;
    const PointsTo &local_var_pts = getPointToSet(localVarAddr, M);
    NodeID svf_node1 = pta->getPAG()->getValueNode(localVarAddr);
    
    vector<TreeNode *> nodes = getAllNodes(root);
    for (auto node : nodes) 
    {
      PointsTo node_pts = node->getPointToSet();
      AliasResult aa_result = NoAlias;
      for(auto val: node->getValues())
      {
        NodeID svf_node2 = pta->getPAG()->getValueNode(val);
        if(aliasNodeQuery(svf_node1, svf_node2) != NoAlias)
        {
          aa_result = aliasNodeQuery(svf_node1, svf_node2);
          errs() << "val: " << *val << "\n";
          errs() << "svf_node1: " << svf_node1 << "\n";
          errs() << "svf_node2: " << svf_node2 << "\n";
          errs() << "Found alias between local variable [" << localVar->getName() << "] and node [" << val->getName() << "]\n";
          errs() << "\n";
        }
      }

      if(aa_result != NoAlias)
      {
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
        if(!parent)
        { 
          //parent->insertChildNode(local_var_node); 
        }

        // 添加别名边
        node->addAliasEdge(local_var_node);
        local_var_node->addAliasEdge(node);
      }
    }
  }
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

void drvana::DriverAnalyzerPass::printPAGNodeInfo(NodeID node, PointerAnalysis *pta)
{
  PAGNode *pagNode = pta->getPAG()->getGNode(node);
  if (pagNode)
  {
    ICFGPrinter icfgPrinter;
    string node_type = icfgPrinter.getPAGNodeKindValue(pagNode->getNodeKind());
    errs() << "PAG Node Type: " << node_type << "\n";
    errs() << "PAG Node Value: ";
    
    if (pagNode->hasValue())
    {
      errs() << *pagNode->getValue() << "\n"; 
    }
  }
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
