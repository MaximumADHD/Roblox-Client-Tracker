PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K3 [{["Name"] = "Placed"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["TextLabel"]
        3 DUPTABLE                         R1 K3 [{["Name"] = "Portaled"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_2:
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
       16 DUPTABLE                         R5 K8 [{["Name"] = "Before"}]
       17 CALL                             R4 1 1
       18 GETUPVAL                         R5 0
       19 GETTABLEKS                       R5 R5 K9 ["Put"]
       21 DUPTABLE                         R6 K11 [{"children"}]
       22 DUPCLOSURE                       R7 K12 [PROTO_0]
       23 CAPTURE                          UPVAL U0
       24 SETTABLEKS                       R7 R6 K10 ["children"]
       26 CALL                             R5 1 1
       27 GETUPVAL                         R6 0
       28 GETTABLEKS                       R6 R6 K6 ["TextLabel"]
       30 DUPTABLE                         R7 K14 [{["Name"] = "After"}]
       31 CALL                             R6 1 1
       32 GETUPVAL                         R7 0
       33 GETTABLEKS                       R7 R7 K15 ["Portal"]
       35 DUPTABLE                         R8 K17 [{"target", "children"}]
       36 GETTABLEKS                       R9 R0 K16 ["target"]
       38 SETTABLEKS                       R9 R8 K16 ["target"]
       40 DUPCLOSURE                       R9 K18 [PROTO_1]
       41 CAPTURE                          UPVAL U0
       42 SETTABLEKS                       R9 R8 K10 ["children"]
       44 CALL                             R7 1 -1
       45 SETLIST                          R2 R3 -1 [1]
       47 CALL                             R1 1 -1
       48 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["declarative"]
       12 DUPCLOSURE                       R2 K7 [PROTO_2]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
