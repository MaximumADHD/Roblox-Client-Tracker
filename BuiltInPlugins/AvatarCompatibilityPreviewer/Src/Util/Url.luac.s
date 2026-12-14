PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["BaseUrl"]
        3 LENGTH                           R3 R0
        4 NAMECALL                         R1 R0 K1 ["sub"]
        6 CALL                             R1 2 1
        7 JUMPIFEQKS                       R1 K2 ["/"] ; [+4]
        9 MOVE                             R1 R0
       10 LOADK                            R2 K2 ["/"]
       11 CONCAT                           R0 R1 R2
       12 LOADK                            R3 K3 ["://"]
       13 NAMECALL                         R1 R0 K4 ["find"]
       15 CALL                             R1 2 2
       16 JUMPIFNOTEQKNIL                  R2 ; [+5]
       18 LOADK                            R3 K5 [""]
       19 LOADK                            R4 K5 [""]
       20 LOADK                            R5 K5 [""]
       21 RETURN                           R3 3
       22 LOADK                            R5 K6 ["%."]
       23 ADDK                             R6 R2 K7 [1]
       24 NAMECALL                         R3 R0 K4 ["find"]
       26 CALL                             R3 3 2
       27 JUMPIFEQKNIL                     R3 ; [+3]
       29 JUMPIFNOTEQKNIL                  R4 ; [+5]
       31 LOADK                            R5 K5 [""]
       32 LOADK                            R6 K5 [""]
       33 LOADK                            R7 K5 [""]
       34 RETURN                           R5 3
       35 ADDK                             R7 R2 K7 [1]
       36 SUBK                             R8 R3 K7 [1]
       37 NAMECALL                         R5 R0 K1 ["sub"]
       39 CALL                             R5 3 1
       40 ADDK                             R8 R4 K7 [1]
       41 NAMECALL                         R6 R0 K1 ["sub"]
       43 CALL                             R6 2 1
       44 MOVE                             R7 R0
       45 MOVE                             R8 R5
       46 MOVE                             R9 R6
       47 RETURN                           R7 3

PROTO_1:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["creator-home-api/v1/groups?surface=StudioAssetCreation"]
        2 CONCAT                           R0 R1 R2
        3 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["look-api/v1/looks/preview"]
        2 CONCAT                           R0 R1 R2
        3 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["look-api/v1/looks/create"]
        2 CONCAT                           R0 R1 R2
        3 RETURN                           R0 1

PROTO_7:
        0 GETIMPORT                        R0 K2 [string.format]
        2 LOADK                            R1 K3 ["https://create.%s/dashboard"]
        3 GETUPVAL                         R2 0
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETIMPORT                        R2 K2 [string.format]
        2 LOADK                            R3 K3 ["https://create.%s/dashboard"]
        3 GETUPVAL                         R4 0
        4 CALL                             R2 2 1
        5 LOADK                            R3 K4 ["/creations/look/%s/configure"]
        6 MOVE                             R5 R0
        7 NAMECALL                         R3 R3 K1 ["format"]
        9 CALL                             R3 2 1
       10 CONCAT                           R1 R2 R3
       11 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["look-api/v1/me/features"]
        2 CONCAT                           R0 R1 R2
        3 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ContentProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 8 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 CAPTURE                          VAL R0
       11 MOVE                             R3 R2
       12 CALL                             R3 0 3
       13 GETIMPORT                        R6 K7 [string.format]
       15 LOADK                            R7 K8 ["https://catalog.%s"]
       16 MOVE                             R8 R5
       17 CALL                             R6 2 1
       18 DUPCLOSURE                       R7 K9 [PROTO_1]
       19 CAPTURE                          VAL R6
       20 SETTABLEKS                       R7 R1 K10 ["baseCatalogUrl"]
       22 DUPCLOSURE                       R7 K11 [PROTO_2]
       23 CAPTURE                          VAL R5
       24 SETTABLEKS                       R7 R1 K12 ["baseDomain"]
       26 GETIMPORT                        R7 K7 [string.format]
       28 LOADK                            R8 K13 ["https://apis.%s"]
       29 MOVE                             R9 R5
       30 CALL                             R7 2 1
       31 DUPCLOSURE                       R8 K14 [PROTO_3]
       32 CAPTURE                          VAL R7
       33 SETTABLEKS                       R8 R1 K15 ["baseApisUrl"]
       35 DUPCLOSURE                       R8 K16 [PROTO_4]
       36 CAPTURE                          VAL R7
       37 SETTABLEKS                       R8 R1 K17 ["manageableGroupsUrl"]
       39 DUPCLOSURE                       R8 K18 [PROTO_5]
       40 CAPTURE                          VAL R7
       41 SETTABLEKS                       R8 R1 K19 ["lookPreviewUrl"]
       43 DUPCLOSURE                       R8 K20 [PROTO_6]
       44 CAPTURE                          VAL R7
       45 SETTABLEKS                       R8 R1 K21 ["lookCreateUrl"]
       47 DUPCLOSURE                       R8 K22 [PROTO_7]
       48 CAPTURE                          VAL R5
       49 DUPCLOSURE                       R9 K23 [PROTO_8]
       50 CAPTURE                          VAL R5
       51 SETTABLEKS                       R9 R1 K24 ["creatorHubLookConfigureUrl"]
       53 DUPCLOSURE                       R9 K25 [PROTO_9]
       54 CAPTURE                          VAL R7
       55 SETTABLEKS                       R9 R1 K26 ["getFeatureAccessUrl"]
       57 RETURN                           R1 1
