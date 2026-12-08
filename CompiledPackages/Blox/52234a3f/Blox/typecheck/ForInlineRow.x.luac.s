PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextLabel"]
        3 DUPTABLE                         R3 K2 [{"Text"}]
        4 GETTABLEKS                       R4 R1 K3 ["label"]
        6 SETTABLEKS                       R4 R3 K1 ["Text"]
        8 CALL                             R2 1 -1
        9 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 0 2
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["UIListLayout"]
        8 NEWTABLE                         R4 0 0
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["For"]
       14 DUPTABLE                         R5 K7 [{["items"], ["keyBy"] = "id", ["Each"]}]
       15 GETTABLEKS                       R6 R0 K8 ["entries"]
       17 SETTABLEKS                       R6 R5 K3 ["items"]
       19 DUPCLOSURE                       R6 K9 [PROTO_0]
       20 CAPTURE                          UPVAL U0
       21 SETTABLEKS                       R6 R5 K6 ["Each"]
       23 CALL                             R4 1 -1
       24 SETLIST                          R2 R3 -1 [1]
       26 CALL                             R1 1 -1
       27 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 LOADK                            R3 K4 ["Blox"]
        6 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
        8 CALL                             R1 2 -1
        9 CALL                             R0 -1 1
       10 GETTABLEKS                       R1 R0 K6 ["X"]
       12 DUPCLOSURE                       R2 K7 [PROTO_1]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
