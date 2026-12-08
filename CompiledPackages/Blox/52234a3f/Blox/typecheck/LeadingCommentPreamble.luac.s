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
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETTABLEKS                       R1 R0 K2 ["Blox"]
       11 GETIMPORT                        R2 K6 [require]
       13 MOVE                             R3 R1
       14 CALL                             R2 1 1
       15 GETTABLEKS                       R3 R2 K7 ["runtime"]
       17 GETTABLEKS                       R4 R3 K8 ["component"]
       19 MOVE                             R5 R4
       20 DUPCLOSURE                       R6 K9 [PROTO_0]
       21 DUPTABLE                         R7 K12 [{["tier"] = 0}]
       22 CALL                             R5 2 1
       23 RETURN                           R5 1
