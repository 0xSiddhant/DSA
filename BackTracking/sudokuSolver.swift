//
//  sudokuSolver.swift
//  DSA
//
//  Created by Siddhant Kumar on 29/12/26.
//
/*
 Write a program to solve a Sudoku puzzle by filling the empty cells.

 A sudoku solution must satisfy all of the following rules:

 Each of the digits 1-9 must occur exactly once in each row.
 Each of the digits 1-9 must occur exactly once in each column.
 Each of the digits 1-9 must occur exactly once in each of the 9 3x3 sub-boxes of the grid.
 The '.' character indicates empty cells.
 
 https://leetcode.com/problems/sudoku-solver/description/
 */

import Foundation

// Time: O(9^E), where E (<= 81) is the number of empty cells: each empty cell tries up to 9 digits.
//       (In practice far less, because canPlace prunes most digits early.)
// Space: O(E), for the recursion stack (one frame per empty cell)

// Pattern: backtracking. Fill the first empty cell with a digit that is legal right now, move on to the next empty cell, and if we get stuck, go back and try the next digit.
class SudokuSolver {
    // Swift can't loop over a Character range like Java's '1'...'9', so we use an array
    let digits: [Character] = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]

    func solveSudoku(_ board: inout [[Character]]) {
        _ = solve(&board) // "_ =" ignores the returned Bool
    }

    // Returns true once the whole board is filled. Each call handles exactly ONE empty cell,
    // the first one it finds, and recursion takes care of the rest.
    func solve(_ board: inout [[Character]]) -> Bool {
        for rowIndex in 0..<9 {
            for columnIndex in 0..<9 {
                if board[rowIndex][columnIndex] == "." {
                    for digit in digits {
                        if canPlace(board, rowIndex, columnIndex, digit) {
                            board[rowIndex][columnIndex] = digit // choose
                            if solve(&board) {                   // explore
                                return true
                            }
                            board[rowIndex][columnIndex] = "."   // undo
                        }
                    }
                    // All 9 digits failed here, so an earlier cell must have been filled wrongly.
                    // Returning false makes the previous call undo its digit and try the next one.
                    return false
                }
            }
        }
        // The loops finished without finding a "." so every cell is filled and valid: solved.
        // This is also the base case that stops the recursion.
        return true
    }

    // Is `digit` allowed at (rowIndex, columnIndex)? It must not already be in the same row,
    // the same column, or the same 3x3 box. Cost: O(9) for row+column, O(9) for the box.
    func canPlace(_ board: [[Character]], _ rowIndex: Int, _ columnIndex: Int, _ digit: Character) -> Bool {
        // Row and column check in one loop: board[rowIndex][position] walks the row,
        // board[position][columnIndex] walks the column
        for position in 0..<9 {
            if board[rowIndex][position] == digit || board[position][columnIndex] == digit {
                return false
            }
        }
        // 3x3 box check. Integer division snaps the index to its box's top-left corner:
        // e.g. row 7 -> (7 / 3) * 3 = 6, so the box covers rows 6...8 (same idea for columns)
        let startRow = (rowIndex / 3) * 3
        let startColumn = (columnIndex / 3) * 3
        for boxRow in startRow..<(startRow + 3) {
            for boxColumn in startColumn..<(startColumn + 3) {
                if board[boxRow][boxColumn] == digit {
                    return false
                }
            }
        }
        return true
    }
}

func sudokuSolverDemo() {
    var board: [[Character]] = [
        ["5","3",".",".","7",".",".",".","."],
        ["6",".",".","1","9","5",".",".","."],
        [".","9","8",".",".",".",".","6","."],
        ["8",".",".",".","6",".",".",".","3"],
        ["4",".",".","8",".","3",".",".","1"],
        ["7",".",".",".","2",".",".",".","6"],
        [".","6",".",".",".",".","2","8","."],
        [".",".",".","4","1","9",".",".","5"],
        [".",".",".",".","8",".",".","7","9"]
    ]
    SudokuSolver().solveSudoku(&board)
    board.forEach { print(String($0)) }
    // 534678912
    // 672195348
    // 198342567
    // 859761423
    // 426853791
    // 713924856
    // 961537284
    // 287419635
    // 345286179
}

#if !DSA_PACKAGE
let _: Void = sudokuSolverDemo()
#endif
