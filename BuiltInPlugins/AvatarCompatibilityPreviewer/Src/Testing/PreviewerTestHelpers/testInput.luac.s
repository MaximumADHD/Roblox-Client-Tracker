PROTO_0:
        0 DUPTABLE                         R1 K1 [{"window"}]
        1 LOADK                            R4 K2 ["LayerCollector"]
        2 NAMECALL                         R2 R0 K3 ["FindFirstAncestorWhichIsA"]
        4 CALL                             R2 2 1
        5 JUMPIF                           R2 ; [+2]
        6 GETIMPORT                        R2 K5 [game]
        8 SETTABLEKS                       R2 R1 K0 ["window"]
       10 RETURN                           R1 1

PROTO_1:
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
       15 GETUPVAL                         R1 0
       16 GETTABLEKS                       R1 R1 K7 ["clickAt"]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K8 ["getCenter"]
       21 MOVE                             R3 R0
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K10 [{"window"}]
       24 LOADK                            R6 K11 ["LayerCollector"]
       25 NAMECALL                         R4 R0 K12 ["FindFirstAncestorWhichIsA"]
       27 CALL                             R4 2 1
       28 JUMPIF                           R4 ; [+2]
       29 GETIMPORT                        R4 K14 [game]
       31 SETTABLEKS                       R4 R3 K9 ["window"]
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["pressKey"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["releaseKey"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["moveMouse"]
        3 GETIMPORT                        R3 K3 [Vector2.new]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R3 2 -1
        8 CALL                             R2 -1 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["scrollWheel"]
        3 GETIMPORT                        R4 K3 [Vector2.new]
        5 MOVE                             R5 R0
        6 MOVE                             R6 R1
        7 CALL                             R4 2 1
        8 MOVE                             R5 R2
        9 CALL                             R3 2 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["waitForInputEventsProcessed"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dev"]
       13 GETTABLEKS                       R2 R2 K8 ["StudioTestingUtils"]
       15 CALL                             R1 1 1
       16 NEWTABLE                         R2 4 0
       18 DUPCLOSURE                       R3 K9 [PROTO_0]
       19 DUPCLOSURE                       R4 K10 [PROTO_1]
       20 CAPTURE                          VAL R1
       21 SETTABLEKS                       R4 R2 K11 ["clickInstance"]
       23 DUPTABLE                         R4 K14 [{"pressKey", "releaseKey"}]
       24 DUPCLOSURE                       R5 K15 [PROTO_2]
       25 CAPTURE                          VAL R1
       26 SETTABLEKS                       R5 R4 K12 ["pressKey"]
       28 DUPCLOSURE                       R5 K16 [PROTO_3]
       29 CAPTURE                          VAL R1
       30 SETTABLEKS                       R5 R4 K13 ["releaseKey"]
       32 SETTABLEKS                       R4 R2 K17 ["Keyboard"]
       34 DUPTABLE                         R4 K20 [{"SendMouseMoveEvent", "SendMouseWheelEvent"}]
       35 DUPCLOSURE                       R5 K21 [PROTO_4]
       36 CAPTURE                          VAL R1
       37 SETTABLEKS                       R5 R4 K18 ["SendMouseMoveEvent"]
       39 DUPCLOSURE                       R5 K22 [PROTO_5]
       40 CAPTURE                          VAL R1
       41 SETTABLEKS                       R5 R4 K19 ["SendMouseWheelEvent"]
       43 SETTABLEKS                       R4 R2 K23 ["Mouse"]
       45 DUPCLOSURE                       R4 K24 [PROTO_6]
       46 CAPTURE                          VAL R1
       47 SETTABLEKS                       R4 R2 K25 ["waitForInputEventsProcessed"]
       49 RETURN                           R2 1
