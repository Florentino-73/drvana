#ifndef CALLGRAPHPASS_H
#define CALLGRAPHPASS_H

#include "LLVMEssentials.hh"
#include "CallGraph.hh"
#include <fstream> 
#include <vector>
#include <string>
#include <iterator>

namespace drvana
{
  class CallGraphPass : public llvm::ModulePass
  {
  public:
    static char ID;

    CallGraphPass(): llvm::ModulePass(ID){};
    bool runOnModule(llvm::Module &M) override;
    void getAnalysisUsage(llvm::AnalysisUsage &AU) const override;
    llvm::StringRef getPassName() const override 
    {
      return "Call Graph Pass"; 
    }
    CallGraph *getCallGraph() { return _callgraph; }
  
  private:
    llvm::Module *_module;
    CallGraph *_callgraph;
  };
}

#endif /* CALLGRAPHPASS_H */