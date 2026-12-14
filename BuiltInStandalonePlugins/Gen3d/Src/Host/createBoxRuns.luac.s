PROTO_0:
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
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 GETUPVAL                         R2 2
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_2:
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

PROTO_3:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFNOTEQKNIL                  R3 ; [+2]
        4 JUMP                             ; [+21]
        5 GETUPVAL                         R4 0
        6 LOADNIL                          R5
        7 SETTABLE                         R5 R4 R0
        8 GETTABLEKS                       R4 R3 K0 ["thread"]
       10 JUMPIFNOT                        R4 ; [+15]
       11 GETIMPORT                        R5 K3 [coroutine.status]
       13 MOVE                             R6 R4
       14 CALL                             R5 1 1
       15 JUMPIFEQKS                       R5 K4 ["dead"] ; [+10]
       17 GETIMPORT                        R5 K6 [coroutine.running]
       19 CALL                             R5 0 1
       20 JUMPIFEQ                         R4 R5 ; [+5]
       22 GETIMPORT                        R5 K9 [task.cancel]
       24 MOVE                             R6 R4
       25 CALL                             R5 1 0
       26 GETUPVAL                         R4 1
       27 JUMPIFNOT                        R4 ; [+7]
       28 JUMPIFNOT                        R1 ; [+6]
       29 GETUPVAL                         R3 1
       30 GETTABLEKS                       R3 R3 K10 ["getPart"]
       32 MOVE                             R4 R1
       33 CALL                             R3 1 1
       34 JUMP                             ; [+1]
       35 LOADNIL                          R3
       36 LOADNIL                          R4
       37 NEWCLOSURE                       R5 P0
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          VAL R0
       40 CAPTURE                          REF R4
       41 DUPTABLE                         R6 K12 [{"run"}]
       42 DUPTABLE                         R7 K16 [{"box", "isCurrent", "keep"}]
       43 SETTABLEKS                       R3 R7 K13 ["box"]
       45 SETTABLEKS                       R5 R7 K14 ["isCurrent"]
       47 NEWCLOSURE                       R8 P1
       48 CAPTURE                          UPVAL U0
       49 CAPTURE                          VAL R0
       50 CAPTURE                          REF R4
       51 SETTABLEKS                       R8 R7 K15 ["keep"]
       53 SETTABLEKS                       R7 R6 K11 ["run"]
       55 MOVE                             R4 R6
       56 GETUPVAL                         R6 0
       57 SETTABLE                         R4 R6 R0
       58 GETIMPORT                        R6 K18 [task.spawn]
       60 MOVE                             R7 R2
       61 GETTABLEKS                       R8 R4 K11 ["run"]
       63 CALL                             R6 2 1
       64 SETTABLEKS                       R6 R4 K0 ["thread"]
       66 CLOSEUPVALS                      R4
       67 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R3 R2 K0 ["thread"]
        7 JUMPIFNOT                        R3 ; [+7]
        8 GETIMPORT                        R4 K3 [coroutine.status]
       10 MOVE                             R5 R3
       11 CALL                             R4 1 1
       12 JUMPIFEQKS                       R4 K4 ["dead"] ; [+2]
       14 RETURN                           R0 0
       15 GETIMPORT                        R4 K7 [task.spawn]
       17 MOVE                             R5 R1
       18 GETTABLEKS                       R6 R2 K8 ["run"]
       20 CALL                             R4 2 1
       21 SETTABLEKS                       R4 R2 K0 ["thread"]
       23 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R2 R1 K0 ["kept"]
        5 JUMP                             ; [+1]
        6 LOADNIL                          R2
        7 JUMPIFNOT                        R1 ; [+3]
        8 LOADNIL                          R3
        9 SETTABLEKS                       R3 R1 K0 ["kept"]
       11 GETUPVAL                         R4 0
       12 GETTABLE                         R3 R4 R0
       13 JUMPIFNOTEQKNIL                  R3 ; [+2]
       15 JUMP                             ; [+21]
       16 GETUPVAL                         R4 0
       17 LOADNIL                          R5
       18 SETTABLE                         R5 R4 R0
       19 GETTABLEKS                       R4 R3 K1 ["thread"]
       21 JUMPIFNOT                        R4 ; [+15]
       22 GETIMPORT                        R5 K4 [coroutine.status]
       24 MOVE                             R6 R4
       25 CALL                             R5 1 1
       26 JUMPIFEQKS                       R5 K5 ["dead"] ; [+10]
       28 GETIMPORT                        R5 K7 [coroutine.running]
       30 CALL                             R5 0 1
       31 JUMPIFEQ                         R4 R5 ; [+5]
       33 GETIMPORT                        R5 K10 [task.cancel]
       35 MOVE                             R6 R4
       36 CALL                             R5 1 0
       37 JUMPIFNOT                        R2 ; [+3]
       38 NAMECALL                         R3 R2 K11 ["Destroy"]
       40 CALL                             R3 1 0
       41 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R6 0
        5 GETTABLE                         R5 R6 R3
        6 JUMPIFNOTEQKNIL                  R5 ; [+2]
        8 JUMP                             ; [+21]
        9 GETUPVAL                         R6 0
       10 LOADNIL                          R7
       11 SETTABLE                         R7 R6 R3
       12 GETTABLEKS                       R6 R5 K0 ["thread"]
       14 JUMPIFNOT                        R6 ; [+15]
       15 GETIMPORT                        R7 K3 [coroutine.status]
       17 MOVE                             R8 R6
       18 CALL                             R7 1 1
       19 JUMPIFEQKS                       R7 K4 ["dead"] ; [+10]
       21 GETIMPORT                        R7 K6 [coroutine.running]
       23 CALL                             R7 0 1
       24 JUMPIFEQ                         R6 R7 ; [+5]
       26 GETIMPORT                        R7 K9 [task.cancel]
       28 MOVE                             R8 R6
       29 CALL                             R7 1 0
       30 FORGLOOP                         R0 1 ; [-27]
       32 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R1 0 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R1
        4 NEWCLOSURE                       R3 P1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R0
        7 NEWCLOSURE                       R4 P2
        8 CAPTURE                          VAL R1
        9 NEWCLOSURE                       R5 P3
       10 CAPTURE                          VAL R1
       11 NEWCLOSURE                       R6 P4
       12 CAPTURE                          VAL R1
       13 DUPTABLE                         R7 K5 [{"start", "resume", "stop", "discard", "destroy"}]
       14 SETTABLEKS                       R3 R7 K0 ["start"]
       16 SETTABLEKS                       R4 R7 K1 ["resume"]
       18 SETTABLEKS                       R2 R7 K2 ["stop"]
       20 SETTABLEKS                       R5 R7 K3 ["discard"]
       22 SETTABLEKS                       R6 R7 K4 ["destroy"]
       24 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_7]
        2 RETURN                           R0 1
