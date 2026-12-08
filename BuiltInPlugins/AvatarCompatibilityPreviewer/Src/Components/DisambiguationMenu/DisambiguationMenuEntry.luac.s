PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K6 [{["tag"] = "radius-medium bg-surface-200", ["Size"], ["LayoutOrder"] = 1}]
        5 GETIMPORT                        R3 K9 [UDim2.fromOffset]
        7 LOADN                            R4 40
        8 LOADN                            R5 40
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K3 ["Size"]
       12 DUPTABLE                         R3 K11 [{"ItemDataPreviewModel"}]
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K0 ["createElement"]
       16 GETUPVAL                         R5 2
       17 DUPTABLE                         R6 K13 [{"Instance"}]
       18 GETUPVAL                         R7 3
       19 GETTABLEKS                       R7 R7 K12 ["Instance"]
       21 SETTABLEKS                       R7 R6 K12 ["Instance"]
       23 CALL                             R4 2 1
       24 SETTABLEKS                       R4 R3 K10 ["ItemDataPreviewModel"]
       26 CALL                             R0 3 -1
       27 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K5 [{["tag"] = "col align-x-left grow gap-xxsmall auto-y", ["LayoutOrder"] = 2}]
        5 DUPTABLE                         R3 K8 [{"AssetName", "AssetTypeSubtitle"}]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["createElement"]
        9 GETUPVAL                         R5 2
       10 DUPTABLE                         R6 K12 [{["Text"], ["Size"], ["tag"] = "auto-y text-title-small text-align-x-left text-truncate-end content-emphasis", ["LayoutOrder"]}]
       11 GETUPVAL                         R7 3
       12 GETTABLEKS                       R7 R7 K13 ["Name"]
       14 SETTABLEKS                       R7 R6 K9 ["Text"]
       16 GETIMPORT                        R7 K16 [UDim2.fromScale]
       18 LOADN                            R8 1
       19 LOADN                            R9 0
       20 CALL                             R7 2 1
       21 SETTABLEKS                       R7 R6 K10 ["Size"]
       23 GETUPVAL                         R7 4
       24 NAMECALL                         R7 R7 K17 ["getNextOrder"]
       26 CALL                             R7 1 1
       27 SETTABLEKS                       R7 R6 K3 ["LayoutOrder"]
       29 CALL                             R4 2 1
       30 SETTABLEKS                       R4 R3 K6 ["AssetName"]
       32 GETUPVAL                         R4 3
       33 GETTABLEKS                       R4 R4 K18 ["Subtitle"]
       35 JUMPIFNOT                        R4 ; [+24]
       36 GETUPVAL                         R4 0
       37 GETTABLEKS                       R4 R4 K0 ["createElement"]
       39 GETUPVAL                         R5 2
       40 DUPTABLE                         R6 K20 [{["Text"], ["Size"], ["tag"] = "auto-y text-body-small text-align-x-left text-truncate-end content-default", ["LayoutOrder"]}]
       41 GETUPVAL                         R7 3
       42 GETTABLEKS                       R7 R7 K18 ["Subtitle"]
       44 SETTABLEKS                       R7 R6 K9 ["Text"]
       46 GETIMPORT                        R7 K16 [UDim2.fromScale]
       48 LOADN                            R8 1
       49 LOADN                            R9 0
       50 CALL                             R7 2 1
       51 SETTABLEKS                       R7 R6 K10 ["Size"]
       53 GETUPVAL                         R7 4
       54 NAMECALL                         R7 R7 K17 ["getNextOrder"]
       56 CALL                             R7 1 1
       57 SETTABLEKS                       R7 R6 K3 ["LayoutOrder"]
       59 CALL                             R4 2 1
       60 SETTABLEKS                       R4 R3 K7 ["AssetTypeSubtitle"]
       62 CALL                             R0 3 -1
       63 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K6 [{["tag"] = "row align-y-center gap-small auto-y", ["LayoutOrder"] = 3, ["Size"]}]
        5 GETIMPORT                        R3 K9 [UDim2.fromOffset]
        7 GETUPVAL                         R4 2
        8 LOADN                            R5 0
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K5 ["Size"]
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K10 ["children"]
       15 CALL                             R0 3 -1
       16 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createElement"]
        3 GETUPVAL                         R1 1
        4 DUPTABLE                         R2 K4 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-y-small", ["LayoutOrder"]}]
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K5 ["WarningText"]
        8 JUMPIFNOT                        R4 ; [+2]
        9 LOADN                            R3 1
       10 JUMP                             ; [+3]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K3 ["LayoutOrder"]
       14 SETTABLEKS                       R3 R2 K3 ["LayoutOrder"]
       16 DUPTABLE                         R3 K9 [{"Thumbnail", "AssetInfo", "DropdownsContainer"}]
       17 GETUPVAL                         R4 3
       18 SETTABLEKS                       R4 R3 K6 ["Thumbnail"]
       20 GETUPVAL                         R4 4
       21 SETTABLEKS                       R4 R3 K7 ["AssetInfo"]
       23 GETUPVAL                         R4 5
       24 SETTABLEKS                       R4 R3 K8 ["DropdownsContainer"]
       26 CALL                             R0 3 -1
       27 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          VAL R0
       12 NEWTABLE                         R4 0 1
       14 GETTABLEKS                       R5 R0 K2 ["Instance"]
       16 SETLIST                          R4 R5 1 [1]
       18 CALL                             R2 2 1
       19 GETTABLEKS                       R4 R0 K3 ["hasSecondaryDropdown"]
       21 JUMPIFNOT                        R4 ; [+2]
       22 LOADN                            R3 268
       23 JUMP                             ; [+1]
       24 LOADN                            R3 130
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K1 ["useMemo"]
       28 NEWCLOSURE                       R5 P1
       29 CAPTURE                          UPVAL U1
       30 CAPTURE                          UPVAL U2
       31 CAPTURE                          UPVAL U4
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R1
       34 NEWTABLE                         R6 0 2
       36 GETTABLEKS                       R7 R0 K4 ["Name"]
       38 GETTABLEKS                       R8 R0 K5 ["Subtitle"]
       40 SETLIST                          R6 R7 2 [1]
       42 CALL                             R4 2 1
       43 GETUPVAL                         R5 1
       44 GETTABLEKS                       R5 R5 K1 ["useMemo"]
       46 NEWCLOSURE                       R6 P2
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R0
       51 NEWTABLE                         R7 0 2
       53 GETTABLEKS                       R8 R0 K6 ["children"]
       55 MOVE                             R9 R3
       56 SETLIST                          R7 R8 2 [1]
       58 CALL                             R5 2 1
       59 GETUPVAL                         R6 1
       60 GETTABLEKS                       R6 R6 K1 ["useMemo"]
       62 NEWCLOSURE                       R7 P3
       63 CAPTURE                          UPVAL U1
       64 CAPTURE                          UPVAL U2
       65 CAPTURE                          VAL R0
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R4
       68 CAPTURE                          VAL R5
       69 NEWTABLE                         R8 0 5
       71 MOVE                             R9 R2
       72 MOVE                             R10 R4
       73 MOVE                             R11 R5
       74 GETTABLEKS                       R12 R0 K7 ["WarningText"]
       76 GETTABLEKS                       R13 R0 K8 ["LayoutOrder"]
       78 SETLIST                          R8 R9 5 [1]
       80 CALL                             R6 2 1
       81 GETTABLEKS                       R8 R0 K7 ["WarningText"]
       83 JUMPIFNOT                        R8 ; [+26]
       84 GETUPVAL                         R7 1
       85 GETTABLEKS                       R7 R7 K9 ["createElement"]
       87 GETUPVAL                         R8 2
       88 DUPTABLE                         R9 K12 [{["tag"] = "col gap-xxsmall size-full-0 auto-y", ["LayoutOrder"]}]
       89 GETTABLEKS                       R10 R0 K8 ["LayoutOrder"]
       91 SETTABLEKS                       R10 R9 K8 ["LayoutOrder"]
       93 DUPTABLE                         R10 K14 [{"Row", "WarningText"}]
       94 SETTABLEKS                       R6 R10 K13 ["Row"]
       96 GETUPVAL                         R11 1
       97 GETTABLEKS                       R11 R11 K9 ["createElement"]
       99 GETUPVAL                         R12 4
      100 DUPTABLE                         R13 K18 [{["Text"], ["tag"] = "wrap auto-xy text-body-small content-system-warning", ["LayoutOrder"] = 2}]
      101 GETTABLEKS                       R14 R0 K7 ["WarningText"]
      103 SETTABLEKS                       R14 R13 K15 ["Text"]
      105 CALL                             R11 2 1
      106 SETTABLEKS                       R11 R10 K7 ["WarningText"]
      108 CALL                             R7 3 1
      109 RETURN                           R7 1
      110 MOVE                             R7 R6
      111 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Components"]
       27 GETTABLEKS                       R4 R4 K11 ["ItemDataPreview"]
       29 GETTABLEKS                       R4 R4 K12 ["ItemDataPreviewModel"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R1 K13 ["Util"]
       34 GETTABLEKS                       R4 R4 K14 ["LayoutOrderIterator"]
       36 GETIMPORT                        R5 K5 [require]
       38 GETTABLEKS                       R6 R0 K6 ["Packages"]
       40 GETTABLEKS                       R6 R6 K15 ["Foundation"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R6 R5 K16 ["Text"]
       45 GETTABLEKS                       R7 R5 K17 ["View"]
       47 DUPCLOSURE                       R8 K18 [PROTO_4]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R7
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R6
       53 RETURN                           R8 1
