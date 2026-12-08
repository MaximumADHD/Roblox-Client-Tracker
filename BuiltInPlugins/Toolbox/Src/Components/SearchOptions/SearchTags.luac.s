PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onDelete"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["onDelete"]
        7 GETUPVAL                         R1 0
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["text"]
        2 GETTABLEKS                       R4 R1 K1 ["prefix"]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K2 ["createElement"]
        7 GETUPVAL                         R6 1
        8 DUPTABLE                         R7 K6 [{"Name", "LayoutOrder", "onDelete", "prefix"}]
        9 SETTABLEKS                       R3 R7 K3 ["Name"]
       11 SETTABLEKS                       R2 R7 K4 ["LayoutOrder"]
       13 NEWCLOSURE                       R8 P0
       14 CAPTURE                          VAL R1
       15 SETTABLEKS                       R8 R7 K5 ["onDelete"]
       17 SETTABLEKS                       R4 R7 K1 ["prefix"]
       19 CALL                             R5 2 -1
       20 RETURN                           R5 -1

PROTO_2:
        0 DUPTABLE                         R3 K1 [{"UIListLayout"}]
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K2 ["createElement"]
        4 LOADK                            R5 K0 ["UIListLayout"]
        5 DUPTABLE                         R6 K6 [{"SortOrder", "FillDirection", "Padding"}]
        6 GETIMPORT                        R7 K9 [Enum.SortOrder.LayoutOrder]
        8 SETTABLEKS                       R7 R6 K3 ["SortOrder"]
       10 GETIMPORT                        R7 K11 [Enum.FillDirection.Horizontal]
       12 SETTABLEKS                       R7 R6 K4 ["FillDirection"]
       14 GETUPVAL                         R7 1
       15 SETTABLEKS                       R7 R6 K5 ["Padding"]
       17 CALL                             R4 2 1
       18 SETTABLEKS                       R4 R3 K0 ["UIListLayout"]
       20 GETIMPORT                        R4 K13 [ipairs]
       22 MOVE                             R5 R1
       23 CALL                             R4 1 3
       24 FORGPREP_INEXT                   R4
       25 MOVE                             R11 R8
       26 MOVE                             R12 R7
       27 NAMECALL                         R9 R0 K14 ["createTag"]
       29 CALL                             R9 3 1
       30 SETTABLE                         R9 R3 R8
       31 FORGLOOP                         R4 2 [inext] ; [-7]
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K2 ["createElement"]
       36 GETUPVAL                         R5 2
       37 DUPTABLE                         R6 K26 [{["AnchorPoint"], ["AutomaticCanvasSize"], ["BackgroundTransparency"] = 1, ["Size"], ["ScrollingEnabled"] = True, ["Position"], ["ScrollingDirection"], ["ScrollBarThickness"] = 0}]
       38 GETIMPORT                        R7 K29 [Vector2.new]
       40 LOADN                            R8 0
       41 LOADN                            R9 1
       42 CALL                             R7 2 1
       43 SETTABLEKS                       R7 R6 K15 ["AnchorPoint"]
       45 GETIMPORT                        R7 K32 [Enum.AutomaticSize.X]
       47 SETTABLEKS                       R7 R6 K16 ["AutomaticCanvasSize"]
       49 SETTABLEKS                       R2 R6 K19 ["Size"]
       51 GETIMPORT                        R7 K35 [UDim2.fromScale]
       53 LOADN                            R8 0
       54 LOADN                            R9 1
       55 CALL                             R7 2 1
       56 SETTABLEKS                       R7 R6 K22 ["Position"]
       58 GETIMPORT                        R7 K36 [Enum.ScrollingDirection.X]
       60 SETTABLEKS                       R7 R6 K23 ["ScrollingDirection"]
       62 MOVE                             R7 R3
       63 CALL                             R4 3 -1
       64 RETURN                           R4 -1

PROTO_3:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R2 K1 ["searchTag"]
        4 GETTABLEKS                       R4 R4 K2 ["textColor"]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K3 ["FONT_SIZE_SMALL"]
        9 GETTABLEKS                       R6 R3 K4 ["Localization"]
       11 LOADK                            R8 K5 ["General"]
       12 LOADK                            R9 K6 ["BackToHome"]
       13 DUPTABLE                         R10 K8 [{"assetType"}]
       14 GETUPVAL                         R12 1
       15 GETTABLEKS                       R13 R3 K4 ["Localization"]
       17 CALL                             R12 1 1
       18 GETTABLEKS                       R13 R3 K9 ["categoryName"]
       20 GETTABLE                         R11 R12 R13
       21 SETTABLEKS                       R11 R10 K7 ["assetType"]
       23 NAMECALL                         R6 R6 K10 ["getText"]
       25 CALL                             R6 4 1
       26 GETUPVAL                         R7 2
       27 GETTABLEKS                       R7 R7 K11 ["createElement"]
       29 LOADK                            R8 K12 ["Frame"]
       30 DUPTABLE                         R9 K16 [{["Size"], ["BackgroundTransparency"] = 1}]
       31 GETIMPORT                        R10 K19 [UDim2.new]
       33 LOADN                            R11 1
       34 LOADN                            R12 0
       35 LOADN                            R13 0
       36 GETUPVAL                         R14 3
       37 CALL                             R10 4 1
       38 SETTABLEKS                       R10 R9 K13 ["Size"]
       40 DUPTABLE                         R10 K23 [{"UIListLayout", "BackToHome", "Prompt", "SearchTerm"}]
       41 GETUPVAL                         R11 2
       42 GETTABLEKS                       R11 R11 K11 ["createElement"]
       44 LOADK                            R12 K20 ["UIListLayout"]
       45 DUPTABLE                         R13 K27 [{"SortOrder", "FillDirection", "Padding"}]
       46 GETIMPORT                        R14 K30 [Enum.SortOrder.LayoutOrder]
       48 SETTABLEKS                       R14 R13 K24 ["SortOrder"]
       50 GETIMPORT                        R14 K32 [Enum.FillDirection.Horizontal]
       52 SETTABLEKS                       R14 R13 K25 ["FillDirection"]
       54 GETUPVAL                         R14 4
       55 SETTABLEKS                       R14 R13 K26 ["Padding"]
       57 CALL                             R11 2 1
       58 SETTABLEKS                       R11 R10 K20 ["UIListLayout"]
       60 GETUPVAL                         R11 2
       61 GETTABLEKS                       R11 R11 K11 ["createElement"]
       63 GETUPVAL                         R12 5
       64 DUPTABLE                         R13 K37 [{["LayoutOrder"] = 1, ["OnClick"], ["Style"] = "Unobtrusive", ["Text"]}]
       65 GETTABLEKS                       R14 R3 K38 ["onBackToHome"]
       67 SETTABLEKS                       R14 R13 K33 ["OnClick"]
       69 LOADK                            R14 K39 ["< %* /"]
       70 MOVE                             R16 R6
       71 NAMECALL                         R14 R14 K40 ["format"]
       73 CALL                             R14 2 1
       74 SETTABLEKS                       R14 R13 K36 ["Text"]
       76 CALL                             R11 2 1
       77 SETTABLEKS                       R11 R10 K6 ["BackToHome"]
       79 GETUPVAL                         R11 2
       80 GETTABLEKS                       R11 R11 K11 ["createElement"]
       82 LOADK                            R12 K41 ["TextLabel"]
       83 DUPTABLE                         R13 K47 [{["LayoutOrder"] = 2, ["Font"], ["Text"], ["TextSize"], ["TextColor3"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
       84 GETUPVAL                         R14 0
       85 GETTABLEKS                       R14 R14 K48 ["FONT"]
       87 SETTABLEKS                       R14 R13 K43 ["Font"]
       89 JUMPIFEQKS                       R1 K49 [""] ; [+3]
       91 JUMPIFNOTEQKNIL                  R1 ; [+9]
       93 GETTABLEKS                       R14 R3 K4 ["Localization"]
       95 LOADK                            R16 K5 ["General"]
       96 LOADK                            R17 K50 ["SearchResults"]
       97 NAMECALL                         R14 R14 K10 ["getText"]
       99 CALL                             R14 3 1
      100 JUMP                             ; [+7]
      101 GETTABLEKS                       R14 R3 K4 ["Localization"]
      103 LOADK                            R16 K5 ["General"]
      104 LOADK                            R17 K51 ["SearchResultsKeyword"]
      105 NAMECALL                         R14 R14 K10 ["getText"]
      107 CALL                             R14 3 1
      108 SETTABLEKS                       R14 R13 K36 ["Text"]
      110 SETTABLEKS                       R5 R13 K44 ["TextSize"]
      112 SETTABLEKS                       R4 R13 K45 ["TextColor3"]
      114 GETIMPORT                        R14 K53 [Enum.AutomaticSize.XY]
      116 SETTABLEKS                       R14 R13 K46 ["AutomaticSize"]
      118 CALL                             R11 2 1
      119 SETTABLEKS                       R11 R10 K21 ["Prompt"]
      121 GETUPVAL                         R11 2
      122 GETTABLEKS                       R11 R11 K11 ["createElement"]
      124 LOADK                            R12 K41 ["TextLabel"]
      125 DUPTABLE                         R13 K57 [{["LayoutOrder"] = 3, ["Font"], ["Text"], ["TextXAlignment"], ["TextSize"], ["TextColor3"], ["AutomaticSize"], ["TextTruncate"], ["BackgroundTransparency"] = 1}]
      126 GETUPVAL                         R14 0
      127 GETTABLEKS                       R14 R14 K58 ["FONT_BOLD"]
      129 SETTABLEKS                       R14 R13 K43 ["Font"]
      131 ORK                              R14 R1 K49 [""]
      132 SETTABLEKS                       R14 R13 K36 ["Text"]
      134 GETIMPORT                        R14 K60 [Enum.TextXAlignment.Left]
      136 SETTABLEKS                       R14 R13 K55 ["TextXAlignment"]
      138 SETTABLEKS                       R5 R13 K44 ["TextSize"]
      140 SETTABLEKS                       R4 R13 K45 ["TextColor3"]
      142 GETIMPORT                        R14 K53 [Enum.AutomaticSize.XY]
      144 SETTABLEKS                       R14 R13 K46 ["AutomaticSize"]
      146 GETIMPORT                        R14 K62 [Enum.TextTruncate.AtEnd]
      148 SETTABLEKS                       R14 R13 K56 ["TextTruncate"]
      150 CALL                             R11 2 1
      151 SETTABLEKS                       R11 R10 K22 ["SearchTerm"]
      153 CALL                             R7 3 -1
      154 RETURN                           R7 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Tags"]
        6 GETTABLEKS                       R4 R1 K3 ["searchTerm"]
        8 GETTABLEKS                       R5 R1 K4 ["onClearTags"]
       10 GETTABLEKS                       R6 R1 K5 ["Localization"]
       12 LOADK                            R8 K6 ["General"]
       13 LOADK                            R9 K7 ["SearchResultsClearAll"]
       14 NAMECALL                         R6 R6 K8 ["getText"]
       16 CALL                             R6 3 1
       17 GETUPVAL                         R7 0
       18 MOVE                             R8 R6
       19 LOADNIL                          R9
       20 LOADNIL                          R10
       21 GETIMPORT                        R11 K11 [Vector2.new]
       23 LOADN                            R12 0
       24 LOADN                            R13 0
       25 CALL                             R11 2 -1
       26 CALL                             R7 -1 1
       27 GETTABLEKS                       R7 R7 K12 ["x"]
       29 GETIMPORT                        R8 K14 [UDim2.new]
       31 LOADN                            R9 1
       32 MINUS                            R11 R7
       33 GETUPVAL                         R12 1
       34 GETTABLEKS                       R12 R12 K15 ["Offset"]
       36 SUB                              R10 R11 R12
       37 LOADN                            R11 0
       38 GETUPVAL                         R12 2
       39 CALL                             R8 4 1
       40 ORK                              R9 R4 K16 ["Prompt"]
       41 MOVE                             R10 R3
       42 JUMPIFNOT                        R10 ; [+6]
       43 LENGTH                           R11 R3
       44 LOADN                            R12 0
       45 JUMPIFLT                         R12 R11 ; [+2]
       47 LOADB                            R10 0 +1
       48 LOADB                            R10 1
       49 JUMPIFNOT                        R10 ; [+2]
       50 LOADK                            R11 K17 [0.6666666666666666]
       51 JUMP                             ; [+1]
       52 LOADK                            R11 K18 [0.3333333333333333]
       53 GETUPVAL                         R12 3
       54 GETTABLEKS                       R12 R12 K19 ["createElement"]
       56 LOADK                            R13 K20 ["Frame"]
       57 DUPTABLE                         R14 K25 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       58 GETIMPORT                        R15 K27 [UDim2.fromScale]
       60 LOADN                            R16 1
       61 MOVE                             R17 R11
       62 CALL                             R15 2 1
       63 SETTABLEKS                       R15 R14 K21 ["Size"]
       65 GETTABLEKS                       R15 R1 K24 ["LayoutOrder"]
       67 SETTABLEKS                       R15 R14 K24 ["LayoutOrder"]
       69 NEWTABLE                         R15 4 0
       71 MOVE                             R18 R4
       72 MOVE                             R19 R2
       73 NAMECALL                         R16 R0 K28 ["createPrompt"]
       75 CALL                             R16 3 1
       76 SETTABLE                         R16 R15 R9
       77 MOVE                             R16 R10
       78 JUMPIFNOT                        R16 ; [+61]
       79 GETUPVAL                         R16 3
       80 GETTABLEKS                       R16 R16 K19 ["createElement"]
       82 LOADK                            R17 K29 ["TextButton"]
       83 NEWTABLE                         R18 16 0
       85 GETUPVAL                         R19 4
       86 GETTABLEKS                       R19 R19 K30 ["FONT"]
       88 SETTABLEKS                       R19 R18 K31 ["Font"]
       90 SETTABLEKS                       R6 R18 K32 ["Text"]
       92 GETUPVAL                         R19 4
       93 GETTABLEKS                       R19 R19 K33 ["FONT_SIZE_MEDIUM"]
       95 SETTABLEKS                       R19 R18 K34 ["TextSize"]
       97 GETTABLEKS                       R19 R2 K35 ["searchTag"]
       99 GETTABLEKS                       R19 R19 K36 ["clearAllText"]
      101 SETTABLEKS                       R19 R18 K37 ["TextColor3"]
      103 GETIMPORT                        R19 K39 [UDim2.fromOffset]
      105 MOVE                             R20 R7
      106 GETUPVAL                         R21 2
      107 CALL                             R19 2 1
      108 SETTABLEKS                       R19 R18 K21 ["Size"]
      110 GETIMPORT                        R19 K14 [UDim2.new]
      112 LOADN                            R20 1
      113 LOADN                            R21 0
      114 LOADN                            R22 0
      115 LOADN                            R23 20
      116 CALL                             R19 4 1
      117 SETTABLEKS                       R19 R18 K40 ["Position"]
      119 GETIMPORT                        R19 K11 [Vector2.new]
      121 LOADN                            R20 1
      122 LOADN                            R21 0
      123 CALL                             R19 2 1
      124 SETTABLEKS                       R19 R18 K41 ["AnchorPoint"]
      126 LOADN                            R19 1
      127 SETTABLEKS                       R19 R18 K22 ["BackgroundTransparency"]
      129 LENGTH                           R20 R3
      130 ADDK                             R19 R20 K23 [1]
      131 SETTABLEKS                       R19 R18 K24 ["LayoutOrder"]
      133 GETUPVAL                         R19 3
      134 GETTABLEKS                       R19 R19 K42 ["Event"]
      136 GETTABLEKS                       R19 R19 K43 ["Activated"]
      138 SETTABLE                         R5 R18 R19
      139 CALL                             R16 2 1
      140 SETTABLEKS                       R16 R15 K44 ["ClearAll"]
      142 MOVE                             R16 R10
      143 JUMPIFNOT                        R16 ; [+5]
      144 MOVE                             R18 R3
      145 MOVE                             R19 R8
      146 NAMECALL                         R16 R0 K45 ["createTags"]
      148 CALL                             R16 3 1
      149 SETTABLEKS                       R16 R15 K2 ["Tags"]
      151 CALL                             R12 3 -1
      152 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K8 ["Src"]
       27 GETTABLEKS                       R5 R5 K9 ["Util"]
       29 GETTABLEKS                       R5 R5 K10 ["Constants"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K8 ["Src"]
       36 GETTABLEKS                       R6 R6 K11 ["Localization"]
       38 GETTABLEKS                       R6 R6 K12 ["getLocalizedCategoryMap"]
       40 CALL                             R5 1 1
       41 GETTABLEKS                       R6 R3 K13 ["ContextServices"]
       43 GETTABLEKS                       R7 R6 K14 ["withContext"]
       45 GETTABLEKS                       R8 R3 K15 ["UI"]
       47 GETTABLEKS                       R8 R8 K16 ["LinkText"]
       49 GETTABLEKS                       R9 R3 K15 ["UI"]
       51 GETTABLEKS                       R9 R9 K17 ["ScrollingFrame"]
       53 GETTABLEKS                       R10 R3 K9 ["Util"]
       55 GETTABLEKS                       R10 R10 K18 ["GetTextSize"]
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R0 K8 ["Src"]
       61 GETTABLEKS                       R12 R12 K19 ["Components"]
       63 GETTABLEKS                       R12 R12 K20 ["SearchOptions"]
       65 GETTABLEKS                       R12 R12 K21 ["SearchTag"]
       67 CALL                             R11 1 1
       68 GETTABLEKS                       R12 R4 K22 ["SEARCH_TAG_HEIGHT"]
       70 GETIMPORT                        R13 K25 [UDim.new]
       72 LOADN                            R14 0
       73 LOADN                            R15 3
       74 CALL                             R13 2 1
       75 GETTABLEKS                       R14 R2 K26 ["PureComponent"]
       77 LOADK                            R16 K27 ["SearchTags"]
       78 NAMECALL                         R14 R14 K28 ["extend"]
       80 CALL                             R14 2 1
       81 DUPCLOSURE                       R15 K29 [PROTO_1]
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R11
       84 SETTABLEKS                       R15 R14 K30 ["createTag"]
       86 DUPCLOSURE                       R15 K31 [PROTO_2]
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R13
       89 CAPTURE                          VAL R9
       90 SETTABLEKS                       R15 R14 K32 ["createTags"]
       92 DUPCLOSURE                       R15 K33 [PROTO_3]
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R2
       96 CAPTURE                          VAL R12
       97 CAPTURE                          VAL R13
       98 CAPTURE                          VAL R8
       99 SETTABLEKS                       R15 R14 K34 ["createPrompt"]
      101 DUPCLOSURE                       R15 K35 [PROTO_4]
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R2
      106 CAPTURE                          VAL R4
      107 SETTABLEKS                       R15 R14 K36 ["render"]
      109 MOVE                             R15 R7
      110 DUPTABLE                         R16 K38 [{"Localization", "Stylizer"}]
      111 GETTABLEKS                       R17 R6 K11 ["Localization"]
      113 SETTABLEKS                       R17 R16 K11 ["Localization"]
      115 GETTABLEKS                       R17 R6 K37 ["Stylizer"]
      117 SETTABLEKS                       R17 R16 K37 ["Stylizer"]
      119 CALL                             R15 1 1
      120 MOVE                             R16 R14
      121 CALL                             R15 1 1
      122 MOVE                             R14 R15
      123 RETURN                           R14 1
