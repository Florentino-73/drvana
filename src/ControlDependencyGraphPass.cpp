#include "ControlDependencyGraphPass.hh"

char drvana::ControlDependencyGraphPass::ID = 0;

using namespace llvm;
bool drvana::ControlDependencyGraphPass::runOnFunction(Function &F)
{
  _PDT = &getAnalysis<PostDominatorTreeWrapperPass>().getPostDomTree();
  addControlDepFromEntryNodeToEntryBlock(F);
  computeControlDependencies(F);
  return false;
}

void drvana::ControlDependencyGraphPass::addControlDepFromNodeToBB(Node &n, BasicBlock &BB)
{
  ProgramGraph &g = ProgramGraph::getInstance();
  for (auto &inst : BB)
  {
    Node* inst_node = g.getNode(inst);
    // TODO: a special case when gep is used as a operand in load. Fix later
    if (inst_node != nullptr)
      n.addNeighbor(*inst_node, EdgeType::CONTROL);
     // assert(inst_node != nullptr && "cannot find node for inst\n");
  }
}

void drvana::ControlDependencyGraphPass::addControlDepFromEntryNodeToEntryBlock(Function &F)
{
  ProgramGraph &g = ProgramGraph::getInstance();
  FunctionWrapper* func_w = g.getFuncWrapperMap()[&F];
  addControlDepFromNodeToBB(*func_w->getEntryNode(), F.getEntryBlock());
}

void drvana::ControlDependencyGraphPass::computeControlDependencies(Function &F)
{
  ProgramGraph &g = ProgramGraph::getInstance();
  for (auto &BB : F)
  {
    for (auto succ_iter = succ_begin(&BB); succ_iter != succ_end(&BB); succ_iter++)
    {
      BasicBlock *succ_bb = *succ_iter;
      if (&BB == &*succ_bb || !_PDT->dominates(&*succ_bb, &BB))
      {
        // get terminator and connect with the dependent block
        Instruction *terminator = BB.getTerminator();
        if (BranchInst *bi = dyn_cast<BranchInst>(terminator))
        {
          if (!bi->isConditional() || !bi->getCondition())
            break;
          Node* cond_node = g.getNode(*bi->getCondition());
          if (!cond_node)
            break;

          BasicBlock *nearestCommonDominator = _PDT->findNearestCommonDominator(&BB, succ_bb);
          if (nearestCommonDominator == &BB)
            addControlDepFromNodeToBB(*cond_node, *succ_bb);

          for (auto *cur = _PDT->getNode(&*succ_bb); cur != _PDT->getNode(nearestCommonDominator); cur = cur->getIDom())
          {
            addControlDepFromNodeToBB(*cond_node, *cur->getBlock());
          }
        }
      }
    }
  }
}

void drvana::ControlDependencyGraphPass::getAnalysisUsage(AnalysisUsage &AU) const
{
  AU.addRequired<PostDominatorTreeWrapperPass>();
  AU.setPreservesAll();
}

static RegisterPass<drvana::ControlDependencyGraphPass>
    CDG("cdg", "Control Dependency Graph Construction", false, true);
