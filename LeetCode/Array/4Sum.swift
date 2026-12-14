//
//  4Sum.swift
//  DSA
//
//  Created by Siddhant Kumar on 14/12/26.
//
/*
 
 Given an array nums of n integers, return an array of all the unique quadruplets [nums[a], nums[b], nums[c], nums[d]] such that:

 0 <= a, b, c, d < n
 a, b, c, and d are distinct.
 nums[a] + nums[b] + nums[c] + nums[d] == target
 You may return the answer in any order.
 
 https://leetcode.com/problems/4sum/
 
 */
import Foundation

func fourSum(_ nums: [Int], _ target: Int) -> [[Int]] {
    // Two Pointer Technique
    // TC = O(N3xlog(M)) | SC = O(2 x no. of the quadruplets)+O(N)
    // i + j + k + l = target (n^4) => l = target - (i + j + k) // reduced to (n^3)
//    var ansSet = Set<[Int]>()
//    let n = nums.count
//    for i in 0..<n {
//        for j in i+1..<n {
//            var set = Set<Int>()
//            for k in j+1..<n {
//                let sum = target - (nums[i] + nums[j] + nums[k])
//                if set.contains(sum) { // TC = O(log(M))
//                    ansSet.insert([nums[i], nums[j], nums[k], sum].sorted())
//                }
//                set.insert(nums[k])
//            }
//        }
//    }
//    var ans = [[Int]]()
//    ans = ansSet.map { $0 }
//    return ans
    
    // Two Pointer Technique  - Optimal Approach
    // TC = O(N3) + O(NlogN) => O(N3) | SC = O(no. of quadruplets)
    var arr = [[Int]]()
    let nums = nums.sorted()
    let n = nums.count
    for i in 0..<n {
        if i > 0 && nums[i] == nums[i-1] {
            continue
        }
        for j in i+1..<n {
            if j>i+1 && nums[j] == nums[j-1] {
                continue
            }
            var k = j+1, l = n-1
            while (k<l) {
                let sum = nums[i] + nums[j] + nums[k] + nums[l]
                if sum == target {
                    arr.append([nums[i], nums[j], nums[k], nums[l]])
                    k += 1
                    l -= 1
                    while (k<l && nums[k] == nums[k-1]) {
                        k += 1
                    }
                    while (l > k && nums[l] == nums[l+1]) {
                        l -= 1
                    }
                } else if sum > target {
                    l -= 1
                } else {
                    k += 1
                }
            }
        }
    }
    return arr
}


func fourSumDemo() {
    print(fourSum([1,0,-1,0,-2,2],0))
    //Output: [[-2,-1,1,2],[-2,0,0,2],[-1,0,0,1]]
    print(fourSum([2,2,2,2,2], 8))
    //Output: [[2,2,2,2]]
}

#if !DSA_PACKAGE
let _: Void = fourSumDemo()
#endif
