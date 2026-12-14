PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["FTFUtil"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Plugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestorWhichIsA"]
        6 CALL                             R0 2 1
        7 LOADK                            R4 K2 ["Plugin"]
        8 NAMECALL                         R2 R0 K4 ["IsA"]
       10 CALL                             R2 2 1
       11 FASTCALL2K                       ASSERT R2 K5 ; [+4]
       13 LOADK                            R3 K5 ["isFtf must be required from within a Plugin"]
       14 GETIMPORT                        R1 K7 [assert]
       16 CALL                             R1 2 0
       17 DUPCLOSURE                       R2 K8 [PROTO_0]
       18 CAPTURE                          VAL R0
       19 FASTPCALL                        pcall 1 ; [+2]
       20 GETIMPORT                        R1 K10 [pcall]
       22 CALL                             R1 1 2
       23 DUPCLOSURE                       R3 K11 [PROTO_1]
       24 CAPTURE                          VAL R1
       25 RETURN                           R3 1
