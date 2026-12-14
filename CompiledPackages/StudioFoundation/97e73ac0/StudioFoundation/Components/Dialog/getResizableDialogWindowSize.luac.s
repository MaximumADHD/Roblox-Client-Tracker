PROTO_0:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Dark"]
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R4 R1 K2 ["Padding"]
        5 GETTABLEKS                       R4 R4 K3 ["Large"]
        7 MULK                             R3 R4 K1 [2]
        8 GETTABLEKS                       R4 R1 K4 ["Gap"]
       10 GETTABLEKS                       R4 R4 K5 ["Small"]
       12 ADD                              R2 R3 R4
       13 GETTABLEKS                       R8 R1 K2 ["Padding"]
       15 GETTABLEKS                       R8 R8 K6 ["Medium"]
       17 MULK                             R7 R8 K1 [2]
       18 GETTABLEKS                       R8 R1 K2 ["Padding"]
       20 GETTABLEKS                       R8 R8 K6 ["Medium"]
       22 ADD                              R6 R7 R8
       23 GETTABLEKS                       R7 R1 K4 ["Gap"]
       25 GETTABLEKS                       R7 R7 K6 ["Medium"]
       27 ADD                              R5 R6 R7
       28 GETTABLEKS                       R6 R1 K4 ["Gap"]
       30 GETTABLEKS                       R6 R6 K5 ["Small"]
       32 ADD                              R4 R5 R6
       33 GETTABLEKS                       R6 R1 K7 ["Size"]
       35 GETTABLEKS                       R6 R6 K8 ["Size_600"]
       37 MULK                             R5 R6 K1 [2]
       38 ADD                              R3 R4 R5
       39 GETIMPORT                        R5 K11 [Vector2.new]
       41 MOVE                             R6 R2
       42 MOVE                             R7 R3
       43 CALL                             R5 2 1
       44 ADD                              R4 R0 R5
       45 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StudioFoundation"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R2 K8 ["Utility"]
       16 GETTABLEKS                       R3 R3 K9 ["getTokens"]
       18 DUPCLOSURE                       R4 K10 [PROTO_0]
       19 CAPTURE                          VAL R3
       20 RETURN                           R4 1
