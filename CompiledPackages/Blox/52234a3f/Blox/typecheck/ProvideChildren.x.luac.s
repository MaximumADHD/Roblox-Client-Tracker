PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["provide"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K1 ["TextLabel"]
        8 DUPTABLE                         R3 K4 [{"Name", "Text"}]
        9 GETTABLEKS                       R4 R0 K5 ["name"]
       11 SETTABLEKS                       R4 R3 K2 ["Name"]
       13 SETTABLEKS                       R1 R3 K3 ["Text"]
       15 CALL                             R2 1 -1
       16 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 0 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["Provide"]
        8 NEWTABLE                         R4 2 1
       10 GETUPVAL                         R6 1
       11 SETTABLEKS                       R6 R4 K2 ["provider"]
       13 GETTABLEKS                       R6 R0 K3 ["theme"]
       15 SETTABLEKS                       R6 R4 K4 ["value"]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K0 ["Frame"]
       20 DUPTABLE                         R6 K7 [{["Name"] = "Plain"}]
       21 CALL                             R5 1 -1
       22 SETLIST                          R4 R5 -1 [1]
       24 CALL                             R3 1 1
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K1 ["Provide"]
       28 NEWTABLE                         R5 2 1
       30 GETUPVAL                         R7 1
       31 SETTABLEKS                       R7 R5 K2 ["provider"]
       33 GETTABLEKS                       R7 R0 K3 ["theme"]
       35 SETTABLEKS                       R7 R5 K4 ["value"]
       37 GETUPVAL                         R6 2
       38 DUPTABLE                         R7 K10 [{["name"] = "Component"}]
       39 CALL                             R6 1 -1
       40 SETLIST                          R5 R6 -1 [1]
       42 CALL                             R4 1 -1
       43 SETLIST                          R2 R3 -1 [1]
       45 CALL                             R1 1 -1
       46 RETURN                           R1 -1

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
       14 LOADK                            R3 K8 ["light"]
       15 CALL                             R2 1 1
       16 DUPCLOSURE                       R3 K9 [PROTO_0]
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R1
       20 DUPCLOSURE                       R4 K10 [PROTO_1]
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R3
       24 RETURN                           R4 1
