MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K7 [{"jobId", "assetId"}]
       10 GETTABLEKS                       R4 R1 K8 ["constrain"]
       12 GETTABLEKS                       R5 R1 K9 ["String"]
       14 DUPTABLE                         R6 K12 [{["format"] = "uuid"}]
       15 CALL                             R4 2 1
       16 SETTABLEKS                       R4 R3 K5 ["jobId"]
       18 GETTABLEKS                       R4 R1 K13 ["Integer"]
       20 SETTABLEKS                       R4 R3 K6 ["assetId"]
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1
