PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["run"]
        2 GETTABLEKS                       R1 R1 K1 ["box"]
        4 JUMPIFNOT                        R1 ; [+7]
        5 GETTABLEKS                       R2 R0 K2 ["kept"]
        7 JUMPIFNOTEQKNIL                  R2 ; [+4]
        9 LOADB                            R2 0
       10 SETTABLEKS                       R2 R1 K3 ["Locked"]
       12 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 0
        6 LOADNIL                          R3
        7 SETTABLE                         R3 R2 R0
        8 GETTABLEKS                       R2 R1 K0 ["thread"]
       10 JUMPIFNOT                        R2 ; [+15]
       11 GETIMPORT                        R3 K3 [coroutine.status]
       13 MOVE                             R4 R2
       14 CALL                             R3 1 1
       15 JUMPIFEQKS                       R3 K4 ["dead"] ; [+10]
       17 GETIMPORT                        R3 K6 [coroutine.running]
       19 CALL                             R3 0 1
       20 JUMPIFEQ                         R2 R3 ; [+5]
       22 GETIMPORT                        R3 K9 [task.cancel]
       24 MOVE                             R4 R2
       25 CALL                             R3 1 0
       26 GETTABLEKS                       R3 R1 K10 ["run"]
       28 GETTABLEKS                       R3 R3 K11 ["box"]
       30 JUMPIFNOT                        R3 ; [+7]
       31 GETTABLEKS                       R4 R1 K12 ["kept"]
       33 JUMPIFNOTEQKNIL                  R4 ; [+4]
       35 LOADB                            R4 0
       36 SETTABLEKS                       R4 R3 K13 ["Locked"]
       38 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 GETUPVAL                         R2 2
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLE                         R2 R3 R4
        3 GETUPVAL                         R3 2
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETUPVAL                         R1 2
       10 SETTABLEKS                       R0 R1 K0 ["kept"]
       12 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["run"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R2 2
        6 GETUPVAL                         R3 3
        7 GETTABLE                         R1 R2 R3
        8 GETUPVAL                         R2 1
        9 JUMPIFEQ                         R1 R2 ; [+2]
       11 LOADB                            R0 0 +1
       12 LOADB                            R0 1
       13 JUMPIFNOT                        R0 ; [+13]
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R1 R0 K0 ["run"]
       17 GETTABLEKS                       R1 R1 K1 ["box"]
       19 JUMPIFNOT                        R1 ; [+7]
       20 GETTABLEKS                       R2 R0 K2 ["kept"]
       22 JUMPIFNOTEQKNIL                  R2 ; [+4]
       24 LOADB                            R2 0
       25 SETTABLEKS                       R2 R1 K3 ["Locked"]
       27 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 0
        3 GETUPVAL                         R4 1
        4 JUMPIFNOT                        R4 ; [+7]
        5 JUMPIFNOT                        R1 ; [+6]
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K0 ["getPart"]
        9 MOVE                             R4 R1
       10 CALL                             R3 1 1
       11 JUMP                             ; [+1]
       12 LOADNIL                          R3
       13 JUMPIFNOT                        R3 ; [+12]
       14 LOADB                            R4 1
       15 SETTABLEKS                       R4 R3 K1 ["Locked"]
       17 GETUPVAL                         R4 2
       18 NEWTABLE                         R6 0 1
       20 MOVE                             R7 R3
       21 SETLIST                          R6 R7 1 [1]
       23 NAMECALL                         R4 R4 K2 ["Remove"]
       25 CALL                             R4 2 0
       26 LOADNIL                          R4
       27 NEWCLOSURE                       R5 P0
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          VAL R0
       30 CAPTURE                          REF R4
       31 DUPTABLE                         R6 K4 [{"run"}]
       32 DUPTABLE                         R7 K8 [{"box", "isCurrent", "keep"}]
       33 SETTABLEKS                       R3 R7 K5 ["box"]
       35 SETTABLEKS                       R5 R7 K6 ["isCurrent"]
       37 NEWCLOSURE                       R8 P1
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R0
       40 CAPTURE                          REF R4
       41 SETTABLEKS                       R8 R7 K7 ["keep"]
       43 SETTABLEKS                       R7 R6 K3 ["run"]
       45 MOVE                             R4 R6
       46 GETUPVAL                         R6 3
       47 SETTABLE                         R4 R6 R0
       48 GETIMPORT                        R6 K11 [task.spawn]
       50 NEWCLOSURE                       R7 P2
       51 CAPTURE                          VAL R2
       52 CAPTURE                          REF R4
       53 CAPTURE                          UPVAL U3
       54 CAPTURE                          VAL R0
       55 CALL                             R6 1 1
       56 SETTABLEKS                       R6 R4 K12 ["thread"]
       58 CLOSEUPVALS                      R4
       59 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["kept"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R2
        7 JUMPIFEQKNIL                     R1 ; [+3]
        9 JUMPIFNOTEQKNIL                  R2 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R3 1
       13 GETUPVAL                         R5 2
       14 NAMECALL                         R3 R3 K1 ["TryBeginRecording"]
       16 CALL                             R3 2 1
       17 LOADNIL                          R4
       18 SETTABLEKS                       R4 R1 K0 ["kept"]
       20 LOADNIL                          R4
       21 SETTABLEKS                       R4 R2 K2 ["Parent"]
       23 GETUPVAL                         R4 3
       24 MOVE                             R5 R0
       25 CALL                             R4 1 0
       26 JUMPIFNOT                        R3 ; [+7]
       27 GETUPVAL                         R4 1
       28 MOVE                             R6 R3
       29 GETIMPORT                        R7 K6 [Enum.FinishRecordingOperation.Commit]
       31 NAMECALL                         R4 R4 K7 ["FinishRecording"]
       33 CALL                             R4 3 0
       34 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R5 1
        5 MOVE                             R6 R3
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 1 ; [-4]
        9 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R2 0 0
        2 DUPCLOSURE                       R3 K0 [PROTO_0]
        3 NEWCLOSURE                       R4 P1
        4 CAPTURE                          VAL R2
        5 NEWCLOSURE                       R5 P2
        6 CAPTURE                          VAL R4
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          VAL R2
       10 NEWCLOSURE                       R6 P3
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R4
       15 NEWCLOSURE                       R7 P4
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R4
       18 DUPTABLE                         R8 K5 [{"start", "stop", "revert", "destroy"}]
       19 SETTABLEKS                       R5 R8 K1 ["start"]
       21 SETTABLEKS                       R4 R8 K2 ["stop"]
       23 SETTABLEKS                       R6 R8 K3 ["revert"]
       25 SETTABLEKS                       R7 R8 K4 ["destroy"]
       27 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Selection"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 DUPCLOSURE                       R2 K5 [PROTO_8]
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R0
       16 RETURN                           R2 1
