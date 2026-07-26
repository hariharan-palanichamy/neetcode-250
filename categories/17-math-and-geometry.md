# Math & Geometry

**Category #17** • Total 13 Problems (6 Easy, 7 Medium, 0 Hard)

[← Back to Main README](../README.md)

---

## 1. Excel Sheet Column Title

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Excel Sheet Column Title](https://leetcode.com/problems/excel-sheet-column-title/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/excel-sheet-column-title?list=neetcode250)

### 📝 Problem Description
Given an integer `columnNumber`, return *its corresponding column title as it appears in an Excel sheet*.

For example:

```text

A -> 1
B -> 2
C -> 3
...
Z -> 26
AA -> 27
AB -> 28 
...

```

 

Example 1:

```text

**Input:** columnNumber = 1
**Output:** "A"

```

Example 2:

```text

**Input:** columnNumber = 28
**Output:** "AB"

```

Example 3:

```text

**Input:** columnNumber = 701
**Output:** "ZY"

```

 

**Constraints:**

	- `1 <= columnNumber <= 231 - 1`

### ☕ Java Solution
```java
class Solution {
    public String convertToTitle(int columnNumber) {
        Map<Integer, Character> map = new HashMap<>();
        char c = 'A';

        for (int i = 1; i <= 26; i++) {
            map.put(i, c);
            c++;
        }

        StringBuilder res = new StringBuilder();

        while (columnNumber > 0) {
            int r = (columnNumber - 1) % 26;
            res.insert(0, map.get(r + 1));
            columnNumber = (columnNumber - 1) / 26;
        }

        return res.toString();
    }
}
```

---

## 2. Greatest Common Divisor of Strings

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Greatest Common Divisor of Strings](https://leetcode.com/problems/greatest-common-divisor-of-strings/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/greatest-common-divisor-of-strings?list=neetcode250)

### 📝 Problem Description
For two strings `s` and `t`, we say "`t` divides `s`" if and only if `s = t + t + t + ... + t + t` (i.e., `t` is concatenated with itself one or more times).

Given two strings `str1` and `str2`, return *the largest string *`x`* such that *`x`* divides both *`str1`* and *`str2`.

 

Example 1:

**Input:** str1 = "ABCABC", str2 = "ABC"

**Output:** "ABC"

Example 2:

**Input:** str1 = "ABABAB", str2 = "ABAB"

**Output:** "AB"

Example 3:

**Input:** str1 = "LEET", str2 = "CODE"

**Output:** ""

Example 4:

**Input:** str1 = "AAAAAB", str2 = "AAA"

**Output:** ""​​​​​​​

 

**Constraints:**

	- `1 <= str1.length, str2.length <= 1000`

	- `str1` and `str2` consist of English uppercase letters.

### ☕ Java Solution
```java
class Solution {

    // Helper function to calculate gcd using Euclidean algorithm
    public int gcd(int a, int b){
        if(b == 0){
            return a;
        }
        return gcd(b, a%b);
    }

    /* 
    Approach: If the string have a GCD, then str1 will be of the form m*GCD and str2 will be of the form n*GCD.
    So, str1 + str2 = m*GCD + n*GCD = (m+n)*GCD, hence str1 + str2 should be equal to str2 + str1.
    If the above condition is satisfied, then we can find the GCD of the lengths of the strings and return the substring of str1 of length GCD.
    Else, return empty string.
    */ 

    public String gcdOfStrings(String str1, String str2) {
        if((str1 + str2).equals(str2 + str1)){
            int len1 = str1.length();
            int len2 = str2.length();
            int gcd = gcd(len1, len2);
            return str1.substring(0, gcd);
        }
        return  "";
    }
}
```

---

## 3. Insert Greatest Common Divisors in Linked List

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Insert Greatest Common Divisors in Linked List](https://leetcode.com/problems/insert-greatest-common-divisors-in-linked-list/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/insert-greatest-common-divisors-in-linked-list?list=neetcode250)

### 📝 Problem Description
Given the head of a linked list `head`, in which each node contains an integer value.

Between every pair of adjacent nodes, insert a new node with a value equal to the **greatest common divisor** of them.

Return *the linked list after insertion*.

The **greatest common divisor** of two numbers is the largest positive integer that evenly divides both numbers.

 

Example 1:

```text

**Input:** head = [18,6,10,3]
**Output:** [18,6,6,2,10,1,3]
**Explanation:** The 1st diagram denotes the initial linked list and the 2nd diagram denotes the linked list after inserting the new nodes (nodes in blue are the inserted nodes).
- We insert the greatest common divisor of 18 and 6 = 6 between the 1st and the 2nd nodes.
- We insert the greatest common divisor of 6 and 10 = 2 between the 2nd and the 3rd nodes.
- We insert the greatest common divisor of 10 and 3 = 1 between the 3rd and the 4th nodes.
There are no more adjacent nodes, so we return the linked list.

```

Example 2:

```text

**Input:** head = [7]
**Output:** [7]
**Explanation:** The 1st diagram denotes the initial linked list and the 2nd diagram denotes the linked list after inserting the new nodes.
There are no pairs of adjacent nodes, so we return the initial linked list.

```

 

**Constraints:**

	- The number of nodes in the list is in the range `[1, 5000]`.

	- `1 <= Node.val <= 1000`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Insert Greatest Common Divisors in Linked List
    public void solve() {
        // Implement optimal solution for Insert Greatest Common Divisors in Linked List
    }
}
```

---

## 4. Transpose Matrix

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Transpose Matrix](https://leetcode.com/problems/transpose-matrix)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/transpose-matrix?list=neetcode250)

### 📝 Problem Description
Given a 2D integer array `matrix`, return *the **transpose** of* `matrix`.

The **transpose** of a matrix is the matrix flipped over its main diagonal, switching the matrix's row and column indices.

 

Example 1:

```text

**Input:** matrix = [[1,2,3],[4,5,6],[7,8,9]]
**Output:** [[1,4,7],[2,5,8],[3,6,9]]

```

Example 2:

```text

**Input:** matrix = [[1,2,3],[4,5,6]]
**Output:** [[1,4],[2,5],[3,6]]

```

 

**Constraints:**

	- `m == matrix.length`

	- `n == matrix[i].length`

	- `1 <= m, n <= 1000`

	- `1 <= m * n <= 105`

	- `-109 <= matrix[i][j] <= 109`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Transpose Matrix
    public void solve() {
        // Implement optimal solution for Transpose Matrix
    }
}
```

---

## 5. Rotate Image

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Rotate Image](https://leetcode.com/problems/rotate-image/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/rotate-matrix?list=neetcode250)

### 📝 Problem Description
You are given an `n x n` 2D `matrix` representing an image, rotate the image by **90** degrees (clockwise).

You have to rotate the image **in-place**, which means you have to modify the input 2D matrix directly. **DO NOT** allocate another 2D matrix and do the rotation.

 

Example 1:

```text

**Input:** matrix = [[1,2,3],[4,5,6],[7,8,9]]
**Output:** [[7,4,1],[8,5,2],[9,6,3]]

```

Example 2:

```text

**Input:** matrix = [[5,1,9,11],[2,4,8,10],[13,3,6,7],[15,14,12,16]]
**Output:** [[15,13,2,5],[14,3,4,1],[12,6,8,9],[16,7,10,11]]

```

 

**Constraints:**

	- `n == matrix.length == matrix[i].length`

	- `1 <= n <= 20`

	- `-1000 <= matrix[i][j] <= 1000`

### ☕ Java Solution
```java
class Solution {
    public void rotate(int[][] matrix) {
        int l = 0;
        int r = matrix.length - 1;
        
        while ( l < r )
        {
            for(int i = 0; i < r - l; i++)
            {
                int top = l;
                int bottom = r;
                 //save the topleft
                int topLeft = matrix[top][l + i];

                //move bottom left into top left
                matrix[top][l + i] = matrix[bottom - i][l];

                // move bottom right into bottom left
                matrix[bottom - i][l] = matrix[bottom][r - i];

                // move top right into bottom right
                matrix[bottom][r - i] = matrix[top + i][r];

                // move top left into top right
                matrix[top + i][r] = topLeft;
                
            }
            
            r -= 1;
            l += 1;
        }
    }
}
```

---

## 6. Spiral Matrix

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Spiral Matrix](https://leetcode.com/problems/spiral-matrix/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/spiral-matrix?list=neetcode250)

### 📝 Problem Description
Given an `m x n` `matrix`, return *all elements of the* `matrix` *in spiral order*.

 

Example 1:

```text

**Input:** matrix = [[1,2,3],[4,5,6],[7,8,9]]
**Output:** [1,2,3,6,9,8,7,4,5]

```

Example 2:

```text

**Input:** matrix = [[1,2,3,4],[5,6,7,8],[9,10,11,12]]
**Output:** [1,2,3,4,8,12,11,10,9,5,6,7]

```

 

**Constraints:**

	- `m == matrix.length`

	- `n == matrix[i].length`

	- `1 <= m, n <= 10`

	- `-100 <= matrix[i][j] <= 100`

### ☕ Java Solution
```java
class Solution {
    public int[][] generateMatrix(int n) {
        int[][] ans = new int[n][n];

        int r1=0, r2=n-1;
        int c1=0, c2=n-1;
        int elem = 1;
        while(r2>=r1 && c2>=c1){
            for(int i=c1; i<=c2; i++){
                ans[r1][i] = elem++;
            }
            for(int j=r1+1; j<=r2-1; j++){
                ans[j][c2] = elem++;
            }
            if(r2>r1 && c2>c1){
                for (int i = c2; i >= c1; i--){
                    ans[r2][i] = elem++;
                }
                for (int j = r2-1; j>=r1+1; j--){
                    ans[j][c1] = elem++;
                }
            }
            r1++;
            r2--;
            c1++;
            c2--;
        }
        return ans;
    }
}
```

---

## 7. Set Matrix Zeroes

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Set Matrix Zeroes](https://leetcode.com/problems/set-matrix-zeroes/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/set-zeroes-in-matrix?list=neetcode250)

### 📝 Problem Description
Given an `m x n` integer matrix `matrix`, if an element is `0`, set its entire row and column to `0`'s.

You must do it in place.

 

Example 1:

```text

**Input:** matrix = [[1,1,1],[1,0,1],[1,1,1]]
**Output:** [[1,0,1],[0,0,0],[1,0,1]]

```

Example 2:

```text

**Input:** matrix = [[0,1,2,0],[3,4,5,2],[1,3,1,5]]
**Output:** [[0,0,0,0],[0,4,5,0],[0,3,1,0]]

```

 

**Constraints:**

	- `m == matrix.length`

	- `n == matrix[0].length`

	- `1 <= m, n <= 200`

	- `-231 <= matrix[i][j] <= 231 - 1`

 

**Follow up:**

	- A straightforward solution using `O(mn)` space is probably a bad idea.

	- A simple improvement uses `O(m + n)` space, but still not the best solution.

	- Could you devise a constant space solution?

### ☕ Java Solution
```java
class Solution {

    public void setZeroes(int[][] matrix) {
        int rows = matrix.length;
        int cols = matrix[0].length;
        boolean firstRow = false;

        for (int i = 0; i < rows; i++) {
            for (int j = 0; j < cols; j++) {
                if (matrix[i][j] == 0) {
                    matrix[0][j] = 0;
                    if (i == 0) {
                        firstRow = true;
                    } else {
                        matrix[i][0] = 0;
                    }
                }
            }
        }

        for (int i = 1; i < rows; i++) {
            for (int j = 1; j < cols; j++) {
                if (matrix[0][j] == 0 || matrix[i][0] == 0) {
                    matrix[i][j] = 0;
                }
            }
        }

        if (matrix[0][0] == 0) {
            for (int i = 0; i < rows; i++) {
                matrix[i][0] = 0;
            }
        }

        if (firstRow) {
            for (int j = 0; j < cols; j++) {
                matrix[0][j] = 0;
            }
        }
    }
}
```

---

## 8. Happy Number

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Happy Number](https://leetcode.com/problems/happy-number/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/non-cyclical-number?list=neetcode250)

### 📝 Problem Description
Write an algorithm to determine if a number `n` is happy.

A **happy number** is a number defined by the following process:

	- Starting with any positive integer, replace the number by the sum of the squares of its digits.

	- Repeat the process until the number equals 1 (where it will stay), or it **loops endlessly in a cycle** which does not include 1.

	- Those numbers for which this process **ends in 1** are happy.

Return `true` *if* `n` *is a happy number, and* `false` *if not*.

 

Example 1:

```text

**Input:** n = 19
**Output:** true
**Explanation:**
12 + 92 = 82
82 + 22 = 68
62 + 82 = 100
12 + 02 + 02 = 1

```

Example 2:

```text

**Input:** n = 2
**Output:** false

```

 

**Constraints:**

	- `1 <= n <= 231 - 1`

### ☕ Java Solution
```java
class Solution {

    public boolean isHappy(int n) {
        if (n == 1 || n == -1) {
            return true;
        }

        Set<Integer> visit = new HashSet<Integer>();

        // compute square until getting duplicate value
        while (!visit.contains(n)) {
            visit.add(n);
            // using helper function to compute the sum of squares
            n = sumOfSquare(n);

            if (n == 1) return true;
        }

        return false;
    }

    public int sumOfSquare(int n) {
        int output = 0;

        while (n != 0) {
            int digit = n % 10;
            digit = digit * digit;
            output += digit;
            n = n / 10;
        }

        return output;
    }
}
```

---

## 9. Plus One

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Plus One](https://leetcode.com/problems/plus-one/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/plus-one?list=neetcode250)

### 📝 Problem Description
You are given a **large integer** represented as an integer array `digits`, where each `digits[i]` is the `ith` digit of the integer. The digits are ordered from most significant to least significant in left-to-right order. The large integer does not contain any leading `0`'s.

Increment the large integer by one and return *the resulting array of digits*.

 

Example 1:

```text

**Input:** digits = [1,2,3]
**Output:** [1,2,4]
**Explanation:** The array represents the integer 123.
Incrementing by one gives 123 + 1 = 124.
Thus, the result should be [1,2,4].

```

Example 2:

```text

**Input:** digits = [4,3,2,1]
**Output:** [4,3,2,2]
**Explanation:** The array represents the integer 4321.
Incrementing by one gives 4321 + 1 = 4322.
Thus, the result should be [4,3,2,2].

```

Example 3:

```text

**Input:** digits = [9]
**Output:** [1,0]
**Explanation:** The array represents the integer 9.
Incrementing by one gives 9 + 1 = 10.
Thus, the result should be [1,0].

```

 

**Constraints:**

	- `1 <= digits.length <= 100`

	- `0 <= digits[i] <= 9`

	- `digits` does not contain any leading `0`'s.

### ☕ Java Solution
```java
class Solution {

    public int[] plusOne(int[] digits) {
        final int len = digits.length;
        int[] newDigits = new int[len + 1];
        int carry = 1;
        int currSum = 0;
        for (int i = len - 1; i >= 0; i--) {
            currSum = digits[i] + carry;
            if (currSum > 9) {
                digits[i] = currSum % 10;
                newDigits[i + 1] = digits[i];
                carry = 1;
            } else {
                digits[i] = currSum;
                newDigits[i + 1] = digits[i];
                carry = 0;
                break;
            }
        }

        if (carry == 1) {
            newDigits[0] = 1;
            return newDigits;
        }

        return digits;
    }
}
```

---

## 10. Roman to Integer

- **Difficulty:** 🟢 Easy
- **Category:** Math & Geometry
- **LeetCode Link:** [Roman to Integer](https://leetcode.com/problems/roman-to-integer/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/roman-to-integer?list=neetcode250)

### 📝 Problem Description
Roman numerals are represented by seven different symbols: `I`, `V`, `X`, `L`, `C`, `D` and `M`.

```text

**Symbol**       **Value**
I             1
V             5
X             10
L             50
C             100
D             500
M             1000
```

For example, `2` is written as `II` in Roman numeral, just two ones added together. `12` is written as `XII`, which is simply `X + II`. The number `27` is written as `XXVII`, which is `XX + V + II`.

Roman numerals are usually written largest to smallest from left to right. However, the numeral for four is not `IIII`. Instead, the number four is written as `IV`. Because the one is before the five we subtract it making four. The same principle applies to the number nine, which is written as `IX`. There are six instances where subtraction is used:

	- `I` can be placed before `V` (5) and `X` (10) to make 4 and 9. 

	- `X` can be placed before `L` (50) and `C` (100) to make 40 and 90. 

	- `C` can be placed before `D` (500) and `M` (1000) to make 400 and 900.

Given a roman numeral, convert it to an integer.

 

Example 1:

```text

**Input:** s = "III"
**Output:** 3
**Explanation:** III = 3.

```

Example 2:

```text

**Input:** s = "LVIII"
**Output:** 58
**Explanation:** L = 50, V= 5, III = 3.

```

Example 3:

```text

**Input:** s = "MCMXCIV"
**Output:** 1994
**Explanation:** M = 1000, CM = 900, XC = 90 and IV = 4.

```

 

**Constraints:**

	- `1 <= s.length <= 15`

	- `s` contains only the characters `('I', 'V', 'X', 'L', 'C', 'D', 'M')`.

	- It is **guaranteed** that `s` is a valid roman numeral in the range `[1, 3999]`.

### ☕ Java Solution
```java
class Solution {
    public int romanToInt(String s) {
        HashMap<Character, Integer> map = new HashMap();
        map.put('I', 1);
        map.put('V' ,5);
        map.put('X' ,10);
        map.put('L' ,50);
        map.put('C' ,100);
        map.put('D' ,500);
        map.put('M' ,1000);

        int result = 0;
        for(int i=0; i < s.length(); i++){
            if (i > 0 && map.get(s.charAt(i)) > map.get(s.charAt(i-1)))  {
                result += map.get(s.charAt(i)) - 2*map.get(s.charAt(i-1));
            } else {
                result += map.get(s.charAt(i));
            }
    }
    return result;
}
}
```

---

## 11. Pow(x, n)

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Pow(x, n)](https://leetcode.com/problems/powx-n/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/pow-x-n?list=neetcode250)

### 📝 Problem Description
Implement pow(x, n), which calculates `x` raised to the power `n` (i.e., `xn`).

 

Example 1:

```text

**Input:** x = 2.00000, n = 10
**Output:** 1024.00000

```

Example 2:

```text

**Input:** x = 2.10000, n = 3
**Output:** 9.26100

```

Example 3:

```text

**Input:** x = 2.00000, n = -2
**Output:** 0.25000
**Explanation:** 2-2 = 1/22 = 1/4 = 0.25

```

 

**Constraints:**

	- `-100.0 < x < 100.0`

	- `-231 <= n <= 231-1`

	- `n` is an integer.

	- Either `x` is not zero or `n > 0`.

	- `-104 <= xn <= 104`

### ☕ Java Solution
```java
//Instead of using the classic recursive approach i.e. x*pow(x, n-1) just have (x*x), i.e., pow(x*x, n/2).
//This will make the TC logarithmic instead of linear.
//Just take care of the edge cases like Integer.MIN_VALUE, negative power, odd cases.
//Asked in Amazon, Meta, Google, Linkedin, Bloomberg
class Solution {

    public double myPow(double x, int n) {
        if (n == 0) {
            return 1;
        }
        //Make the negative values positive
        else if (n < 0) {
            //whenever even just divide it by 2
            //this will also include Integer.MIN_VALUE
            //We're doing this because if I do -N and N=Integer.MIN_VALUE it'll become a value which is greater than the max value of Integer.MAX_VALUE
            if (n % 2 == 0) {
                n = n / 2;
                n = -n;
                x = (1 / x) * (1 / x);
            } else { //Odds don't need to be divided as their negative is in the positive limit
                n = -n;
                x = 1 / x;
            }
        }
        if (n % 2 == 0) { //even
            return myPow(x * x, n / 2);
        } else { //odd
            return x * myPow(x * x, n / 2);
        }
    }
}
```

---

## 12. Multiply Strings

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Multiply Strings](https://leetcode.com/problems/multiply-strings/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/multiply-strings?list=neetcode250)

### 📝 Problem Description
Given two non-negative integers `num1` and `num2` represented as strings, return the product of `num1` and `num2`, also represented as a string.

**Note:** You must not use any built-in BigInteger library or convert the inputs to integer directly.

 

Example 1:

```text
**Input:** num1 = "2", num2 = "3"
**Output:** "6"

```
Example 2:

```text
**Input:** num1 = "123", num2 = "456"
**Output:** "56088"

```

 

**Constraints:**

	- `1 <= num1.length, num2.length <= 200`

	- `num1` and `num2` consist of digits only.

	- Both `num1` and `num2` do not contain any leading zero, except the number `0` itself.

### ☕ Java Solution
```java
class Solution {

    public String multiply(String num1, String num2) {
        if ("0".equals(num1) || "0".equals(num2)) {
            return "0";
        }

        int[] res = new int[num1.length() + num2.length()];

        num1 = reverseString(num1);
        num2 = reverseString(num2);

        for (int i = 0; i < num1.length(); i++) {
            for (int j = 0; j < num2.length(); j++) {
                int digit =
                    Integer.valueOf(String.valueOf(num1.charAt(i))) *
                    Integer.valueOf(String.valueOf(num2.charAt(j)));
                res[i + j] += digit;
                res[i + j + 1] += res[i + j] / 10;
                res[i + j] = res[i + j] % 10;
            }
        }

        reverseArrayInPlace(res);

        // Get the proper starting point to avoid leading zeros
        int startIndex = 0;
        while (startIndex < res.length) {
            if (res[startIndex] != 0) {
                break;
            }
            startIndex++;
        }

        StringBuilder buildResponse = new StringBuilder();
        for (int i = startIndex; i < res.length; i++) {
            buildResponse.append(res[i]);
        }

        return buildResponse.toString();
    }

    private String reverseString(String str) {
        StringBuilder reversedStr = new StringBuilder(str);
        reversedStr.reverse();
        return reversedStr.toString();
    }

    private void reverseArrayInPlace(int[] arr) {
        for (int i = 0; i < arr.length / 2; i++) {
            int temp = arr[i];
            arr[i] = arr[arr.length - i - 1];
            arr[arr.length - i - 1] = temp;
        }
    }
}
```

---

## 13. Detect Squares

- **Difficulty:** 🟡 Medium
- **Category:** Math & Geometry
- **LeetCode Link:** [Detect Squares](https://leetcode.com/problems/detect-squares/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/count-squares?list=neetcode250)

### 📝 Problem Description
You are given a stream of points on the X-Y plane. Design an algorithm that:

	- **Adds** new points from the stream into a data structure. **Duplicate** points are allowed and should be treated as different points.

	- Given a query point, **counts** the number of ways to choose three points from the data structure such that the three points and the query point form an **axis-aligned square** with **positive area**.

An **axis-aligned square** is a square whose edges are all the same length and are either parallel or perpendicular to the x-axis and y-axis.

Implement the `DetectSquares` class:

	- `DetectSquares()` Initializes the object with an empty data structure.

	- `void add(int[] point)` Adds a new point `point = [x, y]` to the data structure.

	- `int count(int[] point)` Counts the number of ways to form **axis-aligned squares** with point `point = [x, y]` as described above.

 

Example 1:

```text

**Input**
["DetectSquares", "add", "add", "add", "count", "count", "add", "count"]
[[], [[3, 10]], [[11, 2]], [[3, 2]], [[11, 10]], [[14, 8]], [[11, 2]], [[11, 10]]]
**Output**
[null, null, null, null, 1, 0, null, 2]

**Explanation**
DetectSquares detectSquares = new DetectSquares();
detectSquares.add([3, 10]);
detectSquares.add([11, 2]);
detectSquares.add([3, 2]);
detectSquares.count([11, 10]); // return 1. You can choose:
                               //   - The first, second, and third points
detectSquares.count([14, 8]);  // return 0. The query point cannot form a square with any points in the data structure.
detectSquares.add([11, 2]);    // Adding duplicate points is allowed.
detectSquares.count([11, 10]); // return 2. You can choose:
                               //   - The first, second, and third points
                               //   - The first, third, and fourth points

```

 

**Constraints:**

	- `point.length == 2`

	- `0 <= x, y <= 1000`

	- At most `3000` calls **in total** will be made to `add` and `count`.

### ☕ Java Solution
```java
// https://leetcode.com/submissions/detail/761120641/
class DetectSquares {

    private Integer[][] matrix;

    public DetectSquares() {
        matrix = new Integer[1001][1001];
    }

    public void add(int[] point) {
        if (matrix[point[0]][point[1]] == null) {
            matrix[point[0]][point[1]] = 1;
        } else {
            matrix[point[0]][point[1]] = matrix[point[0]][point[1]] + 1;
        }
    }

    public int count(int[] point) {
        int currentSquareCount = 0;
        int currentPointCount = 1;
        int startRow = point[0];
        int startCol = point[1];
        int curRow = point[0];
        int curCol = point[1];

        while (curRow != 0 && curCol != 0) {
            curRow--;
            curCol--;
            if (
                matrix[curRow][curCol] != null &&
                matrix[startRow][curCol] != null &&
                matrix[curRow][startCol] != null
            ) {
                currentSquareCount =
                    currentSquareCount +
                    (
                        currentPointCount *
                        matrix[curRow][curCol] *
                        matrix[startRow][curCol] *
                        matrix[curRow][startCol]
                    );
            }
        }

        curRow = point[0];
        curCol = point[1];
        while (curRow != 1000 && curCol != 1000) {
            curRow++;
            curCol++;
            if (
                matrix[curRow][curCol] != null &&
                matrix[startRow][curCol] != null &&
                matrix[curRow][startCol] != null
            ) {
                currentSquareCount =
                    currentSquareCount +
                    (
                        currentPointCount *
                        matrix[curRow][curCol] *
                        matrix[startRow][curCol] *
                        matrix[curRow][startCol]
                    );
            }
        }

        curRow = point[0];
        curCol = point[1];
        while (curRow != 0 && curCol != 1000) {
            curRow--;
            curCol++;
            if (
                matrix[curRow][curCol] != null &&
                matrix[startRow][curCol] != null &&
                matrix[curRow][startCol] != null
            ) {
                currentSquareCount =
                    currentSquareCount +
                    (
                        currentPointCount *
                        matrix[curRow][curCol] *
                        matrix[startRow][curCol] *
                        matrix[curRow][startCol]
                    );
            }
        }

        curRow = point[0];
        curCol = point[1];
        while (curRow != 1000 && curCol != 0) {
            curRow++;
            curCol--;
            if (
                matrix[curRow][curCol] != null &&
                matrix[startRow][curCol] != null &&
                matrix[curRow][startCol] != null
            ) {
                currentSquareCount =
                    currentSquareCount +
                    (
                        currentPointCount *
                        matrix[curRow][curCol] *
                        matrix[startRow][curCol] *
                        matrix[curRow][startCol]
                    );
            }
        }

        return currentSquareCount;
    }
}
```

---

