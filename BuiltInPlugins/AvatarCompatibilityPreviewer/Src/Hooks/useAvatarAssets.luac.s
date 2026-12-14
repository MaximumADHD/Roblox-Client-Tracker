PROTO_0:
        0 DUPTABLE                         R0 K10 [{[1], ["animation"] = , ["classicClothing"], ["clothing"], ["gear"], ["makeup"], ["emotion"] = , ["patches"], ["skinTone"] = }]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["accessories"]
        5 NEWTABLE                         R1 0 0
        7 SETTABLEKS                       R1 R0 K3 ["classicClothing"]
        9 NEWTABLE                         R1 0 0
       11 SETTABLEKS                       R1 R0 K4 ["clothing"]
       13 NEWTABLE                         R1 0 0
       15 SETTABLEKS                       R1 R0 K5 ["gear"]
       17 NEWTABLE                         R1 0 0
       19 SETTABLEKS                       R1 R0 K6 ["makeup"]
       21 NEWTABLE                         R1 0 0
       23 SETTABLEKS                       R1 R0 K8 ["patches"]
       25 GETUPVAL                         R1 0
       26 LOADNIL                          R2
       27 LOADNIL                          R3
       28 FORGPREP                         R1
       29 GETTABLEKS                       R6 R5 K11 ["item"]
       31 GETTABLEKS                       R7 R6 K12 ["source"]
       33 GETUPVAL                         R8 1
       34 GETTABLEKS                       R8 R8 K13 ["SOURCE_INSTANCE"]
       36 JUMPIFEQ                         R7 R8 ; [+24]
       38 GETTABLEKS                       R7 R5 K14 ["isHidden"]
       40 JUMPIF                           R7 ; [+20]
       41 GETTABLEKS                       R8 R6 K12 ["source"]
       43 GETUPVAL                         R9 1
       44 GETTABLEKS                       R9 R9 K15 ["SOURCE_BUILTIN"]
       46 JUMPIFNOTEQ                      R8 R9 ; [+4]
       48 GETTABLEKS                       R7 R6 K16 ["builtinItem"]
       50 JUMP                             ; [+2]
       51 GETTABLEKS                       R7 R6 K17 ["marketplaceItem"]
       53 GETTABLEKS                       R8 R5 K18 ["palette"]
       55 GETTABLEKS                       R8 R8 K19 ["WearBuiltin"]
       57 MOVE                             R9 R7
       58 MOVE                             R10 R0
       59 MOVE                             R11 R4
       60 CALL                             R8 3 0
       61 FORGLOOP                         R1 2 ; [-33]
       63 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 NEWTABLE                         R3 0 1
        8 MOVE                             R4 R0
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 -1
       12 RETURN                           R1 -1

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
       27 GETTABLEKS                       R4 R4 K11 ["Types"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_1]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R2
       33 RETURN                           R4 1
