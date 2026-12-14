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
       13 LOADK                            R4 K5 ["./PostGenerateTripoH31ImageTo3dRequestTextureAlignment"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["./PostGenerateTripoH31ImageTo3dRequestTextureQuality"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["./PostGenerateTripoH31MultiviewTo3dRequestOrientation"]
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R6 R1 K8 ["object"]
       25 DUPTABLE                         R7 K21 [{"adminOptions", "imageAssetIds", "texture", "faceLimit", "enablePbr", "modelSeed", "textureSeed", "textureQuality", "geometryQuality", "textureAlignment", "orientation", "autoSize"}]
       26 GETTABLEKS                       R8 R1 K22 ["dictOf"]
       28 GETTABLEKS                       R9 R1 K23 ["String"]
       30 CALL                             R8 1 1
       31 SETTABLEKS                       R8 R7 K9 ["adminOptions"]
       33 GETTABLEKS                       R8 R1 K24 ["constrain"]
       35 GETTABLEKS                       R9 R1 K25 ["arrayOf"]
       37 GETTABLEKS                       R10 R1 K26 ["Integer"]
       39 CALL                             R9 1 1
       40 DUPTABLE                         R10 K29 [{["maxItems"] = 4}]
       41 CALL                             R8 2 1
       42 SETTABLEKS                       R8 R7 K10 ["imageAssetIds"]
       44 GETTABLEKS                       R8 R1 K30 ["Boolean"]
       46 SETTABLEKS                       R8 R7 K11 ["texture"]
       48 GETTABLEKS                       R8 R1 K24 ["constrain"]
       50 GETTABLEKS                       R9 R1 K26 ["Integer"]
       52 DUPTABLE                         R10 K35 [{["maximum"] = 500000, ["minimum"] = 1000}]
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K12 ["faceLimit"]
       56 GETTABLEKS                       R8 R1 K30 ["Boolean"]
       58 SETTABLEKS                       R8 R7 K13 ["enablePbr"]
       60 GETTABLEKS                       R8 R1 K26 ["Integer"]
       62 SETTABLEKS                       R8 R7 K14 ["modelSeed"]
       64 GETTABLEKS                       R8 R1 K26 ["Integer"]
       66 SETTABLEKS                       R8 R7 K15 ["textureSeed"]
       68 SETTABLEKS                       R4 R7 K16 ["textureQuality"]
       70 SETTABLEKS                       R2 R7 K17 ["geometryQuality"]
       72 SETTABLEKS                       R3 R7 K18 ["textureAlignment"]
       74 SETTABLEKS                       R5 R7 K19 ["orientation"]
       76 GETTABLEKS                       R8 R1 K30 ["Boolean"]
       78 SETTABLEKS                       R8 R7 K20 ["autoSize"]
       80 CALL                             R6 1 -1
       81 RETURN                           R6 -1
