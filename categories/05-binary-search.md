# Binary Search

**Category #05** • Total 14 Problems (4 Easy, 7 Medium, 3 Hard)

[← Back to Main README](../README.md)

---

## 1. Binary Search

- **Difficulty:** 🟢 Easy
- **Category:** Binary Search
- **LeetCode Link:** [Binary Search](https://leetcode.com/problems/binary-search/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/binary-search?list=neetcode250)

### 📝 Problem Description
Given an array of integers `nums` which is sorted in ascending order, and an integer `target`, write a function to search `target` in `nums`. If `target` exists, then return its index. Otherwise, return `-1`.

You must write an algorithm with `O(log n)` runtime complexity.

 

Example 1:

```text

**Input:** nums = [-1,0,3,5,9,12], target = 9
**Output:** 4
**Explanation:** 9 exists in nums and its index is 4

```

Example 2:

```text

**Input:** nums = [-1,0,3,5,9,12], target = 2
**Output:** -1
**Explanation:** 2 does not exist in nums so return -1

```

 

**Constraints:**

	- `1 <= nums.length <= 104`

	- `-104 < nums[i], target < 104`

	- All the integers in `nums` are **unique**.

	- `nums` is sorted in ascending order.

### ☕ Java Solution
```java
class BSTIterator {

    TreeNode iterator;
    Queue<Integer> traversal;

    public BSTIterator(TreeNode root) {
        iterator = root;
        traversal = new ArrayDeque<>();
        fillStack(iterator);
    }

    public void fillStack(TreeNode iterator){
        if (iterator.left != null) {
            fillStack(iterator.left);
        }
        traversal.add(iterator.val);
        if (iterator.right != null) {
            fillStack(iterator.right);
        }
    }

    public int next() {
        while (!traversal.isEmpty()) {
            return traversal.poll();
        }
        return -1;
    }

    public boolean hasNext() {
        return !traversal.isEmpty();
    }
}
```

---

## 2. Search Insert Position

- **Difficulty:** 🟢 Easy
- **Category:** Binary Search
- **LeetCode Link:** [Search Insert Position](https://leetcode.com/problems/search-insert-position/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/search-insert-position?list=neetcode250)

### 📝 Problem Description
Given a sorted array of distinct integers and a target value, return the index if the target is found. If not, return the index where it would be if it were inserted in order.

You must write an algorithm with `O(log n)` runtime complexity.

 

Example 1:

```text

**Input:** nums = [1,3,5,6], target = 5
**Output:** 2

```

Example 2:

```text

**Input:** nums = [1,3,5,6], target = 2
**Output:** 1

```

Example 3:

```text

**Input:** nums = [1,3,5,6], target = 7
**Output:** 4

```

 

**Constraints:**

	- `1 <= nums.length <= 104`

	- `-104 <= nums[i] <= 104`

	- `nums` contains **distinct** values sorted in **ascending** order.

	- `-104 <= target <= 104`

### ☕ Java Solution
```java
class Solution {
    public int searchInsert(int[] nums, int target) {
        //o(log n) and o(1)
        int low = 0, high = nums.length;
        while(low < high) {
            int mid = low + (high - low)/2;
            if(target > nums[mid])
                low = mid + 1;
            else
                high = mid;
        }
        return low;
    }
}
```

---

## 3. Guess Number Higher Or Lower

- **Difficulty:** 🟢 Easy
- **Category:** Binary Search
- **LeetCode Link:** [Guess Number Higher Or Lower](https://leetcode.com/problems/guess-number-higher-or-lower/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/guess-number-higher-or-lower?list=neetcode250)

### 📝 Problem Description
We are playing the Guess Game. The game is as follows:

I pick a number from `1` to `n`. You have to guess which number I picked (the number I picked stays the same throughout the game).

Every time you guess wrong, I will tell you whether the number I picked is higher or lower than your guess.

You call a pre-defined API `int guess(int num)`, which returns three possible results:

	- `-1`: Your guess is higher than the number I picked (i.e. `num > pick`).

	- `1`: Your guess is lower than the number I picked (i.e. `num < pick`).

	- `0`: your guess is equal to the number I picked (i.e. `num == pick`).

Return *the number that I picked*.

 

Example 1:

```text

**Input:** n = 10, pick = 6
**Output:** 6

```

Example 2:

```text

**Input:** n = 1, pick = 1
**Output:** 1

```

Example 3:

```text

**Input:** n = 2, pick = 1
**Output:** 1

```

 

**Constraints:**

	- `1 <= n <= 231 - 1`

	- `1 <= pick <= n`

### ☕ Java Solution
```java
public class Solution extends GuessGame {
    public int guessNumber(int n) {
        //return a num between 1,...,n
        int low = 1;
        int high = n;
        
        while(true) {
            int mid = low + (high - low)/2;
            int myGuess = guess(mid);
            if(myGuess == 1)
                low = mid + 1;
            else if(myGuess == -1)
                high = mid - 1;
            else
                return mid;
        }
    }
}
```

---

## 4. Sqrt(x)

- **Difficulty:** 🟢 Easy
- **Category:** Binary Search
- **LeetCode Link:** [Sqrt(x)](https://leetcode.com/problems/sqrtx/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/sqrtx?list=neetcode250)

### 📝 Problem Description
Given a non-negative integer `x`, return *the square root of *`x`* rounded down to the nearest integer*. The returned integer should be **non-negative** as well.

You **must not use** any built-in exponent function or operator.

	- For example, do not use `pow(x, 0.5)` in c++ or `x ** 0.5` in python.

 

Example 1:

```text

**Input:** x = 4
**Output:** 2
**Explanation:** The square root of 4 is 2, so we return 2.

```

Example 2:

```text

**Input:** x = 8
**Output:** 2
**Explanation:** The square root of 8 is 2.82842..., and since we round it down to the nearest integer, 2 is returned.

```

 

**Constraints:**

	- `0 <= x <= 231 - 1`

### ☕ Java Solution
```java
class Solution {
    public int mySqrt(int x) {
        
        // Linear search way -> loop through for all nums till x
        // then see if their square <= x

        // Binary Search way -> we can optimise our approach by observing
        // that nums till x are sorted

        int left = 0;
        int right = x;
        int mid = 0;
        int probableAns = 0;

        while(left <= right){
            mid = left + (right-left)/2;
            if((long)mid*mid <= (long)x){
                probableAns = mid;
                // let's see if we can find a bigger num
                left = mid+1;
            }
            else if((long)mid*mid > (long)x){
                right = mid-1;
            }
        }

        return probableAns;
    }
}
```

---

## 5. Search a 2D Matrix

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Search a 2D Matrix](https://leetcode.com/problems/search-a-2d-matrix/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/search-2d-matrix?list=neetcode250)

### 📝 Problem Description
You are given an `m x n` integer matrix `matrix` with the following two properties:

	- Each row is sorted in non-decreasing order.

	- The first integer of each row is greater than the last integer of the previous row.

Given an integer `target`, return `true` *if* `target` *is in* `matrix` *or* `false` *otherwise*.

You must write a solution in `O(log(m * n))` time complexity.

 

Example 1:

```text

**Input:** matrix = [[1,3,5,7],[10,11,16,20],[23,30,34,60]], target = 3
**Output:** true

```

Example 2:

```text

**Input:** matrix = [[1,3,5,7],[10,11,16,20],[23,30,34,60]], target = 13
**Output:** false

```

 

**Constraints:**

	- `m == matrix.length`

	- `n == matrix[i].length`

	- `1 <= m, n <= 100`

	- `-104 <= matrix[i][j], target <= 104`

### ☕ Java Solution
```java
//Similar to binary search in 1D array, here the search space is from (0,0) to (m-1,n-1)
class Solution {

    public boolean searchMatrix(int[][] matrix, int target) {
        int i = 0, j = matrix[0].length - 1;
        while (i < matrix.length && j >= 0) {
            if (matrix[i][j] == target) {
		 return true;
	    } else if (matrix[i][j] > target) {
		 j--;
	    } else {
		 i++;
	    }
        }
        return false;
    }

    //    Time: O(log(mn)) | Space: O(1)
    public boolean searchMatrix2(int[][] matrix, int target) {
        if(matrix.length == 0) return false;

        int rows = matrix.length;
        int columns = matrix[0].length;

        int low = 0;
        int high = rows * columns;

        while(low < high) {
            int mid = (low+high)/2;

            if(matrix[mid/columns][mid%columns] == target) {
                return true;
            } else if (matrix[mid/columns][mid%columns] < target) {
                low = mid+1;
            } else {
                high = mid;
            }
        }
        return false;
    }
}
```

---

## 6. Koko Eating Bananas

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Koko Eating Bananas](https://leetcode.com/problems/koko-eating-bananas/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/eating-bananas?list=neetcode250)

### 📝 Problem Description
Koko loves to eat bananas. There are `n` piles of bananas, the `ith` pile has `piles[i]` bananas. The guards have gone and will come back in `h` hours.

Koko can decide her bananas-per-hour eating speed of `k`. Each hour, she chooses some pile of bananas and eats `k` bananas from that pile. If the pile has less than `k` bananas, she eats all of them instead and will not eat any more bananas during this hour.

Koko likes to eat slowly but still wants to finish eating all the bananas before the guards return.

Return *the minimum integer* `k` *such that she can eat all the bananas within* `h` *hours*.

 

Example 1:

```text

**Input:** piles = [3,6,7,11], h = 8
**Output:** 4

```

Example 2:

```text

**Input:** piles = [30,11,23,4,20], h = 5
**Output:** 30

```

Example 3:

```text

**Input:** piles = [30,11,23,4,20], h = 6
**Output:** 23

```

 

**Constraints:**

	- `1 <= piles.length <= 104`

	- `piles.length <= h <= 109`

	- `1 <= piles[i] <= 109`

### ☕ Java Solution
```java
class Solution {

    public int minEatingSpeed(int[] piles, int h) {
        // Initalize the left and right boundaries
        int left = 1, right = 1;
        for (int pile : piles) {
            right = Math.max(right, pile);
        }

        while (left < right) {
            // Get the middle index between left and right boundary indexes.
            // hourSpent stands for the total hour Koko spends.
            int middle = (left + right) / 2;
            int hourSpent = 0;

            // Iterate over the piles and calculate hourSpent.
            // We increase the hourSpent by ceil(pile / middle)
            for (int pile : piles) {
                hourSpent += Math.ceil((double) pile / middle);
            }

            // Check if middle is a workable speed, and cut the search space by half.
            if (hourSpent <= h) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }

        // Once the left and right boundaries coincide, we find the target value,
        // that is, the minimum workable eating speed.
        return right;
    }
}
```

---

## 7. Capacity to Ship Packages Within D Days

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Capacity to Ship Packages Within D Days](https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/capacity-to-ship-packages-within-d-days?list=neetcode250)

### 📝 Problem Description
A conveyor belt has packages that must be shipped from one port to another within `days` days.

The `ith` package on the conveyor belt has a weight of `weights[i]`. Each day, we load the ship with packages on the conveyor belt (in the order given by `weights`). We may not load more weight than the maximum weight capacity of the ship.

Return the least weight capacity of the ship that will result in all the packages on the conveyor belt being shipped within `days` days.

 

Example 1:

```text

**Input:** weights = [1,2,3,4,5,6,7,8,9,10], days = 5
**Output:** 15
**Explanation:** A ship capacity of 15 is the minimum to ship all the packages in 5 days like this:
1st day: 1, 2, 3, 4, 5
2nd day: 6, 7
3rd day: 8
4th day: 9
5th day: 10

Note that the cargo must be shipped in the order given, so using a ship of capacity 14 and splitting the packages into parts like (2, 3, 4, 5), (1, 6, 7), (8), (9), (10) is not allowed.

```

Example 2:

```text

**Input:** weights = [3,2,2,4,1,4], days = 3
**Output:** 6
**Explanation:** A ship capacity of 6 is the minimum to ship all the packages in 3 days like this:
1st day: 3, 2
2nd day: 2, 4
3rd day: 1, 4

```

Example 3:

```text

**Input:** weights = [1,2,3,1,1], days = 4
**Output:** 3
**Explanation:**
1st day: 1
2nd day: 2
3rd day: 3
4th day: 1, 1

```

 

**Constraints:**

	- `1 <= days <= weights.length <= 5 * 104`

	- `1 <= weights[i] <= 500`

### ☕ Java Solution
```java
class Solution {
    public boolean canShip(int cap, int days, int[] weights){
        int ships=1, currCap=cap;
        for(int w: weights){
            if(currCap - w < 0){
                ships += 1;
                currCap = cap;
            }
            currCap -= w;
        }
        return ships <= days;
    }
    public int shipWithinDays(int[] weights, int days) {
        int l=0, r=0;

        for(int w: weights){
            l = Math.max(l, w);
            r += w;
        }
        //We can improve lower bound by taking max of the average capacity and max weight
        l = Math.max(l,r/days);

        int res = r;

        while(l <= r){
            int cap = (l+r)/2;
            if(canShip(cap, days, weights)){
                res = Math.min(res, cap);
                r = cap-1;
            }else{
                l = cap+1;
            }
        }
        return res;
    }
}
```

---

## 8. Find Minimum In Rotated Sorted Array

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Find Minimum In Rotated Sorted Array](https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/find-minimum-in-rotated-sorted-array?list=neetcode250)

### 📝 Problem Description
Suppose an array of length `n` sorted in ascending order is **rotated** between `1` and `n` times. For example, the array `nums = [0,1,2,4,5,6,7]` might become:

	- `[4,5,6,7,0,1,2]` if it was rotated `4` times.

	- `[0,1,2,4,5,6,7]` if it was rotated `7` times.

Notice that **rotating** an array `[a[0], a[1], a[2], ..., a[n-1]]` 1 time results in the array `[a[n-1], a[0], a[1], a[2], ..., a[n-2]]`.

Given the sorted rotated array `nums` of **unique** elements, return *the minimum element of this array*.

You must write an algorithm that runs in `O(log n) time`.

 

Example 1:

```text

**Input:** nums = [3,4,5,1,2]
**Output:** 1
**Explanation:** The original array was [1,2,3,4,5] rotated 3 times.

```

Example 2:

```text

**Input:** nums = [4,5,6,7,0,1,2]
**Output:** 0
**Explanation:** The original array was [0,1,2,4,5,6,7] and it was rotated 4 times.

```

Example 3:

```text

**Input:** nums = [11,13,15,17]
**Output:** 11
**Explanation:** The original array was [11,13,15,17] and it was rotated 4 times. 

```

 

**Constraints:**

	- `n == nums.length`

	- `1 <= n <= 5000`

	- `-5000 <= nums[i] <= 5000`

	- All the integers of `nums` are **unique**.

	- `nums` is sorted and rotated between `1` and `n` times.

### ☕ Java Solution
```java
class Solution {

    public int findMin(int[] nums) {
        int l = 0;
        int r = nums.length - 1;

        while (l <= r) {
            if (nums[l] <= nums[r]) {
                return nums[l];
            }

            int mid = (l + r) / 2;
            if (nums[mid] >= nums[l]) {
                l = mid + 1;
            } else {
                r = mid;
            }
        }
        return 0;
    }
}
```

---

## 9. Search In Rotated Sorted Array

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Search In Rotated Sorted Array](https://leetcode.com/problems/search-in-rotated-sorted-array/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/find-target-in-rotated-sorted-array?list=neetcode250)

### 📝 Problem Description
There is an integer array `nums` sorted in ascending order (with **distinct** values).

Prior to being passed to your function, `nums` is **possibly left rotated** at an unknown index `k` (`1 <= k < nums.length`) such that the resulting array is `[nums[k], nums[k+1], ..., nums[n-1], nums[0], nums[1], ..., nums[k-1]]` (**0-indexed**). For example, `[0,1,2,4,5,6,7]` might be left rotated by `3` indices and become `[4,5,6,7,0,1,2]`.

Given the array `nums` **after** the possible rotation and an integer `target`, return *the index of *`target`* if it is in *`nums`*, or *`-1`* if it is not in *`nums`.

You must write an algorithm with `O(log n)` runtime complexity.

 

Example 1:

```text
**Input:** nums = [4,5,6,7,0,1,2], target = 0
**Output:** 4

```
Example 2:

```text
**Input:** nums = [4,5,6,7,0,1,2], target = 3
**Output:** -1

```
Example 3:

```text
**Input:** nums = [1], target = 0
**Output:** -1

```

 

**Constraints:**

	- `1 <= nums.length <= 5000`

	- `-104 <= nums[i] <= 104`

	- All values of `nums` are **unique**.

	- `nums` is an ascending array that is possibly rotated.

	- `-104 <= target <= 104`

### ☕ Java Solution
```java
class Solution {
    public int search(int[] nums, int target) {

        int l = 0;
        int r = nums.length - 1;

        while(l<=r){

            int mid = (l+r)/2;

            if(nums[mid] == target){
                return mid;
            }
            //left sorted
            if(nums[l]<=nums[mid]){
                if(target > nums[mid] || target < nums[l]){
                    l = mid + 1;
                }else{
                    r = mid - 1;
                }
            }else{//right sorted
                if(target < nums[mid] || target > nums [r]){
                    r = mid - 1;
                }else{
                    l = mid + 1;
                }
            }

        }

        return -1;
    }
}
```

---

## 10. Search In Rotated Sorted Array II

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Search In Rotated Sorted Array II](https://leetcode.com/problems/search-in-rotated-sorted-array-ii/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/search-in-rotated-sorted-array-ii?list=neetcode250)

### 📝 Problem Description
There is an integer array `nums` sorted in non-decreasing order (not necessarily with **distinct** values).

Before being passed to your function, `nums` is **rotated** at an unknown pivot index `k` (`0 <= k < nums.length`) such that the resulting array is `[nums[k], nums[k+1], ..., nums[n-1], nums[0], nums[1], ..., nums[k-1]]` (**0-indexed**). For example, `[0,1,2,4,4,4,5,6,6,7]` might be rotated at pivot index `5` and become `[4,5,6,6,7,0,1,2,4,4]`.

Given the array `nums` **after** the rotation and an integer `target`, return `true`* if *`target`* is in *`nums`*, or *`false`* if it is not in *`nums`*.*

You must decrease the overall operation steps as much as possible.

 

Example 1:

```text
**Input:** nums = [2,5,6,0,0,1,2], target = 0
**Output:** true

```
Example 2:

```text
**Input:** nums = [2,5,6,0,0,1,2], target = 3
**Output:** false

```

 

**Constraints:**

	- `1 <= nums.length <= 5000`

	- `-104 <= nums[i] <= 104`

	- `nums` is guaranteed to be rotated at some pivot.

	- `-104 <= target <= 104`

 

**Follow up:** This problem is similar to Search in Rotated Sorted Array, but `nums` may contain **duplicates**. Would this affect the runtime complexity? How and why?

### ☕ Java Solution
```java
class Solution {

    public boolean search(int[] nums, int target) {
        int l = 0, r = nums.length - 1;
        while (l <= r) {
            // to avoid duplicates
            while (l < r && nums[l] == nums[l + 1]) ++l;
            while (l < r && nums[r] == nums[r - 1]) --r;

            int m = l + (r - l) / 2;

            int num = (nums[m] < nums[0]) == (target < nums[0])
                ? nums[m]
                : target < nums[0] ? Integer.MIN_VALUE : Integer.MAX_VALUE;

            if (num < target) {
                l = m + 1;
            } else if (num > target) {
                r = m - 1;
            } else {
                return true;
            }
        }
        return false;
    }
}
```

---

## 11. Time Based Key Value Store

- **Difficulty:** 🟡 Medium
- **Category:** Binary Search
- **LeetCode Link:** [Time Based Key Value Store](https://leetcode.com/problems/time-based-key-value-store/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/time-based-key-value-store?list=neetcode250)

### 📝 Problem Description
Design a time-based key-value data structure that can store multiple values for the same key at different time stamps and retrieve the key's value at a certain timestamp.

Implement the `TimeMap` class:

	- `TimeMap()` Initializes the object of the data structure.

	- `void set(String key, String value, int timestamp)` Stores the key `key` with the value `value` at the given time `timestamp`.

	- `String get(String key, int timestamp)` Returns a value such that `set` was called previously, with `timestamp_prev <= timestamp`. If there are multiple such values, it returns the value associated with the largest `timestamp_prev`. If there are no values, it returns `""`.

 

Example 1:

```text

**Input**
["TimeMap", "set", "get", "get", "set", "get", "get"]
[[], ["foo", "bar", 1], ["foo", 1], ["foo", 3], ["foo", "bar2", 4], ["foo", 4], ["foo", 5]]
**Output**
[null, null, "bar", "bar", null, "bar2", "bar2"]

**Explanation**
TimeMap timeMap = new TimeMap();
timeMap.set("foo", "bar", 1);  // store the key "foo" and value "bar" along with timestamp = 1.
timeMap.get("foo", 1);         // return "bar"
timeMap.get("foo", 3);         // return "bar", since there is no value corresponding to foo at timestamp 3 and timestamp 2, then the only value is at timestamp 1 is "bar".
timeMap.set("foo", "bar2", 4); // store the key "foo" and value "bar2" along with timestamp = 4.
timeMap.get("foo", 4);         // return "bar2"
timeMap.get("foo", 5);         // return "bar2"

```

 

**Constraints:**

	- `1 <= key.length, value.length <= 100`

	- `key` and `value` consist of lowercase English letters and digits.

	- `1 <= timestamp <= 107`

	- All the timestamps `timestamp` of `set` are strictly increasing.

	- At most `2 * 105` calls will be made to `set` and `get`.

### ☕ Java Solution
```java
class TimeMap {

    HashMap<String, List<Pair<String, Integer>>> map;

    public TimeMap() {
        map = new HashMap<>();
    }

    public void set(String key, String value, int timestamp) {
        if (!map.containsKey(key)) map.put(key, new ArrayList<>());
        map.get(key).add(new Pair(value, timestamp));
    }

    public String get(String key, int timestamp) {
        if (!map.containsKey(key)) return "";
        List<Pair<String, Integer>> list = map.get(key);
        return search(list, timestamp);
    }

    public String search(List<Pair<String, Integer>> list, int timestamp) {
        int start = 0;
        int end = list.size() - 1;
        while (start < end) {
            int mid = start + (end - start + 1) / 2;
            if (list.get(mid).getValue() <= timestamp) start = mid; else end =
                mid - 1;
        }
        return list.get(start).getValue() <= timestamp
            ? list.get(start).getKey()
            : "";
    }
}
```

---

## 12. Split Array Largest Sum

- **Difficulty:** 🔴 Hard
- **Category:** Binary Search
- **LeetCode Link:** [Split Array Largest Sum](https://leetcode.com/problems/split-array-largest-sum/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/split-array-largest-sum?list=neetcode250)

### 📝 Problem Description
Given an integer array `nums` and an integer `k`, split `nums` into `k` non-empty subarrays such that the largest sum of any subarray is **minimized**.

Return *the minimized largest sum of the split*.

A **subarray** is a contiguous part of the array.

 

Example 1:

```text

**Input:** nums = [7,2,5,10,8], k = 2
**Output:** 18
**Explanation:** There are four ways to split nums into two subarrays.
The best way is to split it into [7,2,5] and [10,8], where the largest sum among the two subarrays is only 18.

```

Example 2:

```text

**Input:** nums = [1,2,3,4,5], k = 2
**Output:** 9
**Explanation:** There are four ways to split nums into two subarrays.
The best way is to split it into [1,2,3] and [4,5], where the largest sum among the two subarrays is only 9.

```

 

**Constraints:**

	- `1 <= nums.length <= 1000`

	- `0 <= nums[i] <= 106`

	- `1 <= k <= min(50, nums.length)`

### ☕ Java Solution
```java
class Solution {
    public int splitArray(int[] nums, int k) {
        int start = 0;
        int end = 0;

        for (int i = 0; i < nums.length; i++) {
            start = Math.max(start, nums[i]);
            end += nums[i];
        }

        while (start < end) {
            int mid = start + (end - start) / 2;

            // calculate how many pieces you can divide this in with this max sum
            int sum = 0;
            int pieces = 1;
            for(int num : nums) {
                if (sum + num > mid) {
                    sum = num;
                    pieces++;
                } else {
                    sum += num;
                }
            }

            if (pieces > k) {
                start = mid + 1;
            } else {
                end = mid;
            }

        }
        return end; // here start == end
    }
}
```

---

## 13. Median of Two Sorted Arrays

- **Difficulty:** 🔴 Hard
- **Category:** Binary Search
- **LeetCode Link:** [Median of Two Sorted Arrays](https://leetcode.com/problems/median-of-two-sorted-arrays/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/median-of-two-sorted-arrays?list=neetcode250)

### 📝 Problem Description
Given two sorted arrays `nums1` and `nums2` of size `m` and `n` respectively, return **the median** of the two sorted arrays.

The overall run time complexity should be `O(log (m+n))`.

 

Example 1:

```text

**Input:** nums1 = [1,3], nums2 = [2]
**Output:** 2.00000
**Explanation:** merged array = [1,2,3] and median is 2.

```

Example 2:

```text

**Input:** nums1 = [1,2], nums2 = [3,4]
**Output:** 2.50000
**Explanation:** merged array = [1,2,3,4] and median is (2 + 3) / 2 = 2.5.

```

 

**Constraints:**

	- `nums1.length == m`

	- `nums2.length == n`

	- `0 <= m <= 1000`

	- `0 <= n <= 1000`

	- `1 <= m + n <= 2000`

	- `-106 <= nums1[i], nums2[i] <= 106`

### ☕ Java Solution
```java
/*Brute-force solution (Linear)*/
/*
// Runtime: O(m+n)
// Extra Space: O(m+n)
// 
class Solution {
    public double findMedianSortedArrays(int[] nums1, int[] nums2) {
        int m = nums1.length;
        int n = nums2.length;
        int[] nums = new int[m+n];
        int i = 0, j = 0;
        int k = 0;
        while (i<m && j<n) {
            if (nums1[i]<nums2[j]) nums[k++] = nums1[i++];
            else nums[k++] = nums2[j++];
        }
        for (; i<m; i++) nums[k++] = nums1[i];
        for (; j<n; j++) nums[k++] = nums2[j];
        if ((m+n)%2 == 0) {
            return ((float)nums[(m+n-1)/2]+(float)nums[(m+n)/2])/(float)2;
        } else return (float)nums[(m+n-1)/2];
    }
}
*/
/* Optimized solution (Logarithmic) */

// Runtime: O(log(min(m,n)))
// Extra Space: O(1)

class Solution {

    public double findMedianSortedArrays(int[] nums1, int[] nums2) {
        int m = nums1.length;
        int n = nums2.length;

        if (m > n) {
            return findMedianSortedArrays(nums2, nums1);
        }

        int total = m + n;
        int half = (total + 1) / 2;

        int left = 0;
        int right = m;

        var result = 0.0;

        while (left <= right) {
            int i = left + (right - left) / 2;
            int j = half - i;

            // get the four points around possible median
            int left1 = (i > 0) ? nums1[i - 1] : Integer.MIN_VALUE;
            int right1 = (i < m) ? nums1[i] : Integer.MAX_VALUE;
            int left2 = (j > 0) ? nums2[j - 1] : Integer.MIN_VALUE;
            int right2 = (j < n) ? nums2[j] : Integer.MAX_VALUE;

            // partition is correct
            if (left1 <= right2 && left2 <= right1) {
                // even
                if (total % 2 == 0) {
                    result =
                        (Math.max(left1, left2) + Math.min(right1, right2)) /
                        2.0;
                    // odd
                } else {
                    result = Math.max(left1, left2);
                }
                break;
            }
            // partition is wrong (update left/right pointers)
            else if (left1 > right2) {
                right = i - 1;
            } else {
                left = i + 1;
            }
        }

        return result;
    }
}
```

---

## 14. Find in Mountain Array

- **Difficulty:** 🔴 Hard
- **Category:** Binary Search
- **LeetCode Link:** [Find in Mountain Array](https://leetcode.com/problems/find-in-mountain-array)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/find-in-mountain-array?list=neetcode250)

### 📝 Problem Description
*(This problem is an **interactive problem**.)*

You may recall that an array `arr` is a **mountain array** if and only if:

	- `arr.length >= 3`

	- There exists some `i` with `0 < i < arr.length - 1` such that:
	
		`arr[0] < arr[1] < ... < arr[i - 1] < arr[i]`

		- `arr[i] > arr[i + 1] > ... > arr[arr.length - 1]`

	
	

Given a mountain array `mountainArr`, return the **minimum** `index` such that `mountainArr.get(index) == target`. If such an `index` does not exist, return `-1`.

**You cannot access the mountain array directly.** You may only access the array using a `MountainArray` interface:

	- `MountainArray.get(k)` returns the element of the array at index `k` (0-indexed).

	- `MountainArray.length()` returns the length of the array.

Submissions making more than `100` calls to `MountainArray.get` will be judged *Wrong Answer*. Also, any solutions that attempt to circumvent the judge will result in disqualification.

 

Example 1:

```text

**Input:** mountainArr = [1,2,3,4,5,3,1], target = 3
**Output:** 2
**Explanation:** 3 exists in the array, at index=2 and index=5. Return the minimum index, which is 2.
```

Example 2:

```text

**Input:** mountainArr = [0,1,2,4,2,1], target = 3
**Output:** -1
**Explanation:** 3 does not exist in `the array,` so we return -1.

```

 

**Constraints:**

	- `3 <= mountainArr.length() <= 104`

	- `0 <= target <= 109`

	- `0 <= mountainArr.get(index) <= 109`

### ☕ Java Solution
```java
/**
 * // This is MountainArray's API interface.
 * // You should not implement it, or speculate about its implementation
 * interface MountainArray {
 *     public int get(int index) {}
 *     public int length() {}
 * }
 */
 
class Solution {
    public int findInMountainArray(int target, MountainArray mountainArr) {
        int maxIndex = findMax(mountainArr);
        int leftResult = binarySearchLeft(mountainArr, target, maxIndex);
        int rightResult = binarySearchRight(mountainArr, target, maxIndex);

        return (leftResult == -1 && rightResult == -1) ? -1 : leftResult == -1 ? rightResult : leftResult;
    }

    public int findMax(MountainArray array) {
        int left = 0;
        int right = array.length() - 1;

        while (left<=right) {
            int mid = left + (right - left)/2;
            if (array.get(mid) < array.get(mid + 1)) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }

        return left;
    }

    public int binarySearchLeft(MountainArray array, int target, int right) {
        int left = 0;

        while (left<=right) {
            int mid = left + (right - left)/2;
            int midValue = array.get(mid);
            if (midValue < target) {
                left = mid + 1;
            } else if (midValue > target) {
                right = mid - 1;
            } else {
                return mid;
            }
        }
        return -1;
    }

    public int binarySearchRight(MountainArray array, int target, int left) {
        int right = array.length() - 1;

        while (left <= right) {
            int mid = left + (right - left)/2;
            int midValue = array.get(mid);

            if (midValue < target) {
                right = mid - 1;
            } else if (midValue > target) {
                left = mid + 1;
            } else {
                return mid;
            }
        }
        return -1;
    }
}
```

---

