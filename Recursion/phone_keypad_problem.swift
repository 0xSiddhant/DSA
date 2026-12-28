//
//  phone_keypad_problem.swift
//  DSA
//
//  Created by Siddhant Kumar on 28/12/26.
//
/*
 Letter Combinations of a Phone Number
 Given a string containing digits from 2-9 inclusive, return all possible letter combinations that the number could represent. Return the answer in any order.

 A mapping of digits to letters (just like on the telephone buttons) is given below. Note that 1 does not map to any letters
 
 Example 1:
 Input: digits = "23"
 Output: ["ad","ae","af","bd","be","bf","cd","ce","cf"]
 
 https://leetcode.com/problems/letter-combinations-of-a-phone-number/description/
 */
import Foundation

// Time: O(n · 4ⁿ) 💾 Space: O(n) >> (n = number of digits)
class Solution {
    private let lettersByDigit: [Character: [Character]] = [
        "2": ["a", "b", "c"],
        "3": ["d", "e", "f"],
        "4": ["g", "h", "i"],
        "5": ["j", "k", "l"],
        "6": ["m", "n", "o"],
        "7": ["p", "q", "r", "s"],
        "8": ["t", "u", "v"],
        "9": ["w", "x", "y", "z"]
    ]

    func letterCombinations(_ digits: String) -> [String] {
        // ADDED: your Java returns [""] for empty input, this returns []
        guard !digits.isEmpty else { return [] }

        // Swift strings have no O(1) integer indexing, so use an array
        let digitCharacters = Array(digits)
        var allCombinations: [String] = []
        var currentCombination: [Character] = []

        func buildCombinations(from digitIndex: Int) {
            if digitIndex == digitCharacters.count {
                allCombinations.append(String(currentCombination))
                return
            }

            let currentDigit = digitCharacters[digitIndex]
            for letter in lettersByDigit[currentDigit] ?? [] {
                currentCombination.append(letter)          // choose
                buildCombinations(from: digitIndex + 1)    // explore
                currentCombination.removeLast()            // undo
            }
        }

        buildCombinations(from: 0)
        return allCombinations
    }
}

func letterCombinationsDemo() {
    print(Solution().letterCombinations("23")) // ["ad", "ae", "af", "bd", "be", "bf", "cd", "ce", "cf"]
    print(Solution().letterCombinations("2")) // ["a", "b", "c"]
    print(Solution().letterCombinations("")) // []
}

#if !DSA_PACKAGE
let _: Void = letterCombinationsDemo()
#endif
