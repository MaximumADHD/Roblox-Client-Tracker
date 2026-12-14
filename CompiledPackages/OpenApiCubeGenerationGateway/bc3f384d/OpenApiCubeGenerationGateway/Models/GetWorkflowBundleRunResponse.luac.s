MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K12 [{"runId", "workflowName", "status", "currentStage", "result", "errorMessage", "updateTime"}]
       10 GETTABLEKS                       R4 R1 K13 ["String"]
       12 SETTABLEKS                       R4 R3 K5 ["runId"]
       14 GETTABLEKS                       R4 R1 K13 ["String"]
       16 SETTABLEKS                       R4 R3 K6 ["workflowName"]
       18 GETTABLEKS                       R4 R1 K13 ["String"]
       20 SETTABLEKS                       R4 R3 K7 ["status"]
       22 GETTABLEKS                       R4 R1 K13 ["String"]
       24 SETTABLEKS                       R4 R3 K8 ["currentStage"]
       26 GETTABLEKS                       R4 R1 K14 ["Any"]
       28 SETTABLEKS                       R4 R3 K9 ["result"]
       30 GETTABLEKS                       R4 R1 K13 ["String"]
       32 SETTABLEKS                       R4 R3 K10 ["errorMessage"]
       34 GETTABLEKS                       R4 R1 K15 ["constrain"]
       36 GETTABLEKS                       R5 R1 K13 ["String"]
       38 DUPTABLE                         R6 K18 [{["format"] = "date-time"}]
       39 CALL                             R4 2 1
       40 SETTABLEKS                       R4 R3 K11 ["updateTime"]
       42 DUPTABLE                         R4 K20 [{"startTime"}]
       43 GETTABLEKS                       R5 R1 K15 ["constrain"]
       45 GETTABLEKS                       R6 R1 K13 ["String"]
       47 DUPTABLE                         R7 K18 [{["format"] = "date-time"}]
       48 CALL                             R5 2 1
       49 SETTABLEKS                       R5 R4 K19 ["startTime"]
       51 CALL                             R2 2 -1
       52 RETURN                           R2 -1
