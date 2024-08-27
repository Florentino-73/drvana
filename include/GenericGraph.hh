#ifndef _GENERIC_GRAPH_H_
#define _GENERIC_GRAPH_H_
#include "LLVMEssentials.hh"
#include "PDGNode.hh"
#include "PDGEdge.hh"
#include "PDGEnums.hh"
#include <unordered_map>
#include <map>
#include <set>

namespace drvana
{
  class GenericGraph
  {
  public:
    typedef std::unordered_map<llvm::Value *, Node *> ValueNodeMap;
    typedef std::set<Edge *> EdgeSet;
    typedef std::set<Node *> NodeSet;
    ValueNodeMap::iterator val_node_map_begin() { return _val_node_map.begin(); }
    ValueNodeMap::iterator val_node_map_end() { return _val_node_map.end(); }
    GenericGraph() = default;
    NodeSet::iterator begin() { return _node_set.begin(); }
    NodeSet::iterator end() { return _node_set.end(); }
    NodeSet::iterator begin() const { return _node_set.begin(); }
    NodeSet::iterator end() const { return _node_set.end(); }
    virtual void build(llvm::Module &M) = 0;
    void addEdge(Edge &e) { _edge_set.insert(&e); }
    void addNode(Node &n) { _node_set.insert(&n); }
    Node *getNode(llvm::Value &v);
    bool hasNode(llvm::Value &v);
    int numEdge() { return _edge_set.size(); }
    int numNode() { return _val_node_map.size(); }
    void setIsBuild() { _is_build = true; }
    bool isBuild() { return _is_build; }
    bool canReach(drvana::Node &src, drvana::Node &dst);
    bool canReach(drvana::Node &src, drvana::Node &dst, 
                  std::set<EdgeType> &exclude_edge_types);
    std::set<Node *> findNodesReachedByEdge(Node &src, EdgeType edge_type);
    std::set<Node *> findNodesReachedByEdges(Node &src, 
                                             std::set<EdgeType> &edge_types, 
                                             bool is_backward = false);
    ValueNodeMap &getValueNodeMap() { return _val_node_map; }

  protected:
    ValueNodeMap _val_node_map;
    EdgeSet _edge_set;
    NodeSet _node_set;
    bool _is_build = false;
  };
}

#endif