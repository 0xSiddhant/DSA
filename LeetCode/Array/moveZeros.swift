//
//  moveZeros.swift
//  DSA
//
//  Created by Siddhant Kumar on 11/12/26.
//
/*
 
 Given an integer array nums, move all 0's to the end of it while maintaining the relative order of the non-zero elements.
 
 Note that you must do this in-place without making a copy of the array.
 
 
 
 Example 1:
 
 Input:
 let nums: [Int] = [0, 1, 0, 3, 12]
 
 Output: [1,3,12,0,0]
 Example 2:
 
 Input:
 let nums: [Int] = [0]
 
 Output: [0]
 
 
 Constraints:
 
 1 <= nums.length <= 104
 -231 <= nums[i] <= 231 - 1
 
 https://leetcode.com/problems/move-zeroes/
 */
import Foundation

func moveZeroes(_ nums: inout [Int]) {
    var j = -1;
    for i in 0..<nums.count {
        if (nums[i] == 0) {
            j = i
            break
        }
    }
    if (j == -1) {
        return
    }
    for i in (j+1)..<nums.count {
        if (nums[i] != 0) {
            let temp = nums[i]
            nums[i] = nums[j]
            nums[j] = temp
            j += 1
        }
    }
}

func moveZeroesDemo() {
    var arr = [0, 1, 0, 3, 12]
    moveZeroes(&arr)
    print(arr)
    arr = [0]
    moveZeroes(&arr)
    print(arr)
}

#if !DSA_PACKAGE
let _: Void = moveZeroesDemo()
#endif
