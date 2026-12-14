PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Fire"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 LOADN                            R2 1
        1 LOADN                            R0 5
        2 LOADN                            R1 1
        3 FORNPREP                         R0
        4 GETUPVAL                         R3 0
        5 JUMPIFNOT                        R3 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K0 ["startStopPlayAsync"]
       10 LOADB                            R4 1
       11 CALL                             R3 1 0
       12 GETIMPORT                        R3 K3 [task.wait]
       14 LOADN                            R4 1
       15 CALL                             R3 1 0
       16 FORNLOOP                         R0
       17 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["is_start"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["isEnabled"]
        5 CALL                             R4 0 1
        6 JUMPIFNOT                        R4 ; [+84]
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K2 ["FFlagAssistantConsoleOutputTailFromEnd"]
       10 JUMPIFNOT                        R5 ; [+3]
       11 DUPCLOSURE                       R4 K3 [PROTO_0]
       12 CAPTURE                          UPVAL U2
       13 JUMP                             ; [+1]
       14 LOADNIL                          R4
       15 JUMPIFNOT                        R3 ; [+33]
       16 GETTABLEKS                       R5 R0 K4 ["team_test_session_id"]
       18 JUMPIFEQKNIL                     R5 ; [+30]
       20 GETTABLEKS                       R5 R0 K5 ["team_test"]
       22 JUMPIFNOTEQKB                    R5 FALSE ; [+6]
       24 GETIMPORT                        R5 K7 [error]
       26 LOADK                            R6 K8 ["team_test false can't be combined with team_test_session_id; omit team_test to join."]
       27 LOADN                            R7 0
       28 CALL                             R5 2 0
       29 GETUPVAL                         R5 0
       30 GETTABLEKS                       R5 R5 K9 ["joinAsync"]
       32 GETUPVAL                         R6 3
       33 GETTABLEKS                       R7 R0 K4 ["team_test_session_id"]
       35 GETUPVAL                         R8 0
       36 GETTABLEKS                       R8 R8 K10 ["newBudget"]
       38 MOVE                             R9 R1
       39 MOVE                             R10 R2
       40 CALL                             R8 2 1
       41 MOVE                             R9 R4
       42 CALL                             R5 4 1
       43 LOADK                            R6 K11 ["Joined Team Test (session_id: %*)"]
       44 MOVE                             R8 R5
       45 NAMECALL                         R6 R6 K12 ["format"]
       47 CALL                             R6 2 1
       48 RETURN                           R6 1
       49 JUMPIFNOT                        R3 ; [+21]
       50 GETTABLEKS                       R5 R0 K5 ["team_test"]
       52 JUMPIFNOT                        R5 ; [+18]
       53 GETUPVAL                         R5 0
       54 GETTABLEKS                       R5 R5 K13 ["startAsync"]
       56 GETUPVAL                         R6 3
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K10 ["newBudget"]
       60 MOVE                             R8 R1
       61 MOVE                             R9 R2
       62 CALL                             R7 2 1
       63 MOVE                             R8 R4
       64 CALL                             R5 3 1
       65 LOADK                            R6 K14 ["Team Test started (session_id: %*)"]
       66 MOVE                             R8 R5
       67 NAMECALL                         R6 R6 K12 ["format"]
       69 CALL                             R6 2 1
       70 RETURN                           R6 1
       71 JUMPIF                           R3 ; [+19]
       72 GETUPVAL                         R5 0
       73 GETTABLEKS                       R5 R5 K15 ["getFocused"]
       75 GETUPVAL                         R6 3
       76 CALL                             R5 1 1
       77 JUMPIFNOT                        R5 ; [+13]
       78 GETUPVAL                         R6 0
       79 GETTABLEKS                       R6 R6 K16 ["stopAsync"]
       81 GETUPVAL                         R7 3
       82 MOVE                             R8 R5
       83 GETUPVAL                         R9 0
       84 GETTABLEKS                       R9 R9 K10 ["newBudget"]
       86 MOVE                             R10 R1
       87 MOVE                             R11 R2
       88 CALL                             R9 2 -1
       89 CALL                             R6 -1 -1
       90 RETURN                           R6 -1
       91 JUMPIFNOT                        R3 ; [+50]
       92 LOADB                            R4 0
       93 GETUPVAL                         R5 4
       94 GETTABLEKS                       R5 R5 K17 ["new"]
       96 CALL                             R5 0 1
       97 GETUPVAL                         R6 3
       98 GETTABLEKS                       R6 R6 K18 ["subscribeGameLoaded"]
      100 GETUPVAL                         R7 5
      101 NEWCLOSURE                       R8 P1
      102 CAPTURE                          REF R4
      103 CAPTURE                          VAL R5
      104 CALL                             R6 2 1
      105 GETUPVAL                         R7 1
      106 GETTABLEKS                       R7 R7 K2 ["FFlagAssistantConsoleOutputTailFromEnd"]
      108 JUMPIFNOT                        R7 ; [+4]
      109 GETUPVAL                         R7 2
      110 GETTABLEKS                       R7 R7 K19 ["clear"]
      112 CALL                             R7 0 0
      113 GETUPVAL                         R7 1
      114 GETTABLEKS                       R7 R7 K20 ["FFlagAssistantFixStartPlayHang"]
      116 JUMPIFNOT                        R7 ; [+7]
      117 GETIMPORT                        R7 K23 [task.spawn]
      119 NEWCLOSURE                       R8 P2
      120 CAPTURE                          REF R4
      121 CAPTURE                          UPVAL U3
      122 CALL                             R7 1 0
      123 JUMP                             ; [+5]
      124 GETUPVAL                         R7 3
      125 GETTABLEKS                       R7 R7 K24 ["startStopPlayAsync"]
      127 LOADB                            R8 1
      128 CALL                             R7 1 0
      129 JUMPIF                           R4 ; [+3]
      130 NAMECALL                         R7 R5 K25 ["Wait"]
      132 CALL                             R7 1 0
      133 MOVE                             R7 R6
      134 CALL                             R7 0 0
      135 GETIMPORT                        R7 K27 [task.wait]
      137 LOADN                            R8 1
      138 CALL                             R7 1 0
      139 LOADK                            R7 K28 ["Game Started"]
      140 CLOSEUPVALS                      R4
      141 RETURN                           R7 1
      142 GETUPVAL                         R4 3
      143 GETTABLEKS                       R4 R4 K24 ["startStopPlayAsync"]
      145 LOADB                            R5 0
      146 CALL                             R4 1 0
      147 GETUPVAL                         R4 1
      148 GETTABLEKS                       R4 R4 K29 ["FFlagAssistantStartStopPlayBusyCheck"]
      150 JUMPIFNOT                        R4 ; [+4]
      151 GETIMPORT                        R4 K27 [task.wait]
      153 LOADN                            R5 1
      154 CALL                             R4 1 0
      155 LOADK                            R4 K30 ["Game Stopped"]
      156 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 CALL                             R0 3 -1
        5 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+13]
        2 GETUPVAL                         R3 1
        3 JUMPIFNOT                        R3 ; [+6]
        4 GETIMPORT                        R3 K1 [error]
        6 LOADK                            R4 K2 ["Start play hasn't finished yet"]
        7 LOADN                            R5 0
        8 CALL                             R3 2 0
        9 JUMP                             ; [+5]
       10 GETIMPORT                        R3 K1 [error]
       12 LOADK                            R4 K3 ["Stop play hasn't finished yet"]
       13 LOADN                            R5 0
       14 CALL                             R3 2 0
       15 GETTABLEKS                       R3 R0 K4 ["is_start"]
       17 SETUPVAL                         R3 1
       18 LOADB                            R3 1
       19 SETUPVAL                         R3 0
       20 NEWCLOSURE                       R4 P0
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 CAPTURE                          VAL R2
       25 FASTPCALL                        pcall 1 ; [+2]
       26 GETIMPORT                        R3 K6 [pcall]
       28 CALL                             R3 1 2
       29 LOADB                            R5 0
       30 SETUPVAL                         R5 0
       31 JUMPIF                           R3 ; [+5]
       32 GETIMPORT                        R5 K1 [error]
       34 MOVE                             R6 R4
       35 LOADN                            R7 0
       36 CALL                             R5 2 0
       37 RETURN                           R4 1

PROTO_6:
        0 LOADNIL                          R3
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["FFlagAssistantStartStopPlayBusyCheck"]
        4 JUMPIFNOT                        R4 ; [+7]
        5 GETUPVAL                         R4 1
        6 MOVE                             R5 R0
        7 MOVE                             R6 R1
        8 MOVE                             R7 R2
        9 CALL                             R4 3 1
       10 MOVE                             R3 R4
       11 JUMP                             ; [+6]
       12 GETUPVAL                         R4 2
       13 MOVE                             R5 R0
       14 MOVE                             R6 R1
       15 MOVE                             R7 R2
       16 CALL                             R4 3 1
       17 MOVE                             R3 R4
       18 GETUPVAL                         R4 3
       19 CALL                             R4 0 1
       20 MOVE                             R6 R3
       21 NAMECALL                         R4 R4 K1 ["addText"]
       23 CALL                             R4 2 1
       24 NAMECALL                         R4 R4 K2 ["build"]
       26 CALL                             R4 1 1
       27 RETURN                           R4 1

PROTO_7:
        0 DUPTABLE                         R0 K1 [{"shouldConfirm"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["FFlagDisableStartStopPlayConfirmation"]
        4 NOT                              R1 R2
        5 SETTABLEKS                       R1 R0 K0 ["shouldConfirm"]
        7 RETURN                           R0 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["net"]
        2 GETTABLEKS                       R2 R0 K1 ["environment"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R1
       11 LOADB                            R4 0
       12 LOADNIL                          R5
       13 NEWCLOSURE                       R6 P1
       14 CAPTURE                          REF R4
       15 CAPTURE                          REF R5
       16 CAPTURE                          VAL R3
       17 NEWCLOSURE                       R7 P2
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R6
       20 CAPTURE                          VAL R3
       21 CAPTURE                          UPVAL U4
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K2 ["isEnabled"]
       25 CALL                             R8 0 1
       26 GETUPVAL                         R9 5
       27 GETTABLEKS                       R9 R9 K3 ["define"]
       29 CALL                             R9 0 1
       30 GETUPVAL                         R11 6
       31 GETTABLEKS                       R11 R11 K4 ["StartStopPlay"]
       33 NAMECALL                         R9 R9 K5 ["setName"]
       35 CALL                             R9 2 1
       36 JUMPIFNOT                        R8 ; [+8]
       37 LOADK                            R11 K6 ["Start play the game or stop the play. In a Team Create place, pass team_test true to save the place and start a new Team Test server of your own (returns its session_id, and never joins or disturbs another Team Test), or pass team_test_session_id to join an existing running Team Test (call %* with include_team_tests true to list running session_ids). For multi-Studio Team Tests, start with team_test true on one Studio to get its session_id, then join from other Studios with team_test_session_id. Stopping leaves the Team Test this Studio is in, whoever started it; its server keeps running for anyone else in it. This Studio can be in only one Team Test at a time."]
       38 GETUPVAL                         R13 6
       39 GETTABLEKS                       R13 R13 K7 ["GetStudioState"]
       41 NAMECALL                         R11 R11 K8 ["format"]
       43 CALL                             R11 2 1
       44 JUMP                             ; [+1]
       45 LOADK                            R11 K9 ["Start play the game or stop the play."]
       46 NAMECALL                         R9 R9 K10 ["setDescription"]
       48 CALL                             R9 2 1
       49 LOADK                            R11 K11 ["is_start"]
       50 DUPTABLE                         R12 K16 [{["type"] = "boolean", ["description"] = "true to start the game, false to stop the game and return to edit mode."}]
       51 NAMECALL                         R9 R9 K17 ["addArgument"]
       53 CALL                             R9 3 1
       54 JUMPIFNOT                        R8 ; [+20]
       55 LOADK                            R12 K18 ["team_test"]
       56 DUPTABLE                         R13 K20 [{["type"] = "boolean", ["description"] = "With is_start true, start a new Team Test of your own instead of Play. Ignored when stopping; must not be false when team_test_session_id is provided."}]
       57 NAMECALL                         R10 R9 K21 ["addOptionalArgument"]
       59 CALL                             R10 3 1
       60 LOADK                            R12 K22 ["team_test_session_id"]
       61 DUPTABLE                         R13 K24 [{["type"] = "string", ["description"]}]
       62 LOADK                            R14 K25 ["With is_start true, join an existing running Team Test by its session_id (from %* with include_team_tests true, or from another Studio's start_stop_play result) instead of starting a new one. Ignored when stopping."]
       63 GETUPVAL                         R16 6
       64 GETTABLEKS                       R16 R16 K7 ["GetStudioState"]
       66 NAMECALL                         R14 R14 K8 ["format"]
       68 CALL                             R14 2 1
       69 SETTABLEKS                       R14 R13 K14 ["description"]
       71 NAMECALL                         R10 R10 K21 ["addOptionalArgument"]
       73 CALL                             R10 3 1
       74 MOVE                             R9 R10
       75 LOADK                            R12 K26 ["Start/Stop Play"]
       76 NAMECALL                         R10 R9 K27 ["setTitle"]
       78 CALL                             R10 2 1
       79 DUPTABLE                         R12 K34 [{["title"] = "Start/Stop Play", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"]}]
       80 SETTABLEKS                       R8 R12 K33 ["openWorldHint"]
       82 NAMECALL                         R10 R10 K35 ["setAnnotations"]
       84 CALL                             R10 2 1
       85 MOVE                             R12 R7
       86 NAMECALL                         R10 R10 K36 ["setHandler"]
       88 CALL                             R10 2 1
       89 NAMECALL                         R10 R10 K37 ["build"]
       91 CALL                             R10 1 1
       92 DUPTABLE                         R11 K40 [{"definition", "getPreExecuteWarning"}]
       93 SETTABLEKS                       R10 R11 K38 ["definition"]
       95 DUPCLOSURE                       R12 K41 [PROTO_7]
       96 CAPTURE                          UPVAL U1
       97 SETTABLEKS                       R12 R11 K39 ["getPreExecuteWarning"]
       99 CLOSEUPVALS                      R4
      100 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["ConsoleOutput"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Parent"]
       23 GETTABLEKS                       R4 R4 K10 ["ModelContextProtocol"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K9 ["Parent"]
       30 GETTABLEKS                       R5 R5 K11 ["Signal"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K12 ["Tools"]
       37 GETTABLEKS                       R6 R6 K13 ["TeamTestPlaytest"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K12 ["Tools"]
       44 GETTABLEKS                       R7 R7 K14 ["ToolTypes"]
       46 CALL                             R6 1 1
       47 GETTABLEKS                       R7 R3 K6 ["Util"]
       49 GETTABLEKS                       R7 R7 K15 ["ToolBuilder"]
       51 GETTABLEKS                       R8 R3 K6 ["Util"]
       53 GETTABLEKS                       R8 R8 K16 ["ToolResult"]
       55 GETTABLEKS                       R9 R6 K17 ["ToolNames"]
       57 DUPCLOSURE                       R10 K18 [PROTO_8]
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R1
       61 CAPTURE                          VAL R4
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R9
       65 RETURN                           R10 1
