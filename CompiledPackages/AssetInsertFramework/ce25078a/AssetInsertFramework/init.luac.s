MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETIMPORT                        R1 K3 [require]
        5 GETTABLEKS                       R2 R0 K4 ["Services"]
        7 CALL                             R1 1 1
        8 GETIMPORT                        R2 K3 [require]
       10 GETTABLEKS                       R3 R0 K5 ["Types"]
       12 CALL                             R2 1 1
       13 GETIMPORT                        R3 K3 [require]
       15 GETTABLEKS                       R4 R0 K6 ["assignSourceAssetId"]
       17 CALL                             R3 1 1
       18 GETIMPORT                        R4 K3 [require]
       20 GETTABLEKS                       R5 R0 K7 ["cameraZoomToExtents"]
       22 CALL                             R4 1 1
       23 GETIMPORT                        R5 K3 [require]
       25 GETTABLEKS                       R6 R0 K8 ["createInsertAssetsPromise"]
       27 CALL                             R5 1 1
       28 GETIMPORT                        R6 K3 [require]
       30 GETTABLEKS                       R7 R0 K9 ["getAssetInstances"]
       32 CALL                             R6 1 1
       33 GETIMPORT                        R7 K3 [require]
       35 GETTABLEKS                       R8 R0 K10 ["grantUniversePermissions"]
       37 CALL                             R7 1 1
       38 GETIMPORT                        R8 K3 [require]
       40 GETTABLEKS                       R9 R0 K11 ["Utils"]
       42 GETTABLEKS                       R9 R9 K12 ["publishInventoryDraftAssetsForInsert"]
       44 CALL                             R8 1 1
       45 GETIMPORT                        R9 K3 [require]
       47 GETTABLEKS                       R10 R0 K11 ["Utils"]
       49 GETTABLEKS                       R10 R10 K13 ["publishUploadResultsForInsert"]
       51 CALL                             R9 1 1
       52 GETIMPORT                        R10 K3 [require]
       54 GETTABLEKS                       R11 R0 K14 ["sanitizeAssetInstance"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K3 [require]
       59 GETTABLEKS                       R12 R0 K15 ["setAssetInstanceParent"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K3 [require]
       64 GETTABLEKS                       R13 R0 K16 ["Flags"]
       66 GETTABLEKS                       R13 R13 K17 ["getFFlagAinSandboxInsertedAssets"]
       68 CALL                             R12 1 1
       69 GETIMPORT                        R13 K3 [require]
       71 GETTABLEKS                       R14 R0 K16 ["Flags"]
       73 GETTABLEKS                       R14 R14 K18 ["getFFlagAmrEnableAnimatedImage"]
       75 CALL                             R13 1 1
       76 GETIMPORT                        R14 K3 [require]
       78 GETTABLEKS                       R15 R0 K16 ["Flags"]
       80 GETTABLEKS                       R15 R15 K19 ["getFFlagAmrEnableTextDocuments"]
       82 CALL                             R14 1 1
       83 GETIMPORT                        R15 K3 [require]
       85 GETTABLEKS                       R16 R0 K16 ["Flags"]
       87 GETTABLEKS                       R16 R16 K20 ["getFFlagAmrPublishDraftAssetsOnInsert"]
       89 CALL                             R15 1 1
       90 DUPTABLE                         R16 K21 [{"Flags", "Types", "Utils", "Services"}]
       91 DUPTABLE                         R17 K22 [{"getFFlagAmrEnableAnimatedImage", "getFFlagAmrEnableTextDocuments", "getFFlagAinSandboxInsertedAssets", "getFFlagAmrPublishDraftAssetsOnInsert"}]
       92 SETTABLEKS                       R13 R17 K18 ["getFFlagAmrEnableAnimatedImage"]
       94 SETTABLEKS                       R14 R17 K19 ["getFFlagAmrEnableTextDocuments"]
       96 SETTABLEKS                       R12 R17 K17 ["getFFlagAinSandboxInsertedAssets"]
       98 SETTABLEKS                       R15 R17 K20 ["getFFlagAmrPublishDraftAssetsOnInsert"]
      100 SETTABLEKS                       R17 R16 K16 ["Flags"]
      102 SETTABLEKS                       R2 R16 K5 ["Types"]
      104 DUPTABLE                         R17 K23 [{"assignSourceAssetId", "cameraZoomToExtents", "createInsertAssetsPromise", "getAssetInstances", "grantUniversePermissions", "sanitizeAssetInstance", "setAssetInstanceParent", "publishInventoryDraftAssetsForInsert", "publishUploadResultsForInsert"}]
      105 SETTABLEKS                       R3 R17 K6 ["assignSourceAssetId"]
      107 SETTABLEKS                       R4 R17 K7 ["cameraZoomToExtents"]
      109 SETTABLEKS                       R5 R17 K8 ["createInsertAssetsPromise"]
      111 SETTABLEKS                       R6 R17 K9 ["getAssetInstances"]
      113 SETTABLEKS                       R7 R17 K10 ["grantUniversePermissions"]
      115 SETTABLEKS                       R10 R17 K14 ["sanitizeAssetInstance"]
      117 SETTABLEKS                       R11 R17 K15 ["setAssetInstanceParent"]
      119 SETTABLEKS                       R8 R17 K12 ["publishInventoryDraftAssetsForInsert"]
      121 SETTABLEKS                       R9 R17 K13 ["publishUploadResultsForInsert"]
      123 SETTABLEKS                       R17 R16 K11 ["Utils"]
      125 SETTABLEKS                       R1 R16 K4 ["Services"]
      127 RETURN                           R16 1
