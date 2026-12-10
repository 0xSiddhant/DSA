//
//  File.swift
//  DSA
//
//  Created by Siddhant Kumar on 10/12/26.
//

import Foundation

func swap<T>(arr: inout [T], left: Int, right: Int) {
    let temp = arr[left]
    arr[left] = arr[right]
    arr[right] = temp
}
