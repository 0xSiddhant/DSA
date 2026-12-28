//
//  phone_keypad_problem.java
//  DSA
//
//  Created by Siddhant Kumar on 28/12/26.
//

import java.util.ArrayList;
import java.util.List;

// Time: O(n · 4ⁿ) 💾 Space: O(n) >> (n = number of digits)

class Solution {
    public static void main(String[] args) {
        Solution sol = new Solution();
        System.out.println(sol.letterCombinations("23")); // [ad, ae, af, bd, be, bf, cd, ce, cf]
        System.out.println(sol.letterCombinations("2")); // [a, b, c]
        System.out.println(sol.letterCombinations("")); // [] (LeetCode expects [])
    }

    private String[] map;
    public List<String> letterCombinations(String digits) {
         if (digits.isEmpty()) return new ArrayList<>(); // LeetCode expects [] for empty input
         map = new String[]{"", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"};
         List<String> ans = new ArrayList<>();
         combine(digits, ans, "", 0);
         return ans;
    }

    private void combine(String digits, List<String> ans, String curr, int index) {
        if (digits.length() == index) {
            ans.add(curr);
            return;
        }
        String s = map[digits.charAt(index) - '0'];

        for (int i = 0;i<s.length();i++) {
            // No "choose / undo" step needed here:
            // `curr + s.charAt(i)` builds a brand-new String and passes that copy down.
            // Our own `curr` is never changed, so after the call returns it is still the same
            // and the next letter in the loop starts from a clean value.
            // (The Swift version edits one shared array, so it must remove the letter afterwards.)
            combine(digits, ans, curr + s.charAt(i), index + 1);
        }
    }
}
