# Bit Manipulation

**Category #18** • Total 10 Problems (6 Easy, 4 Medium, 0 Hard)

[← Back to Main README](../README.md)

---

## 1. Single Number

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Single Number](https://leetcode.com/problems/single-number/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/single-number?list=neetcode250)

### 📝 Problem Description
Given a **non-empty** array of integers `nums`, every element appears *twice* except for one. Find that single one.

You must implement a solution with a linear runtime complexity and use only constant extra space.

 

Example 1:

**Input:** nums = [2,2,1]

**Output:** 1

Example 2:

**Input:** nums = [4,1,2,1,2]

**Output:** 4

Example 3:

**Input:** nums = [1]

**Output:** 1

 

**Constraints:**

	- `1 <= nums.length <= 3 * 104`

	- `-3 * 104 <= nums[i] <= 3 * 104`

	- Each element in the array appears twice except for one element which appears only once.

### ☕ Java Solution
```java
//We can use xor operation as it cancel out itself (i.e. only when values are different in binary representation then give output). See how xor operation works if confused.
class Solution {

    public int singleNumber(int[] nums) {
        int ans = nums[0];
        for (int i = 1; i < nums.length; i++) ans ^= nums[i];
        return ans;
    }
}
```

---

## 2. Number of 1 Bits

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Number of 1 Bits](https://leetcode.com/problems/number-of-1-bits/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/number-of-one-bits?list=neetcode250)

### 📝 Problem Description
Given a positive integer `n`, write a function that returns the number of set bits in its binary representation (also known as the Hamming weight).

 

Example 1:

**Input:** n = 11

**Output:** 3

**Explanation:**

The input binary string **1011** has a total of three set bits.

Example 2:

**Input:** n = 128

**Output:** 1

**Explanation:**

The input binary string **10000000** has a total of one set bit.

Example 3:

**Input:** n = 2147483645

**Output:** 30

**Explanation:**

The input binary string **1111111111111111111111111111101** has a total of thirty set bits.

 

**Constraints:**

	- `1 <= n <= 231 - 1`

 

**Follow up:** If this function is called many times, how would you optimize it?

### ☕ Java Solution
```java
//standard way
public class Solution {

    // you need to treat n as an unsigned value
    public int hammingWeight(int n) {
        int count = 0;
        int mask = 1;
        for (int i = 0; i < 32; i++) {
            if ((n & mask) != 0) {
                count++;
            }
            n >>= 1;
        }
        return count;
    }
}

//smart way
public class Solution {

    // you need to treat n as an unsigned value
    public int hammingWeight(int n) {
        int count = 0;
        while (n != 0) {
            n = n & (n - 1);
            count++;
        }
        return count;
    }
}
```

---

## 3. Counting Bits

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Counting Bits](https://leetcode.com/problems/counting-bits/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/counting-bits?list=neetcode250)

### 📝 Problem Description
Given an integer `n`, return *an array *`ans`* of length *`n + 1`* such that for each *`i`* *(`0 <= i <= n`)*, *`ans[i]`* is the **number of ***`1`***'s** in the binary representation of *`i`.

 

Example 1:

```text

**Input:** n = 2
**Output:** [0,1,1]
**Explanation:**
0 --> 0
1 --> 1
2 --> 10

```

Example 2:

```text

**Input:** n = 5
**Output:** [0,1,1,2,1,2]
**Explanation:**
0 --> 0
1 --> 1
2 --> 10
3 --> 11
4 --> 100
5 --> 101

```

 

**Constraints:**

	- `0 <= n <= 105`

 

**Follow up:**

	- It is very easy to come up with a solution with a runtime of `O(n log n)`. Can you do it in linear time `O(n)` and possibly in a single pass?

	- Can you do it without using any built-in function (i.e., like `__builtin_popcount` in C++)?

### ☕ Java Solution
```java
class Solution {
    public int[] countBits(int n) {
        int res[] = new int[n + 1];
        for (int i = 1; i <= n; i++)
            res[i] = 1 + res[i & (i - 1)];
        return res;
    }
}
```

---

## 4. Add Binary

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Add Binary](https://leetcode.com/problems/add-binary/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/add-binary?list=neetcode250)

### 📝 Problem Description
Given two binary strings `a` and `b`, return *their sum as a binary string*.

 

Example 1:

```text
**Input:** a = "11", b = "1"
**Output:** "100"

```
Example 2:

```text
**Input:** a = "1010", b = "1011"
**Output:** "10101"

```

 

**Constraints:**

	- `1 <= a.length, b.length <= 104`

	- `a` and `b` consist only of `'0'` or `'1'` characters.

	- Each string does not contain leading zeros except for the zero itself.

### ☕ Java Solution
```java
class Solution {
    public String addBinary(String a, String b) {
        // Go from right to left
        int len1 = a.length();
        int len2 = b.length();

        int minLen = Math.min(len1, len2);
        int maxLen = Math.max(len1, len2);

        int index1 = len1 - 1;
        int index2 = len2 - 1;

        StringBuilder bld = new StringBuilder();
        boolean carry = false;

        while((index1 >= 0) || (index2 >= 0) || carry) {
            char c1 = (index1 >= 0) ? a.charAt(index1) : '0';
            char c2 = (index2 >= 0) ? b.charAt(index2) : '0';

            char sum;
            if((c1 == '0') && (c2 == '0')) {        // Both zeros
                sum = carry ? '1' : '0';
                carry = false;
            }
            else if((c1 == '1') && (c2 == '1')) {   // Both ones
                sum = carry ? '1' : '0';
                carry = true;
            }
            else {                                  // Any one with a one
                sum = carry ? '0' : '1';
                // carry will be forwarded
            }
            bld.append(sum);

            index1--;
            index2--;
        }

        return bld.reverse().toString();
    }
}
```

---

## 5. Reverse Bits

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Reverse Bits](https://leetcode.com/problems/reverse-bits/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/reverse-bits?list=neetcode250)

### 📝 Problem Description
Reverse bits of a given 32 bits signed integer.

 

Example 1:

**Input:** n = 43261596

**Output:** 964176192

**Explanation:**

	
		
			Integer
			Binary
		
		
			43261596
			00000010100101000001111010011100
		
		
			964176192
			00111001011110000010100101000000
		
	

Example 2:

**Input:** n = 2147483644

**Output:** 1073741822

**Explanation:**

	
		
			Integer
			Binary
		
		
			2147483644
			01111111111111111111111111111100
		
		
			1073741822
			00111111111111111111111111111110
		
	

 

**Constraints:**

	- `0 <= n <= 231 - 2`

	- `n` is even.

 

**Follow up:** If this function is called many times, how would you optimize it?

### ☕ Java Solution
```java
public class Solution {

    // you need treat n as an unsigned value
    public int reverseBits(int n) {
        int ans = 0;

        for (int i = 0; i < 32; i++) {
            ans <<= 1;
            ans |= (n & 1);
            n >>= 1;
        }
        return ans;
    }
}
```

---

## 6. Missing Number

- **Difficulty:** 🟢 Easy
- **Category:** Bit Manipulation
- **LeetCode Link:** [Missing Number](https://leetcode.com/problems/missing-number/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/missing-number?list=neetcode250)

### 📝 Problem Description
Given an array `nums` containing `n` distinct numbers in the range `[0, n]`, return *the only number in the range that is missing from the array.*

 

Example 1:

**Input:** nums = [3,0,1]

**Output:** 2

**Explanation:**

`n = 3` since there are 3 numbers, so all numbers are in the range `[0,3]`. 2 is the missing number in the range since it does not appear in `nums`.

Example 2:

**Input:** nums = [0,1]

**Output:** 2

**Explanation:**

`n = 2` since there are 2 numbers, so all numbers are in the range `[0,2]`. 2 is the missing number in the range since it does not appear in `nums`.

Example 3:

**Input:** nums = [9,6,4,2,3,5,7,0,1]

**Output:** 8

**Explanation:**

`n = 9` since there are 9 numbers, so all numbers are in the range `[0,9]`. 8 is the missing number in the range since it does not appear in `nums`.

 

 

 

 

 

**Constraints:**

	- `n == nums.length`

	- `1 <= n <= 104`

	- `0 <= nums[i] <= n`

	- All the numbers of `nums` are **unique**.

 

**Follow up:** Could you implement a solution using only `O(1)` extra space complexity and `O(n)` runtime complexity?

### ☕ Java Solution
```java
class Solution {

    public int missingNumber(int[] nums) {
        int sum = 0;
        int total = nums.length * (nums.length + 1) / 2;
        for (int i = 0; i < nums.length; i++) {
            sum += nums[i];
        }
        return total - sum;
    }
}
```

---

## 7. Sum of Two Integers

- **Difficulty:** 🟡 Medium
- **Category:** Bit Manipulation
- **LeetCode Link:** [Sum of Two Integers](https://leetcode.com/problems/sum-of-two-integers/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/sum-of-two-integers?list=neetcode250)

### 📝 Problem Description
Given two integers `a` and `b`, return *the sum of the two integers without using the operators* `+` *and* `-`.

 

Example 1:

```text
**Input:** a = 1, b = 2
**Output:** 3

```
Example 2:

```text
**Input:** a = 2, b = 3
**Output:** 5

```

 

**Constraints:**

	- `-1000 <= a, b <= 1000`

### ☕ Java Solution
```java
class Solution {

    public int getSum(int a, int b) {
        while (b != 0) {
            int tmp = (a & b) << 1;
            a = (a ^ b);
            b = tmp;
        }
        return a;
    }
}
```

---

## 8. Reverse Integer

- **Difficulty:** 🟡 Medium
- **Category:** Bit Manipulation
- **LeetCode Link:** [Reverse Integer](https://leetcode.com/problems/reverse-integer/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/reverse-integer?list=neetcode250)

### 📝 Problem Description
Given a signed 32-bit integer `x`, return `x`* with its digits reversed*. If reversing `x` causes the value to go outside the signed 32-bit integer range `[-231, 231 - 1]`, then return `0`.

**Assume the environment does not allow you to store 64-bit integers (signed or unsigned).**

 

Example 1:

```text

**Input:** x = 123
**Output:** 321

```

Example 2:

```text

**Input:** x = -123
**Output:** -321

```

Example 3:

```text

**Input:** x = 120
**Output:** 21

```

 

**Constraints:**

	- `-231 <= x <= 231 - 1`

### ☕ Java Solution
```java
class Solution {

    public int reverse(int x) {
        boolean isNegative = x < 0;

        x = Math.abs(x);

        int num = 0;

        while (x > 0) {
            if (Integer.MAX_VALUE / 10 < num) return 0;

            num = 10 * num + x % 10;
            x /= 10;
        }

        return isNegative ? -num : num;
    }
}
```

---

## 9. Bitwise AND of Numbers Range

- **Difficulty:** 🟡 Medium
- **Category:** Bit Manipulation
- **LeetCode Link:** [Bitwise AND of Numbers Range](https://leetcode.com/problems/bitwise-and-of-numbers-range)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/bitwise-and-of-numbers-range?list=neetcode250)

### 📝 Problem Description
Given two integers `left` and `right` that represent the range `[left, right]`, return *the bitwise AND of all numbers in this range, inclusive*.

 

Example 1:

```text

**Input:** left = 5, right = 7
**Output:** 4

```

Example 2:

```text

**Input:** left = 0, right = 0
**Output:** 0

```

Example 3:

```text

**Input:** left = 1, right = 2147483647
**Output:** 0

```

 

**Constraints:**

	- `0 <= left <= right <= 231 - 1`

### ☕ Java Solution
```java
class Solution {
    public int rangeBitwiseAnd(int left, int right) {
        int i = 0;
        while(left != right){
            left = left >> 1;
            right = right >> 1;
            i += 1;
        }
        return left << i;
    }
}
```

---

## 10. Minimum Array End

- **Difficulty:** 🟡 Medium
- **Category:** Bit Manipulation
- **LeetCode Link:** [Minimum Array End](https://leetcode.com/problems/minimum-array-end/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/minimum-array-end?list=neetcode250)

### 📝 Problem Description
You are given two integers `n` and `x`. You have to construct an array of **positive** integers `nums` of size `n` where for every `0 <= i < n - 1`, `nums[i + 1]` is **greater than** `nums[i]`, and the result of the bitwise `AND` operation between all elements of `nums` is `x`.

Return the **minimum** possible value of `nums[n - 1]`.

 

Example 1:

**Input:** n = 3, x = 4

**Output:** 6

**Explanation:**

`nums` can be `[4,5,6]` and its last element is 6.

Example 2:

**Input:** n = 2, x = 7

**Output:** 15

**Explanation:**

`nums` can be `[7,15]` and its last element is 15.

 

**Constraints:**

	- `1 <= n, x <= 108`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Minimum Array End
    public void solve() {
        // Implement optimal solution for Minimum Array End
    }
}
```

---

