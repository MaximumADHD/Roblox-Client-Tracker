PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R2 R0 K1 ["item"]
        7 GETTABLEKS                       R2 R2 K2 ["source"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["SOURCE_INSTANCE"]
       12 JUMPIFNOTEQ                      R2 R3 ; [+3]
       14 LOADNIL                          R2
       15 RETURN                           R2 1
       16 GETTABLEKS                       R2 R0 K1 ["item"]
       18 GETTABLEKS                       R2 R2 K2 ["source"]
       20 GETUPVAL                         R3 2
       21 GETTABLEKS                       R3 R3 K4 ["SOURCE_BUILTIN"]
       23 JUMPIFNOTEQ                      R2 R3 ; [+3]
       25 LOADNIL                          R2
       26 RETURN                           R2 1
       27 GETTABLEKS                       R2 R1 K5 ["getItemData"]
       29 GETTABLEKS                       R3 R0 K1 ["item"]
       31 GETTABLEKS                       R3 R3 K6 ["marketplaceItem"]
       33 CALL                             R2 1 1
       34 JUMPIF                           R2 ; [+2]
       35 LOADNIL                          R3
       36 RETURN                           R3 1
       37 GETTABLEKS                       R3 R2 K7 ["hasVerifiedBadge"]
       39 JUMPIFNOT                        R3 ; [+8]
       40 LOADK                            R3 K8 ["%* %*"]
       41 GETTABLEKS                       R5 R2 K9 ["creatorName"]
       43 GETUPVAL                         R6 3
       44 NAMECALL                         R3 R3 K10 ["format"]
       46 CALL                             R3 3 1
       47 RETURN                           R3 1
       48 GETTABLEKS                       R3 R2 K9 ["creatorName"]
       50 RETURN                           R3 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["Constants"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Components"]
       29 GETTABLEKS                       R4 R4 K12 ["MarketplaceCatalogContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K13 ["Types"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K16 [utf8.char]
       41 LOADK                            R6 K17 [57344]
       42 CALL                             R5 1 1
       43 DUPCLOSURE                       R6 K18 [PROTO_0]
       44 CAPTURE                          VAL R1
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R5
       48 RETURN                           R6 1
