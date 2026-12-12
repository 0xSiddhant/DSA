//
//  3Sum.swift
//  DSA
//
//  Created by Siddhant Kumar on 12/12/26.
//
/*
 
 https://leetcode.com/problems/3sum/
 
 */
import Foundation

func threeSum(_ nums: [Int]) -> [[Int]] {
    /// Brute Force: n^3
    //    var ansSet = Set<[Int]>()
    //    for i in 0..<nums.count {
    //        for j in (i + 1)..<nums.count {
    //            for k in (j + 1)..<nums.count {
    //                if nums[i] + nums[j] + nums[k] == 0 {
    //                    ansSet.insert([nums[i], nums[j] ,nums[k]].sorted())
    //                }
    //            }
    //        }
    //    }
    //    var ansArr = [[Int]]()
    //    for ans in ansSet {
    //        ansArr.append(ans)
    //    }
    //    return ansArr
    
    /// Two Pointer Technique: O(n^2) | s-O(n)
    // a + b + c = 0  => c = 0 - (a + b)
    //    var ansSet = Set<[Int]>()
    //    for i in 0..<nums.count {
    //        var elementSet = Set<Int>()
    //        for j in (i + 1)..<nums.count {
    //            let element = -(nums[i] + nums[j])
    //            if elementSet.contains(element) {
    //                ansSet.insert([nums[i], nums[j], element].sorted())
    //            }
    //            elementSet.insert(nums[j])
    //        }
    //    }
    //    var ansArr = [[Int]]()
    //    for ans in ansSet {
    //        ansArr.append(ans)
    //    }
    //    return ansArr
    
    /// Advance Approach
    // Two Pointer Technique | n(logn) + O(n^2)
    let sortedNum = nums.sorted()
    var ansArr = [[Int]]()
    for i in 0..<sortedNum.count {
        if i > 0 && sortedNum[i] == sortedNum[i-1] {
            continue
        }
        var j = i + 1
        var k = sortedNum.count - 1
        while (j<k) {
            let sum = sortedNum[i] + sortedNum[j] + sortedNum[k]
            if sum < 0 {
                j += 1
            } else if sum > 0 {
                k -= 1
            } else {
                ansArr.append([sortedNum[i], sortedNum[j], sortedNum[k]])
                j += 1
                k -= 1
                while (j < k && sortedNum[j] == sortedNum[j-1]) {
                    j += 1
                }
                while (j < k && sortedNum[k] == sortedNum[k+1]) {
                    k -= 1
                }
            }
        }
    }
    return ansArr
}

func threeSumDemo() {
    print(threeSum([2, -2, 0, 3, -3, 5]))
    //Output: [[-2, 0, 2], [-3, -2, 5], [-3, 0, 3]]
    print(threeSum([2, -1, -1, 3, -1]))
    //Output: [[-1, -1, 2]]
}

#if !DSA_PACKAGE
let _: Void = threeSumDemo()
#endif
