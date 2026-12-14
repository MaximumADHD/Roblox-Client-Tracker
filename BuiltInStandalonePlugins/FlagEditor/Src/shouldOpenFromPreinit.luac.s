PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 NAMECALL                         R1 R0 K0 ["GetPreinitPayload"]
        7 CALL                             R1 1 1
        8 FASTCALL1                        TYPE R1 ; [+3]
        9 MOVE                             R3 R1
       10 GETIMPORT                        R2 K2 [type]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K3 ["table"] ; [+3]
       15 LOADB                            R2 0
       16 RETURN                           R2 1
       17 GETTABLEKS                       R3 R1 K4 ["openFlagEditor"]
       19 JUMPIFEQKB                       R3 TRUE ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["Flags"]
        9 GETTABLEKS                       R1 R1 K6 ["getEngineFeatureStudioPreinitPayloadHandoff"]
       11 CALL                             R0 1 1
       12 DUPCLOSURE                       R1 K7 [PROTO_0]
       13 CAPTURE                          VAL R0
       14 RETURN                           R1 1
