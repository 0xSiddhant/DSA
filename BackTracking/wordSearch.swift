//
//  wordSearch.swift
//  DSA
//
//  Created by Siddhant Kumar on 28/12/26.
//
/*
 Given an m x n grid of characters board and a string word, return true if word exists in the grid.
 
 Input: board = [["A","B","C","E"],["S","F","C","S"],["A","D","E","E"]], word = "ABCCED"
 Output: true
 
 Pattern: DFS on a grid with backtracking.

 https://leetcode.com/problems/word-search/description/
 */
import Foundation

func exist(_ board: [[Character]], _ word: String) -> Bool {
    var letterGrid = board
    let wordLetters = Array(word)
    
    func matchesWord(rowIndex: Int, columnIndex: Int, letterIndex: Int) -> Bool {
        if letterIndex == wordLetters.count { return true }
        
        guard rowIndex >= 0, rowIndex < letterGrid.count,
              columnIndex >= 0, columnIndex < letterGrid[rowIndex].count,
              letterGrid[rowIndex][columnIndex] == wordLetters[letterIndex] else {
            return false
        }
        
        let savedLetter = letterGrid[rowIndex][columnIndex]
        // Blank out this cell so the path can't step back onto it: a letter may be used only once per word.
        // " " never equals a real letter, so any revisit fails the match check above.
        letterGrid[rowIndex][columnIndex] = " "
        
        let nextLetterIndex = letterIndex + 1
        // Check all four possible directions (down, up, left, right)
        let isWordFound =
        matchesWord(rowIndex: rowIndex + 1, columnIndex: columnIndex, letterIndex: nextLetterIndex) ||
        matchesWord(rowIndex: rowIndex - 1, columnIndex: columnIndex, letterIndex: nextLetterIndex) ||
        matchesWord(rowIndex: rowIndex, columnIndex: columnIndex + 1, letterIndex: nextLetterIndex) ||
        matchesWord(rowIndex: rowIndex, columnIndex: columnIndex - 1, letterIndex: nextLetterIndex)
        
        letterGrid[rowIndex][columnIndex] = savedLetter // restore
        return isWordFound
    }
    
    for rowIndex in letterGrid.indices {
        for columnIndex in letterGrid[rowIndex].indices {
            if matchesWord(rowIndex: rowIndex, columnIndex: columnIndex, letterIndex: 0) {
                return true
            }
        }
    }
    return false
}

func wordSearchDemo() {
    let board: [[Character]] = [["A","B","C","E"],["S","F","C","S"],["A","D","E","E"]]
    print(exist(board, "ABCCED")) // true
    print(exist(board, "SEE")) // true
    print(exist(board, "ABCB")) // false
}

#if !DSA_PACKAGE
let _: Void = wordSearchDemo()
#endif
