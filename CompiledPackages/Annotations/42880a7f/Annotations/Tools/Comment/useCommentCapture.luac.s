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
        3 JUMPIFNOT                        R1 ; [+6]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R1
        6 MOVE                             R4 R0
        7 GETUPVAL                         R5 2
        8 CALL                             R2 3 1
        9 JUMPIFNOT                        R2 ; [+1]
       10 RETURN                           R0 0
       11 GETUPVAL                         R2 3
       12 GETTABLEKS                       R2 R2 K1 ["capture"]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 1
       16 JUMPIFNOT                        R2 ; [+3]
       17 GETUPVAL                         R3 4
       18 MOVE                             R4 R2
       19 CALL                             R3 1 0
       20 RETURN                           R0 0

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
        0 GETTABLEKS                       R1 R0 K0 ["acquirePointer"]
        2 GETTABLEKS                       R2 R0 K1 ["plugin"]
        4 GETTABLEKS                       R3 R0 K2 ["activeTool"]
        6 GETTABLEKS                       R4 R0 K3 ["editorUiRefs"]
        8 GETTABLEKS                       R5 R0 K4 ["onCaptureChanged"]
       10 GETTABLEKS                       R6 R0 K5 ["onDeactivated"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K6 ["useRef"]
       15 LOADNIL                          R8
       16 CALL                             R7 1 1
       17 GETUPVAL                         R8 0
       18 GETTABLEKS                       R8 R8 K7 ["useCallback"]
       20 NEWCLOSURE                       R9 P0
       21 CAPTURE                          VAL R7
       22 NEWTABLE                         R10 0 0
       24 CALL                             R8 2 1
       25 GETUPVAL                         R9 1
       26 GETTABLEKS                       R9 R9 K8 ["useEventCallback"]
       28 NEWCLOSURE                       R10 P1
       29 CAPTURE                          VAL R7
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          VAL R4
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          VAL R5
       34 CALL                             R9 1 1
       35 GETUPVAL                         R10 0
       36 GETTABLEKS                       R10 R10 K9 ["useEffect"]
       38 NEWCLOSURE                       R11 P2
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R7
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R2
       43 CAPTURE                          VAL R9
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R8
       46 NEWTABLE                         R12 0 6
       48 MOVE                             R13 R1
       49 MOVE                             R14 R2
       50 MOVE                             R15 R3
       51 MOVE                             R16 R9
       52 MOVE                             R17 R6
       53 MOVE                             R18 R8
       54 SETLIST                          R12 R13 6 [1]
       56 CALL                             R10 2 0
       57 MOVE                             R10 R8
       58 MOVE                             R11 R7
       59 RETURN                           R10 2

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
       39 GETTABLEKS                       R6 R0 K9 ["Tools"]
       41 GETTABLEKS                       R6 R6 K13 ["isOverEditorOrStudioUi"]
       43 CALL                             R5 1 1
       44 DUPCLOSURE                       R6 K14 [PROTO_3]
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R3
       49 RETURN                           R6 1
