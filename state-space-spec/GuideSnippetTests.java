import java.util.*;

/**
 * Layer-B Semantic Verification Suite for state-space-spec/
 *
 * Quint (Layer A) verifies abstract control-flow & scenario equivalence.
 * This Java suite (Layer B) compiles and executes the ACTUAL algorithmic rules
 * & walkthroughs written in stages/01..06 and WALKTHROUGHS.md against exact
 * assumption-breaker counterexamples so prose/formula bugs cannot slip through!
 *
 * Run with:
 *   javac state-space-spec/GuideSnippetTests.java
 *   java -cp state-space-spec GuideSnippetTests
 */
public class GuideSnippetTests {

    private static int passed = 0;
    private static int failed = 0;

    private static void assertEquals(String testName, Object expected, Object actual) {
        if (Objects.equals(expected, actual)) {
            System.out.println("  [PASS] " + testName + " => " + actual);
            passed++;
        } else {
            System.out.println("  [FAIL] " + testName + ": expected=" + expected + ", actual=" + actual);
            failed++;
        }
    }

    // 1. Horizon Greedy with Unreachable Guard (Stage 4 A.6 & Walkthrough 2 — Jump Game II)
    static int jumpGameII(int[] nums) {
        if (nums == null || nums.length <= 1) return 0;
        int jumps = 0, currEnd = 0, farthest = 0;
        for (int i = 0; i < nums.length - 1; i++) {
            farthest = Math.max(farthest, i + nums[i]);
            if (i == currEnd) {
                if (farthest <= currEnd) return -1; // stuck / unreachable!
                jumps++;
                currEnd = farthest;
                if (currEnd >= nums.length - 1) break;
            }
        }
        return jumps;
    }

    // 1b. Binary Search First-True & Last-True with Non-Existence Verification (Stage 4 A.2)
    static int firstTrue(int lo, int hi, java.util.function.IntPredicate feasible) {
        while (lo < hi) {
            int mid = lo + (hi - lo) / 2;
            if (feasible.test(mid)) hi = mid; else lo = mid + 1;
        }
        return feasible.test(lo) ? lo : -1; // MUST verify feasible(lo) when existence isn't guaranteed!
    }

    static int lastTrue(int lo, int hi, java.util.function.IntPredicate feasible) {
        int ans = -1;
        while (lo <= hi) {
            int mid = lo + (hi - lo) / 2;
            if (feasible.test(mid)) { ans = mid; lo = mid + 1; } else hi = mid - 1;
        }
        return ans;
    }

    // 1c. Course Schedule II — Kahn's Topological BFS (Walkthrough 4)
    static int[] courseScheduleII(int numCourses, int[][] prerequisites) {
        if (numCourses <= 0) return new int[0];
        List<List<Integer>> adj = new ArrayList<>();
        int[] indegree = new int[numCourses];
        for (int i = 0; i < numCourses; i++) adj.add(new ArrayList<>());
        for (int[] p : prerequisites) {
            adj.get(p[1]).add(p[0]);
            indegree[p[0]]++;
        }
        Queue<Integer> q = new ArrayDeque<>();
        for (int i = 0; i < numCourses; i++) if (indegree[i] == 0) q.offer(i);
        int[] order = new int[numCourses];
        int taken = 0;
        while (!q.isEmpty()) {
            int u = q.poll();
            order[taken++] = u;
            for (int v : adj.get(u)) if (--indegree[v] == 0) q.offer(v);
        }
        return taken == numCourses ? order : new int[0];
    }

    // 2. Prefix Sum + Count Map (Stage 1.1c Rule 2 & Stage 4 A.6 — Subarray Sum Equals K)
    static int subarraySum(int[] nums, int k) {
        if (nums == null || nums.length == 0) return 0;
        Map<Integer, Integer> freq = new HashMap<>();
        freq.put(0, 1);
        int prefixSum = 0, count = 0;
        for (int num : nums) {
            prefixSum += num;
            count += freq.getOrDefault(prefixSum - k, 0);
            freq.merge(prefixSum, 1, Integer::sum);
        }
        return count;
    }

    // 3. Stateful Evicting Cache with Operation-Specific Guards + DLL (Stages 2 & 4 — LRU Cache)
    static class LRUCache {
        static class Node {
            int key, val;
            Node prev, next;
            Node(int k, int v) { key = k; val = v; }
        }
        private final int cap;
        private final Map<Integer, Node> map = new HashMap<>();
        private final Node head = new Node(0, 0), tail = new Node(0, 0);

        LRUCache(int capacity) {
            this.cap = Math.max(0, capacity);
            head.next = tail;
            tail.prev = head;
        }
        private void remove(Node x) { x.prev.next = x.next; x.next.prev = x.prev; }
        private void insertAfter(Node a, Node x) {
            x.next = a.next; x.prev = a;
            a.next.prev = x; a.next = x;
        }
        int get(int key) {
            if (!map.containsKey(key)) return -1; // Read op: missing key -> BOUNDARY_EXIT
            Node x = map.get(key);
            remove(x);
            insertAfter(head, x);
            return x.val;
        }
        void put(int key, int value) {
            if (cap == 0) return; // Write op: only capacity==0 is BOUNDARY_EXIT
            if (map.containsKey(key)) {
                Node x = map.get(key);
                x.val = value;
                remove(x);
                insertAfter(head, x);
            } else {
                if (map.size() == cap) { // Full evicting cache -> evict LRU, NOT early exit!
                    Node lru = tail.prev;
                    remove(lru);
                    map.remove(lru.key);
                }
                Node x = new Node(key, value);
                insertAfter(head, x);
                map.put(key, x);
            }
        }
    }

    // 4. Dijkstra with Bound-Safe long INF (Stages 3, 4, 5)
    static long dijkstraSingleTarget(int n, int[][] edges, int src, int dst) {
        List<List<int[]>> adj = new ArrayList<>();
        for (int i = 0; i <= n; i++) adj.add(new ArrayList<>());
        for (int[] e : edges) adj.get(e[0]).add(new int[]{e[1], e[2]});

        final long INF = Long.MAX_VALUE / 4; // safely > any 32-bit path cost!
        long[] dist = new long[n + 1];
        Arrays.fill(dist, INF);
        dist[src] = 0;

        PriorityQueue<long[]> pq = new PriorityQueue<>((a, b) -> Long.compare(a[0], b[0]));
        pq.offer(new long[]{0L, src});

        while (!pq.isEmpty()) {
            long[] cur = pq.poll();
            long d = cur[0];
            int u = (int) cur[1];
            if (d > dist[u]) continue;
            if (u == dst) return d;
            for (int[] edge : adj.get(u)) {
                int v = edge[0], w = edge[1];
                if (d + w < dist[v]) {
                    dist[v] = d + w;
                    pq.offer(new long[]{dist[v], v});
                }
            }
        }
        return dist[dst] >= INF ? -1 : dist[dst];
    }

    // 5. Shortest Sliding Window — Pattern B: Shrink WHILE VALID (Stage 4 A.1 — Minimum Window Substring)
    static String minWindow(String s, String t) {
        if (s == null || t == null || t.isEmpty() || t.length() > s.length()) return "";
        int[] need = new int[128];
        int required = 0;
        for (int i = 0; i < t.length(); i++) {
            if (need[t.charAt(i)]++ == 0) required++;
        }
        int[] win = new int[128];
        int formed = 0, l = 0, bestLen = Integer.MAX_VALUE, bestStart = 0;
        for (int r = 0; r < s.length(); r++) {
            char c = s.charAt(r);
            if (++win[c] == need[c]) formed++;
            while (formed == required) {
                if (r - l + 1 < bestLen) {
                    bestLen = r - l + 1;
                    bestStart = l;
                }
                char leftCh = s.charAt(l++);
                if (win[leftCh]-- == need[leftCh]) formed--;
            }
        }
        return bestLen == Integer.MAX_VALUE ? "" : s.substring(bestStart, bestStart + bestLen);
    }

    // 6a. Two-Sequence 2D DP — LCS (Stage 4 C.3: match = 1 + dp[i-1][j-1])
    static int lcs(String s1, String s2) {
        int m = s1.length(), n = s2.length();
        int[][] dp = new int[m + 1][n + 1];
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (s1.charAt(i - 1) == s2.charAt(j - 1)) dp[i][j] = 1 + dp[i - 1][j - 1];
                else dp[i][j] = Math.max(dp[i - 1][j], dp[i][j - 1]);
            }
        }
        return dp[m][n];
    }

    // 6b. Two-Sequence 2D DP — Edit Distance (Stage 4 C.3: match = 0 + dp[i-1][j-1]!)
    static int editDistance(String s1, String s2) {
        int m = s1.length(), n = s2.length();
        int[][] dp = new int[m + 1][n + 1];
        for (int i = 0; i <= m; i++) dp[i][0] = i;
        for (int j = 0; j <= n; j++) dp[0][j] = j;
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (s1.charAt(i - 1) == s2.charAt(j - 1)) {
                    dp[i][j] = dp[i - 1][j - 1]; // matching costs 0, NOT 1!
                } else {
                    dp[i][j] = 1 + Math.min(dp[i - 1][j], Math.min(dp[i][j - 1], dp[i - 1][j - 1]));
                }
            }
        }
        return dp[m][n];
    }

    public static void main(String[] args) {
        System.out.println("=== LAYER-B EXECUTABLE SEMANTIC VERIFICATION ===");

        // Test 1: Jump Game II — reachable AND unreachable ([0,1], [1,0,2]) cases!
        assertEquals("JumpGameII([2,3,1,1,4])", 2, jumpGameII(new int[]{2, 3, 1, 1, 4}));
        assertEquals("JumpGameII([0])", 0, jumpGameII(new int[]{0}));
        assertEquals("JumpGameII([0,1]) unreachable", -1, jumpGameII(new int[]{0, 1}));
        assertEquals("JumpGameII([1,0,2]) unreachable", -1, jumpGameII(new int[]{1, 0, 2}));

        // Test 1b: Binary Search First-True & Last-True when NO value is feasible on [1, 3]!
        assertEquals("FirstTrue([1,3], none feasible)", -1, firstTrue(1, 3, x -> false));
        assertEquals("FirstTrue([1,3], x >= 2)", 2, firstTrue(1, 3, x -> x >= 2));
        assertEquals("LastTrue([1,3], none feasible)", -1, lastTrue(1, 3, x -> false));
        assertEquals("LastTrue([1,3], x <= 2)", 2, lastTrue(1, 3, x -> x <= 2));

        // Test 1c: Course Schedule II — DAG diamond & cycle!
        assertEquals("CourseScheduleII DAG diamond", "[0, 1, 2, 3]",
            Arrays.toString(courseScheduleII(4, new int[][]{{1, 0}, {2, 0}, {3, 1}, {3, 2}})));
        assertEquals("CourseScheduleII cycle", "[]",
            Arrays.toString(courseScheduleII(2, new int[][]{{1, 0}, {0, 1}})));

        // Test 2: Subarray Sum Equals K — repeated prefix sum assumption-breaker
        assertEquals("SubarraySum([0,0], k=0)", 3, subarraySum(new int[]{0, 0}, 0));
        assertEquals("SubarraySum([1,-1,0], k=0)", 3, subarraySum(new int[]{1, -1, 0}, 0));

        // Test 3: LRU Cache — put on full cache evicts & inserts (no early exit)
        LRUCache lru = new LRUCache(2);
        assertEquals("LRU get missing", -1, lru.get(99));
        lru.put(1, 10);
        lru.put(2, 20);
        assertEquals("LRU get(1) promotes 1", 10, lru.get(1));
        lru.put(3, 30); // full cache -> must evict key 2 and insert 3!
        assertEquals("LRU key 2 evicted", -1, lru.get(2));
        assertEquals("LRU key 3 inserted", 30, lru.get(3));
        lru.put(1, 11); // update existing key without evicting 3!
        assertEquals("LRU key 1 updated", 11, lru.get(1));
        assertEquals("LRU key 3 preserved", 30, lru.get(3));

        // Test 4: Dijkstra — real path costing EXACTLY 1_000_000_000 (and 2_000_000_000L!)
        assertEquals("Dijkstra exact 1e9 path", 1_000_000_000L,
            dijkstraSingleTarget(2, new int[][]{{1, 2, 1_000_000_000}}, 1, 2));
        assertEquals("Dijkstra 2e9 two-hop path", 2_000_000_000L,
            dijkstraSingleTarget(3, new int[][]{{1, 2, 1_000_000_000}, {2, 3, 1_000_000_000}}, 1, 3));

        // Test 5: Shortest Sliding Window — exact-fit s="AB", t="AB"
        assertEquals("MinWindow(AB, AB)", "AB", minWindow("AB", "AB"));
        assertEquals("MinWindow(ADOBECODEBANC, ABC)", "BANC", minWindow("ADOBECODEBANC", "ABC"));

        // Test 6: Edit Distance vs LCS on identical strings ("a" -> "a")
        assertEquals("EditDistance(a, a)", 0, editDistance("a", "a"));
        assertEquals("EditDistance(horse, ros)", 3, editDistance("horse", "ros"));
        assertEquals("LCS(a, a)", 1, lcs("a", "a"));
        assertEquals("LCS(abcde, ace)", 3, lcs("abcde", "ace"));

        System.out.println("================================================");
        System.out.println("RESULTS: " + passed + " passed, " + failed + " failed");
        if (failed > 0) System.exit(1);
    }
}
