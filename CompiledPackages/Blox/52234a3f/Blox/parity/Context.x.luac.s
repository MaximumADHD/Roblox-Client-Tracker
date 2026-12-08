PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K1 ["TextLabel"]
        8 DUPTABLE                         R3 K4 [{"Name", "Text"}]
        9 GETTABLEKS                       R4 R0 K5 ["label"]
       11 SETTABLEKS                       R4 R3 K2 ["Name"]
       13 SETTABLEKS                       R1 R3 K3 ["Text"]
       15 CALL                             R2 1 -1
       16 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 1 5
        5 LOADK                            R8 K1 ["Root"]
        6 SETTABLEKS                       R8 R2 K2 ["Name"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["UIListLayout"]
       11 DUPTABLE                         R4 K5 [{["Name"] = "Layout"}]
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K6 ["TextLabel"]
       16 DUPTABLE                         R5 K10 [{["Name"] = "Pinned", ["LayoutOrder"] = 1}]
       17 CALL                             R4 1 1
       18 DUPTABLE                         R6 K13 [{["label"] = "Outside"}]
       19 GETUPVAL                         R7 1
       20 GETTABLEKS                       R7 R7 K14 ["provide"]
       22 GETUPVAL                         R8 2
       23 CALL                             R7 1 1
       24 GETUPVAL                         R8 0
       25 GETTABLEKS                       R8 R8 K6 ["TextLabel"]
       27 DUPTABLE                         R9 K16 [{"Name", "Text"}]
       28 GETTABLEKS                       R10 R6 K11 ["label"]
       30 SETTABLEKS                       R10 R9 K2 ["Name"]
       32 SETTABLEKS                       R7 R9 K15 ["Text"]
       34 CALL                             R8 1 1
       35 MOVE                             R5 R8
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K17 ["Provide"]
       39 NEWTABLE                         R7 2 1
       41 GETUPVAL                         R9 2
       42 SETTABLEKS                       R9 R7 K18 ["provider"]
       44 GETTABLEKS                       R9 R0 K19 ["value"]
       46 SETTABLEKS                       R9 R7 K19 ["value"]
       48 GETUPVAL                         R8 3
       49 DUPTABLE                         R9 K21 [{["label"] = "Inside"}]
       50 CALL                             R8 1 -1
       51 SETLIST                          R7 R8 -1 [1]
       53 CALL                             R6 1 1
       54 GETUPVAL                         R7 0
       55 GETTABLEKS                       R7 R7 K6 ["TextLabel"]
       57 DUPTABLE                         R8 K23 [{["Name"] = "Last"}]
       58 CALL                             R7 1 -1
       59 SETLIST                          R2 R3 -1 [1]
       61 CALL                             R1 1 -1
       62 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["X"]
       12 GETTABLEKS                       R2 R0 K7 ["createProvider"]
       14 LOADK                            R3 K8 ["fallback"]
       15 CALL                             R2 1 1
       16 DUPCLOSURE                       R3 K9 [PROTO_0]
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R1
       20 DUPCLOSURE                       R4 K10 [PROTO_1]
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R2
       24 CAPTURE                          VAL R3
       25 RETURN                           R4 1
