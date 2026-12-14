PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+8]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K0 ["current"]
        9 JUMPIF                           R2 ; [+4]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K0 ["current"]
       13 CALL                             R2 0 0
       14 GETUPVAL                         R2 1
       15 SETTABLEKS                       R1 R2 K0 ["current"]
       17 GETUPVAL                         R2 3
       18 MOVE                             R3 R0
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+4]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R6 0
        1 GETTABLEKS                       R6 R6 K0 ["useState"]
        3 LOADNIL                          R7
        4 CALL                             R6 1 2
        5 GETUPVAL                         R8 0
        6 GETTABLEKS                       R8 R8 K1 ["useRef"]
        8 LOADB                            R9 0
        9 CALL                             R8 1 1
       10 GETUPVAL                         R9 1
       11 GETTABLEKS                       R9 R9 K2 ["useRefToState"]
       13 MOVE                             R10 R3
       14 CALL                             R9 1 1
       15 GETUPVAL                         R10 1
       16 GETTABLEKS                       R10 R10 K2 ["useRefToState"]
       18 MOVE                             R11 R5
       19 CALL                             R10 1 1
       20 GETUPVAL                         R11 1
       21 GETTABLEKS                       R11 R11 K2 ["useRefToState"]
       23 MOVE                             R12 R4
       24 CALL                             R11 1 1
       25 GETUPVAL                         R12 0
       26 GETTABLEKS                       R12 R12 K3 ["useEffect"]
       28 NEWCLOSURE                       R13 P0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R9
       32 CAPTURE                          VAL R8
       33 CAPTURE                          VAL R10
       34 CAPTURE                          VAL R7
       35 NEWTABLE                         R14 0 2
       37 MOVE                             R15 R0
       38 MOVE                             R16 R1
       39 SETLIST                          R14 R15 2 [1]
       41 CALL                             R12 2 0
       42 LOADB                            R12 0
       43 JUMPIFEQKNIL                     R6 ; [+4]
       45 MOVE                             R12 R3
       46 MOVE                             R13 R6
       47 CALL                             R12 1 1
       48 AND                              R13 R2 R12
       49 GETUPVAL                         R14 0
       50 GETTABLEKS                       R14 R14 K3 ["useEffect"]
       52 NEWCLOSURE                       R15 P1
       53 CAPTURE                          VAL R12
       54 CAPTURE                          VAL R13
       55 CAPTURE                          VAL R11
       56 NEWTABLE                         R16 0 2
       58 MOVE                             R17 R12
       59 MOVE                             R18 R13
       60 SETLIST                          R16 R17 2 [1]
       62 CALL                             R14 2 0
       63 MOVE                             R14 R6
       64 MOVE                             R15 R13
       65 RETURN                           R14 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K9 [PROTO_3]
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R2
       24 RETURN                           R3 1
