PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setDialogItemRowState"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setDialogItemRowState"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setDialogItemRowState"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["dialogItems"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R6 R5 K1 ["itemRowType"]
       10 JUMPIFNOTEQKS                    R6 K2 ["BodyColor"] ; [+31]
       12 LOADK                            R7 K3 ["BodyColor_"]
       13 FASTCALL1                        TOSTRING R4 ; [+3]
       14 MOVE                             R9 R4
       15 GETIMPORT                        R8 K5 [tostring]
       17 CALL                             R8 1 1
       18 CONCAT                           R6 R7 R8
       19 GETUPVAL                         R7 1
       20 GETTABLEKS                       R7 R7 K6 ["createElement"]
       22 GETUPVAL                         R8 2
       23 DUPTABLE                         R9 K11 [{"LayoutOrder", "color", "rowState", "onRowStateChanged"}]
       24 SETTABLEKS                       R4 R9 K7 ["LayoutOrder"]
       26 GETTABLEKS                       R10 R5 K8 ["color"]
       28 SETTABLEKS                       R10 R9 K8 ["color"]
       30 GETTABLEKS                       R10 R5 K9 ["rowState"]
       32 SETTABLEKS                       R10 R9 K9 ["rowState"]
       34 NEWCLOSURE                       R10 P0
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          VAL R4
       37 SETTABLEKS                       R10 R9 K10 ["onRowStateChanged"]
       39 CALL                             R7 2 1
       40 SETTABLE                         R7 R0 R6
       41 JUMP                             ; [+109]
       42 GETTABLEKS                       R6 R5 K1 ["itemRowType"]
       44 JUMPIFNOTEQKS                    R6 K12 ["Asset"] ; [+52]
       46 LOADK                            R7 K13 ["Asset_"]
       47 GETTABLEKS                       R9 R5 K14 ["id"]
       49 FASTCALL1                        TOSTRING R9 ; [+2]
       50 GETIMPORT                        R8 K5 [tostring]
       52 CALL                             R8 1 1
       53 CONCAT                           R6 R7 R8
       54 GETUPVAL                         R7 1
       55 GETTABLEKS                       R7 R7 K6 ["createElement"]
       57 GETUPVAL                         R8 3
       58 DUPTABLE                         R9 K21 [{"LayoutOrder", "assetId", "name", "creator", "creatorHasVerifiedBadge", "price", "priceInfo", "rowState", "onRowStateChanged"}]
       59 SETTABLEKS                       R4 R9 K7 ["LayoutOrder"]
       61 GETTABLEKS                       R10 R5 K14 ["id"]
       63 SETTABLEKS                       R10 R9 K15 ["assetId"]
       65 GETTABLEKS                       R10 R5 K16 ["name"]
       67 SETTABLEKS                       R10 R9 K16 ["name"]
       69 GETTABLEKS                       R10 R5 K17 ["creator"]
       71 SETTABLEKS                       R10 R9 K17 ["creator"]
       73 GETTABLEKS                       R10 R5 K18 ["creatorHasVerifiedBadge"]
       75 SETTABLEKS                       R10 R9 K18 ["creatorHasVerifiedBadge"]
       77 GETTABLEKS                       R10 R5 K19 ["price"]
       79 SETTABLEKS                       R10 R9 K19 ["price"]
       81 GETTABLEKS                       R10 R5 K20 ["priceInfo"]
       83 SETTABLEKS                       R10 R9 K20 ["priceInfo"]
       85 GETTABLEKS                       R10 R5 K9 ["rowState"]
       87 SETTABLEKS                       R10 R9 K9 ["rowState"]
       89 NEWCLOSURE                       R10 P1
       90 CAPTURE                          UPVAL U0
       91 CAPTURE                          VAL R4
       92 SETTABLEKS                       R10 R9 K10 ["onRowStateChanged"]
       94 CALL                             R7 2 1
       95 SETTABLE                         R7 R0 R6
       96 JUMP                             ; [+54]
       97 GETTABLEKS                       R6 R5 K1 ["itemRowType"]
       99 JUMPIFNOTEQKS                    R6 K22 ["Bundle"] ; [+51]
      101 LOADK                            R7 K23 ["Bundle_"]
      102 GETTABLEKS                       R9 R5 K14 ["id"]
      104 FASTCALL1                        TOSTRING R9 ; [+2]
      105 GETIMPORT                        R8 K5 [tostring]
      107 CALL                             R8 1 1
      108 CONCAT                           R6 R7 R8
      109 GETUPVAL                         R7 1
      110 GETTABLEKS                       R7 R7 K6 ["createElement"]
      112 GETUPVAL                         R8 4
      113 DUPTABLE                         R9 K25 [{"LayoutOrder", "bundleId", "name", "creator", "creatorHasVerifiedBadge", "price", "priceInfo", "rowState", "onRowStateChanged"}]
      114 SETTABLEKS                       R4 R9 K7 ["LayoutOrder"]
      116 GETTABLEKS                       R10 R5 K14 ["id"]
      118 SETTABLEKS                       R10 R9 K24 ["bundleId"]
      120 GETTABLEKS                       R10 R5 K16 ["name"]
      122 SETTABLEKS                       R10 R9 K16 ["name"]
      124 GETTABLEKS                       R10 R5 K17 ["creator"]
      126 SETTABLEKS                       R10 R9 K17 ["creator"]
      128 GETTABLEKS                       R10 R5 K18 ["creatorHasVerifiedBadge"]
      130 SETTABLEKS                       R10 R9 K18 ["creatorHasVerifiedBadge"]
      132 GETTABLEKS                       R10 R5 K19 ["price"]
      134 SETTABLEKS                       R10 R9 K19 ["price"]
      136 GETTABLEKS                       R10 R5 K20 ["priceInfo"]
      138 SETTABLEKS                       R10 R9 K20 ["priceInfo"]
      140 GETTABLEKS                       R10 R5 K9 ["rowState"]
      142 SETTABLEKS                       R10 R9 K9 ["rowState"]
      144 NEWCLOSURE                       R10 P2
      145 CAPTURE                          UPVAL U0
      146 CAPTURE                          VAL R4
      147 SETTABLEKS                       R10 R9 K10 ["onRowStateChanged"]
      149 CALL                             R7 2 1
      150 SETTABLE                         R7 R0 R6
      151 FORGLOOP                         R1 2 ; [-144]
      153 RETURN                           R0 1

PROTO_4:
        0 LOADN                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["dialogItems"]
        4 LOADNIL                          R2
        5 LOADNIL                          R3
        6 FORGPREP                         R1
        7 GETTABLEKS                       R6 R5 K1 ["rowState"]
        9 JUMPIFNOTEQKS                    R6 K2 ["Selected"] ; [+2]
       11 ADDK                             R0 R0 K3 [1]
       12 FORGLOOP                         R1 2 ; [-6]
       14 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 NEWTABLE                         R4 0 2
       15 GETTABLEKS                       R5 R0 K2 ["dialogItems"]
       17 GETTABLEKS                       R6 R0 K3 ["setDialogItemRowState"]
       19 SETLIST                          R4 R5 2 [1]
       21 CALL                             R2 2 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K1 ["useMemo"]
       25 NEWCLOSURE                       R4 P1
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R5 0 1
       29 GETTABLEKS                       R6 R0 K2 ["dialogItems"]
       31 SETLIST                          R5 R6 1 [1]
       33 CALL                             R3 2 1
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K4 ["createElement"]
       37 GETUPVAL                         R5 5
       38 DUPTABLE                         R6 K8 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
       39 GETTABLEKS                       R7 R0 K7 ["LayoutOrder"]
       41 SETTABLEKS                       R7 R6 K7 ["LayoutOrder"]
       43 DUPTABLE                         R7 K12 [{"DividerContainer", "Header", "ItemsList"}]
       44 GETUPVAL                         R8 1
       45 GETTABLEKS                       R8 R8 K4 ["createElement"]
       47 GETUPVAL                         R9 5
       48 DUPTABLE                         R10 K15 [{["tag"] = "size-full-0 auto-y padding-bottom-medium", ["LayoutOrder"] = 1}]
       49 DUPTABLE                         R11 K17 [{"Divider"}]
       50 GETUPVAL                         R12 1
       51 GETTABLEKS                       R12 R12 K4 ["createElement"]
       53 GETUPVAL                         R13 6
       54 CALL                             R12 1 1
       55 SETTABLEKS                       R12 R11 K16 ["Divider"]
       57 CALL                             R8 3 1
       58 SETTABLEKS                       R8 R7 K9 ["DividerContainer"]
       60 GETUPVAL                         R8 1
       61 GETTABLEKS                       R8 R8 K4 ["createElement"]
       63 GETUPVAL                         R9 5
       64 DUPTABLE                         R10 K20 [{["tag"] = "row align-y-center size-full-0 auto-y", ["LayoutOrder"] = 2}]
       65 DUPTABLE                         R11 K24 [{"Title", "Spacer", "ItemCount"}]
       66 GETUPVAL                         R12 1
       67 GETTABLEKS                       R12 R12 K4 ["createElement"]
       69 GETUPVAL                         R13 7
       70 DUPTABLE                         R14 K27 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"] = 1}]
       71 LOADK                            R17 K28 ["LookComposerDialog"]
       72 LOADK                            R18 K29 ["LookDetails"]
       73 NAMECALL                         R15 R1 K30 ["getText"]
       75 CALL                             R15 3 1
       76 SETTABLEKS                       R15 R14 K25 ["Text"]
       78 CALL                             R12 2 1
       79 SETTABLEKS                       R12 R11 K21 ["Title"]
       81 GETUPVAL                         R12 1
       82 GETTABLEKS                       R12 R12 K4 ["createElement"]
       84 GETUPVAL                         R13 5
       85 DUPTABLE                         R14 K32 [{["tag"] = "grow", ["LayoutOrder"] = 2}]
       86 CALL                             R12 2 1
       87 SETTABLEKS                       R12 R11 K22 ["Spacer"]
       89 GETUPVAL                         R12 1
       90 GETTABLEKS                       R12 R12 K4 ["createElement"]
       92 GETUPVAL                         R13 7
       93 DUPTABLE                         R14 K35 [{["Text"], ["tag"] = "auto-xy text-label-medium content-default", ["LayoutOrder"] = 3}]
       94 FASTCALL1                        TOSTRING R3 ; [+3]
       95 MOVE                             R17 R3
       96 GETIMPORT                        R16 K37 [tostring]
       98 CALL                             R16 1 1
       99 LOADK                            R17 K38 [" "]
      100 LOADK                            R20 K28 ["LookComposerDialog"]
      101 LOADK                            R21 K39 ["Items"]
      102 NAMECALL                         R18 R1 K30 ["getText"]
      104 CALL                             R18 3 1
      105 CONCAT                           R15 R16 R18
      106 SETTABLEKS                       R15 R14 K25 ["Text"]
      108 CALL                             R12 2 1
      109 SETTABLEKS                       R12 R11 K23 ["ItemCount"]
      111 CALL                             R8 3 1
      112 SETTABLEKS                       R8 R7 K10 ["Header"]
      114 GETUPVAL                         R8 1
      115 GETTABLEKS                       R8 R8 K4 ["createElement"]
      117 GETUPVAL                         R9 5
      118 DUPTABLE                         R10 K41 [{["tag"] = "col gap-small size-full-0 auto-y padding-top-medium", ["LayoutOrder"] = 3}]
      119 MOVE                             R11 R2
      120 CALL                             R8 3 1
      121 SETTABLEKS                       R8 R7 K11 ["ItemsList"]
      123 CALL                             R4 3 -1
      124 RETURN                           R4 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Divider"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K6 ["Packages"]
       31 GETTABLEKS                       R7 R7 K12 ["Framework"]
       33 CALL                             R6 1 1
       34 GETTABLEKS                       R7 R6 K13 ["ContextServices"]
       36 GETTABLEKS                       R7 R7 K14 ["Localization"]
       38 GETIMPORT                        R8 K5 [require]
       40 GETTABLEKS                       R9 R0 K15 ["Src"]
       42 GETTABLEKS                       R9 R9 K16 ["Types"]
       44 CALL                             R8 1 1
       45 GETIMPORT                        R9 K5 [require]
       47 GETIMPORT                        R10 K1 [script]
       49 GETTABLEKS                       R10 R10 K17 ["Parent"]
       51 GETTABLEKS                       R10 R10 K18 ["AssetRow"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K5 [require]
       56 GETIMPORT                        R11 K1 [script]
       58 GETTABLEKS                       R11 R11 K17 ["Parent"]
       60 GETTABLEKS                       R11 R11 K19 ["BundleRow"]
       62 CALL                             R10 1 1
       63 GETIMPORT                        R11 K5 [require]
       65 GETIMPORT                        R12 K1 [script]
       67 GETTABLEKS                       R12 R12 K17 ["Parent"]
       69 GETTABLEKS                       R12 R12 K20 ["BodyColorRow"]
       71 CALL                             R11 1 1
       72 DUPCLOSURE                       R12 K21 [PROTO_5]
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R11
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R3
       79 CAPTURE                          VAL R5
       80 CAPTURE                          VAL R4
       81 RETURN                           R12 1
