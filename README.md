# DSA

Data Structures & Algorithms practice problems, written in Java, C++ and Swift.

The repo is also a Swift package (`Package.swift`) so the whole tree opens in Xcode
(`xed .`). Every root-level folder is picked up automatically as a resource of the
`DSA` target, so a new topic folder needs no manifest change. Folders that contain `.swift` files
are compiled into the `DSA` target (call your functions from `DSA.swift`); folders with only
`.java`/`.cpp` files are bundled as resources, not compiled.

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

Run these from the repo root. Quote folder names that contain spaces (e.g. `"Stack & Queue"`).

### Java

```sh
# Single file with a main method (no package line)
java Search/BinarySearch.java

# Folder with several files (e.g. Graph/Runner.java uses Graph.java)
mkdir -p /tmp/out && javac -d /tmp/out Graph/*.java && java -cp /tmp/out Runner

# File with a `package` line: run it by its full name
javac -d /tmp/out SegmentTree/*.java && java -cp /tmp/out com.ds.segmentTree.Runner
```

### C++

```sh
mkdir -p /tmp/out && g++ -std=c++17 Graph/kruskal_using_DSU.cpp -o /tmp/out/kruskal && /tmp/out/kruskal
```

### Swift

```sh
# Run a standalone file as a script
swift Folder/file.swift

# Files that use shared helpers (HelperFunction.swift): run through the helper script
./run.sh Folder/file.swift

# Or compile first
mkdir -p /tmp/out && swiftc Folder/file.swift -o /tmp/out/app && /tmp/out/app

# Or run through the package (calls whatever DSA.swift's main() does)
swift run DSA
```

Note: `swift file.swift` only prints something if the file has top-level code (like a bare
`print(...)`), but top-level code isn't allowed inside the package. Files in the package, such as
`Sorting/MergeSort.swift`, are called from `DSA.swift` and run with `swift run DSA`.

## Building the package

```sh
swift build
```
