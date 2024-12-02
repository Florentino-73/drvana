# DriverAnalyzerPass

## 运行

```shell
./run.sh
```

## 主要文件

别名分析主要涉及的文件包括：

- `DriverAnalyzerPass.cpp`
- `AliasAnalysis.cpp`
- `Tree.cpp`

## 主要函数

### `getPointToSet`

获取给定值的 `point-to set`。

```cpp
const PointsTo& drvana::DriverAnalyzerPass::getPointToSet(llvm::Value *V, llvm::Module &M)
{
  PTAWrapper &ptaw = PTAWrapper::getInstance();
  if (!ptaw.hasPTASetup())
    ptaw.setupPTA(M);

  AndersenWaveDiff *ander = ptaw.getAndersenWaveDiff();
  NodeID node = ander->getPAG()->getValueNode(V);

  return ander->getPts(node);
}
```

### `handleTreeNodeAliases`

比较树中所有节点的 `point-to sets`，如果发现交集则添加别名边。

```cpp
void drvana::DriverAnalyzerPass::handleTreeNodeAliases(TreeNode *root, llvm::Module &M) 
{
    if (!root) return;

    std::queue<TreeNode *> node_queue;
    node_queue.push(root);

    std::vector<TreeNode *> nodes;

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

    for (size_t i = 0; i < nodes.size(); ++i) 
    {
        for (size_t j = i + 1; j < nodes.size(); ++j) 
        {
            std::set<NodeID> pts1 = nodes[i]->getMergedPointToSet(M);
            std::set<NodeID> pts2 = nodes[j]->getMergedPointToSet(M);

            if (pts1.empty() || pts2.empty()) 
            {
                continue;
            }

            if (haveIntersection(pts1, pts2)) 
            {
                errs() << "Intersection detected between nodes " << i << " and " << j << "\n";
                addAliasEdge(nodes[i], nodes[j]);
            }
        }
    }
}
```

### `addAliasEdge`

为 Vt-tree 中的别名节点添加别名边。

```cpp
void drvana::DriverAnalyzerPass::addAliasEdge(TreeNode *node1, TreeNode *node2) 
{
    node1->addAliasEdge(node2);
    node2->addAliasEdge(node1);
}
```

### `haveIntersection`

检查两个 `point-to sets` 是否有交集。

```cpp
bool drvana::DriverAnalyzerPass::haveIntersection(const PointsTo &pts1, const PointsTo &pts2)
{
  for (PointsTo::iterator it = pts1.begin(), eit = pts1.end(); it != eit; ++it)
  {
    if (pts2.test(*it))
      return true;
  }
  return false;
}
```

### `printPointToInfo` 函数

该函数用于打印节点的 `point-to` 信息。

```cpp
void drvana::DriverAnalyzerPass::printPointToInfo(TreeNode *node, llvm::Module &M) 
{
    if (!node) return;

    std::queue<TreeNode *> node_queue;
    node_queue.push(node);

    while (!node_queue.empty()) 
    {
        TreeNode *current_node = node_queue.front();
        node_queue.pop();

        errs() << "Node at depth " << current_node->getDepth() << ":\n";

        std::set<NodeID> pts = current_node->getMergedPointToSet(M);
        if (pts.empty()) 
        {
            errs() << "  No point-to information available.\n";
        } 
        else 
        {
            errs() << "  Points-to Node IDs: ";
            for (const auto &nodeID : pts) 
            {
                errs() << nodeID << " ";
            }
            errs() << "\n";
        }

        for (auto &child : current_node->getChildNodes()) 
        {
            node_queue.push(child);
        }
    }
}
```

