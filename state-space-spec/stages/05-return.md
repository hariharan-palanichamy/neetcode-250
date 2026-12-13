# Stage 5: Return (Audit All Exit Paths & Output Extraction)

[← Prev: Stage 4 — Iteration / Core Logic](04-iteration-core-logic.md) · [Overview](../README.md) · [Next: Stage 6 — Dry Run →](06-dry-run.md)

---

## 1. Stage Flowchart (Authoring Audit Checklist)

```mermaid
flowchart TD
    ENTER(["Enter Stage 5: Audit All Return Paths"]) --> A1["Check 1: BOUNDARY_EXIT (Stage 2 short-circuits match exact return type?)"]
    A1 --> A2["Check 2: EARLY_EXIT (Every mid-loop return in Stage 4 provably safe?)"]
    A2 --> A3["Check 3: EXHAUSTED_EXIT (Post-loop return: flush leftover state + convert unreachable sentinel?)"]
    A3 --> SCOPE{"Stateless Function or Stateful Object?"}
    SCOPE -- "Stateless Function" --> S6(["Proceed to Stage 6: Dry Run"])
    SCOPE -- "Stateful Object" --> A4["Check 4: Persistent Invariant I(S') Still Holds for Next API Method Call"]
    A4 --> S6
```

---

## 2. Verified Scenarios for Stage 5 (3 Workflow + 2 Runtime + 6 Terminal Outcomes in Quint Spec)

| Scenario ID | Layer | Condition | Next Stage | Meaning |
|---|---|---|---|---|
| `S5_RETURN_FIRST_DRAFT` | Authoring | First pass, exit/sentinel/flush bug | `6_DRY_RUN` | Caught at Stage 6 |
| `S5_RETURN_FIRST_SOUND` | Authoring | First pass, all exit paths clean | `6_DRY_RUN` | Clean return contract |
| `S5_RETURN_REPAIR_TO_S6` | Authoring | Patched exit bug from Stage 6 | `6_DRY_RUN` | Returns straight to Stage 6 |
| `EXEC_EXIT_NEXT_API_OP` | Runtime | Stateful object has more API calls | `VALIDATE` | Preserves persistent state $S'$ |
| `EXEC_TERMINAL_DONE` | Runtime | All operations complete (`opsLeft == 0`) | Terminal | Reaches 1 of the exact 6 terminal outcomes |

**Exact 6 Verified Terminal Outcomes (`obs_T1`–`obs_T6`):**
`{Stateless Function, Stateful Object} × {BOUNDARY_EXIT, EARLY_EXIT, EXHAUSTED_EXIT}`.

---

## 3. Concrete Playbook: Exit-Verification Rules

### 1. Audit `BOUNDARY_EXIT` (Stage 2)
- Confirm every short-circuit returns the **exact required type & sentinel** (`0`, `-1`, `false`, `""`, `new int[0]`, `new ArrayList<>()`, `null`).

### 2. Audit `EARLY_EXIT` (Stage 4)
- **SAFE:** Target found (`Binary Search`, `Two Sum`, `Word Search`), violation/cycle found (`Validate BST`, `Valid Parentheses`), BFS reaching destination first, Dijkstra popping target node (non-negative weights).
- **DANGEROUS:** Global optimization (`max`/`min` over all nodes/paths) unless proven no later state can improve the answer!

### 3. Audit `EXHAUSTED_EXIT` (Post-Loop Return)
1. **Unreachable / Impossible Sentinel Conversion:**
   - DP / Dijkstra unreachable: `return ans >= INF ? -1 : ans;`
   - All-nodes Dijkstra (e.g., *Network Delay Time*): `max = max(dist[1..n]); return max >= INF ? -1 : max;`
   - Topo sort cycle check: `return taken == numCourses;` (or `idx == n ? order : new int[0]`)
2. **Flush Leftover Pending State:**
   - Final `carry > 0` (`Add Two Numbers`, `Add Binary`, `Plus One`)
   - Last merged interval (`Merge Intervals`)
   - Remaining stack elements (`Largest Rectangle in Histogram`)
   - Dummy head unwrap (`return dummy.next;`, NEVER `return head;` if `head` could change!)
3. **In-Place (`void`) Postcondition:**
   - Mutated input satisfies problem spec (and no accidental cycle left in linked lists!).

---

## 4. Mini Worked Example (Network Delay Time — All-Nodes `EXHAUSTED_EXIT`)

```java
// Stage 5: Return (EXHAUSTED_EXIT across all 1-indexed nodes 1..n)
long maxTime = 0;
for (int i = 1; i <= n; i++) {
    if (dist[i] >= INF) return -1; // unreachable node -> sentinel -1
    maxTime = Math.max(maxTime, dist[i]);
}
return (int) maxTime;
```

---

[← Prev: Stage 4 — Iteration / Core Logic](04-iteration-core-logic.md) · [Overview](../README.md) · [Next: Stage 6 — Dry Run →](06-dry-run.md)
