MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateImageRequestAspectRatio"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateImageRequestModel"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["./PostGenerateImageRequestResolution"]
       18 CALL                             R4 1 1
       19 GETTABLEKS                       R5 R1 K7 ["object"]
       21 DUPTABLE                         R6 K16 [{"textPrompt", "model", "aspectRatio", "resolution", "adminOptions", "imageAssetIds", "removeBackground", "seed"}]
       22 GETTABLEKS                       R7 R1 K17 ["constrain"]
       24 GETTABLEKS                       R8 R1 K18 ["String"]
       26 DUPTABLE                         R9 K21 [{["minLength"] = 1}]
       27 CALL                             R7 2 1
       28 SETTABLEKS                       R7 R6 K8 ["textPrompt"]
       30 GETTABLEKS                       R7 R1 K17 ["constrain"]
       32 MOVE                             R8 R3
       33 DUPTABLE                         R9 K21 [{["minLength"] = 1}]
       34 CALL                             R7 2 1
       35 SETTABLEKS                       R7 R6 K9 ["model"]
       37 SETTABLEKS                       R2 R6 K10 ["aspectRatio"]
       39 SETTABLEKS                       R4 R6 K11 ["resolution"]
       41 GETTABLEKS                       R7 R1 K22 ["dictOf"]
       43 GETTABLEKS                       R8 R1 K18 ["String"]
       45 CALL                             R7 1 1
       46 SETTABLEKS                       R7 R6 K12 ["adminOptions"]
       48 GETTABLEKS                       R7 R1 K17 ["constrain"]
       50 GETTABLEKS                       R8 R1 K23 ["arrayOf"]
       52 GETTABLEKS                       R9 R1 K24 ["Integer"]
       54 CALL                             R8 1 1
       55 DUPTABLE                         R9 K27 [{["maxItems"] = 4}]
       56 CALL                             R7 2 1
       57 SETTABLEKS                       R7 R6 K13 ["imageAssetIds"]
       59 GETTABLEKS                       R7 R1 K28 ["Boolean"]
       61 SETTABLEKS                       R7 R6 K14 ["removeBackground"]
       63 GETTABLEKS                       R7 R1 K17 ["constrain"]
       65 GETTABLEKS                       R8 R1 K24 ["Integer"]
       67 DUPTABLE                         R9 K33 [{["maximum"] = 2147483647, ["minimum"] = 0}]
       68 CALL                             R7 2 1
       69 SETTABLEKS                       R7 R6 K15 ["seed"]
       71 CALL                             R5 1 -1
       72 RETURN                           R5 -1
