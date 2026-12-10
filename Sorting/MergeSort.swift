//
//  File.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//

import Foundation

func mergeSort(arr: [Int]) -> [Int] {
    var arr = arr
    divide(arr: &arr, start: 0, end: arr.count-1)
    return arr
}

private func divide(arr: inout [Int], start: Int, end: Int) {
    if (start >= end) {
        return
    }
    let mid = (start + end ) / 2
    divide(arr: &arr, start: start, end: mid)
    divide(arr: &arr, start: mid + 1, end: end)
    conquer(arr: &arr, start: start, mid: mid, end: end)
}

private func conquer(arr: inout [Int], start: Int, mid: Int, end: Int) {
    var temp: [Int] = [];
    var left = start
    var right = mid + 1
    
    while (left <= mid && right <= end) {
        if arr[left] <= arr[right] {
            temp.append(arr[left])
            left += 1
        } else {
            temp.append(arr[right])
            right += 1
        }
    }
    while (left <= mid) {
        temp.append(arr[left])
        left += 1
    }
    while (right <= end) {
        temp.append(arr[right])
        right += 1
    }
    
    for offset in 0..<temp.count {
        arr[start + offset] = temp[offset]
    }
}
