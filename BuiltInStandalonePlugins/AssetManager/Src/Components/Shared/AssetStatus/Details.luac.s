PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+23]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["sendViolationLearnMoreClickedEvent"]
        6 DUPTABLE                         R1 K2 [{"assetId"}]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K3 ["AssetId"]
       10 SETTABLEKS                       R2 R1 K1 ["assetId"]
       12 DUPTABLE                         R2 K8 [{"ExplorerController", "LayoutController", "ItemsController", "SearchController"}]
       13 GETUPVAL                         R3 3
       14 SETTABLEKS                       R3 R2 K4 ["ExplorerController"]
       16 GETUPVAL                         R3 4
       17 SETTABLEKS                       R3 R2 K5 ["LayoutController"]
       19 GETUPVAL                         R3 5
       20 SETTABLEKS                       R3 R2 K6 ["ItemsController"]
       22 GETUPVAL                         R3 6
       23 SETTABLEKS                       R3 R2 K7 ["SearchController"]
       25 CALL                             R0 2 0
       26 GETUPVAL                         R0 7
       27 GETUPVAL                         R2 8
       28 CALL                             R2 0 -1
       29 NAMECALL                         R0 R0 K9 ["OpenBrowserWindow"]
       31 CALL                             R0 -1 0
       32 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["use"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K0 ["use"]
       15 CALL                             R4 0 1
       16 GETUPVAL                         R5 4
       17 GETTABLEKS                       R5 R5 K0 ["use"]
       19 CALL                             R5 0 1
       20 GETUPVAL                         R6 5
       21 GETTABLEKS                       R6 R6 K1 ["createElement"]
       23 GETUPVAL                         R7 6
       24 GETTABLEKS                       R7 R7 K2 ["View"]
       26 DUPTABLE                         R8 K7 [{["ref"], ["tag"] = "row gap-small auto-y padding-small stroke-default radius-medium bg-surface-300", ["Size"]}]
       27 GETTABLEKS                       R9 R0 K8 ["FrameRef"]
       29 SETTABLEKS                       R9 R8 K3 ["ref"]
       31 GETUPVAL                         R10 7
       32 CALL                             R10 0 1
       33 JUMPIFNOT                        R10 ; [+8]
       34 GETIMPORT                        R9 K11 [UDim2.fromOffset]
       36 GETUPVAL                         R10 8
       37 GETTABLEKS                       R10 R10 K12 ["AssetStatusPopoverWidth"]
       39 LOADN                            R11 0
       40 CALL                             R9 2 1
       41 JUMP                             ; [+15]
       42 GETIMPORT                        R9 K11 [UDim2.fromOffset]
       44 GETTABLEKS                       R12 R0 K14 ["MaxWidth"]
       46 ORK                              R11 R12 K13 [Infinity]
       47 GETUPVAL                         R12 8
       48 GETTABLEKS                       R12 R12 K12 ["AssetStatusPopoverWidth"]
       50 FASTCALL2                        MATH_MIN R11 R12 ; [+3]
       52 GETIMPORT                        R10 K17 [math.min]
       54 CALL                             R10 2 1
       55 LOADN                            R11 0
       56 CALL                             R9 2 1
       57 SETTABLEKS                       R9 R8 K6 ["Size"]
       59 DUPTABLE                         R9 K20 [{"Thumbnail", "Details"}]
       60 GETUPVAL                         R10 5
       61 GETTABLEKS                       R10 R10 K1 ["createElement"]
       63 GETUPVAL                         R11 6
       64 GETTABLEKS                       R11 R11 K2 ["View"]
       66 DUPTABLE                         R12 K24 [{["LayoutOrder"] = 1, ["tag"] = "align-x-center align-y-center size-1300 radius-small bg-shift-200"}]
       67 GETUPVAL                         R13 5
       68 GETTABLEKS                       R13 R13 K1 ["createElement"]
       70 GETUPVAL                         R14 6
       71 GETTABLEKS                       R14 R14 K25 ["Image"]
       73 DUPTABLE                         R15 K27 [{["Image"], ["tag"] = "size-1200"}]
       74 GETUPVAL                         R16 9
       75 GETTABLEKS                       R16 R16 K28 ["get"]
       77 GETUPVAL                         R17 9
       78 GETTABLEKS                       R17 R17 K29 ["AvailableImages"]
       80 GETTABLEKS                       R17 R17 K30 ["DefaultThumbnail"]
       82 CALL                             R16 1 1
       83 SETTABLEKS                       R16 R15 K25 ["Image"]
       85 CALL                             R13 2 -1
       86 CALL                             R10 -1 1
       87 SETTABLEKS                       R10 R9 K18 ["Thumbnail"]
       89 GETUPVAL                         R10 5
       90 GETTABLEKS                       R10 R10 K1 ["createElement"]
       92 GETUPVAL                         R11 6
       93 GETTABLEKS                       R11 R11 K2 ["View"]
       95 DUPTABLE                         R12 K33 [{["LayoutOrder"] = 2, ["tag"] = "col fill gap-xsmall auto-y"}]
       96 DUPTABLE                         R13 K37 [{"Title", "Description", "Buttons"}]
       97 GETUPVAL                         R14 5
       98 GETTABLEKS                       R14 R14 K1 ["createElement"]
      100 GETUPVAL                         R15 6
      101 GETTABLEKS                       R15 R15 K38 ["Text"]
      103 DUPTABLE                         R16 K40 [{["LayoutOrder"] = 1, ["Text"], ["tag"] = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-split"}]
      104 LOADK                            R19 K41 ["AssetState"]
      105 LOADK                            R20 K42 ["RestrictedTitle"]
      106 NAMECALL                         R17 R1 K43 ["getText"]
      108 CALL                             R17 3 1
      109 SETTABLEKS                       R17 R16 K38 ["Text"]
      111 CALL                             R14 2 1
      112 SETTABLEKS                       R14 R13 K34 ["Title"]
      114 GETUPVAL                         R14 5
      115 GETTABLEKS                       R14 R14 K1 ["createElement"]
      117 GETUPVAL                         R15 6
      118 GETTABLEKS                       R15 R15 K38 ["Text"]
      120 DUPTABLE                         R16 K45 [{["LayoutOrder"] = 2, ["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left"}]
      121 LOADK                            R19 K41 ["AssetState"]
      122 LOADK                            R20 K46 ["RestrictedBody"]
      123 NAMECALL                         R17 R1 K43 ["getText"]
      125 CALL                             R17 3 1
      126 SETTABLEKS                       R17 R16 K38 ["Text"]
      128 CALL                             R14 2 1
      129 SETTABLEKS                       R14 R13 K35 ["Description"]
      131 GETUPVAL                         R14 5
      132 GETTABLEKS                       R14 R14 K1 ["createElement"]
      134 GETUPVAL                         R15 6
      135 GETTABLEKS                       R15 R15 K47 ["ButtonGroup"]
      137 DUPTABLE                         R16 K51 [{["LayoutOrder"] = 3, ["size"], ["buttons"]}]
      138 GETUPVAL                         R17 6
      139 GETTABLEKS                       R17 R17 K52 ["Enums"]
      141 GETTABLEKS                       R17 R17 K53 ["InputSize"]
      143 GETTABLEKS                       R17 R17 K54 ["XSmall"]
      145 SETTABLEKS                       R17 R16 K49 ["size"]
      147 NEWTABLE                         R17 0 1
      149 DUPTABLE                         R18 K60 [{["text"], ["variant"], ["onActivated"], ["testId"] = "asset-status-learn-more-button"}]
      150 LOADK                            R21 K41 ["AssetState"]
      151 LOADK                            R22 K61 ["LearnMore"]
      152 NAMECALL                         R19 R1 K43 ["getText"]
      154 CALL                             R19 3 1
      155 SETTABLEKS                       R19 R18 K55 ["text"]
      157 GETUPVAL                         R19 6
      158 GETTABLEKS                       R19 R19 K52 ["Enums"]
      160 GETTABLEKS                       R19 R19 K62 ["ButtonVariant"]
      162 GETTABLEKS                       R19 R19 K63 ["Standard"]
      164 SETTABLEKS                       R19 R18 K56 ["variant"]
      166 NEWCLOSURE                       R19 P0
      167 CAPTURE                          UPVAL U10
      168 CAPTURE                          UPVAL U11
      169 CAPTURE                          VAL R0
      170 CAPTURE                          VAL R2
      171 CAPTURE                          VAL R4
      172 CAPTURE                          VAL R3
      173 CAPTURE                          VAL R5
      174 CAPTURE                          UPVAL U12
      175 CAPTURE                          UPVAL U13
      176 SETTABLEKS                       R19 R18 K57 ["onActivated"]
      178 SETLIST                          R17 R18 1 [1]
      180 SETTABLEKS                       R17 R16 K50 ["buttons"]
      182 CALL                             R14 2 1
      183 SETTABLEKS                       R14 R13 K36 ["Buttons"]
      185 CALL                             R10 3 1
      186 SETTABLEKS                       R10 R9 K19 ["Details"]
      188 CALL                             R6 3 -1
      189 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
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
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["Services"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["GetService"]
       32 LOADK                            R5 K13 ["BrowserService"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K6 ["Packages"]
       38 GETTABLEKS                       R6 R6 K14 ["Framework"]
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R5 K15 ["ContextServices"]
       43 GETTABLEKS                       R7 R6 K16 ["Localization"]
       45 GETIMPORT                        R8 K5 [require]
       47 GETTABLEKS                       R9 R0 K9 ["Src"]
       49 GETTABLEKS                       R9 R9 K17 ["Analytics"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K5 [require]
       54 GETTABLEKS                       R10 R0 K9 ["Src"]
       56 GETTABLEKS                       R10 R10 K18 ["Controllers"]
       58 GETTABLEKS                       R10 R10 K19 ["ExplorerController"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K5 [require]
       63 GETTABLEKS                       R11 R0 K9 ["Src"]
       65 GETTABLEKS                       R11 R11 K18 ["Controllers"]
       67 GETTABLEKS                       R11 R11 K20 ["ItemsController"]
       69 CALL                             R10 1 1
       70 GETIMPORT                        R11 K5 [require]
       72 GETTABLEKS                       R12 R0 K9 ["Src"]
       74 GETTABLEKS                       R12 R12 K18 ["Controllers"]
       76 GETTABLEKS                       R12 R12 K21 ["LayoutController"]
       78 CALL                             R11 1 1
       79 GETIMPORT                        R12 K5 [require]
       81 GETTABLEKS                       R13 R0 K9 ["Src"]
       83 GETTABLEKS                       R13 R13 K18 ["Controllers"]
       85 GETTABLEKS                       R13 R13 K22 ["SearchController"]
       87 CALL                             R12 1 1
       88 GETIMPORT                        R13 K5 [require]
       90 GETTABLEKS                       R14 R0 K9 ["Src"]
       92 GETTABLEKS                       R14 R14 K10 ["Util"]
       94 GETTABLEKS                       R14 R14 K23 ["Images"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K5 [require]
       99 GETTABLEKS                       R15 R0 K9 ["Src"]
      101 GETTABLEKS                       R15 R15 K24 ["Resources"]
      103 GETTABLEKS                       R15 R15 K25 ["StyleConstants"]
      105 CALL                             R14 1 1
      106 GETIMPORT                        R15 K5 [require]
      108 GETTABLEKS                       R16 R0 K9 ["Src"]
      110 GETTABLEKS                       R16 R16 K26 ["Flags"]
      112 GETTABLEKS                       R16 R16 K27 ["getFStringAmrAssetAppealPage"]
      114 CALL                             R15 1 1
      115 GETIMPORT                        R16 K5 [require]
      117 GETTABLEKS                       R17 R0 K9 ["Src"]
      119 GETTABLEKS                       R17 R17 K26 ["Flags"]
      121 GETTABLEKS                       R17 R17 K28 ["getFFlagAmrUseQWidgetPopovers"]
      123 CALL                             R16 1 1
      124 GETIMPORT                        R17 K5 [require]
      126 GETTABLEKS                       R18 R0 K9 ["Src"]
      128 GETTABLEKS                       R18 R18 K26 ["Flags"]
      130 GETTABLEKS                       R18 R18 K29 ["getFFlagAmrViolationAndFilterAnalytics"]
      132 CALL                             R17 1 1
      133 DUPCLOSURE                       R18 K30 [PROTO_1]
      134 CAPTURE                          VAL R7
      135 CAPTURE                          VAL R9
      136 CAPTURE                          VAL R10
      137 CAPTURE                          VAL R11
      138 CAPTURE                          VAL R12
      139 CAPTURE                          VAL R1
      140 CAPTURE                          VAL R2
      141 CAPTURE                          VAL R16
      142 CAPTURE                          VAL R14
      143 CAPTURE                          VAL R13
      144 CAPTURE                          VAL R17
      145 CAPTURE                          VAL R8
      146 CAPTURE                          VAL R4
      147 CAPTURE                          VAL R15
      148 RETURN                           R18 1
