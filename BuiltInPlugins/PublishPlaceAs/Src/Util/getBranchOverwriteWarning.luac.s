PROTO_0:
        0 MOVE                             R2 R0
        1 GETTABLEKS                       R3 R1 K0 ["placeId"]
        3 CALL                             R2 1 1
        4 GETTABLEKS                       R3 R2 K1 ["branches"]
        6 JUMPIF                           R3 ; [+2]
        7 NEWTABLE                         R3 0 0
        9 GETTABLEKS                       R4 R2 K2 ["isBranch"]
       11 JUMPIFNOT                        R4 ; [+16]
       12 GETTABLEN                        R4 R3 1
       13 JUMPIFNOT                        R4 ; [+3]
       14 GETTABLEN                        R4 R3 1
       15 GETTABLEKS                       R4 R4 K3 ["name"]
       17 DUPTABLE                         R5 K8 [{["target"], ["targetName"], ["isMainPlace"] = False}]
       18 SETTABLEKS                       R1 R5 K4 ["target"]
       20 JUMPIFEQKS                       R4 K9 [""] ; [+3]
       22 MOVE                             R6 R4
       23 JUMP                             ; [+1]
       24 LOADNIL                          R6
       25 SETTABLEKS                       R6 R5 K5 ["targetName"]
       27 RETURN                           R5 1
       28 LENGTH                           R4 R3
       29 LOADN                            R5 0
       30 JUMPIFNOTLT                      R5 R4 ; [+5]
       32 DUPTABLE                         R4 K12 [{["target"], ["targetName"] = , ["isMainPlace"] = True}]
       33 SETTABLEKS                       R1 R4 K4 ["target"]
       35 RETURN                           R4 1
       36 LOADNIL                          R4
       37 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+17]
        2 LOADB                            R1 1
        3 SETUPVAL                         R1 0
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETUPVAL                         R1 1
        7 GETIMPORT                        R2 K2 [coroutine.running]
        9 CALL                             R2 0 1
       10 JUMPIFEQ                         R1 R2 ; [+5]
       12 GETIMPORT                        R1 K5 [task.cancel]
       14 GETUPVAL                         R2 1
       15 CALL                             R1 1 0
       16 GETUPVAL                         R1 2
       17 MOVE                             R2 R0
       18 CALL                             R1 1 0
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+22]
        2 GETUPVAL                         R0 1
        3 LOADK                            R1 K0 ["Timed out looking up branch info before Save As"]
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 0
        6 JUMPIF                           R0 ; [+17]
        7 LOADB                            R0 1
        8 SETUPVAL                         R0 0
        9 GETUPVAL                         R0 2
       10 JUMPIFNOT                        R0 ; [+10]
       11 GETUPVAL                         R0 2
       12 GETIMPORT                        R1 K3 [coroutine.running]
       14 CALL                             R1 0 1
       15 JUMPIFEQ                         R0 R1 ; [+5]
       17 GETIMPORT                        R0 K6 [task.cancel]
       19 GETUPVAL                         R1 2
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 3
       22 LOADNIL                          R1
       23 CALL                             R0 1 0
       24 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["getBranches"]
        4 JUMPIF                           R1 ; [+1]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 CALL                             R0 2 1
        8 RETURN                           R0 1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 2
        9 GETUPVAL                         R2 4
       10 JUMPIFNOT                        R2 ; [+1]
       11 RETURN                           R0 0
       12 JUMPIF                           R0 ; [+8]
       13 GETUPVAL                         R2 5
       14 LOADK                            R3 K2 ["Failed to look up branch info before Save As: %*"]
       15 MOVE                             R5 R1
       16 NAMECALL                         R3 R3 K3 ["format"]
       18 CALL                             R3 2 1
       19 CALL                             R2 1 0
       20 LOADNIL                          R1
       21 GETUPVAL                         R3 4
       22 JUMPIF                           R3 ; [+17]
       23 LOADB                            R3 1
       24 SETUPVAL                         R3 4
       25 GETUPVAL                         R3 6
       26 JUMPIFNOT                        R3 ; [+10]
       27 GETUPVAL                         R3 6
       28 GETIMPORT                        R4 K6 [coroutine.running]
       30 CALL                             R4 0 1
       31 JUMPIFEQ                         R3 R4 ; [+5]
       33 GETIMPORT                        R3 K9 [task.cancel]
       35 GETUPVAL                         R4 6
       36 CALL                             R3 1 0
       37 GETUPVAL                         R3 7
       38 MOVE                             R4 R1
       39 CALL                             R3 1 0
       40 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["warn"]
        3 JUMPIF                           R1 ; [+2]
        4 GETIMPORT                        R1 K1 [warn]
        6 LOADB                            R2 0
        7 LOADNIL                          R3
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          REF R2
       10 CAPTURE                          REF R3
       11 CAPTURE                          VAL R0
       12 GETIMPORT                        R5 K4 [task.delay]
       14 GETUPVAL                         R7 0
       15 GETTABLEKS                       R7 R7 K6 ["timeoutSeconds"]
       17 ORK                              R6 R7 K5 [10]
       18 NEWCLOSURE                       R7 P1
       19 CAPTURE                          REF R2
       20 CAPTURE                          VAL R1
       21 CAPTURE                          REF R3
       22 CAPTURE                          VAL R0
       23 CALL                             R5 2 1
       24 MOVE                             R3 R5
       25 GETIMPORT                        R5 K8 [task.spawn]
       27 NEWCLOSURE                       R6 P2
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U0
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          REF R2
       33 CAPTURE                          VAL R1
       34 CAPTURE                          REF R3
       35 CAPTURE                          VAL R0
       36 CALL                             R5 1 0
       37 CLOSEUPVALS                      R2
       38 RETURN                           R0 0

PROTO_6:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R2 K0 ["isEnabled"]
        6 JUMPIF                           R3 ; [+1]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R4 R2 K1 ["currentPlaceId"]
       10 JUMPIF                           R4 ; [+4]
       11 GETIMPORT                        R4 K3 [game]
       13 GETTABLEKS                       R4 R4 K4 ["PlaceId"]
       15 MOVE                             R5 R3
       16 CALL                             R5 0 1
       17 JUMPIFNOT                        R5 ; [+8]
       18 GETTABLEKS                       R5 R0 K5 ["placeId"]
       20 JUMPIFEQKN                       R5 K6 [0] ; [+5]
       22 GETTABLEKS                       R5 R0 K5 ["placeId"]
       24 JUMPIFNOTEQ                      R5 R4 ; [+7]
       26 GETUPVAL                         R5 1
       27 GETTABLEKS                       R5 R5 K7 ["resolve"]
       29 LOADNIL                          R6
       30 CALL                             R5 1 -1
       31 RETURN                           R5 -1
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K8 ["new"]
       35 NEWCLOSURE                       R6 P0
       36 CAPTURE                          VAL R2
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R0
       40 CALL                             R5 1 -1
       41 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R1 R1 K7 ["Util"]
       18 GETTABLEKS                       R1 R1 K8 ["Promise"]
       20 GETIMPORT                        R2 K4 [require]
       22 GETTABLEKS                       R3 R0 K9 ["Src"]
       24 GETTABLEKS                       R3 R3 K7 ["Util"]
       26 GETTABLEKS                       R3 R3 K10 ["getBranchesFromWeb"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K4 [require]
       31 GETTABLEKS                       R4 R0 K9 ["Src"]
       33 GETTABLEKS                       R4 R4 K11 ["Flags"]
       35 GETTABLEKS                       R4 R4 K12 ["isPlaceBranchUIEnabled"]
       37 CALL                             R3 1 1
       38 DUPCLOSURE                       R4 K13 [PROTO_0]
       39 DUPCLOSURE                       R5 K14 [PROTO_6]
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R2
       44 RETURN                           R5 1
