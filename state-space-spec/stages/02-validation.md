# Stage 2: Validation (Edge Cases for State Traversal)

[← Prev: Stage 1 — Comments](01-comments.md) · [Overview](../README.md) · [Next: Stage 3 — Initialization →](03-initialization.md)

---

## 1. Stage Flowchart

```mermaid
flowchart TD
    ENTER(["Enter Stage 2: Validation"]) --> MODE{"Entry Context?"}
    MODE -- "First Pass (Unwritten)" --> V1["Identify Boundary Inputs (null, empty, size-1, out-of-range, trivial)"]
    V1 --> V2["Write Short-Circuit Guards (-> BOUNDARY_EXIT)"]
    V2 --> S3(["Proceed to Stage 3: Initialization"])

    MODE -- "Mid-Coding Jump from Stage 4" --> M1["Add Newly Spotted Edge-Case Guard"]
    M1 --> S4(["Resume Stage 4: Core Logic"])

    MODE -- "Repair from Stage 6 Dry Run" --> R1["Patch Missed Edge-Case Guard"]
    R1 --> S6(["Return Directly to Stage 6: Dry Run"])
```

---

## 2. Verified Scenarios for Stage 2 (4 Workflow + 3 Runtime Scenarios in Quint Spec)

| Scenario ID | Layer | Condition | Next Stage | Meaning |
|---|---|---|---|---|
| `S2_VALIDATE_FIRST_DRAFT` | Authoring | First pass, missed an edge case | `3_INITIALIZE` | Will be caught mid-coding or at Stage 6 |
| `S2_VALIDATE_FIRST_SOUND` | Authoring | First pass, all boundaries guarded | `3_INITIALIZE` | Clean guards written |
| `S2_VALIDATE_PATCH_RESUME_S4` | Authoring | Re-entered mid-coding from Stage 4 | `4_TRAVERSE` | Resumes Stage 4 directly (zero rework!) |
| `S2_VALIDATE_PATCH_TO_DRY_RUN` | Authoring | Re-entered from Stage 6 Dry Run | `6_DRY_RUN` | Returns to Stage 6 directly (zero rework!) |
| `EXEC_VAL_BOUNDARY_EXIT` | Runtime | Degenerate/trivial input (or boundary API op) | `EXIT (BOUNDARY_EXIT)` | Short-circuits immediately |
| `EXEC_VAL_TO_INIT` | Runtime | Valid input (function or constructor) | `INITIALIZE` | Proceeds to build $S_0$ |
| `EXEC_VAL_OP_REUSE_STATE` | Runtime | Valid API op on initialized stateful object | `TRANSITION` | Reuses persistent state $S$ |

---

## 3. Concrete Playbook: Exact Edge-Case Checklist by Input Type

Pick the row matching your problem's input and guard every applicable boundary **before** indexing `0` or touching `head.next`:

| Input Type | What to Check & Guard | Typical `BOUNDARY_EXIT` Return |
|---|---|---|
| **Array / String** | `null`, `n == 0`, `n == 1`, length mismatch (anagrams), `k == 0`, `k > n`, `t.len > s.len` | `0`, `-1`, `false`, `""`, `new int[0]` |
| **Linked List** | `head == null`, single node (`head.next == null`), `k <= 1` | `null`, `head`, `false` |
| **Binary Tree / BST** | `root == null`, single leaf, `p == null \|\| q == null` | `0`, `null`, `true`/`false`, `new ArrayList<>()` |
| **Graph / 2D Grid** | `grid == null`, `m == 0 \|\| n == 0`, `n == 0`, `edges.length != n - 1` (tree check), `start == target` | `0`, `false`, `new int[0]` |
| **Intervals** | `intervals == null`, `n <= 1` | `intervals`, `0`, `true` |
| **Numbers / Bits / Math** | `n == 0`, negative input, `Integer.MIN_VALUE`, `x == 0` or `x == 1`, divide by zero | `0`, `1`, `false` |
| **Stateful Design — Constructor** | `capacity <= 0` | Clamp/store `capacity = 0` safely |
| **Stateful Design — Read / Remove Ops** (`get`, `pop`, `deQueue`, `peek`) | Structure is empty (`isEmpty()`) OR key not found (`!map.containsKey(key)`) | `-1`, `false`, `null` (`BOUNDARY_EXIT` — do NOT mutate state!) |
| **Stateful Design — Write / Insert Ops** (`put`, `push`, `enQueue`) | **Operation-specific!**<br>• `capacity == 0` → `BOUNDARY_EXIT` (`return` / `false`).<br>• **Non-evicting bounded** (e.g., `CircularQueue.enQueue`) when `isFull()` → `BOUNDARY_EXIT` (`return false`).<br>• **Evicting cache** (`LRU/LFU.put`): missing key is **normal insert** (NOT an exit!), and `isFull()` means **evict victim & insert** in Stage 4 (NOT an exit!). | `false` / `return` only when write is disallowed |

---

## 4. Mini Worked Example

```java
// Stage 2: Validation (Minimum Window Substring)
if (s == null || t == null || s.isEmpty() || t.isEmpty() || t.length() > s.length()) {
    return ""; // BOUNDARY_EXIT
}
```

---

[← Prev: Stage 1 — Comments](01-comments.md) · [Overview](../README.md) · [Next: Stage 3 — Initialization →](03-initialization.md)
