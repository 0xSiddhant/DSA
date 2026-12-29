//
//  expressionAddOperators.swift
//  DSA
//
//  Created by Siddhant Kumar on 29/12/26.
//
/*
 Given a string num that contains only digits and an integer target, return all possibilities to insert the binary operators '+', '-', and/or '*' between the digits of num so that the resultant expression evaluates to the target value.
 Note that operands in the returned expressions should not contain leading zeros.
 Note that a number can contain multiple digits.

 Input: num = "123", target = 6
 Output: ["1*2*3","1+2+3"]
 Explanation: Both "1*2*3" and "1+2+3" evaluate to 6.
 
 https://leetcode.com/problems/expression-add-operators/description/
 */

import Foundation

// Time: O(4^n) | Space: O(n)
class ExpressionAddOperators {
    var digits: [Character] = []     // input string as an array, for easy indexing
    var targetValue = 0
    var expression: [Character] = [] // one shared expression, changed and undone
    var results: [String] = []

    func addOperators(_ num: String, _ target: Int) -> [String] {
        digits = Array(num)
        targetValue = target
        expression = []
        results = []

        if digits.count == 0 {
            return results
        }

        search(0, 0, 0)
        return results
    }

    // startIndex: where the next number begins
    // total:      value of the expression so far
    // lastTerm:   the last value added to total (needed for "*")
    func search(_ startIndex: Int, _ total: Int, _ lastTerm: Int) {
        // Base case: all digits are used
        if startIndex == digits.count {
            if total == targetValue {
                results.append(String(expression))
            }
            return
        }

        let savedLength = expression.count // length to go back to when undoing
        var number = 0

        // Try every number that begins at startIndex: "1", "12", "123"...
        for endIndex in startIndex..<digits.count {
            // "0" is allowed, but "05" is not
            if endIndex > startIndex && digits[startIndex] == "0" {
                break
            }

            // Add one more digit to the number: 1 -> 12 -> 123
            let digitValue = digits[endIndex].wholeNumberValue ?? 0
            number = number * 10 + digitValue

            if startIndex == 0 {
                // The first number has no operator before it
                addNumber(startIndex, endIndex)
                search(endIndex + 1, number, number)
                undo(savedLength)
            } else {
                // Try "+"
                expression.append("+")
                addNumber(startIndex, endIndex)
                search(endIndex + 1, total + number, number)
                undo(savedLength)

                // Try "-" (the last term becomes negative)
                expression.append("-")
                addNumber(startIndex, endIndex)
                search(endIndex + 1, total - number, -number)
                undo(savedLength)

                // Try "*": remove lastTerm, then add it back multiplied
                expression.append("*")
                addNumber(startIndex, endIndex)
                let newTerm = lastTerm * number
                search(endIndex + 1, total - lastTerm + newTerm, newTerm)
                undo(savedLength)
            }
        }
    }

    // Adds digits[startIndex...endIndex] to the expression
    func addNumber(_ startIndex: Int, _ endIndex: Int) {
        for digitIndex in startIndex...endIndex {
            expression.append(digits[digitIndex])
        }
    }

    // Removes characters until the expression is back to its old length
    func undo(_ savedLength: Int) {
        while expression.count > savedLength {
            expression.removeLast()
        }
    }
}

func expressionAddOperatorsDemo() {
    let solver = ExpressionAddOperators()
    print(solver.addOperators("123", 6)) // ["1+2+3", "1*2*3"]
    print(solver.addOperators("232", 8)) // ["2+3*2", "2*3+2"]
    print(solver.addOperators("105", 5)) // ["1*0+5", "10-5"]
    print(solver.addOperators("3456237490", 9191)) // []
}

#if !DSA_PACKAGE
let _: Void = expressionAddOperatorsDemo()
#endif
