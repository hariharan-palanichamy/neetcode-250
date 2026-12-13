# Stage 1: Comments (Understand → Complexity → Linear Steps)

[← Prev: Stage 0 — Toolbox](00-prerequisites.md) · [Overview](../README.md) · [Next: Stage 2 — Validation →](02-validation.md)

---

## 1. Stage Flowchart

```mermaid
flowchart TD
    START(["Start Problem"]) --> U1["1.1a Read Problem, Input Types & Constraints"]
    U1 --> U2["1.1b Pick Candidate Approach (Signal Table or Brute Force -> Bottleneck Killer)"]
    U2 --> U3["1.1c Derive Minimal State S, Invariant I(S), & Progress P(S)"]
    U3 --> C1["1.2 Calculate Planned Time & Space Complexity (Stage 0 Rules)"]
    C1 --> C2{"Fits Input Constraints (<= 10^7-10^8 ops)?"}
    C2 -- "No (TLE / MLE — Prune!)" --> U2
    C2 -- "Yes" --> P1["1.3 Write Concise Linear Step Comments"]
    P1 --> P2{"Outlining Exposes Approach Flaw?"}
    P2 -- "Yes (Rethink Early)" --> U2
    P2 -- "No (Plan Aligned)" --> NEXT(["Proceed to Stage 2: Validation"])
```

---

## 2. Verified Scenarios for Stage 1 (6 Scenarios in Quint Spec)

| Scenario ID | Stage | Condition | Next Stage | Meaning |
|---|---|---|---|---|
| `S1_1_APPROACH_FLAWED` | 1.1 | Suboptimal / TLE candidate chosen | `1.2_COMPLEXITY` | Candidate will be caught and pruned by the 1.2 gate |
| `S1_1_APPROACH_SOUND` | 1.1 | Optimal candidate chosen | `1.2_COMPLEXITY` | Candidate fits constraints |
| `S1_2_COMPLEXITY_ACCEPT` | 1.2 | `approach == SOUND` | `1.3_PLAN` | Complexity fits budget → outline steps |
| `S1_2_COMPLEXITY_REJECT` | 1.2 | `approach == FLAWED` | `1.1_UNDERSTAND` | Pruned BEFORE wasting time on 1.3 comments |
| `S1_3_PLAN_ALIGNED` | 1.3 | Linear steps are clean & concrete | `2_VALIDATE` | Ready to code Stage 2 |
| `S1_3_PLAN_EXPOSED_FLAW` | 1.3 | Outlining exposed a flaw | `1.1_UNDERSTAND` | Rethink approach early before writing code |

---

## 3. Concrete Playbook: How to Behave in Stage 1

### 1.1a Constraint → Target Complexity → Allowed Techniques

First identify **which variable bounds total work** (not always array length! E.g., `amount` in Coin Change, `V + E` in graphs, `m * n` in grids). In ~1 second, you get **$\le 10^7\text{–}10^8$ basic operations**:

| Bounding Size $N$ | Target Time | Techniques to Consider | Techniques to Reject (TLE) |
|---|---|---|---|
| $N \le 12$ | $O(N!)$ or $O(2^N \cdot N)$ | Backtracking (Permutations, N-Queens), Bitmask DP | — |
| $N \le 20\text{–}25$ | $O(2^N)$ or $O(N \cdot 2^N)$ | Backtracking (Subsets, Partition), Bitmask DP | $O(N!)$ |
| $N \le 100$ | $O(N^3)$ | Interval DP (Burst Balloons), 3D DP, Floyd-Warshall, 3 nested loops | $O(2^N)$ |
| $N \le 10^3\text{–}5 \times 10^3$ | $O(N^2)$ | 2D DP (LCS, Edit Distance, Knapsack), nested loops, $O(V^2)$ graph | $O(N^3)$ |
| $N \le 10^5\text{–}5 \times 10^5$ | $O(N \log N)$ or $O(N)$ | Sort + Two Pointers/Greedy/Intervals, Binary Search, Sliding Window, Heap, Hashing, Monotonic Stack, BFS/DFS, Dijkstra, Topo Sort, DSU, 1D DP | $O(N^2)$ |
| $N \le 10^7$ | Strict $O(N)$ | Single pass, counting array, prefix sums, bitwise ops | $O(N \log N)$ sort |
| $N \ge 10^8\text{–}10^{18}$ | $O(\log N)$, $O(\sqrt{N})$, or $O(1)$ | Binary Search on Answer, Fast Power, Bit Manipulation, Math/GCD | $O(N)$ |

#### 4 Hidden Constraint Traps (Check Every Time)
1. **Large values ($10^9$) or sums/products ($10^{18}$):** Use `long` to prevent 32-bit `int` overflow.
2. **Negative numbers allowed?** Breaks positive-only **Sliding Window** (→ Prefix Sum + HashMap), breaks **Dijkstra** (→ Bellman-Ford / K-stops BFS), breaks `max = 0` (→ `Integer.MIN_VALUE`).
3. **Duplicates allowed?** If unique results required → **Sort first**, skip `nums[i] == nums[i - 1]`.
4. **Cycles possible?** Graph → `visited` or 3-color DFS; Linked List → Fast/Slow pointers.

---

### 1.1b Problem Signal → Paradigm & Data Structure (All 18 Categories Covered)

| If the Problem Gives / Asks For... | Paradigm | Go-To Technique |
|---|---|---|
| Exact lookup, frequency count, grouping by canonical key (anagrams, Sudoku), $O(1)$ membership | Linear Reduction | **HashMap / HashSet** (or fixed `int[26]` array) |
| Sorted array OR monotonic yes/no (*"min possible max"*, *"smallest feasible rate"*) | Linear Reduction | **Binary Search** (index or answer space) |
| Contiguous subarray/substring (*"longest/shortest with condition"*) + monotonic shrink | Linear Reduction | **Sliding Window** (`l, r` + freq/count) |
| Contiguous subarray sum = `K` (negatives allowed) or range sum queries | Linear Reduction | **Prefix Sum + HashMap** (store **counts** for *"how many"*, **first index** for *"longest"*, **`HashSet`** for *"exists"*) |
| Pairs/triplets in sorted array, palindrome, in-place dedup/partition | Linear Reduction | **Two Pointers** (opposite ends or slow/fast write) |
| *"Next greater/smaller"*, valid brackets, histogram area, nested decoding | Linear Reduction | **Stack / Monotonic Stack** |
| Overlapping ranges, meetings, merge/insert schedules | Linear Reduction | **Intervals:** sort by `start` to merge; sort by `end` to max non-overlapping; sort by `start` + Min-Heap of `end` for rooms |
| Reverse/reorder/split linked list or find middle/cycle | Linear Reduction | **Dummy Node + Fast/Slow + `(prev, curr, next)`** |
| Single/missing element in $O(1)$ space, count/reverse bits, binary addition without `+` | Linear Reduction | **Bit Manipulation** (XOR `a ^ a = 0`, shifts, `n & (n - 1)`) |
| 2D matrix rotation, spiral traversal, in-place zeroing, big-number string math | Linear Reduction | **Matrix / Math Simulation** (layer bounds `(top,bot,l,r)`, transpose+reverse, digit carry) |
| *"Top K"*, *"Kth largest"*, *"running median"*, *"always process min/max next"* | Frontier Search | **Heap / Priority Queue** (Min-Heap size $K$, or Two Heaps) |
| *"Shortest path (unweighted)"*, *"minimum steps"*, *"level order"*, *"spread from sources"* | Frontier Search | **BFS (Queue)** — single or multi-source |
| *"Islands"*, *"connected components"*, *"path exists"*, tree **top-down** path carrying | Frontier Search | **DFS (Recursion / Stack)** |
| *"Prerequisites"*, *"valid order"*, *"dependencies"* | Frontier Search | **Topological Sort** (Kahn's BFS indegree or 3-color DFS) |
| *"Weighted shortest path (weights ≥ 0)"* | Frontier Search | **Dijkstra (Min-Heap + `dist[]`)** |
| *"Dynamic grouping / merge accounts / redundant edge / MST"* | Frontier Search | **Union-Find (DSU)** (Kruskal for MST) |
| *"Prefix search"*, *"dictionary words on grid"* | Frontier Search | **Trie (`TrieNode`)** |
| Tree **bottom-up** subtree metric (height, diameter, max path sum, House Robber III) | Subproblem Decomp. | **Tree Postorder Recursion** (return 1 metric upward, update global answer) |
| *"Generate ALL subsets / permutations / combinations / valid boards"* | Subproblem Decomp. | **Backtracking** (`Choose -> Recurse -> Unchoose`) |
| *"Count ways"*, *"min/max cost"*, *"longest common/increasing subsequence"* (overlapping subproblems) | Subproblem Decomp. | **Dynamic Programming** (1D or 2D) |
| *"Design a class with $O(1)$ / $O(\log N)$ methods"* | Stateful Object | **HashMap** + order structure: **DLL** ($O(1)$ move-to-front/LRU), **Heap** (min/max/median), **Stack** (LIFO/min), **Trie** (prefix) |

---

### 1.1c Five Mechanical Disambiguation Rules (Zero Guessing!)

1. **Brute Force → Bottleneck Killer (when unsure):** Write the 1-line brute force, circle the repeated inner work, and replace it: repeated lookup → `HashMap/Set`; repeated min/max → `Heap/Monotonic Stack`; repeated range sum → `Prefix Sum`; repeated `(i, j)` calls → `Memo/DP`; monotonic search → `Binary Search`.
2. **Choosing What to Store in a HashMap / HashSet (Existence vs. Index vs. Count):**
   - Question asks *"Does **any** valid pair/subarray exist?"* (`true/false`) → **`HashSet<Key>`** (existence only).
   - Question asks *"Which **indices** / **Longest** valid subarray?"* → **`HashMap<Key, FirstIndex>`** (store earliest index; do NOT overwrite on repeat!).
   - Question asks *"**How many** valid pairs/subarrays?"* → **`HashMap<Key, Count>`** (every earlier occurrence of `needed` forms a distinct valid match! Example: `nums = [0, 0], k = 0` has prefix sums `0 (empty), 0 (idx 0), 0 (idx 1)` → `1 + 2 = 3` subarrays; a `HashSet` loses one!).
3. **Backtracking vs. Greedy (2 Kinds!) vs. DP:**
   - Need **ALL** valid solutions/paths → **Backtracking**.
   - Need **count / min / max / yes-no**:
     - Test **two** families of Greedy before giving up on Greedy:
       1. *Local-best / Earliest-finish Greedy* (e.g., sort intervals by end time).
       2. *Horizon / Frontier Greedy* (track current reach boundary `currEnd` and best next reach `farthest` — e.g., **Jump Game II**: *"take the biggest immediate jump"* fails `[2, 3, 1, 1, 4]` with 3 jumps, but tracking `[currEnd, farthest]` finds the optimal 2 jumps in $O(N)$!).
     - Only switch to **DP** once no local or horizon greedy invariant works (e.g., *Coin Change* `[1, 3, 4]`, target `6` — choices couple future subproblems with no monotonic frontier).
4. **How to Derive State $S$ & Invariant $I(S)$ ("Pause-Halfway" Recipe):**
   - Ask: *"If I pause halfway through, what minimal variables determine all remaining legal decisions?"* Those exact variables are **State $S$** (for DP: 1 variable → 1D `dp[i]`; 2 variables like `(i, j)` or `(i, remaining)` or `(l, r)` → 2D `dp[i][j]`).
   - Fill in the **Invariant $I(S)$ sentence template** for your paradigm:
     - *Linear Reduction:* `"After processing up to i (or window [l..r]), <condition> holds and best is optimal so far."`
     - *Frontier Search:* `"Every settled/popped node has its final optimal <dist/order/visited>, and the frontier holds all discovered next candidates."`
     - *Subproblem Decomp.:* `"dp[state] holds the exact answer for <subproblem>, and all smaller states it reads are already computed."`
5. **How to Detect Multi-Stage Problems:**
   - Ask: *"Can I run my traversal directly on the raw input, or do I first need a cleaner order/structure (sorted array, adjacency list, reversed second half, prefix/suffix array)?"* If yes → split cleanly into Stage 1 → Stage 2!

---

### 1.2 Complexity Gate & 1.3 Linear Steps
- Plug worst-case $N$ into Stage 0's Big-O rules. If `ops > 10^8` → **prune immediately and return to 1.1b**!
- If Java recursion depth $> 10^4$, prefer iterative to avoid `StackOverflowError`.
- Write **4–6 concrete numbered comments** (if any comment is vague, bounce back to `1.1b`).

---

[← Prev: Stage 0 — Toolbox](00-prerequisites.md) · [Overview](../README.md) · [Next: Stage 2 — Validation →](02-validation.md)
