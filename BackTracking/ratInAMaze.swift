//
//  ratInAMaze.swift
//  DSA
//
//  Created by Siddhant Kumar on 28/12/26.
//
/*
 Given a grid of dimensions n x n. A rat is placed at coordinates (0, 0) and wants to reach at coordinates (n-1, n-1).
 
 Find all possible paths that rat can take to travel from (0, 0) to (n-1, n-1). The directions in which rat can move are 'U' (up) , 'D' (down) , 'L' (left) , 'R' (right).
 
 The value 0 in grid denotes that the cell is blocked and rat cannot use that cell for travelling, whereas value 1 represents that rat can travel through the cell. If the cell (0, 0) has 0 value, then mouse cannot move to any other cell.
 
 Note :
 
 In a path no cell can be visited more than once.
 If there is no possible path then return empty vector.
 
 */
import Foundation

// Time: O(n² · 3^(n²)) | Space: O(n²)
func findPath(_ grid: [[Int]]) -> [String] {
    let lastIndex = grid.count - 1
    var openCells = grid
    var allPaths: [String] = []
    
    func explore(_ row: Int, _ column: Int, _ currentPath: String) {
        // Outside the grid, blocked or already visited
        if row < 0 || column < 0 || row > lastIndex || column > lastIndex
            || openCells[row][column] == 0 {
            return
        }
        // Reached the destination
        if row == lastIndex && column == lastIndex {
            allPaths.append(currentPath)
            return
        }
        
        openCells[row][column] = 0 // mark as visited
        explore(row + 1, column, currentPath + "D")
        explore(row, column - 1, currentPath + "L")
        explore(row, column + 1, currentPath + "R")
        explore(row - 1, column, currentPath + "U")
        openCells[row][column] = 1 // restore
    }
    
    explore(0, 0, "")
    return allPaths
}

func ratInAMazeDemo() {
    print(findPath([[1, 0, 0, 0], [1, 1, 0, 1], [1, 1, 0, 0], [0, 1, 1, 1]])) // ["DDRDRR", "DRDDRR"]
    print(findPath([[1, 0], [1, 0]])) // []
}

#if !DSA_PACKAGE
let _: Void = ratInAMazeDemo()
#endif
