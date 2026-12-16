//
//  MergeSort.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//
/*
Merge Sort is a powerful sorting algorithm that follows the divide-and-conquer approach. The array is divided into two equal halves until each sub-array contains only one element. Each pair of smaller sorted arrays is then merged into a larger sorted array.

The algorithm consists of two main functions:

merge():This function merges the two halves of the array, assuming both parts are already sorted.
mergeSort():This function divides the array into 2 parts: low to mid and mid+1 to high where, low is the leftmost index of the array, high is the rightmost index of the array, and mid is the middle index of the array.
 
Complexity Analysis:
Time Complexity: O(nlogn). At each step, we divide the whole array, which takes logn steps, and we assume n steps are taken to sort the array. So, the overall time complexity is nlogn.

Space Complexity: O(n). We are using a temporary array to store elements in sorted order.
*/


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
    var temp: [Int] = []; // (mid - low) + (high - mid + 1) = high - low + 1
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
