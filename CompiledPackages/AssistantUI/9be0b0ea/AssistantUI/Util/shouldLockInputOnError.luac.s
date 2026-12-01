PROTO_0:
        0 JUMPIFEQKS                       R0 K0 ["quota_exceeded"] ; [+5]
        2 JUMPIFEQKS                       R0 K1 ["too_many_request"] ; [+3]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["FFlagAssistantBuildParityRetryAfterTransientError"]
        9 JUMPIFNOT                        R1 ; [+3]
       10 GETUPVAL                         R1 1
       11 CALL                             R1 0 1
       12 JUMPIF                           R1 ; [+2]
       13 LOADB                            R1 1
       14 RETURN                           R1 1
       15 JUMPIFNOTEQKS                    R0 K1 ["too_many_request"] ; [+3]
       17 LOADB                            R1 0
       18 RETURN                           R1 1
       19 GETUPVAL                         R2 2
       20 CALL                             R2 0 1
       21 JUMPIFNOT                        R2 ; [+2]
       22 GETUPVAL                         R2 3
       23 CALL                             R2 0 1
       24 NOT                              R1 R2
       25 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Flags"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Types"]
       16 CALL                             R2 1 1
       17 GETIMPORT                        R3 K5 [require]
       19 GETTABLEKS                       R4 R0 K8 ["FlagUtils"]
       21 GETTABLEKS                       R4 R4 K9 ["getIsAssistantBuildParityUX"]
       23 CALL                             R3 1 1
       24 GETTABLEKS                       R3 R3 K10 ["get"]
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K8 ["FlagUtils"]
       30 GETTABLEKS                       R5 R5 K11 ["getIsCreditMeteringEnabled"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K8 ["FlagUtils"]
       37 GETTABLEKS                       R6 R6 K12 ["getIsCreditMeteringLocalBackend"]
       39 CALL                             R5 1 1
       40 GETTABLEKS                       R5 R5 K10 ["get"]
       42 DUPCLOSURE                       R6 K13 [PROTO_0]
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R5
       47 RETURN                           R6 1
