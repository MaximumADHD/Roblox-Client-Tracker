MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateTripoH31ImageTo3dRequestGeometryQuality"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateTripoH31ImageTo3dRequestTextureQuality"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K18 [{"texture", "faceLimit", "enablePbr", "negativePrompt", "modelSeed", "imageSeed", "textureSeed", "textureQuality", "geometryQuality", "autoSize", "adminOptions"}]
       18 GETTABLEKS                       R6 R1 K19 ["Boolean"]
       20 SETTABLEKS                       R6 R5 K7 ["texture"]
       22 GETTABLEKS                       R6 R1 K20 ["constrain"]
       24 GETTABLEKS                       R7 R1 K21 ["Integer"]
       26 DUPTABLE                         R8 K26 [{["maximum"] = 500000, ["minimum"] = 1000}]
       27 CALL                             R6 2 1
       28 SETTABLEKS                       R6 R5 K8 ["faceLimit"]
       30 GETTABLEKS                       R6 R1 K19 ["Boolean"]
       32 SETTABLEKS                       R6 R5 K9 ["enablePbr"]
       34 GETTABLEKS                       R6 R1 K20 ["constrain"]
       36 GETTABLEKS                       R7 R1 K27 ["String"]
       38 DUPTABLE                         R8 K30 [{["maxLength"] = 1024}]
       39 CALL                             R6 2 1
       40 SETTABLEKS                       R6 R5 K10 ["negativePrompt"]
       42 GETTABLEKS                       R6 R1 K21 ["Integer"]
       44 SETTABLEKS                       R6 R5 K11 ["modelSeed"]
       46 GETTABLEKS                       R6 R1 K21 ["Integer"]
       48 SETTABLEKS                       R6 R5 K12 ["imageSeed"]
       50 GETTABLEKS                       R6 R1 K21 ["Integer"]
       52 SETTABLEKS                       R6 R5 K13 ["textureSeed"]
       54 SETTABLEKS                       R3 R5 K14 ["textureQuality"]
       56 SETTABLEKS                       R2 R5 K15 ["geometryQuality"]
       58 GETTABLEKS                       R6 R1 K19 ["Boolean"]
       60 SETTABLEKS                       R6 R5 K16 ["autoSize"]
       62 GETTABLEKS                       R6 R1 K31 ["dictOf"]
       64 GETTABLEKS                       R7 R1 K27 ["String"]
       66 CALL                             R6 1 1
       67 SETTABLEKS                       R6 R5 K17 ["adminOptions"]
       69 DUPTABLE                         R6 K33 [{"textPrompt"}]
       70 GETTABLEKS                       R7 R1 K20 ["constrain"]
       72 GETTABLEKS                       R8 R1 K27 ["String"]
       74 DUPTABLE                         R9 K36 [{["maxLength"] = 1024, ["minLength"] = 1}]
       75 CALL                             R7 2 1
       76 SETTABLEKS                       R7 R6 K32 ["textPrompt"]
       78 CALL                             R4 2 -1
       79 RETURN                           R4 -1
