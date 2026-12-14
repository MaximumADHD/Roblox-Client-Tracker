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
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["./PostGenerateMeshyV71TextTo3dRequestMode"]
       26 CALL                             R6 1 1
       27 GETTABLEKS                       R7 R1 K9 ["object"]
       29 DUPTABLE                         R8 K22 [{"mode", "targetPolycount", "topology", "symmetryMode", "enablePbr", "poseMode", "seed", "shouldRemesh", "enablePromptExpansion", "texturePrompt", "geometryResolution", "adminOptions"}]
       30 SETTABLEKS                       R6 R8 K10 ["mode"]
       32 GETTABLEKS                       R9 R1 K23 ["constrain"]
       34 GETTABLEKS                       R10 R1 K24 ["Integer"]
       36 DUPTABLE                         R11 K29 [{["maximum"] = 300000, ["minimum"] = 100}]
       37 CALL                             R9 2 1
       38 SETTABLEKS                       R9 R8 K11 ["targetPolycount"]
       40 SETTABLEKS                       R5 R8 K12 ["topology"]
       42 SETTABLEKS                       R4 R8 K13 ["symmetryMode"]
       44 GETTABLEKS                       R9 R1 K30 ["Boolean"]
       46 SETTABLEKS                       R9 R8 K14 ["enablePbr"]
       48 SETTABLEKS                       R3 R8 K15 ["poseMode"]
       50 GETTABLEKS                       R9 R1 K24 ["Integer"]
       52 SETTABLEKS                       R9 R8 K16 ["seed"]
       54 GETTABLEKS                       R9 R1 K30 ["Boolean"]
       56 SETTABLEKS                       R9 R8 K17 ["shouldRemesh"]
       58 GETTABLEKS                       R9 R1 K30 ["Boolean"]
       60 SETTABLEKS                       R9 R8 K18 ["enablePromptExpansion"]
       62 GETTABLEKS                       R9 R1 K23 ["constrain"]
       64 GETTABLEKS                       R10 R1 K31 ["String"]
       66 DUPTABLE                         R11 K34 [{["maxLength"] = 800}]
       67 CALL                             R9 2 1
       68 SETTABLEKS                       R9 R8 K19 ["texturePrompt"]
       70 SETTABLEKS                       R2 R8 K20 ["geometryResolution"]
       72 GETTABLEKS                       R9 R1 K35 ["dictOf"]
       74 GETTABLEKS                       R10 R1 K31 ["String"]
       76 CALL                             R9 1 1
       77 SETTABLEKS                       R9 R8 K21 ["adminOptions"]
       79 DUPTABLE                         R9 K37 [{"textPrompt"}]
       80 GETTABLEKS                       R10 R1 K23 ["constrain"]
       82 GETTABLEKS                       R11 R1 K31 ["String"]
       84 DUPTABLE                         R12 K41 [{["maxLength"] = 600, ["minLength"] = 1}]
       85 CALL                             R10 2 1
       86 SETTABLEKS                       R10 R9 K36 ["textPrompt"]
       88 CALL                             R7 2 -1
       89 RETURN                           R7 -1
