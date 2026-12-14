PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 2
        6 JUMPIFEQ                         R1 R2 ; [+4]
        8 GETTABLEKS                       R2 R0 K1 ["children"]
       10 RETURN                           R2 1
       11 GETUPVAL                         R2 3
       12 CALL                             R2 0 1
       13 DUPTABLE                         R3 K3 [{"canCreateLook"}]
       14 SETTABLEKS                       R2 R3 K2 ["canCreateLook"]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K4 ["createElement"]
       19 GETUPVAL                         R5 1
       20 GETTABLEKS                       R5 R5 K5 ["Provider"]
       22 DUPTABLE                         R6 K7 [{"value"}]
       23 SETTABLEKS                       R3 R6 K6 ["value"]
       25 GETTABLEKS                       R7 R0 K1 ["children"]
       27 CALL                             R4 3 -1
       28 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K8 ["useCanCreateLookAsync"]
       20 CALL                             R2 1 1
       21 DUPTABLE                         R3 K11 [{["canCreateLook"] = False}]
       22 GETTABLEKS                       R4 R1 K12 ["createContext"]
       24 MOVE                             R5 R3
       25 CALL                             R4 1 1
       26 DUPCLOSURE                       R5 K13 [PROTO_0]
       27 CAPTURE                          VAL R1
       28 CAPTURE                          VAL R4
       29 CAPTURE                          VAL R3
       30 CAPTURE                          VAL R2
       31 DUPTABLE                         R6 K16 [{"Context", "Provider"}]
       32 SETTABLEKS                       R4 R6 K14 ["Context"]
       34 SETTABLEKS                       R5 R6 K15 ["Provider"]
       36 RETURN                           R6 1
