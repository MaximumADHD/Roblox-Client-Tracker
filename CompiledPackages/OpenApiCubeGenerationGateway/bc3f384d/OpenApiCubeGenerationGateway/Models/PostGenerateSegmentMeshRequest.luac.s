MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K8 [{"parts", "rotateMesh", "adminOptions"}]
       10 GETTABLEKS                       R4 R1 K9 ["constrain"]
       12 GETTABLEKS                       R5 R1 K10 ["arrayOf"]
       14 GETTABLEKS                       R6 R1 K11 ["String"]
       16 CALL                             R5 1 1
       17 DUPTABLE                         R6 K16 [{["maxItems"] = 8, ["minItems"] = 2}]
       18 CALL                             R4 2 1
       19 SETTABLEKS                       R4 R3 K5 ["parts"]
       21 GETTABLEKS                       R4 R1 K17 ["Boolean"]
       23 SETTABLEKS                       R4 R3 K6 ["rotateMesh"]
       25 GETTABLEKS                       R4 R1 K18 ["dictOf"]
       27 GETTABLEKS                       R5 R1 K11 ["String"]
       29 CALL                             R4 1 1
       30 SETTABLEKS                       R4 R3 K7 ["adminOptions"]
       32 DUPTABLE                         R4 K20 [{"assetId"}]
       33 GETTABLEKS                       R5 R1 K9 ["constrain"]
       35 GETTABLEKS                       R6 R1 K21 ["Integer"]
       37 DUPTABLE                         R7 K24 [{["minimum"] = 1}]
       38 CALL                             R5 2 1
       39 SETTABLEKS                       R5 R4 K19 ["assetId"]
       41 CALL                             R2 2 -1
       42 RETURN                           R2 -1
