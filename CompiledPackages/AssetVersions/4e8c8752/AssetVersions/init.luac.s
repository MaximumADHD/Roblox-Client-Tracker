MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Util"]
        7 GETTABLEKS                       R1 R1 K5 ["AssetIdUtils"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K6 ["Components"]
       16 GETTABLEKS                       R2 R2 K7 ["AssetVersionDropdown"]
       18 CALL                             R1 1 1
       19 GETIMPORT                        R2 K1 [require]
       21 GETIMPORT                        R3 K3 [script]
       23 GETTABLEKS                       R3 R3 K8 ["Contexts"]
       25 GETTABLEKS                       R3 R3 K9 ["AssetVersionsContext"]
       27 CALL                             R2 1 1
       28 GETIMPORT                        R3 K1 [require]
       30 GETIMPORT                        R4 K3 [script]
       32 GETTABLEKS                       R4 R4 K10 ["Tests"]
       34 GETTABLEKS                       R4 R4 K11 ["Utils"]
       36 GETTABLEKS                       R4 R4 K12 ["MockAssetVersionsContextProvider"]
       38 CALL                             R3 1 1
       39 GETIMPORT                        R4 K1 [require]
       41 GETIMPORT                        R5 K3 [script]
       43 GETTABLEKS                       R5 R5 K13 ["Types"]
       45 CALL                             R4 1 1
       46 GETIMPORT                        R5 K1 [require]
       48 GETIMPORT                        R6 K3 [script]
       50 GETTABLEKS                       R6 R6 K8 ["Contexts"]
       52 GETTABLEKS                       R6 R6 K9 ["AssetVersionsContext"]
       54 GETTABLEKS                       R6 R6 K14 ["createAssetVersionsStore"]
       56 CALL                             R5 1 1
       57 GETIMPORT                        R6 K1 [require]
       59 GETIMPORT                        R7 K3 [script]
       61 GETTABLEKS                       R7 R7 K8 ["Contexts"]
       63 GETTABLEKS                       R7 R7 K9 ["AssetVersionsContext"]
       65 GETTABLEKS                       R7 R7 K15 ["fetchAssetVersionsPageAsync"]
       67 CALL                             R6 1 1
       68 DUPTABLE                         R7 K16 [{"AssetIdUtils", "AssetVersionDropdown", "AssetVersionsContext", "MockAssetVersionsContextProvider", "createAssetVersionsStore", "fetchAssetVersionsPageAsync"}]
       69 SETTABLEKS                       R0 R7 K5 ["AssetIdUtils"]
       71 SETTABLEKS                       R1 R7 K7 ["AssetVersionDropdown"]
       73 SETTABLEKS                       R2 R7 K9 ["AssetVersionsContext"]
       75 SETTABLEKS                       R3 R7 K12 ["MockAssetVersionsContextProvider"]
       77 SETTABLEKS                       R5 R7 K14 ["createAssetVersionsStore"]
       79 GETTABLEKS                       R8 R6 K15 ["fetchAssetVersionsPageAsync"]
       81 SETTABLEKS                       R8 R7 K15 ["fetchAssetVersionsPageAsync"]
       83 RETURN                           R7 1
