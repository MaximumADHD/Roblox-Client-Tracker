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
        0 JUMPIFNOT                        R0 ; [+29]
        1 LOADK                            R4 K0 ["playtestMatchedBy"]
        2 GETTABLEKS                       R5 R0 K1 ["by"]
        4 NAMECALL                         R2 R1 K2 ["SetAttribute"]
        6 CALL                             R2 3 0
        7 LOADK                            R4 K3 ["playtestMatchInPlace"]
        8 GETTABLEKS                       R5 R0 K4 ["inPlace"]
       10 NAMECALL                         R2 R1 K2 ["SetAttribute"]
       12 CALL                             R2 3 0
       13 GETTABLEKS                       R2 R0 K5 ["worldPosition"]
       15 JUMPIFNOT                        R2 ; [+14]
       16 LOADK                            R5 K6 ["playtestMatchWorldPosition"]
       17 GETTABLEKS                       R7 R2 K7 ["x"]
       19 GETTABLEKS                       R8 R2 K8 ["y"]
       21 GETTABLEKS                       R9 R2 K9 ["z"]
       23 FASTCALL                         VECTOR ; [+2]
       24 GETIMPORT                        R6 K12 [Vector3.new]
       26 CALL                             R6 3 1
       27 NAMECALL                         R3 R1 K2 ["SetAttribute"]
       29 CALL                             R3 3 0
       30 RETURN                           R0 0

PROTO_2:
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
       28 GETTABLEKS                       R4 R1 K11 ["playtestMatch"]
       30 JUMPIFNOT                        R4 ; [+29]
       31 LOADK                            R7 K12 ["playtestMatchedBy"]
       32 GETTABLEKS                       R8 R4 K13 ["by"]
       34 NAMECALL                         R5 R3 K8 ["SetAttribute"]
       36 CALL                             R5 3 0
       37 LOADK                            R7 K14 ["playtestMatchInPlace"]
       38 GETTABLEKS                       R8 R4 K15 ["inPlace"]
       40 NAMECALL                         R5 R3 K8 ["SetAttribute"]
       42 CALL                             R5 3 0
       43 GETTABLEKS                       R5 R4 K16 ["worldPosition"]
       45 JUMPIFNOT                        R5 ; [+14]
       46 LOADK                            R8 K17 ["playtestMatchWorldPosition"]
       47 GETTABLEKS                       R10 R5 K18 ["x"]
       49 GETTABLEKS                       R11 R5 K19 ["y"]
       51 GETTABLEKS                       R12 R5 K20 ["z"]
       53 FASTCALL                         VECTOR ; [+2]
       54 GETIMPORT                        R9 K22 [Vector3.new]
       56 CALL                             R9 3 1
       57 NAMECALL                         R6 R3 K8 ["SetAttribute"]
       59 CALL                             R6 3 0
       60 SETTABLEKS                       R2 R3 K23 ["Parent"]
       62 RETURN                           R0 0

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
       18 DUPCLOSURE                       R4 K11 [PROTO_2]
       19 DUPTABLE                         R5 K15 [{"point3", "writePlaytestMatch", "writeTargetReference"}]
       20 SETTABLEKS                       R2 R5 K12 ["point3"]
       22 SETTABLEKS                       R3 R5 K13 ["writePlaytestMatch"]
       24 SETTABLEKS                       R4 R5 K14 ["writeTargetReference"]
       26 RETURN                           R5 1
