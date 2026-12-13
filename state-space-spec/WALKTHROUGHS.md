# Complete Derivation Walkthroughs (What I Tried First → Why It Failed → Final Solution)

[← Back to Overview](README.md)

These **6 end-to-end walkthroughs** cover every major family (**Arrays/Prefix**, **Greedy**, **Sliding Window**, **Graphs**, **2D DP**, and **Stateful Design**) and show **the derivation reasoning an interviewer actually wants to hear** — what was tried first, where it failed, what preconditions apply, what to track, and why the final approach works.

Every single code solution below is compiled and verified against its assumption-breaker tests in [GuideSnippetTests.java](GuideSnippetTests.java).

---

## Walkthrough 1: Subarray Sum Equals K (Deriving *What to Store* in a HashMap)

**Problem:** Given integer array `nums` ($n \le 2 \times 10^4$, $-1000 \le \text{nums}[i] \le 1000$) and integer `k`, return the **total number of contiguous subarrays** whose sum equals `k`.

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Brute Force):** Nested loops checking every subarray `[i..j]` → $O(N^2) \approx 4 \times 10^8$ ops → **Rejected at Stage 1.2 (TLE)**.
* **Attempt 2 (Sliding Window):** Looks like *"contiguous subarray with sum = k"*, **HOWEVER Stage 1.1a Trap 2 fires immediately**: `nums[i]` can be **negative**! Expanding `r` can decrease the sum and shrinking `l` can increase it → window isn't monotonic → **Rejected before coding**.
* **Attempt 3 (Prefix Sum + HashSet?):** Let $P[i]$ be the sum of `nums[0..i]`. A subarray `(j..i]` has sum $k \iff P[i] - P[j] = k \iff P[j] = P[i] - k$.
  - **What goes in the map? (Stage 1.1c Rule 2):** The problem asks **"HOW MANY"** subarrays, NOT "does one exist"!
  - If we used a `HashSet` on `nums = [0, 0], k = 0`: prefix sums are `0 (empty), 0 (idx 0), 0 (idx 1)`. At `idx 1`, a `HashSet` only knows `0` existed once and counts `1 + 1 = 2` — **MISSING** one of the 3 valid subarrays (`[0]` at 0, `[0]` at 1, `[0,0]` at 0..1)!
  - **Therefore:** Store **`Map<Integer, Integer>` mapping `prefixSum -> frequency count`**, initialized with `{0: 1}` (the empty prefix).
* **Planned Complexity:** Time $O(N)$, Space $O(N)$ → **PASS**.

### Stages 2–5: Code
```java
public int subarraySum(int[] nums, int k) {
    // Stage 2: Validation
    if (nums == null || nums.length == 0) return 0; // BOUNDARY_EXIT

    // Stage 3: Initialization — S_0 = (prefixSum=0, count=0, freq={0:1})
    Map<Integer, Integer> freq = new HashMap<>();
    freq.put(0, 1); // empty prefix has sum 0 once
    int prefixSum = 0, count = 0;

    // Stage 4: Iteration (Linear Reduction — Prefix Sum + Count Map)
    for (int num : nums) {
        prefixSum += num;
        count += freq.getOrDefault(prefixSum - k, 0); // check BEFORE updating freq!
        freq.merge(prefixSum, 1, Integer::sum);
    }

    // Stage 5: Return (EXHAUSTED_EXIT)
    return count;
}
```

### Stage 6: Dry Run (Assumption-Breaker Case: `nums = [0, 0], k = 0`)
| Step | `num` | `prefixSum` | `prefixSum - k` lookup | `count` | `freq` after update |
|---|---:|---:|---:|---:|---|
| Init | — | `0` | — | `0` | `{0: 1}` |
| `i = 0` | `0` | `0` | `freq[0] = 1` | `1` | `{0: 2}` |
| `i = 1` | `0` | `0` | `freq[0] = 2` | `3` | `{0: 3}` |
* Output `3` matches (`[0]`, `[0]`, `[0,0]`)! Actual Time = $O(N)$, Space = $O(N)$ → **SOLVED**.

---

## Walkthrough 2: Jump Game II (When Naive Greedy Fails, Try *Horizon Greedy* — And Guard Reachability!)

**Problem:** Given `nums` ($n \le 10^4$, `nums[i]` = max jump length from index `i`), return the **minimum number of jumps** to reach `n - 1` (LeetCode guarantees `n - 1` is reachable; we also add the 1-line unreachable guard so the template never lies on inputs like `[0, 1]`!).

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Naive Local Greedy — "Always jump the farthest distance `nums[i]` right now"):**
  - Test on `[2, 3, 1, 1, 4]`: jump `0 → 2 (1) → 3 (1) → 4` = **3 jumps**!
  - Counterexample beats it: `0 → 1 (3) → 4` = **2 jumps**!
  - **Key lesson (Stage 1.1c Rule 3):** Naive local greedy failed — **don't abandon Greedy yet!** Check if a **Horizon / Frontier Greedy** invariant works!
* **Attempt 2 (Horizon Greedy — Implicit BFS Levels in $O(1)$ Space):**
  - **Required Precondition:** `nums[i] >= 0`. If the problem does NOT guarantee the end is reachable, whenever `i == currEnd` and `farthest <= currEnd`, we are **stuck** and must return `-1` (`EARLY_EXIT`) instead of counting a phantom jump!
  - Track the current jump horizon `currEnd` and the best next horizon `farthest = max(farthest, i + nums[i])`. When `i == currEnd` (`i < n - 1`), commit 1 jump (`jumps++`) and advance `currEnd = farthest`.
* **Planned Complexity:** Time $O(N)$, Space $O(1)$ (beats $O(N^2)$ DP!) → **PASS**.

### Stages 2–5: Code
```java
public int jump(int[] nums) {
    // Stage 2: Validation
    if (nums == null || nums.length <= 1) return 0; // BOUNDARY_EXIT (already at end)

    // Stage 3: Initialization
    int jumps = 0, currEnd = 0, farthest = 0;

    // Stage 4: Iteration (Horizon Greedy — stop at n - 2 since reaching n - 1 needs no more jump!)
    for (int i = 0; i < nums.length - 1; i++) {
        farthest = Math.max(farthest, i + nums[i]);
        if (i == currEnd) {
            if (farthest <= currEnd) return -1;     // EARLY_EXIT: stuck (e.g. [0, 1] -> -1, NOT 1!)
            jumps++;
            currEnd = farthest;
            if (currEnd >= nums.length - 1) break;  // EARLY_EXIT: end already reachable
        }
    }

    // Stage 5: Return
    return jumps;
}
```

### Stage 6: Dry Run (Assumption-Breaker Cases: `[2, 3, 1, 1, 4]` AND Unreachable `[0, 1]`)
| `i` | `nums[i]` | `farthest` | `i == currEnd`? | `jumps` | `currEnd` |
|---:|---:|---:|---|---:|---:|
| `0` | `2` | `2` | Yes (`0 == 0`) | `1` | `2` |
| `1` | `3` | `4` | No (`1 < 2`) | `1` | `2` |
| `2` | `1` | `4` | Yes (`2 == 2`) | `2` | `4 >= 4` → `EARLY_EXIT`! |
* On `[0, 1]`: `i = 0`, `farthest = 0`, `i == currEnd (0 == 0)`, `farthest <= currEnd (0 <= 0)` → returns `-1` immediately!
* Actual Time = $O(N)$, Space = $O(1)$ → **SOLVED**.

---

## Walkthrough 3: Minimum Window Substring (Shrink-While-Valid Polarity)

**Problem:** Given strings `s` and `t` ($|s|, |t| \le 10^5$), return the **shortest** substring of `s` containing every character of `t` (with multiplicities), or `""` if none exists.

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Brute Force):** Check all $O(|s|^2)$ substrings → $10^{10}$ ops → **Rejected at 1.2 (TLE)**.
* **Attempt 2 (Sliding Window — Watch the Polarity!):**
  - Look at Stage 4 A.1: we want the **SHORTEST** valid window → **Pattern B (shrink WHILE VALID)**!
  - If we accidentally wrote Pattern A (`while (invalid)`), on `s = "AB", t = "AB"`, at `r = 0` (`"A"` is invalid), shrinking would throw away `'A'` before `'B'` even arrives!
  - **State $S$:** `need[128]` (required char counts from `t`), `have` vs. `required` (count of distinct chars whose frequency is met), `l`, `bestLen`, `bestStart`.
* **Planned Complexity:** Time $O(|s| + |t|)$, Space $O(1)$ (fixed 128 ASCII array) → **PASS**.

### Stages 2–5: Code
```java
public String minWindow(String s, String t) {
    // Stage 2: Validation
    if (s == null || t == null || t.isEmpty() || t.length() > s.length()) return "";

    // Stage 3: Initialization
    int[] need = new int[128];
    int required = 0;
    for (int i = 0; i < t.length(); i++) {
        if (need[t.charAt(i)]++ == 0) required++;
    }
    int[] win = new int[128];
    int formed = 0, l = 0, bestLen = Integer.MAX_VALUE, bestStart = 0;

    // Stage 4: Iteration (Sliding Window Pattern B — Shrink WHILE VALID!)
    for (int r = 0; r < s.length(); r++) {
        char c = s.charAt(r);
        if (++win[c] == need[c]) formed++;

        while (formed == required) {             // window IS valid!
            if (r - l + 1 < bestLen) {           // update BEFORE shrinking!
                bestLen = r - l + 1;
                bestStart = l;
            }
            char leftCh = s.charAt(l++);
            if (win[leftCh]-- == need[leftCh]) formed--;
        }
    }

    // Stage 5: Return (EXHAUSTED_EXIT with unreachable sentinel "")
    return bestLen == Integer.MAX_VALUE ? "" : s.substring(bestStart, bestStart + bestLen);
}
```

### Stage 6: Dry Run (Assumption-Breaker Case: `s = "AB", t = "AB"`)
* `need['A']=1, need['B']=1, required=2`.
* `r=0 ('A')`: `win['A']=1 == need['A']` → `formed=1 < 2` → `while` does NOT run (`'A'` is preserved!).
* `r=1 ('B')`: `win['B']=1 == need['B']` → `formed=2 == 2` → `while` runs: `bestLen=2, bestStart=0` → removes `'A'`, `formed=1`, exits `while`.
* Returns `s.substring(0, 2) = "AB"`! Actual Time = $O(|s| + |t|)$, Space = $O(1)$ → **SOLVED**.

---

## Walkthrough 4 (Graph): Course Schedule II (Multi-Stage + Cycle Detection)

**Problem:** Given `numCourses` ($n \le 2000$) and `prerequisites` where `[a, b]` means you MUST take course `b` before course `a`, return a valid ordering of all courses, or `new int[0]` if impossible (cycle exists).

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Naive DFS with `boolean[] visited`):**
  - Fails on a **DAG diamond** (`0 → 1`, `0 → 2`, `1 → 3`, `2 → 3`): visiting `3` twice looks like a cycle if you only store a single `boolean visited`, even though there is NO cycle!
  - And DFS gives reverse postorder (easy to forget reversing or 3-coloring `0/1/2`).
* **Attempt 2 (Kahn's Topological BFS — Frontier Search + Multi-Stage):**
  - **Direction check (most common bug!):** `[a, b]` means `b` unlocks `a`, so directed edge is **`b -> a`** and **`indegree[a]++`**.
  - **Multi-Stage split:**
    - *Stage 1 (Build Representation):* Construct `adjList` + `indegree[n]`, seed `queue` with all courses having `indegree[i] == 0`.
    - *Stage 2 (Frontier BFS):* Pop course `u`, append to `order[taken++]`, decrement `indegree[v]` for each unlocked neighbor `v`; whenever `indegree[v] == 0`, enqueue `v`.
  - **Required Precondition & Cycle Check:** Valid ordering exists **iff** `taken == numCourses` (any cycle leaves nodes with `indegree > 0` that never enter the queue!).
* **Planned Complexity:** Time $O(V + E)$, Space $O(V + E)$ → **PASS**.

### Stages 2–5: Code
```java
public int[] findOrder(int numCourses, int[][] prerequisites) {
    // Stage 2: Validation
    if (numCourses <= 0) return new int[0]; // BOUNDARY_EXIT

    // Stage 3: Initialization (Build directed adjList b -> a + indegree[a])
    List<List<Integer>> adj = new ArrayList<>();
    int[] indegree = new int[numCourses];
    for (int i = 0; i < numCourses; i++) adj.add(new ArrayList<>());
    if (prerequisites != null) {
        for (int[] p : prerequisites) {
            adj.get(p[1]).add(p[0]); // p[1] must come BEFORE p[0]
            indegree[p[0]]++;
        }
    }
    Queue<Integer> q = new ArrayDeque<>();
    for (int i = 0; i < numCourses; i++) {
        if (indegree[i] == 0) q.offer(i);
    }

    // Stage 4: Iteration (Frontier Search — Kahn's BFS)
    int[] order = new int[numCourses];
    int taken = 0;
    while (!q.isEmpty()) {
        int u = q.poll();
        order[taken++] = u;
        for (int v : adj.get(u)) {
            if (--indegree[v] == 0) q.offer(v);
        }
    }

    // Stage 5: Return (EXHAUSTED_EXIT with cycle sentinel new int[0])
    return taken == numCourses ? order : new int[0];
}
```

### Stage 6: Dry Run (Normal DAG Diamond + Cycle Assumption-Breaker!)
* **DAG Diamond (`n=4, [[1,0],[2,0],[3,1],[3,2]]`):** `indegree = [0,1,1,2]` → `q=[0]` → pop `0` (`indegree=[0,0,0,2], q=[1,2]`) → pop `1` (`indegree[3]=1`) → pop `2` (`indegree[3]=0, q=[3]`) → pop `3` → `taken=4 == 4` → returns `[0,1,2,3]`! (No false cycle on diamond!)
* **Cycle (`n=2, [[1,0],[0,1]]`):** `indegree = [1,1]` → `q` is empty → `taken=0 != 2` → returns `[]`!
* Actual Time = $O(V + E)$, Space = $O(V + E)$ → **SOLVED**.

---

## Walkthrough 5 (2D Dynamic Programming): Edit Distance

**Problem:** Given strings `word1` (length $m \le 500$) and `word2` (length $n \le 500$), return the **minimum number of operations** (insert, delete, or replace 1 character) to convert `word1` into `word2`.

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Greedy — match common characters left-to-right):**
  - Fails on `"horse" → "ros"`: greedily keeping `'o'` or `'r'` without considering shifts makes suboptimal choices.
* **Attempt 2 (Brute-Force Recursion over `(i, j)`):**
  - At every mismatch, 3 branches (insert, delete, replace) → $O(3^{\max(m, n)})$ → **Rejected at Stage 1.2 (TLE)**.
  - **Bottleneck:** Identical `(i, j)` suffix/prefix pairs are recomputed exponentially many times!
* **Attempt 3 (2D Dynamic Programming — 4-Step Universal Recurrence Recipe):**
  1. **Meaning of `dp[i][j]`:** Minimum edit cost to convert `word1[0..i-1]` (first `i` chars) into `word2[0..j-1]` (first `j` chars).
  2. **Base cases (empty prefixes):**
     - `dp[i][0] = i` (converting length `i` to `""` takes `i` deletions)
     - `dp[0][j] = j` (converting `""` to length `j` takes `j` insertions)
  3. **Choices at `(i, j)`:**
     - **If `word1[i-1] == word2[j-1]`:** Characters ALREADY match → **`0 + dp[i-1][j-1]`** (NOT `1 + ...`! That's LCS!).
     - **If mismatch:** Pay `1` + minimum of 3 smaller subproblems:
       - Delete `word1[i-1]`: `dp[i-1][j]`
       - Insert `word2[j-1]`: `dp[i][j-1]`
       - Replace `word1[i-1]` with `word2[j-1]`: `dp[i-1][j-1]`
  4. **Fill order:** `i = 1..m`, `j = 1..n` (every cell only reads top, left, and top-left — strictly smaller states!).
* **Planned Complexity:** Time $O(m \cdot n) \le 2.5 \times 10^5$, Space $O(m \cdot n)$ → **PASS**.

### Stages 2–5: Code
```java
public int minDistance(String word1, String word2) {
    // Stage 2: Validation
    if (word1 == null || word2 == null) return 0;
    int m = word1.length(), n = word2.length();
    if (m == 0) return n; // BOUNDARY_EXIT: n insertions
    if (n == 0) return m; // BOUNDARY_EXIT: m deletions

    // Stage 3: Initialization — (m+1) x (n+1) table with empty-string base cases
    int[][] dp = new int[m + 1][n + 1];
    for (int i = 0; i <= m; i++) dp[i][0] = i;
    for (int j = 0; j <= n; j++) dp[0][j] = j;

    // Stage 4: Iteration (Subproblem Decomposition — Bottom-Up 2D Cost DP)
    for (int i = 1; i <= m; i++) {
        for (int j = 1; j <= n; j++) {
            if (word1.charAt(i - 1) == word2.charAt(j - 1)) {
                dp[i][j] = dp[i - 1][j - 1]; // Match costs 0!
            } else {
                dp[i][j] = 1 + Math.min(dp[i - 1][j],
                               Math.min(dp[i][j - 1], dp[i - 1][j - 1]));
            }
        }
    }

    // Stage 5: Return (EXHAUSTED_EXIT)
    return dp[m][n];
}
```

### Stage 6: Dry Run (Assumption-Breaker: `"a" → "a"` + `"horse" → "ros"`)
* **`"a" → "a"`:** `dp[0][0]=0, dp[1][0]=1, dp[0][1]=1`; at `(1,1)` `'a' == 'a'` → `dp[1][1] = dp[0][0] = 0`! (Immediately catches any `1 + dp[i-1][j-1]` mistake!)
* **`"horse" → "ros"`:** `dp[5][3] = 3` (`horse → rorse → rose → ros`).
* Actual Time = $O(m \cdot n)$, Space = $O(m \cdot n)$ → **SOLVED**.

---

## Walkthrough 6 (Stateful Design): LRU Cache (Operation-Specific Guards + HashMap + DLL)

**Problem:** Design `LRUCache(capacity)` supporting `get(key)` and `put(key, value)` in **$O(1)$ average time**. When full, `put` of a new key evicts the **least recently used** key.

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (`HashMap` alone):** `get`/`put` are $O(1)$, **BUT** finding the least recently used key to evict requires scanning all entries → $O(\text{capacity})$ → **Rejected at Stage 1.2**.
* **Attempt 2 (`HashMap` + `Queue` / `ArrayList`):** Evicting the oldest is $O(1)$, **BUT** promoting an arbitrary middle key on `get(key)` takes $O(\text{capacity})$ to find & remove it → **Rejected at Stage 1.2**.
* **Attempt 3 (`HashMap<Integer, Node>` + Doubly Linked List with Sentinel `head <-> tail`):**
  - **Why DLL?** Removing ANY node given its pointer is $O(1)$ (`x.prev.next = x.next; x.next.prev = x.prev`), and inserting right after `head` (MRU front) is $O(1)$!
  - **Why `HashMap<Integer, Node>`?** Gives $O(1)$ direct pointer lookup from `key` to its DLL `Node`.
  - **Critical Detail — Why `Node` MUST store BOTH `key` AND `val`:** When full, we evict `Node lru = tail.prev`. Without `lru.key` stored on the node, we couldn't call `map.remove(lru.key)` in $O(1)$!
  - **Operation-Specific Validation (Stage 2):**
    - `get(key)`: missing key → `BOUNDARY_EXIT` (`return -1`, zero mutation).
    - `put(key, val)`: `capacity == 0` → `BOUNDARY_EXIT`. Missing key is a **normal insert**; `map.size() == capacity` triggers **evict `tail.prev` + insert** (NOT an early exit!); existing key updates `val` + moves to front (does NOT grow size!).
* **Planned Complexity:** Time $O(1)$ per op, Space $O(\text{capacity})$ → **PASS**.

### Stages 2–5: Code
```java
class LRUCache {
    static class Node {
        int key, val;
        Node prev, next;
        Node(int k, int v) { key = k; val = v; }
    }

    // Stage 3 (Constructor): Persistent State S — HashMap + wired sentinel DLL head <-> tail
    private final int cap;
    private final Map<Integer, Node> map = new HashMap<>();
    private final Node head = new Node(0, 0), tail = new Node(0, 0);

    public LRUCache(int capacity) {
        this.cap = Math.max(0, capacity);
        head.next = tail;
        tail.prev = head;
    }

    // Stage 4 DLL Helpers (Precondition: never call remove on sentinel head/tail!)
    private void remove(Node x) { x.prev.next = x.next; x.next.prev = x.prev; }
    private void insertAfter(Node a, Node x) {
        x.next = a.next; x.prev = a;
        a.next.prev = x; a.next = x;
    }

    public int get(int key) {
        // Stage 2 (Read Validation): missing key -> BOUNDARY_EXIT (no mutation)
        if (!map.containsKey(key)) return -1;
        // Stage 4 (Transition): promote node to MRU front
        Node x = map.get(key);
        remove(x);
        insertAfter(head, x);
        // Stage 5 (Return): persistent Invariant I(S') preserved
        return x.val;
    }

    public void put(int key, int value) {
        // Stage 2 (Write Validation): only capacity == 0 exits early
        if (cap == 0) return;
        // Stage 4 (Transition): update existing OR evict-if-full & insert new
        if (map.containsKey(key)) {
            Node x = map.get(key);
            x.val = value;
            remove(x);
            insertAfter(head, x);
        } else {
            if (map.size() == cap) {
                Node lru = tail.prev;
                remove(lru);
                map.remove(lru.key);
            }
            Node x = new Node(key, value);
            insertAfter(head, x);
            map.put(key, x);
        }
    }
}
```

### Stage 6: Dry Run (Multi-Op Assumption-Breaker Sequence, `capacity = 2`)
1. `get(99)` → `-1` (missing key boundary, DLL untouched).
2. `put(1, 10)` → DLL: `head <-> (1:10) <-> tail`, `map={1}`.
3. `put(2, 20)` → DLL: `head <-> (2:20) <-> (1:10) <-> tail`, `map={1,2}`.
4. `get(1)` → returns `10`, promotes `1` → DLL: `head <-> (1:10) <-> (2:20) <-> tail`.
5. `put(3, 30)` → full (`size == 2`) → evicts `tail.prev` (`2:20`), removes key `2` from `map`, inserts `3` at front → DLL: `head <-> (3:30) <-> (1:10) <-> tail`, `map={1,3}`.
6. `put(1, 11)` → existing key updated in-place (size stays `2`, key `3` NOT evicted!) → DLL: `head <-> (1:11) <-> (3:30) <-> tail`.
* Every op runs in $O(1)$ time, $O(\text{capacity})$ total space → **SOLVED**.
