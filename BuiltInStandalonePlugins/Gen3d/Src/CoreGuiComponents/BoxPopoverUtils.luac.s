PROTO_0:
        0 ADD                              R3 R0 R1
        1 LOADB                            R4 0
        2 GETTABLEKS                       R5 R2 K0 ["X"]
        4 GETTABLEKS                       R6 R0 K0 ["X"]
        6 JUMPIFNOTLE                      R6 R5 ; [+23]
        8 LOADB                            R4 0
        9 GETTABLEKS                       R5 R2 K0 ["X"]
       11 GETTABLEKS                       R6 R3 K0 ["X"]
       13 JUMPIFNOTLE                      R5 R6 ; [+16]
       15 LOADB                            R4 0
       16 GETTABLEKS                       R5 R2 K1 ["Y"]
       18 GETTABLEKS                       R6 R0 K1 ["Y"]
       20 JUMPIFNOTLE                      R6 R5 ; [+9]
       22 GETTABLEKS                       R5 R2 K1 ["Y"]
       24 GETTABLEKS                       R6 R3 K1 ["Y"]
       26 JUMPIFLE                         R5 R6 ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["containsPoint"]
        3 MOVE                             R5 R1
        4 MOVE                             R6 R2
        5 MOVE                             R7 R0
        6 CALL                             R4 3 1
        7 JUMPIFNOT                        R4 ; [+2]
        8 LOADB                            R4 0
        9 RETURN                           R4 1
       10 JUMPIFNOT                        R3 ; [+19]
       11 GETIMPORT                        R5 K4 [Vector2.one]
       13 MULK                             R4 R5 K1 [24]
       14 GETTABLEKS                       R6 R3 K5 ["min"]
       16 SUB                              R5 R6 R4
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K0 ["containsPoint"]
       20 MOVE                             R7 R5
       21 GETTABLEKS                       R10 R3 K6 ["max"]
       23 ADD                              R9 R10 R4
       24 SUB                              R8 R9 R5
       25 MOVE                             R9 R0
       26 CALL                             R6 3 1
       27 JUMPIFNOT                        R6 ; [+2]
       28 LOADB                            R6 0
       29 RETURN                           R6 1
       30 LOADB                            R4 1
       31 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Hooks"]
       13 GETTABLEKS                       R2 R2 K8 ["useSelectionScreenBounds"]
       15 CALL                             R1 1 1
       16 NEWTABLE                         R2 2 0
       18 DUPCLOSURE                       R3 K9 [PROTO_0]
       19 SETTABLEKS                       R3 R2 K10 ["containsPoint"]
       21 DUPCLOSURE                       R3 K11 [PROTO_1]
       22 CAPTURE                          VAL R2
       23 SETTABLEKS                       R3 R2 K12 ["isClickAway"]
       25 RETURN                           R2 1
