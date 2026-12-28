//
//  generate_balanced_bracket.swift
//  DSA
//
//  Created by Siddhant Kumar on 25/12/26.
//
/*
 
 Generate Parentheses
 
 Given n pairs of parentheses, write a function to generate all combinations of well-formed parentheses.
 
 Example 1:
 Input: n = 3
 Output: ["((()))","(()())","(())()","()(())","()()()"]
 
 */

import Foundation

// Time O(2^2n), · 💾 Space O(n)
func generateParenthesis(_ n: Int) -> [String] {
    var result: [String] = []
    var path: [Character] = []   // CHANGED: one shared buffer, no string copies
    
    func backtrack(_ open: Int, _ close: Int) {
        if close == n {          // CHANGED: close <= open <= n, so close == n means done
            result.append(String(path))
            return
        }
        if open < n {
            path.append("(")
            backtrack(open + 1, close)
            path.removeLast()    // undo the choice
        }
        if close < open {
            path.append(")")
            backtrack(open, close + 1)
            path.removeLast()    // undo the choice
        }
    }
    
    backtrack(0, 0)
    return result
}

func generateParenthesisDemo() {
    print(generateParenthesis(3)) // ["((()))", "(()())", "(())()", "()(())", "()()()"]
    print(generateParenthesis(1)) // ["()"]
}

#if !DSA_PACKAGE
let _: Void = generateParenthesisDemo()
#endif
