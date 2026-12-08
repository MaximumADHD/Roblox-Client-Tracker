MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TextDocumentAssetEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["TestLoader"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["launch"]
       16 LOADK                            R3 K2 ["TextDocumentAssetEditor"]
       17 GETTABLEKS                       R4 R0 K9 ["Src"]
       19 CALL                             R2 2 0
       20 GETTABLEKS                       R2 R1 K10 ["isCli"]
       22 CALL                             R2 0 1
       23 JUMPIFNOT                        R2 ; [+1]
       24 RETURN                           R0 0
       25 GETIMPORT                        R2 K12 [game]
       27 LOADK                            R4 K13 ["StudioTextDocumentUploadAsset"]
       28 NAMECALL                         R2 R2 K14 ["GetEngineFeature"]
       30 CALL                             R2 2 1
       31 JUMPIFNOT                        R2 ; [+10]
       32 GETIMPORT                        R2 K5 [require]
       34 GETTABLEKS                       R3 R0 K9 ["Src"]
       36 GETTABLEKS                       R3 R3 K15 ["uploadAsset"]
       38 CALL                             R2 1 1
       39 GETIMPORT                        R3 K17 [plugin]
       41 CALL                             R2 1 0
       42 GETIMPORT                        R2 K5 [require]
       44 GETTABLEKS                       R3 R0 K18 ["Bin"]
       46 GETTABLEKS                       R3 R3 K19 ["Common"]
       48 GETTABLEKS                       R3 R3 K20 ["defineLuaFlags"]
       50 CALL                             R2 1 1
       51 GETTABLEKS                       R3 R2 K21 ["getFFlagStudioTextDocumentAssetEditor"]
       53 CALL                             R3 0 1
       54 JUMPIF                           R3 ; [+1]
       55 RETURN                           R0 0
       56 GETIMPORT                        R3 K5 [require]
       58 GETTABLEKS                       R4 R0 K9 ["Src"]
       60 GETTABLEKS                       R4 R4 K22 ["textDocumentEditor"]
       62 CALL                             R3 1 1
       63 GETIMPORT                        R4 K17 [plugin]
       65 GETTABLEKS                       R5 R2 K23 ["getFFlagContentMapTextDocumentSupport"]
       67 CALL                             R5 0 -1
       68 CALL                             R3 -1 0
       69 RETURN                           R0 0
