//
//  maxSubArray.swift
//  DSA
//
//  Created by Siddhant Kumar on 15/12/26.
//
/*
 
 Given an integer array nums, find the subarray with the largest sum, and return its sum.
 
 
 
 Example 1:
 
 Input: nums = [-2,1,-3,4,-1,2,1,-5,4]
 Output: 6
 Explanation: The subarray [4,-1,2,1] has the largest sum 6.
 
 https://leetcode.com/problems/maximum-subarray/
 */
import Foundation

func maxSubArray(_ nums: [Int]) -> Int {
    // Brute Force
    // Time O(n^3) -- near n^3 · 💾 Space O(1)
    //    var sum = Int.min
    //    for i in 0..<nums.count {
    //        for j in i..<nums.count {
    //            var count = 0
    //            for k in i...j {    // iterating on all possible subarray
    //                count += nums[k]
    //            }
    //            sum = max(sum, count)
    //        }
    //    }
    //    return sum
    
    // Better Approach
    // Time O(n^2) -- near n^2 · 💾 Space O(1)
//    var sum = Int.min
//    for i in 0..<nums.count {
//        var count = 0
//        for j in i..<nums.count {
//            count += nums[j]
//            sum = max(sum, count)
//        }
//    }
//    return sum
    
    // Optimal Approach
    // Kadane's Algorithm
    // Time O(n) · 💾 Space O(1)
    var maxi = Int.min, sum = 0
    for i in 0..<nums.count {
        sum += nums[i]
        maxi = max(sum, maxi)
        
        if (sum < 0) {
            sum = 0
        }
    }
    return maxi
}

func maxSubArrayRange(_ nums: [Int]) -> (Int, Int) {
    var maxi = Int.min, sum = 0
    var start = -1, end = -1 // contains sub-array position
    var startI = 0
    for i in 0..<nums.count {
        if (sum == 0) {
            startI = i
        }
        sum += nums[i]
        if sum > maxi {
            maxi = sum
            start = startI
            end = i
        }
        
        if (sum < 0) {
            sum = 0
        }
    }
    return (start, end)
}

func maxSubArrayDemo() {
    print(maxSubArray([-2,1,-3,4,-1,2,1,-5,4]))
    print(maxSubArrayRange([-2,1,-3,4,-1,2,1,-5,4]))
    // Output: 6 -- [4,-1,2,1]
    print(maxSubArray([5,4,-1,7,8]))
    print(maxSubArrayRange([5,4,-1,7,8]))
    //Output: 23 -- [5,4,-1,7,8]
}

#if !DSA_PACKAGE
let _: Void = maxSubArrayDemo()
#endif
