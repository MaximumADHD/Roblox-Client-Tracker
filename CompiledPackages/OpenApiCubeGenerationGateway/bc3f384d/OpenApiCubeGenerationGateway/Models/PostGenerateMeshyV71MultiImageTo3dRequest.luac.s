MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateMeshyV71ImageTo3dRequestPoseMode"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateMeshyV71ImageTo3dRequestSymmetryMode"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["./PostGenerateMeshyV71ImageTo3dRequestTopology"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["./PostGenerateMeshyV71MultiImageTo3dRequestGeometryResolution"]
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R6 R1 K8 ["object"]
       25 DUPTABLE                         R7 K20 [{"adminOptions", "imageAssetIds", "texture", "targetPolycount", "topology", "symmetryMode", "enablePbr", "poseMode", "shouldRemesh", "texturePrompt", "geometryResolution"}]
       26 GETTABLEKS                       R8 R1 K21 ["dictOf"]
       28 GETTABLEKS                       R9 R1 K22 ["String"]
       30 CALL                             R8 1 1
       31 SETTABLEKS                       R8 R7 K9 ["adminOptions"]
       33 GETTABLEKS                       R8 R1 K23 ["constrain"]
       35 GETTABLEKS                       R9 R1 K24 ["arrayOf"]
       37 GETTABLEKS                       R10 R1 K25 ["Integer"]
       39 CALL                             R9 1 1
       40 DUPTABLE                         R10 K28 [{["maxItems"] = 4}]
       41 CALL                             R8 2 1
       42 SETTABLEKS                       R8 R7 K10 ["imageAssetIds"]
       44 GETTABLEKS                       R8 R1 K29 ["Boolean"]
       46 SETTABLEKS                       R8 R7 K11 ["texture"]
       48 GETTABLEKS                       R8 R1 K23 ["constrain"]
       50 GETTABLEKS                       R9 R1 K25 ["Integer"]
       52 DUPTABLE                         R10 K34 [{["maximum"] = 300000, ["minimum"] = 100}]
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K12 ["targetPolycount"]
       56 SETTABLEKS                       R4 R7 K13 ["topology"]
       58 SETTABLEKS                       R3 R7 K14 ["symmetryMode"]
       60 GETTABLEKS                       R8 R1 K29 ["Boolean"]
       62 SETTABLEKS                       R8 R7 K15 ["enablePbr"]
       64 SETTABLEKS                       R2 R7 K16 ["poseMode"]
       66 GETTABLEKS                       R8 R1 K29 ["Boolean"]
       68 SETTABLEKS                       R8 R7 K17 ["shouldRemesh"]
       70 GETTABLEKS                       R8 R1 K23 ["constrain"]
       72 GETTABLEKS                       R9 R1 K22 ["String"]
       74 DUPTABLE                         R10 K37 [{["maxLength"] = 800}]
       75 CALL                             R8 2 1
       76 SETTABLEKS                       R8 R7 K18 ["texturePrompt"]
       78 SETTABLEKS                       R5 R7 K19 ["geometryResolution"]
       80 CALL                             R6 1 -1
       81 RETURN                           R6 -1
