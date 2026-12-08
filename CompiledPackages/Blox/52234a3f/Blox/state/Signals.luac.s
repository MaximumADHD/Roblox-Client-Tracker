PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createSignal"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 CALL                             R3 3 2
        7 GETUPVAL                         R5 1
        8 LOADB                            R6 1
        9 SETTABLE                         R6 R5 R3
       10 RETURN                           R3 2

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKB                       R2 TRUE ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["warn"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["configure"]
        3 DUPTABLE                         R1 K4 [{"showInternals", "warnScopelessReads", "report"}]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K5 ["SHOW_SIGNAL_INTERNALS"]
        7 SETTABLEKS                       R2 R1 K1 ["showInternals"]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K6 ["WARN_SCOPELESS_READ"]
       12 SETTABLEKS                       R2 R1 K2 ["warnScopelessReads"]
       14 DUPCLOSURE                       R2 K7 [PROTO_2]
       15 CAPTURE                          UPVAL U1
       16 SETTABLEKS                       R2 R1 K3 ["report"]
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_4:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["function"] ; [+5]
        7 MOVE                             R1 R0
        8 LOADB                            R2 0
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1
       11 RETURN                           R0 1

PROTO_5:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+14]
        7 FASTCALL2K                       RAWGET R0 K3 ; [+5]
        9 MOVE                             R2 R0
       10 LOADK                            R3 K3 ["$$store"]
       11 GETIMPORT                        R1 K5 [rawget]
       13 CALL                             R1 2 1
       14 JUMPIFEQKNIL                     R1 ; [+5]
       16 MOVE                             R1 R0
       17 LOADB                            R2 0
       18 CALL                             R1 1 -1
       19 RETURN                           R1 -1
       20 GETUPVAL                         R1 0
       21 MOVE                             R2 R0
       22 CALL                             R1 1 -1
       23 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createSignal"]
        3 MOVE                             R2 R0
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 DUPTABLE                         R5 K3 [{["flushOnSet"] = False}]
        7 CALL                             R1 4 -1
        8 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETIMPORT                        R2 K1 [script]
       13 GETTABLEKS                       R2 R2 K4 ["Parent"]
       15 GETTABLEKS                       R2 R2 K4 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Debug"]
       19 CALL                             R1 1 1
       20 GETIMPORT                        R2 K6 [require]
       22 GETIMPORT                        R3 K1 [script]
       24 GETTABLEKS                       R3 R3 K4 ["Parent"]
       26 GETTABLEKS                       R3 R3 K4 ["Parent"]
       28 GETTABLEKS                       R3 R3 K8 ["monitor"]
       30 GETTABLEKS                       R3 R3 K9 ["Profiler"]
       32 CALL                             R2 1 1
       33 GETIMPORT                        R3 K11 [_G]
       35 GETTABLEKS                       R4 R1 K12 ["SIGNALS_VALIDATION_ENABLED"]
       37 JUMPIF                           R4 ; [+4]
       38 GETIMPORT                        R4 K11 [_G]
       40 GETTABLEKS                       R4 R4 K13 ["__SIGNALS_VALIDATION_ENABLED__"]
       42 SETTABLEKS                       R4 R3 K13 ["__SIGNALS_VALIDATION_ENABLED__"]
       44 GETIMPORT                        R3 K6 [require]
       46 GETTABLEKS                       R4 R0 K14 ["Signals"]
       48 CALL                             R3 1 1
       49 GETIMPORT                        R4 K6 [require]
       51 GETTABLEKS                       R5 R0 K15 ["SignalsScheduler"]
       53 CALL                             R4 1 1
       54 NEWTABLE                         R6 0 0
       56 DUPTABLE                         R7 K18 [{["__mode"] = "k"}]
       57 FASTCALL2                        SETMETATABLE R6 R7 ; [+3]
       59 GETIMPORT                        R5 K20 [setmetatable]
       61 CALL                             R5 2 1
       62 DUPCLOSURE                       R6 K21 [PROTO_0]
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R5
       65 DUPCLOSURE                       R7 K22 [PROTO_1]
       66 CAPTURE                          VAL R5
       67 GETTABLEKS                       R8 R1 K23 ["PROFILE"]
       69 JUMPIFNOT                        R8 ; [+40]
       70 GETTABLEKS                       R8 R3 K24 ["setHooks"]
       72 DUPTABLE                         R9 K31 [{"onSignalSet", "onSignalNotify", "beginComputedEval", "endComputedEval", "beginEffectRun", "endEffectRun"}]
       73 GETTABLEKS                       R10 R2 K25 ["onSignalSet"]
       75 SETTABLEKS                       R10 R9 K25 ["onSignalSet"]
       77 GETTABLEKS                       R10 R2 K26 ["onSignalNotify"]
       79 SETTABLEKS                       R10 R9 K26 ["onSignalNotify"]
       81 GETTABLEKS                       R10 R2 K27 ["beginComputedEval"]
       83 SETTABLEKS                       R10 R9 K27 ["beginComputedEval"]
       85 GETTABLEKS                       R10 R2 K28 ["endComputedEval"]
       87 SETTABLEKS                       R10 R9 K28 ["endComputedEval"]
       89 GETTABLEKS                       R10 R2 K29 ["beginEffectRun"]
       91 SETTABLEKS                       R10 R9 K29 ["beginEffectRun"]
       93 GETTABLEKS                       R10 R2 K30 ["endEffectRun"]
       95 SETTABLEKS                       R10 R9 K30 ["endEffectRun"]
       97 CALL                             R8 1 0
       98 GETTABLEKS                       R8 R4 K24 ["setHooks"]
      100 DUPTABLE                         R9 K34 [{"onBatch", "onContinuations"}]
      101 GETTABLEKS                       R10 R2 K32 ["onBatch"]
      103 SETTABLEKS                       R10 R9 K32 ["onBatch"]
      105 GETTABLEKS                       R10 R2 K33 ["onContinuations"]
      107 SETTABLEKS                       R10 R9 K33 ["onContinuations"]
      109 CALL                             R8 1 0
      110 DUPCLOSURE                       R8 K35 [PROTO_3]
      111 CAPTURE                          VAL R3
      112 CAPTURE                          VAL R1
      113 MOVE                             R9 R8
      114 CALL                             R9 0 0
      115 SETTABLEKS                       R8 R1 K36 ["onSignalsConfigChange"]
      117 DUPCLOSURE                       R9 K37 [PROTO_4]
      118 DUPCLOSURE                       R10 K38 [PROTO_5]
      119 CAPTURE                          VAL R9
      120 DUPTABLE                         R11 K49 [{"createSignal", "isSourceGetter", "createInternalSource", "createComputed", "createEffect", "isCallable", "batch", "flush", "schedule", "peek"}]
      121 SETTABLEKS                       R6 R11 K39 ["createSignal"]
      123 SETTABLEKS                       R7 R11 K40 ["isSourceGetter"]
      125 GETTABLEKS                       R12 R3 K41 ["createInternalSource"]
      127 JUMPIF                           R12 ; [+2]
      128 DUPCLOSURE                       R12 K50 [PROTO_6]
      129 CAPTURE                          VAL R3
      130 SETTABLEKS                       R12 R11 K41 ["createInternalSource"]
      132 GETTABLEKS                       R12 R3 K42 ["createComputed"]
      134 SETTABLEKS                       R12 R11 K42 ["createComputed"]
      136 GETTABLEKS                       R12 R3 K43 ["createEffect"]
      138 SETTABLEKS                       R12 R11 K43 ["createEffect"]
      140 GETTABLEKS                       R12 R3 K44 ["isCallable"]
      142 SETTABLEKS                       R12 R11 K44 ["isCallable"]
      144 GETTABLEKS                       R12 R4 K45 ["batch"]
      146 SETTABLEKS                       R12 R11 K45 ["batch"]
      148 GETTABLEKS                       R12 R4 K46 ["flush"]
      150 SETTABLEKS                       R12 R11 K46 ["flush"]
      152 GETTABLEKS                       R12 R4 K47 ["schedule"]
      154 SETTABLEKS                       R12 R11 K47 ["schedule"]
      156 SETTABLEKS                       R10 R11 K48 ["peek"]
      158 RETURN                           R11 1
