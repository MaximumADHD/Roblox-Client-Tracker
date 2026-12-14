PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["findCapture"]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K1 ["comment"]
        5 CALL                             R1 2 1
        6 JUMPIFNOT                        R1 ; [+11]
        7 GETTABLEKS                       R3 R1 K2 ["context"]
        9 GETTABLEKS                       R3 R3 K3 ["kind"]
       11 JUMPIFNOTEQKS                    R3 K1 ["comment"] ; [+6]
       13 GETTABLEKS                       R2 R1 K2 ["context"]
       15 GETTABLEKS                       R2 R2 K4 ["hit"]
       17 RETURN                           R2 1
       18 LOADNIL                          R2
       19 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Notes"]
       11 GETTABLEKS                       R2 R2 K7 ["NoteDraft"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Notes"]
       18 GETTABLEKS                       R3 R3 K8 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["Comment"]
       27 GETTABLEKS                       R4 R4 K8 ["Types"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K11 [PROTO_0]
       31 CAPTURE                          VAL R1
       32 RETURN                           R4 1
