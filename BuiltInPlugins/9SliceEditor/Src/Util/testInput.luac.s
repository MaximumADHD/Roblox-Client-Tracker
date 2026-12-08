PROTO_0:
        0 DUPTABLE                         R1 K1 [{"window"}]
        1 LOADK                            R4 K2 ["DockWidgetPluginGui"]
        2 NAMECALL                         R2 R0 K3 ["FindFirstAncestorOfClass"]
        4 CALL                             R2 2 1
        5 SETTABLEKS                       R2 R1 K0 ["window"]
        7 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["moveMouse"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["dragBetween"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["scrollIntoView"]
        3 MOVE                             R4 R0
        4 GETTABLEKS                       R5 R0 K1 ["Parent"]
        6 FASTPCALL                        pcall 3 ; [+2]
        7 GETIMPORT                        R2 K3 [pcall]
        9 CALL                             R2 3 0
       10 DUPTABLE                         R2 K5 [{"window"}]
       11 LOADK                            R5 K6 ["DockWidgetPluginGui"]
       12 NAMECALL                         R3 R0 K7 ["FindFirstAncestorOfClass"]
       14 CALL                             R3 2 1
       15 SETTABLEKS                       R3 R2 K4 ["window"]
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K8 ["getCenter"]
       20 MOVE                             R4 R0
       21 CALL                             R3 1 1
       22 LOADN                            R6 1
       23 ORK                              R4 R1 K9 [1]
       24 LOADN                            R5 1
       25 FORNPREP                         R4
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R7 R7 K10 ["clickAt"]
       29 MOVE                             R8 R3
       30 MOVE                             R9 R2
       31 CALL                             R7 2 0
       32 FORNLOOP                         R4
       33 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["dragElementBy"]
        3 MOVE                             R5 R0
        4 GETIMPORT                        R6 K3 [Vector2.new]
        6 MOVE                             R7 R1
        7 MOVE                             R8 R2
        8 CALL                             R6 2 1
        9 DUPTABLE                         R7 K5 [{"window"}]
       10 LOADK                            R10 K6 ["DockWidgetPluginGui"]
       11 NAMECALL                         R8 R0 K7 ["FindFirstAncestorOfClass"]
       13 CALL                             R8 2 1
       14 SETTABLEKS                       R8 R7 K4 ["window"]
       16 CALL                             R4 3 0
       17 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["hitKey"]
        3 MOVE                             R3 R1
        4 DUPTABLE                         R4 K2 [{"window"}]
        5 LOADK                            R7 K3 ["DockWidgetPluginGui"]
        6 NAMECALL                         R5 R0 K4 ["FindFirstAncestorOfClass"]
        8 CALL                             R5 2 1
        9 SETTABLEKS                       R5 R4 K1 ["window"]
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Dev"]
       15 GETTABLEKS                       R2 R2 K7 ["StudioTestingUtils"]
       17 CALL                             R1 1 1
       18 NEWTABLE                         R2 8 0
       20 DUPCLOSURE                       R3 K8 [PROTO_0]
       21 GETTABLEKS                       R4 R1 K9 ["getCenter"]
       23 SETTABLEKS                       R4 R2 K9 ["getCenter"]
       25 DUPCLOSURE                       R4 K10 [PROTO_1]
       26 CAPTURE                          VAL R1
       27 SETTABLEKS                       R4 R2 K11 ["mouseMove"]
       29 DUPCLOSURE                       R4 K12 [PROTO_2]
       30 CAPTURE                          VAL R1
       31 SETTABLEKS                       R4 R2 K13 ["mouseDrag"]
       33 DUPCLOSURE                       R4 K14 [PROTO_3]
       34 CAPTURE                          VAL R1
       35 SETTABLEKS                       R4 R2 K15 ["click"]
       37 DUPCLOSURE                       R4 K16 [PROTO_4]
       38 CAPTURE                          VAL R1
       39 SETTABLEKS                       R4 R2 K17 ["dragBy"]
       41 DUPCLOSURE                       R4 K18 [PROTO_5]
       42 CAPTURE                          VAL R1
       43 SETTABLEKS                       R4 R2 K19 ["sendKey"]
       45 RETURN                           R2 1
