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

extension Sequence {
    func myCompactMap<T>(_ callback: (Element) -> T?) -> [T] {
        var tempArr = [T]()
        
        for item in self {
            if let data = callback(item) {
                tempArr.append(data)
            }
        }
        return tempArr
    }
    
    func myMap<T>(_ transform: ((Element) throws -> T)) rethrows -> [T] {
        var temp = [T]()
        for item in self {
            temp.append(try transform(item))
        }
        return temp
    }
}

//var arr: [Int?] = [1,2,nil, 3]
//print(arr.myCompactMap({ i in
//    if let i {
//        return "\(i)"
//    }
//    return nil
//}))
