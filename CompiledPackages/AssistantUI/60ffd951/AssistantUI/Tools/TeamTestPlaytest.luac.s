PROTO_0:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETTABLEKS                       R3 R0 K0 ["isThirdPartyRequest"]
        3 JUMPIFNOT                        R3 ; [+2]
        4 LOADN                            R2 45
        5 JUMP                             ; [+1]
        6 LOADN                            R2 180
        7 DUPTABLE                         R3 K4 [{"seconds", "deadline", "signal"}]
        8 SETTABLEKS                       R2 R3 K1 ["seconds"]
       10 GETIMPORT                        R5 K7 [os.clock]
       12 CALL                             R5 0 1
       13 ADD                              R4 R5 R2
       14 SETTABLEKS                       R4 R3 K2 ["deadline"]
       16 JUMPIFNOT                        R1 ; [+3]
       17 GETTABLEKS                       R4 R1 K3 ["signal"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 SETTABLEKS                       R4 R3 K3 ["signal"]
       23 RETURN                           R3 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R1 0 1
        3 JUMPIF                           R1 ; [+5]
        4 GETIMPORT                        R2 K2 [error]
        6 LOADK                            R3 K3 ["Team Tests aren't available in this Studio."]
        7 LOADN                            R4 0
        8 CALL                             R2 2 0
        9 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R6 R2 K0 ["signal"]
        2 JUMPIFNOT                        R6 ; [+10]
        3 GETTABLEKS                       R6 R2 K0 ["signal"]
        5 GETTABLEKS                       R6 R6 K1 ["aborted"]
        7 JUMPIFNOT                        R6 ; [+5]
        8 GETIMPORT                        R6 K3 [error]
       10 MOVE                             R7 R5
       11 LOADN                            R8 0
       12 CALL                             R6 2 0
       13 MOVE                             R8 R1
       14 NAMECALL                         R6 R0 K4 ["GetPlaceAsync"]
       16 CALL                             R6 2 1
       17 JUMPIF                           R6 ; [+2]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 MOVE                             R7 R3
       21 MOVE                             R8 R6
       22 CALL                             R7 1 1
       23 JUMPIFNOT                        R7 ; [+2]
       24 LOADB                            R7 1
       25 RETURN                           R7 1
       26 GETIMPORT                        R7 K7 [os.clock]
       28 CALL                             R7 0 1
       29 GETTABLEKS                       R8 R2 K8 ["deadline"]
       31 JUMPIFNOTLT                      R8 R7 ; [+6]
       33 GETIMPORT                        R7 K3 [error]
       35 MOVE                             R8 R4
       36 LOADN                            R9 0
       37 CALL                             R7 2 0
       38 GETIMPORT                        R7 K11 [task.wait]
       40 LOADK                            R8 K12 [0.5]
       41 CALL                             R7 1 0
       42 JUMPBACK                         ; [-43]
       43 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R1 0 1
        3 GETTABLEKS                       R2 R0 K1 ["getPlaceSessionBridge"]
        5 CALL                             R2 0 1
        6 JUMPIFNOT                        R1 ; [+1]
        7 JUMPIF                           R2 ; [+4]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 RETURN                           R3 3
       12 NAMECALL                         R3 R2 K2 ["GetFocusedSessionIdAsync"]
       14 CALL                             R3 1 1
       15 JUMPIF                           R3 ; [+4]
       16 MOVE                             R4 R1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 RETURN                           R4 3
       20 MOVE                             R4 R1
       21 MOVE                             R5 R3
       22 MOVE                             R8 R3
       23 NAMECALL                         R6 R1 K3 ["GetPlaceAsync"]
       25 CALL                             R6 2 -1
       26 RETURN                           R4 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["CurrentSessionId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+6]
        5 GETIMPORT                        R1 K2 [error]
        7 LOADK                            R2 K3 ["The Team Test ended before it started running. Studio's log has the reason."]
        8 LOADN                            R3 0
        9 CALL                             R1 2 0
       10 GETTABLEKS                       R1 R0 K4 ["IsRunning"]
       12 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R6 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R6 0 1
        3 GETTABLEKS                       R7 R0 K1 ["getPlaceSessionBridge"]
        5 CALL                             R7 0 1
        6 JUMPIFNOT                        R6 ; [+1]
        7 JUMPIF                           R7 ; [+4]
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 JUMP                             ; [+15]
       12 NAMECALL                         R8 R7 K2 ["GetFocusedSessionIdAsync"]
       14 CALL                             R8 1 1
       15 JUMPIF                           R8 ; [+4]
       16 MOVE                             R3 R6
       17 LOADNIL                          R4
       18 LOADNIL                          R5
       19 JUMP                             ; [+7]
       20 MOVE                             R3 R6
       21 MOVE                             R4 R8
       22 MOVE                             R11 R8
       23 NAMECALL                         R9 R6 K3 ["GetPlaceAsync"]
       25 CALL                             R9 2 1
       26 MOVE                             R5 R9
       27 JUMPIF                           R3 ; [+5]
       28 GETIMPORT                        R6 K5 [error]
       30 LOADK                            R7 K6 ["Team Tests aren't available in this Studio."]
       31 LOADN                            R8 0
       32 CALL                             R6 2 0
       33 JUMPIF                           R4 ; [+5]
       34 GETIMPORT                        R6 K5 [error]
       36 LOADK                            R7 K7 ["No place is open in Studio."]
       37 LOADN                            R8 0
       38 CALL                             R6 2 0
       39 JUMPIFNOT                        R5 ; [+28]
       40 GETTABLEKS                       R6 R5 K8 ["CurrentSessionId"]
       42 JUMPIFNOT                        R6 ; [+25]
       43 GETTABLEKS                       R6 R5 K9 ["IsRunning"]
       45 JUMPIFNOT                        R6 ; [+11]
       46 GETIMPORT                        R6 K5 [error]
       48 LOADK                            R7 K10 ["This Studio is already in a Team Test, and a Studio can be in only one at a time. Stop it first with %* and is_start false. Other people in this place can run their own Team Tests at the same time."]
       49 GETUPVAL                         R9 0
       50 GETTABLEKS                       R9 R9 K11 ["StartStopPlay"]
       52 NAMECALL                         R7 R7 K12 ["format"]
       54 CALL                             R7 2 1
       55 LOADN                            R8 0
       56 CALL                             R6 2 0
       57 GETIMPORT                        R6 K5 [error]
       59 LOADK                            R7 K13 ["A Team Test is already starting or stopping in this Studio, and a Studio can be in only one at a time. To end it, call %* with is_start false; while it is still starting that fails, so retry every few seconds."]
       60 GETUPVAL                         R9 0
       61 GETTABLEKS                       R9 R9 K11 ["StartStopPlay"]
       63 NAMECALL                         R7 R7 K12 ["format"]
       65 CALL                             R7 2 1
       66 LOADN                            R8 0
       67 CALL                             R6 2 0
       68 JUMPIFNOT                        R2 ; [+2]
       69 MOVE                             R6 R2
       70 CALL                             R6 0 0
       71 MOVE                             R8 R4
       72 NAMECALL                         R6 R3 K14 ["StartNewAsync"]
       74 CALL                             R6 2 1
       75 GETUPVAL                         R7 1
       76 MOVE                             R8 R3
       77 MOVE                             R9 R4
       78 MOVE                             R10 R1
       79 NEWCLOSURE                       R11 P0
       80 CAPTURE                          VAL R6
       81 LOADK                            R12 K15 ["The Team Test did not start running within %* seconds. %*"]
       82 GETTABLEKS                       R14 R1 K16 ["seconds"]
       84 GETUPVAL                         R15 2
       85 NAMECALL                         R12 R12 K12 ["format"]
       87 CALL                             R12 3 1
       88 LOADK                            R13 K17 ["Cancelled before the Team Test started running. %*"]
       89 GETUPVAL                         R15 2
       90 NAMECALL                         R13 R13 K12 ["format"]
       92 CALL                             R13 2 1
       93 CALL                             R7 6 1
       94 JUMPIF                           R7 ; [+5]
       95 GETIMPORT                        R8 K5 [error]
       97 LOADK                            R9 K18 ["The place closed while the Team Test was starting."]
       98 LOADN                            R10 0
       99 CALL                             R8 2 0
      100 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 FASTPCALL                        pcall 2 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 2 4
        6 JUMPIFNOT                        R1 ; [+5]
        7 JUMPIFNOT                        R3 ; [+4]
        8 JUMPIFNOT                        R4 ; [+3]
        9 GETTABLEKS                       R5 R4 K2 ["CurrentSessionId"]
       11 JUMPIF                           R5 ; [+2]
       12 LOADNIL                          R5
       13 RETURN                           R5 1
       14 DUPTABLE                         R5 K5 [{"placeSessionId", "sessionId"}]
       15 SETTABLEKS                       R3 R5 K3 ["placeSessionId"]
       17 GETTABLEKS                       R6 R4 K2 ["CurrentSessionId"]
       19 SETTABLEKS                       R6 R5 K4 ["sessionId"]
       21 RETURN                           R5 1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["CurrentSessionId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["sessionId"]
        5 JUMPIFNOTEQ                      R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["getTeamTestSessionBridge"]
        2 CALL                             R3 0 1
        3 JUMPIF                           R3 ; [+5]
        4 GETIMPORT                        R4 K2 [error]
        6 LOADK                            R5 K3 ["Team Tests aren't available in this Studio."]
        7 LOADN                            R6 0
        8 CALL                             R4 2 0
        9 GETTABLEKS                       R6 R1 K4 ["placeSessionId"]
       11 GETTABLEKS                       R7 R1 K5 ["sessionId"]
       13 NAMECALL                         R4 R3 K6 ["StopAsync"]
       15 CALL                             R4 3 0
       16 GETUPVAL                         R4 0
       17 MOVE                             R5 R3
       18 GETTABLEKS                       R6 R1 K4 ["placeSessionId"]
       20 MOVE                             R7 R2
       21 NEWCLOSURE                       R8 P0
       22 CAPTURE                          VAL R1
       23 LOADK                            R9 K7 ["The Team Test did not finish stopping within %* seconds."]
       24 GETTABLEKS                       R11 R2 K8 ["seconds"]
       26 NAMECALL                         R9 R9 K9 ["format"]
       28 CALL                             R9 2 1
       29 LOADK                            R10 K10 ["Cancelled before the Team Test finished stopping."]
       30 CALL                             R4 6 1
       31 JUMPIF                           R4 ; [+2]
       32 LOADK                            R5 K11 ["The place closed while the Team Test was stopping."]
       33 RETURN                           R5 1
       34 LOADK                            R5 K12 ["Team Test stopped"]
       35 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["ModelContextProtocol"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Guest"]
       18 GETTABLEKS                       R4 R4 K9 ["Environment"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R0 K10 ["Tools"]
       25 GETTABLEKS                       R5 R5 K11 ["ToolTypes"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R4 K12 ["ToolNames"]
       30 LOADK                            R6 K13 ["Studio may still be starting it. To end it, call %* with is_start false; that fails until the Team Test is running, so retry it every few seconds."]
       31 GETTABLEKS                       R8 R5 K14 ["StartStopPlay"]
       33 NAMECALL                         R6 R6 K15 ["format"]
       35 CALL                             R6 2 1
       36 NEWTABLE                         R7 4 0
       38 DUPCLOSURE                       R8 K16 [PROTO_0]
       39 SETTABLEKS                       R8 R7 K17 ["newBudget"]
       41 DUPCLOSURE                       R8 K18 [PROTO_1]
       42 DUPCLOSURE                       R9 K19 [PROTO_2]
       43 DUPCLOSURE                       R10 K20 [PROTO_3]
       44 DUPCLOSURE                       R11 K21 [PROTO_5]
       45 CAPTURE                          VAL R5
       46 CAPTURE                          VAL R9
       47 CAPTURE                          VAL R6
       48 SETTABLEKS                       R11 R7 K22 ["startAsync"]
       50 DUPCLOSURE                       R11 K23 [PROTO_6]
       51 CAPTURE                          VAL R10
       52 SETTABLEKS                       R11 R7 K24 ["getFocused"]
       54 DUPCLOSURE                       R11 K25 [PROTO_8]
       55 CAPTURE                          VAL R9
       56 SETTABLEKS                       R11 R7 K26 ["stopAsync"]
       58 RETURN                           R7 1
