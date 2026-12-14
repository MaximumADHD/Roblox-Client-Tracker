PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantHintMultiEditOverExecLuau"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 GETUPVAL                         R0 1
        5 RETURN                           R0 1
        6 LOADK                            R0 K1 ["Executes Luau code in Roblox Studio. Returns the result of the executed code or an error message if the code fails to execute."]
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantExecLuauYieldHint"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["FFlagAssistantExecLuauYieldHintInternal"]
        7 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantHintMultiEditOverExecLuau"]
        3 JUMPIFNOT                        R2 ; [+2]
        4 GETUPVAL                         R1 1
        5 JUMP                             ; [+1]
        6 LOADK                            R1 K1 ["Executes Luau code in Roblox Studio. Returns the result of the executed code or an error message if the code fails to execute."]
        7 JUMPIF                           R0 ; [+1]
        8 RETURN                           R1 1
        9 GETTABLEKS                       R2 R0 K2 ["internal"]
       11 JUMPIFNOT                        R2 ; [+13]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantExecLuauYieldHintInternal"]
       15 JUMPIFNOT                        R2 ; [+9]
       16 MOVE                             R2 R1
       17 LOADK                            R3 K4 ["\n\n"]
       18 GETIMPORT                        R4 K7 [string.format]
       20 LOADK                            R5 K8 ["Code runs on Studio's main thread; until it yields, Studio is frozen, the script can't be stopped, and %s. For heavy work (bulk instance creation or edits, procedural or terrain generation, large loops), split it into logical chunks (e.g. per region, or batches of ~1000 items) and call `task.wait()` once per chunk, not per item. When creating many instances, build each chunk in a container outside the DataModel and parent it before that chunk's `task.wait()`. The cost of a .Parent write into the DataModel scales with the total size of the subtree being inserted (all descendants), so parenting one large container is itself a single unyielding operation that can freeze Studio or drop the connection, no matter how incrementally the container was built. Keeping each flushed subtree small (one chunk's worth) bounds the cost of every .Parent write. A loop that waits for state to change (e.g. `while not ready do`) must call `task.wait()` inside it."]
       21 LOADK                            R6 K9 ["the Assistant can't respond"]
       22 CALL                             R4 2 1
       23 CONCAT                           R1 R2 R4
       24 RETURN                           R1 1
       25 GETTABLEKS                       R2 R0 K2 ["internal"]
       27 JUMPIF                           R2 ; [+12]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K10 ["FFlagAssistantExecLuauYieldHint"]
       31 JUMPIFNOT                        R2 ; [+8]
       32 MOVE                             R2 R1
       33 LOADK                            R3 K4 ["\n\n"]
       34 GETIMPORT                        R4 K7 [string.format]
       36 LOADK                            R5 K8 ["Code runs on Studio's main thread; until it yields, Studio is frozen, the script can't be stopped, and %s. For heavy work (bulk instance creation or edits, procedural or terrain generation, large loops), split it into logical chunks (e.g. per region, or batches of ~1000 items) and call `task.wait()` once per chunk, not per item. When creating many instances, build each chunk in a container outside the DataModel and parent it before that chunk's `task.wait()`. The cost of a .Parent write into the DataModel scales with the total size of the subtree being inserted (all descendants), so parenting one large container is itself a single unyielding operation that can freeze Studio or drop the connection, no matter how incrementally the container was built. Keeping each flushed subtree small (one chunk's worth) bounds the cost of every .Parent write. A loop that waits for state to change (e.g. `while not ready do`) must call `task.wait()` inside it."]
       37 LOADK                            R6 K11 ["the MCP connection may drop"]
       38 CALL                             R4 2 1
       39 CONCAT                           R1 R2 R4
       40 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
        3 RETURN                           R0 1

PROTO_4:
        0 LOADN                            R1 300
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
        4 FASTCALL2                        MATH_MIN R1 R2 ; [+3]
        6 GETIMPORT                        R0 K3 [math.min]
        8 CALL                             R0 2 1
        9 RETURN                           R0 1

PROTO_5:
        0 LOADK                            R0 K0 ["Seconds before the code is stopped with an error. Default %*, max %*."]
        1 LOADN                            R3 300
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
        5 FASTCALL2                        MATH_MIN R3 R4 ; [+3]
        7 GETIMPORT                        R2 K4 [math.min]
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K1 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       13 NAMECALL                         R0 R0 K5 ["format"]
       15 CALL                             R0 3 1
       16 RETURN                           R0 1

PROTO_6:
        0 LOADK                            R1 K0 ["Script execution timed out after %* seconds"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_7:
        0 JUMPIFNOTEQKNIL                  R0 ; [+11]
        2 LOADN                            R2 300
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
        6 FASTCALL2                        MATH_MIN R2 R3 ; [+3]
        8 GETIMPORT                        R1 K3 [math.min]
       10 CALL                             R1 2 1
       11 RETURN                           R1 1
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K0 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       15 FASTCALL1                        TYPE R0 ; [+3]
       16 MOVE                             R3 R0
       17 GETIMPORT                        R2 K5 [type]
       19 CALL                             R2 1 1
       20 JUMPIFNOTEQKS                    R2 K6 ["number"] ; [+8]
       22 JUMPIFNOTEQ                      R0 R0 ; [+6]
       24 LOADN                            R2 0
       25 JUMPIFLE                         R0 R2 ; [+3]
       27 JUMPIFNOTLT                      R1 R0 ; [+10]
       29 GETIMPORT                        R2 K8 [error]
       31 LOADK                            R3 K9 ["timeout must be a number of seconds greater than 0 and at most %*"]
       32 MOVE                             R5 R1
       33 NAMECALL                         R3 R3 K10 ["format"]
       35 CALL                             R3 2 1
       36 LOADN                            R4 0
       37 CALL                             R2 2 0
       38 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 LOADNIL                          R0
        3 RETURN                           R0 1

PROTO_9:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K1 [pcall]
        5 CALL                             R0 1 2
        6 JUMPIF                           R0 ; [+5]
        7 GETIMPORT                        R2 K3 [warn]
        9 LOADK                            R3 K4 ["execute_luau: failed to stop code:"]
       10 MOVE                             R4 R1
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 SETUPVAL                         R0 0
        4 GETIMPORT                        R1 K2 [task.spawn]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADK                            R0 K0 ["cancelled"]
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K3 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADK                            R0 K0 ["timeout"]
        4 SETUPVAL                         R0 0
        5 GETIMPORT                        R0 K3 [task.spawn]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          UPVAL U1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_13:
        0 LOADNIL                          R4
        1 NEWCLOSURE                       R5 P0
        2 CAPTURE                          REF R4
        3 CAPTURE                          VAL R1
        4 JUMPIFNOT                        R2 ; [+9]
        5 GETTABLEKS                       R6 R2 K0 ["abortSignal"]
        7 NEWCLOSURE                       R8 P1
        8 CAPTURE                          REF R4
        9 CAPTURE                          VAL R1
       10 NAMECALL                         R6 R6 K1 ["Once"]
       12 CALL                             R6 2 1
       13 JUMP                             ; [+1]
       14 LOADNIL                          R6
       15 JUMPIFNOT                        R3 ; [+8]
       16 GETIMPORT                        R7 K4 [task.delay]
       18 MOVE                             R8 R3
       19 NEWCLOSURE                       R9 P2
       20 CAPTURE                          REF R4
       21 CAPTURE                          VAL R1
       22 CALL                             R7 2 1
       23 JUMP                             ; [+1]
       24 LOADNIL                          R7
       25 MOVE                             R9 R0
       26 FASTPCALL                        pcall 1 ; [+2]
       27 GETIMPORT                        R8 K6 [pcall]
       29 CALL                             R8 1 2
       30 JUMPIFNOT                        R6 ; [+3]
       31 NAMECALL                         R10 R6 K7 ["Disconnect"]
       33 CALL                             R10 1 0
       34 JUMPIFNOT                        R7 ; [+6]
       35 JUMPIFEQKS                       R4 K8 ["timeout"] ; [+5]
       37 GETIMPORT                        R10 K10 [task.cancel]
       39 MOVE                             R11 R7
       40 CALL                             R10 1 0
       41 JUMPIF                           R8 ; [+28]
       42 JUMPIFNOT                        R3 ; [+12]
       43 JUMPIFNOTEQKS                    R4 K8 ["timeout"] ; [+11]
       45 DUPTABLE                         R10 K14 [{["success"] = False, ["result"]}]
       46 LOADK                            R11 K15 ["Script execution timed out after %* seconds"]
       47 MOVE                             R13 R3
       48 NAMECALL                         R11 R11 K16 ["format"]
       50 CALL                             R11 2 1
       51 SETTABLEKS                       R11 R10 K13 ["result"]
       53 CLOSEUPVALS                      R4
       54 RETURN                           R10 1
       55 JUMPIFNOTEQKS                    R4 K17 ["cancelled"] ; [+9]
       57 DUPTABLE                         R10 K14 [{["success"] = False, ["result"]}]
       58 GETUPVAL                         R11 0
       59 GETTABLEKS                       R11 R11 K18 ["CANCELLED_MESSAGE"]
       61 SETTABLEKS                       R11 R10 K13 ["result"]
       63 CLOSEUPVALS                      R4
       64 RETURN                           R10 1
       65 GETIMPORT                        R10 K20 [error]
       67 MOVE                             R11 R9
       68 LOADN                            R12 0
       69 CALL                             R10 2 0
       70 GETTABLEKS                       R10 R9 K11 ["success"]
       72 JUMPIFNOT                        R10 ; [+2]
       73 CLOSEUPVALS                      R4
       74 RETURN                           R9 1
       75 LOADB                            R10 0
       76 JUMPIFEQKNIL                     R3 ; [+19]
       78 LOADB                            R10 0
       79 GETUPVAL                         R11 1
       80 GETTABLEKS                       R11 R11 K21 ["EngineFeatureAssistantExecuteLuauTimeout"]
       82 JUMPIFNOTEQKB                    R11 TRUE ; [+13]
       84 GETIMPORT                        R11 K24 [string.find]
       86 GETTABLEKS                       R12 R9 K13 ["result"]
       88 LOADK                            R13 K25 ["Script timeout:"]
       89 LOADN                            R14 1
       90 LOADB                            R15 1
       91 CALL                             R11 4 1
       92 JUMPIFNOTEQKNIL                  R11 ; [+2]
       94 LOADB                            R10 0 +1
       95 LOADB                            R10 1
       96 JUMPIFNOT                        R3 ; [+13]
       97 JUMPIFEQKS                       R4 K8 ["timeout"] ; [+2]
       99 JUMPIFNOT                        R10 ; [+10]
      100 DUPTABLE                         R11 K14 [{["success"] = False, ["result"]}]
      101 LOADK                            R12 K15 ["Script execution timed out after %* seconds"]
      102 MOVE                             R14 R3
      103 NAMECALL                         R12 R12 K16 ["format"]
      105 CALL                             R12 2 1
      106 SETTABLEKS                       R12 R11 K13 ["result"]
      108 CLOSEUPVALS                      R4
      109 RETURN                           R11 1
      110 JUMPIFNOTEQKS                    R4 K17 ["cancelled"] ; [+9]
      112 DUPTABLE                         R11 K14 [{["success"] = False, ["result"]}]
      113 GETUPVAL                         R12 0
      114 GETTABLEKS                       R12 R12 K18 ["CANCELLED_MESSAGE"]
      116 SETTABLEKS                       R12 R11 K13 ["result"]
      118 CLOSEUPVALS                      R4
      119 RETURN                           R11 1
      120 CLOSEUPVALS                      R4
      121 RETURN                           R9 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["EngineFeatureAssistantBridgeStandalone"]
        3 JUMPIFEQKB                       R1 TRUE ; [+2]
        5 LOADB                            R0 0 +1
        6 LOADB                            R0 1
        7 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["runCode"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["environment"]
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["stopCode"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K1 [{"id"}]
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["id"]
        6 SETTABLEKS                       R4 R3 K0 ["id"]
        8 NAMECALL                         R0 R0 K2 ["InvokeAsync"]
       10 CALL                             R0 3 -1
       11 RETURN                           R0 -1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["stopCode"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"id"}]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["id"]
        8 SETTABLEKS                       R4 R3 K1 ["id"]
       10 NAMECALL                         R0 R0 K3 ["Fire"]
       12 CALL                             R0 3 0
       13 RETURN                           R0 0

PROTO_19:
        0 JUMPIFNOT                        R3 ; [+3]
        1 GETTABLEKS                       R4 R3 K0 ["signal"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R4
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["FFlagAssistantExecLuauTimeout"]
        8 JUMPIFNOT                        R6 ; [+43]
        9 GETTABLEKS                       R6 R0 K2 ["timeout"]
       11 JUMPIFNOTEQKNIL                  R6 ; [+12]
       13 LOADN                            R8 300
       14 GETUPVAL                         R9 0
       15 GETTABLEKS                       R9 R9 K3 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       17 FASTCALL2                        MATH_MIN R8 R9 ; [+3]
       19 GETIMPORT                        R7 K6 [math.min]
       21 CALL                             R7 2 1
       22 MOVE                             R5 R7
       23 JUMP                             ; [+29]
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K3 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       27 FASTCALL1                        TYPE R6 ; [+3]
       28 MOVE                             R9 R6
       29 GETIMPORT                        R8 K8 [type]
       31 CALL                             R8 1 1
       32 JUMPIFNOTEQKS                    R8 K9 ["number"] ; [+8]
       34 JUMPIFNOTEQ                      R6 R6 ; [+6]
       36 LOADN                            R8 0
       37 JUMPIFLE                         R6 R8 ; [+3]
       39 JUMPIFNOTLT                      R7 R6 ; [+10]
       41 GETIMPORT                        R8 K11 [error]
       43 LOADK                            R9 K12 ["timeout must be a number of seconds greater than 0 and at most %*"]
       44 MOVE                             R11 R7
       45 NAMECALL                         R9 R9 K13 ["format"]
       47 CALL                             R9 2 1
       48 LOADN                            R10 0
       49 CALL                             R8 2 0
       50 MOVE                             R5 R6
       51 JUMP                             ; [+1]
       52 LOADNIL                          R5
       53 JUMPIFNOT                        R4 ; [+10]
       54 GETTABLEKS                       R6 R4 K14 ["aborted"]
       56 JUMPIFNOT                        R6 ; [+7]
       57 GETIMPORT                        R6 K11 [error]
       59 GETUPVAL                         R7 1
       60 GETTABLEKS                       R7 R7 K15 ["CANCELLED_MESSAGE"]
       62 LOADN                            R8 0
       63 CALL                             R6 2 0
       64 LOADNIL                          R6
       65 LOADNIL                          R7
       66 GETUPVAL                         R9 0
       67 GETTABLEKS                       R9 R9 K16 ["EngineFeatureAssistantBridgeStandalone"]
       69 JUMPIFEQKB                       R9 TRUE ; [+2]
       71 LOADB                            R8 0 +1
       72 LOADB                            R8 1
       73 JUMPIFNOT                        R8 ; [+23]
       74 GETUPVAL                         R8 2
       75 GETTABLEKS                       R8 R8 K17 ["Types"]
       77 GETTABLEKS                       R8 R8 K18 ["Standalone"]
       79 JUMPIFNOTEQ                      R1 R8 ; [+17]
       81 GETUPVAL                         R8 3
       82 GETTABLEKS                       R8 R8 K19 ["loadCode"]
       84 GETTABLEKS                       R9 R0 K20 ["code"]
       86 MOVE                             R10 R2
       87 MOVE                             R11 R5
       88 CALL                             R8 3 1
       89 NEWCLOSURE                       R6 P0
       90 CAPTURE                          UPVAL U3
       91 CAPTURE                          UPVAL U4
       92 CAPTURE                          VAL R8
       93 NEWCLOSURE                       R7 P1
       94 CAPTURE                          UPVAL U3
       95 CAPTURE                          VAL R8
       96 JUMP                             ; [+45]
       97 GETUPVAL                         R8 5
       98 GETTABLEKS                       R8 R8 K21 ["resolveTargetAsync"]
      100 GETUPVAL                         R9 6
      101 MOVE                             R10 R1
      102 CALL                             R8 2 1
      103 GETUPVAL                         R9 7
      104 GETTABLEKS                       R9 R9 K19 ["loadCode"]
      106 MOVE                             R11 R8
      107 DUPTABLE                         R12 K24 [{"code", "isMcpOriginated", "timeoutSeconds"}]
      108 GETTABLEKS                       R13 R0 K20 ["code"]
      110 SETTABLEKS                       R13 R12 K20 ["code"]
      112 SETTABLEKS                       R2 R12 K22 ["isMcpOriginated"]
      114 SETTABLEKS                       R5 R12 K23 ["timeoutSeconds"]
      116 NAMECALL                         R9 R9 K25 ["InvokeAsync"]
      118 CALL                             R9 3 1
      119 JUMPIFNOT                        R5 ; [+11]
      120 GETUPVAL                         R10 7
      121 GETTABLEKS                       R10 R10 K26 ["runCode"]
      123 DUPTABLE                         R12 K28 [{"unreachableTimeout"}]
      124 ADDK                             R13 R5 K29 [5]
      125 SETTABLEKS                       R13 R12 K27 ["unreachableTimeout"]
      127 NAMECALL                         R10 R10 K30 ["WithConfig"]
      129 CALL                             R10 2 1
      130 JUMP                             ; [+3]
      131 GETUPVAL                         R10 7
      132 GETTABLEKS                       R10 R10 K26 ["runCode"]
      134 NEWCLOSURE                       R6 P2
      135 CAPTURE                          VAL R10
      136 CAPTURE                          VAL R8
      137 CAPTURE                          VAL R9
      138 NEWCLOSURE                       R7 P3
      139 CAPTURE                          UPVAL U7
      140 CAPTURE                          VAL R8
      141 CAPTURE                          VAL R9
      142 JUMPIFNOT                        R4 ; [+10]
      143 GETTABLEKS                       R8 R4 K14 ["aborted"]
      145 JUMPIFNOT                        R8 ; [+7]
      146 GETIMPORT                        R8 K11 [error]
      148 GETUPVAL                         R9 1
      149 GETTABLEKS                       R9 R9 K15 ["CANCELLED_MESSAGE"]
      151 LOADN                            R10 0
      152 CALL                             R8 2 0
      153 GETUPVAL                         R8 8
      154 MOVE                             R9 R6
      155 MOVE                             R10 R7
      156 MOVE                             R11 R4
      157 MOVE                             R12 R5
      158 CALL                             R8 4 1
      159 RETURN                           R8 1

PROTO_20:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R3 R1 K0 ["targetDataModel"]
        3 JUMPIF                           R3 ; [+1]
        4 LOADNIL                          R3
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R4 R1 K1 ["isThirdPartyRequest"]
        8 JUMPIF                           R4 ; [+1]
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K2 ["FFlagAssistantExecLuauCancellation"]
       14 JUMPIF                           R6 ; [+4]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K3 ["FFlagAssistantExecLuauTimeout"]
       18 JUMPIFNOT                        R6 ; [+14]
       19 GETUPVAL                         R6 1
       20 MOVE                             R7 R0
       21 MOVE                             R8 R3
       22 MOVE                             R9 R4
       23 GETUPVAL                         R11 0
       24 GETTABLEKS                       R11 R11 K2 ["FFlagAssistantExecLuauCancellation"]
       26 JUMPIFNOT                        R11 ; [+2]
       27 MOVE                             R10 R2
       28 JUMP                             ; [+1]
       29 LOADNIL                          R10
       30 CALL                             R6 4 1
       31 MOVE                             R5 R6
       32 JUMP                             ; [+65]
       33 GETUPVAL                         R7 0
       34 GETTABLEKS                       R7 R7 K4 ["EngineFeatureAssistantBridgeStandalone"]
       36 JUMPIFEQKB                       R7 TRUE ; [+2]
       38 LOADB                            R6 0 +1
       39 LOADB                            R6 1
       40 JUMPIFNOT                        R6 ; [+24]
       41 GETUPVAL                         R6 2
       42 GETTABLEKS                       R6 R6 K5 ["Types"]
       44 GETTABLEKS                       R6 R6 K6 ["Standalone"]
       46 JUMPIFNOTEQ                      R3 R6 ; [+18]
       48 GETUPVAL                         R6 3
       49 GETTABLEKS                       R6 R6 K7 ["loadCode"]
       51 GETTABLEKS                       R7 R0 K8 ["code"]
       53 MOVE                             R8 R4
       54 CALL                             R6 2 1
       55 GETUPVAL                         R7 3
       56 GETTABLEKS                       R7 R7 K9 ["runCode"]
       58 GETUPVAL                         R8 4
       59 GETTABLEKS                       R8 R8 K10 ["environment"]
       61 MOVE                             R9 R6
       62 CALL                             R7 2 1
       63 MOVE                             R5 R7
       64 JUMP                             ; [+33]
       65 GETUPVAL                         R6 5
       66 GETTABLEKS                       R6 R6 K11 ["resolveTargetAsync"]
       68 GETUPVAL                         R7 6
       69 MOVE                             R8 R3
       70 CALL                             R6 2 1
       71 GETUPVAL                         R7 7
       72 GETTABLEKS                       R7 R7 K7 ["loadCode"]
       74 MOVE                             R9 R6
       75 DUPTABLE                         R10 K13 [{"code", "isMcpOriginated"}]
       76 GETTABLEKS                       R11 R0 K8 ["code"]
       78 SETTABLEKS                       R11 R10 K8 ["code"]
       80 SETTABLEKS                       R4 R10 K12 ["isMcpOriginated"]
       82 NAMECALL                         R7 R7 K14 ["InvokeAsync"]
       84 CALL                             R7 3 1
       85 GETUPVAL                         R8 7
       86 GETTABLEKS                       R8 R8 K9 ["runCode"]
       88 MOVE                             R10 R6
       89 DUPTABLE                         R11 K16 [{"id"}]
       90 GETTABLEKS                       R12 R7 K15 ["id"]
       92 SETTABLEKS                       R12 R11 K15 ["id"]
       94 NAMECALL                         R8 R8 K14 ["InvokeAsync"]
       96 CALL                             R8 3 1
       97 MOVE                             R5 R8
       98 GETTABLEKS                       R6 R5 K17 ["success"]
      100 JUMPIFNOT                        R6 ; [+11]
      101 GETUPVAL                         R6 8
      102 CALL                             R6 0 1
      103 GETTABLEKS                       R8 R5 K18 ["result"]
      105 NAMECALL                         R6 R6 K19 ["addText"]
      107 CALL                             R6 2 1
      108 NAMECALL                         R6 R6 K20 ["build"]
      110 CALL                             R6 1 -1
      111 RETURN                           R6 -1
      112 GETIMPORT                        R6 K22 [error]
      114 GETTABLEKS                       R7 R5 K18 ["result"]
      116 CALL                             R6 1 0
      117 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["environment"]
        3 GETTABLEKS                       R0 R0 K1 ["getStudioPlayState"]
        5 CALL                             R0 0 1
        6 JUMPIF                           R0 ; [+6]
        7 GETUPVAL                         R0 1
        8 GETTABLEKS                       R0 R0 K2 ["Types"]
       10 GETTABLEKS                       R0 R0 K3 ["Edit"]
       12 RETURN                           R0 1
       13 GETUPVAL                         R1 0
       14 GETTABLEKS                       R1 R1 K0 ["environment"]
       16 GETTABLEKS                       R1 R1 K4 ["getFocusedDataModelType"]
       18 CALL                             R1 0 1
       19 GETUPVAL                         R2 1
       20 GETTABLEKS                       R2 R2 K2 ["Types"]
       22 GETTABLEKS                       R2 R2 K5 ["Server"]
       24 JUMPIFNOTEQ                      R1 R2 ; [+7]
       26 GETUPVAL                         R0 1
       27 GETTABLEKS                       R0 R0 K2 ["Types"]
       29 GETTABLEKS                       R0 R0 K5 ["Server"]
       31 RETURN                           R0 1
       32 GETUPVAL                         R0 1
       33 GETTABLEKS                       R0 R0 K2 ["Types"]
       35 GETTABLEKS                       R0 R0 K6 ["Client"]
       37 RETURN                           R0 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R3 K1 ["ExecuteLuau"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_23:
        0 DUPTABLE                         R1 K2 [{"name", "arguments"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["ExecuteLuau"]
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 DUPTABLE                         R2 K6 [{"code", "datamodel_type"}]
        7 GETUPVAL                         R3 1
        8 SETTABLEKS                       R3 R2 K4 ["code"]
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K7 ["environment"]
       13 GETTABLEKS                       R4 R4 K8 ["getStudioPlayState"]
       15 CALL                             R4 0 1
       16 JUMPIF                           R4 ; [+6]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 GETTABLEKS                       R3 R3 K10 ["Edit"]
       22 JUMP                             ; [+24]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K7 ["environment"]
       26 GETTABLEKS                       R4 R4 K11 ["getFocusedDataModelType"]
       28 CALL                             R4 0 1
       29 GETUPVAL                         R5 3
       30 GETTABLEKS                       R5 R5 K9 ["Types"]
       32 GETTABLEKS                       R5 R5 K12 ["Server"]
       34 JUMPIFNOTEQ                      R4 R5 ; [+7]
       36 GETUPVAL                         R3 3
       37 GETTABLEKS                       R3 R3 K9 ["Types"]
       39 GETTABLEKS                       R3 R3 K12 ["Server"]
       41 JUMP                             ; [+5]
       42 GETUPVAL                         R3 3
       43 GETTABLEKS                       R3 R3 K9 ["Types"]
       45 GETTABLEKS                       R3 R3 K13 ["Client"]
       47 SETTABLEKS                       R3 R2 K5 ["datamodel_type"]
       49 SETTABLEKS                       R2 R1 K1 ["arguments"]
       51 RETURN                           R1 1

PROTO_24:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 NEWTABLE                         R2 0 1
        7 MOVE                             R3 R1
        8 SETLIST                          R2 R3 1 [1]
       10 RETURN                           R2 1

PROTO_25:
        0 JUMPIFNOT                        R1 ; [+20]
        1 GETTABLEKS                       R2 R1 K0 ["code"]
        3 JUMPIFNOT                        R2 ; [+17]
        4 GETTABLEKS                       R3 R1 K0 ["code"]
        6 FASTCALL1                        TYPEOF R3 ; [+2]
        7 GETIMPORT                        R2 K2 [typeof]
        9 CALL                             R2 1 1
       10 JUMPIFNOTEQKS                    R2 K3 ["string"] ; [+10]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R3 R1 K0 ["code"]
       15 CALL                             R2 1 1
       16 JUMPIFNOT                        R2 ; [+4]
       17 DUPTABLE                         R3 K7 [{["shouldConfirm"] = True, ["warningMessage"]}]
       18 SETTABLEKS                       R2 R3 K6 ["warningMessage"]
       20 RETURN                           R3 1
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["net"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R2
       16 CAPTURE                          UPVAL U6
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          VAL R3
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U5
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R2
       26 CAPTURE                          UPVAL U7
       27 GETUPVAL                         R5 8
       28 GETTABLEKS                       R5 R5 K2 ["define"]
       30 CALL                             R5 0 1
       31 GETUPVAL                         R7 9
       32 GETTABLEKS                       R7 R7 K3 ["ExecuteLuau"]
       34 NAMECALL                         R5 R5 K4 ["setName"]
       36 CALL                             R5 2 1
       37 GETUPVAL                         R8 1
       38 GETTABLEKS                       R8 R8 K5 ["FFlagAssistantHintMultiEditOverExecLuau"]
       40 JUMPIFNOT                        R8 ; [+2]
       41 GETUPVAL                         R7 10
       42 JUMP                             ; [+1]
       43 LOADK                            R7 K6 ["Executes Luau code in Roblox Studio. Returns the result of the executed code or an error message if the code fails to execute."]
       44 NAMECALL                         R5 R5 K7 ["setDescription"]
       46 CALL                             R5 2 1
       47 LOADK                            R7 K8 ["code"]
       48 DUPTABLE                         R8 K12 [{["type"] = "string", ["description"]}]
       49 GETUPVAL                         R10 1
       50 GETTABLEKS                       R10 R10 K5 ["FFlagAssistantHintMultiEditOverExecLuau"]
       52 JUMPIFNOT                        R10 ; [+2]
       53 LOADK                            R9 K13 ["The Luau code to execute. Must NOT be used to edit script source -- use multi_edit for that."]
       54 JUMP                             ; [+1]
       55 LOADK                            R9 K14 ["The Luau code to execute."]
       56 SETTABLEKS                       R9 R8 K11 ["description"]
       58 NAMECALL                         R5 R5 K15 ["addArgument"]
       60 CALL                             R5 3 1
       61 GETUPVAL                         R6 1
       62 GETTABLEKS                       R6 R6 K16 ["FFlagAssistantExecLuauTimeout"]
       64 JUMPIFNOT                        R6 ; [+24]
       65 LOADK                            R8 K17 ["timeout"]
       66 DUPTABLE                         R9 K19 [{["type"] = "number", ["description"]}]
       67 LOADK                            R10 K20 ["Seconds before the code is stopped with an error. Default %*, max %*."]
       68 LOADN                            R13 300
       69 GETUPVAL                         R14 1
       70 GETTABLEKS                       R14 R14 K21 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       72 FASTCALL2                        MATH_MIN R13 R14 ; [+3]
       74 GETIMPORT                        R12 K24 [math.min]
       76 CALL                             R12 2 1
       77 GETUPVAL                         R13 1
       78 GETTABLEKS                       R13 R13 K21 ["FIntAssistantExecLuauMaxTimeoutSeconds"]
       80 NAMECALL                         R10 R10 K25 ["format"]
       82 CALL                             R10 3 1
       83 SETTABLEKS                       R10 R9 K11 ["description"]
       85 NAMECALL                         R6 R5 K26 ["addOptionalArgument"]
       87 CALL                             R6 3 1
       88 MOVE                             R5 R6
       89 MOVE                             R8 R4
       90 NAMECALL                         R6 R5 K27 ["setHandler"]
       92 CALL                             R6 2 1
       93 LOADK                            R8 K28 ["Execute Luau"]
       94 NAMECALL                         R6 R6 K29 ["setTitle"]
       96 CALL                             R6 2 1
       97 DUPTABLE                         R8 K37 [{["title"] = "Execute Luau", ["readOnlyHint"] = False, ["destructiveHint"] = True, ["idempotentHint"] = False, ["openWorldHint"] = True}]
       98 NAMECALL                         R6 R6 K38 ["setAnnotations"]
      100 CALL                             R6 2 1
      101 NAMECALL                         R6 R6 K39 ["build"]
      103 CALL                             R6 1 1
      104 NEWCLOSURE                       R7 P2
      105 CAPTURE                          VAL R0
      106 CAPTURE                          UPVAL U3
      107 DUPTABLE                         R8 K44 [{["command"] = "run", ["getDescription"], ["runToolChain"]}]
      108 DUPCLOSURE                       R9 K45 [PROTO_22]
      109 CAPTURE                          UPVAL U11
      110 SETTABLEKS                       R9 R8 K42 ["getDescription"]
      112 NEWCLOSURE                       R9 P4
      113 CAPTURE                          UPVAL U9
      114 CAPTURE                          VAL R0
      115 CAPTURE                          UPVAL U3
      116 SETTABLEKS                       R9 R8 K43 ["runToolChain"]
      118 DUPTABLE                         R9 K50 [{"availableDataModelTypes", "definition", "getDescription", "slashCommands", "getPreExecuteWarning"}]
      119 GETUPVAL                         R12 1
      120 GETTABLEKS                       R12 R12 K51 ["EngineFeatureAssistantBridgeStandalone"]
      122 JUMPIFEQKB                       R12 TRUE ; [+2]
      124 LOADB                            R11 0 +1
      125 LOADB                            R11 1
      126 JUMPIFNOT                        R11 ; [+25]
      127 NEWTABLE                         R10 0 4
      129 GETUPVAL                         R11 3
      130 GETTABLEKS                       R11 R11 K52 ["Types"]
      132 GETTABLEKS                       R11 R11 K53 ["Edit"]
      134 GETUPVAL                         R12 3
      135 GETTABLEKS                       R12 R12 K52 ["Types"]
      137 GETTABLEKS                       R12 R12 K54 ["Client"]
      139 GETUPVAL                         R13 3
      140 GETTABLEKS                       R13 R13 K52 ["Types"]
      142 GETTABLEKS                       R13 R13 K55 ["Server"]
      144 GETUPVAL                         R14 3
      145 GETTABLEKS                       R14 R14 K52 ["Types"]
      147 GETTABLEKS                       R14 R14 K56 ["Standalone"]
      149 SETLIST                          R10 R11 4 [1]
      151 JUMP                             ; [+19]
      152 NEWTABLE                         R10 0 3
      154 GETUPVAL                         R11 3
      155 GETTABLEKS                       R11 R11 K52 ["Types"]
      157 GETTABLEKS                       R11 R11 K53 ["Edit"]
      159 GETUPVAL                         R12 3
      160 GETTABLEKS                       R12 R12 K52 ["Types"]
      162 GETTABLEKS                       R12 R12 K54 ["Client"]
      164 GETUPVAL                         R13 3
      165 GETTABLEKS                       R13 R13 K52 ["Types"]
      167 GETTABLEKS                       R13 R13 K55 ["Server"]
      169 SETLIST                          R10 R11 3 [1]
      171 SETTABLEKS                       R10 R9 K46 ["availableDataModelTypes"]
      173 SETTABLEKS                       R6 R9 K47 ["definition"]
      175 GETUPVAL                         R11 1
      176 GETTABLEKS                       R11 R11 K57 ["FFlagAssistantExecLuauYieldHint"]
      178 JUMPIF                           R11 ; [+3]
      179 GETUPVAL                         R11 1
      180 GETTABLEKS                       R11 R11 K58 ["FFlagAssistantExecLuauYieldHintInternal"]
      182 JUMPIFNOT                        R11 ; [+2]
      183 GETUPVAL                         R10 12
      184 JUMP                             ; [+1]
      185 LOADNIL                          R10
      186 SETTABLEKS                       R10 R9 K42 ["getDescription"]
      188 NEWTABLE                         R10 0 1
      190 MOVE                             R11 R8
      191 SETLIST                          R10 R11 1 [1]
      193 SETTABLEKS                       R10 R9 K48 ["slashCommands"]
      195 DUPCLOSURE                       R10 K59 [PROTO_25]
      196 CAPTURE                          UPVAL U13
      197 SETTABLEKS                       R10 R9 K49 ["getPreExecuteWarning"]
      199 RETURN                           R9 1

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
       16 GETTABLEKS                       R4 R0 K8 ["Util"]
       18 GETTABLEKS                       R4 R4 K9 ["CheckCodeSafety"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R0 K8 ["Util"]
       25 GETTABLEKS                       R5 R5 K10 ["CommandExecution"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K8 ["Util"]
       32 GETTABLEKS                       R6 R6 K11 ["DataModelType"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K12 ["Actions"]
       39 GETTABLEKS                       R7 R7 K13 ["ExecuteLuauActions"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R0 K14 ["Remotes"]
       46 GETTABLEKS                       R8 R8 K15 ["ExecuteLuauRemotes"]
       48 CALL                             R7 1 1
       49 GETIMPORT                        R8 K6 [require]
       51 GETTABLEKS                       R9 R0 K16 ["Flags"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K6 [require]
       56 GETTABLEKS                       R10 R0 K8 ["Util"]
       58 GETTABLEKS                       R10 R10 K17 ["NetworkingIdentity"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K6 [require]
       63 GETTABLEKS                       R11 R0 K18 ["Tools"]
       65 GETTABLEKS                       R11 R11 K19 ["ToolTypes"]
       67 CALL                             R10 1 1
       68 GETIMPORT                        R11 K6 [require]
       70 GETTABLEKS                       R12 R0 K20 ["Resources"]
       72 GETTABLEKS                       R12 R12 K21 ["Localization"]
       74 GETTABLEKS                       R12 R12 K22 ["Translator"]
       76 CALL                             R11 1 1
       77 GETTABLEKS                       R12 R2 K8 ["Util"]
       79 GETTABLEKS                       R12 R12 K23 ["ToolBuilder"]
       81 GETTABLEKS                       R13 R2 K8 ["Util"]
       83 GETTABLEKS                       R13 R13 K24 ["ToolResult"]
       85 GETTABLEKS                       R14 R10 K25 ["ToolNames"]
       87 GETTABLEKS                       R15 R14 K26 ["replaceTokens"]
       89 LOADK                            R16 K27 ["Executes a Luau snippet in Roblox Studio (like the command bar / a REPL) and returns the value of the last expression, or an error message if execution fails.\n\nUse this for one-off runtime queries or data model mutations that DO NOT involve editing script source code -- for example: counting or inspecting instances, reading or setting properties, moving / inserting / deleting instances, or running ad-hoc computations against the place.\n\nDO NOT use this tool to edit, create, rename, or refactor the source of any Script, LocalScript, or ModuleScript. For ANY change to script source code -- including creating a new script, inserting or replacing code, renaming identifiers, or applying multiple edits across a file -- use the {ToolNames.MultiEdit} tool instead. {ToolNames.MultiEdit} preserves script identity, supports atomic multi-edit diffs reviewable by the user, and is the only correct tool for source-code authoring. Setting `script.Source = ...` from this tool is NOT a valid substitute and must not be done."]
       90 CALL                             R15 1 1
       91 DUPCLOSURE                       R16 K28 [PROTO_0]
       92 CAPTURE                          VAL R8
       93 CAPTURE                          VAL R15
       94 DUPCLOSURE                       R17 K29 [PROTO_1]
       95 CAPTURE                          VAL R8
       96 DUPCLOSURE                       R18 K30 [PROTO_2]
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R15
       99 DUPCLOSURE                       R19 K31 [PROTO_3]
      100 CAPTURE                          VAL R8
      101 DUPCLOSURE                       R20 K32 [PROTO_4]
      102 CAPTURE                          VAL R8
      103 DUPCLOSURE                       R21 K33 [PROTO_5]
      104 CAPTURE                          VAL R8
      105 DUPCLOSURE                       R22 K34 [PROTO_6]
      106 DUPCLOSURE                       R23 K35 [PROTO_7]
      107 CAPTURE                          VAL R8
      108 DUPCLOSURE                       R24 K36 [PROTO_13]
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R8
      111 DUPCLOSURE                       R25 K37 [PROTO_14]
      112 CAPTURE                          VAL R8
      113 DUPCLOSURE                       R26 K38 [PROTO_26]
      114 CAPTURE                          VAL R7
      115 CAPTURE                          VAL R8
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R5
      118 CAPTURE                          VAL R6
      119 CAPTURE                          VAL R9
      120 CAPTURE                          VAL R24
      121 CAPTURE                          VAL R13
      122 CAPTURE                          VAL R12
      123 CAPTURE                          VAL R14
      124 CAPTURE                          VAL R15
      125 CAPTURE                          VAL R11
      126 CAPTURE                          VAL R18
      127 CAPTURE                          VAL R3
      128 RETURN                           R26 1
