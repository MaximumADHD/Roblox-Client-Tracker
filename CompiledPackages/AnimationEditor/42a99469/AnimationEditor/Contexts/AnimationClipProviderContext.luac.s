PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetAnimationClipAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_1:
        0 LOADNIL                          R1
        1 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R0 K1 [{"getAnimationClipAsync"}]
        1 GETUPVAL                         R1 0
        2 JUMPIF                           R1 ; [+1]
        3 DUPCLOSURE                       R1 K2 [PROTO_1]
        4 SETTABLEKS                       R1 R0 K0 ["getAnimationClipAsync"]
        6 RETURN                           R0 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["getAnimationClipAsync"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          VAL R1
        7 NEWTABLE                         R4 0 1
        9 MOVE                             R5 R1
       10 SETLIST                          R4 R5 1 [1]
       12 CALL                             R2 2 1
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K2 ["createElement"]
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K3 ["Provider"]
       19 DUPTABLE                         R5 K5 [{"value"}]
       20 SETTABLEKS                       R2 R5 K4 ["value"]
       22 GETTABLEKS                       R6 R0 K6 ["children"]
       24 CALL                             R3 3 -1
       25 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimationClipProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R2 K12 ["createContext"]
       22 DUPTABLE                         R4 K14 [{"getAnimationClipAsync"}]
       23 DUPCLOSURE                       R5 K15 [PROTO_0]
       24 CAPTURE                          VAL R0
       25 SETTABLEKS                       R5 R4 K13 ["getAnimationClipAsync"]
       27 CALL                             R3 1 1
       28 LOADK                            R4 K16 ["AnimationClipProviderContext"]
       29 SETTABLEKS                       R4 R3 K17 ["displayName"]
       31 DUPCLOSURE                       R4 K18 [PROTO_3]
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R3
       34 DUPTABLE                         R5 K21 [{"Context", "MockProvider"}]
       35 SETTABLEKS                       R3 R5 K19 ["Context"]
       37 SETTABLEKS                       R4 R5 K20 ["MockProvider"]
       39 RETURN                           R5 1
