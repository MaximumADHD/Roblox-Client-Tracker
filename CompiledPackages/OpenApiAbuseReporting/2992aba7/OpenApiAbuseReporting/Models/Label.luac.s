MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["./OneOfLabel"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["./TagValueList"]
       14 CALL                             R3 1 1
       15 GETTABLEKS                       R4 R1 K6 ["object"]
       17 NEWTABLE                         R5 0 0
       19 DUPTABLE                         R6 K10 [{"evidenceTagKey", "evidenceTagValues", "oneOfLabel"}]
       20 GETTABLEKS                       R7 R1 K11 ["String"]
       22 SETTABLEKS                       R7 R6 K7 ["evidenceTagKey"]
       24 SETTABLEKS                       R3 R6 K8 ["evidenceTagValues"]
       26 SETTABLEKS                       R2 R6 K9 ["oneOfLabel"]
       28 CALL                             R4 2 -1
       29 RETURN                           R4 -1
