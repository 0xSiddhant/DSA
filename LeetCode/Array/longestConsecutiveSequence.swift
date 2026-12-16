//
//  longestConsecutiveSequence.swift
//  DSA
//
//  Created by Siddhant Kumar on 16/12/26.
//
/*
 
 Given an unsorted array of integers nums, return the length of the longest consecutive elements sequence.
 
 You must write an algorithm that runs in O(n) time.
 
 https://leetcode.com/problems/longest-consecutive-sequence/description/
 
 */
import Foundation

// Time O(N) + O(2xN) ~ O(3xN), · 💾 Space O(N) 
func longestConsecutive(_ nums: [Int]) -> Int {
    let set = Set(nums)
    var best = 0, cnt = 0
    
    for s in set {
        if set.contains(s-1) {
            continue
        }
        var cur = s
        cnt = 1
        while set.contains(cur+1) {
            cur = cur + 1
            cnt += 1
        }
        best = max(cnt, best)
    }
    return best
}

func longestConsecutiveDemo() {
    print(longestConsecutive([100,4,200,1,3,2])) // 4
    print(longestConsecutive([])) // 0
}

#if !DSA_PACKAGE
let _: Void = longestConsecutiveDemo()
#endif
