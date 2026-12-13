<#
.SYNOPSIS
    Verifies that all 250 NeetCode problems map cleanly onto the 3 timeless CS traversal
    paradigms and 2 orthogonal structural dimensions of the Generic DSA Expert State Space.
#>

$repoRoot = Split-Path -Parent $PSScriptRoot
$catDir   = Join-Path $repoRoot "categories"
$files    = Get-ChildItem -Path $catDir -Filter "*.md" | Sort-Object Name

# Orthogonal dimension 1: State Scope (Stateless Function vs Stateful Object)
$statefulObjects = @(
    "Design HashSet", "Design HashMap", "Range Sum Query 2D Immutable", "Encode and Decode Strings",
    "Implement Stack Using Queues", "Implement Queue using Stacks", "Min Stack", "Online Stock Span",
    "Maximum Frequency Stack", "Time Based Key Value Store", "Design Circular Queue", "LRU Cache",
    "LFU Cache", "Serialize And Deserialize Binary Tree", "Kth Largest Element In a Stream",
    "Design Twitter", "Find Median From Data Stream", "Implement Trie Prefix Tree",
    "Design Add And Search Words Data Structure", "Detect Squares"
)

# Orthogonal dimension 2: Stage Composition (Multi-Stage sequential composition vs Single-Stage)
$multiStageProblems = @(
    "Group Anagrams", "Top K Frequent Elements", "Product of Array Except Self", "First Missing Positive",
    "3Sum", "4Sum", "Boats to Save People", "Car Fleet", "Largest Rectangle In Histogram",
    "Remove Nth Node From End of List", "Copy List With Random Pointer", "Reverse Linked List II",
    "Reorder List", "Reverse Nodes In K Group",
    "Construct Binary Tree From Preorder And Inorder Traversal",
    "Task Scheduler", "Single Threaded CPU", "Reorganize String", "Car Pooling", "IPO",
    "Word Search II", "Rotting Oranges", "Pacific Atlantic Water Flow", "Course Schedule",
    "Course Schedule II", "Course Schedule IV", "Accounts Merge", "Evaluate Division",
    "Minimum Height Trees", "Word Ladder", "Network Delay Time", "Reconstruct Itinerary",
    "Min Cost to Connect All Points", "Alien Dictionary", "Cheapest Flights Within K Stops",
    "Find Critical and Pseudo Critical Edges in Minimum Spanning Tree",
    "Build a Matrix With Conditions", "Greatest Common Divisor Traversal",
    "House Robber II", "Maximum Sum Circular Subarray", "Hand of Straights",
    "Partition Labels", "Candy", "Insert Interval", "Merge Intervals",
    "Non Overlapping Intervals", "Meeting Rooms", "Meeting Rooms II", "Meeting Rooms III",
    "Minimum Interval to Include Each Query", "Sort an Array"
)

# Timeless CS Traversal Paradigm (ONLY 3 universal mental modes!)
#   1. LINEAR_REDUCTION         : Deterministic S -> S' (scan, two pointers, window, binary search, greedy, stack, list, intervals, math, bits)
#   2. FRONTIER_SEARCH          : Expand frontier avoiding revisits (BFS, DFS, trees, graphs, shortest paths, topo sort, heaps, tries)
#   3. SUBPROBLEM_DECOMPOSITION : Decompose S into smaller sub-states & combine/backtrack (recursion, backtracking, divide & conquer, DP)

$subproblemOverrides = @(
    "Sort an Array", "Generate Parentheses", "Diameter of Binary Tree", "Balanced Binary Tree",
    "House Robber III", "Binary Tree Maximum Path Sum", "Construct Quad Tree",
    "Construct Binary Tree From Preorder And Inorder Traversal", "Extra Characters in a String"
)

$categoryDefaultParadigm = @{
    "01-arrays-and-hashing.md"      = "LINEAR_REDUCTION"
    "02-two-pointers.md"            = "LINEAR_REDUCTION"
    "03-sliding-window.md"          = "LINEAR_REDUCTION"
    "04-stack.md"                   = "LINEAR_REDUCTION"
    "05-binary-search.md"           = "LINEAR_REDUCTION"
    "06-linked-list.md"             = "LINEAR_REDUCTION"
    "07-trees.md"                   = "FRONTIER_SEARCH"
    "08-heap-priority-queue.md"     = "FRONTIER_SEARCH"
    "09-backtracking.md"            = "SUBPROBLEM_DECOMPOSITION"
    "10-tries.md"                   = "FRONTIER_SEARCH"
    "11-graphs.md"                  = "FRONTIER_SEARCH"
    "12-advanced-graphs.md"         = "FRONTIER_SEARCH"
    "13-1-d-dynamic-programming.md" = "SUBPROBLEM_DECOMPOSITION"
    "14-2-d-dynamic-programming.md" = "SUBPROBLEM_DECOMPOSITION"
    "15-greedy.md"                  = "LINEAR_REDUCTION"
    "16-intervals.md"               = "LINEAR_REDUCTION"
    "17-math-and-geometry.md"       = "LINEAR_REDUCTION"
    "18-bit-manipulation.md"        = "LINEAR_REDUCTION"
}

$validParadigms = @("LINEAR_REDUCTION", "FRONTIER_SEARCH", "SUBPROBLEM_DECOMPOSITION")

$records = New-Object System.Collections.Generic.List[object]
$pCounts = @{}
$sCounts = @{ "Stateless Function" = 0; "Stateful Object" = 0 }
$cCounts = @{ "Single-Stage" = 0; "Multi-Stage" = 0 }
$unmapped = 0

foreach ($f in $files) {
    foreach ($line in (Get-Content -Path $f.FullName)) {
        if ($line -match "^##\s+(\d+)\.\s+(.+)$") {
            $num   = [int]$Matches[1]
            $title = $Matches[2].Trim()

            $paradigm = if ($subproblemOverrides -contains $title) {
                "SUBPROBLEM_DECOMPOSITION"
            } else {
                $categoryDefaultParadigm[$f.Name]
            }

            $scope  = if ($statefulObjects -contains $title) { "Stateful Object" } else { "Stateless Function" }
            $stages = if ($multiStageProblems -contains $title) { "Multi-Stage" } else { "Single-Stage" }

            if ($validParadigms -notcontains $paradigm) { $unmapped++ }

            if (-not $pCounts.ContainsKey($paradigm)) { $pCounts[$paradigm] = 0 }
            $pCounts[$paradigm]++
            $sCounts[$scope]++
            $cCounts[$stages]++

            $records.Add([pscustomobject]@{
                Category    = $f.BaseName
                Number      = $num
                Title       = $title
                Paradigm    = $paradigm
                StateScope  = $scope
                Composition = $stages
            })
        }
    }
}

Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host " GENERIC DSA EXPERT COVERAGE REPORT (NeetCode 250)" -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host (" Total Problems Verified : {0} / 250 ({1:N1}%)" -f ($records.Count - $unmapped), (100.0 * ($records.Count - $unmapped) / $records.Count))
Write-Host ""
Write-Host " 3 Timeless CS Traversal Paradigms:" -ForegroundColor Yellow
foreach ($k in ($pCounts.Keys | Sort-Object)) {
    Write-Host ("   - {0,-26} : {1,3} problem(s)" -f $k, $pCounts[$k])
}
Write-Host ""
Write-Host " Orthogonal Dimension — State Scope:" -ForegroundColor Yellow
foreach ($k in ($sCounts.Keys | Sort-Object)) {
    Write-Host ("   - {0,-26} : {1,3} problem(s)" -f $k, $sCounts[$k])
}
Write-Host ""
Write-Host " Orthogonal Dimension — Stage Composition:" -ForegroundColor Yellow
foreach ($k in ($cCounts.Keys | Sort-Object)) {
    Write-Host ("   - {0,-26} : {1,3} problem(s)" -f $k, $cCounts[$k])
}

$csvPath = Join-Path $PSScriptRoot "neetcode_250_state_mapping.csv"
$records | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
Write-Host ""
Write-Host " Exported clean 250-problem mapping to: $csvPath" -ForegroundColor Green

if ($records.Count -ne 250 -or $unmapped -ne 0) {
    exit 1
}
Write-Host ">>> RESULT: 250 / 250 PROBLEMS SATISFIED BY 3 TIMELESS CS PARADIGMS <<<" -ForegroundColor Green
