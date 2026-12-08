PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+11]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["current"]
        7 GETTABLEKS                       R1 R1 K1 ["release"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 0
       12 LOADNIL                          R2
       13 SETTABLEKS                       R2 R1 K0 ["current"]
       15 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R2 1
        4 JUMPIF                           R2 ; [+11]
        5 JUMPIFNOT                        R1 ; [+10]
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K1 ["isOverToolbarOrStudioUi"]
        9 MOVE                             R3 R1
       10 MOVE                             R4 R0
       11 GETUPVAL                         R5 3
       12 GETTABLEKS                       R5 R5 K0 ["current"]
       14 CALL                             R2 3 1
       15 JUMPIFNOT                        R2 ; [+1]
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K2 ["capture"]
       20 MOVE                             R3 R0
       21 CALL                             R2 1 1
       22 JUMPIFNOT                        R2 ; [+3]
       23 GETUPVAL                         R3 4
       24 MOVE                             R4 R2
       25 CALL                             R3 1 0
       26 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["comment"] ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R2 3
        8 LOADK                            R3 K1 ["rbxasset://SystemCursors/Cross"]
        9 DUPTABLE                         R4 K4 [{"onPress", "onDeactivated"}]
       10 GETUPVAL                         R5 4
       11 SETTABLEKS                       R5 R4 K2 ["onPress"]
       13 GETUPVAL                         R5 5
       14 SETTABLEKS                       R5 R4 K3 ["onDeactivated"]
       16 CALL                             R1 3 1
       17 SETTABLEKS                       R1 R0 K5 ["current"]
       19 GETUPVAL                         R0 6
       20 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R7 0
        1 GETTABLEKS                       R7 R7 K0 ["useRef"]
        3 LOADNIL                          R8
        4 CALL                             R7 1 1
        5 GETUPVAL                         R8 0
        6 GETTABLEKS                       R8 R8 K1 ["useCallback"]
        8 NEWCLOSURE                       R9 P0
        9 CAPTURE                          VAL R7
       10 NEWTABLE                         R10 0 0
       12 CALL                             R8 2 1
       13 GETUPVAL                         R9 1
       14 GETTABLEKS                       R9 R9 K2 ["useEventCallback"]
       16 NEWCLOSURE                       R10 P1
       17 CAPTURE                          VAL R7
       18 CAPTURE                          VAL R3
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R4
       21 CAPTURE                          VAL R5
       22 CALL                             R9 1 1
       23 GETUPVAL                         R10 0
       24 GETTABLEKS                       R10 R10 K3 ["useEffect"]
       26 NEWCLOSURE                       R11 P2
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R7
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R9
       32 CAPTURE                          VAL R6
       33 CAPTURE                          VAL R8
       34 NEWTABLE                         R12 0 6
       36 MOVE                             R13 R0
       37 MOVE                             R14 R1
       38 MOVE                             R15 R2
       39 MOVE                             R16 R9
       40 MOVE                             R17 R6
       41 MOVE                             R18 R8
       42 SETLIST                          R12 R13 6 [1]
       44 CALL                             R10 2 0
       45 MOVE                             R10 R8
       46 MOVE                             R11 R7
       47 RETURN                           R10 2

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
       37 DUPCLOSURE                       R5 K13 [PROTO_3]
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R3
       41 RETURN                           R5 1
