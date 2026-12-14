PROTO_0:
        0 GETTABLEKS                       R4 R0 K1 ["InputFlags"]
        2 ORK                              R3 R4 K0 [0]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K2 ["INPUT_FLAGS"]
        6 GETTABLEKS                       R4 R4 K3 ["Dynamic"]
        8 FASTCALL2                        BIT32_BTEST R3 R4 ; [+3]
       10 GETIMPORT                        R2 K6 [bit32.btest]
       12 CALL                             R2 2 1
       13 NOT                              R1 R2
       14 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Constants"]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
