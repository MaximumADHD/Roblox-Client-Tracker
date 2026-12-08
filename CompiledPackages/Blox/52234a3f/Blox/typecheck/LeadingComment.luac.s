PROTO_0:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["Frame"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 LOADK                            R7 K5 ["Root"]
        7 SETTABLEKS                       R7 R6 K6 ["Name"]
        9 SETTABLEKS                       R1 R6 K7 ["Parent"]
       11 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["runtime"]
       13 GETTABLEKS                       R3 R2 K7 ["component"]
       15 MOVE                             R4 R3
       16 DUPCLOSURE                       R5 K8 [PROTO_0]
       17 DUPTABLE                         R6 K11 [{["tier"] = 0}]
       18 CALL                             R4 2 1
       19 RETURN                           R4 1
