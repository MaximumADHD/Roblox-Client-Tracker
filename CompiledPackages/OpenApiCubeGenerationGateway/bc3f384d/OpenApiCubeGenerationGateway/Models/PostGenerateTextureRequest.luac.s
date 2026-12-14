MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateTextureRequestModel"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K17 [{"assetId", "adminOptions", "textPrompt", "model", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewId", "imageIndex", "keepExistingUv", "rotateMesh", "imageAssetId"}]
       14 GETTABLEKS                       R5 R1 K18 ["constrain"]
       16 GETTABLEKS                       R6 R1 K19 ["Integer"]
       18 DUPTABLE                         R7 K22 [{["minimum"] = 1}]
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R4 K6 ["assetId"]
       22 GETTABLEKS                       R5 R1 K23 ["dictOf"]
       24 GETTABLEKS                       R6 R1 K24 ["String"]
       26 CALL                             R5 1 1
       27 SETTABLEKS                       R5 R4 K7 ["adminOptions"]
       29 GETTABLEKS                       R5 R1 K24 ["String"]
       31 SETTABLEKS                       R5 R4 K8 ["textPrompt"]
       33 SETTABLEKS                       R2 R4 K9 ["model"]
       35 GETTABLEKS                       R5 R1 K18 ["constrain"]
       37 GETTABLEKS                       R6 R1 K25 ["arrayOf"]
       39 GETTABLEKS                       R7 R1 K26 ["Number"]
       41 CALL                             R6 1 1
       42 DUPTABLE                         R7 K30 [{["maxItems"] = 16, ["minItems"] = 16}]
       43 CALL                             R5 2 1
       44 SETTABLEKS                       R5 R4 K10 ["cameraExtrinsic"]
       46 GETTABLEKS                       R5 R1 K18 ["constrain"]
       48 GETTABLEKS                       R6 R1 K25 ["arrayOf"]
       50 GETTABLEKS                       R7 R1 K26 ["Number"]
       52 CALL                             R6 1 1
       53 DUPTABLE                         R7 K32 [{["maxItems"] = 9, ["minItems"] = 9}]
       54 CALL                             R5 2 1
       55 SETTABLEKS                       R5 R4 K11 ["cameraIntrinsic"]
       57 GETTABLEKS                       R5 R1 K24 ["String"]
       59 SETTABLEKS                       R5 R4 K12 ["texturePreviewId"]
       61 GETTABLEKS                       R5 R1 K18 ["constrain"]
       63 GETTABLEKS                       R6 R1 K19 ["Integer"]
       65 DUPTABLE                         R7 K36 [{["maximum"] = 2147483647, ["minimum"] = 0}]
       66 CALL                             R5 2 1
       67 SETTABLEKS                       R5 R4 K13 ["imageIndex"]
       69 GETTABLEKS                       R5 R1 K37 ["Boolean"]
       71 SETTABLEKS                       R5 R4 K14 ["keepExistingUv"]
       73 GETTABLEKS                       R5 R1 K37 ["Boolean"]
       75 SETTABLEKS                       R5 R4 K15 ["rotateMesh"]
       77 GETTABLEKS                       R5 R1 K18 ["constrain"]
       79 GETTABLEKS                       R6 R1 K19 ["Integer"]
       81 DUPTABLE                         R7 K22 [{["minimum"] = 1}]
       82 CALL                             R5 2 1
       83 SETTABLEKS                       R5 R4 K16 ["imageAssetId"]
       85 CALL                             R3 1 -1
       86 RETURN                           R3 -1
