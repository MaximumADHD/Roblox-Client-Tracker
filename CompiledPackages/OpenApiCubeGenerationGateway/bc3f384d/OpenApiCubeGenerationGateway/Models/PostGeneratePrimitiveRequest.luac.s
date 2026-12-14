MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateModelRequestSuggestedSize"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K13 [{"textPrompt", "adminOptions", "previousJobId", "schemaDefinition", "suggestedSize", "maxPartCount", "imageAssetId"}]
       14 GETTABLEKS                       R5 R1 K14 ["String"]
       16 SETTABLEKS                       R5 R4 K6 ["textPrompt"]
       18 GETTABLEKS                       R5 R1 K15 ["dictOf"]
       20 GETTABLEKS                       R6 R1 K14 ["String"]
       22 CALL                             R5 1 1
       23 SETTABLEKS                       R5 R4 K7 ["adminOptions"]
       25 GETTABLEKS                       R5 R1 K14 ["String"]
       27 SETTABLEKS                       R5 R4 K8 ["previousJobId"]
       29 GETTABLEKS                       R5 R1 K16 ["constrain"]
       31 GETTABLEKS                       R6 R1 K17 ["arrayOf"]
       33 GETTABLEKS                       R7 R1 K14 ["String"]
       35 CALL                             R6 1 1
       36 DUPTABLE                         R7 K20 [{["maxItems"] = 8}]
       37 CALL                             R5 2 1
       38 SETTABLEKS                       R5 R4 K9 ["schemaDefinition"]
       40 SETTABLEKS                       R2 R4 K10 ["suggestedSize"]
       42 GETTABLEKS                       R5 R1 K16 ["constrain"]
       44 GETTABLEKS                       R6 R1 K21 ["Integer"]
       46 DUPTABLE                         R7 K25 [{["maximum"] = 8, ["minimum"] = 1}]
       47 CALL                             R5 2 1
       48 SETTABLEKS                       R5 R4 K11 ["maxPartCount"]
       50 GETTABLEKS                       R5 R1 K16 ["constrain"]
       52 GETTABLEKS                       R6 R1 K21 ["Integer"]
       54 DUPTABLE                         R7 K26 [{["minimum"] = 1}]
       55 CALL                             R5 2 1
       56 SETTABLEKS                       R5 R4 K12 ["imageAssetId"]
       58 CALL                             R3 1 -1
       59 RETURN                           R3 -1
