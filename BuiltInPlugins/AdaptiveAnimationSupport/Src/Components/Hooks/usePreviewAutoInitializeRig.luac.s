PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 0
        6 LOADK                            R2 K0 ["RBX_AutoRun"]
        7 NAMECALL                         R0 R0 K1 ["GetAttribute"]
        9 CALL                             R0 2 1
       10 JUMPIFEQKNIL                     R0 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R0 2
       14 GETTABLEKS                       R0 R0 K2 ["autoAll"]
       16 GETUPVAL                         R1 0
       17 GETUPVAL                         R2 1
       18 LOADB                            R3 1
       19 CALL                             R0 3 0
       20 GETUPVAL                         R0 0
       21 LOADK                            R2 K0 ["RBX_AutoRun"]
       22 LOADB                            R3 1
       23 NAMECALL                         R0 R0 K3 ["SetAttribute"]
       25 CALL                             R0 3 0
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["useEffect"]
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          VAL R2
        6 CAPTURE                          UPVAL U1
        7 NEWTABLE                         R5 0 2
        9 MOVE                             R6 R0
       10 JUMPIFNOT                        R1 ; [+2]
       11 LOADK                            R7 K1 ["y"]
       12 JUMP                             ; [+1]
       13 LOADK                            R7 K2 ["n"]
       14 SETLIST                          R5 R6 2 [1]
       16 CALL                             R3 2 0
       17 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AdaptiveAnimationSupport"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["AdaptiveAnimationTools"]
       20 CALL                             R2 1 1
       21 DUPCLOSURE                       R3 K9 [PROTO_1]
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R2
       24 RETURN                           R3 1
