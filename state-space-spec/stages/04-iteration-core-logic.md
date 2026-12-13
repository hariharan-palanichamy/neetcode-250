# Stage 4: Iteration / Core Logic (Write State Transition $\delta: S \to S'$)

[← Prev: Stage 3 — Initialization](03-initialization.md) · [Overview](../README.md) · [Next: Stage 5 — Return →](05-return.md)

---

## 1. Stage Flowchart (Authoring Checklist)

```mermaid
flowchart TD
    ENTER(["Enter Stage 4: Write Core Logic"]) --> CHOOSE["Pick Paradigm Playbook & Verify Its Required Precondition!"]
    CHOOSE --> WRITE["Write Loop or Recursion Header + Optional EARLY_EXIT + Transition S -> S'"]
    WRITE --> VERIFY{"Does Transition Preserve I(S') & Strictly Decrease Progress P(S)?"}

    VERIFY -- "Spotted Missing Edge Guard" --> S2(["Mid-Coding Jump -> Stage 2: Validation (Resumes Here)"])
    VERIFY -- "Need Extra State Variable" --> S3(["Mid-Coding Jump -> Stage 3: Initialization"])
    VERIFY -- "Approach Cannot Maintain Invariant" --> ABORT(["Abort Early -> Stage 1.1: Redesign Approach"])

    VERIFY -- "Yes" --> MULTI{"Another Sequential Stage to Write?"}
    MULTI -- "Yes (Write Next Stage Init + Loop)" --> WRITE
    MULTI -- "No (All Core Logic Written)" --> S5(["Proceed to Stage 5: Return"])
```

---

## 2. Verified Scenarios for Stage 4 (6 Workflow + 5 Runtime Scenarios in Quint Spec)

| Scenario ID | Layer | Condition | Next Stage | Meaning |
|---|---|---|---|---|
| `S4_TRAVERSE_FIRST_DRAFT` | Authoring | First pass, logic has a subtle bug | `5_RETURN` | Caught at Stage 6 Dry Run |
| `S4_TRAVERSE_FIRST_SOUND` | Authoring | First pass, transition & termination sound | `5_RETURN` | Clean core logic written |
| `S4_MIDCODE_JUMP_TO_S2` | Authoring | Spotted missing edge guard mid-coding | `2_VALIDATE` | Patch Stage 2 and resume here |
| `S4_MIDCODE_JUMP_TO_S3` | Authoring | Realized extra state variable needed | `3_INITIALIZE` | Add state in Stage 3 and return here |
| `S4_TRAVERSE_REPAIR_TO_S5` | Authoring | Repaired logic bug from Stage 6 | `5_RETURN` | Re-check exit condition in Stage 5 |
| `S4_MIDCODE_ABORT_TO_S1_1` | Authoring | Approach cannot maintain $I(S')$ | `1.1_UNDERSTAND` | Clean abort without writing broken code |
| `EXEC_TR_SUBPROBLEM_FRAME` | Runtime | Recursive/backtracking base case resolved | `TRANSITION` | Pops local frame ONLY (not global exit) |
| `EXEC_TR_PROGRESS_STEP` | Runtime | Deterministic or frontier step $\delta(S) \to S'$ | `TRANSITION` | Advances while decreasing $P(S)$ |
| `EXEC_TR_EARLY_EXIT` | Runtime | Target found or impossibility proven | `EXIT (EARLY_EXIT)` | Stops immediately |
| `EXEC_TR_COMPOSE_NEXT_STAGE` | Runtime | Stage $k$ finished, Stage $k+1$ remains | `INITIALIZE` | Seeds next stage from current $S$ |
| `EXEC_TR_EXHAUSTED_EXIT` | Runtime | All work/stages done (or 0-step closed form) | `EXIT (EXHAUSTED_EXIT)` | Extracts final result |

---

## 3. Concrete Playbooks for All 3 Timeless Paradigms (With Required Preconditions!)

> **Rule:** Never copy a template blindly — verify its **Required Precondition** first!

### A. Linear Reduction Playbook (129 / 250 Problems)

#### 1. Sliding Window (2 Distinct Shrink Polarities)
- **Required Precondition:** Window validity must be **monotonic** with expansion/shrinkage (e.g., non-negative numbers for sum-based windows, or character frequency counts for substrings). If negatives can break monotonicity, use Prefix Sum + HashMap instead!
```java
// Pattern A — LONGEST valid window (e.g., Longest Substring Without Repeating Chars):
// Shrink WHILE INVALID, update answer AFTER shrink (window is now valid).
for (int r = 0; r < n; r++) {
    // 1. Expand r: add nums[r] to window state
    while (windowInvalid) {
        // 2. Shrink l: remove nums[l] from window state; l++;
    }
    // 3. Window is now valid -> update maxLen = Math.max(maxLen, r - l + 1);
}

// Pattern B — SHORTEST valid window (e.g., Minimum Window Substring, Min Size Subarray Sum):
// Shrink WHILE VALID, update answer INSIDE the while loop BEFORE removing nums[l]!
for (int r = 0; r < n; r++) {
    // 1. Expand r: add nums[r] to window state
    while (windowValid) {
        // 2. Window is valid -> update minLen / bestStart here!
        // 3. Shrink l: remove nums[l] from window state; l++;
    }
}
```

#### 2. Binary Search (Zero Infinite-Loop Rules)
- **Required Precondition:** Array is **sorted** OR `feasible(x)` is **monotonic** (`false..false, true..true` for First-True; `true..true, false..false` for Last-True).
- **Critical Non-Existence Check:** `while (lo < hi)` always converges to `lo == hi` — **even if NO value in `[lo, hi]` is feasible** (e.g., searching `[1, 3]` when none is feasible leaves `lo = 3`)! Always verify `feasible(lo)` at exit unless existence is explicitly guaranteed by the problem!
```java
// Always compute: int mid = lo + (hi - lo) / 2;

// Pattern 1 — Exact match (while (lo <= hi)): every branch excludes mid
// if (nums[mid] == target) return mid; else if (nums[mid] < target) lo = mid + 1; else hi = mid - 1;

// Pattern 2 — First-True / Min Feasible (while (lo < hi)):
while (lo < hi) {
    int mid = lo + (hi - lo) / 2;
    if (feasible(mid)) hi = mid; else lo = mid + 1;
}
return feasible(lo) ? lo : -1; // REQUIRED if a feasible answer is NOT guaranteed in [lo, hi]!

// Pattern 3 — Last-True / Max Feasible (safe while (lo <= hi), avoids ceiling-mid infinite loop!):
int ans = -1; // sentinel if no value in [lo, hi] is feasible
while (lo <= hi) {
    int mid = lo + (hi - lo) / 2;
    if (feasible(mid)) { ans = mid; lo = mid + 1; } else hi = mid - 1;
}
return ans;
```

#### 3. Two Pointers, Monotonic Stack & Monotonic Deque
- **Two Pointers — Required Precondition:** Input is **sorted** (for sum/pair shrinking) OR moving the limiting pointer can provably never skip the optimal pair. For in-place dedup/remove, advance `write` only on valid items.
- **Monotonic Stack — Required Precondition:** Order relation (`<` / `>`) is transitive; store **indices** whenever you need distance/width.
```java
// Next Greater Element (decreasing stack of indices)
for (int i = 0; i < n; i++) {
    while (!st.isEmpty() && nums[i] > nums[st.peek()]) {
        int idx = st.pop();
        ans[idx] = i - idx; // or nums[i]
    }
    st.push(i);
}
```
- **Monotonic Deque — Required Precondition:** Fixed window size `1 <= k <= n`.
```java
// Decreasing deque of INDICES: front holds max of current window [i-k+1 .. i]
for (int i = 0; i < n; i++) {
    while (!dq.isEmpty() && dq.peekFirst() <= i - k) dq.pollFirst();      // 1. drop out-of-window
    while (!dq.isEmpty() && nums[dq.peekLast()] <= nums[i]) dq.pollLast(); // 2. maintain order
    dq.offerLast(i);                                                       // 3. push index
    if (i >= k - 1) ans[i - k + 1] = nums[dq.peekFirst()];                 // 4. read window max
}
```

#### 4. Linked List & Doubly Linked List (DLL) Pointer Rewiring
- **Required Precondition:** Singly list is **acyclic** (check cycle first if cycles are possible). For DLL, sentinel nodes `head <-> tail` MUST be pre-wired (`head.next = tail; tail.prev = head;`), and `remove(x)` must NEVER be called on `head` or `tail`.
```java
// Singly Linked List Reversal: 3 pointers (prev, curr, next)
ListNode prev = null, curr = head;
while (curr != null) {
    ListNode next = curr.next; // 1. save next
    curr.next = prev;          // 2. reverse link
    prev = curr;               // 3. advance prev
    curr = next;               // 4. advance curr
}
// Midpoint / Cycle: ListNode slow = head, fast = head;
// while (fast != null && fast.next != null) { slow = slow.next; fast = fast.next.next; }

// Doubly Linked List (with sentinel head <-> tail, e.g. LRU Cache):
void remove(Node x) { x.prev.next = x.next; x.next.prev = x.prev; }
void insertAfter(Node a, Node x) { // insertAfter(head, node) moves node to MRU front
    x.next = a.next; x.prev = a;
    a.next.prev = x; a.next = x;
}
```

#### 5. Interval Sweep (3 Exact Sort Rules)
- **Required Precondition:** Every interval satisfies `start <= end`, and the array is **sorted** by the required key *before* sweeping:
  - **Merge overlapping:** Sort by `start` (`a[0]`). If `curr[0] <= last[1]`, merge `last[1] = Math.max(last[1], curr[1])`; else add `curr`.
  - **Max non-overlapping / min removals:** Sort by `end` (`a[1]`). Keep if `curr[0] >= prevEnd` and set `prevEnd = curr[1]`; else count removal.
  - **Concurrent meeting rooms:** Sort by `start` + **Min-Heap of `end` times**. If `curr[0] >= minHeap.peek()`, `minHeap.poll()`; always `minHeap.offer(curr[1])`.

#### 6. Prefix / Hashing / Greedy / Bitwise / Matrix Loops
- **Hashing / Prefix-Sum Pass — Required Precondition:** Decide map value **before** coding:
  - *"Exists?"* → `Set<Integer>`
  - *"Longest length / indices?"* → `Map<Integer, Integer>` storing **first index** (`map.putIfAbsent(sum, i)`)
  - *"How many subarrays?"* → `Map<Integer, Integer>` storing **frequency count** (`ans += map.getOrDefault(sum - k, 0); map.merge(sum, 1, Integer::sum);`). Check `sum - k` *before* updating `sum`!
- **Greedy Pass (2 Flavors) — Required Precondition:**
  - *Local optimum (e.g., Kadane's):* local choice provably never blocks a better future (`curSum = Math.max(nums[i], curSum + nums[i])`).
  - *Horizon / Frontier (e.g., Jump Game II):* requires `nums[i] >= 0`; track `currEnd` and `farthest = Math.max(farthest, i + nums[i])`. When `i == currEnd` (`i < n - 1`): **if reachability is NOT guaranteed, check `if (farthest <= currEnd) return -1;`** before incrementing `jumps++` and setting `currEnd = farthest`!
- **Bitwise Loop — Required Precondition:** Know bit width (32-bit `int` vs 64-bit `long`) and signed right-shift (`>>`) vs unsigned right-shift (`>>>` for negative ints!).
- **Matrix Spiral / Layers — Required Precondition:** Non-empty `m x n` grid (`top <= bot && left <= right` checked before each reverse sweep to avoid double-visiting a single row/col!).

---

### B. Frontier Search Playbook (63 / 250 Problems)

#### 1. BFS & 2D Grid 4-Direction Traversal
- **Required Precondition:** All step costs are **equal (unweighted = 1)** for shortest-path optimality. Mark `visited[next] = true` **AT ENQUEUE TIME** (`q.offer(next)`), NEVER after `poll()`.
- Freeze `int sz = q.size();` before the inner `for (int i = 0; i < sz; i++)` loop for level/step counts.
- **2D Grid Neighbors:** `int[][] dirs = {{1,0},{-1,0},{0,1},{0,-1}};` → check `0 <= nr && nr < m && 0 <= nc && nc < n && !visited[nr][nc]`.

#### 2. Dijkstra & Bellman-Ford (Weighted Shortest Path)
- **Dijkstra — Required Precondition:** **All edge weights MUST be non-negative (`w >= 0`)** AND `INF > maxPossiblePath` (`Long.MAX_VALUE / 4`).
- **Bellman-Ford — Required Precondition:** Snapshot `long[] next = dist.clone()` each round so round $r$ relaxes at most $r$ edges (handles negative weights & K-stop limits safely; no negative-weight cycle on path).
```java
// Dijkstra (weights >= 0, using long distances with INF = Long.MAX_VALUE / 4):
while (!pq.isEmpty()) {
    long[] cur = pq.poll();
    long d = cur[0];
    int u = (int) cur[1];
    if (d > dist[u]) continue;                    // skip stale heap entry!
    // Single-target problem? -> if (u == target) return d; (EARLY_EXIT)
    for (int[] edge : adj.get(u)) {
        int v = edge[0], w = edge[1];
        if (d + w < dist[v]) {
            dist[v] = d + w;
            pq.offer(new long[]{dist[v], v});
        }
    }
}
// All-nodes problem (e.g. Network Delay Time)? -> EXHAUSTED_EXIT: take max(dist[1..n]) (or -1 if any == INF)

// Bellman-Ford / At-Most-K-Stops:
for (int round = 0; round <= k; round++) {
    long[] next = dist.clone();
    for (int[] e : edges) {
        if (dist[e[0]] < INF && dist[e[0]] + e[2] < next[e[1]]) next[e[1]] = dist[e[0]] + e[2];
    }
    dist = next;
}
```

#### 3. Topological Sort (Kahn's BFS)
- **Required Precondition:** Graph is **directed** (`u -> v` means `u` must happen before `v`), and `indegree[v]` matches exact incoming edge count. A valid order exists **if and only if** `taken == numCourses` (DAG — no cycle)!
```java
while (!q.isEmpty()) {
    int u = q.poll();
    order[taken++] = u;
    for (int v : adj.get(u)) {
        if (--indegree[v] == 0) q.offer(v);
    }
}
// Stage 5: return taken == numCourses ? order : new int[0];
```

#### 4. Graph DFS, Union-Find (DSU), Trie & Heaps
- **Directed Cycle DFS (3-color) — Required Precondition:** Directed graph (`0 = unvisited`, `1 = on current path`, `2 = completely explored`; seeing `1` ⇒ cycle `EARLY_EXIT`).
- **Union-Find (DSU) — Required Precondition:** Relations are **undirected/symmetric**; for Kruskal MST, edges **must be sorted by weight ascending** and graph is connected iff `edgesAdded == n - 1`:
  1. *Explicit edges `(u, v)` / Cycle / MST:* if `!union(u, v)` → cycle / redundant edge!
  2. *Implicit edges from shared key (e.g., Accounts Merge):* `if (seen.containsKey(key)) union(i, seen.get(key)); else seen.put(key, i);`
  3. *Group / extract components after unions:* Always key by **`int root = find(i);`** (NEVER raw `parent[i]`, which can be stale!).
- **Trie — Required Precondition:** Fixed `ch[26]` requires lowercase `'a'..'z'` only (use `Map<Character, TrieNode>` for arbitrary Unicode/ASCII characters!).
- **Heaps — Required Precondition:** Consistent comparator (always `Integer.compare` / `Long.compare`, never `a - b`!).
  - *Kth Largest / Top K:* Min-Heap of size `k` (`offer(x)`; if `pq.size() > k`, `pq.poll()`).
  - *Running Median (Two Heaps):* `low` (Max-Heap) + `high` (Min-Heap), maintaining `0 <= low.size() - high.size() <= 1`.

---

### C. Subproblem Decomposition Playbook (58 / 250 Problems)

#### 1. Tree Postorder Aggregation vs. Top-Down DFS
- **Required Precondition:** Acyclic binary tree. If node values can be **negative** (e.g., *Binary Tree Maximum Path Sum*), clamp negative child paths with `Math.max(0, dfs(child))` and initialize `globalAns = Integer.MIN_VALUE`!
```java
int dfs(TreeNode node) {
    if (node == null) return 0;                    // local base case
    int left  = dfs(node.left);                    // solve left subproblem
    int right = dfs(node.right);                   // solve right subproblem
    globalAns = Math.max(globalAns, left + right); // update global metric
    return 1 + Math.max(left, right);              // return single-branch metric upward!
}
```

#### 2. Backtracking (Exact 3 Branching Rules)
- **Required Precondition:** Finite branching & bounded depth. For duplicate skipping (`nums[i] == nums[i - 1]`), input **MUST be sorted first**!
1. **Base case:** Record a **copy** (`res.add(new ArrayList<>(path))`) and `return` (pops local frame only!).
2. **Branching rule:** Subsets/Combinations (once) → recurse `i + 1`; Unlimited reuse → recurse `i`; Permutations / Grid → `boolean[] used` (or temporarily mark cell `'#'`).
3. **Always Undo:** `path.add(x)` → `dfs(...)` → `path.remove(path.size() - 1)` (and `used[i] = false`).

#### 3. Dynamic Programming — The 4-Step Universal Recurrence Recipe
- **Required Precondition:** **Optimal substructure** + **acyclic dependency order** (every transition reads strictly smaller/already-computed subproblems).
1. **Define `dp[state]` in 1 English sentence.**
2. **List the finite choices at `state`.**
3. **Write the transition formula combining choices:**
   - *Linear Prefix (1D):* `dp[i]` from `dp[i-1]`, `dp[i-2]`, or `dp[i - coin]`.
   - *Two-Sequence 2D — **LCS (Maximize Common Length)**:* base `dp[i][0] = 0, dp[0][j] = 0`; match (`s1[i-1] == s2[j-1]`) → **`1 + dp[i-1][j-1]`**; mismatch → `max(dp[i-1][j], dp[i][j-1])`.
   - *Two-Sequence 2D — **Edit Distance (Minimize Edit Cost)**:* base `dp[i][0] = i, dp[0][j] = j`; match (`s1[i-1] == s2[j-1]`) → **`0 + dp[i-1][j-1]`** (cost is **0**!); mismatch → `1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])`.
   - *Knapsack / Target:* **0/1 (use each item once, 1D array)** → MUST loop capacity **backwards** (`cap` down to `weight`); **Unbounded (reuse items)** → loop capacity **forwards** (`weight` up to `amount`).
   - *Interval `(l, r)`:* iterate length `len = 1..n` so all shorter intervals `[l..k]` and `[k..r]` are already computed.
4. **Set base cases & fill order** (or Top-Down Memo: base case → `if (memo != UNSET) return memo` → compute → store & return).

---

[← Prev: Stage 3 — Initialization](03-initialization.md) · [Overview](../README.md) · [Next: Stage 5 — Return →](05-return.md)
