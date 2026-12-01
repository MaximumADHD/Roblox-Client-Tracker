MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K12 [{"abuseVector", "category", "comment", "custom", "submitterId", "targetId", "targetIdStr"}]
       10 GETTABLEKS                       R4 R1 K13 ["String"]
       12 SETTABLEKS                       R4 R3 K5 ["abuseVector"]
       14 GETTABLEKS                       R4 R1 K13 ["String"]
       16 SETTABLEKS                       R4 R3 K6 ["category"]
       18 GETTABLEKS                       R4 R1 K13 ["String"]
       20 SETTABLEKS                       R4 R3 K7 ["comment"]
       22 GETTABLEKS                       R4 R1 K14 ["Dict"]
       24 SETTABLEKS                       R4 R3 K8 ["custom"]
       26 GETTABLEKS                       R4 R1 K15 ["Integer"]
       28 SETTABLEKS                       R4 R3 K9 ["submitterId"]
       30 GETTABLEKS                       R4 R1 K15 ["Integer"]
       32 SETTABLEKS                       R4 R3 K10 ["targetId"]
       34 GETTABLEKS                       R4 R1 K13 ["String"]
       36 SETTABLEKS                       R4 R3 K11 ["targetIdStr"]
       38 DUPTABLE                         R4 K17 [{"targetType"}]
       39 GETTABLEKS                       R5 R1 K13 ["String"]
       41 SETTABLEKS                       R5 R4 K16 ["targetType"]
       43 CALL                             R2 2 -1
       44 RETURN                           R2 -1
