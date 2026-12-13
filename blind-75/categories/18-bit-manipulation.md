# Bit Manipulation

**Category #18** • Total 5 Problems (4 Easy, 1 Medium, 0 Hard)

[← Back to Blind 75 README](../README.md)

---

## 1. Number of 1 Bits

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

## 2. Counting Bits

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

## 3. Reverse Bits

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

## 4. Missing Number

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

## 5. Sum of Two Integers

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
