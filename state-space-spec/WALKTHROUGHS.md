# Complete Derivation Walkthroughs (What I Tried First → Why It Failed → Final Solution)

[← Back to Overview](README.md)

These 3 end-to-end walkthroughs show **the derivation reasoning an interviewer actually wants to hear** — not just the final code, but how your 6-step template catches wrong turns early and leads cleanly to the optimal solution.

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

## Walkthrough 2: Jump Game II (When Naive Greedy Fails, Try *Horizon Greedy* Before DP!)

**Problem:** Given `nums` ($n \le 10^4$, `nums[i]` = max jump length from index `i`), return the **minimum number of jumps** to reach `n - 1`.

### Stage 1: Comments (Trial → Failure → Derivation)
* **Attempt 1 (Naive Local Greedy — "Always jump the farthest distance `nums[i]` right now"):**
  - Test on `[2, 3, 1, 1, 4]`: jump `0 → 2 (1) → 3 (1) → 4` = **3 jumps**!
  - Counterexample beats it: `0 → 1 (3) → 4` = **2 jumps**!
  - **Key lesson (Stage 1.1c Rule 3):** Naive local greedy failed — **don't abandon Greedy yet!** Check if a **Horizon / Frontier Greedy** invariant works!
* **Attempt 2 (Horizon Greedy — Implicit BFS Levels in $O(1)$ Space):**
  - Instead of committing to ONE landing spot, track the **entire interval** reachable with `jumps` jumps (`currEnd`), and while scanning up to `currEnd`, track the **farthest index** reachable with `jumps + 1` jumps (`farthest = max(farthest, i + nums[i])`).
  - Whenever `i == currEnd` (and `i < n - 1`), we've inspected every launchpad of the current jump level → commit 1 jump (`jumps++`) and advance the horizon (`currEnd = farthest`)!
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
            jumps++;
            currEnd = farthest;
            if (currEnd >= nums.length - 1) break; // EARLY_EXIT
        }
    }

    // Stage 5: Return
    return jumps;
}
```

### Stage 6: Dry Run (Assumption-Breaker Case: `nums = [2, 3, 1, 1, 4]`)
| `i` | `nums[i]` | `farthest` | `i == currEnd`? | `jumps` | `currEnd` |
|---:|---:|---:|---|---:|---:|
| `0` | `2` | `2` | Yes (`0 == 0`) | `1` | `2` |
| `1` | `3` | `4` | No (`1 < 2`) | `1` | `2` |
| `2` | `1` | `4` | Yes (`2 == 2`) | `2` | `4 >= 4` → `EARLY_EXIT`! |
* Output `2`! Actual Time = $O(N)$, Space = $O(1)$ → **SOLVED**.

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
