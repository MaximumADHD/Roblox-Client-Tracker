PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["EnableAnimationPlayer"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 1
        6 JUMPIFNOT                        R0 ; [+10]
        7 GETUPVAL                         R0 0
        8 LOADK                            R1 K4 ["AnimatedImageImporter"]
        9 CALL                             R0 1 1
       10 JUMPIFNOT                        R0 ; [+6]
       11 GETIMPORT                        R0 K1 [game]
       13 LOADK                            R2 K5 ["AssetImportServicePickAnimatedImageFileWithPrompt"]
       14 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
       16 CALL                             R0 2 1
       17 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 LOADB                            R3 0
        5 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        7 CALL                             R0 3 0
        8 GETIMPORT                        R0 K5 [script]
       10 LOADK                            R2 K6 ["AssetManager"]
       11 NAMECALL                         R0 R0 K7 ["FindFirstAncestor"]
       13 CALL                             R0 2 1
       14 GETIMPORT                        R1 K9 [require]
       16 GETTABLEKS                       R2 R0 K10 ["Bin"]
       18 GETTABLEKS                       R2 R2 K11 ["Common"]
       20 GETTABLEKS                       R2 R2 K12 ["safeGetFastFlag"]
       22 CALL                             R1 1 1
       23 DUPCLOSURE                       R2 K13 [PROTO_0]
       24 CAPTURE                          VAL R1
       25 RETURN                           R2 1
