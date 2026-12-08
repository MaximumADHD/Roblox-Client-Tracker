PROTO_0:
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
       21 NEWTABLE                         R6 0 1
       23 GETUPVAL                         R7 0
       24 GETTABLEKS                       R7 R7 K6 ["TextLabel"]
       26 DUPTABLE                         R8 K11 [{["Name"] = "Placed"}]
       27 CALL                             R7 1 -1
       28 SETLIST                          R6 R7 -1 [1]
       30 CALL                             R5 1 1
       31 GETUPVAL                         R6 0
       32 GETTABLEKS                       R6 R6 K6 ["TextLabel"]
       34 DUPTABLE                         R7 K13 [{["Name"] = "After"}]
       35 CALL                             R6 1 1
       36 GETUPVAL                         R7 0
       37 GETTABLEKS                       R7 R7 K14 ["Portal"]
       39 NEWTABLE                         R8 1 1
       41 GETTABLEKS                       R10 R0 K15 ["target"]
       43 SETTABLEKS                       R10 R8 K15 ["target"]
       45 GETUPVAL                         R9 0
       46 GETTABLEKS                       R9 R9 K6 ["TextLabel"]
       48 DUPTABLE                         R10 K17 [{["Name"] = "Portaled"}]
       49 CALL                             R9 1 -1
       50 SETLIST                          R8 R9 -1 [1]
       52 CALL                             R7 1 -1
       53 SETLIST                          R2 R3 -1 [1]
       55 CALL                             R1 1 -1
       56 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["X"]
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
