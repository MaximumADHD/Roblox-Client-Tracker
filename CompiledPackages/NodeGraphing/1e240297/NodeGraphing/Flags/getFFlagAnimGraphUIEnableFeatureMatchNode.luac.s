PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 GETUPVAL                         R2 0
        3 NAMECALL                         R0 R0 K2 ["GetFastFlag"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 MOVE                             R3 R1
        7 JUMPIFNOT                        R3 ; [+4]
        8 JUMPIFEQKB                       R2 TRUE ; [+2]
       10 LOADB                            R3 0 +1
       11 LOADB                            R3 1
       12 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+10]
        3 GETIMPORT                        R0 K1 [game]
        5 LOADK                            R2 K2 ["AnimGraphUIEnableFeatureMatchNode"]
        6 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        8 CALL                             R0 2 1
        9 JUMPIFNOT                        R0 ; [+3]
       10 GETUPVAL                         R0 1
       11 JUMPIFNOT                        R0 ; [+1]
       12 GETUPVAL                         R0 2
       13 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["NodeGraphing"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 GETTABLEKS                       R2 R2 K7 ["getFFlagAnimGraphUIEnableValueNodes"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K9 [game]
       16 LOADK                            R4 K10 ["AnimGraphUIEnableFeatureMatchNode"]
       17 LOADB                            R5 0
       18 NAMECALL                         R2 R2 K11 ["DefineFastFlag"]
       20 CALL                             R2 3 0
       21 DUPCLOSURE                       R2 K12 [PROTO_1]
       22 GETIMPORT                        R4 K9 [game]
       24 LOADK                            R6 K13 ["AnimGraphFeatureMatch"]
       25 NAMECALL                         R4 R4 K14 ["GetEngineFeature"]
       27 CALL                             R4 2 1
       28 JUMPIFEQKB                       R4 TRUE ; [+2]
       30 LOADB                            R3 0 +1
       31 LOADB                            R3 1
       32 LOADK                            R7 K15 ["FeatureMatchingEnabled"]
       33 NEWCLOSURE                       R6 P1
       34 CAPTURE                          VAL R7
       35 FASTPCALL                        pcall 1 ; [+2]
       36 GETIMPORT                        R5 K17 [pcall]
       38 CALL                             R5 1 2
       39 MOVE                             R4 R5
       40 JUMPIFNOT                        R4 ; [+4]
       41 JUMPIFEQKB                       R6 TRUE ; [+2]
       43 LOADB                            R4 0 +1
       44 LOADB                            R4 1
       45 DUPCLOSURE                       R5 K18 [PROTO_2]
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R4
       49 RETURN                           R5 1
