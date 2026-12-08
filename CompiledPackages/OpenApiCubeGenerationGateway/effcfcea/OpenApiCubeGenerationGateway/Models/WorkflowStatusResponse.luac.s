MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./WorkflowStatusResult"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K11 [{"jobId", "status", "startTime", "closeTime", "result"}]
       14 GETTABLEKS                       R5 R1 K12 ["constrain"]
       16 GETTABLEKS                       R6 R1 K13 ["String"]
       18 DUPTABLE                         R7 K16 [{["format"] = "uuid"}]
       19 CALL                             R5 2 1
       20 SETTABLEKS                       R5 R4 K6 ["jobId"]
       22 GETTABLEKS                       R5 R1 K13 ["String"]
       24 SETTABLEKS                       R5 R4 K7 ["status"]
       26 GETTABLEKS                       R5 R1 K12 ["constrain"]
       28 GETTABLEKS                       R6 R1 K13 ["String"]
       30 DUPTABLE                         R7 K18 [{["format"] = "date-time"}]
       31 CALL                             R5 2 1
       32 SETTABLEKS                       R5 R4 K8 ["startTime"]
       34 GETTABLEKS                       R5 R1 K12 ["constrain"]
       36 GETTABLEKS                       R6 R1 K13 ["String"]
       38 DUPTABLE                         R7 K18 [{["format"] = "date-time"}]
       39 CALL                             R5 2 1
       40 SETTABLEKS                       R5 R4 K9 ["closeTime"]
       42 SETTABLEKS                       R2 R4 K10 ["result"]
       44 CALL                             R3 1 -1
       45 RETURN                           R3 -1
