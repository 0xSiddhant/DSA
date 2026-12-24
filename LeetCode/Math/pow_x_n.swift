//
//  pow_x_n.swift
//  DSA
//
//  Created by Siddhant Kumar on 25/12/26.
//
/*
 
 Implement the power function pow(x, n) , which calculates the x raised to n i.e. xn.
 
 Example 1:
 Input : x = 2.0000 , n = 10
 Output : 1024.0000
 Explanation : Answer = 2^10 => 1024.
 
 */
import Foundation


/*
 Brute force: "I'd multiply x by itself n times, and return 1 / result if n is negative. That's O(n) time and O(1) space. With n up to 2³¹ − 1, that's about 2 billion multiplications, which is too slow."
 Time O(n) · 💾 Space O(1)
 ---
 
 Optimized idea: halve the power each time
 - Even n: xⁿ = (x²)^(n/2)
 - Odd n: xⁿ = x · xⁿ⁻¹, which makes the power even
 - Negative n: compute the positive power, then take 1 / result
 
 Time O(log n) · 💾 Space O(log n) [recursive] | O(1)
 */
class PowerRecurisve {
    func myPow(_ x: Double, _ n: Int) -> Double {
        // Swift's Int is 64-bit on LeetCode, so -n is safe for n = -2^31
        return n < 0 ? 1.0 / power(x, -n) : power(x, n)
    }

    private func power(_ x: Double, _ n: Int) -> Double {
        if n == 0 { return 1 }
        if n % 2 == 1 {
            return x * power(x, n - 1)  // odd: take one x out
        }
        return power(x * x, n / 2)      // even: square base, halve power
    }
}

class PowerLoop {
    func myPow(_ x: Double, _ n: Int) -> Double {
        var base = x
        var exp = abs(n)
        var result = 1.0

        while exp > 0 {
            if exp % 2 == 1 {
                result *= base  // odd: move one base into result
            }
            base *= base        // square the base
            exp /= 2            // halve the power (5 / 2 = 2 drops the extra 1)
        }

        return n < 0 ? 1.0 / result : result
    }
}

func powDemo() {
    print(PowerRecurisve().myPow(2.0, 10)) // 1024.0
    print(PowerLoop().myPow(2.0, 10)) // 1024.0
    print(PowerRecurisve().myPow(2.0, -2)) // 0.25
    print(PowerLoop().myPow(2.0, -2)) // 0.25
}

#if !DSA_PACKAGE
let _: Void = powDemo()
#endif
