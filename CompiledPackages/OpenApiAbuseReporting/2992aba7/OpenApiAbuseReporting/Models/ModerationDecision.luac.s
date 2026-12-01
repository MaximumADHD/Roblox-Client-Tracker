MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./ModerationLabelTarget"]
       10 CALL                             R2 1 1
       11 GETTABLEKS                       R3 R1 K5 ["object"]
       13 DUPTABLE                         R4 K14 [{"abuseReportId", "createdAtTime", "decisionSource", "isFinalDecision", "moderationDecisionId", "moderationLabelTargets", "moderatorIdentifier", "moderatorNote"}]
       14 GETTABLEKS                       R5 R1 K15 ["String"]
       16 SETTABLEKS                       R5 R4 K6 ["abuseReportId"]
       18 GETTABLEKS                       R5 R1 K15 ["String"]
       20 SETTABLEKS                       R5 R4 K7 ["createdAtTime"]
       22 GETTABLEKS                       R5 R1 K15 ["String"]
       24 SETTABLEKS                       R5 R4 K8 ["decisionSource"]
       26 GETTABLEKS                       R5 R1 K16 ["Boolean"]
       28 SETTABLEKS                       R5 R4 K9 ["isFinalDecision"]
       30 GETTABLEKS                       R5 R1 K15 ["String"]
       32 SETTABLEKS                       R5 R4 K10 ["moderationDecisionId"]
       34 GETTABLEKS                       R5 R1 K17 ["arrayOf"]
       36 MOVE                             R6 R2
       37 CALL                             R5 1 1
       38 SETTABLEKS                       R5 R4 K11 ["moderationLabelTargets"]
       40 GETTABLEKS                       R5 R1 K15 ["String"]
       42 SETTABLEKS                       R5 R4 K12 ["moderatorIdentifier"]
       44 GETTABLEKS                       R5 R1 K15 ["String"]
       46 SETTABLEKS                       R5 R4 K13 ["moderatorNote"]
       48 CALL                             R3 1 -1
       49 RETURN                           R3 -1
