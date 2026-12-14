PROTO_0:
        0 JUMPIFNOTEQKNIL                  R0 ; [+8]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 LOADK                            R1 K0 ["0%"]
        8 RETURN                           R1 1
        9 LOADK                            R1 K1 ["%*%%"]
       10 MULK                             R4 R0 K2 [100]
       11 FASTCALL1                        MATH_ROUND R4 ; [+2]
       12 GETIMPORT                        R3 K5 [math.round]
       14 CALL                             R3 1 1
       15 NAMECALL                         R1 R1 K6 ["format"]
       17 CALL                             R1 2 1
       18 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 GETTABLEKS                       R2 R2 K7 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 CAPTURE                          VAL R1
       16 RETURN                           R2 1
