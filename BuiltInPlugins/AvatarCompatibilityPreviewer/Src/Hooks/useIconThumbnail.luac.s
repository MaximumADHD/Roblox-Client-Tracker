PROTO_0:
        0 GETUPVAL                         R0 1
        1 NAMECALL                         R0 R0 K0 ["GetUserId"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 RETURN                           R0 0

PROTO_1:
        0 LOADN                            R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R0
        3 CAPTURE                          UPVAL U0
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R1 K1 [pcall]
        7 CALL                             R1 1 0
        8 CLOSEUPVALS                      R0
        9 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        8 DUPCLOSURE                       R3 K2 [PROTO_1]
        9 CAPTURE                          UPVAL U2
       10 NEWTABLE                         R4 0 0
       12 CALL                             R2 2 1
       13 GETTABLEKS                       R3 R0 K3 ["item"]
       15 GETTABLEKS                       R3 R3 K4 ["source"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K5 ["SOURCE_BUILTIN"]
       20 JUMPIFNOTEQ                      R3 R4 ; [+3]
       22 LOADNIL                          R3
       23 RETURN                           R3 1
       24 GETTABLEKS                       R3 R0 K3 ["item"]
       26 GETTABLEKS                       R3 R3 K4 ["source"]
       28 GETUPVAL                         R4 3
       29 GETTABLEKS                       R4 R4 K6 ["SOURCE_INSTANCE"]
       31 JUMPIFNOTEQ                      R3 R4 ; [+7]
       33 LOADK                            R3 K7 ["rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"]
       34 MOVE                             R5 R2
       35 NAMECALL                         R3 R3 K8 ["format"]
       37 CALL                             R3 2 1
       38 RETURN                           R3 1
       39 GETTABLEKS                       R3 R1 K9 ["getItemData"]
       41 GETTABLEKS                       R4 R0 K3 ["item"]
       43 GETTABLEKS                       R4 R4 K10 ["marketplaceItem"]
       45 CALL                             R3 1 1
       46 JUMPIF                           R3 ; [+2]
       47 LOADNIL                          R4
       48 RETURN                           R4 1
       49 GETTABLEKS                       R4 R3 K11 ["creatorTargetId"]
       51 GETTABLEKS                       R5 R3 K12 ["creatorType"]
       53 JUMPIFNOTEQKS                    R5 K13 ["Group"] ; [+7]
       55 LOADK                            R5 K14 ["rbxthumb://type=GroupIcon&id=%*&w=150&h=150"]
       56 MOVE                             R7 R4
       57 NAMECALL                         R5 R5 K8 ["format"]
       59 CALL                             R5 2 1
       60 RETURN                           R5 1
       61 LOADK                            R5 K7 ["rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"]
       62 MOVE                             R7 R4
       63 NAMECALL                         R5 R5 K8 ["format"]
       65 CALL                             R5 2 1
       66 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AvatarCompatibilityPreviewer"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["Constants"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K15 ["Components"]
       35 GETTABLEKS                       R5 R5 K16 ["MarketplaceCatalogContext"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K12 ["Src"]
       42 GETTABLEKS                       R6 R6 K17 ["Types"]
       44 CALL                             R5 1 1
       45 DUPCLOSURE                       R6 K18 [PROTO_2]
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R3
       50 RETURN                           R6 1
