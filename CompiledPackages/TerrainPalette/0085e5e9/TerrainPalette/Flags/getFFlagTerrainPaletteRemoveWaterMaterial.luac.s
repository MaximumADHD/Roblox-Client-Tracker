PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 MOVE                             R1 R0
        6 JUMPIF                           R1 ; [+4]
        7 GETIMPORT                        R1 K1 [workspace]
        9 GETTABLEKS                       R1 R1 K2 ["Terrain"]
       11 LOADB                            R2 0
       12 JUMPIFEQKNIL                     R1 ; [+7]
       14 GETTABLEKS                       R3 R1 K3 ["SmoothVoxelsUpgraded"]
       16 JUMPIFEQKB                       R3 TRUE ; [+2]
       18 LOADB                            R2 0 +1
       19 LOADB                            R2 1
       20 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["RemoveWaterMaterial"]
        9 CALL                             R0 1 1
       10 DUPCLOSURE                       R1 K6 [PROTO_0]
       11 CAPTURE                          VAL R0
       12 RETURN                           R1 1
