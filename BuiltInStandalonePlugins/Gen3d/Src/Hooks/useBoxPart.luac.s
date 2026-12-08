PROTO_0:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_0]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQ                      R0 R1 ; [+4]
        3 GETUPVAL                         R1 1
        4 DUPCLOSURE                       R2 K0 [PROTO_0]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["getPart"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 JUMPIFEQ                         R0 R1 ; [+4]
       10 GETUPVAL                         R0 3
       11 DUPCLOSURE                       R1 K1 [PROTO_0]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADN                            R3 0
        4 CALL                             R2 1 2
        5 NEWCLOSURE                       R4 P0
        6 CAPTURE                          VAL R3
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K1 ["useEventConnection"]
       10 GETTABLEKS                       R6 R0 K2 ["boxChanged"]
       12 NEWCLOSURE                       R7 P1
       13 CAPTURE                          VAL R1
       14 CAPTURE                          VAL R3
       15 NEWTABLE                         R8 0 1
       17 MOVE                             R9 R1
       18 SETLIST                          R8 R9 1 [1]
       20 CALL                             R5 3 0
       21 JUMPIFNOT                        R1 ; [+5]
       22 GETTABLEKS                       R5 R0 K3 ["getPart"]
       24 MOVE                             R6 R1
       25 CALL                             R5 1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R5
       28 GETUPVAL                         R6 0
       29 GETTABLEKS                       R6 R6 K4 ["useEffect"]
       31 NEWCLOSURE                       R7 P2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R0
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R3
       36 NEWTABLE                         R8 0 2
       38 MOVE                             R9 R0
       39 MOVE                             R10 R1
       40 SETLIST                          R8 R9 2 [1]
       42 CALL                             R6 2 0
       43 RETURN                           R5 1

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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Host"]
       27 GETTABLEKS                       R4 R4 K11 ["createBoxSessionsHost"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_4]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R2
       33 RETURN                           R4 1
