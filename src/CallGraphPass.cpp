#include "CallGraphPass.hh"

char drvana::CallGraphPass::ID = 0;

using namespace llvm;

void drvana::CallGraphPass::getAnalysisUsage(llvm::AnalysisUsage &AU) const
{
  AU.setPreservesAll();
}

bool drvana::CallGraphPass::runOnModule(llvm::Module &M)
{
  llvm::errs() << "Call Graph Pass.\n";

  _module = &M;
  _callgraph = &drvana::CallGraph::getInstance();

  if (!_callgraph->isBuild())
    _callgraph->build(M);
  
  _callgraph->dump();

  return false;
}

static RegisterPass<drvana::CallGraphPass>
    CallGraphPass("callgraph", "Driver Call Graph Construction", false, true);