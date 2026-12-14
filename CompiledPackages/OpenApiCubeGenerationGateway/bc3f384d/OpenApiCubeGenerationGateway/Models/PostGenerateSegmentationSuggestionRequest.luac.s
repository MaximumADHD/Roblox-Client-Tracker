MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./PostGenerateSegmentationSuggestionRequestMode"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K8 [{"mode", "adminOptions"}]
       14 SETTABLEKS                       R2 R4 K6 ["mode"]
       16 GETTABLEKS                       R5 R1 K9 ["dictOf"]
       18 GETTABLEKS                       R6 R1 K10 ["String"]
       20 CALL                             R5 1 1
       21 SETTABLEKS                       R5 R4 K7 ["adminOptions"]
       23 DUPTABLE                         R5 K12 [{"textPrompt"}]
       24 GETTABLEKS                       R6 R1 K13 ["constrain"]
       26 GETTABLEKS                       R7 R1 K10 ["String"]
       28 DUPTABLE                         R8 K18 [{["maxLength"] = 4096, ["minLength"] = 1}]
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R5 K11 ["textPrompt"]
       32 CALL                             R3 2 -1
       33 RETURN                           R3 -1
