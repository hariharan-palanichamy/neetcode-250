/**
 * ============================================================================
 * GENERIC DSA EXPERT 6-STEP TEMPLATE (Works for ANY DSA Problem)
 * ============================================================================
 * Matches formal Quint specification: DSATemplateStateSpace.qnt (Final Equilibrium)
 *
 * The 3 questions a DSA expert asks on EVERY problem:
 *   1. What is the minimal State S?        (where I am + what I know so far)
 *   2. What is the Invariant I(S) &        (what stays true at every step,
 *      Progress P(S)?                       and what strictly shrinks/advances)
 *   3. What is the Transition delta(S)->S' (Linear Reduction | Frontier Search |
 *      and Exit Condition E(S)?             Subproblem Decomposition)
 * ============================================================================
 */
class DSASolutionTemplate {

    /* ========================================================================
     * 1. COMMENTS (Design & Prune Before Writing Code)
     * ------------------------------------------------------------------------
     * 1.1 Problem Understanding (Analyse Different Approaches):
     *   - Restate goal & constraints (N, value ranges, negative/duplicates/cycles).
     *   - Brute Force : <idea> -> Time O(...), Space O(...) [why too slow]
     *   - Optimal     : <idea> -> Paradigm: [Linear Reduction | Frontier Search |
     *                                        Subproblem Decomposition]
     *   - Key Invariant I(S) : <what stays true after every step?>
     *
     * 1.2 Complexity Analysis (GATE — if fails constraints, go back to 1.1!):
     *   - Planned Time  : O(...)
     *   - Planned Space : O(...)
     *
     * 1.3 Linear Steps (Comments — if outlining exposes a flaw, go back to 1.1!):
     *   1. Validate boundary / degenerate inputs -> BOUNDARY_EXIT.
     *   2. Initialize minimal state S_0 (and transform input if needed, e.g. sort/graph).
     *   3. Apply transition S -> S' preserving I(S) and advancing P(S).
     *      (For multi-stage problems, compose Stage 1 -> Init Stage 2 -> ...)
     *   4. Return final answer on EARLY_EXIT or EXHAUSTED_EXIT.
     * ======================================================================== */

    public Object solve(Object input) {

        // ====================================================================
        // 2. VALIDATION (Edge Cases for State Traversal)
        // Guard against empty, null, size-1, or immediately-decidable inputs.
        // ====================================================================
        if (input == null) {
            return null; // Exit Mode 1: BOUNDARY_EXIT (short-circuit)
        }

        // ====================================================================
        // 3. INITIALIZATION (Establish Initial State S_0 Satisfying I(S_0))
        // Keep S minimal: only what is needed to know where you are + what
        // you remember + running answer. (Optional preprocessing like sorting
        // or building an adjacency list happens right here so I(S_0) holds.)
        // ====================================================================
        Object state = input; // S_0
        Object result = null; // Answer tracked inside S

        // ====================================================================
        // 4. ITERATION / CORE LOGIC (State Transition delta: S -> S')
        // Every step MUST:
        //   (a) Preserve Invariant I(S')
        //   (b) Strictly make Progress P(S') < P(S) (guarantees termination!)
        //
        // Universal rules (no special-case templates needed):
        //   - Mid-coding insight? Spot a missing edge -> patch Step 2 & resume!
        //     Need another state variable -> patch Step 3 & resume!
        //   - Recursion / Backtracking / Top-Down DP: a base case resolves ONLY
        //     the local subproblem frame; only EARLY_EXIT terminates globally.
        //   - Multi-Stage (e.g., sort->sweep, build graph->BFS): Stage 1's final
        //     state S simply initializes Stage 2!
        //   - Closed-form / O(1): loop condition is false on entry (0 steps).
        // ====================================================================
        boolean canProgress = false; // Replace with frontier / bounds / subproblem check
        while (canProgress) {
            // Optional Exit Mode 2: EARLY_EXIT (target found or impossibility proven)
            // if (earlyStopCondition(state)) return extractEarlyResult(state);

            // Transition delta(S) -> S' preserving I(S) & decreasing P(S)
            break;
        }

        // ====================================================================
        // 5. RETURN (Exit Mode 3: EXHAUSTED_EXIT)
        // Traversal space is complete -> extract final result from S
        // (returned value, "not found" sentinel, or in-place mutated state).
        // ====================================================================
        return result;
    }

    /* ========================================================================
     * 6. DRY RUN (Trace + Edge Cases + Recalculate Complexity)
     * ------------------------------------------------------------------------
     * 6.1 Concrete Trace (normal case): track State S and Invariant I(S) step by step.
     * 6.2 Edge-Case Trace: null / empty / singleton / duplicates / extremes.
     * 6.3 Recalculate ACTUAL Complexity from code:
     *       Actual Time = O(...), Actual Space = O(...) -> matches Step 1.2?
     *
     * If ANY check fails, jump to the exact root cause:
     *   - Edge case missed   -> patch Step 2 -> re-run Step 6 directly
     *   - State missing/bad  -> fix Step 3   -> re-align Steps 4 -> 5 -> 6
     *   - Transition bug     -> fix Step 4   -> re-check Steps 5 -> 6
     *   - Exit value wrong   -> patch Step 5 -> re-run Step 6 directly
     *   - Wrong approach/TLE -> clean reset to Step 1.1
     * ======================================================================== */
}

/**
 * ============================================================================
 * STATEFUL DATA STRUCTURE TEMPLATE (20 / 250 Problems: LRU Cache, Min Stack,
 * Implement Trie, WordDictionary, MedianFinder, Design Twitter, etc.)
 * ============================================================================
 * Same 6-step discipline!
 *   - Constructor runs Stage 2 (validate capacity/args) + Stage 3 (init persistent State S).
 *   - Each API method runs Stage 2 (boundary op guard) -> Stage 4 (transition S -> S'
 *     preserving persistent Invariant I(S')) -> Stage 5 (return op result).
 */
class DSAStatefulObjectTemplate {
    // Stage 3: Persistent State S (e.g., HashMap + DLL / Heap / Stack / TrieNode root)
    private final int capacity;

    public DSAStatefulObjectTemplate(int capacity) {
        // Stage 2: Constructor Validation
        this.capacity = Math.max(0, capacity);
        // Stage 3: Initialize persistent structures satisfying I(S_0)
    }

    public int get(int key) {
        // Stage 2: Per-op Validation (e.g., missing key / empty -> BOUNDARY_EXIT, do NOT mutate S!)
        if (capacity == 0) return -1;
        // Stage 4: Transition / Query S -> S' (may be iterative, recursive, or multi-stage)
        // Stage 5: Return result while persistent Invariant I(S') holds
        return -1;
    }

    public void put(int key, int value) {
        // Stage 2: Per-op Validation (e.g., capacity == 0 -> return)
        if (capacity == 0) return;
        // Stage 4: Update existing key OR insert + evict if full, preserving I(S')
        // Stage 5: Void postcondition — persistent state updated cleanly
    }
}
