# Sliding Window

**Category #03** • Total 9 Problems (2 Easy, 5 Medium, 2 Hard)

[← Back to Main README](../README.md)

---

## 1. Contains Duplicate II

- **Difficulty:** 🟢 Easy
- **Category:** Sliding Window
- **LeetCode Link:** [Contains Duplicate II](https://leetcode.com/problems/contains-duplicate-ii/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/contains-duplicate-ii?list=neetcode250)

### 📝 Problem Description
Given an integer array `nums` and an integer `k`, return `true` *if there are two **distinct indices** *`i`* and *`j`* in the array such that *`nums[i] == nums[j]`* and *`abs(i - j) <= k`.

 

Example 1:

```text

**Input:** nums = [1,2,3,1], k = 3
**Output:** true

```

Example 2:

```text

**Input:** nums = [1,0,1,1], k = 1
**Output:** true

```

Example 3:

```text

**Input:** nums = [1,2,3,1,2,3], k = 2
**Output:** false

```

 

**Constraints:**

	- `1 <= nums.length <= 105`

	- `-109 <= nums[i] <= 109`

	- `0 <= k <= 105`

### ☕ Java Solution
```java
class Solution {
    public boolean containsNearbyDuplicate(int[] nums, int k) {
        
        Set<Integer> window = new HashSet<>();
        int left = 0;
        for (int right = 0; right < nums.length; right++) {

            if (window.size() > k) {
                window.remove(nums[left]);
                left++;
            }

            if (window.contains(nums[right])) {
                return true;
            }

            window.add(nums[right]);
        }

        return false;
    }
}
```

---

## 2. Best Time to Buy And Sell Stock

- **Difficulty:** 🟢 Easy
- **Category:** Sliding Window
- **LeetCode Link:** [Best Time to Buy And Sell Stock](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/buy-and-sell-crypto?list=neetcode250)

### 📝 Problem Description
You are given an array `prices` where `prices[i]` is the price of a given stock on the `ith` day.

You want to maximize your profit by choosing a **single day** to buy one stock and choosing a **different day in the future** to sell that stock.

Return *the maximum profit you can achieve from this transaction*. If you cannot achieve any profit, return `0`.

 

Example 1:

```text

**Input:** prices = [7,1,5,3,6,4]
**Output:** 5
**Explanation:** Buy on day 2 (price = 1) and sell on day 5 (price = 6), profit = 6-1 = 5.
Note that buying on day 2 and selling on day 1 is not allowed because you must buy before you sell.

```

Example 2:

```text

**Input:** prices = [7,6,4,3,1]
**Output:** 0
**Explanation:** In this case, no transactions are done and the max profit = 0.

```

 

**Constraints:**

	- `1 <= prices.length <= 105`

	- `0 <= prices[i] <= 104`

### ☕ Java Solution
```java
class Solution {

    public int maxProfit(int[] prices) {
        Map<String, Integer> cache = new HashMap<>();
        return dfs(prices, cache, 0, true);
    }

    public int dfs(
        int[] prices,
        Map<String, Integer> cache,
        int index,
        boolean buying
    ) {
        if (index >= prices.length) {
            return 0;
        }
        String key = index + "-" + buying;

        if (cache.containsKey(key)) {
            return cache.get(key);
        }

        int cooldown = dfs(prices, cache, index + 1, buying);
        int buyOsell = Integer.MIN_VALUE;

        if (buying) {
            buyOsell = dfs(prices, cache, index + 1, !buying) - prices[index];
        } else {
            buyOsell = dfs(prices, cache, index + 2, !buying) + prices[index];
        }

        cache.put(key, Math.max(buyOsell, cooldown));
        return cache.get(key);
    }
}
```

---

## 3. Longest Substring Without Repeating Characters

- **Difficulty:** 🟡 Medium
- **Category:** Sliding Window
- **LeetCode Link:** [Longest Substring Without Repeating Characters](https://leetcode.com/problems/longest-substring-without-repeating-characters/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/longest-substring-without-duplicates?list=neetcode250)

### 📝 Problem Description
Given a string `s`, find the length of the **longest** **substring** without duplicate characters.

 

Example 1:

```text

**Input:** s = "abcabcbb"
**Output:** 3
**Explanation:** The answer is "abc", with the length of 3. Note that `"bca"` and `"cab"` are also correct answers.

```

Example 2:

```text

**Input:** s = "bbbbb"
**Output:** 1
**Explanation:** The answer is "b", with the length of 1.

```

Example 3:

```text

**Input:** s = "pwwkew"
**Output:** 3
**Explanation:** The answer is "wke", with the length of 3.
Notice that the answer must be a substring, "pwke" is a subsequence and not a substring.

```

 

**Constraints:**

	- `0 <= s.length <= 5 * 104`

	- `s` consists of English letters, digits, symbols and spaces.

### ☕ Java Solution
```java
class Solution {

    public int lengthOfLongestSubstring(String s) {
            List<Character> substringL = new ArrayList<>();
            int largestlength = 0;
            for(int right = 0; right < s.length(); right++) {
                if(substringL.contains(s.charAt(right))) { 
                    // get the index of the char
                    int index = substringL.indexOf(s.charAt(right));
                    substringL.remove(index);
                    if(index > 0)
                        substringL.subList(0, index).clear();
                }
                substringL.add(s.charAt(right));
                largestlength = Math.max(largestlength, substringL.size());
            }
            return largestlength;
    }
}
```

---

## 4. Longest Repeating Character Replacement

- **Difficulty:** 🟡 Medium
- **Category:** Sliding Window
- **LeetCode Link:** [Longest Repeating Character Replacement](https://leetcode.com/problems/longest-repeating-character-replacement/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/longest-repeating-substring-with-replacement?list=neetcode250)

### 📝 Problem Description
You are given a string `s` and an integer `k`. You can choose any character of the string and change it to any other uppercase English character. You can perform this operation at most `k` times.

Return *the length of the longest substring containing the same letter you can get after performing the above operations*.

 

Example 1:

```text

**Input:** s = "ABAB", k = 2
**Output:** 4
**Explanation:** Replace the two 'A's with two 'B's or vice versa.

```

Example 2:

```text

**Input:** s = "AABABBA", k = 1
**Output:** 4
**Explanation:** Replace the one 'A' in the middle with 'B' and form "AABBBBA".
The substring "BBBB" has the longest repeating letters, which is 4.
There may exists other ways to achieve this answer too.
```

 

**Constraints:**

	- `1 <= s.length <= 105`

	- `s` consists of only uppercase English letters.

	- `0 <= k <= s.length`

### ☕ Java Solution
```java
class Solution {

    public int characterReplacement(String s, int k) {
        int[] arr = new int[26];
        int ans = 0;
        int max = 0;
        int i = 0;
        for (int j = 0; j < s.length(); j++) {
            arr[s.charAt(j) - 'A']++;
            max = Math.max(max, arr[s.charAt(j) - 'A']);
            if (j - i + 1 - max > k) {
                arr[s.charAt(i) - 'A']--;
                i++;
            }
            ans = Math.max(ans, j - i + 1);
        }
        return ans;
    }
}
```

---

## 5. Permutation In String

- **Difficulty:** 🟡 Medium
- **Category:** Sliding Window
- **LeetCode Link:** [Permutation In String](https://leetcode.com/problems/permutation-in-string/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/permutation-string?list=neetcode250)

### 📝 Problem Description
Given two strings `s1` and `s2`, return `true` if `s2` contains a permutation of `s1`, or `false` otherwise.

In other words, return `true` if one of `s1`'s permutations is the substring of `s2`.

 

Example 1:

```text

**Input:** s1 = "ab", s2 = "eidbaooo"
**Output:** true
**Explanation:** s2 contains one permutation of s1 ("ba").

```

Example 2:

```text

**Input:** s1 = "ab", s2 = "eidboaoo"
**Output:** false

```

 

**Constraints:**

	- `1 <= s1.length, s2.length <= 104`

	- `s1` and `s2` consist of lowercase English letters.

### ☕ Java Solution
```java
public class Solution {
    public boolean checkInclusion(String s1, String s2) {
        int n = s1.length();
        int[] freq = new int[26];
        int m = s2.length();
        for (int i = 0; i < n; i++) {
            freq[s1.charAt(i) - 'a']++;
        }
        int[] freq2 = new int[26];
        for (int i = 0; i < m; i++) {
            freq2[s2.charAt(i) - 'a']++;
            if (i >= n) {
                freq2[s2.charAt(i - n) - 'a']--;
            }
            if (Arrays.equals(freq, freq2))
                return true;
        }
        return false;
    }
}
```

---

## 6. Minimum Size Subarray Sum

- **Difficulty:** 🟡 Medium
- **Category:** Sliding Window
- **LeetCode Link:** [Minimum Size Subarray Sum](https://leetcode.com/problems/minimum-size-subarray-sum/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/minimum-size-subarray-sum?list=neetcode250)

### 📝 Problem Description
Given an array of positive integers `nums` and a positive integer `target`, return *the **minimal length** of a **subarray** whose sum is greater than or equal to* `target`. If there is no such subarray, return `0` instead.

 

Example 1:

```text

**Input:** target = 7, nums = [2,3,1,2,4,3]
**Output:** 2
**Explanation:** The subarray [4,3] has the minimal length under the problem constraint.

```

Example 2:

```text

**Input:** target = 4, nums = [1,4,4]
**Output:** 1

```

Example 3:

```text

**Input:** target = 11, nums = [1,1,1,1,1,1,1,1]
**Output:** 0

```

 

**Constraints:**

	- `1 <= target <= 109`

	- `1 <= nums.length <= 105`

	- `1 <= nums[i] <= 104`

 

**Follow up:** If you have figured out the `O(n)` solution, try coding another solution of which the time complexity is `O(n log(n))`.

### ☕ Java Solution
```java
class Solution {

    public int minSubArrayLen(int target, int[] nums) {
        int l = 0, total = 0;
        int res = Integer.MAX_VALUE;

        for (int r = 0; r < nums.length; r++) {
            total += nums[r];
            while (total >= target) {
                res = Math.min(r - l + 1, res);
                total -= nums[l++];
            }
        }

        return res == Integer.MAX_VALUE ? 0 : res;
    }
}
```

---

## 7. Find K Closest Elements

- **Difficulty:** 🟡 Medium
- **Category:** Sliding Window
- **LeetCode Link:** [Find K Closest Elements](https://leetcode.com/problems/find-k-closest-elements/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/find-k-closest-elements?list=neetcode250)

### 📝 Problem Description
Given a **sorted** integer array `arr`, two integers `k` and `x`, return the `k` closest integers to `x` in the array. The result should also be sorted in ascending order.

An integer `a` is closer to `x` than an integer `b` if:

	- `|a - x| < |b - x|`, or

	- `|a - x| == |b - x|` and `a < b`

 

Example 1:

**Input:** arr = [1,2,3,4,5], k = 4, x = 3

**Output:** [1,2,3,4]

Example 2:

**Input:** arr = [1,1,2,3,4,5], k = 4, x = -1

**Output:** [1,1,2,3]

 

**Constraints:**

	- `1 <= k <= arr.length`

	- `1 <= arr.length <= 104`

	- `arr` is sorted in **ascending** order.

	- `-104 <= arr[i], x <= 104`

### ☕ Java Solution
```java
class Solution {
    public List<Integer> findClosestElements(int[] arr, int k, int x) {
        int l =0;
        int r = arr.length -k;
        List<Integer> result = new ArrayList<>();
        while( l < r){
            int m = (l+r) /2;
            if(x - arr[m] > arr[m+k] -x ){ //right is closer
                l = m+1;
            }else{ //left is closer
                r =m;
            }
        }
        for(int i =l; i < l+k; i++){ //build the solution list
            result.add(arr[i]);
        }
        return result;
    }
}
```

---

## 8. Minimum Window Substring

- **Difficulty:** 🔴 Hard
- **Category:** Sliding Window
- **LeetCode Link:** [Minimum Window Substring](https://leetcode.com/problems/minimum-window-substring/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/minimum-window-with-characters?list=neetcode250)

### 📝 Problem Description
Given two strings `s` and `t` of lengths `m` and `n` respectively, return *the **minimum window*** ***substring**** of *`s`* such that every character in *`t`* (**including duplicates**) is included in the window*. If there is no such substring, return *the empty string *`""`.

The testcases will be generated such that the answer is **unique**.

 

Example 1:

```text

**Input:** s = "ADOBECODEBANC", t = "ABC"
**Output:** "BANC"
**Explanation:** The minimum window substring "BANC" includes 'A', 'B', and 'C' from string t.

```

Example 2:

```text

**Input:** s = "a", t = "a"
**Output:** "a"
**Explanation:** The entire string s is the minimum window.

```

Example 3:

```text

**Input:** s = "a", t = "aa"
**Output:** ""
**Explanation:** Both 'a's from t must be included in the window.
Since the largest window of s only has one 'a', return empty string.

```

 

**Constraints:**

	- `m == s.length`

	- `n == t.length`

	- `1 <= m, n <= 105`

	- `s` and `t` consist of uppercase and lowercase English letters.

 

**Follow up:** Could you find an algorithm that runs in `O(m + n)` time?

### ☕ Java Solution
```java
class Solution {

    //sliding window
    public String minWindow(String s, String t) {
        HashMap<Character, Integer> map = new HashMap<>();

        for (char x : t.toCharArray()) {
            map.put(x, map.getOrDefault(x, 0) + 1);
        }

        int matched = 0;
        int start = 0;
        int minLen = s.length() + 1;
        int subStr = 0;
        for (int endWindow = 0; endWindow < s.length(); endWindow++) {
            char right = s.charAt(endWindow);
            if (map.containsKey(right)) {
                map.put(right, map.get(right) - 1);
                if (map.get(right) == 0) matched++;
            }

            while (matched == map.size()) {
                if (minLen > endWindow - start + 1) {
                    minLen = endWindow - start + 1;
                    subStr = start;
                }
                char deleted = s.charAt(start++);
                if (map.containsKey(deleted)) {
                    if (map.get(deleted) == 0) matched--;
                    map.put(deleted, map.get(deleted) + 1);
                }
            }
        }
        return minLen > s.length() ? "" : s.substring(subStr, subStr + minLen);
    }
}
```

---

## 9. Sliding Window Maximum

- **Difficulty:** 🔴 Hard
- **Category:** Sliding Window
- **LeetCode Link:** [Sliding Window Maximum](https://leetcode.com/problems/sliding-window-maximum/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/sliding-window-maximum?list=neetcode250)

### 📝 Problem Description
You are given an array of integers `nums`, there is a sliding window of size `k` which is moving from the very left of the array to the very right. You can only see the `k` numbers in the window. Each time the sliding window moves right by one position.

Return *the max sliding window*.

 

Example 1:

```text

**Input:** nums = [1,3,-1,-3,5,3,6,7], k = 3
**Output:** [3,3,5,5,6,7]
**Explanation:** 
Window position                Max
---------------               -----
[1  3  -1] -3  5  3  6  7       **3**
 1 [3  -1  -3] 5  3  6  7       **3**
 1  3 [-1  -3  5] 3  6  7      ** 5**
 1  3  -1 [-3  5  3] 6  7       **5**
 1  3  -1  -3 [5  3  6] 7       **6**
 1  3  -1  -3  5 [3  6  7]      **7**

```

Example 2:

```text

**Input:** nums = [1], k = 1
**Output:** [1]

```

 

**Constraints:**

	- `1 <= nums.length <= 105`

	- `-104 <= nums[i] <= 104`

	- `1 <= k <= nums.length`

### ☕ Java Solution
```java
class Solution {

    public int[] maxSlidingWindow(int[] nums, int k) {
        int[] ans = new int[nums.length - k + 1];
        int j = 0;
        Deque<Integer> q = new LinkedList<>();
        for (int i = 0; i < nums.length; i++) {
            if (!q.isEmpty() && q.peekFirst() < i - k + 1) q.pollFirst();
            while (!q.isEmpty() && nums[i] > nums[q.peekLast()]) q.pollLast();
            q.offer(i);
            if (i >= k - 1) ans[j++] = nums[q.peekFirst()];
        }
        return ans;
    }
}
```

---

