PROTO_0:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+1]
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R2 R1 K0 ["IsEdit"]
        5 CALL                             R2 1 1
        6 JUMPIFNOT                        R2 ; [+2]
        7 LOADK                            R2 K1 ["Edit"]
        8 RETURN                           R2 1
        9 NAMECALL                         R2 R1 K2 ["IsClient"]
       11 CALL                             R2 1 1
       12 JUMPIFNOT                        R2 ; [+2]
       13 LOADK                            R2 K3 ["PlayClient"]
       14 RETURN                           R2 1
       15 NAMECALL                         R2 R1 K4 ["IsServer"]
       17 CALL                             R2 1 1
       18 JUMPIFNOT                        R2 ; [+2]
       19 LOADK                            R2 K5 ["PlayServer"]
       20 RETURN                           R2 1
       21 LOADK                            R2 K6 ["Other"]
       22 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 1 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R1 K5 ["current"]
       13 RETURN                           R1 1
