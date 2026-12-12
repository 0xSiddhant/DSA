//
//  rotateArrayRight.swift
//  DSA
//
//  Created by Siddhant Kumar on 11/12/26.
//
/*
 
 Given an integer array nums, rotate the array to the right by k steps, where k is non-negative.
 
 Example 1:
 
 Input: nums = [1,2,3,4,5,6,7], k = 3
 Output: [5,6,7,1,2,3,4]
 
 https://leetcode.com/problems/rotate-array/
 
 */
import Foundation

// Time O(n) · 💾 Space O(1)
func rotateRight(_ nums: inout [Int], _ k: Int) {
    let n = nums.count
    let k = k % n
    if k == 0 { return }
    nums.reverse()                    // reverse the whole array
    nums[0..<k].reverse()             // reverse the first k elements
    nums[k..<n].reverse()             // reverse the remaining n-k elements
}

func rotateRightDemo() {
    var arr = [1,2,3,4,5,6,7]
    rotateRight(&arr, 3)
    print(arr)
    arr = [-1,-100,3,99]
    rotateRight(&arr, 2)
    print(arr)
}

#if !DSA_PACKAGE
let _: Void = rotateRightDemo()
#endif
