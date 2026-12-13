# Stage 6: Dry Run (Trace + Edge Cases + Recalculate Complexity)

[← Prev: Stage 5 — Return](05-return.md) · [Overview](../README.md)

---

## 1. Stage Flowchart

```mermaid
flowchart TD
    ENTER(["Enter Stage 6: Dry Run"]) --> D1["Trace Tiny Normal Case (N=3..4: Track S & Invariant I(S))"]
    D1 --> D2["Trace Edge & Adversarial Cases (N=0/1, Negatives, Duplicates, Impossible)"]
    D2 --> D3["Recalculate ACTUAL Time & Space Complexity from Written Code"]

    D3 --> OK{"Normal Trace, Edges, and Actual Complexity All Pass?"}
    OK -- "Yes" --> SOLVED(["DONE: SOLVED"])

    OK -- "No: Diagnose Root Cause" --> DIAG{"Where Did It Fail?"}
    DIAG -- "Approach Broken / Actual Complexity TLE (Reset Immediately!)" --> F1(["Stage 1.1: Clean Reset & Redesign Approach"])
    DIAG -- "Missed Edge Case" --> F2(["Stage 2: Patch Validation -> Return to Stage 6"])
    DIAG -- "Missing / Wrong State" --> F3(["Stage 3: Fix State -> Re-align Stages 4 & 5"])
    DIAG -- "Loop / Transition / Termination Bug" --> F4(["Stage 4: Fix Traversal -> Re-check Stage 5"])
    DIAG -- "Wrong Return / Sentinel / Unflushed State" --> F5(["Stage 5: Patch Exit -> Return to Stage 6"])
```

---

## 2. Verified Scenarios for Stage 6 (6 Scenarios in Quint Spec)

| Scenario ID | Condition | Next Stage | Meaning |
|---|---|---|---|
| `S6_DRYRUN_PASS_SOLVED` | All 4 artifacts `SOUND` + complexity confirmed | `SOLVED` | Verified complete! |
| `S6_DRYRUN_RESET_TO_S1_1` | Approach broken or complexity regressed (**allowed immediately from ANY Stage 6 state!**) | `1.1_UNDERSTAND` | Clean full reset — never wastes time patching doomed code |
| `S6_DRYRUN_FIX_S2_EDGE` | Edge trace failed (`validation == DRAFT`) | `2_VALIDATE` | Minimal patch → returns directly to Stage 6 |
| `S6_DRYRUN_FIX_S3_STATE` | State bug (`initState == DRAFT`) | `3_INITIALIZE` | Fixes Stage 3 & re-aligns Stages 4 & 5 |
| `S6_DRYRUN_FIX_S4_LOGIC` | Traversal/loop bug (`transition == DRAFT`) | `4_TRAVERSE` | Fixes Stage 4 & re-checks Stage 5 |
| `S6_DRYRUN_FIX_S5_EXIT` | Exit/sentinel bug (`exitCond == DRAFT`) | `5_RETURN` | Minimal patch → returns directly to Stage 6 |

---

## 3. Concrete Playbook: The 4-Check Verification Protocol

1. **Trace 1 Tiny Normal Case ($N = 3$ or $4$):**
   Track `(Step | State S | Invariant I(S) OK?)` — check index `0`, index `n - 1`, and loop exit.
2. **Trace 1 Smallest Edge Case ($N = 0$ or $N = 1$):**
   Confirm Stage 2 prevents `NullPointerException` / `IndexOutOfBoundsException`. For Linked Lists, trace 1-node and 2-node lists. For Stateful Design classes, trace a multi-op sequence (`put → put → get → evict → get`).
3. **Trace 1 Assumption-Breaker Case (Target Your Exact Core Assumption!):**
   Don't just pick random tricky inputs — deliberately construct the **1 tiny input that breaks your solution if its core assumption is wrong**:
   - *Prefix Sum + Count Map:* Input where the **same prefix sum occurs multiple times** (e.g., `[0, 0], k = 0` → must return `3`, immediately catching a `HashSet` bug that returns `2`!).
   - *Shortest Sliding Window:* Minimal exact-fit input (e.g., `s = "AB", t = "AB"` → must return `"AB"`, catching wrong shrink polarity!).
   - *Edit Distance / Cost DP:* Identical strings (e.g., `"a" → "a"` → must return `0`, catching an accidental `1 + dp[i-1][j-1]` LCS formula!).
   - *Dijkstra / Weighted Graph:* Path whose true cost reaches the problem's upper bound (catches hardcoded `INF`!).
   - *Stateful Evicting Cache (LRU):* `put` on full cache (evicts victim, does NOT early-exit) + `put` updating existing key (does NOT grow size).
   - *General adversarial inputs:* Negatives, duplicates, sorted/reverse-sorted, unreachable target (`-1`), disconnected graph.
4. **Recalculate ACTUAL Complexity (Check 5 Silent Traps!):**

| Silent Code Trap | Complexity Impact | Fix |
|---|---|---|
| `String s = s + ch;` inside a loop | Hidden **$O(N^2)$** | Use `StringBuilder` |
| `list.contains(x)` or `list.remove(0)` inside a loop | Hidden **$O(N^2)$** | Use `HashSet` or `ArrayDeque` |
| `Arrays.copyOf` / `s.substring` inside recursion | Multiplies time/space by **$O(N)$** | Pass index bounds `(start, end)` |
| Forgot `memo[state] = ans;` in Top-Down DP | Silently stays **$O(2^N)$** | Verify both cache read AND cache write |
| Forgot recursion stack / visited / DP table in Space | Under-reports Space | Include call stack ($O(H)$, worst-case $O(N)$) + maps/tables |

---

[← Prev: Stage 5 — Return](05-return.md) · [Overview](../README.md)
