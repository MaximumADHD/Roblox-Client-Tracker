MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateModelRequestSchema"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateModelRequestSuggestedSize"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K17 [{"textPrompt", "schema", "predefinedSchema", "schemaDefinition", "imageS3Url", "imageAssetId", "adminOptions", "suggestedSize", "maxTriangleCount", "shouldGenerateTexture"}]
       18 GETTABLEKS                       R6 R1 K18 ["String"]
       20 SETTABLEKS                       R6 R5 K7 ["textPrompt"]
       22 SETTABLEKS                       R2 R5 K8 ["schema"]
       24 GETTABLEKS                       R6 R1 K18 ["String"]
       26 SETTABLEKS                       R6 R5 K9 ["predefinedSchema"]
       28 GETTABLEKS                       R6 R1 K19 ["constrain"]
       30 GETTABLEKS                       R7 R1 K20 ["arrayOf"]
       32 GETTABLEKS                       R8 R1 K18 ["String"]
       34 CALL                             R7 1 1
       35 DUPTABLE                         R8 K23 [{["maxItems"] = 8}]
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K10 ["schemaDefinition"]
       39 GETTABLEKS                       R6 R1 K18 ["String"]
       41 SETTABLEKS                       R6 R5 K11 ["imageS3Url"]
       43 GETTABLEKS                       R6 R1 K19 ["constrain"]
       45 GETTABLEKS                       R7 R1 K24 ["Integer"]
       47 DUPTABLE                         R8 K27 [{["minimum"] = 1}]
       48 CALL                             R6 2 1
       49 SETTABLEKS                       R6 R5 K12 ["imageAssetId"]
       51 GETTABLEKS                       R6 R1 K28 ["dictOf"]
       53 GETTABLEKS                       R7 R1 K18 ["String"]
       55 CALL                             R6 1 1
       56 SETTABLEKS                       R6 R5 K13 ["adminOptions"]
       58 SETTABLEKS                       R3 R5 K14 ["suggestedSize"]
       60 GETTABLEKS                       R6 R1 K19 ["constrain"]
       62 GETTABLEKS                       R7 R1 K24 ["Integer"]
       64 DUPTABLE                         R8 K31 [{["maximum"] = 20000}]
       65 CALL                             R6 2 1
       66 SETTABLEKS                       R6 R5 K15 ["maxTriangleCount"]
       68 GETTABLEKS                       R6 R1 K32 ["Boolean"]
       70 SETTABLEKS                       R6 R5 K16 ["shouldGenerateTexture"]
       72 CALL                             R4 1 -1
       73 RETURN                           R4 -1
