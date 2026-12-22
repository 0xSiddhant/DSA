//
//  search2D-I.swift
//  DSA
//
//  Created by Siddhant Kumar on 23/12/26.
//
/*
 
 Given a 2-D array mat where the elements of each row are sorted in non-decreasing order, and the first element of a row is greater than the last element of the previous row (if it exists), and an integer target, determine if the target exists in the given mat or not.

 */

import Foundation

// Time O(log(N*M)) · 💾 Space O(1)
func search2D1(_ mat: [[Int]], target: Int) -> Bool {
    var left = 0, right = (mat.count * mat[0].count) - 1
    while(left <= right) {
        let mid = left + (right - left) / 2
        let row = mid / mat[0].count
        let col = mid % mat[0].count
        
        if (mat[row][col] == target) {
            return true
        } else if (mat[row][col] > target) {
            right = mid - 1
        } else {
            left = mid + 1
        }
    }
    return false
}


func search2D1Demo() {
    print(search2D1([[1, 2, 3, 4], [5, 6, 7, 8], [9, 10, 11, 12]], target: 8)) //Output: True
    print(search2D1([[1, 2, 4], [6, 7, 8], [9, 10, 34]], target: 78)) //Output: False
}

#if !DSA_PACKAGE
let _: Void = search2D1Demo()
#endif
