MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Util"]
        7 GETTABLEKS                       R1 R1 K5 ["AssetIdUtils"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K6 ["Contexts"]
       16 GETTABLEKS                       R2 R2 K7 ["AssetVersionsContext"]
       18 CALL                             R1 1 1
       19 GETIMPORT                        R2 K1 [require]
       21 GETIMPORT                        R3 K3 [script]
       23 GETTABLEKS                       R3 R3 K8 ["Tests"]
       25 GETTABLEKS                       R3 R3 K9 ["Utils"]
       27 GETTABLEKS                       R3 R3 K10 ["MockAssetVersionsContextProvider"]
       29 CALL                             R2 1 1
       30 GETIMPORT                        R3 K1 [require]
       32 GETIMPORT                        R4 K3 [script]
       34 GETTABLEKS                       R4 R4 K11 ["Types"]
       36 CALL                             R3 1 1
       37 GETIMPORT                        R4 K1 [require]
       39 GETIMPORT                        R5 K3 [script]
       41 GETTABLEKS                       R5 R5 K6 ["Contexts"]
       43 GETTABLEKS                       R5 R5 K7 ["AssetVersionsContext"]
       45 GETTABLEKS                       R5 R5 K12 ["createAssetVersionsStore"]
       47 CALL                             R4 1 1
       48 GETIMPORT                        R5 K1 [require]
       50 GETIMPORT                        R6 K3 [script]
       52 GETTABLEKS                       R6 R6 K6 ["Contexts"]
       54 GETTABLEKS                       R6 R6 K7 ["AssetVersionsContext"]
       56 GETTABLEKS                       R6 R6 K13 ["fetchAssetVersionsPageAsync"]
       58 CALL                             R5 1 1
       59 DUPTABLE                         R6 K14 [{"AssetIdUtils", "AssetVersionsContext", "MockAssetVersionsContextProvider", "createAssetVersionsStore", "fetchAssetVersionsPageAsync"}]
       60 SETTABLEKS                       R0 R6 K5 ["AssetIdUtils"]
       62 SETTABLEKS                       R1 R6 K7 ["AssetVersionsContext"]
       64 SETTABLEKS                       R2 R6 K10 ["MockAssetVersionsContextProvider"]
       66 SETTABLEKS                       R4 R6 K12 ["createAssetVersionsStore"]
       68 GETTABLEKS                       R7 R5 K13 ["fetchAssetVersionsPageAsync"]
       70 SETTABLEKS                       R7 R6 K13 ["fetchAssetVersionsPageAsync"]
       72 RETURN                           R6 1
