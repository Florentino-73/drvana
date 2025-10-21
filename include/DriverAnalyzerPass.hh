#ifndef DRIVER_ANALYZER_H_
#define DRIVER_ANALYZER_H_

#include "LLVMEssentials.hh"
#include "PDGUtils.hh"
#include "ProgramGraph.hh"
#include "ProgramDependencyGraphPass.hh"
#include "Tree.hh"
#include "MMIOStateVariable.hh"
#include "PTAWrapper.hh"

#include <fstream> 
#include <vector>
#include <string>
#include <iterator>

namespace drvana
{
  // UnionFind class for alias set
  class UnionFind 
  {
    private:
      std::unordered_map<SVF::NodeID, SVF::NodeID> parent; 
      std::unordered_map<SVF::NodeID, int> rank;     

    public:
      SVF::NodeID find(SVF::NodeID x) 
      {
        if (parent.find(x) == parent.end()) 
        {
          parent[x] = x; 
          rank[x] = 0;  
        }
        if (parent[x] != x) 
        {
          parent[x] = find(parent[x]); 
        }
        return parent[x];
      }

      void unite(SVF::NodeID x, SVF::NodeID y) 
      {
        SVF::NodeID rootX = find(x);
        SVF::NodeID rootY = find(y);

        if (rootX == rootY) return; 
        if (rank[rootX] < rank[rootY]) 
        {
          parent[rootX] = rootY;
        } 
        else 
        {
          parent[rootY] = rootX;
          if (rank[rootX] == rank[rootY]) 
          {
            rank[rootX]++;
          }
        }
      }

      bool connected(SVF::NodeID x, SVF::NodeID y) 
      {
        return find(x) == find(y);
      }

      void dump() 
      {
        for (auto &p : parent) 
        {
          llvm::errs() << "Node: " << p.first << " Parent: " << p.second << "\n";
        }
      }
  };

  class DriverAnalyzerPass : public llvm::ModulePass
  {
    public:
      static char ID;

      DriverAnalyzerPass(): llvm::ModulePass(ID){};
      bool runOnModule(llvm::Module &M) override;
      void getAnalysisUsage(llvm::AnalysisUsage &AU) const override;
      llvm::StringRef getPassName() const override { return "Driver Analyzer"; }

      void identifyStateVars(llvm::Module &M);
      void identifyInsts(llvm::Module &M);
      
      void identifyInitConfigFuncs(llvm::Module &M);
      void identifyExitFuncs(llvm::Module &M);
      void identifyVFSFuncs(llvm::Module &M);
      void identifyIOFuncs(llvm::Module &M);
      void identifyIRQHandlers(llvm::Module &M);
      void identifyUtilityFuncs(llvm::Module &M);

      void driverIsolation(llvm::Module &M);

      void analyzeGlobalVarAliases(llvm::Module &M);
      void aliasAnalysis(SVF::PointerAnalysis* pta, llvm::Module &M);
      void analyzeAliasesSet(SVF::PointerAnalysis* pta, llvm::Module &M);

      void setPointToSetforTree(TreeNode *root, llvm::Module &M);
      void handleTreeNodeAliases(SVF::PointerAnalysis* pta, TreeNode *root, llvm::Module &M);
      void handleLocalVarAliases(SVF::PointerAnalysis* pta, TreeNode *root, llvm::Module &M);
      
      std::set<llvm::Instruction *> getAllInst() { return _insts; }
      std::vector<drvana::TreeNode *> getAllNodes(TreeNode *root);
      const SVF::PointsTo &getPointToSet(llvm::Value *V, llvm::Module &M);

      void printTreeInfo(TreeNode *node);
      void printPointToInfo(llvm::Value *V, llvm::Module &M);
      void printPAGNodeInfo(SVF::NodeID node, SVF::PointerAnalysis *ander);

      UnionFind &getAliasSet() { return _alias_set; }
      llvm::AliasResult SVFAliasQuery(SVF::PointerAnalysis* pta, llvm::Value* v1, llvm::Value* v2) { return pta->alias(v1,v2); }
      llvm::AliasResult aliasQuery(SVF::PointerAnalysis* pta, llvm::Value* v1, llvm::Value* v2);
      llvm::AliasResult aliasNodeQuery(SVF::NodeID node1, SVF::NodeID node2)
      {
        return _alias_set.connected(node1, node2) ? llvm::AliasResult::MayAlias : llvm::AliasResult::NoAlias;
      }
      
    private:
      llvm::Module *_module;
      ProgramGraph *_PDG;
      CallGraph *_call_graph;

      static unsigned int ProbeSearchDepth;

      int buildTreeForGlobalVar(llvm::Module &M);

      int expandNode(
          TreeNode *node,
          llvm::DIType *di_type = nullptr);

      int expandStructPtrNode( /* gep-based expansion */
          TreeNode *value_node,
          llvm::DIType *di_type = nullptr);

      int expandStructPtrNodeWithGep(
          TreeNode *cur_node,
          llvm::GetElementPtrInst *gep_i,
          std::set<TreeNode *> *leaf_nodes);

      int expandNonStructPtrNode( /* load-based expansion */
          TreeNode *value_node,
          llvm::DIType *di_type = nullptr);

      void addValueToTreeNode(
          TreeNode *tree_node, 
          llvm::Value *v);

      void printGlobalVarTrees(llvm::Module &M);

      drvana::Tree *retrieveGVStructTree(llvm::GlobalVariable *gv);
      drvana::TreeNode *retrieveGVStructTreeNode(
          llvm::GlobalVariable *gv,
          llvm::GetElementPtrInst *gep_i);

      int addGVInitializerStatus(llvm::Module &M);

      int analyzeGlobalVarDataAccessStatus(llvm::Module &M);      
      int markGlobalVarFieldDataReadTag(TreeNode *tree_node);
      int markGlobalVarFieldDataWriteTag(TreeNode *tree_node);

      int analyzeGlobalVarExternalFuncAccessStatus(llvm::Module &M);
      int markGlobalVarFieldFuncCallArgTag(TreeNode *tree_node);
      int markGlobalVarFieldFuncCallRetTag(llvm::Value *ret_v, llvm::Function *func);

      void printGlobalVarTypeTreeAccessStatus();
      void printGlobalVarTypeTreeAccessStatusHelper(TreeNode *tree_node);

      int identifyFuncPtr(
          llvm::Module &M,
          const std::string &struct_name,
          const std::string &func_name,
          std::set<llvm::Function *> &set,
          drvana::FuncType t);

      int identifyFuncPtrHelper(
          const std::string &struct_name,
          const std::string &func_name,
          std::set<llvm::Function *> &set,
          drvana::FuncType t,
          llvm::Constant *struct_init, 
          llvm::DIType *struct_di_type, 
          llvm::StructType *struct_type,
          unsigned depth);

      int identifyRecursiveTypeFuncs(
          std::set<llvm::Function *> &set,
          drvana::FuncType t);
          
      void markFunction(std::set<llvm::Function *> &set,
                        llvm::Function *f, drvana::FuncType t);
      
      int identifyMMIOStateVars();

      void printInitFuncs(void);
      void printExitFuncs(void);
      void printVFSFuncs(void);
      void printIOFuncs(void);
      void printIRQHandlers(void);
      void printUtilityFuncs(void);
      void printFuncs(void);

      std::set<llvm::GlobalVariable *> _global_vars;
      std::map<llvm::GlobalVariable *, Tree *> _gv_tree_map;
      std::set<llvm::GlobalVariable *> _state_vars;
      std::set<llvm::Instruction *> _insts;
      UnionFind _alias_set;

      // value-treenode map
      std::map<llvm::Value *, TreeNode *> _v_tn_reverse_map;

      std::set<llvm::Function *> _init_config_funcs;
      std::set<llvm::Function *> _exit_funcs;
      std::set<llvm::Function *> _vfs_funcs;
      std::set<llvm::Function *> _io_funcs;
      std::set<llvm::Function *> _irq_handlers;
      std::set<llvm::Function *> _utility_funcs;

      std::set<drvana::MMIOStateVariable *> _mmio_sv;
  };
}

#endif /* DRIVER_ANALYZER_H_ */