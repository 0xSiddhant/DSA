# DSA

Data Structures & Algorithms practice problems, written in Java, C++ and Swift.

The repo is also a Swift package (`Package.swift`) so the whole tree opens in Xcode
(`xed .`). Every root-level folder is picked up automatically as a resource of the
`DSA` target, so a new topic folder needs no manifest change. The solution files
(`.java`, `.cpp` and `.swift`) inside those folders are bundled, not compiled by the package.

## Topics

| Folder | Topic |
| --- | --- |
| `AVL_Tree` | AVL trees |
| `BackTracking` | Backtracking |
| `binaryTree`, `binaryTree_Advance` | Binary trees |
| `Bitmasking` | Bit manipulation |
| `BST` | Binary search trees |
| `DP` | Dynamic programming |
| `genericTree` | Generic trees |
| `Graph` | Graphs (incl. Kruskal with DSU) |
| `HashMaps` | Hash maps |
| `Heap` | Heaps |
| `linkedList` | Linked lists |
| `Recursion` | Recursion |
| `Search` | Searching & sorting |
| `SegmentTree` | Segment trees |
| `Stack & Queue` | Stacks & queues |
| `Tries` | Tries |

## Running a solution

```sh
# Java
javac Folder/File.java && java -cp Folder File

# Swift
swiftc Folder/file.swift -o /tmp/out && /tmp/out

# C++
g++ -std=c++17 Folder/file.cpp -o /tmp/out && /tmp/out
```

## Building the package

```sh
swift build
```
