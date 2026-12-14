//
//  sortColors.swift
//  DSA
//
//  Created by Siddhant Kumar on 14/12/26.
//
/*
 
 You are given an array nums with n objects colored red, white, or blue, sort them in-place so that objects of the same color are adjacent, with the colors in the order red, white, and blue.
 
 We will use the integers 0, 1, and 2 to represent the color red, white, and blue, respectively.
 
 You must solve this problem without using the library's sort function.
 
 /// Dutch National Flag Algorithm -> 3 Pointer Approach
 */
import Foundation

// Time O(n) · 💾 Space O(1)
func sortColors(_ nums: inout [Int]) {
    var low = 0, mid = 0, high = nums.count - 1
    
    while(mid <= high) {
        if (nums[mid] == 0) {
            let temp = nums[mid]
            nums[mid] = nums[low]
            nums[low] = temp
            low += 1
            mid += 1
        } else if nums[mid] == 1 {
            mid += 1
        } else if nums[mid] == 2 {
            let temp = nums[mid]
            nums[mid] = nums[high]
            nums[high] = temp
            high -= 1
        }
    }
}


func sortColorsDemo() {
    var arr = [2,0,2,1,1,0]
    sortColors(&arr)
    print(arr)
    arr = [1, 0, 2, 1, 0]
    sortColors(&arr)
    print(arr)
}

#if !DSA_PACKAGE
let _: Void = sortColorsDemo()
#endif
