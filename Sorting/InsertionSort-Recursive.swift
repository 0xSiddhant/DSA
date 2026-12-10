//
//  File.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//

import Foundation

func insertionSort(arr: [Int]) -> [Int] {
    var arr = arr
    insertionSortImp(arr: &arr, n: arr.count - 1)
    return arr
}

private func insertionSortImp(arr: inout [Int], n: Int) {
    if (n < 1) {
        return
    }
    
    insertionSortImp(arr: &arr, n: n - 1)
    
    var i = n
    while (i > 0) {
        if arr[i] >= arr[i - 1] {
            // Everything before i is already sorted, so the element is in place: stop early.
            break
        }
        swap(arr: &arr, left: i, right: i-1)
        i -= 1
    }
}

func insertionSortDemo() {
    print(insertionSort(arr: [7, 4, 1, 5, 3]))
    print(insertionSort(arr: [1, 3, 4, 5, 7]))
    print(insertionSort(arr: [2,1]))
    print(insertionSort(arr: [3,2,1]))
}

#if !DSA_PACKAGE
let _: Void = insertionSortDemo()
#endif
