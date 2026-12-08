PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantStartStopPlayTeamTest"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clear"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["Fire"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_3:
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

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["is_start"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["FFlagAssistantStartStopPlayTeamTest"]
        5 JUMPIFNOT                        R4 ; [+3]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
        9 JUMPIFNOT                        R4 ; [+46]
       10 JUMPIFNOT                        R3 ; [+25]
       11 GETTABLEKS                       R4 R0 K3 ["team_test"]
       13 JUMPIFNOT                        R4 ; [+22]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K4 ["FFlagAssistantConsoleOutputTailFromEnd"]
       17 JUMPIFNOT                        R5 ; [+3]
       18 DUPCLOSURE                       R4 K5 [PROTO_1]
       19 CAPTURE                          UPVAL U1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R4
       22 GETUPVAL                         R5 2
       23 GETTABLEKS                       R5 R5 K6 ["startAsync"]
       25 GETUPVAL                         R6 3
       26 GETUPVAL                         R7 2
       27 GETTABLEKS                       R7 R7 K7 ["newBudget"]
       29 MOVE                             R8 R1
       30 MOVE                             R9 R2
       31 CALL                             R7 2 1
       32 MOVE                             R8 R4
       33 CALL                             R5 3 0
       34 LOADK                            R5 K8 ["Team Test started"]
       35 RETURN                           R5 1
       36 JUMPIF                           R3 ; [+19]
       37 GETUPVAL                         R4 2
       38 GETTABLEKS                       R4 R4 K9 ["getFocused"]
       40 GETUPVAL                         R5 3
       41 CALL                             R4 1 1
       42 JUMPIFNOT                        R4 ; [+13]
       43 GETUPVAL                         R5 2
       44 GETTABLEKS                       R5 R5 K10 ["stopAsync"]
       46 GETUPVAL                         R6 3
       47 MOVE                             R7 R4
       48 GETUPVAL                         R8 2
       49 GETTABLEKS                       R8 R8 K7 ["newBudget"]
       51 MOVE                             R9 R1
       52 MOVE                             R10 R2
       53 CALL                             R8 2 -1
       54 CALL                             R5 -1 -1
       55 RETURN                           R5 -1
       56 JUMPIFNOT                        R3 ; [+50]
       57 LOADB                            R4 0
       58 GETUPVAL                         R5 4
       59 GETTABLEKS                       R5 R5 K11 ["new"]
       61 CALL                             R5 0 1
       62 GETUPVAL                         R6 3
       63 GETTABLEKS                       R6 R6 K12 ["subscribeGameLoaded"]
       65 GETUPVAL                         R7 5
       66 NEWCLOSURE                       R8 P1
       67 CAPTURE                          REF R4
       68 CAPTURE                          VAL R5
       69 CALL                             R6 2 1
       70 GETUPVAL                         R7 0
       71 GETTABLEKS                       R7 R7 K4 ["FFlagAssistantConsoleOutputTailFromEnd"]
       73 JUMPIFNOT                        R7 ; [+4]
       74 GETUPVAL                         R7 1
       75 GETTABLEKS                       R7 R7 K13 ["clear"]
       77 CALL                             R7 0 0
       78 GETUPVAL                         R7 0
       79 GETTABLEKS                       R7 R7 K14 ["FFlagAssistantFixStartPlayHang"]
       81 JUMPIFNOT                        R7 ; [+7]
       82 GETIMPORT                        R7 K17 [task.spawn]
       84 NEWCLOSURE                       R8 P2
       85 CAPTURE                          REF R4
       86 CAPTURE                          UPVAL U3
       87 CALL                             R7 1 0
       88 JUMP                             ; [+5]
       89 GETUPVAL                         R7 3
       90 GETTABLEKS                       R7 R7 K18 ["startStopPlayAsync"]
       92 LOADB                            R8 1
       93 CALL                             R7 1 0
       94 JUMPIF                           R4 ; [+3]
       95 NAMECALL                         R7 R5 K19 ["Wait"]
       97 CALL                             R7 1 0
       98 MOVE                             R7 R6
       99 CALL                             R7 0 0
      100 GETIMPORT                        R7 K21 [task.wait]
      102 LOADN                            R8 1
      103 CALL                             R7 1 0
      104 LOADK                            R7 K22 ["Game Started"]
      105 CLOSEUPVALS                      R4
      106 RETURN                           R7 1
      107 GETUPVAL                         R4 3
      108 GETTABLEKS                       R4 R4 K18 ["startStopPlayAsync"]
      110 LOADB                            R5 0
      111 CALL                             R4 1 0
      112 GETUPVAL                         R4 0
      113 GETTABLEKS                       R4 R4 K23 ["FFlagAssistantStartStopPlayBusyCheck"]
      115 JUMPIFNOT                        R4 ; [+4]
      116 GETIMPORT                        R4 K21 [task.wait]
      118 LOADN                            R5 1
      119 CALL                             R4 1 0
      120 LOADK                            R4 K24 ["Game Stopped"]
      121 RETURN                           R4 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 CALL                             R0 3 -1
        5 RETURN                           R0 -1

PROTO_6:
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

PROTO_7:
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

PROTO_8:
        0 DUPTABLE                         R0 K1 [{"shouldConfirm"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["FFlagDisableStartStopPlayConfirmation"]
        4 NOT                              R1 R2
        5 SETTABLEKS                       R1 R0 K0 ["shouldConfirm"]
        7 RETURN                           R0 1

PROTO_9:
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
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R6
       20 CAPTURE                          VAL R3
       21 CAPTURE                          UPVAL U4
       22 GETUPVAL                         R8 5
       23 GETTABLEKS                       R8 R8 K2 ["define"]
       25 CALL                             R8 0 1
       26 GETUPVAL                         R10 6
       27 GETTABLEKS                       R10 R10 K3 ["StartStopPlay"]
       29 NAMECALL                         R8 R8 K4 ["setName"]
       31 CALL                             R8 2 1
       32 GETUPVAL                         R11 0
       33 GETTABLEKS                       R11 R11 K5 ["FFlagAssistantStartStopPlayTeamTest"]
       35 JUMPIFNOT                        R11 ; [+3]
       36 GETUPVAL                         R11 0
       37 GETTABLEKS                       R11 R11 K6 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
       39 JUMPIFNOT                        R11 ; [+2]
       40 LOADK                            R10 K7 ["Start play the game or stop the play. In a Team Create place, start with team_test true to run a Team Test of your own instead: Studio saves the place and starts a new Team Test server, which never joins or disturbs a Team Test that people or other agents are running. Stopping leaves the Team Test this Studio is in, whoever started it; its server keeps running for anyone else in it. This Studio can be in only one Team Test at a time."]
       41 JUMP                             ; [+1]
       42 LOADK                            R10 K8 ["Start play the game or stop the play."]
       43 NAMECALL                         R8 R8 K9 ["setDescription"]
       45 CALL                             R8 2 1
       46 LOADK                            R10 K10 ["is_start"]
       47 DUPTABLE                         R11 K15 [{["type"] = "boolean", ["description"] = "true to start the game, false to stop the game and return to edit mode."}]
       48 NAMECALL                         R8 R8 K16 ["addArgument"]
       50 CALL                             R8 3 1
       51 GETUPVAL                         R9 0
       52 GETTABLEKS                       R9 R9 K5 ["FFlagAssistantStartStopPlayTeamTest"]
       54 JUMPIFNOT                        R9 ; [+3]
       55 GETUPVAL                         R9 0
       56 GETTABLEKS                       R9 R9 K6 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
       58 JUMPIFNOT                        R9 ; [+6]
       59 LOADK                            R11 K17 ["team_test"]
       60 DUPTABLE                         R12 K19 [{["type"] = "boolean", ["description"] = "With is_start true, start a Team Test of your own instead of Play. Ignored when stopping."}]
       61 NAMECALL                         R9 R8 K20 ["addOptionalArgument"]
       63 CALL                             R9 3 1
       64 MOVE                             R8 R9
       65 LOADK                            R11 K21 ["Start/Stop Play"]
       66 NAMECALL                         R9 R8 K22 ["setTitle"]
       68 CALL                             R9 2 1
       69 DUPTABLE                         R11 K29 [{["title"] = "Start/Stop Play", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"]}]
       70 GETUPVAL                         R12 0
       71 GETTABLEKS                       R12 R12 K5 ["FFlagAssistantStartStopPlayTeamTest"]
       73 JUMPIFNOT                        R12 ; [+3]
       74 GETUPVAL                         R12 0
       75 GETTABLEKS                       R12 R12 K6 ["EngineFeatureStudioStandaloneTeamTestSessionsEnabled"]
       77 SETTABLEKS                       R12 R11 K28 ["openWorldHint"]
       79 NAMECALL                         R9 R9 K30 ["setAnnotations"]
       81 CALL                             R9 2 1
       82 MOVE                             R11 R7
       83 NAMECALL                         R9 R9 K31 ["setHandler"]
       85 CALL                             R9 2 1
       86 NAMECALL                         R9 R9 K32 ["build"]
       88 CALL                             R9 1 1
       89 DUPTABLE                         R10 K35 [{"definition", "getPreExecuteWarning"}]
       90 SETTABLEKS                       R9 R10 K33 ["definition"]
       92 DUPCLOSURE                       R11 K36 [PROTO_8]
       93 CAPTURE                          UPVAL U0
       94 SETTABLEKS                       R11 R10 K34 ["getPreExecuteWarning"]
       96 CLOSEUPVALS                      R4
       97 RETURN                           R10 1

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
       57 DUPCLOSURE                       R10 K18 [PROTO_0]
       58 CAPTURE                          VAL R2
       59 DUPCLOSURE                       R11 K19 [PROTO_9]
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R5
       63 CAPTURE                          VAL R4
       64 CAPTURE                          VAL R8
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R9
       67 RETURN                           R11 1
