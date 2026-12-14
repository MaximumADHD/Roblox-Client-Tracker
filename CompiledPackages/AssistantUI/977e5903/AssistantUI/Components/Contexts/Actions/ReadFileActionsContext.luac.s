PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["openScript"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["forTarget"]
        6 MOVE                             R5 R1
        7 CALL                             R4 1 1
        8 MOVE                             R5 R0
        9 NAMECALL                         R2 R2 K2 ["InvokeAsync"]
       11 CALL                             R2 3 0
       12 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R0 K1 [{"openScriptAsync"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 SETTABLEKS                       R1 R0 K0 ["openScriptAsync"]
        6 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useMemo"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 NEWTABLE                         R4 0 1
       10 MOVE                             R5 R1
       11 SETLIST                          R4 R5 1 [1]
       13 CALL                             R2 2 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K0 ["useMemo"]
       17 NEWCLOSURE                       R4 P1
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U3
       20 NEWTABLE                         R5 0 1
       22 MOVE                             R6 R2
       23 SETLIST                          R5 R6 1 [1]
       25 CALL                             R3 2 1
       26 GETUPVAL                         R4 4
       27 GETUPVAL                         R5 5
       28 GETTABLEKS                       R5 R5 K1 ["Provider"]
       30 DUPTABLE                         R6 K3 [{"value"}]
       31 SETTABLEKS                       R3 R6 K2 ["value"]
       33 GETTABLEKS                       R7 R0 K4 ["children"]
       35 CALL                             R4 3 -1
       36 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Util"]
       18 GETTABLEKS                       R4 R4 K9 ["NetworkingIdentity"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R0 K10 ["Remotes"]
       25 GETTABLEKS                       R5 R5 K11 ["ReadFileRemotes"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R0 K12 ["Hooks"]
       32 GETTABLEKS                       R6 R6 K13 ["useNetworking"]
       34 CALL                             R5 1 1
       35 GETTABLEKS                       R6 R2 K14 ["createElement"]
       37 GETTABLEKS                       R7 R2 K15 ["createContext"]
       39 LOADNIL                          R8
       40 CALL                             R7 1 1
       41 DUPCLOSURE                       R8 K16 [PROTO_3]
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R4
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R6
       47 CAPTURE                          VAL R7
       48 DUPTABLE                         R9 K19 [{"Context", "Provider"}]
       49 SETTABLEKS                       R7 R9 K17 ["Context"]
       51 SETTABLEKS                       R8 R9 K18 ["Provider"]
       53 RETURN                           R9 1
