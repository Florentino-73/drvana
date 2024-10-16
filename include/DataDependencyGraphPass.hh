#ifndef DATA_DEP_GRAPH_PASS_H_
#define DATA_DEP_GRAPH_PASS_H_
#include "ProgramGraph.hh"
#include "llvm/Analysis/MemoryDependenceAnalysis.h"
#include "llvm/Analysis/MemoryLocation.h"
#include "PTAWrapper.hh"

namespace drvana
{
  class DataDependencyGraphPass : public llvm::ModulePass
  {
  public:
    static char ID;
    DataDependencyGraphPass() : llvm::ModulePass(ID) {};
    void getAnalysisUsage(llvm::AnalysisUsage &AU) const override;
    llvm::StringRef getPassName() const override { return "Data Dependency Graph"; }
    bool runOnModule(llvm::Module &M) override;
    void addDefUseEdges(llvm::Instruction &inst);
    void addRAWEdges(llvm::Instruction &inst);
    void addAliasEdges(llvm::Instruction &inst);
    void addDefUseEdgesForGlobalVars(llvm::Module &M);
    llvm::AliasResult queryAliasUnderApproximate(llvm::Value &v1, llvm::Value &v2);

  private:
    llvm::MemoryDependenceResults *_mem_dep_res;
  };
} // namespace drvana

#endif