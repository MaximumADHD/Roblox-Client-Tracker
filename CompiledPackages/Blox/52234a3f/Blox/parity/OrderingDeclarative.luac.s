PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["TextLabel"]
        3 DUPTABLE                         R2 K3 [{"Name", "Text"}]
        4 GETTABLEKS                       R3 R0 K4 ["label"]
        6 SETTABLEKS                       R3 R2 K1 ["Name"]
        8 GETTABLEKS                       R3 R0 K4 ["label"]
       10 SETTABLEKS                       R3 R2 K2 ["Text"]
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Frame"]
        3 NEWTABLE                         R1 1 5
        5 LOADK                            R7 K1 ["Root"]
        6 SETTABLEKS                       R7 R1 K2 ["Name"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["UIListLayout"]
       11 DUPTABLE                         R3 K5 [{["Name"] = "Layout"}]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K6 ["TextLabel"]
       16 DUPTABLE                         R4 K10 [{["Name"] = "First", ["Text"] = "first"}]
       17 CALL                             R3 1 1
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K11 ["UIPadding"]
       21 DUPTABLE                         R5 K13 [{["Name"] = "Padding"}]
       22 CALL                             R4 1 1
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K6 ["TextLabel"]
       26 DUPTABLE                         R6 K18 [{["Name"] = "Pinned", ["Text"] = "pinned", ["LayoutOrder"] = 99}]
       27 CALL                             R5 1 1
       28 GETUPVAL                         R6 0
       29 GETUPVAL                         R7 1
       30 DUPTABLE                         R8 K21 [{["label"] = "Third"}]
       31 CALL                             R6 2 -1
       32 SETLIST                          R1 R2 -1 [1]
       34 CALL                             R0 1 -1
       35 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["declarative"]
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 DUPCLOSURE                       R3 K8 [PROTO_1]
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R2
       17 RETURN                           R3 1
