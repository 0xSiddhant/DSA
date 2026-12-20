//
//  aggressiveCows.swift
//  DSA
//
//  Created by Siddhant Kumar on 20/12/26.
//
/*
 LeetCode alt -> Magnetic Force Between Two Balls
 
 In the universe Earth C-137, Rick discovered a special form of magnetic force between two balls if they are put in his new invented basket. Rick has n empty baskets, the ith basket is at position[i], Morty has m balls and needs to distribute the balls into the baskets such that the minimum magnetic force between any two balls is maximum.
 
 Rick stated that magnetic force between two different balls at positions x and y is |x - y|.
 
 Given the integer array position and the integer m. Return the required force.
 
 https://leetcode.com/problems/magnetic-force-between-two-balls/
 
 */
import Foundation

// Time O(n log n + n log D), where D = max − min. · 💾 Space O(n) for the sorted copy
func maxDistance(_ position: [Int], _ m: Int) -> Int {
    if m > position.count {
        return -1
    }
    var arr = position.sorted()
    // the answer can't be less than 1 or more than max − min
    var left = 1, right = arr[arr.count-1] - arr[0]
    
    while (left <= right) {
        let mid = left + (right - left) / 2
        if canBePositioned(arr, m , mid) {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    return right
}

private func canBePositioned(_ position: [Int], _ m: Int, _ mid: Int) -> Bool {
    var mCount = 1, mLast = position[0]
    
    for i in 1..<position.count {
        if (position[i] - mLast >= mid) {
            mCount += 1
            mLast = position[i]
        }
        if mCount == m {
            return true;
        }
    }
    return false
}

func aggressiveCowsDemo() {
    print(maxDistance([1,2,3,4,7], 3)) // output 3
    print(maxDistance([5,4,3,2,1,1000000000], 2)) // output 999999999
    print(maxDistance([79,74,57,22], 4)) // output 5
}

#if !DSA_PACKAGE
let _: Void = aggressiveCowsDemo()
#endif
