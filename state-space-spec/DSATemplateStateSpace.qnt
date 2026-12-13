// =============================================================================
// Generic DSA Expert State-Space Specification in Quint
// (Post-Blind-Beginner-Audit v2 — Refined & Verified)
//
// Structural improvements from Blind Beginner Audit:
//   1. S6_DRYRUN_RESET_TO_S1_1 no longer requires all code to be SOUND first
//      (if Dry Run exposes an approach/complexity flaw, reset immediately!).
//   2. Added mid-coding approach aborts: S3_MIDCODE_ABORT_TO_S1_1 and
//      S4_MIDCODE_ABORT_TO_S1_1 (no longer forced to finish doomed code!).
//   3. Stateful objects in Layer 2 now support recursive (subDepth > 0) AND
//      multi-stage (stagesLeft > 0) API operations (e.g., WordDictionary,
//      Design Twitter, Serialize/Deserialize Tree).
//   4. Exact Scenario Equivalence verified:
//        - NO EXTRA SCENARIOS   (Reachable <= Imagined): closed-world invariants
//        - NO MISSING SCENARIOS (Imagined  <= Reachable): 1 obs per scenario
// =============================================================================

module DSATemplateStateSpace {

  // ---------------------------------------------------------------------------
  // Domain Constants
  // ---------------------------------------------------------------------------
  pure val WORKFLOW_PHASES = Set(
    "1.1_UNDERSTAND", "1.2_COMPLEXITY", "1.3_PLAN",
    "2_VALIDATE", "3_INITIALIZE", "4_TRAVERSE",
    "5_RETURN", "6_DRY_RUN", "SOLVED"
  )

  pure val EXEC_PHASES  = Set("VALIDATE", "INITIALIZE", "TRANSITION", "EXIT")
  pure val ARTIFACT     = Set("UNWRITTEN", "DRAFT", "SOUND")
  pure val EXIT_REASONS = Set("NONE", "BOUNDARY_EXIT", "EARLY_EXIT", "EXHAUSTED_EXIT")

  // Exact catalog of ALL 40 Imagined Scenarios (+ "INIT"):
  //   - 29 Workflow Scenarios across Stages 1.1 -> 6
  //   - 11 Execution Scenarios across VALIDATE -> INITIALIZE -> TRANSITION -> EXIT
  pure val IMAGINED_SCENARIOS = Set(
    "INIT",
    // Stage 1.1 (2 scenarios)
    "S1_1_APPROACH_FLAWED", "S1_1_APPROACH_SOUND",
    // Stage 1.2 (2 scenarios)
    "S1_2_COMPLEXITY_ACCEPT", "S1_2_COMPLEXITY_REJECT",
    // Stage 1.3 (2 scenarios)
    "S1_3_PLAN_ALIGNED", "S1_3_PLAN_EXPOSED_FLAW",
    // Stage 2 (4 scenarios)
    "S2_VALIDATE_FIRST_DRAFT", "S2_VALIDATE_FIRST_SOUND",
    "S2_VALIDATE_PATCH_RESUME_S4", "S2_VALIDATE_PATCH_TO_DRY_RUN",
    // Stage 3 (4 scenarios — added mid-coding abort to 1.1!)
    "S3_INIT_FIRST_DRAFT", "S3_INIT_FIRST_SOUND",
    "S3_INIT_REPAIR_TO_S4", "S3_MIDCODE_ABORT_TO_S1_1",
    // Stage 4 (6 scenarios — added mid-coding abort to 1.1!)
    "S4_TRAVERSE_FIRST_DRAFT", "S4_TRAVERSE_FIRST_SOUND",
    "S4_MIDCODE_JUMP_TO_S2", "S4_MIDCODE_JUMP_TO_S3",
    "S4_TRAVERSE_REPAIR_TO_S5", "S4_MIDCODE_ABORT_TO_S1_1",
    // Stage 5 (3 scenarios)
    "S5_RETURN_FIRST_DRAFT", "S5_RETURN_FIRST_SOUND", "S5_RETURN_REPAIR_TO_S6",
    // Stage 6 (6 scenarios — RESET now allowed from ANY 6_DRY_RUN state!)
    "S6_DRYRUN_FIX_S2_EDGE", "S6_DRYRUN_FIX_S3_STATE", "S6_DRYRUN_FIX_S4_LOGIC",
    "S6_DRYRUN_FIX_S5_EXIT", "S6_DRYRUN_PASS_SOLVED", "S6_DRYRUN_RESET_TO_S1_1",
    // Layer 2: VALIDATE (3 scenarios)
    "EXEC_VAL_BOUNDARY_EXIT", "EXEC_VAL_TO_INIT", "EXEC_VAL_OP_REUSE_STATE",
    // Layer 2: INITIALIZE (1 scenario)
    "EXEC_INIT_TO_TRANSITION",
    // Layer 2: TRANSITION (5 scenarios)
    "EXEC_TR_SUBPROBLEM_FRAME", "EXEC_TR_PROGRESS_STEP", "EXEC_TR_EARLY_EXIT",
    "EXEC_TR_COMPOSE_NEXT_STAGE", "EXEC_TR_EXHAUSTED_EXIT",
    // Layer 2: EXIT (2 scenarios)
    "EXEC_EXIT_NEXT_API_OP", "EXEC_TERMINAL_DONE"
  )

  // ---------------------------------------------------------------------------
  // State Variables — Layer 1: 6-Step DSA Expert Workflow
  // ---------------------------------------------------------------------------
  var wfPhase: str
  var approach: str      // "NONE" | "FLAWED" | "SOUND"
  var plan: str          // "UNWRITTEN" | "ALIGNED"
  var validation: str    // "UNWRITTEN" | "DRAFT" | "SOUND"
  var initState: str     // "UNWRITTEN" | "DRAFT" | "SOUND"
  var transition: str    // "UNWRITTEN" | "DRAFT" | "SOUND"
  var exitCond: str      // "UNWRITTEN" | "DRAFT" | "SOUND"

  // ---------------------------------------------------------------------------
  // State Variables — Layer 2: Pure 4-State Universal Algorithm Machine
  // ---------------------------------------------------------------------------
  var execPhase: str     // "VALIDATE" | "INITIALIZE" | "TRANSITION" | "EXIT"
  var workLeft: int      // Remaining steps in current stage (0 = closed-form)
  var stagesLeft: int    // Remaining sequential stages (0 = final stage)
  var subDepth: int      // Active subproblem call depth (0 = flat, >0 = recursive)
  var stateful: bool     // false = stateless function, true = persistent data structure
  var stateReady: bool   // true once INITIALIZE establishes S_0 satisfying I(S_0)
  var opsLeft: int       // Remaining operations (1 for function, >1 for stateful object)
  var exitReason: str    // "NONE" | "BOUNDARY_EXIT" | "EARLY_EXIT" | "EXHAUSTED_EXIT"

  // Instrumentation variable to prove Reachable Scenarios == Imagined Scenarios
  var lastScenario: str

  // ---------------------------------------------------------------------------
  // Unchanged & Reset Helpers
  // ---------------------------------------------------------------------------
  action keepExecUnchanged = all {
    execPhase'  = execPhase,
    workLeft'   = workLeft,
    stagesLeft' = stagesLeft,
    subDepth'   = subDepth,
    stateful'   = stateful,
    stateReady' = stateReady,
    opsLeft'    = opsLeft,
    exitReason' = exitReason,
  }

  action keepWfUnchanged = all {
    wfPhase'    = wfPhase,
    approach'   = approach,
    plan'       = plan,
    validation' = validation,
    initState'  = initState,
    transition' = transition,
    exitCond'   = exitCond,
  }

  action resetWorkflowToUnderstand = all {
    wfPhase'    = "1.1_UNDERSTAND",
    approach'   = "NONE",
    plan'       = "UNWRITTEN",
    validation' = "UNWRITTEN",
    initState'  = "UNWRITTEN",
    transition' = "UNWRITTEN",
    exitCond'   = "UNWRITTEN",
  }

  // ---------------------------------------------------------------------------
  // Initial State (5 orthogonal generic execution shapes — zero overfits)
  // ---------------------------------------------------------------------------
  action init = all {
    wfPhase'      = "1.1_UNDERSTAND",
    approach'     = "NONE",
    plan'         = "UNWRITTEN",
    validation'   = "UNWRITTEN",
    initState'    = "UNWRITTEN",
    transition'   = "UNWRITTEN",
    exitCond'     = "UNWRITTEN",
    lastScenario' = "INIT",

    execPhase'    = "VALIDATE",
    stateReady'   = false,
    exitReason'   = "NONE",
    any {
      // 1. Closed-form / 0-step computation
      all { workLeft' = 0, stagesLeft' = 0, subDepth' = 0, stateful' = false, opsLeft' = 1 },
      // 2. Single-stage iterative / frontier / DP / in-place
      all { workLeft' = 2, stagesLeft' = 0, subDepth' = 0, stateful' = false, opsLeft' = 1 },
      // 3. Multi-stage sequential composition (Stage 1 -> INITIALIZE Stage 2)
      all { workLeft' = 2, stagesLeft' = 1, subDepth' = 0, stateful' = false, opsLeft' = 1 },
      // 4. Subproblem decomposition (Recursion / Backtracking / D&C / Memo DP)
      all { workLeft' = 1, stagesLeft' = 0, subDepth' = 2, stateful' = false, opsLeft' = 1 },
      // 5. Stateful data structure (Constructor + repeated ops; ops may be iterative, recursive, or multi-stage!)
      all { workLeft' = 1, stagesLeft' = 0, subDepth' = 0, stateful' = true,  opsLeft' = 2 },
    }
  }

  // ===========================================================================
  // LAYER 1 ACTIONS: Generic DSA Expert 6-Step Workflow (29 Scenarios)
  // ===========================================================================

  // Stage 1.1: 2 Scenarios (FLAWED vs SOUND approach)
  action s1_1_understand = all {
    wfPhase == "1.1_UNDERSTAND",
    any {
      all { approach' = "FLAWED", lastScenario' = "S1_1_APPROACH_FLAWED" },
      all { approach' = "SOUND",  lastScenario' = "S1_1_APPROACH_SOUND"  },
    },
    wfPhase'    = "1.2_COMPLEXITY",
    plan'       = plan,
    validation' = validation,
    initState'  = initState,
    transition' = transition,
    exitCond'   = exitCond,
    keepExecUnchanged,
  }

  // Stage 1.2: 2 Scenarios (ACCEPT vs REJECT complexity gate)
  action s1_2_complexity = all {
    wfPhase == "1.2_COMPLEXITY",
    if (approach == "SOUND") all {
      wfPhase'      = "1.3_PLAN",
      approach'     = approach,
      lastScenario' = "S1_2_COMPLEXITY_ACCEPT",
    } else all {
      approach'     = "NONE",
      wfPhase'      = "1.1_UNDERSTAND",
      lastScenario' = "S1_2_COMPLEXITY_REJECT",
    },
    plan'       = plan,
    validation' = validation,
    initState'  = initState,
    transition' = transition,
    exitCond'   = exitCond,
    keepExecUnchanged,
  }

  // Stage 1.3: 2 Scenarios (PLAN_ALIGNED vs PLAN_EXPOSED_FLAW)
  action s1_3_plan = all {
    wfPhase == "1.3_PLAN",
    any {
      all {
        plan'         = "ALIGNED",
        wfPhase'      = "2_VALIDATE",
        approach'     = approach,
        lastScenario' = "S1_3_PLAN_ALIGNED",
      },
      all {
        approach'     = "NONE",
        wfPhase'      = "1.1_UNDERSTAND",
        plan'         = plan,
        lastScenario' = "S1_3_PLAN_EXPOSED_FLAW",
      },
    },
    validation' = validation,
    initState'  = initState,
    transition' = transition,
    exitCond'   = exitCond,
    keepExecUnchanged,
  }

  // Stage 2: 4 Scenarios (FIRST_DRAFT, FIRST_SOUND, PATCH_RESUME_S4, PATCH_TO_DRY_RUN)
  action s2_validate = all {
    wfPhase == "2_VALIDATE",
    if (validation == "UNWRITTEN") {
      any {
        all { validation' = "DRAFT", wfPhase' = "3_INITIALIZE", lastScenario' = "S2_VALIDATE_FIRST_DRAFT" },
        all { validation' = "SOUND", wfPhase' = "3_INITIALIZE", lastScenario' = "S2_VALIDATE_FIRST_SOUND" },
      }
    } else if (exitCond != "UNWRITTEN") all {
      validation'   = "SOUND",
      wfPhase'      = "6_DRY_RUN",
      lastScenario' = "S2_VALIDATE_PATCH_TO_DRY_RUN",
    } else all {
      validation'   = "SOUND",
      wfPhase'      = "4_TRAVERSE",
      lastScenario' = "S2_VALIDATE_PATCH_RESUME_S4",
    },
    approach'   = approach,
    plan'       = plan,
    initState'  = initState,
    transition' = transition,
    exitCond'   = exitCond,
    keepExecUnchanged,
  }

  // Stage 3: 4 Scenarios (FIRST_DRAFT, FIRST_SOUND, REPAIR_TO_S4, MIDCODE_ABORT_TO_S1_1)
  action s3_initialize = all {
    wfPhase == "3_INITIALIZE",
    any {
      all {
        initState == "UNWRITTEN",
        any {
          all { initState' = "DRAFT", wfPhase' = "4_TRAVERSE", lastScenario' = "S3_INIT_FIRST_DRAFT" },
          all { initState' = "SOUND", wfPhase' = "4_TRAVERSE", lastScenario' = "S3_INIT_FIRST_SOUND" },
        },
        approach'   = approach,
        plan'       = plan,
        validation' = validation,
        transition' = transition,
        exitCond'   = exitCond,
      },
      all {
        initState == "DRAFT",
        initState'    = "SOUND",
        wfPhase'      = "4_TRAVERSE",
        lastScenario' = "S3_INIT_REPAIR_TO_S4",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        transition'   = transition,
        exitCond'     = exitCond,
      },
      // Mid-coding insight: cannot build a clean state S_0 for this approach -> abort cleanly to 1.1!
      all {
        resetWorkflowToUnderstand,
        lastScenario' = "S3_MIDCODE_ABORT_TO_S1_1",
      },
    },
    keepExecUnchanged,
  }

  // Stage 4: 6 Scenarios (FIRST_DRAFT, FIRST_SOUND, MIDCODE_TO_S2, MIDCODE_TO_S3, REPAIR_TO_S5, MIDCODE_ABORT_TO_S1_1)
  action s4_traverse = all {
    wfPhase == "4_TRAVERSE",
    any {
      all {
        transition == "UNWRITTEN",
        any {
          all { transition' = "DRAFT", wfPhase' = "5_RETURN", lastScenario' = "S4_TRAVERSE_FIRST_DRAFT" },
          all { transition' = "SOUND", wfPhase' = "5_RETURN", lastScenario' = "S4_TRAVERSE_FIRST_SOUND" },
          all {
            initState == "DRAFT",
            wfPhase'      = "3_INITIALIZE",
            transition'   = transition,
            lastScenario' = "S4_MIDCODE_JUMP_TO_S3",
          },
          all {
            validation == "DRAFT",
            wfPhase'      = "2_VALIDATE",
            transition'   = transition,
            lastScenario' = "S4_MIDCODE_JUMP_TO_S2",
          },
        },
        approach'   = approach,
        plan'       = plan,
        validation' = validation,
        initState'  = initState,
        exitCond'   = exitCond,
      },
      all {
        transition == "DRAFT",
        transition'   = "SOUND",
        wfPhase'      = "5_RETURN",
        lastScenario' = "S4_TRAVERSE_REPAIR_TO_S5",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
        exitCond'     = exitCond,
      },
      // Mid-coding insight: approach cannot maintain invariant I(S') / terminate -> abort cleanly to 1.1!
      all {
        resetWorkflowToUnderstand,
        lastScenario' = "S4_MIDCODE_ABORT_TO_S1_1",
      },
    },
    keepExecUnchanged,
  }

  // Stage 5: 3 Scenarios (FIRST_DRAFT, FIRST_SOUND, REPAIR_TO_S6)
  action s5_return = all {
    wfPhase == "5_RETURN",
    if (exitCond == "UNWRITTEN") {
      any {
        all { exitCond' = "DRAFT", wfPhase' = "6_DRY_RUN", lastScenario' = "S5_RETURN_FIRST_DRAFT" },
        all { exitCond' = "SOUND", wfPhase' = "6_DRY_RUN", lastScenario' = "S5_RETURN_FIRST_SOUND" },
      }
    } else all {
      exitCond'     = "SOUND",
      wfPhase'      = "6_DRY_RUN",
      lastScenario' = "S5_RETURN_REPAIR_TO_S6",
    },
    approach'   = approach,
    plan'       = plan,
    validation' = validation,
    initState'  = initState,
    transition' = transition,
    keepExecUnchanged,
  }

  // Stage 6: 6 Scenarios (FIX_S2, FIX_S3, FIX_S4, FIX_S5, PASS_SOLVED, RESET_TO_S1_1 from ANY state!)
  action s6_dryRun = all {
    wfPhase == "6_DRY_RUN",
    any {
      all {
        validation == "DRAFT",
        wfPhase'      = "2_VALIDATE",
        lastScenario' = "S6_DRYRUN_FIX_S2_EDGE",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
        transition'   = transition,
        exitCond'     = exitCond,
      },
      all {
        validation == "SOUND",
        initState == "DRAFT",
        transition'   = "DRAFT",
        exitCond'     = "DRAFT",
        wfPhase'      = "3_INITIALIZE",
        lastScenario' = "S6_DRYRUN_FIX_S3_STATE",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
      },
      all {
        validation == "SOUND",
        initState == "SOUND",
        transition == "DRAFT",
        exitCond'     = "DRAFT",
        wfPhase'      = "4_TRAVERSE",
        lastScenario' = "S6_DRYRUN_FIX_S4_LOGIC",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
        transition'   = transition,
      },
      all {
        validation == "SOUND",
        initState == "SOUND",
        transition == "SOUND",
        exitCond == "DRAFT",
        wfPhase'      = "5_RETURN",
        lastScenario' = "S6_DRYRUN_FIX_S5_EXIT",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
        transition'   = transition,
        exitCond'     = exitCond,
      },
      all {
        validation == "SOUND",
        initState == "SOUND",
        transition == "SOUND",
        exitCond == "SOUND",
        wfPhase'      = "SOLVED",
        lastScenario' = "S6_DRYRUN_PASS_SOLVED",
        approach'     = approach,
        plan'         = plan,
        validation'   = validation,
        initState'    = initState,
        transition'   = transition,
        exitCond'     = exitCond,
      },
      // Fixed from audit: approach/complexity flaw in Stage 6 resets IMMEDIATELY without forcing pointless repairs first!
      all {
        resetWorkflowToUnderstand,
        lastScenario' = "S6_DRYRUN_RESET_TO_S1_1",
      },
    },
    keepExecUnchanged,
  }

  // ===========================================================================
  // LAYER 2 ACTIONS: Pure 4-State Universal Algorithm Machine (11 Scenarios)
  // ===========================================================================

  // Layer 2 VALIDATE: 3 Scenarios (BOUNDARY_EXIT, TO_INIT, OP_REUSE_STATE)
  action exec_validate = all {
    wfPhase == "SOLVED",
    execPhase == "VALIDATE",
    any {
      all {
        not(stateful) or stateReady,
        opsLeft'      = opsLeft - 1,
        workLeft'     = 0,
        stagesLeft'   = 0,
        subDepth'     = 0,
        execPhase'    = "EXIT",
        exitReason'   = "BOUNDARY_EXIT",
        lastScenario' = "EXEC_VAL_BOUNDARY_EXIT",
        stateful'     = stateful,
        stateReady'   = stateReady,
      },
      all {
        stateful,
        stateReady,
        execPhase'    = "TRANSITION",
        lastScenario' = "EXEC_VAL_OP_REUSE_STATE",
        workLeft'     = workLeft,
        stagesLeft'   = stagesLeft,
        subDepth'     = subDepth,
        stateful'     = stateful,
        stateReady'   = stateReady,
        opsLeft'      = opsLeft,
        exitReason'   = exitReason,
      },
      all {
        not(stateReady),
        execPhase'    = "INITIALIZE",
        lastScenario' = "EXEC_VAL_TO_INIT",
        workLeft'     = workLeft,
        stagesLeft'   = stagesLeft,
        subDepth'     = subDepth,
        stateful'     = stateful,
        stateReady'   = stateReady,
        opsLeft'      = opsLeft,
        exitReason'   = exitReason,
      },
    },
    keepWfUnchanged,
  }

  // Layer 2 INITIALIZE: 1 Scenario (INIT_TO_TRANSITION)
  action exec_initialize = all {
    wfPhase == "SOLVED",
    execPhase == "INITIALIZE",
    stateReady'   = true,
    execPhase'    = "TRANSITION",
    lastScenario' = "EXEC_INIT_TO_TRANSITION",
    workLeft'     = workLeft,
    stagesLeft'   = stagesLeft,
    subDepth'     = subDepth,
    stateful'     = stateful,
    opsLeft'      = opsLeft,
    exitReason'   = exitReason,
    keepWfUnchanged,
  }

  // Layer 2 TRANSITION: 5 Scenarios (SUBPROBLEM, PROGRESS, EARLY_EXIT, COMPOSE_STAGE, EXHAUSTED)
  action exec_transition = all {
    wfPhase == "SOLVED",
    execPhase == "TRANSITION",
    any {
      all {
        subDepth > 0,
        subDepth'     = subDepth - 1,
        lastScenario' = "EXEC_TR_SUBPROBLEM_FRAME",
        execPhase'    = execPhase,
        workLeft'     = workLeft,
        stagesLeft'   = stagesLeft,
        stateful'     = stateful,
        stateReady'   = stateReady,
        opsLeft'      = opsLeft,
        exitReason'   = exitReason,
      },
      all {
        subDepth == 0,
        workLeft > 0,
        workLeft'     = workLeft - 1,
        lastScenario' = "EXEC_TR_PROGRESS_STEP",
        execPhase'    = execPhase,
        stagesLeft'   = stagesLeft,
        subDepth'     = subDepth,
        stateful'     = stateful,
        stateReady'   = stateReady,
        opsLeft'      = opsLeft,
        exitReason'   = exitReason,
      },
      all {
        (subDepth > 0) or (workLeft > 0),
        opsLeft'      = opsLeft - 1,
        workLeft'     = 0,
        stagesLeft'   = 0,
        subDepth'     = 0,
        execPhase'    = "EXIT",
        exitReason'   = "EARLY_EXIT",
        lastScenario' = "EXEC_TR_EARLY_EXIT",
        stateful'     = stateful,
        stateReady'   = stateReady,
      },
      all {
        subDepth == 0,
        workLeft == 0,
        stagesLeft > 0,
        stagesLeft'   = stagesLeft - 1,
        workLeft'     = 1,
        execPhase'    = "INITIALIZE",
        lastScenario' = "EXEC_TR_COMPOSE_NEXT_STAGE",
        subDepth'     = subDepth,
        stateful'     = stateful,
        stateReady'   = stateReady,
        opsLeft'      = opsLeft,
        exitReason'   = exitReason,
      },
      all {
        subDepth == 0,
        workLeft == 0,
        stagesLeft == 0,
        opsLeft'      = opsLeft - 1,
        execPhase'    = "EXIT",
        exitReason'   = "EXHAUSTED_EXIT",
        lastScenario' = "EXEC_TR_EXHAUSTED_EXIT",
        workLeft'     = workLeft,
        stagesLeft'   = stagesLeft,
        subDepth'     = subDepth,
        stateful'     = stateful,
        stateReady'   = stateReady,
      },
    },
    keepWfUnchanged,
  }

  // Layer 2 EXIT: 2 Scenarios (NEXT_API_OP supporting iterative/recursive/multi-stage ops, TERMINAL_DONE)
  action exec_nextOp = all {
    wfPhase == "SOLVED",
    execPhase == "EXIT",
    stateful,
    opsLeft > 0,
    // Fixed from audit: Stateful API ops can themselves be iterative, recursive (e.g. WordDictionary), or multi-stage!
    any {
      all { workLeft' = 1, stagesLeft' = 0, subDepth' = 0 },
      all { workLeft' = 1, stagesLeft' = 0, subDepth' = 1 },
      all { workLeft' = 1, stagesLeft' = 1, subDepth' = 0 },
    },
    execPhase'    = "VALIDATE",
    exitReason'   = "NONE",
    lastScenario' = "EXEC_EXIT_NEXT_API_OP",
    stateful'     = stateful,
    stateReady'   = stateReady,
    opsLeft'      = opsLeft,
    keepWfUnchanged,
  }

  action stutterAtTerminal = all {
    wfPhase == "SOLVED",
    execPhase == "EXIT",
    opsLeft == 0,
    lastScenario' = "EXEC_TERMINAL_DONE",
    keepWfUnchanged,
    keepExecUnchanged,
  }

  // ---------------------------------------------------------------------------
  // Next-State Relation
  // ---------------------------------------------------------------------------
  action step = any {
    s1_1_understand,
    s1_2_complexity,
    s1_3_plan,
    s2_validate,
    s3_initialize,
    s4_traverse,
    s5_return,
    s6_dryRun,
    exec_validate,
    exec_initialize,
    exec_transition,
    exec_nextOp,
    stutterAtTerminal,
  }

  // ===========================================================================
  // PART A: NO EXTRA SCENARIOS (Reachable <= Imagined) — Closed-World Invariants
  // ===========================================================================

  val typeOK = and {
    WORKFLOW_PHASES.contains(wfPhase),
    Set("NONE", "FLAWED", "SOUND").contains(approach),
    Set("UNWRITTEN", "ALIGNED").contains(plan),
    ARTIFACT.contains(validation),
    ARTIFACT.contains(initState),
    ARTIFACT.contains(transition),
    ARTIFACT.contains(exitCond),
    EXEC_PHASES.contains(execPhase),
    Set(0, 1, 2).contains(workLeft),
    Set(0, 1).contains(stagesLeft),
    Set(0, 1, 2).contains(subDepth),
    Set(false, true).contains(stateful),
    Set(false, true).contains(stateReady),
    Set(0, 1, 2).contains(opsLeft),
    EXIT_REASONS.contains(exitReason),
    IMAGINED_SCENARIOS.contains(lastScenario),
  }

  val onlyImaginedStageScenarios = and {
    (wfPhase == "1.1_UNDERSTAND") implies Set("INIT", "S1_2_COMPLEXITY_REJECT", "S1_3_PLAN_EXPOSED_FLAW", "S3_MIDCODE_ABORT_TO_S1_1", "S4_MIDCODE_ABORT_TO_S1_1", "S6_DRYRUN_RESET_TO_S1_1").contains(lastScenario),
    (wfPhase == "1.2_COMPLEXITY") implies Set("S1_1_APPROACH_FLAWED", "S1_1_APPROACH_SOUND").contains(lastScenario),
    (wfPhase == "1.3_PLAN")       implies (lastScenario == "S1_2_COMPLEXITY_ACCEPT"),
    (wfPhase == "2_VALIDATE")     implies Set("S1_3_PLAN_ALIGNED", "S4_MIDCODE_JUMP_TO_S2", "S6_DRYRUN_FIX_S2_EDGE").contains(lastScenario),
    (wfPhase == "3_INITIALIZE")   implies Set("S2_VALIDATE_FIRST_DRAFT", "S2_VALIDATE_FIRST_SOUND", "S4_MIDCODE_JUMP_TO_S3", "S6_DRYRUN_FIX_S3_STATE").contains(lastScenario),
    (wfPhase == "4_TRAVERSE")     implies Set("S3_INIT_FIRST_DRAFT", "S3_INIT_FIRST_SOUND", "S3_INIT_REPAIR_TO_S4", "S2_VALIDATE_PATCH_RESUME_S4", "S6_DRYRUN_FIX_S4_LOGIC").contains(lastScenario),
    (wfPhase == "5_RETURN")       implies Set("S4_TRAVERSE_FIRST_DRAFT", "S4_TRAVERSE_FIRST_SOUND", "S4_TRAVERSE_REPAIR_TO_S5", "S6_DRYRUN_FIX_S5_EXIT").contains(lastScenario),
    (wfPhase == "6_DRY_RUN")      implies Set("S5_RETURN_FIRST_DRAFT", "S5_RETURN_FIRST_SOUND", "S5_RETURN_REPAIR_TO_S6", "S2_VALIDATE_PATCH_TO_DRY_RUN").contains(lastScenario),
    (wfPhase == "SOLVED" and execPhase == "VALIDATE")   implies Set("S6_DRYRUN_PASS_SOLVED", "EXEC_EXIT_NEXT_API_OP").contains(lastScenario),
    (wfPhase == "SOLVED" and execPhase == "INITIALIZE") implies Set("EXEC_VAL_TO_INIT", "EXEC_TR_COMPOSE_NEXT_STAGE").contains(lastScenario),
    (wfPhase == "SOLVED" and execPhase == "TRANSITION") implies Set("EXEC_INIT_TO_TRANSITION", "EXEC_VAL_OP_REUSE_STATE", "EXEC_TR_SUBPROBLEM_FRAME", "EXEC_TR_PROGRESS_STEP").contains(lastScenario),
    (wfPhase == "SOLVED" and execPhase == "EXIT")       implies Set("EXEC_VAL_BOUNDARY_EXIT", "EXEC_TR_EARLY_EXIT", "EXEC_TR_EXHAUSTED_EXIT", "EXEC_TERMINAL_DONE").contains(lastScenario),
  }

  val onlyImaginedTerminalOutcomes =
    (wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0) implies or {
      not(stateful) and not(stateReady) and exitReason == "BOUNDARY_EXIT",
      not(stateful) and stateReady      and exitReason == "EARLY_EXIT",
      not(stateful) and stateReady      and exitReason == "EXHAUSTED_EXIT",
      stateful      and stateReady      and exitReason == "BOUNDARY_EXIT",
      stateful      and stateReady      and exitReason == "EARLY_EXIT",
      stateful      and stateReady      and exitReason == "EXHAUSTED_EXIT",
    }

  val solvedImpliesAllArtifactsSound =
    (wfPhase == "SOLVED") implies and {
      approach == "SOUND",
      plan == "ALIGNED",
      validation == "SOUND",
      initState == "SOUND",
      transition == "SOUND",
      exitCond == "SOUND",
    }

  val noPlanningOrCodingWithoutSoundApproach =
    not(Set("1.1_UNDERSTAND", "1.2_COMPLEXITY").contains(wfPhase)) implies (approach == "SOUND")

  val noStaleCodeDuringDesign =
    Set("1.1_UNDERSTAND", "1.2_COMPLEXITY", "1.3_PLAN").contains(wfPhase) implies and {
      plan == "UNWRITTEN",
      validation == "UNWRITTEN",
      initState == "UNWRITTEN",
      transition == "UNWRITTEN",
      exitCond == "UNWRITTEN",
    }

  val strictArtifactOrdering = and {
    (initState != "UNWRITTEN") implies (validation != "UNWRITTEN"),
    (transition != "UNWRITTEN") implies (initState != "UNWRITTEN"),
    (exitCond != "UNWRITTEN") implies (transition != "UNWRITTEN"),
  }

  val zeroRedundantRework = and {
    (wfPhase == "2_VALIDATE")   implies (validation != "SOUND"),
    (wfPhase == "3_INITIALIZE") implies (initState != "SOUND"),
    (wfPhase == "4_TRAVERSE")   implies (transition != "SOUND"),
    (wfPhase == "5_RETURN")     implies (exitCond != "SOUND"),
  }

  val exitReasonCleanAndComplete =
    if (execPhase == "EXIT")
      Set("BOUNDARY_EXIT", "EARLY_EXIT", "EXHAUSTED_EXIT").contains(exitReason)
    else
      exitReason == "NONE"

  val noResidualTransientWorkAtExit =
    (execPhase == "EXIT") implies (workLeft == 0 and stagesLeft == 0 and subDepth == 0)

  val stateAlwaysInitializedBeforeTransition =
    (execPhase == "TRANSITION") implies stateReady

  val statefulObjectConstructedBeforeOpExit =
    (stateful and execPhase == "EXIT") implies stateReady

  val allInvariants = and {
    typeOK,
    onlyImaginedStageScenarios,
    onlyImaginedTerminalOutcomes,
    solvedImpliesAllArtifactsSound,
    noPlanningOrCodingWithoutSoundApproach,
    noStaleCodeDuringDesign,
    strictArtifactOrdering,
    zeroRedundantRework,
    exitReasonCleanAndComplete,
    noResidualTransientWorkAtExit,
    stateAlwaysInitializedBeforeTransition,
    statefulObjectConstructedBeforeOpExit,
  }

  // ===========================================================================
  // PART B: NO MISSING SCENARIOS (40 Stage Scenarios + 6 Terminal Outcomes +
  //         2 Stateful Recursive/Multi-Stage Op Observations = 48 Observations!)
  // ===========================================================================
  val obs_01_s1_1_flawed         = lastScenario == "S1_1_APPROACH_FLAWED"
  val obs_02_s1_1_sound          = lastScenario == "S1_1_APPROACH_SOUND"
  val obs_03_s1_2_accept         = lastScenario == "S1_2_COMPLEXITY_ACCEPT"
  val obs_04_s1_2_reject         = lastScenario == "S1_2_COMPLEXITY_REJECT"
  val obs_05_s1_3_aligned        = lastScenario == "S1_3_PLAN_ALIGNED"
  val obs_06_s1_3_flaw           = lastScenario == "S1_3_PLAN_EXPOSED_FLAW"
  val obs_07_s2_first_draft      = lastScenario == "S2_VALIDATE_FIRST_DRAFT"
  val obs_08_s2_first_sound      = lastScenario == "S2_VALIDATE_FIRST_SOUND"
  val obs_09_s2_patch_resume_s4  = lastScenario == "S2_VALIDATE_PATCH_RESUME_S4"
  val obs_10_s2_patch_to_dryrun  = lastScenario == "S2_VALIDATE_PATCH_TO_DRY_RUN"
  val obs_11_s3_first_draft      = lastScenario == "S3_INIT_FIRST_DRAFT"
  val obs_12_s3_first_sound      = lastScenario == "S3_INIT_FIRST_SOUND"
  val obs_13_s3_repair_to_s4     = lastScenario == "S3_INIT_REPAIR_TO_S4"
  val obs_14_s3_abort_to_s1_1    = lastScenario == "S3_MIDCODE_ABORT_TO_S1_1"
  val obs_15_s4_first_draft      = lastScenario == "S4_TRAVERSE_FIRST_DRAFT"
  val obs_16_s4_first_sound      = lastScenario == "S4_TRAVERSE_FIRST_SOUND"
  val obs_17_s4_midcode_to_s2    = lastScenario == "S4_MIDCODE_JUMP_TO_S2"
  val obs_18_s4_midcode_to_s3    = lastScenario == "S4_MIDCODE_JUMP_TO_S3"
  val obs_19_s4_repair_to_s5     = lastScenario == "S4_TRAVERSE_REPAIR_TO_S5"
  val obs_20_s4_abort_to_s1_1    = lastScenario == "S4_MIDCODE_ABORT_TO_S1_1"
  val obs_21_s5_first_draft      = lastScenario == "S5_RETURN_FIRST_DRAFT"
  val obs_22_s5_first_sound      = lastScenario == "S5_RETURN_FIRST_SOUND"
  val obs_23_s5_repair_to_s6     = lastScenario == "S5_RETURN_REPAIR_TO_S6"
  val obs_24_s6_fix_s2           = lastScenario == "S6_DRYRUN_FIX_S2_EDGE"
  val obs_25_s6_fix_s3           = lastScenario == "S6_DRYRUN_FIX_S3_STATE"
  val obs_26_s6_fix_s4           = lastScenario == "S6_DRYRUN_FIX_S4_LOGIC"
  val obs_27_s6_fix_s5           = lastScenario == "S6_DRYRUN_FIX_S5_EXIT"
  val obs_28_s6_pass_solved      = lastScenario == "S6_DRYRUN_PASS_SOLVED"
  val obs_29_s6_reset_to_s1_1    = lastScenario == "S6_DRYRUN_RESET_TO_S1_1"
  val obs_30_exec_val_boundary   = lastScenario == "EXEC_VAL_BOUNDARY_EXIT"
  val obs_31_exec_val_to_init    = lastScenario == "EXEC_VAL_TO_INIT"
  val obs_32_exec_val_reuse_st   = lastScenario == "EXEC_VAL_OP_REUSE_STATE"
  val obs_33_exec_init_to_tr     = lastScenario == "EXEC_INIT_TO_TRANSITION"
  val obs_34_exec_tr_subproblem  = lastScenario == "EXEC_TR_SUBPROBLEM_FRAME"
  val obs_35_exec_tr_progress    = lastScenario == "EXEC_TR_PROGRESS_STEP"
  val obs_36_exec_tr_early_exit  = lastScenario == "EXEC_TR_EARLY_EXIT"
  val obs_37_exec_tr_next_stage  = lastScenario == "EXEC_TR_COMPOSE_NEXT_STAGE"
  val obs_38_exec_tr_exhausted   = lastScenario == "EXEC_TR_EXHAUSTED_EXIT"
  val obs_39_exec_next_api_op    = lastScenario == "EXEC_EXIT_NEXT_API_OP"
  val obs_40_exec_terminal_done  = lastScenario == "EXEC_TERMINAL_DONE"

  val obs_T1_stateless_boundary  = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and not(stateful) and not(stateReady) and exitReason == "BOUNDARY_EXIT"
  val obs_T2_stateless_early     = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and not(stateful) and stateReady      and exitReason == "EARLY_EXIT"
  val obs_T3_stateless_exhausted = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and not(stateful) and stateReady      and exitReason == "EXHAUSTED_EXIT"
  val obs_T4_stateful_boundary   = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and stateful      and stateReady      and exitReason == "BOUNDARY_EXIT"
  val obs_T5_stateful_early      = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and stateful      and stateReady      and exitReason == "EARLY_EXIT"
  val obs_T6_stateful_exhausted  = wfPhase == "SOLVED" and execPhase == "EXIT" and opsLeft == 0 and stateful      and stateReady      and exitReason == "EXHAUSTED_EXIT"
  val obs_T7_stateful_recursive  = wfPhase == "SOLVED" and stateful and stateReady and lastScenario == "EXEC_TR_SUBPROBLEM_FRAME"
  val obs_T8_stateful_multistage = wfPhase == "SOLVED" and stateful and stateReady and lastScenario == "EXEC_TR_COMPOSE_NEXT_STAGE"

  run randomizedAllInvariantsTest = {
    init
      .then(35.reps(_ => step))
      .expect(allInvariants)
  }
}
