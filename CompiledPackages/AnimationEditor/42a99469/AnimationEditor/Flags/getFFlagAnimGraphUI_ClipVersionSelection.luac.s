PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["AnimGraphUI_ClipVersionSelection2"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+5]
        7 GETUPVAL                         R0 0
        8 CALL                             R0 0 1
        9 JUMPIFNOT                        R0 ; [+2]
       10 GETUPVAL                         R0 1
       11 CALL                             R0 0 1
       12 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["getEngineFeatureClipVersionSelection"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["getFFlagEnableAssetVersionsInternalLibrary"]
       18 CALL                             R1 1 1
       19 GETIMPORT                        R2 K8 [game]
       21 LOADK                            R4 K9 ["AnimGraphUI_ClipVersionSelection2"]
       22 LOADB                            R5 0
       23 NAMECALL                         R2 R2 K10 ["DefineFastFlag"]
       25 CALL                             R2 3 0
       26 DUPCLOSURE                       R2 K11 [PROTO_0]
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R0
       29 RETURN                           R2 1
