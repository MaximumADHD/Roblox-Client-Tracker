PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Destroy"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+2]
        4 GETUPVAL                         R1 1
        5 JUMPIF                           R1 ; [+2]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 GETIMPORT                        R1 K3 [Instance.new]
       10 LOADK                            R2 K4 ["Camera"]
       11 CALL                             R1 1 1
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K5 ["THUMBNAIL_FIELD_OF_VIEW"]
       15 SETTABLEKS                       R2 R1 K6 ["FieldOfView"]
       17 SETTABLEKS                       R0 R1 K7 ["Parent"]
       19 SETTABLEKS                       R1 R0 K8 ["CurrentCamera"]
       21 GETUPVAL                         R2 1
       22 NAMECALL                         R2 R2 K9 ["Clone"]
       24 CALL                             R2 1 1
       25 SETTABLEKS                       R0 R2 K7 ["Parent"]
       27 GETUPVAL                         R3 3
       28 GETTABLEKS                       R3 R3 K10 ["computePresetCameraCFrame"]
       30 MOVE                             R4 R2
       31 GETUPVAL                         R5 4
       32 CALL                             R3 2 1
       33 SETTABLEKS                       R3 R1 K11 ["CFrame"]
       35 GETUPVAL                         R3 2
       36 GETTABLEKS                       R3 R3 K12 ["computeCrop"]
       38 MOVE                             R4 R2
       39 GETTABLEKS                       R5 R1 K11 ["CFrame"]
       41 GETTABLEKS                       R6 R1 K6 ["FieldOfView"]
       43 GETUPVAL                         R7 2
       44 GETTABLEKS                       R7 R7 K13 ["THUMBNAIL_ASPECT"]
       46 LOADB                            R8 0
       47 CALL                             R3 5 1
       48 GETUPVAL                         R4 2
       49 GETTABLEKS                       R4 R4 K14 ["applyToViewport"]
       51 MOVE                             R5 R0
       52 MOVE                             R6 R3
       53 CALL                             R4 2 0
       54 NEWCLOSURE                       R4 P0
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R1
       57 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onPresetSelected"]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+5]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["getDefaultIndex"]
        8 CALL                             R1 0 1
        9 JUMP                             ; [+1]
       10 GETUPVAL                         R1 3
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Hooks"]
        9 GETTABLEKS                       R2 R2 K3 ["useTokens"]
       11 CALL                             R2 0 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K4 ["useRef"]
       15 LOADNIL                          R4
       16 CALL                             R3 1 1
       17 GETTABLEKS                       R4 R0 K5 ["presetIndex"]
       19 GETTABLEKS                       R5 R0 K6 ["previewModel"]
       21 GETUPVAL                         R6 2
       22 GETTABLEKS                       R6 R6 K7 ["useEffect"]
       24 NEWCLOSURE                       R7 P0
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R5
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          VAL R4
       30 NEWTABLE                         R8 0 2
       32 MOVE                             R9 R5
       33 MOVE                             R10 R4
       34 SETLIST                          R8 R9 2 [1]
       36 CALL                             R6 2 0
       37 GETTABLEKS                       R6 R0 K8 ["selected"]
       39 GETUPVAL                         R7 2
       40 GETTABLEKS                       R7 R7 K9 ["useCallback"]
       42 NEWCLOSURE                       R8 P1
       43 CAPTURE                          VAL R0
       44 CAPTURE                          VAL R6
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          VAL R4
       47 NEWTABLE                         R9 0 3
       49 GETTABLEKS                       R10 R0 K10 ["onPresetSelected"]
       51 MOVE                             R11 R4
       52 MOVE                             R12 R6
       53 SETLIST                          R9 R10 3 [1]
       55 CALL                             R7 2 1
       56 GETUPVAL                         R8 2
       57 GETTABLEKS                       R8 R8 K11 ["createElement"]
       59 GETUPVAL                         R9 1
       60 GETTABLEKS                       R9 R9 K12 ["View"]
       62 DUPTABLE                         R10 K16 [{["tag"] = "col gap-small", ["LayoutOrder"]}]
       63 SETTABLEKS                       R4 R10 K15 ["LayoutOrder"]
       65 DUPTABLE                         R11 K19 [{"Tile", "Label"}]
       66 GETUPVAL                         R12 2
       67 GETTABLEKS                       R12 R12 K11 ["createElement"]
       69 GETUPVAL                         R13 1
       70 GETTABLEKS                       R13 R13 K12 ["View"]
       72 DUPTABLE                         R14 K25 [{["tag"], ["Size"], ["ClipsDescendants"] = True, ["LayoutOrder"] = 1, ["onActivated"]}]
       73 NEWTABLE                         R15 2 0
       75 LOADB                            R16 1
       76 SETTABLEKS                       R16 R15 K26 ["bg-shift-200 radius-medium"]
       78 GETTABLEKS                       R16 R0 K8 ["selected"]
       80 SETTABLEKS                       R16 R15 K27 ["stroke-system-contrast stroke-standard"]
       82 SETTABLEKS                       R15 R14 K13 ["tag"]
       84 GETIMPORT                        R15 K30 [UDim2.fromOffset]
       86 LOADN                            R16 81
       87 LOADN                            R17 81
       88 CALL                             R15 2 1
       89 SETTABLEKS                       R15 R14 K20 ["Size"]
       91 SETTABLEKS                       R7 R14 K24 ["onActivated"]
       93 DUPTABLE                         R15 K32 [{"Viewport"}]
       94 GETUPVAL                         R16 2
       95 GETTABLEKS                       R16 R16 K11 ["createElement"]
       97 LOADK                            R17 K33 ["ViewportFrame"]
       98 DUPTABLE                         R18 K36 [{["ref"], ["Size"], ["BackgroundTransparency"] = 1}]
       99 SETTABLEKS                       R3 R18 K34 ["ref"]
      101 GETIMPORT                        R19 K38 [UDim2.fromScale]
      103 LOADN                            R20 1
      104 LOADN                            R21 1
      105 CALL                             R19 2 1
      106 SETTABLEKS                       R19 R18 K20 ["Size"]
      108 DUPTABLE                         R19 K40 [{"Corner"}]
      109 GETUPVAL                         R20 2
      110 GETTABLEKS                       R20 R20 K11 ["createElement"]
      112 LOADK                            R21 K41 ["UICorner"]
      113 DUPTABLE                         R22 K43 [{"CornerRadius"}]
      114 GETIMPORT                        R23 K46 [UDim.new]
      116 LOADN                            R24 0
      117 GETTABLEKS                       R25 R2 K47 ["Radius"]
      119 GETTABLEKS                       R25 R25 K48 ["Medium"]
      121 CALL                             R23 2 1
      122 SETTABLEKS                       R23 R22 K42 ["CornerRadius"]
      124 CALL                             R20 2 1
      125 SETTABLEKS                       R20 R19 K39 ["Corner"]
      127 CALL                             R16 3 1
      128 SETTABLEKS                       R16 R15 K31 ["Viewport"]
      130 CALL                             R12 3 1
      131 SETTABLEKS                       R12 R11 K17 ["Tile"]
      133 GETUPVAL                         R12 2
      134 GETTABLEKS                       R12 R12 K11 ["createElement"]
      136 GETUPVAL                         R13 1
      137 GETTABLEKS                       R13 R13 K49 ["Text"]
      139 DUPTABLE                         R14 K51 [{["tag"], ["Text"], ["Size"], ["LayoutOrder"] = 2}]
      140 NEWTABLE                         R15 4 0
      142 LOADB                            R16 1
      143 SETTABLEKS                       R16 R15 K52 ["text-title-small text-align-x-left text-align-y-top text-truncate-end"]
      145 GETTABLEKS                       R16 R0 K8 ["selected"]
      147 SETTABLEKS                       R16 R15 K53 ["content-emphasis"]
      149 GETTABLEKS                       R17 R0 K8 ["selected"]
      151 NOT                              R16 R17
      152 SETTABLEKS                       R16 R15 K54 ["content-default"]
      154 SETTABLEKS                       R15 R14 K13 ["tag"]
      156 LOADK                            R17 K55 ["AssetConfig"]
      157 GETUPVAL                         R18 4
      158 GETTABLEKS                       R18 R18 K56 ["getLabelKey"]
      160 MOVE                             R19 R4
      161 CALL                             R18 1 -1
      162 NAMECALL                         R15 R1 K57 ["getText"]
      164 CALL                             R15 -1 1
      165 SETTABLEKS                       R15 R14 K49 ["Text"]
      167 GETIMPORT                        R15 K58 [UDim2.new]
      169 LOADN                            R16 1
      170 LOADN                            R17 0
      171 LOADN                            R18 0
      172 LOADN                            R19 18
      173 CALL                             R15 4 1
      174 SETTABLEKS                       R15 R14 K20 ["Size"]
      176 CALL                             R12 2 1
      177 SETTABLEKS                       R12 R11 K18 ["Label"]
      179 CALL                             R8 3 -1
      180 RETURN                           R8 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R1 0
        3 LENGTH                           R0 R1
        4 JUMPIFEQKN                       R0 K0 [0] ; [+7]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K1 ["isWithinPreviewLimit"]
        9 GETUPVAL                         R1 0
       10 CALL                             R0 1 1
       11 JUMPIF                           R0 ; [+5]
       12 GETUPVAL                         R0 2
       13 LOADNIL                          R1
       14 CALL                             R0 1 0
       15 LOADNIL                          R0
       16 RETURN                           R0 1
       17 GETUPVAL                         R0 3
       18 GETTABLEKS                       R0 R0 K2 ["createPreviewModel"]
       20 GETUPVAL                         R1 0
       21 CALL                             R0 1 1
       22 GETUPVAL                         R1 2
       23 MOVE                             R2 R0
       24 CALL                             R1 1 0
       25 NEWCLOSURE                       R1 P0
       26 CAPTURE                          VAL R0
       27 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETTABLEKS                       R2 R0 K2 ["instances"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K3 ["useState"]
       11 LOADNIL                          R4
       12 CALL                             R3 1 2
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K4 ["useEffect"]
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          VAL R2
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          VAL R4
       20 CAPTURE                          UPVAL U3
       21 NEWTABLE                         R7 0 1
       23 MOVE                             R8 R2
       24 SETLIST                          R7 R8 1 [1]
       26 CALL                             R5 2 0
       27 DUPTABLE                         R5 K6 [{"Grid"}]
       28 GETUPVAL                         R6 1
       29 GETTABLEKS                       R6 R6 K7 ["createElement"]
       31 LOADK                            R7 K8 ["UIGridLayout"]
       32 DUPTABLE                         R8 K15 [{"CellPadding", "CellSize", "FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment"}]
       33 GETIMPORT                        R9 K18 [UDim2.fromOffset]
       35 LOADN                            R10 16
       36 LOADN                            R11 16
       37 CALL                             R9 2 1
       38 SETTABLEKS                       R9 R8 K9 ["CellPadding"]
       40 GETIMPORT                        R9 K18 [UDim2.fromOffset]
       42 LOADN                            R10 81
       43 LOADN                            R11 107
       44 CALL                             R9 2 1
       45 SETTABLEKS                       R9 R8 K10 ["CellSize"]
       47 GETIMPORT                        R9 K21 [Enum.FillDirection.Horizontal]
       49 SETTABLEKS                       R9 R8 K11 ["FillDirection"]
       51 GETIMPORT                        R9 K23 [Enum.HorizontalAlignment.Left]
       53 SETTABLEKS                       R9 R8 K12 ["HorizontalAlignment"]
       55 GETIMPORT                        R9 K25 [Enum.SortOrder.LayoutOrder]
       57 SETTABLEKS                       R9 R8 K13 ["SortOrder"]
       59 GETIMPORT                        R9 K27 [Enum.VerticalAlignment.Top]
       61 SETTABLEKS                       R9 R8 K14 ["VerticalAlignment"]
       63 CALL                             R6 2 1
       64 SETTABLEKS                       R6 R5 K5 ["Grid"]
       66 LOADN                            R8 1
       67 GETUPVAL                         R9 3
       68 GETTABLEKS                       R9 R9 K28 ["getCount"]
       70 CALL                             R9 0 1
       71 MOVE                             R6 R9
       72 LOADN                            R7 1
       73 FORNPREP                         R6
       74 GETUPVAL                         R9 3
       75 GETTABLEKS                       R9 R9 K29 ["isIdentityPreset"]
       77 MOVE                             R10 R8
       78 CALL                             R9 1 1
       79 JUMPIF                           R9 ; [+26]
       80 LOADK                            R10 K30 ["ThumbnailCameraPreset"]
       81 MOVE                             R11 R8
       82 CONCAT                           R9 R10 R11
       83 GETUPVAL                         R10 1
       84 GETTABLEKS                       R10 R10 K7 ["createElement"]
       86 GETUPVAL                         R11 4
       87 DUPTABLE                         R12 K35 [{"presetIndex", "selected", "previewModel", "onPresetSelected"}]
       88 SETTABLEKS                       R8 R12 K31 ["presetIndex"]
       90 GETTABLEKS                       R14 R0 K36 ["selectedPreset"]
       92 JUMPIFEQ                         R8 R14 ; [+2]
       94 LOADB                            R13 0 +1
       95 LOADB                            R13 1
       96 SETTABLEKS                       R13 R12 K32 ["selected"]
       98 SETTABLEKS                       R3 R12 K33 ["previewModel"]
      100 GETTABLEKS                       R13 R0 K34 ["onPresetSelected"]
      102 SETTABLEKS                       R13 R12 K34 ["onPresetSelected"]
      104 CALL                             R10 2 1
      105 SETTABLE                         R10 R5 R9
      106 FORNLOOP                         R6
      107 GETUPVAL                         R6 1
      108 GETTABLEKS                       R6 R6 K7 ["createElement"]
      110 GETUPVAL                         R7 5
      111 GETTABLEKS                       R7 R7 K37 ["View"]
      113 DUPTABLE                         R8 K41 [{["tag"] = "row align-x-left align-y-top auto-y", ["Size"], ["LayoutOrder"]}]
      114 GETIMPORT                        R9 K43 [UDim2.fromScale]
      116 LOADN                            R10 1
      117 LOADN                            R11 0
      118 CALL                             R9 2 1
      119 SETTABLEKS                       R9 R8 K40 ["Size"]
      121 GETTABLEKS                       R9 R0 K24 ["LayoutOrder"]
      123 SETTABLEKS                       R9 R8 K24 ["LayoutOrder"]
      125 DUPTABLE                         R9 K47 [{"Padding", "Title", "Tiles"}]
      126 GETUPVAL                         R10 1
      127 GETTABLEKS                       R10 R10 K7 ["createElement"]
      129 LOADK                            R11 K48 ["UIPadding"]
      130 DUPTABLE                         R12 K50 [{"PaddingBottom"}]
      131 GETIMPORT                        R13 K53 [UDim.new]
      133 LOADN                            R14 0
      134 LOADN                            R15 24
      135 CALL                             R13 2 1
      136 SETTABLEKS                       R13 R12 K49 ["PaddingBottom"]
      138 CALL                             R10 2 1
      139 SETTABLEKS                       R10 R9 K44 ["Padding"]
      141 GETUPVAL                         R10 1
      142 GETTABLEKS                       R10 R10 K7 ["createElement"]
      144 GETUPVAL                         R11 5
      145 GETTABLEKS                       R11 R11 K54 ["Text"]
      147 DUPTABLE                         R12 K57 [{["tag"] = "text-title-small content-emphasis text-align-x-left text-align-y-top", ["Text"], ["Size"], ["LayoutOrder"] = 1}]
      148 LOADK                            R15 K58 ["AssetConfig"]
      149 LOADK                            R16 K59 ["ThumbnailOrientationLabel"]
      150 NAMECALL                         R13 R1 K60 ["getText"]
      152 CALL                             R13 3 1
      153 SETTABLEKS                       R13 R12 K54 ["Text"]
      155 GETIMPORT                        R13 K18 [UDim2.fromOffset]
      157 GETUPVAL                         R14 6
      158 GETTABLEKS                       R14 R14 K61 ["TITLE_GUTTER_WIDTH"]
      160 LOADN                            R15 18
      161 CALL                             R13 2 1
      162 SETTABLEKS                       R13 R12 K40 ["Size"]
      164 CALL                             R10 2 1
      165 SETTABLEKS                       R10 R9 K45 ["Title"]
      167 GETUPVAL                         R10 1
      168 GETTABLEKS                       R10 R10 K7 ["createElement"]
      170 LOADK                            R11 K62 ["Frame"]
      171 DUPTABLE                         R12 K66 [{["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 2}]
      172 GETIMPORT                        R13 K68 [Enum.AutomaticSize.Y]
      174 SETTABLEKS                       R13 R12 K63 ["AutomaticSize"]
      176 GETIMPORT                        R13 K69 [UDim2.new]
      178 LOADN                            R14 1
      179 GETUPVAL                         R16 6
      180 GETTABLEKS                       R16 R16 K61 ["TITLE_GUTTER_WIDTH"]
      182 MINUS                            R15 R16
      183 LOADN                            R16 0
      184 LOADN                            R17 0
      185 CALL                             R13 4 1
      186 SETTABLEKS                       R13 R12 K40 ["Size"]
      188 MOVE                             R13 R5
      189 CALL                             R10 3 1
      190 SETTABLEKS                       R10 R9 K46 ["Tiles"]
      192 CALL                             R6 3 -1
      193 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Framework"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["React"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Foundation"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R2 K9 ["ContextServices"]
       30 GETTABLEKS                       R6 R0 K10 ["Src"]
       32 GETTABLEKS                       R6 R6 K11 ["Util"]
       34 GETIMPORT                        R7 K5 [require]
       36 GETTABLEKS                       R8 R6 K12 ["AssetConfigConstants"]
       38 CALL                             R7 1 1
       39 GETIMPORT                        R8 K5 [require]
       41 GETTABLEKS                       R9 R6 K13 ["AssetThumbnailPreviewUtil"]
       43 CALL                             R8 1 1
       44 GETIMPORT                        R9 K5 [require]
       46 GETTABLEKS                       R10 R6 K14 ["ThumbnailCameraPresets"]
       48 CALL                             R9 1 1
       49 GETIMPORT                        R10 K5 [require]
       51 GETTABLEKS                       R11 R6 K15 ["ThumbnailCamera"]
       53 CALL                             R10 1 1
       54 DUPCLOSURE                       R11 K16 [PROTO_3]
       55 CAPTURE                          VAL R5
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R10
       59 CAPTURE                          VAL R9
       60 DUPCLOSURE                       R12 K17 [PROTO_6]
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R9
       65 CAPTURE                          VAL R11
       66 CAPTURE                          VAL R4
       67 CAPTURE                          VAL R7
       68 RETURN                           R12 1
