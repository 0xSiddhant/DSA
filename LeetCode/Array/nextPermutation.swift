//
//  nextPermutation.swift
//  DSA
//
//  Created by Siddhant Kumar on 15/12/26.
//
/*
 
 A permutation of an array of integers is an arrangement of its members into a sequence or linear order.
 
 For example, for arr = [1, 2, 3], the following are all the permutations of arr: [1, 2, 3], [1, 3, 2], [2, 1, 3], [2, 3, 1], [3, 1, 2], [3, 2, 1].
 The next permutation of an array of integers is the next lexicographically greater permutation of its integer. More formally, if all the permutations of the array are sorted in one container according to their lexicographical order, then the next permutation of that array is the permutation that follows it in the sorted container. If such arrangement is not possible, the array must be rearranged as the lowest possible order (i.e., sorted in ascending order).
 
 https://leetcode.com/problems/next-permutation/
 */
import Foundation

// Time O(n) · 💾 Space O(1)
func nextPermutation(_ nums: inout [Int]) {
    // Step 1
    // Largest Prefix Match
    // [2,1,5,4,3,0,0]
    var i = nums.count - 2
    var indx = -1
    while (i >= 0) {
        if nums[i] < nums[i+1] {
            indx = i // [1]
            break
        }
        i -= 1
    }
    
    // Edge Case - if no prefix found then its the final permutation so switch to inital one by reverse
    if indx == -1 {
        reverse(&nums, start: 0, end: nums.count-1)
        return
    }
    
    // Step 2
    // Find someone greater than nums[indx] but smallest one and swap it
    // [1] <> [3] > [2,3,5,4,1,0,0]
    i = nums.count - 1
    while (i > indx) {
        if nums[i] > nums[indx] {
            swap(arr: &nums, left: i, right: indx)
            break
        }
        i -= 1
    }
    
    // Step 3
    // Reverse the array from indx to n-1 to make it smallest
    // [2,3,0,0,1,4,5]
    reverse(&nums, start: indx+1, end: nums.count-1)
}

private func reverse(_ nums: inout [Int], start: Int, end: Int) {
    var i = start, j = end
    while(i < j) {
        swap(arr: &nums, left: i, right: j)
        i += 1
        j -= 1
    }
}

func nextPermutationDemo() {
    var arr = [1, 2, 3]
    nextPermutation(&arr)
    print(arr) // [1,3,2]
    arr = [1,1,5]
    nextPermutation(&arr)
    print(arr) // [1,5,1]
    arr = [3,2,1]
    nextPermutation(&arr)
    print(arr)
}

#if !DSA_PACKAGE
let _: Void = nextPermutationDemo()
#endif
