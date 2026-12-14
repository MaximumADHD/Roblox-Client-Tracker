PROTO_0:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["GetEngineFeature"]
        4 GETIMPORT                        R2 K1 [game]
        6 LOADK                            R3 K3 ["AvatarSettingsSettlesSameUniverseSaveAs"]
        7 FASTPCALL                        pcall 3 ; [+2]
        8 GETIMPORT                        R0 K5 [pcall]
       10 CALL                             R0 3 2
       11 MOVE                             R2 R0
       12 JUMPIFNOT                        R2 ; [+4]
       13 JUMPIFEQKB                       R1 TRUE ; [+2]
       15 LOADB                            R2 0 +1
       16 LOADB                            R2 1
       17 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
