# Math & Geometry

**Category #17** • Total 3 Problems (0 Easy, 3 Medium, 0 Hard)

[← Back to Blind 75 README](../README.md)

---

## 1. Rotate Image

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

## 2. Spiral Matrix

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

## 3. Set Matrix Zeroes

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
