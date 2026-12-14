MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETIMPORT                        R1 K3 [require]
        5 GETTABLEKS                       R2 R0 K4 ["Parent"]
        7 GETTABLEKS                       R2 R2 K5 ["OpenApi"]
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K3 [require]
       12 GETTABLEKS                       R3 R0 K6 ["Types"]
       14 CALL                             R2 1 1
       15 GETIMPORT                        R3 K3 [require]
       17 GETTABLEKS                       R4 R0 K7 ["createRuntime"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K3 [require]
       22 GETTABLEKS                       R5 R0 K8 ["describeError"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K3 [require]
       27 GETTABLEKS                       R6 R0 K9 ["resolveEnvironmentUrl"]
       29 CALL                             R5 1 1
       30 GETIMPORT                        R6 K3 [require]
       32 GETTABLEKS                       R7 R0 K10 ["sendWithOptions"]
       34 CALL                             R6 1 1
       35 GETIMPORT                        R7 K3 [require]
       37 GETTABLEKS                       R8 R0 K11 ["throwError"]
       39 CALL                             R7 1 1
       40 DUPTABLE                         R8 K13 [{"createRuntime", "describeError", "formFile", "resolveEnvironmentUrl", "sendWithOptions", "throwError"}]
       41 SETTABLEKS                       R3 R8 K7 ["createRuntime"]
       43 SETTABLEKS                       R4 R8 K8 ["describeError"]
       45 GETTABLEKS                       R9 R1 K12 ["formFile"]
       47 SETTABLEKS                       R9 R8 K12 ["formFile"]
       49 SETTABLEKS                       R5 R8 K9 ["resolveEnvironmentUrl"]
       51 SETTABLEKS                       R6 R8 K10 ["sendWithOptions"]
       53 SETTABLEKS                       R7 R8 K11 ["throwError"]
       55 RETURN                           R8 1
