PROTO_0:
        0 DUPTABLE                         R1 K3 [{"x", "y", "z"}]
        1 GETTABLEKS                       R2 R0 K4 ["X"]
        3 SETTABLEKS                       R2 R1 K0 ["x"]
        5 GETTABLEKS                       R2 R0 K5 ["Y"]
        7 SETTABLEKS                       R2 R1 K1 ["y"]
        9 GETTABLEKS                       R2 R0 K6 ["Z"]
       11 SETTABLEKS                       R2 R1 K2 ["z"]
       13 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["ObjectValue"]
        3 CALL                             R3 1 1
        4 SETTABLEKS                       R0 R3 K4 ["Name"]
        6 GETTABLEKS                       R4 R1 K5 ["target"]
        8 SETTABLEKS                       R4 R3 K6 ["Value"]
       10 LOADK                            R6 K7 ["name"]
       11 GETTABLEKS                       R7 R1 K7 ["name"]
       13 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       15 CALL                             R4 3 0
       16 LOADK                            R6 K9 ["className"]
       17 GETTABLEKS                       R7 R1 K9 ["className"]
       19 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       21 CALL                             R4 3 0
       22 LOADK                            R6 K10 ["path"]
       23 GETTABLEKS                       R7 R1 K10 ["path"]
       25 NAMECALL                         R4 R3 K8 ["SetAttribute"]
       27 CALL                             R4 3 0
       28 SETTABLEKS                       R2 R3 K11 ["Parent"]
       30 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["CommonTypes"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K9 [PROTO_0]
       17 DUPCLOSURE                       R3 K10 [PROTO_1]
       18 DUPTABLE                         R4 K13 [{"point3", "writeTargetReference"}]
       19 SETTABLEKS                       R2 R4 K11 ["point3"]
       21 SETTABLEKS                       R3 R4 K12 ["writeTargetReference"]
       23 RETURN                           R4 1
