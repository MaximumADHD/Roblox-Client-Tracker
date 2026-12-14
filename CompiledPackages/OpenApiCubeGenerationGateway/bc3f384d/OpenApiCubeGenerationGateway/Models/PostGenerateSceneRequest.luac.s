MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateModelRequestSuggestedSize"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./PostGenerateSceneRequestSceneSize"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K13 [{"textPrompts", "adminOptions", "sceneSize", "originWorldCoordinate", "useMeshGen", "imageAssetIds"}]
       18 GETTABLEKS                       R6 R1 K14 ["arrayOf"]
       20 GETTABLEKS                       R7 R1 K15 ["String"]
       22 CALL                             R6 1 1
       23 SETTABLEKS                       R6 R5 K7 ["textPrompts"]
       25 GETTABLEKS                       R6 R1 K16 ["dictOf"]
       27 GETTABLEKS                       R7 R1 K15 ["String"]
       29 CALL                             R6 1 1
       30 SETTABLEKS                       R6 R5 K8 ["adminOptions"]
       32 SETTABLEKS                       R3 R5 K9 ["sceneSize"]
       34 SETTABLEKS                       R2 R5 K10 ["originWorldCoordinate"]
       36 GETTABLEKS                       R6 R1 K17 ["Boolean"]
       38 SETTABLEKS                       R6 R5 K11 ["useMeshGen"]
       40 GETTABLEKS                       R6 R1 K18 ["constrain"]
       42 GETTABLEKS                       R7 R1 K14 ["arrayOf"]
       44 GETTABLEKS                       R8 R1 K19 ["Integer"]
       46 CALL                             R7 1 1
       47 DUPTABLE                         R8 K22 [{["maxItems"] = 4}]
       48 CALL                             R6 2 1
       49 SETTABLEKS                       R6 R5 K12 ["imageAssetIds"]
       51 CALL                             R4 1 -1
       52 RETURN                           R4 -1
