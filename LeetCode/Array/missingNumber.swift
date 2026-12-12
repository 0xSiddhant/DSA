//
//  missingNumber.swift
//  DSA
//
//  Created by Siddhant Kumar on 11/12/26.
//
/*
 Given an array nums containing n distinct numbers in the range [0, n], return the only number in the range that is missing from the array.
 
 https://leetcode.com/problems/missing-number/
 */

import Foundation

func missingNumber(_ nums: [Int]) -> Int {
    var sum = 0;
    for i in nums {
        sum += i
    }
    let n = nums.count
    let totalEle = (n*(n+1))/2
    return totalEle - sum
}

func missingNumberDemo() {
    print(missingNumber([0, 2, 3, 1, 4]))
}

#if !DSA_PACKAGE
let _: Void = missingNumberDemo()
#endif
