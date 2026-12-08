PROTO_0:
        0 LOADK                            R4 K0 ["GuiBase2d"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 LOADK                            R3 K2 ["clickInstance needs a GuiBase2d, got a %*"]
        5 GETTABLEKS                       R5 R0 K3 ["ClassName"]
        7 NAMECALL                         R3 R3 K4 ["format"]
        9 CALL                             R3 2 1
       10 FASTCALL2                        ASSERT R2 R3 ; [+3]
       12 GETIMPORT                        R1 K6 [assert]
       14 CALL                             R1 2 0
       15 GETTABLEKS                       R2 R0 K7 ["AbsolutePosition"]
       17 GETTABLEKS                       R4 R0 K9 ["AbsoluteSize"]
       19 DIVK                             R3 R4 K8 [2]
       20 ADD                              R1 R2 R3
       21 LOADK                            R4 K10 ["LayerCollector"]
       22 NAMECALL                         R2 R0 K11 ["FindFirstAncestorWhichIsA"]
       24 CALL                             R2 2 1
       25 JUMPIF                           R2 ; [+2]
       26 GETIMPORT                        R2 K13 [game]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R5 R1 K14 ["X"]
       31 GETTABLEKS                       R6 R1 K15 ["Y"]
       33 LOADN                            R7 0
       34 LOADB                            R8 1
       35 MOVE                             R9 R2
       36 LOADN                            R10 0
       37 NAMECALL                         R3 R3 K16 ["SendMouseButtonEvent"]
       39 CALL                             R3 7 0
       40 GETUPVAL                         R3 0
       41 NAMECALL                         R3 R3 K17 ["WaitForInputEventsProcessed"]
       43 CALL                             R3 1 0
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R5 R1 K14 ["X"]
       47 GETTABLEKS                       R6 R1 K15 ["Y"]
       49 LOADN                            R7 0
       50 LOADB                            R8 0
       51 MOVE                             R9 R2
       52 LOADN                            R10 0
       53 NAMECALL                         R3 R3 K16 ["SendMouseButtonEvent"]
       55 CALL                             R3 7 0
       56 GETUPVAL                         R3 0
       57 NAMECALL                         R3 R3 K17 ["WaitForInputEventsProcessed"]
       59 CALL                             R3 1 0
       60 RETURN                           R0 0

PROTO_1:
        0 LOADK                            R6 K0 ["GuiBase2d"]
        1 NAMECALL                         R4 R0 K1 ["IsA"]
        3 CALL                             R4 2 1
        4 LOADK                            R5 K2 ["mouseDragTo needs a GuiBase2d, got a %*"]
        5 GETTABLEKS                       R7 R0 K3 ["ClassName"]
        7 NAMECALL                         R5 R5 K4 ["format"]
        9 CALL                             R5 2 1
       10 FASTCALL2                        ASSERT R4 R5 ; [+3]
       12 GETIMPORT                        R3 K6 [assert]
       14 CALL                             R3 2 0
       15 GETTABLEKS                       R4 R0 K7 ["AbsolutePosition"]
       17 GETTABLEKS                       R6 R0 K9 ["AbsoluteSize"]
       19 DIVK                             R5 R6 K8 [2]
       20 ADD                              R3 R4 R5
       21 LOADK                            R6 K10 ["LayerCollector"]
       22 NAMECALL                         R4 R0 K11 ["FindFirstAncestorWhichIsA"]
       24 CALL                             R4 2 1
       25 JUMPIF                           R4 ; [+2]
       26 GETIMPORT                        R4 K13 [game]
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R7 R3 K14 ["X"]
       31 GETTABLEKS                       R8 R3 K15 ["Y"]
       33 MOVE                             R9 R4
       34 NAMECALL                         R5 R5 K16 ["SendMouseMoveEvent"]
       36 CALL                             R5 4 0
       37 GETUPVAL                         R5 0
       38 NAMECALL                         R5 R5 K17 ["WaitForInputEventsProcessed"]
       40 CALL                             R5 1 0
       41 GETUPVAL                         R5 0
       42 GETTABLEKS                       R7 R3 K14 ["X"]
       44 GETTABLEKS                       R8 R3 K15 ["Y"]
       46 LOADN                            R9 0
       47 LOADB                            R10 1
       48 MOVE                             R11 R4
       49 LOADN                            R12 0
       50 NAMECALL                         R5 R5 K18 ["SendMouseButtonEvent"]
       52 CALL                             R5 7 0
       53 GETUPVAL                         R5 0
       54 NAMECALL                         R5 R5 K17 ["WaitForInputEventsProcessed"]
       56 CALL                             R5 1 0
       57 GETUPVAL                         R5 0
       58 GETTABLEKS                       R7 R1 K14 ["X"]
       60 GETTABLEKS                       R8 R1 K15 ["Y"]
       62 MOVE                             R9 R4
       63 NAMECALL                         R5 R5 K16 ["SendMouseMoveEvent"]
       65 CALL                             R5 4 0
       66 GETUPVAL                         R5 0
       67 NAMECALL                         R5 R5 K17 ["WaitForInputEventsProcessed"]
       69 CALL                             R5 1 0
       70 GETUPVAL                         R5 0
       71 GETTABLEKS                       R7 R1 K14 ["X"]
       73 GETTABLEKS                       R8 R1 K15 ["Y"]
       75 LOADN                            R9 0
       76 LOADB                            R10 0
       77 MOVE                             R11 R4
       78 LOADN                            R12 0
       79 NAMECALL                         R5 R5 K18 ["SendMouseButtonEvent"]
       81 CALL                             R5 7 0
       82 GETUPVAL                         R5 0
       83 NAMECALL                         R5 R5 K17 ["WaitForInputEventsProcessed"]
       85 CALL                             R5 1 0
       86 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADB                            R3 1
        2 MOVE                             R4 R0
        3 LOADB                            R5 0
        4 LOADNIL                          R6
        5 NAMECALL                         R1 R1 K0 ["SendKeyEvent"]
        7 CALL                             R1 5 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADB                            R3 0
        2 MOVE                             R4 R0
        3 LOADB                            R5 0
        4 LOADNIL                          R6
        5 NAMECALL                         R1 R1 K0 ["SendKeyEvent"]
        7 CALL                             R1 5 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 LOADNIL                          R6
        4 NAMECALL                         R2 R2 K0 ["SendMouseMoveEvent"]
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 LOADNIL                          R8
        5 NAMECALL                         R3 R3 K0 ["SendMouseWheelEvent"]
        7 CALL                             R3 5 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["WaitForInputEventsProcessed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 8 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K5 ["clickInstance"]
       13 DUPCLOSURE                       R2 K6 [PROTO_1]
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R1 K7 ["mouseDragTo"]
       17 DUPTABLE                         R2 K10 [{"pressKey", "releaseKey"}]
       18 DUPCLOSURE                       R3 K11 [PROTO_2]
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R3 R2 K8 ["pressKey"]
       22 DUPCLOSURE                       R3 K12 [PROTO_3]
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R3 R2 K9 ["releaseKey"]
       26 SETTABLEKS                       R2 R1 K13 ["Keyboard"]
       28 DUPTABLE                         R2 K16 [{"SendMouseMoveEvent", "SendMouseWheelEvent"}]
       29 DUPCLOSURE                       R3 K17 [PROTO_4]
       30 CAPTURE                          VAL R0
       31 SETTABLEKS                       R3 R2 K14 ["SendMouseMoveEvent"]
       33 DUPCLOSURE                       R3 K18 [PROTO_5]
       34 CAPTURE                          VAL R0
       35 SETTABLEKS                       R3 R2 K15 ["SendMouseWheelEvent"]
       37 SETTABLEKS                       R2 R1 K19 ["Mouse"]
       39 DUPCLOSURE                       R2 K20 [PROTO_6]
       40 CAPTURE                          VAL R0
       41 SETTABLEKS                       R2 R1 K21 ["waitForInputEventsProcessed"]
       43 RETURN                           R1 1
