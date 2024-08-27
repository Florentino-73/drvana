#ifndef CONTROL_FLOW_GRAPH_H_
#define CONTROL_FLOW_GRAPH_H_

#include "GenericGraph.hh"
#include "CallGraph.hh"

namespace drvana
{
  class ControlFlowGraph : public GenericGraph
  {
    public:
      ControlFlowGraph() = default;
      ControlFlowGraph(const ControlFlowGraph &) = delete;
      ControlFlowGraph(ControlFlowGraph &&) = delete;
      ControlFlowGraph &operator=(const ControlFlowGraph &) = delete;
      ControlFlowGraph &operator=(ControlFlowGraph &&) = delete;
      static ControlFlowGraph &getInstance()
      {
        static ControlFlowGraph cfg{};
        return cfg;
      }
      void build(llvm::Module &M) override;
      void connectControlFlowEdges(llvm::Module &M);
      bool isBuild() { return _is_build; }
      std::set<Node *> searchCallNodes(Node &start_node, std::string called_func_name);
      std::set<llvm::Instruction *> computeNodesBetweenPoints(llvm::Instruction &start, llvm::Instruction &end);

    private:
      bool _is_build = false;

  };
}

#endif /* CONTROL_FLOW_GRAPH_H_ */