#ifndef TREE_H_
#define TREE_H_
#include "LLVMEssentials.hh"
#include "DebugInfoUtils.hh"
#include "PDGNode.hh"
#include "PDGEnums.hh"
#include "PDGUtils.hh"
#include "DataAccessState.hh"
#include "SVF-FE/PAGBuilder.h"
#include "SVF-FE/SVFIRBuilder.h"
#include "SVF-FE/LLVMUtil.h"
#include "SVF-FE/Graph2Json.h"
#include <set>

namespace drvana
{
  class Tree;
  class TreeNode : public Node
  {
    public:
      TreeNode(llvm::Value &val, GraphNodeType node_type) : Node(val, node_type) {};
      
      TreeNode(const TreeNode& tree_node); 
      
      TreeNode( llvm::DIType *di_type, 
                int depth, 
                TreeNode* parent_node, 
                Tree* tree,
                GraphNodeType node_type); 

      TreeNode( llvm::Function &f, 
                llvm::DIType *di_type, 
                int depth, 
                TreeNode* parent_node, 
                Tree* tree, 
                GraphNodeType node_type); 

      int expandNode(); // build child nodes and connect with them
      
      llvm::DILocalVariable *getDILocalVar() { return _di_local_var; }
      
      void insertChildNode(TreeNode *new_child_node) { _children.push_back(new_child_node); }
      void setParentTreeNode(TreeNode *parent_node) { _parent_node = parent_node; }
      void setDILocalVariable(llvm::DILocalVariable &di_local_var) { _di_local_var = &di_local_var; }
      void addAddrVar(llvm::Value &v) { _addr_vars.insert(&v); }
      
      void setCanOptOut(bool can_opt_out) { _can_opt_out = can_opt_out; }
      bool getCanOptOut() { return _can_opt_out; }
      
      std::vector<TreeNode *> &getChildNodes() { return _children; }
      int numOfChild() { return _children.size(); }
      std::unordered_set<llvm::Value *> &getAddrVars() { return _addr_vars; }
      
      void computeDerivedAddrVarsFromParent();

      TreeNode *getParentNode() { return _parent_node; }
      Tree *getTree() { return _tree; }
      int getDepth() { return _depth; }

      void addAccessTag(AccessTag acc_tag) { _acc_tag_set.insert(acc_tag); }
      std::set<AccessTag> &getAccessTags() { return _acc_tag_set; }

      bool isRootNode() {return _parent_node == nullptr;}
      bool isStructMember();

      bool hasReadAccess() { return _acc_tag_set.find(AccessTag::DATA_READ) != _acc_tag_set.end(); }
      bool hasWriteAccess() { return _acc_tag_set.find(AccessTag::DATA_WRITE) != _acc_tag_set.end(); }
      bool hasFuncArgAccess() { return _acc_tag_set.find(AccessTag::FUNC_ARG) != _acc_tag_set.end(); }
      bool hasFuncRetAccess() { return _acc_tag_set.find(AccessTag::FUNC_RET) != _acc_tag_set.end(); }
      bool hasAccess() { return (_acc_tag_set.size() != 0); }
      void setAccessInAtomicRegion() { _is_accessed_in_atomic_region = true; }
      bool isAccessedInAtomicRegion() { return _is_accessed_in_atomic_region; }
      
      void setAllocStr(std::string str) { _alloc_str = str; }
      std::string getAllocStr() { return _alloc_str; }
      void setDeallocStr(std::string str) { _dealloc_str = str; }
      std::string getDeallocStr() { return _dealloc_str; }
      
      bool isSeqPtr() { return _is_seq_ptr; }
      void setSeqPtr() { _is_seq_ptr = true; }
      void dump() override;

      bool isStruct() { return _is_struct_type; }
      bool isStructElement() 
      {
        if (_parent_node == nullptr) return false;    
        return _parent_node->isStruct();
      }
      void markNodeAsStructType() { _is_struct_type = true; }

      bool hasChildWithEleIdx(int idx);
      drvana::TreeNode* getChildWithEleIdx(int idx);
      void addChildWithEleIdx(TreeNode *new_child_node, int idx);
      int getStructEleIdx() { return _struct_ele_idx; }
      void setStructEleIdx(int i) { _struct_ele_idx = i; }

      void addFuncArgTag(drvana::CallArgTag *arg_tag) 
      { 
        _arg_tags.insert(arg_tag);
      }
      std::set<drvana::CallArgTag *>& getFuncArgTags() 
      {
        return _arg_tags;
      }
      void addReadTag(drvana::ReadTag *read_tag) 
      { 
        _read_tags.insert(read_tag);
      }
      std::set<drvana::ReadTag *>& getReadTag() 
      {
        return _read_tags;
      }
      void addFuncRetTag(drvana::CallRetTag *ret_tag) 
      { 
        _ret_tags.insert(ret_tag);
      }
      std::set<drvana::CallRetTag *>& getFuncRetTags() 
      {
        return _ret_tags;
      }
      void addWriteTag(drvana::WriteTag *write_tag) 
      { 
        _write_tags.insert(write_tag);
      }
      std::set<drvana::WriteTag *>& getWriteTag() 
      {
        return _write_tags;
      }

      void addValue(llvm::Value *v) { _values.insert(v); }
      bool hasValue() { return !_values.empty(); }
      std::unordered_set<llvm::Value *> &getValues() { return _values; }

      // alias
      void addAliasEdge(TreeNode *aliasNode) { aliasEdges.push_back(aliasNode); }
      void getAliasEdges(std::vector<TreeNode *> &edges) { edges = aliasEdges; }
      void setPointToSet(const SVF::PointsTo& pts) { pointToSet = pts; }
      SVF::PointsTo getPointToSet() { return pointToSet; }

      void print(llvm::raw_fd_ostream &output_file);
      void print();
      void printTypeNode(llvm::raw_fd_ostream &output_file, int indent);
      void printTypeNode(int indent);
      void printTreeNodeAccessInfo();

    public:
      bool is_shared = false;
      bool is_ioremap = false;
      bool is_user = false;
      bool is_sentinel = false; /* sentinel node */
      bool is_string = false;
      bool _is_seq_ptr = false; /* sequence pointer */
      std::set<std::string> annotations;

    private:
      Tree *_tree = nullptr;
      TreeNode *_parent_node = nullptr;
      int _depth = 0;
      llvm::DILocalVariable *_di_local_var = nullptr;
      std::vector<TreeNode *> _children; /* preserve element order in struct def */
      std::unordered_set<llvm::Value *> _addr_vars;
      std::set<AccessTag> _acc_tag_set;
      bool _is_accessed_in_atomic_region = false;
      bool _can_opt_out = false;

      // alias
      std::vector<TreeNode *> aliasEdges;
      SVF::PointsTo pointToSet;
      
      // FIXME: outdated
      std::string _alloc_str;
      std::string _dealloc_str;

      bool _is_value_node = false;
      bool _is_type_node = false;
      std::unordered_set<llvm::Value *> _values;

      /* struct element info for on-demand tree node expansion */
      bool _is_struct_type = false; /* if cur node repesents a struct (no ptr) */
      int _struct_ele_idx;   /* cur node's corresponding ele idx inside struct */

      /* info on function access */
      std::set<drvana::CallArgTag *> _arg_tags;
      std::set<drvana::ReadTag *> _read_tags;
      std::set<drvana::CallRetTag *> _ret_tags;
      std::set<drvana::WriteTag *> _write_tags;
  };

  class Tree
  {
  public:
    Tree() = default;
    Tree(llvm::Value &v) { _base_val = &v; }
    Tree(const Tree &src_tree);

    void setRootNode(TreeNode &root_node) { _root_node = &root_node; }
    void setTreeNodeType(GraphNodeType node_type) { _root_node->setNodeType(node_type); }
    TreeNode *getRootNode() const { return _root_node; }
    
    int size() { return _size; }
    void setSize(int size) { _size = size; }
    void increaseTreeSize() { _size++; }
    
    void print(llvm::raw_fd_ostream &output_file);
    void print();
    void printTypeTree(llvm::raw_fd_ostream &output_file);
    void printTypeTree();
    
    void build(int max_tree_depth = 6);
    llvm::Value *getBaseVal() { return _base_val; }
    void setBaseVal(llvm::Value &v) { _base_val = &v; }

    llvm::Function *getFunc() 
    { return (_root_node == nullptr ? nullptr : _root_node->getFunc()); }

    void addAccessForAllNodes(AccessTag acc_tag);

    bool isGlobalVariableTree() { return _is_gv; }
    void markTreeAsGlobalVariableTree() { _is_gv = true; }

  private:
    bool _is_gv = false; /* if _base_val is a gv */ 
    llvm::Value *_base_val;
    TreeNode *_root_node;
    int _size;
  };

} // namespace drvana

#endif