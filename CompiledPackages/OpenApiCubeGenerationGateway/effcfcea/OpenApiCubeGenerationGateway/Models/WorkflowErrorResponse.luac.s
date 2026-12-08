MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K8 [{"jobId", "message", "details"}]
       10 GETTABLEKS                       R4 R1 K9 ["constrain"]
       12 GETTABLEKS                       R5 R1 K10 ["String"]
       14 DUPTABLE                         R6 K13 [{["format"] = "uuid"}]
       15 CALL                             R4 2 1
       16 SETTABLEKS                       R4 R3 K5 ["jobId"]
       18 GETTABLEKS                       R4 R1 K10 ["String"]
       20 SETTABLEKS                       R4 R3 K6 ["message"]
       22 GETTABLEKS                       R4 R1 K10 ["String"]
       24 SETTABLEKS                       R4 R3 K7 ["details"]
       26 CALL                             R2 1 -1
       27 RETURN                           R2 -1
