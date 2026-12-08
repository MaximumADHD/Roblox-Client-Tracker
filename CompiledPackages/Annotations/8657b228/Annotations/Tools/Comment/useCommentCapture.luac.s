PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+9]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 0
       10 LOADNIL                          R2
       11 SETTABLEKS                       R2 R1 K0 ["current"]
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 NAMECALL                         R0 R0 K0 ["GetMouse"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["capture"]
       10 GETIMPORT                        R2 K4 [Vector2.new]
       12 GETTABLEKS                       R3 R0 K5 ["X"]
       14 GETTABLEKS                       R4 R0 K6 ["Y"]
       16 CALL                             R2 2 -1
       17 CALL                             R1 -1 1
       18 JUMPIFNOT                        R1 ; [+3]
       19 GETUPVAL                         R2 3
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["comment"] ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["acquire"]
        9 GETUPVAL                         R2 3
       10 LOADK                            R3 K2 ["rbxasset://SystemCursors/Cross"]
       11 GETUPVAL                         R4 4
       12 GETUPVAL                         R5 5
       13 CALL                             R1 4 1
       14 SETTABLEKS                       R1 R0 K3 ["current"]
       16 GETUPVAL                         R0 6
       17 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["useRef"]
        3 LOADNIL                          R6
        4 CALL                             R5 1 1
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["useCallback"]
        8 NEWCLOSURE                       R7 P0
        9 CAPTURE                          VAL R5
       10 NEWTABLE                         R8 0 0
       12 CALL                             R6 2 1
       13 GETUPVAL                         R7 1
       14 GETTABLEKS                       R7 R7 K2 ["useEventCallback"]
       16 NEWCLOSURE                       R8 P1
       17 CAPTURE                          VAL R2
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R3
       21 CALL                             R7 1 1
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K3 ["useEffect"]
       25 NEWCLOSURE                       R9 P2
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R5
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R7
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R6
       33 NEWTABLE                         R10 0 5
       35 MOVE                             R11 R0
       36 MOVE                             R12 R1
       37 MOVE                             R13 R7
       38 MOVE                             R14 R4
       39 MOVE                             R15 R6
       40 SETLIST                          R10 R11 5 [1]
       42 CALL                             R8 2 0
       43 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Comment"]
       27 GETTABLEKS                       R4 R4 K11 ["Capture"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Tools"]
       34 GETTABLEKS                       R5 R5 K12 ["Types"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K13 ["Adapters"]
       41 GETTABLEKS                       R6 R6 K14 ["Studio"]
       43 GETTABLEKS                       R6 R6 K15 ["ExclusiveMouse"]
       45 CALL                             R5 1 1
       46 DUPCLOSURE                       R6 K16 [PROTO_3]
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R5
       51 RETURN                           R6 1
