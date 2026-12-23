//
//  romanToInteger.swift
//  DSA
//
//  Created by Siddhant Kumar on 23/12/26.
//
/*
 Roman numerals are represented by seven different symbols: I, V, X, L, C, D and M.
 Symbol       Value
 I             1
 V             5
 X             10
 L             50
 C             100
 D             500
 M             1000
 
 */
import Foundation

func romanToInt(_ s: String) -> Int {
    let dict: [Character: Int] = ["I": 1, "V": 5, "X": 10, "L": 50, "C": 100, "D": 500, "M": 1000]
    let charArr = Array(s);
    var ans = 0;
    for i in 0..<charArr.count {
        if (i + 1 < charArr.count && dict[charArr[i]]! < dict[charArr[i+1]]!) {
            ans -= dict[charArr[i]]!
        } else {
            ans += dict[charArr[i]]!
        }
    }
    return ans
}


func romanToIntDemo() {
    print(romanToInt("III")) // 3
    print(romanToInt("LVIII")) // 58
    print(romanToInt("MCMXCIV")) // 1994
}

#if !DSA_PACKAGE
let _: Void = romanToIntDemo()
#endif
