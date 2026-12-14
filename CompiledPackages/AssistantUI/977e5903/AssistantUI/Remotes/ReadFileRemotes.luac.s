PROTO_0:
        0 DUPTABLE                         R1 K1 [{"openScript"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["invoke"]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K3 ["ReadFile.openScript"]
        6 CALL                             R2 2 1
        7 SETTABLEKS                       R2 R1 K0 ["openScript"]
        9 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["DMNetworking"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Util"]
       18 GETTABLEKS                       R4 R4 K9 ["DataModelType"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R0 K10 ["Types"]
       25 CALL                             R4 1 1
       26 GETTABLEKS                       R5 R2 K11 ["Remote"]
       28 NEWTABLE                         R6 1 0
       30 DUPCLOSURE                       R7 K12 [PROTO_0]
       31 CAPTURE                          VAL R5
       32 SETTABLEKS                       R7 R6 K13 ["new"]
       34 RETURN                           R6 1
