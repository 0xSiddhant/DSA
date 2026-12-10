//
//  BubbleSort-Recursive.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//

import Foundation

func bubbleSort(arr: [Int]) -> [Int] {
    var arr = arr
    bubbleSortImp(arr: &arr, n: arr.count - 1)
//    bubbleSortImp(arr: &arr, start: 0, end: arr.count - 1)
    return arr
}

private func bubbleSortImp(arr: inout [Int], n: Int) {
    if (n < 1) {
        return
    }
    var isSwap = false
    for i in 0..<n {
        if arr[i] > arr[i + 1] {
            swap(arr: &arr, left: i, right: i+1)
            isSwap = true
        }
    }
    bubbleSortImp(arr: &arr, n: isSwap ? n - 1 : -1)
}

//private func bubbleSortImp(arr: inout [Int], start: Int, end: Int) {
//    if (start < end) {
//        let last = bubbleSortImpJ(arr: &arr, start: start, end: end)
//        bubbleSortImp(arr: &arr, start: start, end: last - 1)
//    }
//}
//
//private func bubbleSortImpJ(arr: inout [Int], start: Int, end: Int) -> Int {
//    var isSwap = false
//    for i in start..<end {
//        if arr[i] > arr[i + 1] {
//            let c = arr[i + 1]
//            arr[i+1] = arr[i]
//            arr[i] = c
//            isSwap = true
//        }
//    }
//    return isSwap ? end : -1
//}


func bubbleSortDemo() {
    print(bubbleSort(arr: [7, 4, 1, 5, 3]))
    print(bubbleSort(arr: [1, 3, 4, 5, 7]))
    print(bubbleSort(arr: [2,1]))
    print(bubbleSort(arr: [3,2,1]))
}

#if !DSA_PACKAGE
let _: Void = bubbleSortDemo()
#endif
