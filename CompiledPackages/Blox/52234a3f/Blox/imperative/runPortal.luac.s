PROTO_0:
        0 MOVE                             R1 R0
        1 JUMPIFNOT                        R1 ; [+19]
        2 LOADK                            R4 K0 ["PluginGui"]
        3 NAMECALL                         R2 R1 K1 ["IsA"]
        5 CALL                             R2 2 1
        6 JUMPIF                           R2 ; [+5]
        7 LOADK                            R4 K2 ["ScreenGui"]
        8 NAMECALL                         R2 R1 K1 ["IsA"]
       10 CALL                             R2 2 1
       11 JUMPIFNOT                        R2 ; [+1]
       12 RETURN                           R1 1
       13 GETTABLEKS                       R2 R1 K3 ["Parent"]
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 RETURN                           R1 1
       18 GETTABLEKS                       R1 R1 K3 ["Parent"]
       20 JUMPBACK                         ; [-20]
       21 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+11]
        8 GETUPVAL                         R0 1
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 NAMECALL                         R5 R4 K0 ["Destroy"]
       14 CALL                             R5 1 0
       15 FORGLOOP                         R0 2 ; [-4]
       17 LOADNIL                          R0
       18 SETUPVAL                         R0 1
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["target"]
        7 CALL                             R1 2 1
        8 JUMPIF                           R1 ; [+5]
        9 GETUPVAL                         R1 2
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K2 ["parent"]
       13 CALL                             R1 1 1
       14 GETUPVAL                         R2 3
       15 JUMPIFNOT                        R2 ; [+4]
       16 GETUPVAL                         R2 3
       17 CALL                             R2 0 0
       18 LOADNIL                          R2
       19 SETUPVAL                         R2 3
       20 GETUPVAL                         R2 4
       21 JUMPIFNOT                        R2 ; [+11]
       22 GETUPVAL                         R2 4
       23 LOADNIL                          R3
       24 LOADNIL                          R4
       25 FORGPREP                         R2
       26 NAMECALL                         R7 R6 K3 ["Destroy"]
       28 CALL                             R7 1 0
       29 FORGLOOP                         R2 2 ; [-4]
       31 LOADNIL                          R2
       32 SETUPVAL                         R2 4
       33 GETUPVAL                         R2 1
       34 GETTABLEKS                       R2 R2 K4 ["childFn"]
       36 MOVE                             R3 R1
       37 GETUPVAL                         R4 1
       38 GETTABLEKS                       R4 R4 K5 ["childOrder"]
       40 CALL                             R2 2 2
       41 SETUPVAL                         R2 3
       42 SETUPVAL                         R3 4
       43 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R4
        1 LOADNIL                          R5
        2 NEWCLOSURE                       R6 P0
        3 CAPTURE                          REF R4
        4 CAPTURE                          REF R5
        5 GETTABLEKS                       R7 R0 K0 ["childFn"]
        7 JUMPIF                           R7 ; [+2]
        8 CLOSEUPVALS                      R4
        9 RETURN                           R0 0
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K1 ["isCallable"]
       13 GETTABLEKS                       R8 R0 K2 ["target"]
       15 CALL                             R7 1 1
       16 JUMPIFNOT                        R7 ; [+12]
       17 GETUPVAL                         R8 1
       18 MOVE                             R9 R1
       19 MOVE                             R10 R2
       20 NEWCLOSURE                       R11 P1
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          REF R4
       25 CAPTURE                          REF R5
       26 LOADK                            R12 K3 ["runPortal"]
       27 CALL                             R8 4 0
       28 JUMP                             ; [+15]
       29 GETTABLEKS                       R8 R0 K2 ["target"]
       31 JUMPIF                           R8 ; [+4]
       32 GETUPVAL                         R8 2
       33 GETTABLEKS                       R9 R0 K4 ["parent"]
       35 CALL                             R8 1 1
       36 GETTABLEKS                       R9 R0 K0 ["childFn"]
       38 MOVE                             R10 R8
       39 GETTABLEKS                       R11 R0 K5 ["childOrder"]
       41 CALL                             R9 2 2
       42 MOVE                             R4 R9
       43 MOVE                             R5 R10
       44 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
       46 MOVE                             R9 R2
       47 MOVE                             R10 R6
       48 GETIMPORT                        R8 K8 [table.insert]
       50 CALL                             R8 2 0
       51 CLOSEUPVALS                      R4
       52 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["runtime"]
       11 GETTABLEKS                       R2 R2 K6 ["Api"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K2 ["Parent"]
       20 GETTABLEKS                       R3 R3 K7 ["Scope"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["scopedEffect"]
       25 DUPCLOSURE                       R4 K9 [PROTO_0]
       26 DUPCLOSURE                       R5 K10 [PROTO_3]
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R4
       30 RETURN                           R5 1
