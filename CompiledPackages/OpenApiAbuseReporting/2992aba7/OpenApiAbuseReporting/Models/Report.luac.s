MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./ModerationDecision"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./TagValueList"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K12 [{"created", "enrichment", "moderationDecisionVerdict", "moderationDecisions", "tags"}]
       18 GETTABLEKS                       R6 R1 K13 ["String"]
       20 SETTABLEKS                       R6 R5 K7 ["created"]
       22 GETTABLEKS                       R6 R1 K14 ["Array"]
       24 SETTABLEKS                       R6 R5 K8 ["enrichment"]
       26 SETTABLEKS                       R2 R5 K9 ["moderationDecisionVerdict"]
       28 GETTABLEKS                       R6 R1 K15 ["arrayOf"]
       30 MOVE                             R7 R2
       31 CALL                             R6 1 1
       32 SETTABLEKS                       R6 R5 K10 ["moderationDecisions"]
       34 GETTABLEKS                       R6 R1 K16 ["dictOf"]
       36 MOVE                             R7 R3
       37 CALL                             R6 1 1
       38 SETTABLEKS                       R6 R5 K11 ["tags"]
       40 DUPTABLE                         R6 K23 [{"reportId", "submitterId", "submitterType", "targetId", "targetType", "version"}]
       41 GETTABLEKS                       R7 R1 K13 ["String"]
       43 SETTABLEKS                       R7 R6 K17 ["reportId"]
       45 GETTABLEKS                       R7 R1 K24 ["Integer"]
       47 SETTABLEKS                       R7 R6 K18 ["submitterId"]
       49 GETTABLEKS                       R7 R1 K13 ["String"]
       51 SETTABLEKS                       R7 R6 K19 ["submitterType"]
       53 GETTABLEKS                       R7 R1 K24 ["Integer"]
       55 SETTABLEKS                       R7 R6 K20 ["targetId"]
       57 GETTABLEKS                       R7 R1 K13 ["String"]
       59 SETTABLEKS                       R7 R6 K21 ["targetType"]
       61 GETTABLEKS                       R7 R1 K13 ["String"]
       63 SETTABLEKS                       R7 R6 K22 ["version"]
       65 CALL                             R4 2 -1
       66 RETURN                           R4 -1
