MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETTABLEKS                       R2 R1 K4 ["object"]
        9 DUPTABLE                         R3 K10 [{"universeId", "artifactKey", "displayName", "description", "adminOptions"}]
       10 GETTABLEKS                       R4 R1 K11 ["constrain"]
       12 GETTABLEKS                       R5 R1 K12 ["Integer"]
       14 DUPTABLE                         R6 K17 [{["maximum"] = 9007199254740991, ["minimum"] = 1}]
       15 CALL                             R4 2 1
       16 SETTABLEKS                       R4 R3 K5 ["universeId"]
       18 GETTABLEKS                       R4 R1 K18 ["String"]
       20 SETTABLEKS                       R4 R3 K6 ["artifactKey"]
       22 GETTABLEKS                       R4 R1 K18 ["String"]
       24 SETTABLEKS                       R4 R3 K7 ["displayName"]
       26 GETTABLEKS                       R4 R1 K18 ["String"]
       28 SETTABLEKS                       R4 R3 K8 ["description"]
       30 GETTABLEKS                       R4 R1 K19 ["dictOf"]
       32 GETTABLEKS                       R5 R1 K18 ["String"]
       34 CALL                             R4 1 1
       35 SETTABLEKS                       R4 R3 K9 ["adminOptions"]
       37 DUPTABLE                         R4 K21 [{"generationId"}]
       38 GETTABLEKS                       R5 R1 K18 ["String"]
       40 SETTABLEKS                       R5 R4 K20 ["generationId"]
       42 CALL                             R2 2 -1
       43 RETURN                           R2 -1
