MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K10 [{"runId", "status", "statusUrl", "workflowName", "workflowVersion"}]
       10 GETTABLEKS                       R4 R1 K11 ["String"]
       12 SETTABLEKS                       R4 R3 K5 ["runId"]
       14 GETTABLEKS                       R4 R1 K11 ["String"]
       16 SETTABLEKS                       R4 R3 K6 ["status"]
       18 GETTABLEKS                       R4 R1 K11 ["String"]
       20 SETTABLEKS                       R4 R3 K7 ["statusUrl"]
       22 GETTABLEKS                       R4 R1 K11 ["String"]
       24 SETTABLEKS                       R4 R3 K8 ["workflowName"]
       26 GETTABLEKS                       R4 R1 K11 ["String"]
       28 SETTABLEKS                       R4 R3 K9 ["workflowVersion"]
       30 CALL                             R2 1 -1
       31 RETURN                           R2 -1
