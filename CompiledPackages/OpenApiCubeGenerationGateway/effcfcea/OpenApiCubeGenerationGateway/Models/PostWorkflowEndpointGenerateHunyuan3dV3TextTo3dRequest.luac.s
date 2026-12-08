MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K7 [{"texture", "adminOptions"}]
       10 GETTABLEKS                       R4 R1 K8 ["Boolean"]
       12 SETTABLEKS                       R4 R3 K5 ["texture"]
       14 GETTABLEKS                       R4 R1 K9 ["dictOf"]
       16 GETTABLEKS                       R5 R1 K10 ["String"]
       18 CALL                             R4 1 1
       19 SETTABLEKS                       R4 R3 K6 ["adminOptions"]
       21 DUPTABLE                         R4 K12 [{"prompt"}]
       22 GETTABLEKS                       R5 R1 K13 ["constrain"]
       24 GETTABLEKS                       R6 R1 K10 ["String"]
       26 DUPTABLE                         R7 K18 [{["maxLength"] = 1024, ["minLength"] = 1}]
       27 CALL                             R5 2 1
       28 SETTABLEKS                       R5 R4 K11 ["prompt"]
       30 CALL                             R2 2 -1
       31 RETURN                           R2 -1
