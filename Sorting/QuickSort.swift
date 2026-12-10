//
//  QuickSort.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//
/*
 Quick Sort is a divide-and-conquer algorithm like Merge Sort. However, unlike Merge Sort, Quick Sort does not use an extra array for sorting (though it uses an auxiliary stack space). This makes Quick Sort slightly better than Merge Sort from a space perspective.

 This algorithm follows two simple steps repeatedly:

 Pick a pivot and place it in its correct position in the sorted array.
 Move smaller elements (i.e., smaller than the pivot) to the left of the pivot and larger ones to the right.
 To summarize: The main goal is to place the pivot at its final position in each recursion call, where it should be in the final sorted array.
 
 Time Complexity: O(N*logN), where N = size of the array. At each step, we divide the whole array, which takes logN steps, and n steps are taken for the partition() function, so overall time complexity will be N*logN.

 Space Complexity: O(1) + O(N) auxiliary stack space, where N = size of the array.
 */
import Foundation

func quickSort(arr: [Int]) -> [Int] {
    var arr = arr
    quickSortHelper(arr: &arr, low: 0, high: arr.count - 1)
    return arr
}

private func quickSortHelper(arr: inout [Int], low: Int, high: Int) {
    if (low < high) {
        let pivot = partition(arr: &arr, low: low, high: high)
        quickSortHelper(arr: &arr, low: low, high: pivot - 1)
        quickSortHelper(arr: &arr, low: pivot + 1, high: high)
    }
}

private func partition(arr: inout [Int], low: Int, high: Int) -> Int {
    var i = low, j = high, pivot = arr[low]
    
    while (i < j) {
        // Move i to the right until we find an element greater than pivot
        while (arr[i] <= pivot && i <= high - 1) {
            i += 1
        }
        // Move j to the left until we find an element smaller than pivot
        while (arr[j] > pivot && j >= low + 1) {
            j -= 1
        }
        if (i < j) {
            let c = arr[i]
            arr[i] = arr[j]
            arr[j] = c
        }
    }
    // Place pivot in correct position
    let c = arr[j]
    arr[j] = arr[low] // pivot
    arr[low] = c
    return j
}

func quickSortDemo() {
    print(quickSort(arr: [7, 4, 1, 5, 3]))
    print(quickSort(arr: [5, 4, 4, 1, 1]))
}

// Top-level code is only legal when run as a script (`swift Sorting/QuickSort.swift`).
// Inside the package, DSA.swift calls quickSortDemo() instead.
#if !DSA_PACKAGE
let _: Void = quickSortDemo()
#endif
