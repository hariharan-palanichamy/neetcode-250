# Iterative State-Space Refinement Log (`v1 → v4 → e1 → Final Equilibrium`)

This log documents two complete refinement arcs:
1. **Arc 1 (`v1 → v4`):** Fixing missing/extra workflow & execution steps until 0 defects on NeetCode 250.
2. **Arc 2 (`v4 → e1 → Final Equilibrium`):** Critically auditing `v4` for **overfitting**, stripping out every NeetCode-specific taxonomy/routing hack, adding real DSA-expert mid-flight refinements, and auditing **every single reachable state** until reaching a minimal, generic, 100%-meaningful equilibrium!

---

## Full Convergence Table

| Iteration | Layer 1 States / Defects | Layer 2 States / Defects | Diagnosis & Key Modification |
|---|---:|---:|---|
| **v1 (Naive)** | 311 / **310 defects** | 24 / **4 defects** | **Extra:** mandatory `S3_2_PREPROCESSING`. **Missing:** `1.2 → 1.1` gate, `6.1` repair loops, `Validate → Return` short-circuit. |
| **v2 (Feedback)** | 620 / **5 defects** | 33 / **3 defects** | **Missing:** cascade invalidation on `6.1 → 1.1` rewind; multi-stage composition; recursive local frame vs. global exit; stateful object persistence. |
| **v3 (Universal)** | 558 / 0 defects | 55 / 0 defects | Passed initial checks, but stress-testing revealed API short-circuit, Phase-1 contradiction, and recursive early witness corner cases. |
| **v4 (Overfitted)** | 558 / 0 defects | 82 / 0 defects | **Audit found OVERFITTING:** 6 rigid archetypes (`ZERO_ITERATION_CLOSED_FORM`, `IN_PLACE_VOID`, ...), 6 operators, 8 exit codes, hardcoded `approachVer ∈ {0,1,2}`, artificial `RepairTarget` routing tags, and no mid-coding expert jumps (`4 → 2`, `4 → 3`, `1.3 → 1.1`). |
| **e1 (Expert Draft)** | 77 / **2 defects** | 108 / 0 defects | Stripped all v4 overfits and added mid-flight jumps (`1.3→1.1`, `4→2`, `4→3`). **Defect found:** boolean flags conflated *"unwritten"* with *"draft/buggy"*, causing `2_VALIDATE` repairs to needlessly re-enter `3_INITIALIZE`. |
| **e2 (Equilibrium Draft)** | 51 / 0 defects | 42 / 0 defects | Replaced booleans with 3-valued epistemic status `{UNWRITTEN, DRAFT, SOUND}` → natural state-driven routing with **zero routing tags**! Hand-auditing all 51 + 42 states caught **3 subtle redundancies**: unused `DryRun` flag (equiv to `Phase == SOLVED`), constant `inv=True` field, and duplicate shadow states in stateful multi-op transitions. |
| **Final Equilibrium (Quint v1)** | **51 / 0 defects** | **32 / 0 defects** | Ported to pure Quint ([DSATemplateStateSpace.qnt](DSATemplateStateSpace.qnt)). Verified exact scenario equivalence (38 scenarios + 6 terminals = 44 observations, 0 extra, 0 missing) via TLC & Apalache. |
| **Post-Blind-Audit (Quint v2)** | **0 extra / 0 missing** | **0 extra / 0 missing** | Independent zero-context beginner agent audited all files and caught 6 structural & beginner gaps: (1) reordered Stage 1 flowchart (`Approach → State S & I(S)`), (2) unblocked `S6_DRYRUN_RESET_TO_S1_1` from any Dry Run state, (3) added mid-coding aborts `S3_MIDCODE_ABORT_TO_S1_1` & `S4_MIDCODE_ABORT_TO_S1_1`, (4) separated Layer 1 authoring flowcharts from Layer 2 runtime in Stages 4 & 5, (5) enabled recursive & multi-stage ops on stateful objects in Layer 2, (6) added [00-prerequisites.md](stages/00-prerequisites.md), 4 disambiguation rules, missing generic skeletons, and verified scenario tables inside every stage guide. Re-verified with TLC, Apalache, and all **48 / 48 observations**. |
| **Layer-B Semantic Audit** | **0 extra / 0 missing** | **18 / 18 Java tests PASS** | External review caught 6 semantic/prose bugs invisible to Quint's control-flow model: (1) Greedy-vs-DP horizon greedy (`Jump Game II`), (2) HashMap existence/index/count derivation (`[0,0], k=0`), (3) operation-specific LRU `get` vs `put` validation guards, (4) bound-safe `long INF = Long.MAX_VALUE / 4` instead of hardcoded `1e9`, (5) explicit Shortest Sliding Window shrink-while-valid skeleton (`s="AB", t="AB"`), (6) separate Edit Distance (`0 + dp[i-1][j-1]`) vs LCS (`1 + dp[i-1][j-1]`) match formulas, plus Stage 6 assumption-breaker test guidance, [WALKTHROUGHS.md](WALKTHROUGHS.md), and executable [GuideSnippetTests.java](GuideSnippetTests.java). |

---

## Why `v4` Was Overfitted — And How Final Equilibrium Matches a DSA Expert's Mind

| Aspect | `v4` (Overfitted) | Final Equilibrium (DSA Expert Mental Model) |
|---|---|---|
| **Problem Taxonomy** | 6 rigid archetypes (`ZERO_ITERATION_CLOSED_FORM`, `IN_PLACE_VOID`, ...) × 6 operators | **3 timeless CS paradigms** (`Linear Reduction`, `Frontier Search`, `Subproblem Decomposition`) + 2 orthogonal properties (`Stateless vs Stateful`, `Single vs Multi-Stage`) |
| **Exit Modes** | 8 custom exit codes (`API_OP_SHORT_CIRCUIT`, `IN_PLACE_POSTCONDITION`, ...) | **3 universal exit reasons** (`BOUNDARY_EXIT`, `EARLY_EXIT`, `EXHAUSTED_EXIT`) |
| **State Representation** | Forced 5-tuple `<C, D, M, A, Phi>` (ambiguous for DP tables) | Minimal **State $S$** + **Invariant $I(S)$** + **Progress Measure $P(S)$** |
| **Multi-Stage Algorithms** | Special `SubPhase` counter inside `EXEC_ITERATE` | Natural composition edge: `TRANSITION → INITIALIZE` (Stage $k$'s final state initializes Stage $k+1$) |
| **Mid-Coding Refinements** | Impossible — had to finish broken code & wait for Step 6 | Natural expert jumps: `1.3 → 1.1` (plan flaw), `4 → 2` (edge spotted), `4 → 3` (extra state needed) |
| **Repair Routing** | Artificial `RepairTarget` enum + hardcoded `approachVer ∈ {0,1,2}` | Pure state-driven routing from `{UNWRITTEN, DRAFT, SOUND}` — **zero routing tags, zero version caps** |
| **State Space Size** | 558 + 82 = **640 states** | **51 + 32 = 83 irreducible states** (every single state audited by hand!) |
