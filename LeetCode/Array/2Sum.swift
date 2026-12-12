//
//  2Sum.swift
//  DSA
//
//  Created by Siddhant Kumar on 12/12/26.
//
/*
 
 You are given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target.
 
 You may assume that each input would have exactly one solution, and you may not use the same element twice.
 
 You can return the answer in any order.
 
 Example 1:
 Input: nums = [2,7,11,15], target = 9
 Output: [0,1]
 
 https://leetcode.com/problems/two-sum/
 
 */
import Foundation

// Time O(n) · 💾 Space O(N)
func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var valueIndexMap = [Int: Int]()
    
    for i in 0..<nums.count {
        
        if let index = valueIndexMap[target - nums[i]] {
            return [index, i]
        }
        
        valueIndexMap[nums[i]] = i
    }
    
    return []
}


// For index -> need to use 2D array for perserving index
// Time O(N) + O(N*logN), · 💾 Space O(1) because of the external data structure created to store the array elements along with their indices
func twoSumGreeedyApproach(_ nums: [Int], _ target: Int) -> Bool {
    let newArr = nums.sorted()
    var i = 0, j = nums.count - 1
    
    while (i < j) {
        let sum = newArr[i] + newArr[j]
        if sum == target {
            return true
        } else if sum > target {
            j -= 1
        } else {
            i += 1
        }
    }
    return false
}

func twoSumDemo() {
    print(twoSum([2,7,11,15], 9))
    print(twoSum([3,2,4], 6))
    print(twoSumGreeedyApproach([2,7,11,15], 9))
    print(twoSumGreeedyApproach([3,2,4], 6))
}

#if !DSA_PACKAGE
let _: Void = twoSumDemo()
#endif
