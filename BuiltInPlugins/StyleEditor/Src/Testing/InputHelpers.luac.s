PROTO_0:
        0 DUPTABLE                         R2 K4 [{[1], ["position"], ["scrollIntoView"] = False}]
        1 LOADK                            R5 K5 ["LayerCollector"]
        2 NAMECALL                         R3 R0 K6 ["FindFirstAncestorWhichIsA"]
        4 CALL                             R3 2 1
        5 SETTABLEKS                       R3 R2 K0 ["window"]
        7 SETTABLEKS                       R1 R2 K1 ["position"]
        9 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getPositionIn"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R0 K4 [{[1], ["position"], ["scrollIntoView"] = False}]
        3 LOADK                            R5 K5 ["LayerCollector"]
        4 NAMECALL                         R3 R1 K6 ["FindFirstAncestorWhichIsA"]
        6 CALL                             R3 2 1
        7 SETTABLEKS                       R3 R0 K0 ["window"]
        9 SETTABLEKS                       R2 R0 K1 ["position"]
       11 GETUPVAL                         R1 2
       12 SETTABLEKS                       R1 R0 K7 ["button"]
       14 LOADB                            R1 1
       15 SETTABLEKS                       R1 R0 K8 ["splitPressAndRelease"]
       17 GETUPVAL                         R1 3
       18 GETTABLEKS                       R1 R1 K9 ["clickElement"]
       20 GETUPVAL                         R2 0
       21 MOVE                             R3 R0
       22 CALL                             R1 2 0
       23 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 CAPTURE                          UPVAL U1
        6 CALL                             R3 1 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["left"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R4
        6 CAPTURE                          UPVAL U1
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 LOADK                            R4 K0 ["right"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R4
        6 CAPTURE                          UPVAL U1
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hoverElement"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R3 1
        5 DUPTABLE                         R2 K6 [{["window"], ["position"] = , ["scrollIntoView"] = False}]
        6 LOADK                            R6 K7 ["LayerCollector"]
        7 NAMECALL                         R4 R3 K8 ["FindFirstAncestorWhichIsA"]
        9 CALL                             R4 2 1
       10 SETTABLEKS                       R4 R2 K1 ["window"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["moveMouse"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mouseDownAt"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["waitForInputEventsProcessed"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["moveMouse"]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 2
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K1 ["moveMouse"]
       13 GETUPVAL                         R1 1
       14 GETUPVAL                         R2 2
       15 CALL                             R0 2 0
       16 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mouseUpAt"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 CALL                             R0 2 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getPosInElement"]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R4 K3 [UDim2.fromScale]
        6 LOADK                            R5 K4 [0.5]
        7 LOADK                            R6 K4 [0.5]
        8 CALL                             R4 2 -1
        9 CALL                             R2 -1 1
       10 DUPTABLE                         R3 K10 [{["window"], ["position"] = , ["scrollIntoView"] = False}]
       11 LOADK                            R6 K11 ["LayerCollector"]
       12 NAMECALL                         R4 R0 K12 ["FindFirstAncestorWhichIsA"]
       14 CALL                             R4 2 1
       15 SETTABLEKS                       R4 R3 K5 ["window"]
       17 GETUPVAL                         R4 1
       18 NEWCLOSURE                       R5 P0
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R3
       22 CALL                             R4 1 0
       23 GETUPVAL                         R4 1
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R3
       28 CALL                             R4 1 0
       29 GETUPVAL                         R4 1
       30 NEWCLOSURE                       R5 P2
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R3
       34 CALL                             R4 1 0
       35 GETUPVAL                         R4 1
       36 NEWCLOSURE                       R5 P3
       37 CAPTURE                          UPVAL U2
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R3
       40 CALL                             R4 1 0
       41 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["CaptureFocus"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["change"]
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R2 K3 [{"target"}]
        9 DUPTABLE                         R3 K5 [{"Text"}]
       10 GETUPVAL                         R4 2
       11 SETTABLEKS                       R4 R3 K4 ["Text"]
       13 SETTABLEKS                       R3 R2 K2 ["target"]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 0
       17 GETUPVAL                         R3 3
       18 JUMPIFEQKB                       R3 TRUE ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 NAMECALL                         R0 R0 K6 ["ReleaseFocus"]
       24 CALL                             R0 2 0
       25 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R3 0
        1 NEWCLOSURE                       R4 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R2
        6 CALL                             R3 1 0
        7 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Dev"]
       15 GETTABLEKS                       R2 R2 K7 ["ReactTestingLibrary"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K6 ["Dev"]
       24 GETTABLEKS                       R3 R3 K8 ["StudioTestingUtils"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R1 K9 ["act"]
       29 GETTABLEKS                       R4 R1 K10 ["fireEvent"]
       31 NEWTABLE                         R5 8 0
       33 DUPCLOSURE                       R6 K11 [PROTO_0]
       34 DUPCLOSURE                       R7 K12 [PROTO_1]
       35 CAPTURE                          VAL R2
       36 SETTABLEKS                       R7 R5 K13 ["getPosInElement"]
       38 DUPCLOSURE                       R7 K14 [PROTO_3]
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R2
       41 DUPCLOSURE                       R8 K15 [PROTO_4]
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R2
       44 SETTABLEKS                       R8 R5 K16 ["clickInObject"]
       46 DUPCLOSURE                       R8 K17 [PROTO_5]
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R2
       49 SETTABLEKS                       R8 R5 K18 ["rightClickInObject"]
       51 DUPCLOSURE                       R8 K19 [PROTO_7]
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R2
       54 SETTABLEKS                       R8 R5 K20 ["hoverOverGuiBase"]
       56 DUPCLOSURE                       R8 K21 [PROTO_12]
       57 CAPTURE                          VAL R5
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R2
       60 SETTABLEKS                       R8 R5 K22 ["clickAndDragElementTo"]
       62 DUPCLOSURE                       R8 K23 [PROTO_14]
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R4
       65 SETTABLEKS                       R8 R5 K24 ["focusAndType"]
       67 RETURN                           R5 1
