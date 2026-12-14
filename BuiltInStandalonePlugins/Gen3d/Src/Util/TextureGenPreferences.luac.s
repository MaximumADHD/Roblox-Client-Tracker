PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["read"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["fromPlugin"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 -1
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["writeModel"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["fromPlugin"]
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 MOVE                             R4 R1
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["writeAutoSelectView"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["fromPlugin"]
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 MOVE                             R4 R1
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["writeKeepExistingUv"]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["fromPlugin"]
        6 MOVE                             R4 R0
        7 CALL                             R3 1 1
        8 MOVE                             R4 R1
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["model"]
        2 JUMPIFNOTEQKS                    R2 K1 [""] ; [+7]
        4 GETTABLEKS                       R3 R1 K0 ["model"]
        6 JUMPIFEQKNIL                     R3 ; [+3]
        8 GETTABLEKS                       R2 R1 K0 ["model"]
       10 GETTABLEKS                       R3 R0 K2 ["autoSelectView"]
       12 GETTABLEKS                       R4 R1 K2 ["autoSelectView"]
       14 JUMPIFEQKNIL                     R4 ; [+3]
       16 GETTABLEKS                       R3 R1 K2 ["autoSelectView"]
       18 GETTABLEKS                       R4 R0 K3 ["keepExistingUv"]
       20 GETTABLEKS                       R5 R1 K3 ["keepExistingUv"]
       22 JUMPIFEQKNIL                     R5 ; [+8]
       24 GETUPVAL                         R5 0
       25 GETTABLEKS                       R5 R5 K4 ["getFFlagGen3dTextureGenKeepExistingUv"]
       27 CALL                             R5 0 1
       28 JUMPIFNOT                        R5 ; [+2]
       29 GETTABLEKS                       R4 R1 K3 ["keepExistingUv"]
       31 GETTABLEKS                       R5 R0 K0 ["model"]
       33 JUMPIFNOTEQ                      R2 R5 ; [+10]
       35 GETTABLEKS                       R5 R0 K2 ["autoSelectView"]
       37 JUMPIFNOTEQ                      R3 R5 ; [+6]
       39 GETTABLEKS                       R5 R0 K3 ["keepExistingUv"]
       41 JUMPIFNOTEQ                      R4 R5 ; [+2]
       43 RETURN                           R0 1
       44 GETIMPORT                        R5 K7 [table.clone]
       46 MOVE                             R6 R0
       47 CALL                             R5 1 1
       48 SETTABLEKS                       R2 R5 K0 ["model"]
       50 SETTABLEKS                       R3 R5 K2 ["autoSelectView"]
       52 SETTABLEKS                       R4 R5 K3 ["keepExistingUv"]
       54 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R1 K10 ["TextureGenPreferences"]
       23 NEWTABLE                         R4 8 0
       25 DUPCLOSURE                       R5 K11 [PROTO_0]
       26 CAPTURE                          VAL R3
       27 SETTABLEKS                       R5 R4 K12 ["read"]
       29 DUPCLOSURE                       R5 K13 [PROTO_1]
       30 CAPTURE                          VAL R3
       31 SETTABLEKS                       R5 R4 K14 ["writeModel"]
       33 DUPCLOSURE                       R5 K15 [PROTO_2]
       34 CAPTURE                          VAL R3
       35 SETTABLEKS                       R5 R4 K16 ["writeAutoSelectView"]
       37 DUPCLOSURE                       R5 K17 [PROTO_3]
       38 CAPTURE                          VAL R3
       39 SETTABLEKS                       R5 R4 K18 ["writeKeepExistingUv"]
       41 DUPCLOSURE                       R5 K19 [PROTO_4]
       42 CAPTURE                          VAL R1
       43 SETTABLEKS                       R5 R4 K20 ["apply"]
       45 RETURN                           R4 1
