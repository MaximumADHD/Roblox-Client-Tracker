PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+3]
        5 GETUPVAL                         R1 2
        6 CALL                             R1 0 1
        7 JUMPIFNOT                        R1 ; [+7]
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R1 R1 K0 ["AssistantMode"]
       11 GETTABLEKS                       R1 R1 K1 ["Agent"]
       13 GETUPVAL                         R2 4
       14 RETURN                           R1 2
       15 GETTABLEKS                       R1 R0 K2 ["assistantMode"]
       17 GETTABLEKS                       R1 R1 K3 ["value"]
       19 GETTABLEKS                       R2 R0 K2 ["assistantMode"]
       21 GETTABLEKS                       R2 R2 K4 ["set"]
       23 RETURN                           R1 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["FlagUtils"]
       16 GETTABLEKS                       R3 R3 K8 ["getIsAssistantBuildParityUX"]
       18 CALL                             R2 1 1
       19 GETTABLEKS                       R2 R2 K9 ["get"]
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K7 ["FlagUtils"]
       25 GETTABLEKS                       R4 R4 K10 ["getIsAssistantUseRemoteService"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K9 ["get"]
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K11 ["Hooks"]
       34 GETTABLEKS                       R5 R5 K12 ["usePersistedSettings"]
       36 CALL                             R4 1 1
       37 DUPCLOSURE                       R5 K13 [PROTO_0]
       38 DUPCLOSURE                       R6 K14 [PROTO_1]
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R5
       44 RETURN                           R6 1
