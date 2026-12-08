PROTO_0:
        0 DUPTABLE                         R1 K2 [{"id", "text"}]
        1 GETTABLEKS                       R2 R0 K3 ["Key"]
        3 SETTABLEKS                       R2 R1 K0 ["id"]
        5 GETUPVAL                         R2 0
        6 LOADK                            R4 K4 ["AssetPalettes"]
        7 GETTABLEKS                       R5 R0 K3 ["Key"]
        9 NAMECALL                         R2 R2 K5 ["getText"]
       11 CALL                             R2 3 1
       12 SETTABLEKS                       R2 R1 K1 ["text"]
       14 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K0 ["text"]
        2 GETTABLEKS                       R4 R1 K0 ["text"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["collectArray"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["AmbiguousAsset"]
        6 GETTABLEKS                       R1 R1 K2 ["instances"]
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          UPVAL U2
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K5 [table.sort]
       13 MOVE                             R2 R0
       14 DUPCLOSURE                       R3 K6 [PROTO_1]
       15 CALL                             R1 2 0
       16 RETURN                           R0 1

PROTO_3:
        0 FASTCALL1                        TOSTRING R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [tostring]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["AmbiguousAsset"]
        8 GETTABLEKS                       R2 R2 K3 ["instances"]
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 GETTABLEKS                       R7 R5 K4 ["Key"]
       15 JUMPIFNOTEQ                      R7 R1 ; [+7]
       17 GETUPVAL                         R7 0
       18 GETTABLEKS                       R7 R7 K5 ["SetAssignedPalette"]
       20 MOVE                             R8 R5
       21 CALL                             R7 1 0
       22 RETURN                           R0 0
       23 FORGLOOP                         R2 2 ; [-11]
       25 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K4 [{["tag"] = "col gap-small auto-y", ["Size"]}]
        5 GETIMPORT                        R3 K7 [UDim2.fromOffset]
        7 LOADN                            R4 130
        8 LOADN                            R5 0
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K3 ["Size"]
       12 DUPTABLE                         R3 K9 [{"Dropdown"}]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K0 ["createElement"]
       16 GETUPVAL                         R5 2
       17 DUPTABLE                         R6 K22 [{["testId"] = "ambiguous-asset-type", ["label"] = "", ["placeholder"], ["value"], ["items"], ["onItemChanged"], ["isDisabled"] = False, ["width"], ["size"]}]
       18 GETUPVAL                         R7 3
       19 LOADK                            R9 K23 ["DisambiguationMenu"]
       20 LOADK                            R10 K24 ["Category"]
       21 NAMECALL                         R7 R7 K25 ["getText"]
       23 CALL                             R7 3 1
       24 SETTABLEKS                       R7 R6 K14 ["placeholder"]
       26 GETUPVAL                         R8 4
       27 GETTABLEKS                       R8 R8 K26 ["AssignedPalette"]
       29 JUMPIFNOT                        R8 ; [+6]
       30 GETUPVAL                         R7 4
       31 GETTABLEKS                       R7 R7 K26 ["AssignedPalette"]
       33 GETTABLEKS                       R7 R7 K27 ["Key"]
       35 JUMP                             ; [+1]
       36 LOADNIL                          R7
       37 SETTABLEKS                       R7 R6 K15 ["value"]
       39 GETUPVAL                         R7 5
       40 SETTABLEKS                       R7 R6 K16 ["items"]
       42 NEWCLOSURE                       R7 P0
       43 CAPTURE                          UPVAL U4
       44 SETTABLEKS                       R7 R6 K17 ["onItemChanged"]
       46 GETIMPORT                        R7 K30 [UDim.new]
       48 LOADN                            R8 0
       49 LOADN                            R9 130
       50 CALL                             R7 2 1
       51 SETTABLEKS                       R7 R6 K20 ["width"]
       53 GETUPVAL                         R7 6
       54 GETTABLEKS                       R7 R7 K31 ["Small"]
       56 SETTABLEKS                       R7 R6 K21 ["size"]
       58 CALL                             R4 2 1
       59 SETTABLEKS                       R4 R3 K8 ["Dropdown"]
       61 CALL                             R0 3 -1
       62 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R1
       11 NEWTABLE                         R4 0 1
       13 GETTABLEKS                       R5 R0 K2 ["AmbiguousAsset"]
       15 GETTABLEKS                       R5 R5 K3 ["instances"]
       17 SETLIST                          R4 R5 1 [1]
       19 CALL                             R2 2 1
       20 LOADK                            R5 K4 ["DisambiguationMenu"]
       21 GETTABLEKS                       R7 R0 K6 ["AssetTypeSubtitleText"]
       23 ORK                              R6 R7 K5 [""]
       24 NAMECALL                         R3 R1 K7 ["getText"]
       26 CALL                             R3 3 1
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K1 ["useMemo"]
       30 NEWCLOSURE                       R5 P1
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R0
       36 CAPTURE                          VAL R2
       37 CAPTURE                          UPVAL U5
       38 NEWTABLE                         R6 0 4
       40 GETTABLEKS                       R7 R0 K8 ["AssignedPalette"]
       42 GETTABLEKS                       R8 R0 K2 ["AmbiguousAsset"]
       44 GETTABLEKS                       R8 R8 K3 ["instances"]
       46 GETTABLEKS                       R9 R0 K9 ["SetAssignedPalette"]
       48 MOVE                             R10 R2
       49 SETLIST                          R6 R7 4 [1]
       51 CALL                             R4 2 1
       52 GETUPVAL                         R5 1
       53 GETTABLEKS                       R5 R5 K10 ["createElement"]
       55 GETUPVAL                         R6 6
       56 DUPTABLE                         R7 K15 [{"Instance", "Name", "Subtitle", "LayoutOrder"}]
       57 GETTABLEKS                       R8 R0 K2 ["AmbiguousAsset"]
       59 GETTABLEKS                       R8 R8 K16 ["worldModel"]
       61 SETTABLEKS                       R8 R7 K11 ["Instance"]
       63 GETTABLEKS                       R8 R0 K2 ["AmbiguousAsset"]
       65 GETTABLEKS                       R8 R8 K16 ["worldModel"]
       67 GETTABLEKS                       R8 R8 K12 ["Name"]
       69 SETTABLEKS                       R8 R7 K12 ["Name"]
       71 SETTABLEKS                       R3 R7 K13 ["Subtitle"]
       73 GETTABLEKS                       R8 R0 K14 ["LayoutOrder"]
       75 SETTABLEKS                       R8 R7 K14 ["LayoutOrder"]
       77 MOVE                             R8 R4
       78 CALL                             R5 3 -1
       79 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Components"]
       34 GETTABLEKS                       R5 R5 K12 ["DisambiguationMenu"]
       36 GETTABLEKS                       R5 R5 K13 ["DisambiguationMenuEntry"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K10 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Types"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R2 K15 ["ContextServices"]
       48 GETTABLEKS                       R6 R6 K16 ["Localization"]
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K6 ["Packages"]
       54 GETTABLEKS                       R8 R8 K17 ["Foundation"]
       56 CALL                             R7 1 1
       57 GETTABLEKS                       R8 R7 K18 ["Dropdown"]
       59 GETTABLEKS                       R8 R8 K19 ["Root"]
       61 GETTABLEKS                       R9 R7 K20 ["Enums"]
       63 GETTABLEKS                       R9 R9 K21 ["InputSize"]
       65 GETTABLEKS                       R10 R7 K22 ["View"]
       67 DUPCLOSURE                       R11 K23 [PROTO_5]
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R10
       72 CAPTURE                          VAL R8
       73 CAPTURE                          VAL R9
       74 CAPTURE                          VAL R4
       75 RETURN                           R11 1
