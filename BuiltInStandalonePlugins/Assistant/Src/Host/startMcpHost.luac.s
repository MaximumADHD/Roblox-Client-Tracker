PROTO_0:
        0 JUMPIFNOTEQKS                    R1 K0 ["internal"] ; [+11]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["FFlagAssistantBestPracticesTool"]
        5 JUMPIFNOT                        R3 ; [+4]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["FFlagAssistantBestPracticesToolInternal"]
        9 RETURN                           R2 1
       10 LOADB                            R2 0
       11 RETURN                           R2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantBestPracticesTool"]
       15 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMcpStudioIdRouting"]
        3 JUMPIFNOT                        R1 ; [+7]
        4 FASTCALL1                        TYPEOF R0 ; [+3]
        5 MOVE                             R2 R0
        6 GETIMPORT                        R1 K2 [typeof]
        8 CALL                             R1 1 1
        9 JUMPIFEQKS                       R1 K3 ["table"] ; [+3]
       11 LOADB                            R1 0
       12 RETURN                           R1 1
       13 GETTABLEKS                       R1 R0 K4 ["arguments"]
       15 FASTCALL1                        TYPEOF R1 ; [+3]
       16 MOVE                             R3 R1
       17 GETIMPORT                        R2 K2 [typeof]
       19 CALL                             R2 1 1
       20 JUMPIFNOTEQKS                    R2 K3 ["table"] ; [+5]
       22 GETTABLEKS                       R2 R1 K5 ["studio_id"]
       24 JUMPIFNOTEQKNIL                  R2 ; [+3]
       26 LOADB                            R2 0
       27 RETURN                           R2 1
       28 GETTABLEKS                       R3 R1 K5 ["studio_id"]
       30 GETUPVAL                         R4 1
       31 GETTABLEKS                       R4 R4 K6 ["get"]
       33 CALL                             R4 0 1
       34 GETTABLEKS                       R4 R4 K7 ["getStudioSessionId"]
       36 CALL                             R4 0 1
       37 JUMPIFNOTEQ                      R3 R4 ; [+2]
       39 LOADB                            R2 0 +1
       40 LOADB                            R2 1
       41 RETURN                           R2 1

PROTO_2:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+10]
        8 GETTABLEKS                       R2 R0 K3 ["name"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K4 ["ListRobloxStudios"]
       13 JUMPIFEQ                         R2 R3 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+4]
        7 GETTABLEKS                       R2 R0 K3 ["params"]
        9 JUMP                             ; [+1]
       10 LOADNIL                          R2
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["FFlagAssistantMcpStudioIdRouting"]
       14 JUMPIFNOT                        R4 ; [+7]
       15 FASTCALL1                        TYPEOF R2 ; [+3]
       16 MOVE                             R5 R2
       17 GETIMPORT                        R4 K1 [typeof]
       19 CALL                             R4 1 1
       20 JUMPIFEQKS                       R4 K2 ["table"] ; [+3]
       22 LOADB                            R3 0
       23 JUMP                             ; [+28]
       24 GETTABLEKS                       R4 R2 K5 ["arguments"]
       26 FASTCALL1                        TYPEOF R4 ; [+3]
       27 MOVE                             R6 R4
       28 GETIMPORT                        R5 K1 [typeof]
       30 CALL                             R5 1 1
       31 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+5]
       33 GETTABLEKS                       R5 R4 K6 ["studio_id"]
       35 JUMPIFNOTEQKNIL                  R5 ; [+3]
       37 LOADB                            R3 0
       38 JUMP                             ; [+13]
       39 GETTABLEKS                       R5 R4 K6 ["studio_id"]
       41 GETUPVAL                         R6 1
       42 GETTABLEKS                       R6 R6 K7 ["get"]
       44 CALL                             R6 0 1
       45 GETTABLEKS                       R6 R6 K8 ["getStudioSessionId"]
       47 CALL                             R6 0 1
       48 JUMPIFNOTEQ                      R5 R6 ; [+2]
       50 LOADB                            R3 0 +1
       51 LOADB                            R3 1
       52 JUMPIF                           R3 ; [+18]
       53 LOADB                            R3 0
       54 FASTCALL1                        TYPEOF R2 ; [+3]
       55 MOVE                             R5 R2
       56 GETIMPORT                        R4 K1 [typeof]
       58 CALL                             R4 1 1
       59 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+10]
       61 GETTABLEKS                       R4 R2 K9 ["name"]
       63 GETUPVAL                         R5 2
       64 GETTABLEKS                       R5 R5 K10 ["ListRobloxStudios"]
       66 JUMPIFEQ                         R4 R5 ; [+2]
       68 LOADB                            R3 0 +1
       69 LOADB                            R3 1
       70 JUMPIFNOT                        R3 ; [+5]
       71 GETUPVAL                         R3 3
       72 MOVE                             R4 R0
       73 MOVE                             R5 R1
       74 CALL                             R3 2 -1
       75 RETURN                           R3 -1
       76 GETUPVAL                         R3 4
       77 ADDK                             R3 R3 K11 [1]
       78 SETUPVAL                         R3 4
       79 GETUPVAL                         R3 4
       80 GETUPVAL                         R4 5
       81 LOADB                            R5 0
       82 FASTCALL1                        TYPEOF R2 ; [+3]
       83 MOVE                             R7 R2
       84 GETIMPORT                        R6 K1 [typeof]
       86 CALL                             R6 1 1
       87 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+10]
       89 GETTABLEKS                       R6 R2 K9 ["name"]
       91 GETUPVAL                         R7 2
       92 GETTABLEKS                       R7 R7 K12 ["OpenPlace"]
       94 JUMPIFEQ                         R6 R7 ; [+2]
       96 LOADB                            R5 0 +1
       97 LOADB                            R5 1
       98 GETUPVAL                         R6 6
       99 SETTABLE                         R5 R6 R3
      100 GETUPVAL                         R7 3
      101 MOVE                             R8 R0
      102 MOVE                             R9 R1
      103 FASTPCALL                        pcall 3 ; [+2]
      104 GETIMPORT                        R6 K14 [pcall]
      106 CALL                             R6 3 2
      107 GETUPVAL                         R8 5
      108 JUMPIFNOTEQ                      R4 R8 ; [+14]
      110 GETUPVAL                         R8 6
      111 LOADNIL                          R9
      112 SETTABLE                         R9 R8 R3
      113 JUMPIFNOT                        R5 ; [+5]
      114 GETIMPORT                        R8 K17 [os.clock]
      116 CALL                             R8 0 1
      117 SETUPVAL                         R8 7
      118 JUMP                             ; [+4]
      119 GETIMPORT                        R8 K17 [os.clock]
      121 CALL                             R8 0 1
      122 SETUPVAL                         R8 8
      123 JUMPIF                           R6 ; [+5]
      124 GETIMPORT                        R8 K19 [error]
      126 MOVE                             R9 R7
      127 LOADN                            R10 0
      128 CALL                             R8 2 0
      129 RETURN                           R7 1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          UPVAL U7
       10 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 ADDK                             R0 R0 K0 [1]
        2 SETUPVAL                         R0 0
        3 GETIMPORT                        R0 K3 [table.clear]
        5 GETUPVAL                         R1 1
        6 CALL                             R0 1 0
        7 LOADNIL                          R0
        8 SETUPVAL                         R0 2
        9 LOADNIL                          R0
       10 SETUPVAL                         R0 3
       11 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOT                        R0 ; [+2]
        1 GETUPVAL                         R1 0
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 1
        4 RETURN                           R1 1

PROTO_7:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R0 ; [+17]
        3 LOADB                            R2 0
        4 GETUPVAL                         R4 0
        5 SUB                              R3 R4 R0
        6 LOADN                            R4 1
        7 JUMPIFNOTLT                      R3 R4 ; [+11]
        9 GETUPVAL                         R3 1
       10 JUMPIFNOT                        R1 ; [+2]
       11 GETUPVAL                         R5 2
       12 JUMP                             ; [+1]
       13 GETUPVAL                         R5 3
       14 ADDK                             R4 R5 K0 [1]
       15 JUMPIFLT                         R3 R4 ; [+2]
       17 LOADB                            R2 0 +1
       18 LOADB                            R2 1
       19 RETURN                           R2 1

PROTO_8:
        0 GETIMPORT                        R2 K2 [os.clock]
        2 CALL                             R2 0 1
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R0
        6 GETIMPORT                        R4 K2 [os.clock]
        8 CALL                             R4 0 1
        9 SUB                              R5 R4 R2
       10 NEWCLOSURE                       R6 P1
       11 CAPTURE                          VAL R4
       12 CAPTURE                          VAL R5
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R0
       15 GETUPVAL                         R8 0
       16 LOADB                            R7 0
       17 JUMPIFEQKNIL                     R8 ; [+11]
       19 LOADB                            R7 0
       20 SUB                              R9 R4 R8
       21 LOADN                            R10 1
       22 JUMPIFNOTLT                      R9 R10 ; [+6]
       24 ADDK                             R9 R1 K3 [1]
       25 JUMPIFLT                         R5 R9 ; [+2]
       27 LOADB                            R7 0 +1
       28 LOADB                            R7 1
       29 JUMPIF                           R7 ; [+14]
       30 GETUPVAL                         R8 1
       31 LOADB                            R7 0
       32 JUMPIFEQKNIL                     R8 ; [+11]
       34 LOADB                            R7 0
       35 SUB                              R9 R4 R8
       36 LOADN                            R10 1
       37 JUMPIFNOTLT                      R9 R10 ; [+6]
       39 ADDK                             R9 R0 K3 [1]
       40 JUMPIFLT                         R5 R9 ; [+2]
       42 LOADB                            R7 0 +1
       43 LOADB                            R7 1
       44 LOADB                            R8 0
       45 GETUPVAL                         R9 2
       46 LOADNIL                          R10
       47 LOADNIL                          R11
       48 FORGPREP                         R9
       49 JUMPIFNOT                        R13 ; [+2]
       50 MOVE                             R14 R1
       51 JUMP                             ; [+1]
       52 MOVE                             R14 R0
       53 JUMPIFNOTLT                      R5 R14 ; [+3]
       55 LOADB                            R8 1
       56 JUMP                             ; [+2]
       57 FORGLOOP                         R9 2 ; [-9]
       59 JUMPIF                           R7 ; [+2]
       60 JUMPIF                           R8 ; [+1]
       61 RETURN                           R0 0
       62 GETIMPORT                        R9 K6 [task.wait]
       64 LOADK                            R10 K7 [0.1]
       65 CALL                             R9 1 0
       66 JUMPBACK                         ; [-61]
       67 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagSkipExternalToolsNoDebugMode"]
        3 JUMPIFNOT                        R2 ; [+6]
        4 GETUPVAL                         R4 1
        5 GETTABLE                         R3 R4 R0
        6 NOT                              R2 R3
        7 JUMPIFNOT                        R2 ; [+2]
        8 MOVE                             R2 R1
        9 CALL                             R2 0 1
       10 RETURN                           R2 1

PROTO_10:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_11:
        0 JUMPIF                           R1 ; [+3]
        1 NEWTABLE                         R2 0 0
        3 RETURN                           R2 1
        4 NEWTABLE                         R2 0 0
        6 MOVE                             R3 R0
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETTABLEKS                       R9 R7 K0 ["name"]
       12 GETTABLE                         R8 R1 R9
       13 JUMPIFNOT                        R8 ; [+7]
       14 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       16 MOVE                             R9 R2
       17 MOVE                             R10 R7
       18 GETIMPORT                        R8 K3 [table.insert]
       20 CALL                             R8 2 0
       21 FORGLOOP                         R3 2 ; [-12]
       23 RETURN                           R2 1

PROTO_12:
        0 JUMPIF                           R1 ; [+1]
        1 RETURN                           R0 1
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R3 R1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 LOADB                            R8 1
        9 SETTABLE                         R8 R2 R7
       10 FORGLOOP                         R3 2 ; [-3]
       12 NEWTABLE                         R3 0 0
       14 MOVE                             R4 R0
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 FORGPREP                         R4
       18 GETTABLEKS                       R10 R8 K0 ["name"]
       20 GETTABLE                         R9 R2 R10
       21 JUMPIF                           R9 ; [+7]
       22 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       24 MOVE                             R10 R3
       25 MOVE                             R11 R8
       26 GETIMPORT                        R9 K3 [table.insert]
       28 CALL                             R9 2 0
       29 FORGLOOP                         R4 2 ; [-12]
       31 RETURN                           R3 1

PROTO_13:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 GETIMPORT                        R3 K4 [table.move]
        6 MOVE                             R4 R1
        7 LOADN                            R5 1
        8 LENGTH                           R6 R1
        9 LENGTH                           R8 R2
       10 ADDK                             R7 R8 K5 [1]
       11 MOVE                             R8 R2
       12 CALL                             R3 5 0
       13 RETURN                           R2 1

PROTO_14:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R3 R1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETTABLE                         R8 R2 R7
        9 JUMPIFNOTEQKNIL                  R8 ; [+3]
       11 LOADB                            R8 1
       12 SETTABLE                         R8 R2 R7
       13 FORGLOOP                         R3 2 ; [-6]
       15 RETURN                           R2 1

PROTO_15:
        0 JUMPIF                           R1 ; [+3]
        1 NEWTABLE                         R2 0 0
        3 RETURN                           R2 1
        4 NEWTABLE                         R2 0 0
        6 MOVE                             R3 R1
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 LOADB                            R8 1
       11 SETTABLE                         R8 R2 R7
       12 FORGLOOP                         R3 2 ; [-3]
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R0
       16 MOVE                             R5 R2
       17 CALL                             R3 2 1
       18 RETURN                           R3 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getDefinitions"]
        3 CALL                             R0 0 1
        4 NEWTABLE                         R1 0 0
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETUPVAL                         R8 1
       11 GETTABLEKS                       R9 R6 K1 ["name"]
       13 GETTABLE                         R7 R8 R9
       14 GETTABLEKS                       R7 R7 K2 ["external"]
       16 JUMPIFNOT                        R7 ; [+7]
       17 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       19 MOVE                             R8 R1
       20 MOVE                             R9 R6
       21 GETIMPORT                        R7 K5 [table.insert]
       23 CALL                             R7 2 0
       24 FORGLOOP                         R2 2 ; [-15]
       26 RETURN                           R1 1

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getDefinitions"]
        3 CALL                             R0 0 1
        4 NEWTABLE                         R1 0 0
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETUPVAL                         R8 1
       11 GETTABLEKS                       R9 R6 K1 ["name"]
       13 GETTABLE                         R7 R8 R9
       14 GETTABLEKS                       R7 R7 K2 ["internal"]
       16 JUMPIFNOT                        R7 ; [+7]
       17 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       19 MOVE                             R8 R1
       20 MOVE                             R9 R6
       21 GETIMPORT                        R7 K5 [table.insert]
       23 CALL                             R7 2 0
       24 FORGLOOP                         R2 2 ; [-15]
       26 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["checkAndGetTargetDataModel"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["args"]
        6 GETTABLEKS                       R1 R1 K2 ["datamodel_type"]
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R3 3
       10 CALL                             R0 3 -1
       11 RETURN                           R0 -1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETUPVAL                         R5 2
        3 DUPTABLE                         R6 K3 [{"name", "args", "meta"}]
        4 SETTABLEKS                       R0 R6 K0 ["name"]
        6 SETTABLEKS                       R1 R6 K1 ["args"]
        8 SETTABLEKS                       R2 R6 K2 ["meta"]
       10 CALL                             R4 2 -1
       11 CALL                             R3 -1 -1
       12 RETURN                           R3 -1

PROTO_20:
        0 GETTABLEKS                       R1 R0 K0 ["isInternal"]
        2 JUMPIFNOT                        R1 ; [+24]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R3 R0 K1 ["name"]
        6 GETTABLE                         R1 R2 R3
        7 JUMPIFNOT                        R1 ; [+19]
        8 GETUPVAL                         R1 1
        9 CALL                             R1 0 1
       10 LOADK                            R3 K2 ["Tool is not available: %*"]
       11 GETTABLEKS                       R5 R0 K1 ["name"]
       13 NAMECALL                         R3 R3 K3 ["format"]
       15 CALL                             R3 2 1
       16 NAMECALL                         R1 R1 K4 ["addText"]
       18 CALL                             R1 2 1
       19 LOADB                            R3 1
       20 NAMECALL                         R1 R1 K5 ["setError"]
       22 CALL                             R1 2 1
       23 NAMECALL                         R1 R1 K6 ["build"]
       25 CALL                             R1 1 -1
       26 RETURN                           R1 -1
       27 GETUPVAL                         R1 2
       28 GETTABLEKS                       R1 R1 K7 ["FFlagFixTargetIsNotReachable"]
       30 JUMPIFNOT                        R1 ; [+30]
       31 GETUPVAL                         R2 3
       32 GETTABLEKS                       R3 R0 K1 ["name"]
       34 GETTABLE                         R1 R2 R3
       35 JUMPIF                           R1 ; [+25]
       36 GETUPVAL                         R1 4
       37 GETTABLEKS                       R1 R1 K8 ["getFocusedDataModelType"]
       39 CALL                             R1 0 1
       40 GETUPVAL                         R2 5
       41 GETTABLEKS                       R2 R2 K9 ["Types"]
       43 GETTABLEKS                       R2 R2 K10 ["Unknown"]
       45 JUMPIFNOTEQ                      R1 R2 ; [+15]
       47 GETUPVAL                         R2 1
       48 CALL                             R2 0 1
       49 LOADK                            R4 K11 ["Place is not open"]
       50 NAMECALL                         R2 R2 K4 ["addText"]
       52 CALL                             R2 2 1
       53 LOADB                            R4 1
       54 NAMECALL                         R2 R2 K5 ["setError"]
       56 CALL                             R2 2 1
       57 NAMECALL                         R2 R2 K6 ["build"]
       59 CALL                             R2 1 -1
       60 RETURN                           R2 -1
       61 GETUPVAL                         R2 6
       62 GETTABLEKS                       R2 R2 K12 ["getHandler"]
       64 GETTABLEKS                       R3 R0 K1 ["name"]
       66 FASTPCALL                        pcall 2 ; [+2]
       67 GETIMPORT                        R1 K14 [pcall]
       69 CALL                             R1 2 2
       70 JUMPIF                           R1 ; [+44]
       71 LOADB                            R3 0
       72 GETTABLEKS                       R4 R0 K1 ["name"]
       74 GETUPVAL                         R5 7
       75 GETTABLEKS                       R5 R5 K15 ["ListRobloxStudios"]
       77 JUMPIFNOTEQ                      R4 R5 ; [+5]
       79 GETUPVAL                         R4 2
       80 GETTABLEKS                       R4 R4 K16 ["FFlagAssistantMcpListStudiosTool"]
       82 NOT                              R3 R4
       83 JUMPIF                           R3 ; [+12]
       84 GETIMPORT                        R4 K18 [warn]
       86 LOADK                            R5 K19 ["[startMcpHost] Failed to get handler for tool:"]
       87 GETTABLEKS                       R6 R0 K1 ["name"]
       89 LOADK                            R7 K20 [":"]
       90 FASTCALL1                        TOSTRING R2 ; [+3]
       91 MOVE                             R9 R2
       92 GETIMPORT                        R8 K22 [tostring]
       94 CALL                             R8 1 1
       95 CALL                             R4 4 0
       96 GETUPVAL                         R4 1
       97 CALL                             R4 0 1
       98 LOADK                            R6 K23 ["Tool handler not found: %*"]
       99 GETTABLEKS                       R8 R0 K1 ["name"]
      101 NAMECALL                         R6 R6 K3 ["format"]
      103 CALL                             R6 2 1
      104 NAMECALL                         R4 R4 K4 ["addText"]
      106 CALL                             R4 2 1
      107 LOADB                            R6 1
      108 NAMECALL                         R4 R4 K5 ["setError"]
      110 CALL                             R4 2 1
      111 NAMECALL                         R4 R4 K6 ["build"]
      113 CALL                             R4 1 -1
      114 RETURN                           R4 -1
      115 GETTABLEKS                       R3 R0 K24 ["meta"]
      117 GETUPVAL                         R4 8
      118 GETTABLEKS                       R4 R4 K25 ["getToolAvailableDataModelTypes"]
      120 GETTABLEKS                       R5 R0 K1 ["name"]
      122 CALL                             R4 1 1
      123 NEWCLOSURE                       R6 P0
      124 CAPTURE                          UPVAL U9
      125 CAPTURE                          VAL R0
      126 CAPTURE                          VAL R4
      127 CAPTURE                          REF R3
      128 FASTPCALL                        pcall 1 ; [+2]
      129 GETIMPORT                        R5 K14 [pcall]
      131 CALL                             R5 1 2
      132 JUMPIF                           R5 ; [+19]
      133 GETUPVAL                         R7 1
      134 CALL                             R7 0 1
      135 FASTCALL1                        TOSTRING R6 ; [+3]
      136 MOVE                             R10 R6
      137 GETIMPORT                        R9 K22 [tostring]
      139 CALL                             R9 1 1
      140 NAMECALL                         R7 R7 K4 ["addText"]
      142 CALL                             R7 2 1
      143 LOADB                            R9 1
      144 NAMECALL                         R7 R7 K5 ["setError"]
      146 CALL                             R7 2 1
      147 NAMECALL                         R7 R7 K6 ["build"]
      149 CALL                             R7 1 -1
      150 CLOSEUPVALS                      R3
      151 RETURN                           R7 -1
      152 MOVE                             R7 R3
      153 JUMPIF                           R7 ; [+2]
      154 NEWTABLE                         R7 0 0
      156 SETTABLEKS                       R6 R7 K26 ["targetDataModel"]
      158 MOVE                             R3 R7
      159 GETUPVAL                         R8 10
      160 GETTABLEKS                       R9 R0 K27 ["extra"]
      162 DUPTABLE                         R10 K30 [{"listTools", "callTool"}]
      163 GETTABLEKS                       R11 R0 K28 ["listTools"]
      165 SETTABLEKS                       R11 R10 K28 ["listTools"]
      167 NEWCLOSURE                       R11 P1
      168 CAPTURE                          UPVAL U11
      169 CAPTURE                          UPVAL U10
      170 CAPTURE                          VAL R0
      171 SETTABLEKS                       R11 R10 K29 ["callTool"]
      173 CALL                             R8 2 1
      174 GETUPVAL                         R9 12
      175 GETTABLEKS                       R9 R9 K31 ["tryRunAsync"]
      177 DUPTABLE                         R10 K35 [{"toolName", "handler", "args", "meta", "extra"}]
      178 GETTABLEKS                       R11 R0 K1 ["name"]
      180 SETTABLEKS                       R11 R10 K32 ["toolName"]
      182 SETTABLEKS                       R2 R10 K33 ["handler"]
      184 GETTABLEKS                       R11 R0 K34 ["args"]
      186 SETTABLEKS                       R11 R10 K34 ["args"]
      188 SETTABLEKS                       R3 R10 K24 ["meta"]
      190 SETTABLEKS                       R8 R10 K27 ["extra"]
      192 CALL                             R9 1 1
      193 JUMPIFNOT                        R9 ; [+2]
      194 CLOSEUPVALS                      R3
      195 RETURN                           R9 1
      196 MOVE                             R11 R2
      197 GETTABLEKS                       R12 R0 K34 ["args"]
      199 MOVE                             R13 R3
      200 MOVE                             R14 R8
      201 FASTPCALL                        pcall 4 ; [+2]
      202 GETIMPORT                        R10 K14 [pcall]
      204 CALL                             R10 4 2
      205 JUMPIF                           R10 ; [+31]
      206 GETIMPORT                        R12 K18 [warn]
      208 LOADK                            R13 K36 ["[startMcpHost] Tool handler error for"]
      209 GETTABLEKS                       R14 R0 K1 ["name"]
      211 LOADK                            R15 K20 [":"]
      212 FASTCALL1                        TOSTRING R11 ; [+3]
      213 MOVE                             R17 R11
      214 GETIMPORT                        R16 K22 [tostring]
      216 CALL                             R16 1 1
      217 CALL                             R12 4 0
      218 GETUPVAL                         R12 1
      219 CALL                             R12 0 1
      220 FASTCALL1                        TOSTRING R11 ; [+3]
      221 MOVE                             R15 R11
      222 GETIMPORT                        R14 K22 [tostring]
      224 CALL                             R14 1 1
      225 NAMECALL                         R12 R12 K4 ["addText"]
      227 CALL                             R12 2 1
      228 LOADB                            R14 1
      229 NAMECALL                         R12 R12 K5 ["setError"]
      231 CALL                             R12 2 1
      232 NAMECALL                         R12 R12 K6 ["build"]
      234 CALL                             R12 1 -1
      235 CLOSEUPVALS                      R3
      236 RETURN                           R12 -1
      237 CLOSEUPVALS                      R3
      238 RETURN                           R11 1

PROTO_21:
        0 GETTABLEKS                       R1 R0 K0 ["name"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["getToolAvailableDataModelTypes"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+3]
        8 LENGTH                           R3 R2
        9 JUMPIFNOTEQKN                    R3 K2 [0] ; [+2]
       11 RETURN                           R0 1
       12 NEWTABLE                         R3 0 0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K3 ["get"]
       17 CALL                             R4 0 1
       18 GETTABLEKS                       R4 R4 K4 ["hasInternalPermission"]
       20 CALL                             R4 0 1
       21 MOVE                             R5 R2
       22 LOADNIL                          R6
       23 LOADNIL                          R7
       24 FORGPREP                         R5
       25 GETUPVAL                         R10 2
       26 GETTABLEKS                       R10 R10 K5 ["Types"]
       28 GETTABLEKS                       R10 R10 K6 ["Standalone"]
       30 JUMPIFNOTEQ                      R9 R10 ; [+2]
       32 JUMPIFNOT                        R4 ; [+7]
       33 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       35 MOVE                             R11 R3
       36 MOVE                             R12 R9
       37 GETIMPORT                        R10 K9 [table.insert]
       39 CALL                             R10 2 0
       40 FORGLOOP                         R5 2 ; [-16]
       42 LENGTH                           R5 R3
       43 JUMPIFNOTEQKN                    R5 K2 [0] ; [+2]
       45 RETURN                           R0 1
       46 GETUPVAL                         R5 3
       47 MOVE                             R6 R0
       48 DUPTABLE                         R7 K14 [{[1] = "datamodel_type", ["required"] = True, ["schema"]}]
       49 DUPTABLE                         R8 K19 [{["type"] = "string", ["enum"], ["description"]}]
       50 SETTABLEKS                       R3 R8 K17 ["enum"]
       52 LOADK                            R9 K20 ["The target datamodel to operate on, the tool can only be performed in those datamodel types. call %* to get current available datamodel types. if the target datamodel is not available in current mode, consider using %* to switch to the desired mode and then use the tools. This is a required argument."]
       53 GETUPVAL                         R11 4
       54 GETTABLEKS                       R11 R11 K21 ["GetStudioState"]
       56 GETUPVAL                         R12 4
       57 GETTABLEKS                       R12 R12 K22 ["StartStopPlay"]
       59 NAMECALL                         R9 R9 K23 ["format"]
       61 CALL                             R9 3 1
       62 SETTABLEKS                       R9 R8 K18 ["description"]
       64 SETTABLEKS                       R8 R7 K13 ["schema"]
       66 CALL                             R5 2 -1
       67 RETURN                           R5 -1

PROTO_22:
        0 GETTABLEKS                       R1 R0 K0 ["name"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["ListRobloxStudios"]
        5 JUMPIFNOTEQ                      R1 R2 ; [+2]
        7 RETURN                           R0 1
        8 GETUPVAL                         R1 1
        9 MOVE                             R2 R0
       10 DUPTABLE                         R3 K6 [{[1] = "studio_id", ["required"] = True, ["schema"]}]
       11 DUPTABLE                         R4 K10 [{["type"] = "string", ["description"]}]
       12 LOADK                            R5 K11 ["Selects Roblox Studio instance, use the %* tool to get available instances"]
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K1 ["ListRobloxStudios"]
       16 NAMECALL                         R5 R5 K12 ["format"]
       18 CALL                             R5 2 1
       19 SETTABLEKS                       R5 R4 K9 ["description"]
       21 SETTABLEKS                       R4 R3 K5 ["schema"]
       23 CALL                             R1 2 -1
       24 RETURN                           R1 -1

PROTO_23:
        0 JUMPIFEQKNIL                     R0 ; [+5]
        2 GETTABLEKS                       R2 R0 K0 ["studio_id"]
        4 JUMPIFNOTEQKNIL                  R2 ; [+4]
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 RETURN                           R2 2
        9 GETTABLEKS                       R2 R0 K0 ["studio_id"]
       11 JUMPIFEQ                         R2 R1 ; [+16]
       13 LOADNIL                          R2
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K1 ["reject"]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K2 ["newMcpError"]
       20 LOADN                            R5 -32010
       21 LOADK                            R6 K3 ["Client proxy is out of date, restart to update"]
       22 DUPTABLE                         R7 K5 [{"studioSessionId"}]
       23 SETTABLEKS                       R1 R7 K4 ["studioSessionId"]
       25 CALL                             R4 3 -1
       26 CALL                             R3 -1 -1
       27 RETURN                           R2 -1
       28 GETIMPORT                        R2 K8 [table.clone]
       30 MOVE                             R3 R0
       31 CALL                             R2 1 1
       32 LOADNIL                          R3
       33 SETTABLEKS                       R3 R2 K0 ["studio_id"]
       35 MOVE                             R3 R2
       36 LOADNIL                          R4
       37 RETURN                           R3 2

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantLogUnifiedActivitySessionId"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["get"]
        9 CALL                             R2 0 1
       10 GETTABLEKS                       R2 R2 K2 ["reportMcpToolCallAsync"]
       12 MOVE                             R3 R0
       13 FASTPCALL                        pcall 2 ; [+2]
       14 GETIMPORT                        R1 K4 [pcall]
       16 CALL                             R1 2 2
       17 JUMPIFNOT                        R1 ; [+2]
       18 MOVE                             R3 R2
       19 RETURN                           R3 1
       20 LOADNIL                          R3
       21 RETURN                           R3 1

PROTO_25:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETUPVAL                         R7 0
        5 GETTABLEKS                       R7 R7 K0 ["getToolGetDescriptionFunction"]
        7 GETTABLEKS                       R8 R6 K1 ["name"]
        9 CALL                             R7 1 1
       10 JUMPIFNOT                        R7 ; [+13]
       11 MOVE                             R8 R7
       12 MOVE                             R9 R1
       13 CALL                             R8 1 1
       14 JUMPIFNOT                        R8 ; [+9]
       15 FASTCALL1                        TYPEOF R8 ; [+3]
       16 MOVE                             R10 R8
       17 GETIMPORT                        R9 K3 [typeof]
       19 CALL                             R9 1 1
       20 JUMPIFNOTEQKS                    R9 K4 ["string"] ; [+3]
       22 SETTABLEKS                       R8 R6 K5 ["description"]
       24 FORGLOOP                         R2 2 ; [-21]
       26 GETUPVAL                         R2 1
       27 GETTABLEKS                       R2 R2 K6 ["applyToListedTools"]
       29 MOVE                             R3 R0
       30 CALL                             R2 1 0
       31 RETURN                           R0 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["structuredContent"]
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 1
        5 GETTABLEKS                       R2 R0 K1 ["content"]
        7 FASTCALL1                        TYPEOF R2 ; [+2]
        8 GETIMPORT                        R1 K3 [typeof]
       10 CALL                             R1 1 1
       11 JUMPIFNOTEQKS                    R1 K4 ["table"] ; [+35]
       13 GETTABLEKS                       R1 R0 K1 ["content"]
       15 LOADNIL                          R2
       16 LOADNIL                          R3
       17 FORGPREP                         R1
       18 FASTCALL1                        TYPEOF R5 ; [+3]
       19 MOVE                             R7 R5
       20 GETIMPORT                        R6 K3 [typeof]
       22 CALL                             R6 1 1
       23 JUMPIFNOTEQKS                    R6 K4 ["table"] ; [+21]
       25 GETTABLEKS                       R6 R5 K5 ["type"]
       27 JUMPIFNOTEQKS                    R6 K6 ["text"] ; [+17]
       29 GETTABLEKS                       R7 R5 K6 ["text"]
       31 FASTCALL1                        TYPEOF R7 ; [+2]
       32 GETIMPORT                        R6 K3 [typeof]
       34 CALL                             R6 1 1
       35 JUMPIFNOTEQKS                    R6 K7 ["string"] ; [+9]
       37 GETTABLEKS                       R6 R5 K6 ["text"]
       39 JUMPIFEQKS                       R6 K8 [""] ; [+5]
       41 LOADNIL                          R6
       42 SETTABLEKS                       R6 R0 K0 ["structuredContent"]
       44 RETURN                           R0 1
       45 FORGLOOP                         R1 2 ; [-28]
       47 RETURN                           R0 1

PROTO_27:
        0 JUMPIF                           R0 ; [+6]
        1 DUPTABLE                         R1 K1 [{"tools"}]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 SETTABLEKS                       R2 R1 K0 ["tools"]
        6 RETURN                           R1 1
        7 LOADNIL                          R1
        8 GETTABLEKS                       R2 R0 K2 ["useInternalToolDefinitions"]
       10 JUMPIFNOT                        R2 ; [+4]
       11 GETUPVAL                         R2 0
       12 CALL                             R2 0 1
       13 MOVE                             R1 R2
       14 JUMP                             ; [+5]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K3 ["getDefinitions"]
       18 CALL                             R2 0 1
       19 MOVE                             R1 R2
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K4 ["FFlagDebugAssistantEval"]
       23 JUMPIFNOT                        R2 ; [+13]
       24 GETUPVAL                         R2 3
       25 GETTABLEKS                       R2 R2 K5 ["getIsEvaluationRunning"]
       27 CALL                             R2 0 1
       28 JUMPIFNOT                        R2 ; [+8]
       29 GETUPVAL                         R2 4
       30 MOVE                             R3 R1
       31 GETUPVAL                         R4 3
       32 GETTABLEKS                       R4 R4 K6 ["getDisabledTools"]
       34 CALL                             R4 0 -1
       35 CALL                             R2 -1 1
       36 MOVE                             R1 R2
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K7 ["FFlagAssistantFixToolDisappear"]
       40 JUMPIFNOT                        R2 ; [+35]
       41 GETTABLEKS                       R2 R0 K8 ["includeDisabledTools"]
       43 JUMPIF                           R2 ; [+32]
       44 GETUPVAL                         R2 5
       45 JUMPIFNOT                        R2 ; [+30]
       46 GETTABLEKS                       R3 R0 K9 ["isSubagent"]
       48 JUMPIFNOT                        R3 ; [+21]
       49 GETUPVAL                         R3 5
       50 GETUPVAL                         R4 6
       51 GETTABLEKS                       R4 R4 K10 ["SubagentOnlyTools"]
       53 GETIMPORT                        R5 K13 [table.clone]
       55 MOVE                             R6 R3
       56 CALL                             R5 1 1
       57 MOVE                             R2 R5
       58 MOVE                             R5 R4
       59 LOADNIL                          R6
       60 LOADNIL                          R7
       61 FORGPREP                         R5
       62 GETTABLE                         R10 R2 R9
       63 JUMPIFNOTEQKNIL                  R10 ; [+3]
       65 LOADB                            R10 1
       66 SETTABLE                         R10 R2 R9
       67 FORGLOOP                         R5 2 ; [-6]
       69 JUMP                             ; [+1]
       70 GETUPVAL                         R2 5
       71 GETUPVAL                         R3 7
       72 MOVE                             R4 R1
       73 MOVE                             R5 R2
       74 CALL                             R3 2 1
       75 MOVE                             R1 R3
       76 GETTABLEKS                       R2 R0 K14 ["assistantMode"]
       78 JUMPIFNOT                        R2 ; [+33]
       79 GETUPVAL                         R2 6
       80 GETTABLEKS                       R2 R2 K15 ["modeAllowlist"]
       82 GETTABLEKS                       R3 R0 K14 ["assistantMode"]
       84 CALL                             R2 1 1
       85 GETTABLEKS                       R3 R0 K9 ["isSubagent"]
       87 JUMPIFNOT                        R3 ; [+19]
       88 JUMPIFNOT                        R2 ; [+18]
       89 MOVE                             R3 R2
       90 GETUPVAL                         R4 6
       91 GETTABLEKS                       R4 R4 K10 ["SubagentOnlyTools"]
       93 GETIMPORT                        R5 K13 [table.clone]
       95 MOVE                             R6 R3
       96 CALL                             R5 1 1
       97 MOVE                             R2 R5
       98 GETIMPORT                        R5 K17 [table.move]
      100 MOVE                             R6 R4
      101 LOADN                            R7 1
      102 LENGTH                           R8 R4
      103 LENGTH                           R10 R2
      104 ADDK                             R9 R10 K18 [1]
      105 MOVE                             R10 R2
      106 CALL                             R5 5 0
      107 GETUPVAL                         R3 8
      108 MOVE                             R4 R1
      109 MOVE                             R5 R2
      110 CALL                             R3 2 1
      111 MOVE                             R1 R3
      112 GETUPVAL                         R2 2
      113 GETTABLEKS                       R2 R2 K19 ["FFlagAssistantMultiPlayerAgents"]
      115 JUMPIFNOT                        R2 ; [+27]
      116 GETTABLEKS                       R2 R0 K20 ["isMultiPlayerClientAgent"]
      118 JUMPIFNOT                        R2 ; [+24]
      119 GETUPVAL                         R2 8
      120 MOVE                             R3 R1
      121 GETUPVAL                         R4 6
      122 GETTABLEKS                       R4 R4 K21 ["MultiPlayerTestTools"]
      124 CALL                             R2 2 1
      125 MOVE                             R1 R2
      126 GETTABLEKS                       R2 R0 K22 ["isMultiPlayerClientAgentRunning"]
      128 JUMPIF                           R2 ; [+14]
      129 GETUPVAL                         R2 4
      130 MOVE                             R3 R1
      131 NEWTABLE                         R4 0 2
      133 GETUPVAL                         R5 9
      134 GETTABLEKS                       R5 R5 K23 ["MultiPlayerAgentsCommunication"]
      136 GETUPVAL                         R6 9
      137 GETTABLEKS                       R6 R6 K24 ["WaitForMultiPlayerAgentsCommunication"]
      139 SETLIST                          R4 R5 2 [1]
      141 CALL                             R2 2 1
      142 MOVE                             R1 R2
      143 NEWTABLE                         R2 0 0
      145 MOVE                             R3 R1
      146 LOADNIL                          R4
      147 LOADNIL                          R5
      148 FORGPREP                         R3
      149 GETUPVAL                         R8 10
      150 MOVE                             R9 R7
      151 CALL                             R8 1 1
      152 GETUPVAL                         R9 11
      153 GETTABLEKS                       R9 R9 K25 ["patchDefinitionWithAsyncArg"]
      155 MOVE                             R10 R8
      156 CALL                             R9 1 1
      157 MOVE                             R8 R9
      158 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
      160 MOVE                             R10 R2
      161 MOVE                             R11 R8
      162 GETIMPORT                        R9 K27 [table.insert]
      164 CALL                             R9 2 0
      165 FORGLOOP                         R3 2 ; [-17]
      167 MOVE                             R1 R2
      168 GETUPVAL                         R3 12
      169 MOVE                             R4 R1
      170 DUPTABLE                         R5 K31 [{["internal"] = True, ["useScreenCaptureSubagent"]}]
      171 GETTABLEKS                       R7 R0 K2 ["useInternalToolDefinitions"]
      173 JUMPIFNOT                        R7 ; [+2]
      174 LOADB                            R6 1
      175 JUMP                             ; [+1]
      176 LOADB                            R6 0
      177 SETTABLEKS                       R6 R5 K30 ["useScreenCaptureSubagent"]
      179 CALL                             R3 2 0
      180 DUPTABLE                         R3 K1 [{"tools"}]
      181 SETTABLEKS                       R1 R3 K0 ["tools"]
      183 RETURN                           R3 1

PROTO_28:
        0 DUPTABLE                         R0 K1 [{"message"}]
        1 LOADK                            R2 K2 ["pong from "]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K3 ["_serverInfo"]
        5 GETTABLEKS                       R3 R3 K4 ["name"]
        7 CONCAT                           R1 R2 R3
        8 SETTABLEKS                       R1 R0 K0 ["message"]
       10 RETURN                           R0 1

PROTO_29:
        0 LOADNIL                          R2
        1 GETTABLEKS                       R3 R0 K0 ["params"]
        3 JUMPIFNOT                        R3 ; [+9]
        4 GETTABLEKS                       R3 R0 K0 ["params"]
        6 GETTABLEKS                       R3 R3 K1 ["_meta"]
        8 JUMPIFNOT                        R3 ; [+4]
        9 GETTABLEKS                       R3 R0 K0 ["params"]
       11 GETTABLEKS                       R2 R3 K1 ["_meta"]
       13 JUMPIF                           R2 ; [+2]
       14 NEWTABLE                         R2 0 0
       16 LOADB                            R3 1
       17 SETTABLEKS                       R3 R2 K2 ["isInternal"]
       19 GETUPVAL                         R3 0
       20 MOVE                             R4 R2
       21 CALL                             R3 1 1
       22 RETURN                           R3 1

PROTO_30:
        0 GETTABLEKS                       R2 R0 K0 ["params"]
        2 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        4 MOVE                             R4 R2
        5 LOADK                            R5 K1 ["Expected params to be present in tools/call request"]
        6 GETIMPORT                        R3 K3 [assert]
        8 CALL                             R3 2 0
        9 GETTABLEKS                       R3 R2 K4 ["name"]
       11 MOVE                             R5 R3
       12 JUMPIFNOT                        R5 ; [+9]
       13 FASTCALL1                        TYPEOF R3 ; [+3]
       14 MOVE                             R7 R3
       15 GETIMPORT                        R6 K6 [typeof]
       17 CALL                             R6 1 1
       18 JUMPIFEQKS                       R6 K7 ["string"] ; [+2]
       20 LOADB                            R5 0 +1
       21 LOADB                            R5 1
       22 FASTCALL2K                       ASSERT R5 K8 ; [+4]
       24 LOADK                            R6 K8 ["Expected tool name to be a string"]
       25 GETIMPORT                        R4 K3 [assert]
       27 CALL                             R4 2 0
       28 GETUPVAL                         R4 0
       29 DUPTABLE                         R5 K15 [{["name"], ["args"], ["meta"], ["extra"], ["listTools"], ["isInternal"] = True}]
       30 SETTABLEKS                       R3 R5 K4 ["name"]
       32 GETTABLEKS                       R6 R2 K16 ["arguments"]
       34 SETTABLEKS                       R6 R5 K9 ["args"]
       36 GETTABLEKS                       R6 R2 K17 ["_meta"]
       38 SETTABLEKS                       R6 R5 K10 ["meta"]
       40 SETTABLEKS                       R1 R5 K11 ["extra"]
       42 GETUPVAL                         R6 1
       43 SETTABLEKS                       R6 R5 K12 ["listTools"]
       45 CALL                             R4 1 1
       46 GETUPVAL                         R5 2
       47 GETTABLEKS                       R5 R5 K18 ["FFlagDebugLogAssistantUI"]
       49 JUMPIFNOT                        R5 ; [+33]
       50 GETIMPORT                        R5 K20 [print]
       52 LOADK                            R6 K21 ["TOOL CALL FINISHED: %*"]
       53 MOVE                             R8 R3
       54 NAMECALL                         R6 R6 K22 ["format"]
       56 CALL                             R6 2 1
       57 CALL                             R5 1 0
       58 GETIMPORT                        R5 K20 [print]
       60 LOADK                            R6 K23 ["Args: %*"]
       61 GETUPVAL                         R8 3
       62 GETTABLEKS                       R8 R8 K24 ["toString"]
       64 GETTABLEKS                       R9 R2 K16 ["arguments"]
       66 CALL                             R8 1 1
       67 NAMECALL                         R6 R6 K22 ["format"]
       69 CALL                             R6 2 1
       70 CALL                             R5 1 0
       71 GETIMPORT                        R5 K20 [print]
       73 LOADK                            R6 K25 ["Result: %*"]
       74 GETUPVAL                         R8 3
       75 GETTABLEKS                       R8 R8 K24 ["toString"]
       77 MOVE                             R9 R4
       78 CALL                             R8 1 1
       79 NAMECALL                         R6 R6 K22 ["format"]
       81 CALL                             R6 2 1
       82 CALL                             R5 1 0
       83 RETURN                           R4 1

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 DUPTABLE                         R1 K5 [{["name"] = "RobloxStudio", ["version"] = "0.1.0"}]
        4 GETUPVAL                         R2 1
        5 CALL                             R0 2 1
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CAPTURE                          UPVAL U7
       13 CAPTURE                          UPVAL U8
       14 CAPTURE                          UPVAL U9
       15 CAPTURE                          UPVAL U10
       16 CAPTURE                          UPVAL U11
       17 CAPTURE                          UPVAL U12
       18 CAPTURE                          UPVAL U13
       19 CAPTURE                          UPVAL U14
       20 DUPTABLE                         R4 K8 [{["method"] = "ping"}]
       21 NEWCLOSURE                       R5 P1
       22 CAPTURE                          VAL R0
       23 NAMECALL                         R2 R0 K9 ["setRequestHandler"]
       25 CALL                             R2 3 0
       26 DUPTABLE                         R4 K11 [{["method"] = "tools/list"}]
       27 NEWCLOSURE                       R5 P2
       28 CAPTURE                          VAL R1
       29 NAMECALL                         R2 R0 K9 ["setRequestHandler"]
       31 CALL                             R2 3 0
       32 DUPTABLE                         R4 K13 [{["method"] = "tools/call"}]
       33 NEWCLOSURE                       R5 P3
       34 CAPTURE                          UPVAL U15
       35 CAPTURE                          VAL R1
       36 CAPTURE                          UPVAL U4
       37 CAPTURE                          UPVAL U16
       38 NAMECALL                         R2 R0 K9 ["setRequestHandler"]
       40 CALL                             R2 3 0
       41 RETURN                           R0 1

PROTO_32:
        0 GETGLOBAL                        R1 K0 ["getBuiltinServer"]
        2 CALL                             R1 0 1
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["registerServer"]
        6 MOVE                             R3 R1
        7 CALL                             R2 1 0
        8 MOVE                             R4 R0
        9 NAMECALL                         R2 R1 K2 ["connect"]
       11 CALL                             R2 2 -1
       12 RETURN                           R2 -1

PROTO_33:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["_oninitialize"]
        5 CALL                             R2 3 1
        6 GETTABLEKS                       R3 R2 K1 ["_meta"]
        8 JUMPIF                           R3 ; [+2]
        9 NEWTABLE                         R3 0 0
       11 SETTABLEKS                       R3 R2 K1 ["_meta"]
       13 GETTABLEKS                       R3 R2 K1 ["_meta"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K2 ["get"]
       18 CALL                             R4 0 1
       19 GETTABLEKS                       R4 R4 K3 ["getStudioSessionId"]
       21 CALL                             R4 0 1
       22 SETTABLEKS                       R4 R3 K4 ["studioSessionId"]
       24 RETURN                           R2 1

PROTO_34:
        0 DUPTABLE                         R0 K1 [{"message"}]
        1 LOADK                            R1 K2 ["pong from %*"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K3 ["_serverInfo"]
        5 GETTABLEKS                       R3 R3 K4 ["name"]
        7 NAMECALL                         R1 R1 K5 ["format"]
        9 CALL                             R1 2 1
       10 SETTABLEKS                       R1 R0 K0 ["message"]
       12 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["receiveRecord"]
        3 GETTABLEKS                       R2 R0 K1 ["params"]
        5 CALL                             R1 1 0
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_36:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["receiveExecution"]
        3 GETTABLEKS                       R2 R0 K1 ["params"]
        5 CALL                             R1 1 0
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_37:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["receiveSharingChange"]
        3 GETTABLEKS                       R2 R0 K1 ["params"]
        5 CALL                             R1 1 0
        6 LOADNIL                          R1
        7 RETURN                           R1 1

PROTO_38:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 MOVE                             R2 R0
        4 DUPTABLE                         R3 K3 [{[1] = False, ["useScreenCaptureSubagent"] = False}]
        5 CALL                             R1 2 0
        6 NEWTABLE                         R1 0 0
        8 MOVE                             R2 R0
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETUPVAL                         R7 2
       13 MOVE                             R8 R6
       14 CALL                             R7 1 1
       15 GETUPVAL                         R8 3
       16 GETTABLEKS                       R8 R8 K4 ["patchDefinitionWithAsyncArg"]
       18 MOVE                             R9 R7
       19 CALL                             R8 1 1
       20 MOVE                             R7 R8
       21 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       23 MOVE                             R9 R1
       24 MOVE                             R10 R7
       25 GETIMPORT                        R8 K7 [table.insert]
       27 CALL                             R8 2 0
       28 FORGLOOP                         R2 2 ; [-17]
       30 MOVE                             R0 R1
       31 GETUPVAL                         R2 4
       32 GETTABLEKS                       R2 R2 K8 ["FFlagAssistantMcpStudioIdRouting"]
       34 JUMPIFNOT                        R2 ; [+17]
       35 NEWTABLE                         R2 0 0
       37 MOVE                             R3 R0
       38 LOADNIL                          R4
       39 LOADNIL                          R5
       40 FORGPREP                         R3
       41 MOVE                             R9 R2
       42 GETUPVAL                         R10 5
       43 MOVE                             R11 R7
       44 CALL                             R10 1 -1
       45 FASTCALL                         TABLE_INSERT ; [+2]
       46 GETIMPORT                        R8 K7 [table.insert]
       48 CALL                             R8 -1 0
       49 FORGLOOP                         R3 2 ; [-9]
       51 MOVE                             R0 R2
       52 DUPTABLE                         R2 K10 [{"tools"}]
       53 GETUPVAL                         R3 6
       54 GETTABLEKS                       R3 R3 K11 ["patchDefinitions"]
       56 MOVE                             R4 R0
       57 CALL                             R3 1 1
       58 SETTABLEKS                       R3 R2 K9 ["tools"]
       60 RETURN                           R2 1

PROTO_39:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 RETURN                           R0 1

PROTO_40:
        0 GETTABLEKS                       R2 R0 K0 ["params"]
        2 FASTCALL2K                       ASSERT R2 K1 ; [+5]
        4 MOVE                             R4 R2
        5 LOADK                            R5 K1 ["Expected params to be present in tools/call request"]
        6 GETIMPORT                        R3 K3 [assert]
        8 CALL                             R3 2 0
        9 GETTABLEKS                       R3 R2 K4 ["_meta"]
       11 JUMPIF                           R3 ; [+2]
       12 NEWTABLE                         R3 0 0
       14 LOADB                            R4 1
       15 SETTABLEKS                       R4 R3 K5 ["isThirdPartyRequest"]
       17 GETTABLEKS                       R4 R2 K6 ["name"]
       19 MOVE                             R6 R4
       20 JUMPIFNOT                        R6 ; [+9]
       21 FASTCALL1                        TYPEOF R4 ; [+3]
       22 MOVE                             R8 R4
       23 GETIMPORT                        R7 K8 [typeof]
       25 CALL                             R7 1 1
       26 JUMPIFEQKS                       R7 K9 ["string"] ; [+2]
       28 LOADB                            R6 0 +1
       29 LOADB                            R6 1
       30 FASTCALL2K                       ASSERT R6 K10 ; [+4]
       32 LOADK                            R7 K10 ["Expected tool name to be a string"]
       33 GETIMPORT                        R5 K3 [assert]
       35 CALL                             R5 2 0
       36 GETUPVAL                         R5 0
       37 GETTABLEKS                       R5 R5 K11 ["resolveToolName"]
       39 MOVE                             R6 R4
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R2 K12 ["arguments"]
       43 GETUPVAL                         R7 1
       44 GETTABLEKS                       R7 R7 K13 ["get"]
       46 CALL                             R7 0 1
       47 GETTABLEKS                       R7 R7 K14 ["EventLogger"]
       49 GETUPVAL                         R8 2
       50 GETTABLEKS                       R8 R8 K15 ["FFlagAssistantMcpStudioIdRouting"]
       52 JUMPIFNOT                        R8 ; [+13]
       53 GETUPVAL                         R8 3
       54 MOVE                             R9 R6
       55 GETUPVAL                         R10 1
       56 GETTABLEKS                       R10 R10 K13 ["get"]
       58 CALL                             R10 0 1
       59 GETTABLEKS                       R10 R10 K16 ["getStudioSessionId"]
       61 CALL                             R10 0 -1
       62 CALL                             R8 -1 2
       63 JUMPIFNOT                        R9 ; [+1]
       64 RETURN                           R9 1
       65 MOVE                             R6 R8
       66 GETUPVAL                         R8 4
       67 LOADB                            R10 0
       68 NAMECALL                         R8 R8 K17 ["GenerateGUID"]
       70 CALL                             R8 2 1
       71 GETUPVAL                         R9 4
       72 LOADB                            R11 0
       73 NAMECALL                         R9 R9 K17 ["GenerateGUID"]
       75 CALL                             R9 2 1
       76 SETTABLEKS                       R9 R3 K18 ["toolId"]
       78 GETUPVAL                         R11 2
       79 GETTABLEKS                       R11 R11 K19 ["FFlagAssistantLogUnifiedActivitySessionId"]
       81 JUMPIF                           R11 ; [+2]
       82 LOADNIL                          R10
       83 JUMP                             ; [+15]
       84 GETUPVAL                         R12 1
       85 GETTABLEKS                       R12 R12 K13 ["get"]
       87 CALL                             R12 0 1
       88 GETTABLEKS                       R12 R12 K20 ["reportMcpToolCallAsync"]
       90 LOADB                            R13 0
       91 FASTPCALL                        pcall 2 ; [+2]
       92 GETIMPORT                        R11 K22 [pcall]
       94 CALL                             R11 2 2
       95 JUMPIFNOT                        R11 ; [+2]
       96 MOVE                             R10 R12
       97 JUMP                             ; [+1]
       98 LOADNIL                          R10
       99 GETTABLEKS                       R11 R7 K23 ["logToolStarted"]
      101 DUPTABLE                         R12 K33 [{["messageGuid"], ["sessionId"], ["toolId"], ["toolName"], ["clientName"], ["isThirdPartyRequest"] = True, ["isSlashCommand"] = False, ["input"], ["unifiedActivitySessionId"]}]
      102 SETTABLEKS                       R8 R12 K24 ["messageGuid"]
      104 GETUPVAL                         R14 5
      105 ORK                              R13 R14 K34 [""]
      106 SETTABLEKS                       R13 R12 K25 ["sessionId"]
      108 SETTABLEKS                       R9 R12 K18 ["toolId"]
      110 SETTABLEKS                       R5 R12 K26 ["toolName"]
      112 GETTABLEKS                       R13 R3 K35 ["client_name"]
      114 SETTABLEKS                       R13 R12 K27 ["clientName"]
      116 SETTABLEKS                       R6 R12 K31 ["input"]
      118 SETTABLEKS                       R10 R12 K32 ["unifiedActivitySessionId"]
      120 CALL                             R11 1 0
      121 GETUPVAL                         R11 6
      122 GETTABLEKS                       R11 R11 K36 ["getTimestampMilliseconds"]
      124 CALL                             R11 0 1
      125 LOADNIL                          R12
      126 GETUPVAL                         R14 7
      127 GETUPVAL                         R13 2
      128 GETTABLEKS                       R13 R13 K37 ["FFlagSkipExternalToolsNoDebugMode"]
      130 JUMPIFNOT                        R13 ; [+7]
      131 GETUPVAL                         R16 8
      132 GETTABLE                         R15 R16 R5
      133 NOT                              R13 R15
      134 JUMPIFNOT                        R13 ; [+3]
      135 MOVE                             R15 R14
      136 CALL                             R15 0 1
      137 MOVE                             R13 R15
      138 JUMPIFNOT                        R13 ; [+10]
      139 DUPTABLE                         R13 K40 [{["isError"] = True, ["content"]}]
      140 NEWTABLE                         R14 0 1
      142 DUPTABLE                         R15 K44 [{["type"] = "text", ["text"] = "Tool calls are not allowed while in Play mode."}]
      143 SETLIST                          R14 R15 1 [1]
      145 SETTABLEKS                       R14 R13 K39 ["content"]
      147 MOVE                             R12 R13
      148 JUMP                             ; [+85]
      149 GETUPVAL                         R13 2
      150 GETTABLEKS                       R13 R13 K45 ["FFlagAssistantMcpCapturePerTurn"]
      152 JUMPIFNOT                        R13 ; [+66]
      153 GETUPVAL                         R14 9
      154 DUPTABLE                         R15 K50 [{"name", "args", "meta", "extra", "listTools"}]
      155 SETTABLEKS                       R5 R15 K6 ["name"]
      157 SETTABLEKS                       R6 R15 K46 ["args"]
      159 SETTABLEKS                       R3 R15 K47 ["meta"]
      161 SETTABLEKS                       R1 R15 K48 ["extra"]
      163 GETUPVAL                         R16 10
      164 SETTABLEKS                       R16 R15 K49 ["listTools"]
      166 FASTPCALL                        pcall 2 ; [+2]
      167 GETIMPORT                        R13 K22 [pcall]
      169 CALL                             R13 2 2
      170 GETUPVAL                         R15 11
      171 GETTABLEKS                       R15 R15 K51 ["recordStudioToolExecution"]
      173 DUPTABLE                         R16 K55 [{"callId", "toolId", "toolName", "args", "result", "errorMessage"}]
      174 GETTABLEKS                       R19 R3 K56 ["roblox_call_id"]
      176 FASTCALL1                        TYPEOF R19 ; [+2]
      177 GETIMPORT                        R18 K8 [typeof]
      179 CALL                             R18 1 1
      180 JUMPIFNOTEQKS                    R18 K9 ["string"] ; [+4]
      182 GETTABLEKS                       R17 R3 K56 ["roblox_call_id"]
      184 JUMP                             ; [+1]
      185 LOADNIL                          R17
      186 SETTABLEKS                       R17 R16 K52 ["callId"]
      188 SETTABLEKS                       R9 R16 K18 ["toolId"]
      190 SETTABLEKS                       R5 R16 K26 ["toolName"]
      192 SETTABLEKS                       R6 R16 K46 ["args"]
      194 JUMPIFNOT                        R13 ; [+2]
      195 MOVE                             R17 R14
      196 JUMP                             ; [+1]
      197 LOADNIL                          R17
      198 SETTABLEKS                       R17 R16 K53 ["result"]
      200 JUMPIFNOT                        R13 ; [+2]
      201 LOADNIL                          R17
      202 JUMP                             ; [+5]
      203 FASTCALL1                        TOSTRING R14 ; [+3]
      204 MOVE                             R18 R14
      205 GETIMPORT                        R17 K58 [tostring]
      207 CALL                             R17 1 1
      208 SETTABLEKS                       R17 R16 K54 ["errorMessage"]
      210 CALL                             R15 1 0
      211 JUMPIF                           R13 ; [+5]
      212 GETIMPORT                        R15 K60 [error]
      214 MOVE                             R16 R14
      215 LOADN                            R17 0
      216 CALL                             R15 2 0
      217 MOVE                             R12 R14
      218 JUMP                             ; [+15]
      219 GETUPVAL                         R13 9
      220 DUPTABLE                         R14 K50 [{"name", "args", "meta", "extra", "listTools"}]
      221 SETTABLEKS                       R5 R14 K6 ["name"]
      223 SETTABLEKS                       R6 R14 K46 ["args"]
      225 SETTABLEKS                       R3 R14 K47 ["meta"]
      227 SETTABLEKS                       R1 R14 K48 ["extra"]
      229 GETUPVAL                         R15 10
      230 SETTABLEKS                       R15 R14 K49 ["listTools"]
      232 CALL                             R13 1 1
      233 MOVE                             R12 R13
      234 GETUPVAL                         R13 6
      235 GETTABLEKS                       R13 R13 K36 ["getTimestampMilliseconds"]
      237 CALL                             R13 0 1
      238 GETIMPORT                        R14 K63 [task.spawn]
      240 GETUPVAL                         R15 12
      241 LOADB                            R16 1
      242 CALL                             R14 2 0
      243 GETTABLEKS                       R14 R7 K64 ["logToolEnded"]
      245 DUPTABLE                         R15 K69 [{["messageGuid"], ["toolId"], ["toolName"], ["startTime"], ["startTimeAfterConfirmation"], ["endTime"], ["isError"], ["clientName"], ["isThirdPartyRequest"] = True, ["isSlashCommand"] = False, ["toolResultContent"], ["unifiedActivitySessionId"]}]
      246 SETTABLEKS                       R8 R15 K24 ["messageGuid"]
      248 SETTABLEKS                       R9 R15 K18 ["toolId"]
      250 SETTABLEKS                       R5 R15 K26 ["toolName"]
      252 SETTABLEKS                       R11 R15 K65 ["startTime"]
      254 SETTABLEKS                       R11 R15 K66 ["startTimeAfterConfirmation"]
      256 SETTABLEKS                       R13 R15 K67 ["endTime"]
      258 GETTABLEKS                       R17 R12 K38 ["isError"]
      260 ORK                              R16 R17 K30 [False]
      261 SETTABLEKS                       R16 R15 K38 ["isError"]
      263 GETTABLEKS                       R16 R3 K35 ["client_name"]
      265 SETTABLEKS                       R16 R15 K27 ["clientName"]
      267 GETTABLEKS                       R16 R12 K39 ["content"]
      269 SETTABLEKS                       R16 R15 K68 ["toolResultContent"]
      271 SETTABLEKS                       R10 R15 K32 ["unifiedActivitySessionId"]
      273 CALL                             R14 1 0
      274 GETUPVAL                         R14 13
      275 GETTABLEKS                       R14 R14 K70 ["addCodeNotes"]
      277 MOVE                             R15 R5
      278 MOVE                             R16 R6
      279 MOVE                             R17 R12
      280 CALL                             R14 3 1
      281 MOVE                             R12 R14
      282 GETUPVAL                         R14 14
      283 MOVE                             R15 R12
      284 CALL                             R14 1 1
      285 MOVE                             R12 R14
      286 GETUPVAL                         R14 0
      287 GETTABLEKS                       R14 R14 K71 ["patchResult"]
      289 MOVE                             R15 R5
      290 MOVE                             R16 R12
      291 CALL                             R14 2 1
      292 MOVE                             R12 R14
      293 RETURN                           R12 1

PROTO_41:
        0 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["sendNotification"]
        3 DUPTABLE                         R3 K4 [{"jsonrpc", "method", "params"}]
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K5 ["JSONRPC_VERSION"]
        7 SETTABLEKS                       R4 R3 K1 ["jsonrpc"]
        9 SETTABLEKS                       R0 R3 K2 ["method"]
       11 SETTABLEKS                       R1 R3 K3 ["params"]
       13 CALL                             R2 1 1
       14 DUPCLOSURE                       R4 K6 [PROTO_41]
       15 NAMECALL                         R2 R2 K7 ["catch"]
       17 CALL                             R2 2 0
       18 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isActive"]
        3 NAMECALL                         R0 R0 K1 ["get"]
        5 CALL                             R0 1 1
        6 JUMPIF                           R0 ; [+12]
        7 GETUPVAL                         R0 1
        8 LOADN                            R2 0
        9 NAMECALL                         R0 R0 K2 ["set"]
       11 CALL                             R0 2 0
       12 GETUPVAL                         R0 2
       13 NEWTABLE                         R2 0 0
       15 NAMECALL                         R0 R0 K2 ["set"]
       17 CALL                             R0 2 0
       18 JUMP                             ; [+46]
       19 GETUPVAL                         R0 3
       20 NAMECALL                         R0 R0 K3 ["ping"]
       22 CALL                             R0 1 1
       23 NAMECALL                         R0 R0 K4 ["await"]
       25 CALL                             R0 1 2
       26 JUMPIFNOT                        R0 ; [+27]
       27 JUMPIFNOT                        R1 ; [+26]
       28 GETTABLEKS                       R2 R1 K5 ["_meta"]
       30 JUMPIFNOT                        R2 ; [+23]
       31 GETTABLEKS                       R2 R1 K5 ["_meta"]
       33 GETTABLEKS                       R2 R2 K6 ["clients"]
       35 JUMPIFNOT                        R2 ; [+18]
       36 GETUPVAL                         R2 1
       37 GETTABLEKS                       R5 R1 K5 ["_meta"]
       39 GETTABLEKS                       R5 R5 K6 ["clients"]
       41 LENGTH                           R4 R5
       42 NAMECALL                         R2 R2 K2 ["set"]
       44 CALL                             R2 2 0
       45 GETUPVAL                         R2 2
       46 GETTABLEKS                       R4 R1 K5 ["_meta"]
       48 GETTABLEKS                       R4 R4 K6 ["clients"]
       50 NAMECALL                         R2 R2 K2 ["set"]
       52 CALL                             R2 2 0
       53 JUMP                             ; [+11]
       54 GETUPVAL                         R2 1
       55 LOADN                            R4 0
       56 NAMECALL                         R2 R2 K2 ["set"]
       58 CALL                             R2 2 0
       59 GETUPVAL                         R2 2
       60 NEWTABLE                         R4 0 0
       62 NAMECALL                         R2 R2 K2 ["set"]
       64 CALL                             R2 2 0
       65 GETIMPORT                        R0 K9 [task.wait]
       67 LOADN                            R1 5
       68 CALL                             R0 1 0
       69 JUMPBACK                         ; [-70]
       70 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["get"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K1 ["EventLogger"]
        6 GETTABLEKS                       R2 R1 K2 ["logExternalServerConnected"]
        8 DUPTABLE                         R3 K4 [{"sessionId"}]
        9 GETUPVAL                         R5 1
       10 ORK                              R4 R5 K5 [""]
       11 SETTABLEKS                       R4 R3 K3 ["sessionId"]
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K6 ["FFlagAssistantMcpCapturePerTurn"]
       17 JUMPIFNOT                        R2 ; [+5]
       18 GETUPVAL                         R2 3
       19 GETTABLEKS                       R2 R2 K7 ["setNotifier"]
       21 GETUPVAL                         R3 4
       22 CALL                             R2 1 0
       23 GETUPVAL                         R2 5
       24 JUMPIF                           R2 ; [+9]
       25 GETIMPORT                        R2 K10 [task.spawn]
       27 NEWCLOSURE                       R3 P0
       28 CAPTURE                          UPVAL U6
       29 CAPTURE                          UPVAL U7
       30 CAPTURE                          UPVAL U8
       31 CAPTURE                          UPVAL U9
       32 CALL                             R2 1 1
       33 SETUPVAL                         R2 5
       34 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["connect"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_46:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["FFlagAssistantMcpCapturePerTurn"]
        7 JUMPIFNOT                        R0 ; [+5]
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K2 ["clearNotifier"]
       11 GETUPVAL                         R1 3
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 4
       14 JUMPIFNOT                        R0 ; [+9]
       15 GETIMPORT                        R1 K5 [task.cancel]
       17 GETUPVAL                         R2 4
       18 FASTPCALL                        pcall 2 ; [+2]
       19 GETIMPORT                        R0 K7 [pcall]
       21 CALL                             R0 2 0
       22 LOADNIL                          R0
       23 SETUPVAL                         R0 4
       24 RETURN                           R0 0

PROTO_47:
        0 GETTABLEKS                       R2 R0 K0 ["transport"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["new"]
        5 DUPTABLE                         R4 K6 [{["name"] = "RobloxStudio", ["version"] = "0.1.0"}]
        6 GETUPVAL                         R5 1
        7 CALL                             R3 2 1
        8 GETTABLEKS                       R4 R2 K7 ["sessionId"]
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K1 ["new"]
       13 LOADN                            R6 0
       14 CALL                             R5 1 1
       15 GETUPVAL                         R6 2
       16 GETTABLEKS                       R6 R6 K1 ["new"]
       18 NEWTABLE                         R7 0 0
       20 CALL                             R6 1 1
       21 LOADNIL                          R7
       22 DUPTABLE                         R10 K10 [{["method"] = "initialize"}]
       23 NEWCLOSURE                       R11 P0
       24 CAPTURE                          VAL R3
       25 CAPTURE                          UPVAL U3
       26 NAMECALL                         R8 R3 K11 ["setRequestHandler"]
       28 CALL                             R8 3 0
       29 DUPTABLE                         R10 K13 [{["method"] = "ping"}]
       30 NEWCLOSURE                       R11 P1
       31 CAPTURE                          VAL R3
       32 NAMECALL                         R8 R3 K11 ["setRequestHandler"]
       34 CALL                             R8 3 0
       35 GETUPVAL                         R8 4
       36 GETTABLEKS                       R8 R8 K14 ["FFlagAssistantMcpCapturePerTurn"]
       38 JUMPIFNOT                        R8 ; [+33]
       39 DUPTABLE                         R10 K15 [{"method"}]
       40 GETUPVAL                         R11 5
       41 GETTABLEKS                       R11 R11 K16 ["CAPTURE_RECORD_METHOD"]
       43 SETTABLEKS                       R11 R10 K8 ["method"]
       45 DUPCLOSURE                       R11 K17 [PROTO_35]
       46 CAPTURE                          UPVAL U5
       47 NAMECALL                         R8 R3 K18 ["setNotificationHandler"]
       49 CALL                             R8 3 0
       50 DUPTABLE                         R10 K15 [{"method"}]
       51 GETUPVAL                         R11 5
       52 GETTABLEKS                       R11 R11 K19 ["CAPTURE_EXECUTION_METHOD"]
       54 SETTABLEKS                       R11 R10 K8 ["method"]
       56 DUPCLOSURE                       R11 K20 [PROTO_36]
       57 CAPTURE                          UPVAL U5
       58 NAMECALL                         R8 R3 K18 ["setNotificationHandler"]
       60 CALL                             R8 3 0
       61 DUPTABLE                         R10 K15 [{"method"}]
       62 GETUPVAL                         R11 5
       63 GETTABLEKS                       R11 R11 K21 ["CAPTURE_SHARING_METHOD"]
       65 SETTABLEKS                       R11 R10 K8 ["method"]
       67 DUPCLOSURE                       R11 K22 [PROTO_37]
       68 CAPTURE                          UPVAL U5
       69 NAMECALL                         R8 R3 K18 ["setNotificationHandler"]
       71 CALL                             R8 3 0
       72 DUPCLOSURE                       R8 K23 [PROTO_38]
       73 CAPTURE                          UPVAL U6
       74 CAPTURE                          UPVAL U7
       75 CAPTURE                          UPVAL U8
       76 CAPTURE                          UPVAL U9
       77 CAPTURE                          UPVAL U4
       78 CAPTURE                          UPVAL U10
       79 CAPTURE                          UPVAL U11
       80 DUPTABLE                         R11 K25 [{["method"] = "tools/list"}]
       81 DUPCLOSURE                       R12 K26 [PROTO_39]
       82 CAPTURE                          VAL R8
       83 NAMECALL                         R9 R3 K11 ["setRequestHandler"]
       85 CALL                             R9 3 0
       86 NEWCLOSURE                       R9 P7
       87 CAPTURE                          UPVAL U11
       88 CAPTURE                          UPVAL U3
       89 CAPTURE                          UPVAL U4
       90 CAPTURE                          UPVAL U12
       91 CAPTURE                          UPVAL U13
       92 CAPTURE                          VAL R4
       93 CAPTURE                          UPVAL U14
       94 CAPTURE                          VAL R1
       95 CAPTURE                          UPVAL U15
       96 CAPTURE                          UPVAL U16
       97 CAPTURE                          VAL R8
       98 CAPTURE                          UPVAL U5
       99 CAPTURE                          UPVAL U17
      100 CAPTURE                          UPVAL U18
      101 CAPTURE                          UPVAL U19
      102 GETUPVAL                         R10 4
      103 GETTABLEKS                       R10 R10 K27 ["FFlagAssistantMcpOpenPlaceTool"]
      105 JUMPIFNOT                        R10 ; [+15]
      106 DUPTABLE                         R12 K29 [{["method"] = "tools/call"}]
      107 NEWCLOSURE                       R13 P8
      108 CAPTURE                          UPVAL U4
      109 CAPTURE                          UPVAL U3
      110 CAPTURE                          UPVAL U20
      111 CAPTURE                          VAL R9
      112 CAPTURE                          UPVAL U21
      113 CAPTURE                          UPVAL U22
      114 CAPTURE                          UPVAL U23
      115 CAPTURE                          UPVAL U24
      116 CAPTURE                          UPVAL U25
      117 NAMECALL                         R10 R3 K11 ["setRequestHandler"]
      119 CALL                             R10 3 0
      120 JUMP                             ; [+5]
      121 DUPTABLE                         R12 K29 [{["method"] = "tools/call"}]
      122 MOVE                             R13 R9
      123 NAMECALL                         R10 R3 K11 ["setRequestHandler"]
      125 CALL                             R10 3 0
      126 NEWCLOSURE                       R10 P9
      127 CAPTURE                          VAL R2
      128 CAPTURE                          UPVAL U26
      129 GETTABLEKS                       R11 R3 K30 ["onServerInitialized"]
      131 NEWCLOSURE                       R13 P10
      132 CAPTURE                          UPVAL U3
      133 CAPTURE                          VAL R4
      134 CAPTURE                          UPVAL U4
      135 CAPTURE                          UPVAL U5
      136 CAPTURE                          VAL R10
      137 CAPTURE                          REF R7
      138 CAPTURE                          VAL R0
      139 CAPTURE                          VAL R5
      140 CAPTURE                          VAL R6
      141 CAPTURE                          VAL R3
      142 NAMECALL                         R11 R11 K31 ["Connect"]
      144 CALL                             R11 2 1
      145 GETUPVAL                         R12 27
      146 GETTABLEKS                       R12 R12 K32 ["registerServer"]
      148 MOVE                             R13 R3
      149 CALL                             R12 1 0
      150 DUPTABLE                         R12 K38 [{"promise", "server", "connectionCountObservable", "activeConnectionsObservable", "destructor"}]
      151 GETUPVAL                         R14 4
      152 GETTABLEKS                       R14 R14 K39 ["FFlagAssistantExternalMCPRetryOnStartFailure"]
      154 JUMPIFNOT                        R14 ; [+8]
      155 GETUPVAL                         R13 28
      156 GETTABLEKS                       R13 R13 K40 ["try"]
      158 NEWCLOSURE                       R14 P11
      159 CAPTURE                          VAL R3
      160 CAPTURE                          VAL R2
      161 CALL                             R13 1 1
      162 JUMP                             ; [+4]
      163 MOVE                             R15 R2
      164 NAMECALL                         R13 R3 K41 ["connect"]
      166 CALL                             R13 2 1
      167 SETTABLEKS                       R13 R12 K33 ["promise"]
      169 SETTABLEKS                       R3 R12 K34 ["server"]
      171 SETTABLEKS                       R5 R12 K35 ["connectionCountObservable"]
      173 SETTABLEKS                       R6 R12 K36 ["activeConnectionsObservable"]
      175 NEWCLOSURE                       R13 P12
      176 CAPTURE                          VAL R11
      177 CAPTURE                          UPVAL U4
      178 CAPTURE                          UPVAL U5
      179 CAPTURE                          VAL R10
      180 CAPTURE                          REF R7
      181 SETTABLEKS                       R13 R12 K37 ["destructor"]
      183 CLOSEUPVALS                      R7
      184 RETURN                           R12 1

PROTO_48:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 LOADK                            R1 K1 ["Client->Side"]
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["new"]
        8 LOADK                            R2 K2 ["Server<-Side"]
        9 CALL                             R1 1 1
       10 MOVE                             R4 R1
       11 LOADB                            R5 0
       12 NAMECALL                         R2 R0 K3 ["bindPeer"]
       14 CALL                             R2 3 0
       15 RETURN                           R0 2

PROTO_49:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R3 K3 [Enum.WebStreamClientType.RawStream]
        3 MOVE                             R4 R0
        4 NAMECALL                         R1 R1 K4 ["CreateWebStreamClientInternal"]
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_50:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["FFlagDebugLogAssistantUI"]
        4 SETTABLEKS                       R1 R0 K1 ["ALL_LOGGING_ENABLED"]
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K2 ["setStreamingClientCreationFunc"]
        9 DUPCLOSURE                       R1 K3 [PROTO_49]
       10 CAPTURE                          UPVAL U3
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+5]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["setMCPDestructing"]
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["FFlagMCPAssistantManagementMenu"]
       11 JUMPIFNOT                        R0 ; [+5]
       12 GETUPVAL                         R0 3
       13 NAMECALL                         R0 R0 K2 ["close"]
       15 CALL                             R0 1 0
       16 JUMP                             ; [+4]
       17 GETUPVAL                         R0 4
       18 NAMECALL                         R0 R0 K2 ["close"]
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 5
       22 NAMECALL                         R0 R0 K2 ["close"]
       24 CALL                             R0 1 0
       25 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagMCPAssistantManagementMenu"]
        3 JUMPIFNOT                        R2 ; [+65]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["get"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["getIntegrationsAsync"]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 MOVE                             R4 R3
       14 LOADNIL                          R5
       15 LOADNIL                          R6
       16 FORGPREP                         R4
       17 GETTABLEKS                       R9 R8 K3 ["disabled"]
       19 JUMPIF                           R9 ; [+47]
       20 GETUPVAL                         R9 3
       21 GETTABLEKS                       R11 R8 K4 ["label"]
       23 GETTABLEKS                       R12 R8 K5 ["url"]
       25 NAMECALL                         R9 R9 K6 ["getOrCreateAuthorizer"]
       27 CALL                             R9 3 1
       28 LOADNIL                          R10
       29 GETUPVAL                         R11 0
       30 GETTABLEKS                       R11 R11 K7 ["FFlagAssistantUseVariantHttpTransport"]
       32 JUMPIFNOT                        R11 ; [+9]
       33 GETUPVAL                         R11 4
       34 GETTABLEKS                       R11 R11 K8 ["new"]
       36 GETTABLEKS                       R12 R8 K5 ["url"]
       38 MOVE                             R13 R9
       39 CALL                             R11 2 1
       40 MOVE                             R10 R11
       41 JUMP                             ; [+8]
       42 GETUPVAL                         R11 5
       43 GETTABLEKS                       R11 R11 K8 ["new"]
       45 GETTABLEKS                       R12 R8 K5 ["url"]
       47 MOVE                             R13 R9
       48 CALL                             R11 2 1
       49 MOVE                             R10 R11
       50 DUPTABLE                         R11 K12 [{"identifier", "transport", "clientOptions"}]
       51 GETTABLEKS                       R12 R8 K4 ["label"]
       53 SETTABLEKS                       R12 R11 K9 ["identifier"]
       55 GETTABLEKS                       R12 R10 K10 ["transport"]
       57 SETTABLEKS                       R12 R11 K10 ["transport"]
       59 GETUPVAL                         R12 6
       60 SETTABLEKS                       R12 R11 K11 ["clientOptions"]
       62 GETUPVAL                         R12 7
       63 MOVE                             R14 R11
       64 NAMECALL                         R12 R12 K13 ["addClient"]
       66 CALL                             R12 2 0
       67 FORGLOOP                         R4 2 ; [-51]
       69 GETUPVAL                         R2 7
       70 NAMECALL                         R2 R2 K14 ["connectAll"]
       72 CALL                             R2 1 1
       73 NAMECALL                         R2 R2 K15 ["await"]
       75 CALL                             R2 1 2
       76 JUMPIF                           R2 ; [+28]
       77 GETUPVAL                         R4 8
       78 CALL                             R4 0 1
       79 JUMPIFNOT                        R4 ; [+5]
       80 GETUPVAL                         R4 9
       81 GETTABLEKS                       R4 R4 K16 ["setMCPDestructing"]
       83 LOADB                            R5 1
       84 CALL                             R4 1 0
       85 GETUPVAL                         R4 0
       86 GETTABLEKS                       R4 R4 K0 ["FFlagMCPAssistantManagementMenu"]
       88 JUMPIFNOT                        R4 ; [+5]
       89 GETUPVAL                         R4 7
       90 NAMECALL                         R4 R4 K17 ["close"]
       92 CALL                             R4 1 0
       93 JUMP                             ; [+4]
       94 GETUPVAL                         R4 10
       95 NAMECALL                         R4 R4 K17 ["close"]
       97 CALL                             R4 1 0
       98 GETUPVAL                         R4 11
       99 NAMECALL                         R4 R4 K17 ["close"]
      101 CALL                             R4 1 0
      102 MOVE                             R4 R1
      103 MOVE                             R5 R3
      104 CALL                             R4 1 0
      105 GETUPVAL                         R4 0
      106 GETTABLEKS                       R4 R4 K18 ["FFlagDebugAssistantEval"]
      108 JUMPIFNOT                        R4 ; [+5]
      109 GETUPVAL                         R4 12
      110 GETTABLEKS                       R4 R4 K19 ["setMcpClient"]
      112 GETUPVAL                         R5 7
      113 CALL                             R4 1 0
      114 MOVE                             R4 R0
      115 GETUPVAL                         R5 7
      116 CALL                             R4 1 0
      117 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["new"]
        3 LOADK                            R5 K1 ["Client->Side"]
        4 CALL                             R4 1 1
        5 GETUPVAL                         R5 0
        6 GETTABLEKS                       R5 R5 K0 ["new"]
        8 LOADK                            R6 K2 ["Server<-Side"]
        9 CALL                             R5 1 1
       10 MOVE                             R8 R5
       11 LOADB                            R9 0
       12 NAMECALL                         R6 R4 K3 ["bindPeer"]
       14 CALL                             R6 3 0
       15 MOVE                             R2 R4
       16 MOVE                             R3 R5
       17 GETGLOBAL                        R4 K4 ["startLocalServer"]
       19 GETTABLEKS                       R5 R3 K5 ["transport"]
       21 CALL                             R4 1 1
       22 NAMECALL                         R4 R4 K6 ["await"]
       24 CALL                             R4 1 2
       25 JUMPIF                           R4 ; [+6]
       26 GETUPVAL                         R6 1
       27 GETTABLEKS                       R6 R6 K7 ["reject"]
       29 LOADK                            R7 K8 ["Failed to start local MCP server"]
       30 CALL                             R6 1 -1
       31 RETURN                           R6 -1
       32 GETUPVAL                         R6 2
       33 GETTABLEKS                       R6 R6 K0 ["new"]
       35 DUPTABLE                         R7 K11 [{"name", "version"}]
       36 GETUPVAL                         R8 3
       37 GETTABLEKS                       R8 R8 K12 ["MCP_CLIENT_IDENTIFIER"]
       39 SETTABLEKS                       R8 R7 K9 ["name"]
       41 GETUPVAL                         R8 4
       42 GETTABLEKS                       R8 R8 K13 ["JSONRPC_VERSION"]
       44 SETTABLEKS                       R8 R7 K10 ["version"]
       46 CALL                             R6 1 1
       47 GETUPVAL                         R7 5
       48 CALL                             R7 0 1
       49 JUMPIFNOT                        R7 ; [+5]
       50 GETUPVAL                         R7 6
       51 GETTABLEKS                       R7 R7 K14 ["setMCPDestructing"]
       53 LOADB                            R8 0
       54 CALL                             R7 1 0
       55 NEWCLOSURE                       R7 P0
       56 CAPTURE                          UPVAL U5
       57 CAPTURE                          UPVAL U6
       58 CAPTURE                          UPVAL U7
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R3
       62 MOVE                             R10 R7
       63 NAMECALL                         R8 R0 K15 ["Connect"]
       65 CALL                             R8 2 0
       66 DUPTABLE                         R8 K20 [{["identifier"], ["transport"], ["clientOptions"], ["useStaticToolNames"] = True}]
       67 GETUPVAL                         R9 3
       68 GETTABLEKS                       R9 R9 K12 ["MCP_CLIENT_IDENTIFIER"]
       70 SETTABLEKS                       R9 R8 K16 ["identifier"]
       72 GETTABLEKS                       R9 R2 K5 ["transport"]
       74 SETTABLEKS                       R9 R8 K5 ["transport"]
       76 GETUPVAL                         R9 8
       77 SETTABLEKS                       R9 R8 K17 ["clientOptions"]
       79 MOVE                             R11 R8
       80 NAMECALL                         R9 R6 K21 ["addClient"]
       82 CALL                             R9 2 0
       83 GETUPVAL                         R9 1
       84 GETTABLEKS                       R9 R9 K0 ["new"]
       86 NEWCLOSURE                       R10 P1
       87 CAPTURE                          UPVAL U7
       88 CAPTURE                          UPVAL U9
       89 CAPTURE                          UPVAL U10
       90 CAPTURE                          VAL R1
       91 CAPTURE                          UPVAL U11
       92 CAPTURE                          UPVAL U12
       93 CAPTURE                          UPVAL U8
       94 CAPTURE                          VAL R6
       95 CAPTURE                          UPVAL U5
       96 CAPTURE                          UPVAL U6
       97 CAPTURE                          VAL R2
       98 CAPTURE                          VAL R3
       99 CAPTURE                          UPVAL U13
      100 CALL                             R9 1 -1
      101 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["HttpService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["AssistantUI"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Dash"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["EvalDriver"]
       33 GETTABLEKS                       R5 R5 K15 ["EvalUtils"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R0 K13 ["Src"]
       40 GETTABLEKS                       R6 R6 K16 ["Flags"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R0 K10 ["Packages"]
       47 GETTABLEKS                       R7 R7 K17 ["LuauPolyfill"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R0 K13 ["Src"]
       54 GETTABLEKS                       R8 R8 K18 ["Host"]
       56 GETTABLEKS                       R8 R8 K19 ["McpCapture"]
       58 GETTABLEKS                       R8 R8 K20 ["McpCaptureController"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R0 K13 ["Src"]
       65 GETTABLEKS                       R9 R9 K18 ["Host"]
       67 GETTABLEKS                       R9 R9 K21 ["McpSkillTools"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K9 [require]
       72 GETTABLEKS                       R10 R0 K10 ["Packages"]
       74 GETTABLEKS                       R10 R10 K22 ["ModelContextProtocol"]
       76 CALL                             R9 1 1
       77 GETIMPORT                        R10 K9 [require]
       79 GETTABLEKS                       R11 R0 K13 ["Src"]
       81 GETTABLEKS                       R11 R11 K23 ["Util"]
       83 GETTABLEKS                       R11 R11 K24 ["StudioState"]
       85 CALL                             R10 1 1
       86 GETIMPORT                        R11 K9 [require]
       88 GETTABLEKS                       R12 R0 K13 ["Src"]
       90 GETTABLEKS                       R12 R12 K23 ["Util"]
       92 GETTABLEKS                       R12 R12 K25 ["StudioTools"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K9 [require]
       97 GETTABLEKS                       R13 R0 K13 ["Src"]
       99 GETTABLEKS                       R13 R13 K26 ["Types"]
      101 CALL                             R12 1 1
      102 GETTABLEKS                       R13 R2 K27 ["ACPUtils"]
      104 GETTABLEKS                       R14 R2 K28 ["Utils"]
      106 GETTABLEKS                       R14 R14 K29 ["AsyncToolRunner"]
      108 GETTABLEKS                       R15 R2 K28 ["Utils"]
      110 GETTABLEKS                       R15 R15 K30 ["patchToolDefinition"]
      112 GETTABLEKS                       R16 R9 K23 ["Util"]
      114 GETTABLEKS                       R16 R16 K31 ["ToolResult"]
      116 GETTABLEKS                       R17 R2 K28 ["Utils"]
      118 GETTABLEKS                       R17 R17 K32 ["DataModelType"]
      120 GETTABLEKS                       R18 R2 K28 ["Utils"]
      122 GETTABLEKS                       R18 R18 K33 ["EvalController"]
      124 GETTABLEKS                       R19 R2 K34 ["UIToolRegistry"]
      126 GETTABLEKS                       R20 R2 K35 ["FlagUtils"]
      128 GETTABLEKS                       R20 R20 K36 ["getIsAssistantUseRemoteService"]
      130 GETTABLEKS                       R20 R20 K37 ["get"]
      132 GETTABLEKS                       R21 R2 K28 ["Utils"]
      134 GETTABLEKS                       R21 R21 K38 ["Tools"]
      136 GETTABLEKS                       R22 R9 K23 ["Util"]
      138 GETTABLEKS                       R22 R22 K39 ["Logging"]
      140 GETTABLEKS                       R23 R9 K26 ["Types"]
      142 GETTABLEKS                       R24 R9 K40 ["MultiplexedClient"]
      144 GETTABLEKS                       R25 R9 K23 ["Util"]
      146 GETTABLEKS                       R25 R25 K41 ["Observable"]
      148 GETTABLEKS                       R26 R9 K42 ["PeerTransport"]
      150 GETTABLEKS                       R27 R9 K43 ["Promise"]
      152 GETTABLEKS                       R28 R9 K44 ["Server"]
      154 GETTABLEKS                       R29 R9 K45 ["ServerRegistry"]
      156 GETTABLEKS                       R30 R9 K46 ["StreamableHttpClient"]
      158 GETTABLEKS                       R30 R30 K47 ["StreamableHttpClientTransport"]
      160 GETTABLEKS                       R31 R9 K48 ["ToolRegistry"]
      162 GETTABLEKS                       R32 R2 K49 ["IntegrationManagement"]
      164 GETTABLEKS                       R32 R32 K50 ["IntegrationManager"]
      166 GETTABLEKS                       R33 R2 K51 ["Guest"]
      168 GETTABLEKS                       R33 R33 K52 ["Environment"]
      170 GETTABLEKS                       R34 R9 K46 ["StreamableHttpClient"]
      172 GETTABLEKS                       R34 R34 K53 ["StreamingClientFactory"]
      174 GETTABLEKS                       R35 R9 K54 ["HttpVariantClientTransport"]
      176 GETTABLEKS                       R35 R35 K54 ["HttpVariantClientTransport"]
      178 GETTABLEKS                       R36 R2 K28 ["Utils"]
      180 GETTABLEKS                       R36 R36 K55 ["MultiDataModelToolUtil"]
      182 GETTABLEKS                       R37 R2 K28 ["Utils"]
      184 GETTABLEKS                       R37 R37 K56 ["Time"]
      186 GETTABLEKS                       R38 R2 K38 ["Tools"]
      188 GETTABLEKS                       R38 R38 K57 ["BestPracticesHint"]
      190 GETTABLEKS                       R39 R2 K38 ["Tools"]
      192 GETTABLEKS                       R39 R39 K58 ["ToolTypes"]
      194 GETTABLEKS                       R39 R39 K59 ["ToolNames"]
      196 GETTABLEKS                       R40 R3 K60 ["join"]
      198 DUPTABLE                         R41 K62 [{"capabilities"}]
      199 DUPTABLE                         R42 K66 [{"experimental", "roots", "sampling"}]
      200 GETTABLEKS                       R43 R23 K67 ["emptyObject"]
      202 CALL                             R43 0 1
      203 SETTABLEKS                       R43 R42 K63 ["experimental"]
      205 GETTABLEKS                       R43 R23 K67 ["emptyObject"]
      207 CALL                             R43 0 1
      208 SETTABLEKS                       R43 R42 K64 ["roots"]
      210 GETTABLEKS                       R43 R23 K67 ["emptyObject"]
      212 CALL                             R43 0 1
      213 SETTABLEKS                       R43 R42 K65 ["sampling"]
      215 SETTABLEKS                       R42 R41 K61 ["capabilities"]
      217 DUPTABLE                         R42 K62 [{"capabilities"}]
      218 DUPTABLE                         R43 K71 [{"prompts", "resources", "tools"}]
      219 GETTABLEKS                       R44 R23 K67 ["emptyObject"]
      221 CALL                             R44 0 1
      222 SETTABLEKS                       R44 R43 K68 ["prompts"]
      224 GETTABLEKS                       R44 R23 K67 ["emptyObject"]
      226 CALL                             R44 0 1
      227 SETTABLEKS                       R44 R43 K69 ["resources"]
      229 DUPTABLE                         R44 K74 [{["listChanged"] = True}]
      230 SETTABLEKS                       R44 R43 K70 ["tools"]
      232 SETTABLEKS                       R43 R42 K61 ["capabilities"]
      234 GETIMPORT                        R43 K77 [table.freeze]
      236 NEWTABLE                         R44 64 0
      238 GETTABLEKS                       R45 R39 K78 ["OpenPlugin"]
      240 DUPTABLE                         R46 K81 [{"internal", "external"}]
      241 GETTABLEKS                       R47 R5 K82 ["FFlagAssistantActivatePluginTool"]
      243 SETTABLEKS                       R47 R46 K79 ["internal"]
      245 GETTABLEKS                       R47 R5 K82 ["FFlagAssistantActivatePluginTool"]
      247 SETTABLEKS                       R47 R46 K80 ["external"]
      249 SETTABLE                         R46 R44 R45
      250 GETTABLEKS                       R45 R39 K83 ["ListPluginActions"]
      252 DUPTABLE                         R46 K81 [{"internal", "external"}]
      253 GETTABLEKS                       R47 R5 K82 ["FFlagAssistantActivatePluginTool"]
      255 SETTABLEKS                       R47 R46 K79 ["internal"]
      257 GETTABLEKS                       R47 R5 K82 ["FFlagAssistantActivatePluginTool"]
      259 SETTABLEKS                       R47 R46 K80 ["external"]
      261 SETTABLE                         R46 R44 R45
      262 GETTABLEKS                       R45 R39 K84 ["AnimationGen"]
      264 DUPTABLE                         R46 K85 [{["internal"] = True, ["external"]}]
      265 GETTABLEKS                       R47 R5 K86 ["FFlagAssistantAnimationGenEnableExternalMCP"]
      267 SETTABLEKS                       R47 R46 K80 ["external"]
      269 SETTABLE                         R46 R44 R45
      270 GETTABLEKS                       R45 R39 K87 ["AskInput"]
      272 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      273 SETTABLE                         R46 R44 R45
      274 GETTABLEKS                       R45 R39 K90 ["AssetInsert"]
      276 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      277 SETTABLE                         R46 R44 R45
      278 GETTABLEKS                       R45 R39 K92 ["AssetSearch"]
      280 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      281 SETTABLE                         R46 R44 R45
      282 GETTABLEKS                       R45 R39 K93 ["AvatarAutoSetup"]
      284 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      285 SETTABLE                         R46 R44 R45
      286 GETTABLEKS                       R45 R39 K94 ["AvatarGen"]
      288 DUPTABLE                         R46 K81 [{"internal", "external"}]
      289 GETTABLEKS                       R47 R5 K95 ["FFlagAssistantAvatarGenTool"]
      291 SETTABLEKS                       R47 R46 K79 ["internal"]
      293 GETTABLEKS                       R47 R5 K95 ["FFlagAssistantAvatarGenTool"]
      295 SETTABLEKS                       R47 R46 K80 ["external"]
      297 SETTABLE                         R46 R44 R45
      298 GETTABLEKS                       R45 R39 K96 ["BestPractices"]
      300 NEWTABLE                         R47 0 0
      302 DUPTABLE                         R48 K98 [{"__index"}]
      303 DUPCLOSURE                       R49 K99 [PROTO_0]
      304 CAPTURE                          VAL R5
      305 SETTABLEKS                       R49 R48 K97 ["__index"]
      307 FASTCALL2                        SETMETATABLE R47 R48 ; [+3]
      309 GETIMPORT                        R46 K101 [setmetatable]
      311 CALL                             R46 2 1
      312 SETTABLE                         R46 R44 R45
      313 GETTABLEKS                       R45 R39 K102 ["CapturePluginGui"]
      315 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      316 GETTABLEKS                       R47 R5 K104 ["FFlagAssistantListPluginGuisTool"]
      318 JUMPIFNOT                        R47 ; [+2]
      319 GETTABLEKS                       R47 R5 K105 ["FFlagAssistantCapturePluginGuiTool"]
      321 SETTABLEKS                       R47 R46 K80 ["external"]
      323 SETTABLE                         R46 R44 R45
      324 GETTABLEKS                       R45 R39 K106 ["CharacterNavigation"]
      326 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      327 SETTABLE                         R46 R44 R45
      328 GETTABLEKS                       R45 R39 K107 ["ClosePlace"]
      330 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      331 GETTABLEKS                       R47 R5 K108 ["FFlagAssistantMcpOpenPlaceTool"]
      333 SETTABLEKS                       R47 R46 K80 ["external"]
      335 SETTABLE                         R46 R44 R45
      336 GETTABLEKS                       R45 R39 K109 ["CompleteTodoItems"]
      338 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      339 SETTABLE                         R46 R44 R45
      340 GETTABLEKS                       R45 R39 K110 ["CreateSkill"]
      342 DUPTABLE                         R46 K85 [{["internal"] = True, ["external"]}]
      343 GETTABLEKS                       R47 R5 K111 ["FFlagAssistantMcpListSkillsTool"]
      345 SETTABLEKS                       R47 R46 K80 ["external"]
      347 SETTABLE                         R46 R44 R45
      348 GETTABLEKS                       R45 R39 K112 ["EditSkill"]
      350 DUPTABLE                         R46 K85 [{["internal"] = True, ["external"]}]
      351 GETTABLEKS                       R47 R5 K111 ["FFlagAssistantMcpListSkillsTool"]
      353 SETTABLEKS                       R47 R46 K80 ["external"]
      355 SETTABLE                         R46 R44 R45
      356 GETTABLEKS                       R45 R39 K113 ["ExecuteLuau"]
      358 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      359 SETTABLE                         R46 R44 R45
      360 GETTABLEKS                       R45 R39 K114 ["FileSearch"]
      362 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      363 SETTABLE                         R46 R44 R45
      364 GETTABLEKS                       R45 R39 K115 ["FinalizePlan"]
      366 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      367 SETTABLE                         R46 R44 R45
      368 GETTABLEKS                       R45 R39 K116 ["FromHistory"]
      370 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      371 SETTABLE                         R46 R44 R45
      372 GETTABLEKS                       R45 R39 K117 ["GameTree"]
      374 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      375 SETTABLE                         R46 R44 R45
      376 GETTABLEKS                       R45 R39 K118 ["GenerateScene"]
      378 DUPTABLE                         R46 K81 [{"internal", "external"}]
      379 GETTABLEKS                       R47 R5 K119 ["FFlagAssistantGenerateLayoutTool"]
      381 SETTABLEKS                       R47 R46 K79 ["internal"]
      383 GETTABLEKS                       R47 R5 K119 ["FFlagAssistantGenerateLayoutTool"]
      385 SETTABLEKS                       R47 R46 K80 ["external"]
      387 SETTABLE                         R46 R44 R45
      388 GETTABLEKS                       R45 R39 K120 ["GetConsoleOutput"]
      390 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      391 SETTABLE                         R46 R44 R45
      392 GETTABLEKS                       R45 R39 K121 ["GetStudioState"]
      394 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      395 SETTABLE                         R46 R44 R45
      396 GETTABLEKS                       R45 R39 K122 ["GrepSearch"]
      398 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      399 SETTABLE                         R46 R44 R45
      400 GETTABLEKS                       R45 R39 K123 ["HttpGet"]
      402 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      403 SETTABLE                         R46 R44 R45
      404 GETTABLEKS                       R45 R39 K124 ["InspectInstance"]
      406 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      407 SETTABLE                         R46 R44 R45
      408 GETTABLEKS                       R45 R39 K125 ["JobWait"]
      410 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      411 SETTABLE                         R46 R44 R45
      412 GETTABLEKS                       R45 R39 K126 ["ListPlace"]
      414 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      415 GETTABLEKS                       R47 R5 K127 ["FFlagAssistantMcpListPlaceTool"]
      417 SETTABLEKS                       R47 R46 K80 ["external"]
      419 SETTABLE                         R46 R44 R45
      420 GETTABLEKS                       R45 R39 K128 ["ListPluginGuis"]
      422 DUPTABLE                         R46 K81 [{"internal", "external"}]
      423 GETTABLEKS                       R47 R5 K104 ["FFlagAssistantListPluginGuisTool"]
      425 SETTABLEKS                       R47 R46 K79 ["internal"]
      427 GETTABLEKS                       R47 R5 K104 ["FFlagAssistantListPluginGuisTool"]
      429 SETTABLEKS                       R47 R46 K80 ["external"]
      431 SETTABLE                         R46 R44 R45
      432 GETTABLEKS                       R45 R39 K129 ["ListRobloxStudios"]
      434 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      435 GETTABLEKS                       R47 R5 K130 ["FFlagAssistantMcpListStudiosTool"]
      437 SETTABLEKS                       R47 R46 K80 ["external"]
      439 SETTABLE                         R46 R44 R45
      440 GETTABLEKS                       R45 R39 K131 ["ListSkills"]
      442 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      443 GETTABLEKS                       R47 R5 K111 ["FFlagAssistantMcpListSkillsTool"]
      445 SETTABLEKS                       R47 R46 K80 ["external"]
      447 SETTABLE                         R46 R44 R45
      448 GETTABLEKS                       R45 R39 K132 ["MaterialGen"]
      450 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      451 SETTABLE                         R46 R44 R45
      452 GETTABLEKS                       R45 R39 K133 ["MeshGen"]
      454 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      455 SETTABLE                         R46 R44 R45
      456 GETTABLEKS                       R45 R39 K134 ["MultiEdit"]
      458 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      459 SETTABLE                         R46 R44 R45
      460 GETTABLEKS                       R45 R39 K135 ["MultiPlayerAgentsCommunication"]
      462 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      463 SETTABLE                         R46 R44 R45
      464 GETTABLEKS                       R45 R39 K136 ["OpenCloudInvoke"]
      466 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      467 GETTABLEKS                       R47 R5 K137 ["FFlagAssistantOpenCloudInvokeTool"]
      469 JUMPIFNOT                        R47 ; [+2]
      470 GETTABLEKS                       R47 R5 K138 ["EngineFeatureAssistantExecuteLuauArguments"]
      472 SETTABLEKS                       R47 R46 K80 ["external"]
      474 SETTABLE                         R46 R44 R45
      475 GETTABLEKS                       R45 R39 K139 ["OpenPlace"]
      477 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      478 GETTABLEKS                       R47 R5 K108 ["FFlagAssistantMcpOpenPlaceTool"]
      480 SETTABLEKS                       R47 R46 K80 ["external"]
      482 SETTABLE                         R46 R44 R45
      483 GETTABLEKS                       R45 R39 K140 ["PlaytestLook"]
      485 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      486 SETTABLE                         R46 R44 R45
      487 GETTABLEKS                       R45 R39 K141 ["PrimitiveGen"]
      489 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      490 SETTABLE                         R46 R44 R45
      491 GETTABLEKS                       R45 R39 K142 ["QuestionAnswer"]
      493 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      494 SETTABLE                         R46 R44 R45
      495 GETTABLEKS                       R45 R39 K143 ["ReadFile"]
      497 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      498 SETTABLE                         R46 R44 R45
      499 GETTABLEKS                       R45 R39 K144 ["SavePlace"]
      501 DUPTABLE                         R46 K81 [{"internal", "external"}]
      502 GETTABLEKS                       R47 R5 K145 ["FFlagAssistantSavePlaceTool"]
      504 SETTABLEKS                       R47 R46 K79 ["internal"]
      506 GETTABLEKS                       R47 R5 K145 ["FFlagAssistantSavePlaceTool"]
      508 SETTABLEKS                       R47 R46 K80 ["external"]
      510 SETTABLE                         R46 R44 R45
      511 GETTABLEKS                       R45 R39 K146 ["ScreenCapture"]
      513 DUPTABLE                         R46 K147 [{["internal"] = False, ["external"] = True}]
      514 SETTABLE                         R46 R44 R45
      515 GETTABLEKS                       R45 R39 K148 ["SegmentMesh"]
      517 DUPTABLE                         R46 K81 [{"internal", "external"}]
      518 GETTABLEKS                       R47 R5 K149 ["FFlagAssistantSegmentMeshTool"]
      520 SETTABLEKS                       R47 R46 K79 ["internal"]
      522 GETTABLEKS                       R47 R5 K149 ["FFlagAssistantSegmentMeshTool"]
      524 SETTABLEKS                       R47 R46 K80 ["external"]
      526 SETTABLE                         R46 R44 R45
      527 GETTABLEKS                       R45 R39 K150 ["Skill"]
      529 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      530 SETTABLE                         R46 R44 R45
      531 GETTABLEKS                       R45 R39 K151 ["StartMultiPlayerAgents"]
      533 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      534 SETTABLE                         R46 R44 R45
      535 GETTABLEKS                       R45 R39 K152 ["StartStopPlay"]
      537 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      538 SETTABLE                         R46 R44 R45
      539 GETTABLEKS                       R45 R39 K153 ["StopMultiPlayerAgents"]
      541 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      542 SETTABLE                         R46 R44 R45
      543 GETTABLEKS                       R45 R39 K154 ["StoreImage"]
      545 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      546 SETTABLE                         R46 R44 R45
      547 GETTABLEKS                       R45 R39 K155 ["Subagent"]
      549 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      550 SETTABLE                         R46 R44 R45
      551 GETTABLEKS                       R45 R39 K156 ["SubmitFeedback"]
      553 DUPTABLE                         R46 K103 [{["internal"] = False, ["external"]}]
      554 GETTABLEKS                       R47 R5 K157 ["FFlagAssistantMcpSubmitFeedbackTool"]
      556 SETTABLEKS                       R47 R46 K80 ["external"]
      558 SETTABLE                         R46 R44 R45
      559 GETTABLEKS                       R45 R39 K158 ["TextureGen"]
      561 DUPTABLE                         R46 K81 [{"internal", "external"}]
      562 GETTABLEKS                       R47 R5 K159 ["FFlagAssistantTextureGenTool"]
      564 SETTABLEKS                       R47 R46 K79 ["internal"]
      566 GETTABLEKS                       R47 R5 K159 ["FFlagAssistantTextureGenTool"]
      568 SETTABLEKS                       R47 R46 K80 ["external"]
      570 SETTABLE                         R46 R44 R45
      571 GETTABLEKS                       R45 R39 K160 ["UpdatePlan"]
      573 DUPTABLE                         R46 K89 [{["internal"] = True, ["external"] = False}]
      574 SETTABLE                         R46 R44 R45
      575 GETTABLEKS                       R45 R39 K161 ["UploadImage"]
      577 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      578 SETTABLE                         R46 R44 R45
      579 GETTABLEKS                       R45 R39 K162 ["UserKeyboardInput"]
      581 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      582 SETTABLE                         R46 R44 R45
      583 GETTABLEKS                       R45 R39 K163 ["UserMouseInput"]
      585 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      586 SETTABLE                         R46 R44 R45
      587 GETTABLEKS                       R45 R39 K164 ["VideoCapture"]
      589 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      590 SETTABLE                         R46 R44 R45
      591 GETTABLEKS                       R45 R39 K165 ["WaitForMultiPlayerAgentsCommunication"]
      593 DUPTABLE                         R46 K91 [{["internal"] = True, ["external"] = True}]
      594 SETTABLE                         R46 R44 R45
      595 CALL                             R43 1 1
      596 NEWTABLE                         R44 2 0
      598 GETTABLEKS                       R45 R39 K136 ["OpenCloudInvoke"]
      600 LOADB                            R46 1
      601 SETTABLE                         R46 R44 R45
      602 GETTABLEKS                       R45 R39 K156 ["SubmitFeedback"]
      604 LOADB                            R46 1
      605 SETTABLE                         R46 R44 R45
      606 GETTABLEKS                       R45 R5 K108 ["FFlagAssistantMcpOpenPlaceTool"]
      608 JUMPIFNOT                        R45 ; [+8]
      609 GETTABLEKS                       R45 R39 K139 ["OpenPlace"]
      611 LOADB                            R46 1
      612 SETTABLE                         R46 R44 R45
      613 GETTABLEKS                       R45 R39 K107 ["ClosePlace"]
      615 LOADB                            R46 1
      616 SETTABLE                         R46 R44 R45
      617 GETIMPORT                        R45 K77 [table.freeze]
      619 MOVE                             R46 R44
      620 CALL                             R45 1 0
      621 NEWTABLE                         R45 0 0
      623 LOADN                            R46 0
      624 LOADNIL                          R47
      625 LOADNIL                          R48
      626 LOADN                            R49 0
      627 DUPCLOSURE                       R50 K166 [PROTO_1]
      628 CAPTURE                          VAL R5
      629 CAPTURE                          VAL R33
      630 DUPCLOSURE                       R51 K167 [PROTO_2]
      631 CAPTURE                          VAL R39
      632 NEWCLOSURE                       R52 P3
      633 CAPTURE                          VAL R5
      634 CAPTURE                          VAL R33
      635 CAPTURE                          VAL R39
      636 CAPTURE                          REF R46
      637 CAPTURE                          REF R49
      638 CAPTURE                          VAL R45
      639 CAPTURE                          REF R47
      640 CAPTURE                          REF R48
      641 NEWCLOSURE                       R53 P4
      642 CAPTURE                          REF R49
      643 CAPTURE                          VAL R45
      644 CAPTURE                          REF R47
      645 CAPTURE                          REF R48
      646 NEWCLOSURE                       R54 P5
      647 CAPTURE                          REF R47
      648 CAPTURE                          REF R48
      649 CAPTURE                          VAL R45
      650 NEWTABLE                         R55 4 0
      652 GETTABLEKS                       R56 R39 K96 ["BestPractices"]
      654 LOADB                            R57 1
      655 SETTABLE                         R57 R55 R56
      656 GETTABLEKS                       R56 R39 K126 ["ListPlace"]
      658 LOADB                            R57 1
      659 SETTABLE                         R57 R55 R56
      660 GETTABLEKS                       R56 R39 K129 ["ListRobloxStudios"]
      662 LOADB                            R57 1
      663 SETTABLE                         R57 R55 R56
      664 GETTABLEKS                       R56 R39 K156 ["SubmitFeedback"]
      666 LOADB                            R57 1
      667 SETTABLE                         R57 R55 R56
      668 GETTABLEKS                       R56 R5 K108 ["FFlagAssistantMcpOpenPlaceTool"]
      670 JUMPIFNOT                        R56 ; [+8]
      671 GETTABLEKS                       R56 R39 K139 ["OpenPlace"]
      673 LOADB                            R57 1
      674 SETTABLE                         R57 R55 R56
      675 GETTABLEKS                       R56 R39 K107 ["ClosePlace"]
      677 LOADB                            R57 1
      678 SETTABLE                         R57 R55 R56
      679 GETIMPORT                        R56 K77 [table.freeze]
      681 MOVE                             R57 R55
      682 CALL                             R56 1 0
      683 GETIMPORT                        R56 K77 [table.freeze]
      685 NEWTABLE                         R57 4 0
      687 GETTABLEKS                       R58 R39 K96 ["BestPractices"]
      689 LOADB                            R59 1
      690 SETTABLE                         R59 R57 R58
      691 GETTABLEKS                       R58 R39 K129 ["ListRobloxStudios"]
      693 LOADB                            R59 1
      694 SETTABLE                         R59 R57 R58
      695 GETTABLEKS                       R58 R39 K156 ["SubmitFeedback"]
      697 LOADB                            R59 1
      698 SETTABLE                         R59 R57 R58
      699 CALL                             R56 1 1
      700 DUPCLOSURE                       R57 K168 [PROTO_9]
      701 CAPTURE                          VAL R5
      702 CAPTURE                          VAL R56
      703 LOADNIL                          R58
      704 NEWCLOSURE                       R59 P7
      705 CAPTURE                          REF R58
      706 DUPCLOSURE                       R60 K169 [PROTO_11]
      707 DUPCLOSURE                       R61 K170 [PROTO_12]
      708 DUPCLOSURE                       R62 K171 [PROTO_13]
      709 DUPCLOSURE                       R63 K172 [PROTO_14]
      710 DUPCLOSURE                       R64 K173 [PROTO_15]
      711 CAPTURE                          VAL R60
      712 DUPCLOSURE                       R65 K174 [PROTO_16]
      713 CAPTURE                          VAL R31
      714 CAPTURE                          VAL R43
      715 DUPCLOSURE                       R66 K175 [PROTO_17]
      716 CAPTURE                          VAL R31
      717 CAPTURE                          VAL R43
      718 DUPCLOSURE                       R67 K176 [PROTO_20]
      719 CAPTURE                          VAL R44
      720 CAPTURE                          VAL R16
      721 CAPTURE                          VAL R5
      722 CAPTURE                          VAL R55
      723 CAPTURE                          VAL R10
      724 CAPTURE                          VAL R17
      725 CAPTURE                          VAL R31
      726 CAPTURE                          VAL R39
      727 CAPTURE                          VAL R19
      728 CAPTURE                          VAL R36
      729 CAPTURE                          VAL R40
      730 CAPTURE                          VAL R67
      731 CAPTURE                          VAL R14
      732 DUPCLOSURE                       R68 K177 [PROTO_21]
      733 CAPTURE                          VAL R19
      734 CAPTURE                          VAL R33
      735 CAPTURE                          VAL R17
      736 CAPTURE                          VAL R15
      737 CAPTURE                          VAL R39
      738 DUPCLOSURE                       R69 K178 [PROTO_22]
      739 CAPTURE                          VAL R39
      740 CAPTURE                          VAL R15
      741 DUPCLOSURE                       R70 K179 [PROTO_23]
      742 CAPTURE                          VAL R27
      743 CAPTURE                          VAL R23
      744 DUPCLOSURE                       R71 K180 [PROTO_24]
      745 CAPTURE                          VAL R5
      746 CAPTURE                          VAL R33
      747 DUPCLOSURE                       R72 K181 [PROTO_25]
      748 CAPTURE                          VAL R19
      749 CAPTURE                          VAL R38
      750 DUPCLOSURE                       R73 K182 [PROTO_26]
      751 NEWCLOSURE                       R74 P22
      752 CAPTURE                          VAL R28
      753 CAPTURE                          VAL R42
      754 CAPTURE                          VAL R66
      755 CAPTURE                          VAL R31
      756 CAPTURE                          VAL R5
      757 CAPTURE                          VAL R18
      758 CAPTURE                          VAL R61
      759 CAPTURE                          REF R58
      760 CAPTURE                          VAL R11
      761 CAPTURE                          VAL R60
      762 CAPTURE                          VAL R64
      763 CAPTURE                          VAL R39
      764 CAPTURE                          VAL R68
      765 CAPTURE                          VAL R14
      766 CAPTURE                          VAL R72
      767 CAPTURE                          VAL R67
      768 CAPTURE                          VAL R21
      769 SETGLOBAL                        R74 K183 ["getBuiltinServer"]
      771 DUPCLOSURE                       R74 K184 [PROTO_32]
      772 CAPTURE                          VAL R29
      773 SETGLOBAL                        R74 K185 ["startLocalServer"]
      775 NEWCLOSURE                       R74 P24
      776 CAPTURE                          VAL R28
      777 CAPTURE                          VAL R42
      778 CAPTURE                          VAL R25
      779 CAPTURE                          VAL R33
      780 CAPTURE                          VAL R5
      781 CAPTURE                          VAL R7
      782 CAPTURE                          VAL R65
      783 CAPTURE                          VAL R72
      784 CAPTURE                          VAL R68
      785 CAPTURE                          VAL R14
      786 CAPTURE                          VAL R69
      787 CAPTURE                          VAL R8
      788 CAPTURE                          VAL R70
      789 CAPTURE                          VAL R1
      790 CAPTURE                          VAL R37
      791 CAPTURE                          VAL R56
      792 CAPTURE                          VAL R67
      793 CAPTURE                          VAL R71
      794 CAPTURE                          VAL R38
      795 CAPTURE                          VAL R73
      796 CAPTURE                          VAL R39
      797 CAPTURE                          REF R46
      798 CAPTURE                          REF R49
      799 CAPTURE                          VAL R45
      800 CAPTURE                          REF R47
      801 CAPTURE                          REF R48
      802 CAPTURE                          VAL R23
      803 CAPTURE                          VAL R29
      804 CAPTURE                          VAL R27
      805 SETGLOBAL                        R74 K186 ["startExternalServer"]
      807 DUPCLOSURE                       R74 K187 [PROTO_48]
      808 CAPTURE                          VAL R26
      809 DUPCLOSURE                       R75 K188 [PROTO_50]
      810 CAPTURE                          VAL R22
      811 CAPTURE                          VAL R5
      812 CAPTURE                          VAL R34
      813 CAPTURE                          VAL R1
      814 DUPCLOSURE                       R76 K189 [PROTO_53]
      815 CAPTURE                          VAL R26
      816 CAPTURE                          VAL R27
      817 CAPTURE                          VAL R24
      818 CAPTURE                          VAL R12
      819 CAPTURE                          VAL R23
      820 CAPTURE                          VAL R20
      821 CAPTURE                          VAL R13
      822 CAPTURE                          VAL R5
      823 CAPTURE                          VAL R41
      824 CAPTURE                          VAL R33
      825 CAPTURE                          VAL R32
      826 CAPTURE                          VAL R35
      827 CAPTURE                          VAL R30
      828 CAPTURE                          VAL R4
      829 DUPTABLE                         R77 K204 [{["promiseMcpHost"], ["configureModelContextProtocol"], ["startLocalServer"], ["startExternalServer"], ["waitForExternalToolCallsAsync"], ["clearExternalToolCalls"], ["setToolEnabledStates"], ["TOOL_AVAILABILITY"], ["trackExternalToolCalls"], ["callTool"], ["isBlockedInPlayMode"], ["patchToolDefinitionWithStudioId"], ["resolveStudioIdToolCall"], ["reportMcpToolCall"], ["STUDIO_SESSION_MISMATCH_CODE"] = -32010}]
      830 SETTABLEKS                       R76 R77 K190 ["promiseMcpHost"]
      832 SETTABLEKS                       R75 R77 K191 ["configureModelContextProtocol"]
      834 GETGLOBAL                        R78 K185 ["startLocalServer"]
      836 SETTABLEKS                       R78 R77 K185 ["startLocalServer"]
      838 GETGLOBAL                        R78 K186 ["startExternalServer"]
      840 SETTABLEKS                       R78 R77 K186 ["startExternalServer"]
      842 SETTABLEKS                       R54 R77 K192 ["waitForExternalToolCallsAsync"]
      844 SETTABLEKS                       R53 R77 K193 ["clearExternalToolCalls"]
      846 SETTABLEKS                       R59 R77 K194 ["setToolEnabledStates"]
      848 SETTABLEKS                       R43 R77 K195 ["TOOL_AVAILABILITY"]
      850 SETTABLEKS                       R52 R77 K196 ["trackExternalToolCalls"]
      852 SETTABLEKS                       R67 R77 K197 ["callTool"]
      854 SETTABLEKS                       R57 R77 K198 ["isBlockedInPlayMode"]
      856 SETTABLEKS                       R69 R77 K199 ["patchToolDefinitionWithStudioId"]
      858 SETTABLEKS                       R70 R77 K200 ["resolveStudioIdToolCall"]
      860 SETTABLEKS                       R71 R77 K201 ["reportMcpToolCall"]
      862 CLOSEUPVALS                      R46
      863 RETURN                           R77 1
