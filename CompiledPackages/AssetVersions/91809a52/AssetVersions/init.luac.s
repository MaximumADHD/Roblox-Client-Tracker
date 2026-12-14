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
       43 GETTABLEKS                       R5 R5 K10 ["Tests"]
       45 GETTABLEKS                       R5 R5 K11 ["Utils"]
       47 GETTABLEKS                       R5 R5 K13 ["TestUtils"]
       49 CALL                             R4 1 1
       50 GETIMPORT                        R5 K1 [require]
       52 GETIMPORT                        R6 K3 [script]
       54 GETTABLEKS                       R6 R6 K14 ["Types"]
       56 CALL                             R5 1 1
       57 GETIMPORT                        R6 K1 [require]
       59 GETIMPORT                        R7 K3 [script]
       61 GETTABLEKS                       R7 R7 K8 ["Contexts"]
       63 GETTABLEKS                       R7 R7 K9 ["AssetVersionsContext"]
       65 GETTABLEKS                       R7 R7 K15 ["createAssetVersionsStore"]
       67 CALL                             R6 1 1
       68 GETIMPORT                        R7 K1 [require]
       70 GETIMPORT                        R8 K3 [script]
       72 GETTABLEKS                       R8 R8 K10 ["Tests"]
       74 GETTABLEKS                       R8 R8 K11 ["Utils"]
       76 GETTABLEKS                       R8 R8 K16 ["createMockEndpoint"]
       78 CALL                             R7 1 1
       79 GETIMPORT                        R8 K1 [require]
       81 GETIMPORT                        R9 K3 [script]
       83 GETTABLEKS                       R9 R9 K8 ["Contexts"]
       85 GETTABLEKS                       R9 R9 K9 ["AssetVersionsContext"]
       87 GETTABLEKS                       R9 R9 K17 ["fetchAssetVersionsPageAsync"]
       89 CALL                             R8 1 1
       90 DUPTABLE                         R9 K19 [{"AssetIdUtils", "AssetVersionDropdown", "AssetVersionsContext", "MockAssetVersionsContextProvider", "approvedVersionsUpTo", "createAssetVersionsStore", "createMockEndpoint", "fetchAssetVersionsPageAsync"}]
       91 SETTABLEKS                       R0 R9 K5 ["AssetIdUtils"]
       93 SETTABLEKS                       R1 R9 K7 ["AssetVersionDropdown"]
       95 SETTABLEKS                       R2 R9 K9 ["AssetVersionsContext"]
       97 SETTABLEKS                       R3 R9 K12 ["MockAssetVersionsContextProvider"]
       99 GETTABLEKS                       R10 R4 K18 ["approvedVersionsUpTo"]
      101 SETTABLEKS                       R10 R9 K18 ["approvedVersionsUpTo"]
      103 SETTABLEKS                       R6 R9 K15 ["createAssetVersionsStore"]
      105 SETTABLEKS                       R7 R9 K16 ["createMockEndpoint"]
      107 GETTABLEKS                       R10 R8 K17 ["fetchAssetVersionsPageAsync"]
      109 SETTABLEKS                       R10 R9 K17 ["fetchAssetVersionsPageAsync"]
      111 RETURN                           R9 1
