MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./WorkflowProgressUpdate"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./WorkflowStatusResult"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K14 [{"jobId", "status", "startTime", "closeTime", "currentStage", "progressUpdates", "result"}]
       18 GETTABLEKS                       R6 R1 K15 ["constrain"]
       20 GETTABLEKS                       R7 R1 K16 ["String"]
       22 DUPTABLE                         R8 K19 [{["format"] = "uuid"}]
       23 CALL                             R6 2 1
       24 SETTABLEKS                       R6 R5 K7 ["jobId"]
       26 GETTABLEKS                       R6 R1 K16 ["String"]
       28 SETTABLEKS                       R6 R5 K8 ["status"]
       30 GETTABLEKS                       R6 R1 K15 ["constrain"]
       32 GETTABLEKS                       R7 R1 K16 ["String"]
       34 DUPTABLE                         R8 K21 [{["format"] = "date-time"}]
       35 CALL                             R6 2 1
       36 SETTABLEKS                       R6 R5 K9 ["startTime"]
       38 GETTABLEKS                       R6 R1 K15 ["constrain"]
       40 GETTABLEKS                       R7 R1 K16 ["String"]
       42 DUPTABLE                         R8 K21 [{["format"] = "date-time"}]
       43 CALL                             R6 2 1
       44 SETTABLEKS                       R6 R5 K10 ["closeTime"]
       46 GETTABLEKS                       R6 R1 K16 ["String"]
       48 SETTABLEKS                       R6 R5 K11 ["currentStage"]
       50 GETTABLEKS                       R6 R1 K22 ["arrayOf"]
       52 MOVE                             R7 R2
       53 CALL                             R6 1 1
       54 SETTABLEKS                       R6 R5 K12 ["progressUpdates"]
       56 SETTABLEKS                       R3 R5 K13 ["result"]
       58 CALL                             R4 1 -1
       59 RETURN                           R4 -1
