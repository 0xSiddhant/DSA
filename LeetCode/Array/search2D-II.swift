//
//  search2D-II.swift
//  DSA
//
//  Created by Siddhant Kumar on 23/12/26.
//
/*
 
 Given a 2D array matrix where each row is sorted in ascending order from left to right and each column is sorted in ascending order from top to bottom, write an efficient algorithm to search for a specific integer target in the matrix.
 
 */

import Foundation

// Time O(N+M) · 💾 Space O(1)
func search2D2(_ mat: [[Int]], target: Int) -> Bool {
    var row = 0, col = mat[0].count-1
    while (row < mat.count && col >= 0) {
        if (mat[row][col] == target) {
            return true
        } else if (mat[row][col] > target) {
            col -= 1
        } else {
            row += 1
        }
    }
    return false
}


func search2D2Demo() {
    let mat = [[1, 4, 7, 11, 15], [2, 5, 8, 12, 19], [3, 6, 9, 16, 22], [10, 13, 14, 17, 24], [18, 21, 23, 26, 30]]
    print(search2D2(mat, target: 5)) //Output: True
    print(search2D2(mat, target: 20)) //Output: False
}

#if !DSA_PACKAGE
let _: Void = search2D2Demo()
#endif
