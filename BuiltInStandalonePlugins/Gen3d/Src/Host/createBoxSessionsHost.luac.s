PROTO_0:
        0 JUMPIFEQKNIL                     R0 ; [+13]
        2 GETTABLEKS                       R2 R0 K0 ["status"]
        4 GETTABLEKS                       R3 R1 K0 ["status"]
        6 JUMPIFNOTEQ                      R2 R3 ; [+7]
        8 GETTABLEKS                       R2 R0 K1 ["message"]
       10 GETTABLEKS                       R3 R1 K1 ["message"]
       12 JUMPIFEQ                         R2 R3 ; [+3]
       14 LOADB                            R2 0
       15 RETURN                           R2 1
       16 GETTABLEKS                       R2 R0 K2 ["actions"]
       18 JUMPIF                           R2 ; [+2]
       19 NEWTABLE                         R2 0 0
       21 GETTABLEKS                       R3 R1 K2 ["actions"]
       23 JUMPIF                           R3 ; [+2]
       24 NEWTABLE                         R3 0 0
       26 LENGTH                           R4 R2
       27 LENGTH                           R5 R3
       28 JUMPIFEQ                         R4 R5 ; [+3]
       30 LOADB                            R4 0
       31 RETURN                           R4 1
       32 MOVE                             R4 R2
       33 LOADNIL                          R5
       34 LOADNIL                          R6
       35 FORGPREP                         R4
       36 GETTABLE                         R9 R3 R7
       37 GETTABLEKS                       R10 R8 K3 ["id"]
       39 GETTABLEKS                       R11 R9 K3 ["id"]
       41 JUMPIFNOTEQ                      R10 R11 ; [+13]
       43 GETTABLEKS                       R10 R8 K4 ["icon"]
       45 GETTABLEKS                       R11 R9 K4 ["icon"]
       47 JUMPIFNOTEQ                      R10 R11 ; [+7]
       49 GETTABLEKS                       R10 R8 K5 ["tooltip"]
       51 GETTABLEKS                       R11 R9 K5 ["tooltip"]
       53 JUMPIFEQ                         R10 R11 ; [+3]
       55 LOADB                            R10 0
       56 RETURN                           R10 1
       57 FORGLOOP                         R4 2 ; [-22]
       59 LOADB                            R4 1
       60 RETURN                           R4 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetAttributes"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 FASTCALL1                        TYPEOF R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K2 [typeof]
       10 CALL                             R7 1 1
       11 JUMPIFEQKS                       R5 K3 ["RBX_Gen3dBoxSessionId"] ; [+8]
       13 JUMPIFEQKS                       R7 K4 ["string"] ; [+5]
       15 JUMPIFEQKS                       R7 K5 ["number"] ; [+3]
       17 JUMPIFNOTEQKS                    R7 K6 ["boolean"] ; [+2]
       19 SETTABLE                         R6 R1 R5
       20 FORGLOOP                         R2 2 ; [-15]
       22 RETURN                           R1 1

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 LOADN                            R9 1
        7 LOADN                            R10 9
        8 FASTCALL3                        STRING_SUB R5 R9 R10
       10 MOVE                             R8 R5
       11 GETIMPORT                        R7 K2 [string.sub]
       13 CALL                             R7 3 1
       14 JUMPIFNOTEQKS                    R7 K3 ["RBX_Gen3d"] ; [+2]
       16 SETTABLE                         R6 R1 R5
       17 FORGLOOP                         R2 2 ; [-12]
       19 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["sessionId"]
        2 GETTABLEKS                       R4 R1 K0 ["sessionId"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R8 K2 [{"sessionId", "attributes"}]
        7 SETTABLEKS                       R4 R8 K0 ["sessionId"]
        9 GETUPVAL                         R9 1
       10 GETTABLEKS                       R10 R5 K3 ["instance"]
       12 CALL                             R9 1 1
       13 SETTABLEKS                       R9 R8 K1 ["attributes"]
       15 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       17 MOVE                             R7 R0
       18 GETIMPORT                        R6 K6 [table.insert]
       20 CALL                             R6 2 0
       21 FORGLOOP                         R1 2 ; [-16]
       23 GETIMPORT                        R1 K8 [table.sort]
       25 MOVE                             R2 R0
       26 DUPCLOSURE                       R3 K9 [PROTO_3]
       27 CALL                             R1 2 0
       28 GETUPVAL                         R1 2
       29 GETTABLEKS                       R1 R1 K10 ["Edit"]
       31 GETTABLEKS                       R1 R1 K11 ["publishBoxes"]
       33 GETUPVAL                         R2 3
       34 DUPTABLE                         R3 K14 [{"boxes", "editSessionId"}]
       35 SETTABLEKS                       R0 R3 K12 ["boxes"]
       37 GETUPVAL                         R4 4
       38 SETTABLEKS                       R4 R3 K13 ["editSessionId"]
       40 CALL                             R1 2 0
       41 RETURN                           R0 0

PROTO_5:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["Edit"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 GETVARARGS                       R4 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Action"]
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 GETTABLEKS                       R3 R3 K1 ["id"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Focus"]
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R1 K0 ["shown"]
        3 MOVE                             R5 R2
        4 CALL                             R3 2 1
        5 JUMPIFNOT                        R3 ; [+1]
        6 RETURN                           R0 0
        7 SETTABLEKS                       R2 R1 K0 ["shown"]
        9 GETTABLEKS                       R3 R2 K1 ["actions"]
       11 JUMPIF                           R3 ; [+2]
       12 NEWTABLE                         R3 0 0
       14 NEWTABLE                         R4 0 0
       16 MOVE                             R5 R3
       17 LOADNIL                          R6
       18 LOADNIL                          R7
       19 FORGPREP                         R5
       20 DUPTABLE                         R12 K5 [{"icon", "tooltip", "onActivated"}]
       21 GETTABLEKS                       R13 R9 K2 ["icon"]
       23 SETTABLEKS                       R13 R12 K2 ["icon"]
       25 GETTABLEKS                       R13 R9 K3 ["tooltip"]
       27 SETTABLEKS                       R13 R12 K3 ["tooltip"]
       29 NEWCLOSURE                       R13 P0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R9
       34 SETTABLEKS                       R13 R12 K4 ["onActivated"]
       36 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       38 MOVE                             R11 R4
       39 GETIMPORT                        R10 K8 [table.insert]
       41 CALL                             R10 2 0
       42 FORGLOOP                         R5 2 ; [-23]
       44 GETUPVAL                         R5 3
       45 GETTABLEKS                       R5 R5 K9 ["setStatus"]
       47 GETTABLEKS                       R6 R1 K10 ["box"]
       49 GETTABLEKS                       R7 R2 K11 ["status"]
       51 GETTABLEKS                       R8 R2 K12 ["message"]
       53 DUPTABLE                         R9 K13 [{"onActivated", "actions"}]
       54 NEWCLOSURE                       R10 P1
       55 CAPTURE                          UPVAL U1
       56 CAPTURE                          UPVAL U2
       57 CAPTURE                          VAL R0
       58 SETTABLEKS                       R10 R9 K4 ["onActivated"]
       60 SETTABLEKS                       R4 R9 K1 ["actions"]
       62 CALL                             R5 4 0
       63 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["written"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLE                         R7 R1 R5
        6 JUMPIFNOTEQKNIL                  R7 ; [+11]
        8 GETTABLEKS                       R7 R0 K1 ["instance"]
       10 MOVE                             R9 R5
       11 NAMECALL                         R7 R7 K2 ["GetAttribute"]
       13 CALL                             R7 2 1
       14 JUMPIFEQKNIL                     R7 ; [+3]
       16 LOADB                            R7 1
       17 RETURN                           R7 1
       18 FORGLOOP                         R2 1 ; [-14]
       20 MOVE                             R2 R1
       21 LOADNIL                          R3
       22 LOADNIL                          R4
       23 FORGPREP                         R2
       24 JUMPIFEQKS                       R5 K3 ["RBX_Gen3dBoxSessionId"] ; [+11]
       26 GETTABLEKS                       R7 R0 K1 ["instance"]
       28 MOVE                             R9 R5
       29 NAMECALL                         R7 R7 K2 ["GetAttribute"]
       31 CALL                             R7 2 1
       32 JUMPIFEQ                         R7 R6 ; [+3]
       34 LOADB                            R7 1
       35 RETURN                           R7 1
       36 FORGLOOP                         R2 2 ; [-13]
       38 LOADB                            R2 0
       39 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["written"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETUPVAL                         R6 1
        7 GETTABLE                         R5 R6 R3
        8 JUMPIFNOTEQKNIL                  R5 ; [+9]
       10 GETUPVAL                         R5 0
       11 GETTABLEKS                       R5 R5 K1 ["instance"]
       13 MOVE                             R7 R3
       14 LOADNIL                          R8
       15 NAMECALL                         R5 R5 K2 ["SetAttribute"]
       17 CALL                             R5 3 0
       18 FORGLOOP                         R0 1 ; [-13]
       20 GETUPVAL                         R0 1
       21 LOADNIL                          R1
       22 LOADNIL                          R2
       23 FORGPREP                         R0
       24 JUMPIFEQKS                       R3 K3 ["RBX_Gen3dBoxSessionId"] ; [+18]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K1 ["instance"]
       29 MOVE                             R7 R3
       30 NAMECALL                         R5 R5 K4 ["GetAttribute"]
       32 CALL                             R5 2 1
       33 JUMPIFEQ                         R5 R4 ; [+9]
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K1 ["instance"]
       38 MOVE                             R7 R3
       39 MOVE                             R8 R4
       40 NAMECALL                         R5 R5 K2 ["SetAttribute"]
       42 CALL                             R5 3 0
       43 FORGLOOP                         R0 2 ; [-20]
       45 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 CALL                             R3 2 1
        4 JUMPIF                           R3 ; [+11]
        5 LOADNIL                          R3
        6 SETTABLEKS                       R3 R0 K0 ["restoringUntil"]
        8 GETIMPORT                        R3 K3 [table.clone]
       10 MOVE                             R4 R1
       11 CALL                             R3 1 1
       12 SETTABLEKS                       R3 R0 K4 ["written"]
       14 LOADB                            R3 0
       15 RETURN                           R3 1
       16 GETTABLEKS                       R3 R0 K0 ["restoringUntil"]
       18 JUMPIFNOT                        R3 ; [+9]
       19 GETIMPORT                        R3 K7 [os.clock]
       21 CALL                             R3 0 1
       22 GETTABLEKS                       R4 R0 K0 ["restoringUntil"]
       24 JUMPIFNOTLT                      R3 R4 ; [+3]
       26 LOADB                            R3 0
       27 RETURN                           R3 1
       28 LOADNIL                          R3
       29 SETTABLEKS                       R3 R0 K0 ["restoringUntil"]
       31 NEWCLOSURE                       R3 P0
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R1
       34 JUMPIFNOT                        R2 ; [+47]
       35 GETTABLEKS                       R5 R2 K8 ["id"]
       37 GETTABLEKS                       R6 R0 K9 ["stepId"]
       39 JUMPIFNOTEQ                      R5 R6 ; [+2]
       41 LOADB                            R4 0 +1
       42 LOADB                            R4 1
       43 GETTABLEKS                       R5 R2 K8 ["id"]
       45 SETTABLEKS                       R5 R0 K9 ["stepId"]
       47 GETUPVAL                         R5 1
       48 GETTABLEKS                       R7 R2 K8 ["id"]
       50 GETTABLEKS                       R8 R2 K10 ["name"]
       52 NAMECALL                         R5 R5 K11 ["TryBeginRecording"]
       54 CALL                             R5 3 1
       55 MOVE                             R6 R3
       56 CALL                             R6 0 0
       57 JUMPIFNOT                        R5 ; [+27]
       58 GETUPVAL                         R6 1
       59 NAMECALL                         R6 R6 K12 ["GetCanUndo"]
       61 CALL                             R6 1 2
       62 NOT                              R8 R4
       63 JUMPIFNOT                        R8 ; [+6]
       64 GETTABLEKS                       R9 R2 K8 ["id"]
       66 JUMPIFEQ                         R7 R9 ; [+2]
       68 LOADB                            R8 0 +1
       69 LOADB                            R8 1
       70 GETUPVAL                         R9 1
       71 MOVE                             R11 R5
       72 JUMPIFNOT                        R8 ; [+3]
       73 GETIMPORT                        R12 K16 [Enum.FinishRecordingOperation.Append]
       75 JUMP                             ; [+2]
       76 GETIMPORT                        R12 K18 [Enum.FinishRecordingOperation.Commit]
       78 NAMECALL                         R9 R9 K19 ["FinishRecording"]
       80 CALL                             R9 3 0
       81 JUMP                             ; [+3]
       82 GETUPVAL                         R4 2
       83 MOVE                             R5 R3
       84 CALL                             R4 1 0
       85 GETIMPORT                        R4 K3 [table.clone]
       87 MOVE                             R5 R1
       88 CALL                             R4 1 1
       89 SETTABLEKS                       R4 R0 K4 ["written"]
       91 GETUPVAL                         R4 3
       92 GETTABLEKS                       R5 R0 K20 ["instance"]
       94 CALL                             R4 1 1
       95 SETTABLEKS                       R4 R0 K21 ["seen"]
       97 LOADB                            R4 1
       98 RETURN                           R4 1

PROTO_12:
        0 MOVE                             R2 R0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLE                         R7 R1 R5
        5 JUMPIFEQ                         R7 R6 ; [+3]
        7 LOADB                            R7 0
        8 RETURN                           R7 1
        9 FORGLOOP                         R2 2 ; [-6]
       11 MOVE                             R2 R1
       12 LOADNIL                          R3
       13 LOADNIL                          R4
       14 FORGPREP                         R2
       15 GETTABLE                         R7 R0 R5
       16 JUMPIFNOTEQKNIL                  R7 ; [+3]
       18 LOADB                            R7 0
       19 RETURN                           R7 1
       20 FORGLOOP                         R2 1 ; [-6]
       22 LOADB                            R2 1
       23 RETURN                           R2 1

PROTO_13:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 GETUPVAL                         R6 1
        6 GETTABLEKS                       R7 R5 K0 ["instance"]
        8 CALL                             R6 1 1
        9 GETTABLEKS                       R8 R5 K1 ["seen"]
       11 MOVE                             R9 R6
       12 LOADNIL                          R10
       13 LOADNIL                          R11
       14 FORGPREP                         R9
       15 GETTABLE                         R14 R8 R12
       16 JUMPIFEQ                         R14 R13 ; [+3]
       18 LOADB                            R7 0
       19 JUMP                             ; [+14]
       20 FORGLOOP                         R9 2 ; [-6]
       22 MOVE                             R9 R8
       23 LOADNIL                          R10
       24 LOADNIL                          R11
       25 FORGPREP                         R9
       26 GETTABLE                         R14 R6 R12
       27 JUMPIFNOTEQKNIL                  R14 ; [+3]
       29 LOADB                            R7 0
       30 JUMP                             ; [+3]
       31 FORGLOOP                         R9 1 ; [-6]
       33 LOADB                            R7 1
       34 JUMPIF                           R7 ; [+16]
       35 SETTABLEKS                       R6 R5 K1 ["seen"]
       37 GETIMPORT                        R8 K5 [os.clock]
       39 CALL                             R8 0 1
       40 ADDK                             R7 R8 K2 [3]
       41 SETTABLEKS                       R7 R5 K6 ["restoringUntil"]
       43 GETUPVAL                         R7 2
       44 GETUPVAL                         R8 3
       45 GETTABLEKS                       R8 R8 K7 ["Restore"]
       47 MOVE                             R9 R4
       48 MOVE                             R10 R6
       49 CALL                             R7 3 0
       50 LOADB                            R0 1
       51 FORGLOOP                         R1 2 ; [-47]
       53 JUMPIFNOT                        R0 ; [+2]
       54 GETUPVAL                         R1 4
       55 CALL                             R1 0 0
       56 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+7]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["findSession"]
        5 GETUPVAL                         R3 0
        6 MOVE                             R4 R0
        7 CALL                             R2 2 1
        8 JUMP                             ; [+1]
        9 LOADNIL                          R2
       10 JUMPIFNOTEQKNIL                  R2 ; [+3]
       12 LOADB                            R3 0
       13 RETURN                           R3 1
       14 GETUPVAL                         R3 2
       15 MOVE                             R4 R0
       16 MOVE                             R5 R1
       17 GETTABLEKS                       R6 R2 K1 ["box"]
       19 CALL                             R3 3 0
       20 GETUPVAL                         R3 3
       21 GETTABLEKS                       R3 R3 K2 ["setLabelVisible"]
       23 GETTABLEKS                       R4 R1 K1 ["box"]
       25 GETUPVAL                         R6 4
       26 JUMPIFNOTEQ                      R0 R6 ; [+2]
       28 LOADB                            R5 0 +1
       29 LOADB                            R5 1
       30 CALL                             R3 2 0
       31 GETTABLEKS                       R3 R2 K3 ["attributes"]
       33 GETTABLEKS                       R4 R2 K4 ["step"]
       35 JUMPIFNOT                        R4 ; [+13]
       36 GETIMPORT                        R4 K7 [table.clone]
       38 MOVE                             R5 R3
       39 CALL                             R4 1 1
       40 MOVE                             R3 R4
       41 GETUPVAL                         R4 1
       42 GETTABLEKS                       R4 R4 K8 ["STEP_ATTRIBUTE"]
       44 GETTABLEKS                       R5 R2 K4 ["step"]
       46 GETTABLEKS                       R5 R5 K9 ["id"]
       48 SETTABLE                         R5 R3 R4
       49 GETUPVAL                         R4 5
       50 MOVE                             R5 R1
       51 MOVE                             R6 R3
       52 GETTABLEKS                       R7 R2 K4 ["step"]
       54 CALL                             R4 3 1
       55 RETURN                           R4 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R0
        8 GETTABLEKS                       R2 R1 K0 ["ancestryConnection"]
       10 JUMPIFNOT                        R2 ; [+5]
       11 GETTABLEKS                       R2 R1 K0 ["ancestryConnection"]
       13 NAMECALL                         R2 R2 K1 ["Disconnect"]
       15 CALL                             R2 1 0
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K2 ["destroy"]
       19 GETTABLEKS                       R3 R1 K3 ["box"]
       21 CALL                             R2 1 0
       22 GETUPVAL                         R2 2
       23 MOVE                             R4 R0
       24 NAMECALL                         R2 R2 K4 ["Fire"]
       26 CALL                             R2 2 0
       27 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETTABLEKS                       R6 R5 K0 ["instance"]
        6 JUMPIFNOTEQ                      R6 R0 ; [+2]
        8 RETURN                           R4 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_17:
        0 LOADN                            R4 1
        1 LOADN                            R5 9
        2 FASTCALL3                        STRING_SUB R0 R4 R5
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [string.sub]
        7 CALL                             R2 3 1
        8 JUMPIFEQKS                       R2 K3 ["RBX_Gen3d"] ; [+2]
       10 LOADB                            R1 0 +1
       11 LOADB                            R1 1
       12 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["holds"]
        3 JUMPIFNOTEQKN                    R0 K1 [0] ; [+43]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R2 2
        7 NAMECALL                         R0 R0 K2 ["IsDescendantOf"]
        9 CALL                             R0 2 1
       10 JUMPIF                           R0 ; [+36]
       11 GETUPVAL                         R1 3
       12 GETUPVAL                         R2 4
       13 GETTABLE                         R0 R1 R2
       14 GETUPVAL                         R1 0
       15 JUMPIFNOTEQ                      R0 R1 ; [+31]
       17 GETUPVAL                         R0 4
       18 GETUPVAL                         R2 3
       19 GETTABLE                         R1 R2 R0
       20 JUMPIFNOTEQKNIL                  R1 ; [+2]
       22 JUMP                             ; [+22]
       23 GETUPVAL                         R2 3
       24 LOADNIL                          R3
       25 SETTABLE                         R3 R2 R0
       26 GETTABLEKS                       R2 R1 K3 ["ancestryConnection"]
       28 JUMPIFNOT                        R2 ; [+5]
       29 GETTABLEKS                       R2 R1 K3 ["ancestryConnection"]
       31 NAMECALL                         R2 R2 K4 ["Disconnect"]
       33 CALL                             R2 1 0
       34 GETUPVAL                         R2 5
       35 GETTABLEKS                       R2 R2 K5 ["destroy"]
       37 GETTABLEKS                       R3 R1 K6 ["box"]
       39 CALL                             R2 1 0
       40 GETUPVAL                         R2 6
       41 MOVE                             R4 R0
       42 NAMECALL                         R2 R2 K7 ["Fire"]
       44 CALL                             R2 2 0
       45 GETUPVAL                         R0 7
       46 CALL                             R0 0 0
       47 RETURN                           R0 0

PROTO_19:
        0 GETTABLEKS                       R2 R1 K0 ["ancestryConnection"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R2 R1 K0 ["ancestryConnection"]
        5 NAMECALL                         R2 R2 K1 ["Disconnect"]
        7 CALL                             R2 1 0
        8 GETTABLEKS                       R2 R1 K2 ["instance"]
       10 GETTABLEKS                       R3 R2 K3 ["AncestryChanged"]
       12 NEWCLOSURE                       R5 P0
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R2
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 NAMECALL                         R3 R3 K4 ["Connect"]
       23 CALL                             R3 2 1
       24 SETTABLEKS                       R3 R1 K0 ["ancestryConnection"]
       26 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["RBX_Gen3dBoxSessionId"]
        2 GETUPVAL                         R3 1
        3 NAMECALL                         R0 R0 K1 ["SetAttribute"]
        5 CALL                             R0 3 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K2 ["followBox"]
        9 GETUPVAL                         R1 0
       10 GETUPVAL                         R2 3
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_21:
        0 LOADK                            R3 K0 ["PVInstance"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+19]
        5 GETUPVAL                         R3 0
        6 NAMECALL                         R1 R0 K2 ["IsDescendantOf"]
        8 CALL                             R1 2 1
        9 JUMPIFNOT                        R1 ; [+14]
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R7 R6 K3 ["instance"]
       16 JUMPIFNOTEQ                      R7 R0 ; [+3]
       18 MOVE                             R1 R5
       19 JUMP                             ; [+3]
       20 FORGLOOP                         R2 2 ; [-7]
       22 LOADNIL                          R1
       23 JUMPIFNOT                        R1 ; [+2]
       24 LOADB                            R1 0
       25 RETURN                           R1 1
       26 LOADK                            R3 K4 ["RBX_Gen3dBoxSessionId"]
       27 NAMECALL                         R1 R0 K5 ["GetAttribute"]
       29 CALL                             R1 2 1
       30 FASTCALL1                        TYPEOF R1 ; [+3]
       31 MOVE                             R4 R1
       32 GETIMPORT                        R3 K7 [typeof]
       34 CALL                             R3 1 1
       35 JUMPIFNOTEQKS                    R3 K8 ["string"] ; [+5]
       37 JUMPIFEQKS                       R1 K9 [""] ; [+3]
       39 MOVE                             R2 R1
       40 JUMP                             ; [+1]
       41 LOADNIL                          R2
       42 LOADB                            R3 0
       43 JUMPIFEQKNIL                     R2 ; [+7]
       45 GETUPVAL                         R5 1
       46 GETTABLE                         R4 R5 R2
       47 JUMPIFNOTEQKNIL                  R4 ; [+2]
       49 LOADB                            R3 0 +1
       50 LOADB                            R3 1
       51 JUMPIFEQKNIL                     R2 ; [+2]
       53 JUMPIFNOT                        R3 ; [+6]
       54 GETUPVAL                         R4 2
       55 LOADB                            R6 0
       56 NAMECALL                         R4 R4 K10 ["GenerateGUID"]
       58 CALL                             R4 2 1
       59 MOVE                             R2 R4
       60 FASTCALL2K                       ASSERT R2 K11 ; [+5]
       62 MOVE                             R5 R2
       63 LOADK                            R6 K11 ["Expected a session id"]
       64 GETIMPORT                        R4 K13 [assert]
       66 CALL                             R4 2 0
       67 MOVE                             R4 R2
       68 GETUPVAL                         R5 3
       69 NEWCLOSURE                       R6 P0
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R4
       72 CAPTURE                          UPVAL U4
       73 CAPTURE                          VAL R3
       74 CALL                             R5 1 0
       75 DUPTABLE                         R5 K22 [{["instance"], ["box"], ["shown"] = , ["written"], ["seen"], ["ancestryConnection"] = , ["holds"] = 0}]
       76 SETTABLEKS                       R0 R5 K3 ["instance"]
       78 GETUPVAL                         R6 5
       79 GETTABLEKS                       R6 R6 K23 ["attachToInstance"]
       81 MOVE                             R7 R0
       82 DUPTABLE                         R8 K28 [{["autoDestroyOnSuccess"] = False, ["labelStyle"] = "callout"}]
       83 CALL                             R6 2 1
       84 SETTABLEKS                       R6 R5 K14 ["box"]
       86 NEWTABLE                         R6 0 0
       88 SETTABLEKS                       R6 R5 K17 ["written"]
       90 GETUPVAL                         R6 6
       91 MOVE                             R7 R0
       92 CALL                             R6 1 1
       93 SETTABLEKS                       R6 R5 K18 ["seen"]
       95 GETTABLEKS                       R7 R5 K19 ["ancestryConnection"]
       97 JUMPIFNOT                        R7 ; [+5]
       98 GETTABLEKS                       R7 R5 K19 ["ancestryConnection"]
      100 NAMECALL                         R7 R7 K29 ["Disconnect"]
      102 CALL                             R7 1 0
      103 GETTABLEKS                       R7 R5 K3 ["instance"]
      105 GETTABLEKS                       R8 R7 K30 ["AncestryChanged"]
      107 NEWCLOSURE                       R10 P1
      108 CAPTURE                          VAL R5
      109 CAPTURE                          VAL R7
      110 CAPTURE                          UPVAL U0
      111 CAPTURE                          UPVAL U1
      112 CAPTURE                          VAL R2
      113 CAPTURE                          UPVAL U5
      114 CAPTURE                          UPVAL U7
      115 CAPTURE                          UPVAL U8
      116 NAMECALL                         R8 R8 K31 ["Connect"]
      118 CALL                             R8 2 1
      119 SETTABLEKS                       R8 R5 K19 ["ancestryConnection"]
      121 GETUPVAL                         R6 1
      122 SETTABLE                         R5 R6 R2
      123 GETUPVAL                         R6 7
      124 MOVE                             R8 R2
      125 NAMECALL                         R6 R6 K32 ["Fire"]
      127 CALL                             R6 2 0
      128 GETUPVAL                         R6 9
      129 MOVE                             R7 R2
      130 MOVE                             R8 R5
      131 CALL                             R6 2 0
      132 LOADB                            R6 1
      133 RETURN                           R6 1

PROTO_22:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFEQKNIL                     R2 ; [+5]
        4 GETTABLEKS                       R3 R2 K0 ["instance"]
        6 JUMPIFNOTEQ                      R3 R1 ; [+2]
        8 RETURN                           R0 0
        9 GETTABLEKS                       R3 R2 K0 ["instance"]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K1 ["destroy"]
       14 GETTABLEKS                       R5 R2 K2 ["box"]
       16 CALL                             R4 1 0
       17 SETTABLEKS                       R1 R2 K0 ["instance"]
       19 NAMECALL                         R4 R3 K3 ["GetAttributes"]
       21 CALL                             R4 1 3
       22 FORGPREP                         R4
       23 LOADN                            R12 1
       24 LOADN                            R13 9
       25 FASTCALL3                        STRING_SUB R7 R12 R13
       27 MOVE                             R11 R7
       28 GETIMPORT                        R10 K6 [string.sub]
       30 CALL                             R10 3 1
       31 JUMPIFEQKS                       R10 K7 ["RBX_Gen3d"] ; [+2]
       33 LOADB                            R9 0 +1
       34 LOADB                            R9 1
       35 JUMPIFNOT                        R9 ; [+5]
       36 MOVE                             R11 R7
       37 MOVE                             R12 R8
       38 NAMECALL                         R9 R1 K8 ["SetAttribute"]
       40 CALL                             R9 3 0
       41 FORGLOOP                         R4 2 ; [-19]
       43 GETUPVAL                         R6 2
       44 NAMECALL                         R4 R1 K9 ["AddTag"]
       46 CALL                             R4 2 0
       47 GETUPVAL                         R6 2
       48 NAMECALL                         R4 R3 K10 ["RemoveTag"]
       50 CALL                             R4 2 0
       51 GETUPVAL                         R4 3
       52 GETTABLEKS                       R4 R4 K11 ["followBox"]
       54 MOVE                             R5 R1
       55 LOADB                            R6 0
       56 CALL                             R4 2 0
       57 NAMECALL                         R4 R3 K3 ["GetAttributes"]
       59 CALL                             R4 1 3
       60 FORGPREP                         R4
       61 LOADN                            R12 1
       62 LOADN                            R13 9
       63 FASTCALL3                        STRING_SUB R7 R12 R13
       65 MOVE                             R11 R7
       66 GETIMPORT                        R10 K6 [string.sub]
       68 CALL                             R10 3 1
       69 JUMPIFEQKS                       R10 K7 ["RBX_Gen3d"] ; [+2]
       71 LOADB                            R9 0 +1
       72 LOADB                            R9 1
       73 JUMPIFNOT                        R9 ; [+5]
       74 MOVE                             R11 R7
       75 LOADNIL                          R12
       76 NAMECALL                         R9 R3 K8 ["SetAttribute"]
       78 CALL                             R9 3 0
       79 FORGLOOP                         R4 1 ; [-19]
       81 GETUPVAL                         R4 1
       82 GETTABLEKS                       R4 R4 K12 ["attachToInstance"]
       84 MOVE                             R5 R1
       85 DUPTABLE                         R6 K17 [{["autoDestroyOnSuccess"] = False, ["labelStyle"] = "callout"}]
       86 CALL                             R4 2 1
       87 SETTABLEKS                       R4 R2 K2 ["box"]
       89 LOADNIL                          R4
       90 SETTABLEKS                       R4 R2 K18 ["shown"]
       92 GETUPVAL                         R4 4
       93 MOVE                             R5 R1
       94 CALL                             R4 1 1
       95 SETTABLEKS                       R4 R2 K19 ["seen"]
       97 GETTABLEKS                       R4 R2 K20 ["ancestryConnection"]
       99 JUMPIFNOT                        R4 ; [+5]
      100 GETTABLEKS                       R4 R2 K20 ["ancestryConnection"]
      102 NAMECALL                         R4 R4 K21 ["Disconnect"]
      104 CALL                             R4 1 0
      105 GETTABLEKS                       R4 R2 K0 ["instance"]
      107 GETTABLEKS                       R5 R4 K22 ["AncestryChanged"]
      109 NEWCLOSURE                       R7 P0
      110 CAPTURE                          VAL R2
      111 CAPTURE                          VAL R4
      112 CAPTURE                          UPVAL U5
      113 CAPTURE                          UPVAL U0
      114 CAPTURE                          VAL R0
      115 CAPTURE                          UPVAL U1
      116 CAPTURE                          UPVAL U6
      117 CAPTURE                          UPVAL U7
      118 NAMECALL                         R5 R5 K23 ["Connect"]
      120 CALL                             R5 2 1
      121 SETTABLEKS                       R5 R2 K20 ["ancestryConnection"]
      123 GETUPVAL                         R4 6
      124 MOVE                             R6 R0
      125 NAMECALL                         R4 R4 K24 ["Fire"]
      127 CALL                             R4 2 0
      128 GETUPVAL                         R4 8
      129 MOVE                             R5 R0
      130 MOVE                             R6 R2
      131 CALL                             R4 2 0
      132 RETURN                           R0 0

PROTO_23:
        0 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 0
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R1 R0 K0 ["holds"]
        8 SUBK                             R1 R1 K1 [1]
        9 SETTABLEKS                       R1 R0 K0 ["holds"]
       11 GETUPVAL                         R0 1
       12 GETTABLEKS                       R0 R0 K0 ["holds"]
       14 JUMPIFNOTEQKN                    R0 K2 [0] ; [+45]
       16 GETUPVAL                         R1 2
       17 GETUPVAL                         R2 3
       18 GETTABLE                         R0 R1 R2
       19 GETUPVAL                         R1 1
       20 JUMPIFNOTEQ                      R0 R1 ; [+39]
       22 GETUPVAL                         R0 1
       23 GETTABLEKS                       R0 R0 K3 ["instance"]
       25 GETUPVAL                         R2 4
       26 NAMECALL                         R0 R0 K4 ["IsDescendantOf"]
       28 CALL                             R0 2 1
       29 JUMPIF                           R0 ; [+30]
       30 GETUPVAL                         R0 3
       31 GETUPVAL                         R2 2
       32 GETTABLE                         R1 R2 R0
       33 JUMPIFNOTEQKNIL                  R1 ; [+2]
       35 JUMP                             ; [+22]
       36 GETUPVAL                         R2 2
       37 LOADNIL                          R3
       38 SETTABLE                         R3 R2 R0
       39 GETTABLEKS                       R2 R1 K5 ["ancestryConnection"]
       41 JUMPIFNOT                        R2 ; [+5]
       42 GETTABLEKS                       R2 R1 K5 ["ancestryConnection"]
       44 NAMECALL                         R2 R2 K6 ["Disconnect"]
       46 CALL                             R2 1 0
       47 GETUPVAL                         R2 5
       48 GETTABLEKS                       R2 R2 K7 ["destroy"]
       50 GETTABLEKS                       R3 R1 K8 ["box"]
       52 CALL                             R2 1 0
       53 GETUPVAL                         R2 6
       54 MOVE                             R4 R0
       55 NAMECALL                         R2 R2 K9 ["Fire"]
       57 CALL                             R2 2 0
       58 GETUPVAL                         R0 7
       59 CALL                             R0 0 0
       60 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 DUPCLOSURE                       R2 K0 [PROTO_23]
        5 RETURN                           R2 1
        6 GETTABLEKS                       R2 R1 K1 ["holds"]
        8 ADDK                             R2 R2 K2 [1]
        9 SETTABLEKS                       R2 R1 K1 ["holds"]
       11 LOADB                            R2 1
       12 NEWCLOSURE                       R3 P1
       13 CAPTURE                          REF R2
       14 CAPTURE                          VAL R1
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 CLOSEUPVALS                      R2
       22 RETURN                           R3 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R5 R4 K0 ["holds"]
        6 LOADN                            R6 0
        7 JUMPIFNOTLT                      R6 R5 ; [+3]
        9 LOADB                            R5 1
       10 RETURN                           R5 1
       11 FORGLOOP                         R0 2 ; [-8]
       13 LOADB                            R0 0
       14 RETURN                           R0 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+2]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0

PROTO_28:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+7]
        7 JUMPIFEQKS                       R0 K3 [""] ; [+5]
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R0
       11 JUMPIFEQKNIL                     R2 ; [+2]
       13 RETURN                           R0 0
       14 NEWTABLE                         R2 0 0
       16 FASTCALL1                        TYPEOF R1 ; [+3]
       17 MOVE                             R4 R1
       18 GETIMPORT                        R3 K1 [typeof]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K4 ["table"] ; [+8]
       23 MOVE                             R3 R1
       24 LOADNIL                          R4
       25 LOADNIL                          R5
       26 FORGPREP                         R3
       27 SETTABLE                         R7 R2 R6
       28 FORGLOOP                         R3 2 ; [-2]
       30 SETTABLEKS                       R0 R2 K5 ["RBX_Gen3dBoxSessionId"]
       32 NEWTABLE                         R3 0 0
       34 GETUPVAL                         R4 0
       35 LOADNIL                          R5
       36 LOADNIL                          R6
       37 FORGPREP                         R4
       38 GETTABLEKS                       R11 R8 K6 ["instance"]
       40 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
       42 MOVE                             R10 R3
       43 GETIMPORT                        R9 K8 [table.insert]
       45 CALL                             R9 2 0
       46 FORGLOOP                         R4 2 ; [-9]
       48 GETUPVAL                         R4 1
       49 GETTABLEKS                       R4 R4 K9 ["spawnBox"]
       51 MOVE                             R5 R2
       52 MOVE                             R6 R3
       53 CALL                             R4 2 1
       54 JUMPIFNOT                        R4 ; [+14]
       55 GETUPVAL                         R6 0
       56 LOADNIL                          R7
       57 LOADNIL                          R8
       58 FORGPREP                         R6
       59 GETTABLEKS                       R11 R10 K6 ["instance"]
       61 JUMPIFNOTEQ                      R11 R4 ; [+3]
       63 MOVE                             R5 R9
       64 JUMP                             ; [+5]
       65 FORGLOOP                         R6 2 ; [-7]
       67 LOADNIL                          R5
       68 JUMP                             ; [+1]
       69 LOADNIL                          R5
       70 JUMPIFEQ                         R5 R0 ; [+3]
       72 MOVE                             R6 R5
       73 JUMP                             ; [+1]
       74 LOADNIL                          R6
       75 JUMPIFEQKNIL                     R4 ; [+2]
       77 JUMPIFNOT                        R6 ; [+14]
       78 GETUPVAL                         R7 2
       79 GETUPVAL                         R8 3
       80 GETTABLEKS                       R8 R8 K10 ["Unspawned"]
       82 MOVE                             R9 R0
       83 CALL                             R7 2 0
       84 JUMPIFNOT                        R6 ; [+6]
       85 GETUPVAL                         R7 2
       86 GETUPVAL                         R8 3
       87 GETTABLEKS                       R8 R8 K11 ["Focus"]
       89 MOVE                             R9 R6
       90 CALL                             R7 2 0
       91 RETURN                           R0 0
       92 GETUPVAL                         R7 4
       93 MOVE                             R8 R4
       94 CALL                             R7 1 1
       95 JUMPIFNOT                        R7 ; [+2]
       96 GETUPVAL                         R7 5
       97 CALL                             R7 0 0
       98 RETURN                           R0 0

PROTO_29:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["string"] ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R2 0
        9 GETTABLE                         R1 R2 R0
       10 JUMPIFNOTEQKNIL                  R1 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R3 0
       14 GETTABLE                         R2 R3 R0
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 JUMP                             ; [+22]
       18 GETUPVAL                         R3 0
       19 LOADNIL                          R4
       20 SETTABLE                         R4 R3 R0
       21 GETTABLEKS                       R3 R2 K3 ["ancestryConnection"]
       23 JUMPIFNOT                        R3 ; [+5]
       24 GETTABLEKS                       R3 R2 K3 ["ancestryConnection"]
       26 NAMECALL                         R3 R3 K4 ["Disconnect"]
       28 CALL                             R3 1 0
       29 GETUPVAL                         R3 1
       30 GETTABLEKS                       R3 R3 K5 ["destroy"]
       32 GETTABLEKS                       R4 R2 K6 ["box"]
       34 CALL                             R3 1 0
       35 GETUPVAL                         R3 2
       36 MOVE                             R5 R0
       37 NAMECALL                         R3 R3 K7 ["Fire"]
       39 CALL                             R3 2 0
       40 GETUPVAL                         R2 3
       41 GETTABLEKS                       R2 R2 K8 ["removeBox"]
       43 GETTABLEKS                       R3 R1 K9 ["instance"]
       45 CALL                             R2 1 0
       46 GETUPVAL                         R2 4
       47 CALL                             R2 0 0
       48 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R2 R0 K0 ["editSessionId"]
        2 GETUPVAL                         R3 1
        3 JUMPIFNOTEQ                      R2 R3 ; [+3]
        5 MOVE                             R1 R0
        6 JUMP                             ; [+1]
        7 LOADNIL                          R1
        8 SETUPVAL                         R1 0
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R3 0
       11 JUMPIFNOT                        R3 ; [+4]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K1 ["expandedSessionId"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 SETUPVAL                         R2 2
       18 LOADB                            R2 0
       19 GETUPVAL                         R3 3
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 GETUPVAL                         R8 4
       24 MOVE                             R9 R6
       25 MOVE                             R10 R7
       26 CALL                             R8 2 1
       27 OR                               R2 R8 R2
       28 FORGLOOP                         R3 2 ; [-6]
       30 JUMPIFNOT                        R2 ; [+2]
       31 GETUPVAL                         R3 5
       32 CALL                             R3 0 0
       33 GETUPVAL                         R4 2
       34 JUMPIFNOT                        R4 ; [+7]
       35 GETUPVAL                         R4 2
       36 JUMPIFEQ                         R4 R1 ; [+5]
       38 GETUPVAL                         R4 3
       39 GETUPVAL                         R5 2
       40 GETTABLE                         R3 R4 R5
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 JUMPIFNOT                        R3 ; [+6]
       44 GETUPVAL                         R4 6
       45 GETTABLEKS                       R4 R4 K2 ["focusBox"]
       47 GETTABLEKS                       R5 R3 K3 ["instance"]
       49 CALL                             R4 1 0
       50 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R2 0
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 GETTABLEKS                       R7 R6 K0 ["instance"]
        6 JUMPIFNOTEQ                      R7 R0 ; [+3]
        8 MOVE                             R1 R5
        9 JUMP                             ; [+3]
       10 FORGLOOP                         R2 2 ; [-7]
       12 LOADNIL                          R1
       13 JUMPIFNOT                        R1 ; [+35]
       14 GETUPVAL                         R3 0
       15 GETTABLE                         R2 R3 R1
       16 GETTABLEKS                       R2 R2 K1 ["holds"]
       18 JUMPIFNOTEQKN                    R2 K2 [0] ; [+30]
       20 GETUPVAL                         R3 0
       21 GETTABLE                         R2 R3 R1
       22 JUMPIFNOTEQKNIL                  R2 ; [+2]
       24 JUMP                             ; [+22]
       25 GETUPVAL                         R3 0
       26 LOADNIL                          R4
       27 SETTABLE                         R4 R3 R1
       28 GETTABLEKS                       R3 R2 K3 ["ancestryConnection"]
       30 JUMPIFNOT                        R3 ; [+5]
       31 GETTABLEKS                       R3 R2 K3 ["ancestryConnection"]
       33 NAMECALL                         R3 R3 K4 ["Disconnect"]
       35 CALL                             R3 1 0
       36 GETUPVAL                         R3 1
       37 GETTABLEKS                       R3 R3 K5 ["destroy"]
       39 GETTABLEKS                       R4 R2 K6 ["box"]
       41 CALL                             R3 1 0
       42 GETUPVAL                         R3 2
       43 MOVE                             R5 R1
       44 NAMECALL                         R3 R3 K7 ["Fire"]
       46 CALL                             R3 2 0
       47 GETUPVAL                         R2 3
       48 CALL                             R2 0 0
       49 RETURN                           R0 0

PROTO_32:
        0 MOVE                             R2 R1
        1 LOADNIL                          R3
        2 LOADNIL                          R4
        3 FORGPREP                         R2
        4 JUMPIFEQ                         R6 R0 ; [+6]
        6 MOVE                             R9 R0
        7 NAMECALL                         R7 R6 K0 ["IsDescendantOf"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+2]
       11 LOADB                            R7 1
       12 RETURN                           R7 1
       13 FORGLOOP                         R2 2 ; [-10]
       15 LOADB                            R2 0
       16 RETURN                           R2 1

PROTO_33:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R2 1
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R7 R6 K1 ["holds"]
       10 LOADN                            R8 0
       11 JUMPIFNOTLT                      R8 R7 ; [+3]
       13 LOADB                            R1 1
       14 JUMP                             ; [+3]
       15 FORGLOOP                         R2 2 ; [-8]
       17 LOADB                            R1 0
       18 JUMPIFNOT                        R1 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R2 2
       21 JUMPIFNOT                        R2 ; [+4]
       22 GETUPVAL                         R2 1
       23 GETUPVAL                         R3 2
       24 GETTABLE                         R1 R2 R3
       25 JUMP                             ; [+1]
       26 LOADNIL                          R1
       27 GETUPVAL                         R2 3
       28 GETTABLEKS                       R2 R2 K2 ["collapsesWhenDeselected"]
       30 JUMPIFNOT                        R2 ; [+26]
       31 JUMPIFNOT                        R1 ; [+25]
       32 GETTABLEKS                       R3 R1 K3 ["instance"]
       34 MOVE                             R4 R0
       35 LOADNIL                          R5
       36 LOADNIL                          R6
       37 FORGPREP                         R4
       38 JUMPIFEQ                         R8 R3 ; [+6]
       40 MOVE                             R11 R3
       41 NAMECALL                         R9 R8 K4 ["IsDescendantOf"]
       43 CALL                             R9 2 1
       44 JUMPIFNOT                        R9 ; [+2]
       45 LOADB                            R2 1
       46 JUMP                             ; [+3]
       47 FORGLOOP                         R4 2 ; [-10]
       49 LOADB                            R2 0
       50 JUMPIF                           R2 ; [+6]
       51 GETUPVAL                         R2 4
       52 GETUPVAL                         R3 5
       53 GETTABLEKS                       R3 R3 K5 ["Close"]
       55 GETUPVAL                         R4 2
       56 CALL                             R2 2 0
       57 LENGTH                           R2 R0
       58 JUMPIFEQKN                       R2 K6 [1] ; [+2]
       60 RETURN                           R0 0
       61 GETTABLEN                        R2 R0 1
       62 JUMPIFNOT                        R2 ; [+30]
       63 GETUPVAL                         R3 6
       64 JUMPIFEQ                         R2 R3 ; [+28]
       66 GETUPVAL                         R5 1
       67 LOADNIL                          R6
       68 LOADNIL                          R7
       69 FORGPREP                         R5
       70 GETTABLEKS                       R10 R9 K3 ["instance"]
       72 JUMPIFNOTEQ                      R10 R2 ; [+3]
       74 MOVE                             R3 R8
       75 JUMP                             ; [+3]
       76 FORGLOOP                         R5 2 ; [-7]
       78 LOADNIL                          R3
       79 JUMPIFNOT                        R3 ; [+10]
       80 GETUPVAL                         R4 2
       81 JUMPIFEQ                         R3 R4 ; [+7]
       83 GETUPVAL                         R4 4
       84 GETUPVAL                         R5 5
       85 GETTABLEKS                       R5 R5 K7 ["Focus"]
       87 MOVE                             R6 R3
       88 CALL                             R4 2 0
       89 RETURN                           R0 0
       90 GETTABLEKS                       R2 R2 K8 ["Parent"]
       92 JUMPBACK                         ; [-31]
       93 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R3 0
        1 NAMECALL                         R1 R0 K0 ["HasTag"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETUPVAL                         R1 1
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIFNOT                        R1 ; [+2]
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 0
       11 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["instance"]
        5 RETURN                           R2 1
        6 LOADNIL                          R2
        7 RETURN                           R2 1

PROTO_36:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+10]
        3 GETTABLEKS                       R3 R1 K0 ["instance"]
        5 LOADK                            R5 K1 ["BasePart"]
        6 NAMECALL                         R3 R3 K2 ["IsA"]
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R3 ; [+3]
       10 GETTABLEKS                       R2 R1 K0 ["instance"]
       12 RETURN                           R2 1
       13 LOADNIL                          R2
       14 RETURN                           R2 1

PROTO_37:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+6]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R3 R1 K0 ["instance"]
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R2 R1 K1 ["seen"]
        9 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 3
       13 NAMECALL                         R0 R0 K0 ["Disconnect"]
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 4
       17 NAMECALL                         R0 R0 K0 ["Disconnect"]
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 5
       21 NAMECALL                         R0 R0 K0 ["Disconnect"]
       23 CALL                             R0 1 0
       24 GETUPVAL                         R0 6
       25 LOADNIL                          R1
       26 LOADNIL                          R2
       27 FORGPREP                         R0
       28 MOVE                             R5 R4
       29 CALL                             R5 0 0
       30 FORGLOOP                         R0 2 ; [-3]
       32 GETUPVAL                         R0 7
       33 LOADNIL                          R1
       34 LOADNIL                          R2
       35 FORGPREP                         R0
       36 GETUPVAL                         R6 7
       37 GETTABLE                         R5 R6 R3
       38 JUMPIFNOTEQKNIL                  R5 ; [+2]
       40 JUMP                             ; [+22]
       41 GETUPVAL                         R6 7
       42 LOADNIL                          R7
       43 SETTABLE                         R7 R6 R3
       44 GETTABLEKS                       R6 R5 K1 ["ancestryConnection"]
       46 JUMPIFNOT                        R6 ; [+5]
       47 GETTABLEKS                       R6 R5 K1 ["ancestryConnection"]
       49 NAMECALL                         R6 R6 K0 ["Disconnect"]
       51 CALL                             R6 1 0
       52 GETUPVAL                         R6 8
       53 GETTABLEKS                       R6 R6 K2 ["destroy"]
       55 GETTABLEKS                       R7 R5 K3 ["box"]
       57 CALL                             R6 1 0
       58 GETUPVAL                         R6 9
       59 MOVE                             R8 R3
       60 NAMECALL                         R6 R6 K4 ["Fire"]
       62 CALL                             R6 2 0
       63 FORGLOOP                         R0 1 ; [-28]
       65 GETUPVAL                         R0 9
       66 NAMECALL                         R0 R0 K5 ["Destroy"]
       68 CALL                             R0 1 0
       69 RETURN                           R0 0

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["channel"]
        2 GETTABLEKS                       R2 R0 K1 ["plugin"]
        4 GETTABLEKS                       R3 R0 K2 ["editSessionId"]
        6 GETTABLEKS                       R4 R0 K3 ["boxKind"]
        8 GETTABLEKS                       R5 R4 K4 ["tag"]
       10 GETTABLEKS                       R6 R0 K5 ["skeleton"]
       12 JUMPIF                           R6 ; [+1]
       13 GETUPVAL                         R6 0
       14 NEWTABLE                         R7 0 0
       16 LOADNIL                          R8
       17 LOADNIL                          R9
       18 GETIMPORT                        R10 K8 [Instance.new]
       20 LOADK                            R11 K9 ["BindableEvent"]
       21 CALL                             R10 1 1
       22 NEWCLOSURE                       R11 P0
       23 CAPTURE                          VAL R7
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          VAL R1
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R3
       28 NEWCLOSURE                       R12 P1
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R2
       31 NEWCLOSURE                       R13 P2
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          VAL R12
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          VAL R6
       36 DUPCLOSURE                       R14 K10 [PROTO_9]
       37 DUPCLOSURE                       R15 K11 [PROTO_11]
       38 CAPTURE                          VAL R14
       39 CAPTURE                          UPVAL U4
       40 CAPTURE                          UPVAL U5
       41 CAPTURE                          UPVAL U6
       42 DUPCLOSURE                       R16 K12 [PROTO_12]
       43 NEWCLOSURE                       R17 P6
       44 CAPTURE                          VAL R7
       45 CAPTURE                          UPVAL U6
       46 CAPTURE                          VAL R12
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R11
       49 NEWCLOSURE                       R18 P7
       50 CAPTURE                          REF R8
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          VAL R13
       53 CAPTURE                          VAL R6
       54 CAPTURE                          REF R9
       55 CAPTURE                          VAL R15
       56 NEWCLOSURE                       R19 P8
       57 CAPTURE                          VAL R7
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R10
       60 NEWCLOSURE                       R20 P9
       61 CAPTURE                          VAL R7
       62 DUPCLOSURE                       R21 K13 [PROTO_17]
       63 NEWCLOSURE                       R22 P11
       64 CAPTURE                          UPVAL U8
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R10
       68 CAPTURE                          VAL R11
       69 NEWCLOSURE                       R23 P12
       70 CAPTURE                          UPVAL U8
       71 CAPTURE                          VAL R7
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          UPVAL U5
       74 CAPTURE                          VAL R4
       75 CAPTURE                          VAL R6
       76 CAPTURE                          UPVAL U6
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R11
       79 CAPTURE                          VAL R18
       80 NEWCLOSURE                       R24 P13
       81 CAPTURE                          VAL R7
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R5
       84 CAPTURE                          VAL R4
       85 CAPTURE                          UPVAL U6
       86 CAPTURE                          UPVAL U8
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R18
       90 NEWCLOSURE                       R25 P14
       91 CAPTURE                          VAL R7
       92 CAPTURE                          UPVAL U8
       93 CAPTURE                          VAL R6
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R11
       96 NEWCLOSURE                       R26 P15
       97 CAPTURE                          VAL R7
       98 NEWCLOSURE                       R27 P16
       99 CAPTURE                          VAL R23
      100 CAPTURE                          VAL R11
      101 NEWCLOSURE                       R28 P17
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R4
      104 CAPTURE                          VAL R12
      105 CAPTURE                          UPVAL U3
      106 CAPTURE                          VAL R23
      107 CAPTURE                          VAL R11
      108 NEWCLOSURE                       R29 P18
      109 CAPTURE                          VAL R7
      110 CAPTURE                          VAL R6
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R4
      113 CAPTURE                          VAL R11
      114 NEWTABLE                         R30 0 3
      116 GETTABLEKS                       R31 R1 K14 ["Edit"]
      118 GETTABLEKS                       R31 R31 K15 ["onCommand"]
      120 MOVE                             R32 R2
      121 GETUPVAL                         R33 10
      122 GETTABLEKS                       R33 R33 K16 ["Spawn"]
      124 MOVE                             R34 R28
      125 CALL                             R31 3 1
      126 GETTABLEKS                       R32 R1 K14 ["Edit"]
      128 GETTABLEKS                       R32 R32 K15 ["onCommand"]
      130 MOVE                             R33 R2
      131 GETUPVAL                         R34 10
      132 GETTABLEKS                       R34 R34 K17 ["Remove"]
      134 MOVE                             R35 R29
      135 CALL                             R32 3 1
      136 GETTABLEKS                       R33 R1 K14 ["Edit"]
      138 GETTABLEKS                       R33 R33 K18 ["subscribe"]
      140 MOVE                             R34 R2
      141 NEWCLOSURE                       R35 P19
      142 CAPTURE                          REF R8
      143 CAPTURE                          VAL R3
      144 CAPTURE                          REF R9
      145 CAPTURE                          VAL R7
      146 CAPTURE                          VAL R18
      147 CAPTURE                          VAL R11
      148 CAPTURE                          VAL R4
      149 CALL                             R33 2 -1
      150 SETLIST                          R30 R31 -1 [1]
      152 GETUPVAL                         R31 11
      153 MOVE                             R33 R5
      154 NAMECALL                         R31 R31 K19 ["GetInstanceAddedSignal"]
      156 CALL                             R31 2 1
      157 MOVE                             R33 R27
      158 NAMECALL                         R31 R31 K20 ["Connect"]
      160 CALL                             R31 2 1
      161 GETUPVAL                         R32 11
      162 MOVE                             R34 R5
      163 NAMECALL                         R32 R32 K21 ["GetInstanceRemovedSignal"]
      165 CALL                             R32 2 1
      166 NEWCLOSURE                       R34 P20
      167 CAPTURE                          VAL R7
      168 CAPTURE                          VAL R6
      169 CAPTURE                          VAL R10
      170 CAPTURE                          VAL R11
      171 NAMECALL                         R32 R32 K20 ["Connect"]
      173 CALL                             R32 2 1
      174 GETUPVAL                         R33 4
      175 GETTABLEKS                       R33 R33 K22 ["OnUndo"]
      177 MOVE                             R35 R17
      178 NAMECALL                         R33 R33 K20 ["Connect"]
      180 CALL                             R33 2 1
      181 GETUPVAL                         R34 4
      182 GETTABLEKS                       R34 R34 K23 ["OnRedo"]
      184 MOVE                             R36 R17
      185 NAMECALL                         R34 R34 K20 ["Connect"]
      187 CALL                             R34 2 1
      188 DUPCLOSURE                       R35 K24 [PROTO_32]
      189 GETUPVAL                         R36 12
      190 GETTABLEKS                       R36 R36 K25 ["SelectionChanged"]
      192 NEWCLOSURE                       R38 P22
      193 CAPTURE                          UPVAL U12
      194 CAPTURE                          VAL R7
      195 CAPTURE                          REF R9
      196 CAPTURE                          VAL R4
      197 CAPTURE                          VAL R12
      198 CAPTURE                          UPVAL U3
      199 CAPTURE                          UPVAL U8
      200 NAMECALL                         R36 R36 K20 ["Connect"]
      202 CALL                             R36 2 1
      203 GETUPVAL                         R37 8
      204 GETTABLEKS                       R37 R37 K26 ["DescendantAdded"]
      206 NEWCLOSURE                       R39 P23
      207 CAPTURE                          VAL R5
      208 CAPTURE                          VAL R23
      209 CAPTURE                          VAL R11
      210 NAMECALL                         R37 R37 K20 ["Connect"]
      212 CALL                             R37 2 1
      213 GETUPVAL                         R38 11
      214 MOVE                             R40 R5
      215 NAMECALL                         R38 R38 K27 ["GetTagged"]
      217 CALL                             R38 2 3
      218 FORGPREP                         R38
      219 MOVE                             R43 R23
      220 MOVE                             R44 R42
      221 CALL                             R43 1 0
      222 FORGLOOP                         R38 2 ; [-4]
      224 MOVE                             R38 R11
      225 CALL                             R38 0 0
      226 DUPTABLE                         R38 K37 [{"getBox", "getPart", "getSessionId", "moveBox", "holdBox", "refreshBox", "removeSession", "boxChanged", "destroy"}]
      227 NEWCLOSURE                       R39 P24
      228 CAPTURE                          VAL R7
      229 SETTABLEKS                       R39 R38 K28 ["getBox"]
      231 NEWCLOSURE                       R39 P25
      232 CAPTURE                          VAL R7
      233 SETTABLEKS                       R39 R38 K29 ["getPart"]
      235 SETTABLEKS                       R20 R38 K30 ["getSessionId"]
      237 SETTABLEKS                       R24 R38 K31 ["moveBox"]
      239 SETTABLEKS                       R25 R38 K32 ["holdBox"]
      241 NEWCLOSURE                       R39 P26
      242 CAPTURE                          VAL R7
      243 CAPTURE                          UPVAL U6
      244 SETTABLEKS                       R39 R38 K33 ["refreshBox"]
      246 SETTABLEKS                       R29 R38 K34 ["removeSession"]
      248 GETTABLEKS                       R39 R10 K38 ["Event"]
      250 SETTABLEKS                       R39 R38 K35 ["boxChanged"]
      252 NEWCLOSURE                       R39 P27
      253 CAPTURE                          VAL R31
      254 CAPTURE                          VAL R32
      255 CAPTURE                          VAL R37
      256 CAPTURE                          VAL R36
      257 CAPTURE                          VAL R33
      258 CAPTURE                          VAL R34
      259 CAPTURE                          VAL R30
      260 CAPTURE                          VAL R7
      261 CAPTURE                          VAL R6
      262 CAPTURE                          VAL R10
      263 SETTABLEKS                       R39 R38 K36 ["destroy"]
      265 CLOSEUPVALS                      R8
      266 RETURN                           R38 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["CollectionService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["HttpService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["Selection"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["Workspace"]
       28 NAMECALL                         R4 R4 K3 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K9 [script]
       33 LOADK                            R7 K10 ["Gen3d"]
       34 NAMECALL                         R5 R5 K11 ["FindFirstAncestor"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K13 [require]
       39 GETTABLEKS                       R7 R5 K14 ["Packages"]
       41 GETTABLEKS                       R7 R7 K15 ["LoadingSkeleton3D"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K13 [require]
       46 GETTABLEKS                       R8 R5 K16 ["Src"]
       48 GETTABLEKS                       R8 R8 K17 ["Util"]
       50 GETTABLEKS                       R8 R8 K18 ["BoxSessionsViewModel"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K13 [require]
       55 GETTABLEKS                       R9 R5 K16 ["Src"]
       57 GETTABLEKS                       R9 R9 K19 ["Host"]
       59 GETTABLEKS                       R9 R9 K20 ["recordWithLastChange"]
       61 CALL                             R8 1 1
       62 GETTABLEKS                       R9 R7 K21 ["Commands"]
       64 GETTABLEKS                       R10 R7 K22 ["Intents"]
       66 DUPCLOSURE                       R11 K23 [PROTO_0]
       67 DUPCLOSURE                       R12 K24 [PROTO_1]
       68 DUPCLOSURE                       R13 K25 [PROTO_2]
       69 CAPTURE                          VAL R12
       70 DUPCLOSURE                       R14 K26 [PROTO_39]
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R12
       73 CAPTURE                          VAL R11
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R0
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R13
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R4
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R9
       82 CAPTURE                          VAL R1
       83 CAPTURE                          VAL R3
       84 RETURN                           R14 1
