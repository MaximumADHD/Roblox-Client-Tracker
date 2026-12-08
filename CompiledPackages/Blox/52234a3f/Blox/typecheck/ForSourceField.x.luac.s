PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["TextLabel"]
        3 DUPTABLE                         R3 K2 [{"Text"}]
        4 SETTABLEKS                       R1 R3 K1 ["Text"]
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["status"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["Frame"]
        5 NEWTABLE                         R3 0 1
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K2 ["For"]
       10 DUPTABLE                         R5 K5 [{"items", "Each"}]
       11 GETTABLEKS                       R6 R1 K6 ["entries"]
       13 SETTABLEKS                       R6 R5 K3 ["items"]
       15 DUPCLOSURE                       R6 K7 [PROTO_0]
       16 CAPTURE                          UPVAL U0
       17 SETTABLEKS                       R6 R5 K4 ["Each"]
       19 CALL                             R4 1 -1
       20 SETLIST                          R3 R4 -1 [1]
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1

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
