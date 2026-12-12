//
//  removeDuplicates.swift
//  DSA
//
//  Created by Siddhant Kumar on 11/12/26.
//
/*
 
 You are given an integer array nums sorted in non-decreasing order. Let k be the number of distinct elements in nums.

 Your task is to:

 Modify nums in-place so that its first k elements contain each distinct value exactly once, in sorted order.
 Return k.
 Only the first k elements of nums are checked. The remaining elements can have any value, and you do not need to change the length of the array.
 
 
 https://leetcode.com/problems/remove-duplicates-from-sorted-array/
 */
import Foundation

func removeDuplicates(_ nums: inout [Int]) -> Int {
    var i = 0;
    for j in 0..<nums.count {
        if (nums[j] != nums[i]) {
            nums[i+1] = nums[j]
            i += 1
        }
    }
    return i+1
}

func removeDuplicatesDemo() {
    var arr = [-2, 2, 4, 4, 4, 4, 5, 5]
    print(removeDuplicates(&arr))
    print(arr)

    arr = [0, 0, 3, 3, 5, 6]
    print(removeDuplicates(&arr))
    print(arr)
}

#if !DSA_PACKAGE
let _: Void = removeDuplicatesDemo()
#endif
