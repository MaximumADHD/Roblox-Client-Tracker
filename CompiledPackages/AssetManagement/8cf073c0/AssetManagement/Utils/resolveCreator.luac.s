PROTO_0:
        0 JUMPIFNOT                        R0 ; [+11]
        1 DUPTABLE                         R3 K2 [{"Id", "Type"}]
        2 SETTABLEKS                       R0 R3 K0 ["Id"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
        7 GETTABLEKS                       R4 R4 K4 ["User"]
        9 SETTABLEKS                       R4 R3 K1 ["Type"]
       11 RETURN                           R3 1
       12 JUMPIFNOT                        R1 ; [+11]
       13 DUPTABLE                         R3 K2 [{"Id", "Type"}]
       14 SETTABLEKS                       R1 R3 K0 ["Id"]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
       19 GETTABLEKS                       R4 R4 K5 ["Group"]
       21 SETTABLEKS                       R4 R3 K1 ["Type"]
       23 RETURN                           R3 1
       24 JUMPIFNOT                        R2 ; [+11]
       25 DUPTABLE                         R3 K2 [{"Id", "Type"}]
       26 SETTABLEKS                       R2 R3 K0 ["Id"]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K3 ["ScopeType"]
       31 GETTABLEKS                       R4 R4 K6 ["Universe"]
       33 SETTABLEKS                       R4 R3 K1 ["Type"]
       35 RETURN                           R3 1
       36 LOADNIL                          R3
       37 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Enums"]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
