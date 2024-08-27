#ifndef CONTROL_DEP_GRAPH_PASS_H_
#define CONTROL_DEP_GRAPH_PASS_H_
#include "ProgramGraph.hh"
#include "llvm/Analysis/PostDominators.h"

namespace drvana
{
  class ControlDependencyGraphPass : public llvm::FunctionPass
  {
  public:
    static char ID;
    ControlDependencyGraphPass() : llvm::FunctionPass(ID){};
    void getAnalysisUsage(llvm::AnalysisUsage &AU) const override;
    llvm::StringRef getPassName() const override { return "Control Dependency Graph"; }
    bool runOnFunction(llvm::Function &F) override;
    void addControlDepFromNodeToBB(Node &n, llvm::BasicBlock &bb);
    void addControlDepFromEntryNodeToEntryBlock(llvm::Function &F);
    void computeControlDependencies(llvm::Function &F);
  private:
    llvm::PostDominatorTree *_PDT;
  };
} // namespace drvana

#endif