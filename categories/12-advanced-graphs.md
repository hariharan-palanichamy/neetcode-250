# Advanced Graphs

**Category #12** • Total 10 Problems (0 Easy, 4 Medium, 6 Hard)

[← Back to Main README](../README.md)

---

## 1. Path with Minimum Effort

- **Difficulty:** 🟡 Medium
- **Category:** Advanced Graphs
- **LeetCode Link:** [Path with Minimum Effort](https://leetcode.com/problems/path-with-minimum-effort/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/path-with-minimum-effort?list=neetcode250)

### 📝 Problem Description
You are a hiker preparing for an upcoming hike. You are given `heights`, a 2D array of size `rows x columns`, where `heights[row][col]` represents the height of cell `(row, col)`. You are situated in the top-left cell, `(0, 0)`, and you hope to travel to the bottom-right cell, `(rows-1, columns-1)` (i.e., **0-indexed**). You can move **up**, **down**, **left**, or **right**, and you wish to find a route that requires the minimum **effort**.

A route's **effort** is the **maximum absolute difference**** **in heights between two consecutive cells of the route.

Return *the minimum **effort** required to travel from the top-left cell to the bottom-right cell.*

 

Example 1:

```text

**Input:** heights = [[1,2,2],[3,8,2],[5,3,5]]
**Output:** 2
**Explanation:** The route of [1,3,5,3,5] has a maximum absolute difference of 2 in consecutive cells.
This is better than the route of [1,2,2,2,5], where the maximum absolute difference is 3.

```

Example 2:

```text

**Input:** heights = [[1,2,3],[3,8,4],[5,3,5]]
**Output:** 1
**Explanation:** The route of [1,2,3,4,5] has a maximum absolute difference of 1 in consecutive cells, which is better than route [1,3,5,3,5].

```

Example 3:

```text

**Input:** heights = [[1,2,1,1,1],[1,2,1,2,1],[1,2,1,2,1],[1,2,1,2,1],[1,1,1,2,1]]
**Output:** 0
**Explanation:** This route does not require any effort.

```

 

**Constraints:**

	- `rows == heights.length`

	- `columns == heights[i].length`

	- `1 <= rows, columns <= 100`

	- `1 <= heights[i][j] <= 106`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Path with Minimum Effort
    public void solve() {
        // Implement optimal solution for Path with Minimum Effort
    }
}
```

---

## 2. Network Delay Time

- **Difficulty:** 🟡 Medium
- **Category:** Advanced Graphs
- **LeetCode Link:** [Network Delay Time](https://leetcode.com/problems/network-delay-time/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/network-delay-time?list=neetcode250)

### 📝 Problem Description
You are given a network of `n` nodes, labeled from `1` to `n`. You are also given `times`, a list of travel times as directed edges `times[i] = (ui, vi, wi)`, where `ui` is the source node, `vi` is the target node, and `wi` is the time it takes for a signal to travel from source to target.

We will send a signal from a given node `k`. Return *the **minimum** time it takes for all the* `n` *nodes to receive the signal*. If it is impossible for all the `n` nodes to receive the signal, return `-1`.

 

Example 1:

```text

**Input:** times = [[2,1,1],[2,3,1],[3,4,1]], n = 4, k = 2
**Output:** 2

```

Example 2:

```text

**Input:** times = [[1,2,1]], n = 2, k = 1
**Output:** 1

```

Example 3:

```text

**Input:** times = [[1,2,1]], n = 2, k = 2
**Output:** -1

```

 

**Constraints:**

	- `1 <= k <= n <= 100`

	- `1 <= times.length <= 6000`

	- `times[i].length == 3`

	- `1 <= ui, vi <= n`

	- `ui != vi`

	- `0 <= wi <= 100`

	- All the pairs `(ui, vi)` are **unique**. (i.e., no multiple edges.)

### ☕ Java Solution
```java
// Bellman Ford ALgorithm
// Time Complexty (n * t) | Space Complexity O(n) where t is the length of times
class Solution {

    public int networkDelayTime(int[][] times, int n, int k) {
        // initialize an array with max value of size n
        int[] paths = new int[n];
        Arrays.fill(paths, Integer.MAX_VALUE);

        paths[k - 1] = 0;

        for (int i = 0; i < n; i++) {
            // make a copy of paths
            int[] temp = new int[n];
            temp = Arrays.copyOf(paths, paths.length);

            // loop through times
            for (int j = 0; j < times.length; j++) {
                int src = times[j][0]; // source
                int tgt = times[j][1]; // target
                int time = times[j][2]; // time

                if (
                    temp[src - 1] != Integer.MAX_VALUE &&
                    temp[src - 1] + time < temp[tgt - 1]
                ) {
                    temp[tgt - 1] = temp[src - 1] + time;
                }
            }

            // set paths to temp
            paths = temp;
        }

        int result = Integer.MIN_VALUE;

        // calculate max value
        for (int i = 0; i < n; i++) {
            if (paths[i] == Integer.MAX_VALUE) {
                return -1;
            }
            result = Math.max(result, paths[i]);
        }

        // return result
        return result;
    }
}
```

---

## 3. Reconstruct Itinerary

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Reconstruct Itinerary](https://leetcode.com/problems/reconstruct-itinerary/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/reconstruct-flight-path?list=neetcode250)

### 📝 Problem Description
You are given a list of airline `tickets` where `tickets[i] = [fromi, toi]` represent the departure and the arrival airports of one flight. Reconstruct the itinerary in order and return it.

All of the tickets belong to a man who departs from `"JFK"`, thus, the itinerary must begin with `"JFK"`. If there are multiple valid itineraries, you should return the itinerary that has the smallest lexical order when read as a single string.

	- For example, the itinerary `["JFK", "LGA"]` has a smaller lexical order than `["JFK", "LGB"]`.

You may assume all tickets form at least one valid itinerary. You must use all the tickets once and only once.

 

Example 1:

```text

**Input:** tickets = [["MUC","LHR"],["JFK","MUC"],["SFO","SJC"],["LHR","SFO"]]
**Output:** ["JFK","MUC","LHR","SFO","SJC"]

```

Example 2:

```text

**Input:** tickets = [["JFK","SFO"],["JFK","ATL"],["SFO","ATL"],["ATL","JFK"],["ATL","SFO"]]
**Output:** ["JFK","ATL","JFK","SFO","ATL","SFO"]
**Explanation:** Another possible reconstruction is ["JFK","SFO","ATL","JFK","ATL","SFO"] but it is larger in lexical order.

```

 

**Constraints:**

	- `1 <= tickets.length <= 300`

	- `tickets[i].length == 2`

	- `fromi.length == 3`

	- `toi.length == 3`

	- `fromi` and `toi` consist of uppercase English letters.

	- `fromi != toi`

### ☕ Java Solution
```java
class Solution {

    public List<String> findItinerary(List<List<String>> tickets) {
        LinkedList<String> itinerary = new LinkedList<>();
        Map<String, PriorityQueue<String>> graph = new HashMap<>();
        Stack<String> stack = new Stack<>();

        for (List<String> ticket : tickets) {
            graph
                .computeIfAbsent(ticket.get(0), k -> new PriorityQueue<>())
                .add(ticket.get(1));
        }

        stack.push("JFK");
        while (!stack.isEmpty()) {
            String nextDestination = stack.peek();

            if (
                !graph
                    .getOrDefault(nextDestination, new PriorityQueue<>())
                    .isEmpty()
            ) {
                stack.push(graph.get(nextDestination).poll());
            } else {
                itinerary.addFirst(stack.pop());
            }
        }
        return itinerary;
    }
}
```

---

## 4. Min Cost to Connect All Points

- **Difficulty:** 🟡 Medium
- **Category:** Advanced Graphs
- **LeetCode Link:** [Min Cost to Connect All Points](https://leetcode.com/problems/min-cost-to-connect-all-points/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/min-cost-to-connect-points?list=neetcode250)

### 📝 Problem Description
You are given an array `points` representing integer coordinates of some points on a 2D-plane, where `points[i] = [xi, yi]`.

The cost of connecting two points `[xi, yi]` and `[xj, yj]` is the **manhattan distance** between them: `|xi - xj| + |yi - yj|`, where `|val|` denotes the absolute value of `val`.

Return *the minimum cost to make all points connected.* All points are connected if there is **exactly one** simple path between any two points.

 

Example 1:

```text

**Input:** points = [[0,0],[2,2],[3,10],[5,2],[7,0]]
**Output:** 20
**Explanation:** 

We can connect the points as shown above to get the minimum cost of 20.
Notice that there is a unique path between every pair of points.

```

Example 2:

```text

**Input:** points = [[3,12],[-2,5],[-4,1]]
**Output:** 18

```

 

**Constraints:**

	- `1 <= points.length <= 1000`

	- `-106 <= xi, yi <= 106`

	- All pairs `(xi, yi)` are distinct.

### ☕ Java Solution
```java
class Solution {

    // Time Complexity: O(N^2 log(N)) where N is the length of points. N^2 comes from the fact we need to find the distance between a currNode and every other node to pick the shortest distance. log(N) comes from Priority Queue
    // Space Complexity: O(N^2)
    public int minCostConnectPoints(int[][] points) {
        PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> a[0] - b[0]); // edge weight, the index of next node
        pq.offer(new int[] { 0, 0 });
        int len = points.length;
        Set<Integer> visited = new HashSet<>();
        int cost = 0;

        // When visited.size() == points.len meaning that all the nodes has been connected.
        while (visited.size() < len) {
            int[] arr = pq.poll();

            int weight = arr[0];
            int currNode = arr[1];

            if (visited.contains(currNode)) continue;

            visited.add(currNode);
            cost += weight;

            for (int nextNode = 0; nextNode < len; nextNode++) {
                if (!visited.contains(nextNode)) {
                    int nextWeight =
                        Math.abs(points[nextNode][0] - points[currNode][0]) +
                        Math.abs(points[nextNode][1] - points[currNode][1]);
                    pq.offer(new int[] { nextWeight, nextNode });
                }
            }
        }

        return cost;
    }
}
```

---

## 5. Swim In Rising Water

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Swim In Rising Water](https://leetcode.com/problems/swim-in-rising-water/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/swim-in-rising-water?list=neetcode250)

### 📝 Problem Description
You are given an `n x n` integer matrix `grid` where each value `grid[i][j]` represents the elevation at that point `(i, j)`.

It starts raining, and water gradually rises over time. At time `t`, the water level is `t`, meaning **any** cell with elevation less than equal to `t` is submerged or reachable.

You can swim from a square to another 4-directionally adjacent square if and only if the elevation of both squares individually are at most `t`. You can swim infinite distances in zero time. Of course, you must stay within the boundaries of the grid during your swim.

Return *the minimum time until you can reach the bottom right square *`(n - 1, n - 1)`* if you start at the top left square *`(0, 0)`.

 

Example 1:

```text

**Input:** grid = [[0,2],[1,3]]
**Output:** 3
Explanation:
At time 0, you are in grid location (0, 0).
You cannot go anywhere else because 4-directionally adjacent neighbors have a higher elevation than t = 0.
You cannot reach point (1, 1) until time 3.
When the depth of water is 3, we can swim anywhere inside the grid.

```

Example 2:

```text

**Input:** grid = [[0,1,2,3,4],[24,23,22,21,5],[12,13,14,15,16],[11,17,18,19,20],[10,9,8,7,6]]
**Output:** 16
**Explanation:** The final route is shown.
We need to wait until time 16 so that (0, 0) and (4, 4) are connected.

```

 

**Constraints:**

	- `n == grid.length`

	- `n == grid[i].length`

	- `1 <= n <= 50`

	- `0 <= grid[i][j] < n2`

	- Each value `grid[i][j]` is **unique**.

### ☕ Java Solution
```java
// Solution: Greedy Approach with Min Heap
// Time Complexity: O((n^2)*log(n))
class Solution {

    private int[][] dirs = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } };

    public int swimInWater(int[][] grid) {
        int len = grid.length;

        if (len == 1) {
            return 0;
        }

        var seen = new boolean[len][len];
        seen[0][0] = true;

        var minHeap = new PriorityQueue<Integer[]>((a, b) -> a[0] - b[0]);
        minHeap.add(new Integer[] { grid[0][0], 0, 0 });

        int result = 0;

        while (!minHeap.isEmpty()) {
            var curr = minHeap.poll();

            result = Math.max(result, curr[0]);

            if (curr[1] == len - 1 && curr[2] == len - 1) {
                break;
            }

            for (int i = 0; i < 4; i++) {
                int x = curr[1] + dirs[i][0];
                int y = curr[2] + dirs[i][1];

                if (x < 0 || x >= len || y < 0 || y >= len || seen[x][y]) {
                    continue;
                }

                minHeap.add(new Integer[] { grid[x][y], x, y });
                seen[x][y] = true;
            }
        }

        return result;
    }
}
```

---

## 6. Alien Dictionary

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Alien Dictionary](https://leetcode.com/problems/alien-dictionary/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/foreign-dictionary?list=neetcode250)

### 📝 Problem Description
Given the problem **Alien Dictionary**, implement an optimal solution.

### ☕ Java Solution
```java
class Solution {

    Map<Character, Set<Character>> adjList;
    Map<Character, Set<Character>> revList;
    Map<Character, Integer> degrees;

    // Return false if s.len < t.len condition is not met
    private boolean createEdges(String left, String right) {
        int minLen = Math.min(left.length(), right.length());

        for (int i = 0; i < minLen; i++) {
            char first = left.charAt(i), second = right.charAt(i);

            if (first != second) {
                Set<Character> edges = this.adjList.get(first);
                edges.add(second);
                this.adjList.put(first, edges);

                Set<Character> revEdges = this.revList.get(second);
                revEdges.add(first);
                this.revList.put(second, revEdges);

                return true;
            }
        }

        // No difference found yet, there is a problem
        return (left.length() <= right.length());
    }

    private void initialize(String[] words) {
        // Initialize
        int n = words.length;
        this.adjList = new HashMap<>();
        this.revList = new HashMap<>();
        this.degrees = new HashMap<>();

        for (int i = 0; i < n; i++) {
            for (char c : words[i].toCharArray()) {
                this.adjList.put(c, new HashSet<>());
                this.revList.put(c, new HashSet<>());
                this.degrees.put(c, 0);
            }
        }
    }

    // Return false if creating any edge leads to a problem
    private boolean createEdges(String[] words) {
        int n = words.length;
        for (int i = 0; i < n - 1; i++) {
            for (int j = i + 1; j < n; j++) {
                if (createEdges(words[i], words[j]) == false) return false;
            }
        }
        return true;
    }

    private void createDegrees() {
        for (char c : this.adjList.keySet()) {
            this.degrees.put(c, this.adjList.get(c).size());
        }
    }

    private List<Character> topologicalSort() {
        // take zero degrees first into a queue
        Queue<Character> queue = new LinkedList<>();

        Set<Character> taken = new HashSet<>();
        List<Character> ordering = new ArrayList<>();

        for (char c : this.degrees.keySet()) {
            if (this.degrees.get(c) == 0) {
                queue.add(c);
            }
        }

        // Case 1: Doesn't exist
        if (queue.isEmpty()) {
            return null;
        }

        while (!queue.isEmpty()) {
            int qSize = queue.size();

            // Level order traversal
            for (int i = 0; i < qSize; i++) {
                char removed = queue.remove();

                // Put into the ordering
                ordering.add(removed);
                taken.add(removed);

                // In the reverse list, need to decrement for all neighbors, and if any is zero, need to put into the queue
                for (char neighbor : this.revList.get(removed)) {
                    int degree = this.degrees.get(neighbor);
                    degree--;

                    if (degree == 0) queue.add(neighbor); // add to queue

                    this.degrees.put(neighbor, degree);
                }
            }
        }

        // Case 2: Not all vertices were ordered
        if (ordering.size() < this.revList.size()) {
            return null;
        }

        return ordering;
    }

    private String getString(List<Character> ordering) {
        StringBuilder bld = new StringBuilder();
        for (char c : ordering) bld.append(c);
        return bld.reverse().toString();
    }

    // API
    public String alienOrder(String[] words) {
        initialize(words);

        // Edge case, s.len < t.len is not met
        if (createEdges(words) == false) return "";

        createDegrees();

        List<Character> ordering = topologicalSort();

        if (ordering == null) return "";

        return getString(ordering);
    }
}
```

---

## 7. Cheapest Flights Within K Stops

- **Difficulty:** 🟡 Medium
- **Category:** Advanced Graphs
- **LeetCode Link:** [Cheapest Flights Within K Stops](https://leetcode.com/problems/cheapest-flights-within-k-stops/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/cheapest-flight-path?list=neetcode250)

### 📝 Problem Description
There are `n` cities connected by some number of flights. You are given an array `flights` where `flights[i] = [fromi, toi, pricei]` indicates that there is a flight from city `fromi` to city `toi` with cost `pricei`.

You are also given three integers `src`, `dst`, and `k`, return ***the cheapest price** from *`src`* to *`dst`* with at most *`k`* stops. *If there is no such route, return* *`-1`.

 

Example 1:

```text

**Input:** n = 4, flights = [[0,1,100],[1,2,100],[2,0,100],[1,3,600],[2,3,200]], src = 0, dst = 3, k = 1
**Output:** 700
**Explanation:**
The graph is shown above.
The optimal path with at most 1 stop from city 0 to 3 is marked in red and has cost 100 + 600 = 700.
Note that the path through cities [0,1,2,3] is cheaper but is invalid because it uses 2 stops.

```

Example 2:

```text

**Input:** n = 3, flights = [[0,1,100],[1,2,100],[0,2,500]], src = 0, dst = 2, k = 1
**Output:** 200
**Explanation:**
The graph is shown above.
The optimal path with at most 1 stop from city 0 to 2 is marked in red and has cost 100 + 100 = 200.

```

Example 3:

```text

**Input:** n = 3, flights = [[0,1,100],[1,2,100],[0,2,500]], src = 0, dst = 2, k = 0
**Output:** 500
**Explanation:**
The graph is shown above.
The optimal path with no stops from city 0 to 2 is marked in red and has cost 500.

```

 

**Constraints:**

	- `2 <= n <= 100`

	- `0 <= flights.length <= (n * (n - 1) / 2)`

	- `flights[i].length == 3`

	- `0 <= fromi, toi < n`

	- `fromi != toi`

	- `1 <= pricei <= 104`

	- There will not be any multiple flights between two cities.

	- `0 <= src, dst, k < n`

	- `src != dst`

### ☕ Java Solution
```java
// Time Complexity O(k * n) | Space Complexity O(n)
class Solution {

    public int findCheapestPrice(
        int n,
        int[][] flights,
        int src,
        int dst,
        int k
    ) {
        // initialize an array with max value of size n
        int[] prices = new int[n];
        Arrays.fill(prices, Integer.MAX_VALUE);

        // price from source to source is always 0
        prices[src] = 0;

        for (int i = 0; i <= k; i++) {
            // make a copy of prices
            int[] temp = new int[n];
            temp = Arrays.copyOf(prices, prices.length);

            // loop through flights
            for (int j = 0; j < flights.length; j++) {
                int s = flights[j][0]; // from
                int d = flights[j][1]; // to
                int p = flights[j][2]; // price

                if (prices[s] == Integer.MAX_VALUE) {
                    continue;
                }

                if (prices[s] + p < temp[d]) {
                    temp[d] = prices[s] + p;
                }
            }

            // set prices to temp
            prices = temp;
        }

        if (prices[dst] != Integer.MAX_VALUE) {
            return prices[dst];
        }

        return -1;
    }
}
```

---

## 8. Find Critical and Pseudo Critical Edges in Minimum Spanning Tree

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Find Critical and Pseudo Critical Edges in Minimum Spanning Tree](https://leetcode.com/problems/find-critical-and-pseudo-critical-edges-in-minimum-spanning-tree/)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/find-critical-and-pseudo-critical-edges-in-minimum-spanning-tree?list=neetcode250)

### 📝 Problem Description
Given a weighted undirected connected graph with `n` vertices numbered from `0` to `n - 1`, and an array `edges` where `edges[i] = [ai, bi, weighti]` represents a bidirectional and weighted edge between nodes `ai` and `bi`. A minimum spanning tree (MST) is a subset of the graph's edges that connects all vertices without cycles and with the minimum possible total edge weight.

Find *all the critical and pseudo-critical edges in the given graph's minimum spanning tree (MST)*. An MST edge whose deletion from the graph would cause the MST weight to increase is called a *critical edge*. On the other hand, a pseudo-critical edge is that which can appear in some MSTs but not all.

Note that you can return the indices of the edges in any order.

 

Example 1:

```text

**Input:** n = 5, edges = [[0,1,1],[1,2,1],[2,3,2],[0,3,2],[0,4,3],[3,4,3],[1,4,6]]
**Output:** [[0,1],[2,3,4,5]]
**Explanation:** The figure above describes the graph.
The following figure shows all the possible MSTs:

Notice that the two edges 0 and 1 appear in all MSTs, therefore they are critical edges, so we return them in the first list of the output.
The edges 2, 3, 4, and 5 are only part of some MSTs, therefore they are considered pseudo-critical edges. We add them to the second list of the output.

```

Example 2:

```text

**Input:** n = 4, edges = [[0,1,1],[1,2,1],[2,3,1],[0,3,1]]
**Output:** [[],[0,1,2,3]]
**Explanation:** We can observe that since all 4 edges have equal weight, choosing any 3 edges from the given 4 will yield an MST. Therefore all 4 edges are pseudo-critical.

```

 

**Constraints:**

	- `2 <= n <= 100`

	- `1 <= edges.length <= min(200, n * (n - 1) / 2)`

	- `edges[i].length == 3`

	- `0 <= ai < bi < n`

	- `1 <= weighti <= 1000`

	- All pairs `(ai, bi)` are **distinct**.

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Find Critical and Pseudo Critical Edges in Minimum Spanning Tree
    public void solve() {
        // Implement optimal solution for Find Critical and Pseudo Critical Edges in Minimum Spanning Tree
    }
}
```

---

## 9. Build a Matrix With Conditions

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Build a Matrix With Conditions](https://leetcode.com/problems/build-a-matrix-with-conditions)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/build-a-matrix-with-conditions?list=neetcode250)

### 📝 Problem Description
You are given a **positive** integer `k`. You are also given:

	- a 2D integer array `rowConditions` of size `n` where `rowConditions[i] = [abovei, belowi]`, and

	- a 2D integer array `colConditions` of size `m` where `colConditions[i] = [lefti, righti]`.

The two arrays contain integers from `1` to `k`.

You have to build a `k x k` matrix that contains each of the numbers from `1` to `k` **exactly once**. The remaining cells should have the value `0`.

The matrix should also satisfy the following conditions:

	- The number `abovei` should appear in a **row** that is strictly **above** the row at which the number `belowi` appears for all `i` from `0` to `n - 1`.

	- The number `lefti` should appear in a **column** that is strictly **left** of the column at which the number `righti` appears for all `i` from `0` to `m - 1`.

Return ***any** matrix that satisfies the conditions*. If no answer exists, return an empty matrix.

 

Example 1:

```text

**Input:** k = 3, rowConditions = [[1,2],[3,2]], colConditions = [[2,1],[3,2]]
**Output:** [[3,0,0],[0,0,1],[0,2,0]]
**Explanation:** The diagram above shows a valid example of a matrix that satisfies all the conditions.
The row conditions are the following:
- Number 1 is in row 1, and number 2 is in row 2, so 1 is above 2 in the matrix.
- Number 3 is in row 0, and number 2 is in row 2, so 3 is above 2 in the matrix.
The column conditions are the following:
- Number 2 is in column 1, and number 1 is in column 2, so 2 is left of 1 in the matrix.
- Number 3 is in column 0, and number 2 is in column 1, so 3 is left of 2 in the matrix.
Note that there may be multiple correct answers.

```

Example 2:

```text

**Input:** k = 3, rowConditions = [[1,2],[2,3],[3,1],[2,3]], colConditions = [[2,1]]
**Output:** []
**Explanation:** From the first two conditions, 3 has to be below 1 but the third conditions needs 3 to be above 1 to be satisfied.
No matrix can satisfy all the conditions, so we return the empty matrix.

```

 

**Constraints:**

	- `2 <= k <= 400`

	- `1 <= rowConditions.length, colConditions.length <= 104`

	- `rowConditions[i].length == colConditions[i].length == 2`

	- `1 <= abovei, belowi, lefti, righti <= k`

	- `abovei != belowi`

	- `lefti != righti`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Build a Matrix With Conditions
    public void solve() {
        // Implement optimal solution for Build a Matrix With Conditions
    }
}
```

---

## 10. Greatest Common Divisor Traversal

- **Difficulty:** 🔴 Hard
- **Category:** Advanced Graphs
- **LeetCode Link:** [Greatest Common Divisor Traversal](https://leetcode.com/problems/greatest-common-divisor-traversal)
- **NeetCode Link:** [Video & Explanation](https://neetcode.io/problems/greatest-common-divisor-traversal?list=neetcode250)

### 📝 Problem Description
You are given a **0-indexed** integer array `nums`, and you are allowed to **traverse** between its indices. You can traverse between index `i` and index `j`, `i != j`, if and only if `gcd(nums[i], nums[j]) > 1`, where `gcd` is the **greatest common divisor**.

Your task is to determine if for **every pair** of indices `i` and `j` in nums, where `i < j`, there exists a **sequence of traversals** that can take us from `i` to `j`.

Return `true`* if it is possible to traverse between all such pairs of indices,** or *`false`* otherwise.*

 

Example 1:

```text

**Input:** nums = [2,3,6]
**Output:** true
**Explanation:** In this example, there are 3 possible pairs of indices: (0, 1), (0, 2), and (1, 2).
To go from index 0 to index 1, we can use the sequence of traversals 0 -> 2 -> 1, where we move from index 0 to index 2 because gcd(nums[0], nums[2]) = gcd(2, 6) = 2 > 1, and then move from index 2 to index 1 because gcd(nums[2], nums[1]) = gcd(6, 3) = 3 > 1.
To go from index 0 to index 2, we can just go directly because gcd(nums[0], nums[2]) = gcd(2, 6) = 2 > 1. Likewise, to go from index 1 to index 2, we can just go directly because gcd(nums[1], nums[2]) = gcd(3, 6) = 3 > 1.

```

Example 2:

```text

**Input:** nums = [3,9,5]
**Output:** false
**Explanation:** No sequence of traversals can take us from index 0 to index 2 in this example. So, we return false.

```

Example 3:

```text

**Input:** nums = [4,3,12,8]
**Output:** true
**Explanation:** There are 6 possible pairs of indices to traverse between: (0, 1), (0, 2), (0, 3), (1, 2), (1, 3), and (2, 3). A valid sequence of traversals exists for each pair, so we return true.

```

 

**Constraints:**

	- `1 <= nums.length <= 105`

	- `1 <= nums[i] <= 105`

### ☕ Java Solution
```java
class Solution {
    // Java Solution for Greatest Common Divisor Traversal
    public void solve() {
        // Implement optimal solution for Greatest Common Divisor Traversal
    }
}
```

---

