# Stage 3: Initialization (Define Minimal State $S_0$ & Invariant $I(S_0)$)

[← Prev: Stage 2 — Validation](02-validation.md) · [Overview](../README.md) · [Next: Stage 4 — Iteration / Core Logic →](04-iteration-core-logic.md)

---

## 1. Stage Flowchart

```mermaid
flowchart TD
    ENTER(["Enter Stage 3: Initialization"]) --> CTX{"Entry Context?"}
    CTX -- "First Pass / New Stage" --> I1["Apply Representation Transform if Needed (Sort / AdjList / Prefix / Trie)"]
    I1 --> I2["Declare Minimal State S_0 (Cursor/Frontier + Memory + Answer)"]
    I2 --> I3{"Can Establish Valid Invariant I(S_0)?"}
    I3 -- "Yes (I(S_0) Holds)" --> S4(["Proceed to Stage 4: Core Logic"])
    I3 -- "No: Approach Fundamentally Broken" --> ABORT(["Abort Early -> Stage 1.1: Redesign Approach"])

    CTX -- "Mid-Coding Jump from Stage 4 or Dry Run Repair" --> R1["Add / Fix Missing State Variable in S_0"]
    R1 --> I3
```

---

## 2. Verified Scenarios for Stage 3 (4 Workflow + 1 Runtime Scenario in Quint Spec)

| Scenario ID | Layer | Condition | Next Stage | Meaning |
|---|---|---|---|---|
| `S3_INIT_FIRST_DRAFT` | Authoring | First pass, state missing a variable/base case | `4_TRAVERSE` | Caught mid-coding or at Stage 6 |
| `S3_INIT_FIRST_SOUND` | Authoring | First pass, $S_0$ and $I(S_0)$ complete | `4_TRAVERSE` | Clean initial state established |
| `S3_INIT_REPAIR_TO_S4` | Authoring | Patched from Stage 4 or Stage 6 | `4_TRAVERSE` | Proceeds to align Stage 4 with new state |
| `S3_MIDCODE_ABORT_TO_S1_1` | Authoring | Approach cannot form a valid $S_0$ | `1.1_UNDERSTAND` | Clean abort without writing broken code |
| `EXEC_INIT_TO_TRANSITION` | Runtime | $S_0$ initialized (`stateReady = true`) | `TRANSITION` | Enters core traversal loop |

---

## 3. Concrete Playbook: Exact State-Setup Rules

### Rule 1: Keep State $S_0$ Minimal (Only 3 Pieces)
1. **Cursor / Frontier:** where you are (`i`, `l/r`, `lo/hi`, `curr`, `Queue`, `Stack`, `PriorityQueue`, recursion args).
2. **Memory:** what you remember (`visited`, frequency `Map`, `dp[]`/`memo`, DSU `parent[]`, `prev`, `carry`).
3. **Accumulator / Answer:** running best/count/list (or in-place target).

### Rule 2: Overflow-Safe Sentinels

| Goal | Safe Initial Value | Bug to Avoid |
|---|---|---|
| **Maximize** | `Integer.MIN_VALUE` (or `nums[0]`) | `0` fails when all answers are negative |
| **Minimize** | Derive `INF` strictly from **Stage 1's problem bounds**: must satisfy `INF > maxPossibleAnswer` AND `INF + maxStepWeight <= MAX_VALUE`!<br>• **Safest default for graphs/sums:** `final long INF = Long.MAX_VALUE / 4;` (exceeds any 32-bit path cost and never overflows `INF + w`!).<br>• **Bounded `int` DP (e.g., Coin Change):** `int INF = amount + 1;` | NEVER hardcode `1_000_000_000` if a real path can cost $\ge 10^9$ (Dijkstra will reject valid paths!), and never add to `Integer.MAX_VALUE` (overflows to negative!). |
| **Sum / Count** | `0` (use `long` if sum $> 2 \times 10^9$) | 32-bit `int` overflow |
| **Product** | `1` (or `nums[0]`) | `0` wipes out the product |

### Rule 3: Exact Pointer & Bound Anchors

| Pattern | Standard Initialization |
|---|---|
| Opposite Two Pointers | `int l = 0, r = n - 1;` |
| Sliding Window | `int l = 0;` (`r` drives the `for` loop) |
| Binary Search (exact `lo <= hi`) | `int lo = 0, hi = n - 1;` |
| Binary Search (first-true `lo < hi`) | `int lo = 0, hi = n;` (or `[minAns, maxAns]`) |
| Linked List (head may change) | `ListNode dummy = new ListNode(0, head);` |
| Prefix Sum + HashMap | `Map<Integer, Integer> map = new HashMap<>(); map.put(0, 1);` |
| 2-String 2D DP (`s1` len `m`, `s2` len `n`) | `int[][] dp = new int[m + 1][n + 1];` (row `0` & col `0` represent empty prefix `""`!) |

### Rule 4: Preprocessing & Base Cases Happen Here
- **Sorting:** Always use `Integer.compare(a[0], b[0])`, NEVER `a[0] - b[0]` (overflows on extreme negatives!).
- **Graphs & Topological Sort (Kahn's Setup):** Build `adjList` (allocate size `n + 1` if nodes are **1-indexed `1..n`**!). For **BFS**, enqueue initial source(s) AND mark them `visited` right here! For **Topological Sort**, `indegree[v]` counts how many incoming prerequisites must finish before `v`:
  ```java
  // Directed edge u -> v ("u must come before v")
  for (int[] e : edges) { adj.get(e[1]).add(e[0]); indegree[e[0]]++; } // check problem's edge order!
  Queue<Integer> q = new ArrayDeque<>();
  for (int i = 0; i < n; i++) if (indegree[i] == 0) q.offer(i);        // seed all 0-prereq nodes
  ```
- **Dijkstra:** `Arrays.fill(dist, INF); dist[src] = 0; pq.offer(new int[]{0, src});`
- **Stateful Design Class:** Constructor runs Stage 2 + Stage 3 once to initialize persistent state $S$ (e.g., `HashMap + dummy head/tail DLL` in `LRUCache`).

---

## 4. Mini Worked Example (Network Delay Time — Weighted 1-Indexed Graph)

```java
// Stage 3: Initialization (1-indexed nodes 1..n -> allocate size n + 1!)
List<List<int[]>> adj = new ArrayList<>();
for (int i = 0; i <= n; i++) adj.add(new ArrayList<>());
for (int[] e : times) {
    adj.get(e[0]).add(new int[]{e[1], e[2]}); // {neighbor, weight}
}

final long INF = Long.MAX_VALUE / 4; // strictly greater than any possible path cost (n-1)*maxWeight!
long[] dist = new long[n + 1];
Arrays.fill(dist, INF);
dist[k] = 0;

// Min-Heap ordered by distance {dist, node}
PriorityQueue<long[]> pq = new PriorityQueue<>((a, b) -> Long.compare(a[0], b[0]));
pq.offer(new long[]{0L, k});
```

---

[← Prev: Stage 2 — Validation](02-validation.md) · [Overview](../README.md) · [Next: Stage 4 — Iteration / Core Logic →](04-iteration-core-logic.md)
