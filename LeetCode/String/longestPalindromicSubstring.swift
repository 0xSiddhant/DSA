//
//  longestPalindromicSubstring.swift
//  DSA
//
//  Created by Siddhant Kumar on 24/12/26.
//
/*
 Given a string s, return the longest palindromic substring in s.
 
 Example 1:
 Input: s = "babad"
 Output: "bab"
 Explanation: "aba" is also a valid answer.
 
 */


import Foundation

/// "Every palindrome mirrors around a center, so instead of checking from the outside in, I'll grow from the center out."
/// Odd length (aba): the center is one character, so start with left = i, right = i.
/// Even length (abba): the center is between two characters, so start with left = i, right = i + 1.
/// Expand while both ends match, and stop at the first mismatch.

// Time O(n^2) · 💾 Space O(n)
func longestPalindrome(_ s: String) -> String {
    // Swift Strings have no O(1) indexing, so use an Array
    let chars = Array(s)
    guard chars.count > 1 else { return s }
    
    var start = 0
    var maxLen = 1
    
    // Returns the length of the longest palindrome around this center
    func expand(_ l: Int, _ r: Int) -> Int {
        var left = l
        var right = r
        while left >= 0, right < chars.count, chars[left] == chars[right] {
            left -= 1
            right += 1
        }
        // Both pointers overshot by one, so the length is right - left - 1
        return right - left - 1
    }
    
    for i in 0..<chars.count {
        let odd = expand(i, i)
        let even = expand(i, i + 1)
        let len = max(odd, even)
        
        if len > maxLen {
            maxLen = len
            start = i - (len - 1) / 2 // works for both odd and even
        }
    }
    
    return String(chars[start..<start + maxLen])
}

func longestPalindromeDemo() {
    print(longestPalindrome("babad")) // bab
    print(longestPalindrome("cbbd")) // bb
    print(longestPalindrome("a")) // a
}

#if !DSA_PACKAGE
let _: Void = longestPalindromeDemo()
#endif
