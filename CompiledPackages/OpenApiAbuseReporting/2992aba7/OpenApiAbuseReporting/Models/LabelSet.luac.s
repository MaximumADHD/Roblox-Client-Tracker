MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./Label"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./Labeler"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 DUPTABLE                         R5 K10 [{"creationTime", "id", "labelerInternalNote"}]
       18 GETTABLEKS                       R6 R1 K11 ["Integer"]
       20 SETTABLEKS                       R6 R5 K7 ["creationTime"]
       22 GETTABLEKS                       R6 R1 K12 ["String"]
       24 SETTABLEKS                       R6 R5 K8 ["id"]
       26 GETTABLEKS                       R6 R1 K12 ["String"]
       28 SETTABLEKS                       R6 R5 K9 ["labelerInternalNote"]
       30 DUPTABLE                         R6 K15 [{"labeler", "labels"}]
       31 SETTABLEKS                       R3 R6 K13 ["labeler"]
       33 GETTABLEKS                       R7 R1 K16 ["arrayOf"]
       35 MOVE                             R8 R2
       36 CALL                             R7 1 1
       37 SETTABLEKS                       R7 R6 K14 ["labels"]
       39 CALL                             R4 2 -1
       40 RETURN                           R4 -1
