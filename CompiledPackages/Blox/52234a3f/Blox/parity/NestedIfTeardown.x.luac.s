PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Frame"]
        3 DUPTABLE                         R1 K3 [{["Name"] = "NestedChild"}]
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["If"]
        3 DUPTABLE                         R1 K3 [{"when", "Then"}]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K4 ["inner"]
        7 SETTABLEKS                       R2 R1 K1 ["when"]
        9 DUPCLOSURE                       R2 K5 [PROTO_0]
       10 CAPTURE                          UPVAL U0
       11 SETTABLEKS                       R2 R1 K2 ["Then"]
       13 CALL                             R0 1 -1
       14 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["If"]
        3 DUPTABLE                         R2 K3 [{"when", "Then"}]
        4 GETTABLEKS                       R3 R0 K4 ["outer"]
        6 SETTABLEKS                       R3 R2 K1 ["when"]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R3 R2 K2 ["Then"]
       13 CALL                             R1 1 -1
       14 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["X"]
       13 DUPCLOSURE                       R3 K7 [PROTO_2]
       14 CAPTURE                          VAL R2
       15 RETURN                           R3 1
