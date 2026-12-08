PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["new"]
        3 CALL                             R3 0 1
        4 DUPTABLE                         R5 K8 [{["name"], ["frameDuration"], ["consume"], ["_stack"], ["_thread"] = , ["perf"]}]
        5 SETTABLEKS                       R0 R5 K1 ["name"]
        7 SETTABLEKS                       R1 R5 K2 ["frameDuration"]
        9 SETTABLEKS                       R2 R5 K3 ["consume"]
       11 SETTABLEKS                       R3 R5 K4 ["_stack"]
       13 GETUPVAL                         R7 1
       14 JUMPIFNOT                        R7 ; [+18]
       15 DUPTABLE                         R6 K15 [{["totalProcessedTasks"] = 0, ["totalFrameCount"] = 0, ["activeFrameCount"] = 0, ["pausedFrameCount"] = 0, ["durationCohorts"]}]
       16 NEWTABLE                         R7 0 10
       18 LOADN                            R8 0
       19 LOADN                            R9 0
       20 LOADN                            R10 0
       21 LOADN                            R11 0
       22 LOADN                            R12 0
       23 LOADN                            R13 0
       24 LOADN                            R14 0
       25 LOADN                            R15 0
       26 LOADN                            R16 0
       27 LOADN                            R17 0
       28 SETLIST                          R7 R8 10 [1]
       30 SETTABLEKS                       R7 R6 K14 ["durationCohorts"]
       32 JUMP                             ; [+1]
       33 LOADNIL                          R6
       34 SETTABLEKS                       R6 R5 K7 ["perf"]
       36 GETUPVAL                         R6 2
       37 FASTCALL2                        SETMETATABLE R5 R6 ; [+3]
       39 GETIMPORT                        R4 K17 [setmetatable]
       41 CALL                             R4 2 1
       42 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["_stack"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["enqueue"]
        6 CALL                             R3 3 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["_stack"]
        2 GETTABLEKS                       R1 R1 K1 ["size"]
        4 LOADN                            R2 0
        5 JUMPIFNOTLT                      R2 R1 ; [+13]
        7 GETTABLEKS                       R1 R0 K0 ["_stack"]
        9 NAMECALL                         R1 R1 K2 ["dequeue"]
       11 CALL                             R1 1 1
       12 GETUPVAL                         R2 0
       13 CALL                             R2 0 0
       14 GETTABLEKS                       R2 R0 K3 ["consume"]
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 JUMPBACK                         ; [-19]
       19 RETURN                           R0 0

PROTO_3:
        0 LOADN                            R0 0
        1 GETIMPORT                        R2 K1 [tick]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["frameDuration"]
        7 ADD                              R1 R2 R3
        8 LOADNIL                          R2
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K3 ["_stack"]
       12 NAMECALL                         R3 R3 K4 ["dequeue"]
       14 CALL                             R3 1 1
       15 JUMPIFNOT                        R3 ; [+36]
       16 JUMPIF                           R2 ; [+21]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K5 ["TryBeginRecording"]
       20 GETUPVAL                         R6 1
       21 LOADK                            R7 K6 ["blox work queue"]
       22 FASTPCALL                        pcall 3 ; [+2]
       23 GETIMPORT                        R4 K8 [pcall]
       25 CALL                             R4 3 2
       26 JUMPIF                           R4 ; [+9]
       27 GETUPVAL                         R6 2
       28 JUMPIF                           R6 ; [+7]
       29 GETUPVAL                         R6 3
       30 GETTABLEKS                       R6 R6 K9 ["warn"]
       32 LOADK                            R7 K10 ["Could not start ChangeHistory recording for work queue. Undo/Redo may not function correctly in the Studio plugin."]
       33 CALL                             R6 1 0
       34 LOADB                            R6 1
       35 SETUPVAL                         R6 2
       36 JUMPIFNOT                        R4 ; [+1]
       37 MOVE                             R2 R5
       38 GETUPVAL                         R4 4
       39 CALL                             R4 0 0
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K11 ["consume"]
       43 MOVE                             R5 R3
       44 CALL                             R4 1 0
       45 ADDK                             R0 R0 K12 [1]
       46 GETIMPORT                        R4 K1 [tick]
       48 CALL                             R4 0 1
       49 JUMPIFLE                         R1 R4 ; [+2]
       51 JUMPBACK                         ; [-43]
       52 GETUPVAL                         R3 5
       53 GETUPVAL                         R5 0
       54 GETTABLEKS                       R5 R5 K3 ["_stack"]
       56 GETTABLEKS                       R5 R5 K13 ["size"]
       58 ADD                              R4 R5 R0
       59 CALL                             R3 1 0
       60 GETUPVAL                         R3 3
       61 GETTABLEKS                       R3 R3 K14 ["PROFILE_WORK_QUEUE"]
       63 JUMPIFNOT                        R3 ; [+28]
       64 GETUPVAL                         R3 0
       65 GETTABLEKS                       R3 R3 K3 ["_stack"]
       67 GETTABLEKS                       R3 R3 K13 ["size"]
       69 LOADN                            R4 0
       70 JUMPIFNOTLT                      R4 R3 ; [+21]
       72 GETIMPORT                        R3 K16 [print]
       74 GETIMPORT                        R4 K19 [string.format]
       76 LOADK                            R5 K20 ["[WorkQueue:%s] CROSS-FRAME processed=%d remaining=%d frameDuration=%.1fms"]
       77 GETUPVAL                         R6 0
       78 GETTABLEKS                       R6 R6 K21 ["name"]
       80 MOVE                             R7 R0
       81 GETUPVAL                         R8 0
       82 GETTABLEKS                       R8 R8 K3 ["_stack"]
       84 GETTABLEKS                       R8 R8 K13 ["size"]
       86 GETUPVAL                         R10 0
       87 GETTABLEKS                       R10 R10 K2 ["frameDuration"]
       89 MULK                             R9 R10 K22 [1000]
       90 CALL                             R4 5 -1
       91 CALL                             R3 -1 0
       92 GETUPVAL                         R3 6
       93 JUMPIFNOT                        R3 ; [+63]
       94 GETUPVAL                         R3 0
       95 GETTABLEKS                       R3 R3 K23 ["perf"]
       97 GETTABLEKS                       R4 R3 K24 ["totalProcessedTasks"]
       99 ADD                              R4 R4 R0
      100 SETTABLEKS                       R4 R3 K24 ["totalProcessedTasks"]
      102 GETTABLEKS                       R4 R3 K25 ["totalFrameCount"]
      104 ADDK                             R4 R4 K12 [1]
      105 SETTABLEKS                       R4 R3 K25 ["totalFrameCount"]
      107 LOADN                            R4 0
      108 JUMPIFNOTLT                      R4 R0 ; [+35]
      110 GETTABLEKS                       R4 R3 K26 ["activeFrameCount"]
      112 ADDK                             R4 R4 K12 [1]
      113 SETTABLEKS                       R4 R3 K26 ["activeFrameCount"]
      115 GETIMPORT                        R5 K1 [tick]
      117 CALL                             R5 0 1
      118 SUB                              R4 R1 R5
      119 LOADN                            R5 0
      120 JUMPIFNOTLE                      R5 R4 ; [+23]
      122 GETUPVAL                         R8 0
      123 GETTABLEKS                       R8 R8 K2 ["frameDuration"]
      125 DIV                              R7 R4 R8
      126 SUBRK                            R6 K12 [1] R7
      127 LOADN                            R7 0
      128 LOADN                            R8 1
      129 FASTCALL                         MATH_CLAMP ; [+2]
      130 GETIMPORT                        R5 K29 [math.clamp]
      132 CALL                             R5 3 1
      133 GETTABLEKS                       R6 R3 K30 ["durationCohorts"]
      135 MULK                             R9 R5 K31 [10]
      136 FASTCALL1                        MATH_FLOOR R9 ; [+2]
      137 GETIMPORT                        R8 K33 [math.floor]
      139 CALL                             R8 1 1
      140 ADDK                             R7 R8 K12 [1]
      141 GETTABLE                         R8 R6 R7
      142 ADDK                             R8 R8 K12 [1]
      143 SETTABLE                         R8 R6 R7
      144 GETUPVAL                         R4 0
      145 GETTABLEKS                       R4 R4 K3 ["_stack"]
      147 GETTABLEKS                       R4 R4 K13 ["size"]
      149 LOADN                            R5 0
      150 JUMPIFNOTLT                      R5 R4 ; [+6]
      152 GETTABLEKS                       R4 R3 K34 ["pausedFrameCount"]
      154 ADDK                             R4 R4 K12 [1]
      155 SETTABLEKS                       R4 R3 K34 ["pausedFrameCount"]
      157 JUMPIFNOT                        R2 ; [+7]
      158 GETUPVAL                         R3 1
      159 MOVE                             R5 R2
      160 GETIMPORT                        R6 K38 [Enum.FinishRecordingOperation.Commit]
      162 NAMECALL                         R3 R3 K39 ["FinishRecording"]
      164 CALL                             R3 3 0
      165 GETIMPORT                        R3 K42 [task.wait]
      167 CALL                             R3 0 0
      168 JUMPBACK                         ; [-169]
      169 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["_thread"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 0
        4 GETIMPORT                        R1 K3 [task.defer]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CALL                             R1 1 1
       15 SETTABLEKS                       R1 R0 K0 ["_thread"]
       17 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_stack"]
        3 GETTABLEKS                       R0 R0 K1 ["size"]
        5 JUMPIFNOTEQKN                    R0 K2 [0] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K0 ["_stack"]
       11 GETTABLEKS                       R0 R0 K1 ["size"]
       13 GETIMPORT                        R2 K4 [tick]
       15 CALL                             R2 0 1
       16 GETUPVAL                         R3 1
       17 ADD                              R1 R2 R3
       18 LOADNIL                          R2
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K0 ["_stack"]
       22 NAMECALL                         R3 R3 K5 ["dequeue"]
       24 CALL                             R3 1 1
       25 JUMPIFNOT                        R3 ; [+25]
       26 JUMPIF                           R2 ; [+11]
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K6 ["TryBeginRecording"]
       30 GETUPVAL                         R6 2
       31 LOADK                            R7 K7 ["blox pre-render flush"]
       32 FASTPCALL                        pcall 3 ; [+2]
       33 GETIMPORT                        R4 K9 [pcall]
       35 CALL                             R4 3 2
       36 JUMPIFNOT                        R4 ; [+1]
       37 MOVE                             R2 R5
       38 GETUPVAL                         R4 3
       39 CALL                             R4 0 0
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K10 ["consume"]
       43 MOVE                             R5 R3
       44 CALL                             R4 1 0
       45 GETIMPORT                        R4 K4 [tick]
       47 CALL                             R4 0 1
       48 JUMPIFLE                         R1 R4 ; [+2]
       50 JUMPBACK                         ; [-32]
       51 GETUPVAL                         R3 4
       52 MOVE                             R4 R0
       53 CALL                             R3 1 0
       54 JUMPIFNOT                        R2 ; [+7]
       55 GETUPVAL                         R3 2
       56 MOVE                             R5 R2
       57 GETIMPORT                        R6 K14 [Enum.FinishRecordingOperation.Commit]
       59 NAMECALL                         R3 R3 K15 ["FinishRecording"]
       61 CALL                             R3 3 0
       62 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["_preRenderConn"]
        2 JUMPIFNOT                        R2 ; [+1]
        3 RETURN                           R0 0
        4 ORK                              R2 R1 K1 [0.016]
        5 GETIMPORT                        R3 K3 [game]
        7 LOADK                            R5 K4 ["RunService"]
        8 NAMECALL                         R3 R3 K5 ["GetService"]
       10 CALL                             R3 2 1
       11 GETTABLEKS                       R4 R3 K6 ["RenderStepped"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U2
       19 NAMECALL                         R4 R4 K7 ["Connect"]
       21 CALL                             R4 2 1
       22 SETTABLEKS                       R4 R0 K0 ["_preRenderConn"]
       24 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["_thread"]
        2 JUMPIFNOT                        R1 ; [+12]
        3 GETIMPORT                        R1 K3 [coroutine.status]
        5 GETTABLEKS                       R2 R0 K0 ["_thread"]
        7 CALL                             R1 1 1
        8 JUMPIFNOTEQKS                    R1 K4 ["suspended"] ; [+6]
       10 GETIMPORT                        R1 K7 [task.cancel]
       12 GETTABLEKS                       R2 R0 K0 ["_thread"]
       14 CALL                             R1 1 0
       15 LOADNIL                          R1
       16 SETTABLEKS                       R1 R0 K0 ["_thread"]
       18 GETTABLEKS                       R1 R0 K8 ["_preRenderConn"]
       20 JUMPIFNOT                        R1 ; [+8]
       21 GETTABLEKS                       R1 R0 K8 ["_preRenderConn"]
       23 NAMECALL                         R1 R1 K9 ["Disconnect"]
       25 CALL                             R1 1 0
       26 LOADNIL                          R1
       27 SETTABLEKS                       R1 R0 K8 ["_preRenderConn"]
       29 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K4 ["Parent"]
        9 GETTABLEKS                       R1 R1 K5 ["Debug"]
       11 CALL                             R0 1 1
       12 GETTABLEKS                       R1 R0 K6 ["BENCHMARK_WORK_QUEUE"]
       14 GETIMPORT                        R2 K1 [require]
       16 GETIMPORT                        R3 K3 [script]
       18 GETTABLEKS                       R3 R3 K4 ["Parent"]
       20 GETTABLEKS                       R3 R3 K7 ["PriorityStack"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K9 [game]
       25 LOADK                            R5 K10 ["ChangeHistoryService"]
       26 NAMECALL                         R3 R3 K11 ["GetService"]
       28 CALL                             R3 2 1
       29 GETIMPORT                        R4 K1 [require]
       31 GETIMPORT                        R5 K3 [script]
       33 GETTABLEKS                       R5 R5 K4 ["Parent"]
       35 GETTABLEKS                       R5 R5 K4 ["Parent"]
       37 GETTABLEKS                       R5 R5 K12 ["monitor"]
       39 GETTABLEKS                       R5 R5 K13 ["Profiler"]
       41 CALL                             R4 1 1
       42 GETTABLEKS                       R5 R4 K14 ["onWorkQueueDrain"]
       44 GETTABLEKS                       R6 R4 K15 ["onWorkQueueFrame"]
       46 NEWTABLE                         R7 8 0
       48 SETTABLEKS                       R7 R7 K16 ["__index"]
       50 LOADB                            R8 0
       51 DUPCLOSURE                       R9 K17 [PROTO_0]
       52 CAPTURE                          VAL R2
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R7
       55 SETTABLEKS                       R9 R7 K18 ["new"]
       57 DUPCLOSURE                       R9 K19 [PROTO_1]
       58 SETTABLEKS                       R9 R7 K20 ["enqueue"]
       60 DUPCLOSURE                       R9 K21 [PROTO_2]
       61 CAPTURE                          VAL R5
       62 SETTABLEKS                       R9 R7 K22 ["flushNow"]
       64 NEWCLOSURE                       R9 P3
       65 CAPTURE                          VAL R3
       66 CAPTURE                          REF R8
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R6
       70 CAPTURE                          VAL R1
       71 SETTABLEKS                       R9 R7 K23 ["start"]
       73 DUPCLOSURE                       R9 K24 [PROTO_6]
       74 CAPTURE                          VAL R3
       75 CAPTURE                          VAL R5
       76 CAPTURE                          VAL R6
       77 SETTABLEKS                       R9 R7 K25 ["enablePreRenderFlush"]
       79 DUPCLOSURE                       R9 K26 [PROTO_7]
       80 SETTABLEKS                       R9 R7 K27 ["stop"]
       82 CLOSEUPVALS                      R8
       83 RETURN                           R7 1
