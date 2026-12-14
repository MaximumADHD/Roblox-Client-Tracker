MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateMeshyV71ImageTo3dRequestGeometryResolution"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateMeshyV71ImageTo3dRequestPoseMode"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["./PostGenerateMeshyV71ImageTo3dRequestSymmetryMode"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["./PostGenerateMeshyV71ImageTo3dRequestTopology"]
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R6 R1 K8 ["object"]
       25 DUPTABLE                         R7 K20 [{"adminOptions", "imageAssetId", "texture", "targetPolycount", "topology", "symmetryMode", "enablePbr", "poseMode", "shouldRemesh", "texturePrompt", "geometryResolution"}]
       26 GETTABLEKS                       R8 R1 K21 ["dictOf"]
       28 GETTABLEKS                       R9 R1 K22 ["String"]
       30 CALL                             R8 1 1
       31 SETTABLEKS                       R8 R7 K9 ["adminOptions"]
       33 GETTABLEKS                       R8 R1 K23 ["constrain"]
       35 GETTABLEKS                       R9 R1 K24 ["Integer"]
       37 DUPTABLE                         R10 K27 [{["minimum"] = 1}]
       38 CALL                             R8 2 1
       39 SETTABLEKS                       R8 R7 K10 ["imageAssetId"]
       41 GETTABLEKS                       R8 R1 K28 ["Boolean"]
       43 SETTABLEKS                       R8 R7 K11 ["texture"]
       45 GETTABLEKS                       R8 R1 K23 ["constrain"]
       47 GETTABLEKS                       R9 R1 K24 ["Integer"]
       49 DUPTABLE                         R10 K32 [{["maximum"] = 300000, ["minimum"] = 100}]
       50 CALL                             R8 2 1
       51 SETTABLEKS                       R8 R7 K12 ["targetPolycount"]
       53 SETTABLEKS                       R5 R7 K13 ["topology"]
       55 SETTABLEKS                       R4 R7 K14 ["symmetryMode"]
       57 GETTABLEKS                       R8 R1 K28 ["Boolean"]
       59 SETTABLEKS                       R8 R7 K15 ["enablePbr"]
       61 SETTABLEKS                       R3 R7 K16 ["poseMode"]
       63 GETTABLEKS                       R8 R1 K28 ["Boolean"]
       65 SETTABLEKS                       R8 R7 K17 ["shouldRemesh"]
       67 GETTABLEKS                       R8 R1 K23 ["constrain"]
       69 GETTABLEKS                       R9 R1 K22 ["String"]
       71 DUPTABLE                         R10 K35 [{["maxLength"] = 800}]
       72 CALL                             R8 2 1
       73 SETTABLEKS                       R8 R7 K18 ["texturePrompt"]
       75 SETTABLEKS                       R2 R7 K19 ["geometryResolution"]
       77 CALL                             R6 1 -1
       78 RETURN                           R6 -1
