# Stage 0: Beginner Toolbox (Big-O & Primitive Building Blocks)

[← Back to Overview](../README.md) · [Next: Stage 1 — Comments →](01-comments.md)

> **Who needs this file?**
> If you only know `if/else`, `for`/`while`, variables, arrays, and functions, read this compact reference **before** Stage 1. Every data structure, Big-O rule, and primitive referenced across Stages 1–6 is defined right here in plain Java.

---

## 1. How to Calculate Big-O Mechanically (6 Simple Rules)

Ignore constant multipliers (`2N` → `O(N)`) and keep only the fastest-growing term (`N^2 + N` → `O(N^2)`).

| Code Pattern You Wrote | Time Complexity | Example |
|---|---|---|
| Fixed number of lines (no loop over input) | $O(1)$ | HashMap `get`/`put`, array index `a[i]` |
| Loop that **halves** (or doubles) every step (`lo/hi` or `n /= 2`) | $O(\log N)$ | Binary Search, Fast Power |
| Single loop over $N$ items (or two pointers each moving at most $N$ steps) | $O(N)$ | Linear scan, Sliding Window, Two Pointers |
| Sorting $N$ items (`Arrays.sort`), or doing a Heap op inside an $O(N)$ loop | $O(N \log N)$ | Merge intervals, Dijkstra $O((V+E)\log V)$ |
| Loop of $N$ inside a loop of $N$ (or filling an $N \times M$ table) | $O(N^2)$ / $O(N \cdot M)$ | Nested pairs, 2D DP grid/strings |
| Recursive function making $b$ recursive calls to depth $d$ (without memo) | $O(b^d)$ | Subsets ($2^N$), Permutations ($N!$) |

### Space Complexity (2 Rules)
1. **Do NOT count** the input or required output (unless asked).
2. **DO count** every extra array/map/set/table you allocate **PLUS** maximum recursion call-stack depth (a skewed tree of $N$ nodes uses $O(N)$ stack space; a balanced tree uses $O(\log N)$).

---

## 2. Minimal Java Data Structures Cheat Sheet

| Structure | When You Use It | Minimal Java Code & Cost |
|---|---|---|
| **HashMap** | Fast key → value lookup / frequency count | `Map<Integer, Integer> map = new HashMap<>();`<br>`map.put(k, v);` · `map.getOrDefault(k, 0);` · `map.containsKey(k);` — **$O(1)$ avg** |
| **HashSet** | Fast membership / `visited` check | `Set<Integer> set = new HashSet<>();`<br>`set.add(x);` · `set.contains(x);` · `set.remove(x);` — **$O(1)$ avg** |
| **Stack** | LIFO matching, undo, monotonic next-greater | `Deque<Integer> st = new ArrayDeque<>();`<br>`st.push(x);` · `st.peek();` · `st.pop();` · `st.isEmpty();` — **$O(1)$** |
| **Queue** | FIFO level-by-level BFS | `Queue<Integer> q = new ArrayDeque<>();`<br>`q.offer(x);` · `q.poll();` · `q.size();` — **$O(1)$** |
| **Min-Heap / Max-Heap** | Always grab smallest or largest element next | Min-Heap: `PriorityQueue<Integer> minH = new PriorityQueue<>();`<br>Max-Heap: `PriorityQueue<Integer> maxH = new PriorityQueue<>((a, b) -> Integer.compare(b, a));`<br>Pairs `{dist, node}`: `new PriorityQueue<>((a, b) -> Integer.compare(a[0], b[0]));`<br>`offer(x)` / `poll()` **$O(\log N)$** · `peek()` **$O(1)$** |
| **Linked List Node** | Pointer-rewiring sequence | `class ListNode { int val; ListNode next; }` |
| **Doubly Linked Node** | $O(1)$ delete-any-node & move-to-front (e.g., LRU) | `class Node { int key, val; Node prev, next; }`<br>Store **both `key` and `val`** so evicting `tail.prev` lets you call `map.remove(node.key)`!<br>Wire sentinels: `head.next = tail; tail.prev = head;` |
| **Binary Tree / BST Node** | Hierarchical tree / Binary Search Tree | `class TreeNode { int val; TreeNode left, right; }`<br>**Traversals:** Preorder (`root, L, R`), Inorder (`L, root, R`), Postorder (`L, R, root`).<br>**BST Invariant:** every node in `left` `< node.val <` every node in `right` ⇒ **Inorder visits a BST in sorted ascending order!** |
| **Adjacency List (Graph)** | Represent edges `(u, v)` or weighted `(u, v, w)` | Unweighted: `List<List<Integer>> adj = new ArrayList<>();`<br>Weighted: `List<List<int[]>> adj = new ArrayList<>();` (`adj.get(u).add(new int[]{v, w});`)<br>**1-indexed trap:** If nodes are labeled `1..n`, allocate size `n + 1`! |
| **Trie (Prefix Tree)** | Fast word/prefix lookup on lowercase strings | `class TrieNode { TrieNode[] ch = new TrieNode[26]; boolean isWord; }` |
| **Union-Find (DSU)** | Dynamic connected components, cycle check, MST | See 10-line primitive below — **$O(\alpha(N)) \approx O(1)$** per op! |

### 10-Line Union-Find (DSU) Primitive
```java
int[] parent = new int[n];
for (int i = 0; i < n; i++) parent[i] = i;

int find(int x) {
    if (parent[x] != x) parent[x] = find(parent[x]); // path compression
    return parent[x];
}

boolean union(int a, int b) {
    int ra = find(a), rb = find(b);
    if (ra == rb) return false; // already connected (adding this edge creates a cycle!)
    parent[ra] = rb;
    return true;
}
```

---

## 3. Minimal Bitwise & Prefix-Sum Primitives

### Bitwise Operations (Used in Bit Manipulation & Constant-Space Tricks)
* **XOR cancellation (`^`):** `a ^ a == 0` and `a ^ 0 == a` (order doesn't matter! XORing pairs cancels every duplicate in $O(1)$ space).
* **Check bit `i`:** `(n >> i) & 1` (returns `0` or `1`).
* **Set bit `i`:** `n | (1 << i)`.
* **Clear lowest set `1`-bit:** `n = n & (n - 1)` (runs once per `1`-bit — counts 1-bits fast!).

### 1D Prefix Sum (Turns Range-Sum Queries from $O(N)$ into $O(1)$)
```java
int[] pre = new int[n + 1];          // pre[0] = 0 (empty prefix)
for (int i = 0; i < n; i++) {
    pre[i + 1] = pre[i] + nums[i];
}
// Sum of nums[l..r] inclusive = pre[r + 1] - pre[l]
```

### Math Primitives (Euclidean GCD & Fast Power / Binary Exponentiation)
```java
// Greatest Common Divisor — O(log(min(a, b)))
int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }

// Fast Power x^n — O(log n) (use long exp = n so Integer.MIN_VALUE doesn't overflow!)
double fastPow(double x, long exp) {
    if (exp < 0) { x = 1.0 / x; exp = -exp; }
    double ans = 1.0;
    while (exp > 0) {
        if ((exp & 1) == 1) ans *= x;
        x *= x;
        exp >>= 1;
    }
    return ans;
}
```

---

[← Back to Overview](../README.md) · [Next: Stage 1 — Comments →](01-comments.md)
