PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 SETTABLEKS                       R2 R0 K0 ["state"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["name"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["createElement"]
        5 LOADK                            R5 K2 ["ImageButton"]
        6 NEWTABLE                         R6 4 0
        8 GETIMPORT                        R7 K5 [UDim2.fromScale]
       10 LOADK                            R8 K6 [0.5]
       11 LOADN                            R9 1
       12 CALL                             R7 2 1
       13 SETTABLEKS                       R7 R6 K7 ["Size"]
       15 SETTABLEKS                       R2 R6 K8 ["LayoutOrder"]
       17 GETUPVAL                         R8 1
       18 JUMPIFNOTEQ                      R8 R3 ; [+5]
       20 GETUPVAL                         R7 2
       21 GETTABLEKS                       R7 R7 K9 ["selectedButtonColor"]
       23 JUMP                             ; [+3]
       24 GETUPVAL                         R7 2
       25 GETTABLEKS                       R7 R7 K10 ["backgroundButtonColor"]
       27 SETTABLEKS                       R7 R6 K11 ["BackgroundColor3"]
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K12 ["Event"]
       32 GETTABLEKS                       R7 R7 K13 ["MouseButton1Click"]
       34 NEWCLOSURE                       R8 P0
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          VAL R3
       37 SETTABLE                         R8 R6 R7
       38 DUPTABLE                         R7 K18 [{"Layout", "UICorner", "Icon", "Text"}]
       39 GETUPVAL                         R8 0
       40 GETTABLEKS                       R8 R8 K1 ["createElement"]
       42 LOADK                            R9 K19 ["UIListLayout"]
       43 DUPTABLE                         R10 K25 [{"FillDirection", "SortOrder", "VerticalAlignment", "HorizontalAlignment", "Padding"}]
       44 GETIMPORT                        R11 K28 [Enum.FillDirection.Horizontal]
       46 SETTABLEKS                       R11 R10 K20 ["FillDirection"]
       48 GETIMPORT                        R11 K29 [Enum.SortOrder.LayoutOrder]
       50 SETTABLEKS                       R11 R10 K21 ["SortOrder"]
       52 GETIMPORT                        R11 K31 [Enum.VerticalAlignment.Center]
       54 SETTABLEKS                       R11 R10 K22 ["VerticalAlignment"]
       56 GETIMPORT                        R11 K32 [Enum.HorizontalAlignment.Center]
       58 SETTABLEKS                       R11 R10 K23 ["HorizontalAlignment"]
       60 GETIMPORT                        R11 K35 [UDim.new]
       62 LOADN                            R12 0
       63 LOADN                            R13 5
       64 CALL                             R11 2 1
       65 SETTABLEKS                       R11 R10 K24 ["Padding"]
       67 CALL                             R8 2 1
       68 SETTABLEKS                       R8 R7 K14 ["Layout"]
       70 GETUPVAL                         R8 0
       71 GETTABLEKS                       R8 R8 K1 ["createElement"]
       73 LOADK                            R9 K15 ["UICorner"]
       74 DUPTABLE                         R10 K37 [{"CornerRadius"}]
       75 GETIMPORT                        R11 K35 [UDim.new]
       77 LOADN                            R12 0
       78 LOADN                            R13 5
       79 CALL                             R11 2 1
       80 SETTABLEKS                       R11 R10 K36 ["CornerRadius"]
       82 CALL                             R8 2 1
       83 SETTABLEKS                       R8 R7 K15 ["UICorner"]
       85 GETUPVAL                         R8 0
       86 GETTABLEKS                       R8 R8 K1 ["createElement"]
       88 LOADK                            R9 K38 ["Frame"]
       89 DUPTABLE                         R10 K41 [{["Size"], ["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1}]
       90 GETIMPORT                        R11 K43 [UDim2.fromOffset]
       92 LOADN                            R12 20
       93 LOADN                            R13 20
       94 CALL                             R11 2 1
       95 SETTABLEKS                       R11 R10 K7 ["Size"]
       97 NEWTABLE                         R11 0 1
       99 GETUPVAL                         R12 0
      100 GETTABLEKS                       R12 R12 K1 ["createElement"]
      102 LOADK                            R13 K44 ["ImageLabel"]
      103 DUPTABLE                         R14 K47 [{["Image"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 1, ["ImageColor3"]}]
      104 SETTABLEKS                       R1 R14 K45 ["Image"]
      106 GETIMPORT                        R15 K43 [UDim2.fromOffset]
      108 LOADN                            R16 20
      109 LOADN                            R17 20
      110 CALL                             R15 2 1
      111 SETTABLEKS                       R15 R14 K7 ["Size"]
      113 GETUPVAL                         R16 1
      114 JUMPIFNOTEQ                      R16 R3 ; [+5]
      116 GETUPVAL                         R15 2
      117 GETTABLEKS                       R15 R15 K48 ["selectedTextColor"]
      119 JUMP                             ; [+3]
      120 GETUPVAL                         R15 2
      121 GETTABLEKS                       R15 R15 K49 ["textColor"]
      123 SETTABLEKS                       R15 R14 K46 ["ImageColor3"]
      125 CALL                             R12 2 -1
      126 SETLIST                          R11 R12 -1 [1]
      128 CALL                             R8 3 1
      129 SETTABLEKS                       R8 R7 K16 ["Icon"]
      131 GETUPVAL                         R8 0
      132 GETTABLEKS                       R8 R8 K1 ["createElement"]
      134 LOADK                            R9 K50 ["TextLabel"]
      135 DUPTABLE                         R10 K56 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2, ["Text"], ["AutomaticSize"], ["Font"], ["TextSize"], ["TextColor3"]}]
      136 GETUPVAL                         R11 4
      137 LOADK                            R13 K57 ["Audio"]
      138 MOVE                             R14 R3
      139 NAMECALL                         R11 R11 K58 ["getText"]
      141 CALL                             R11 3 1
      142 SETTABLEKS                       R11 R10 K17 ["Text"]
      144 GETIMPORT                        R11 K60 [Enum.AutomaticSize.X]
      146 SETTABLEKS                       R11 R10 K52 ["AutomaticSize"]
      148 GETUPVAL                         R11 5
      149 GETTABLEKS                       R11 R11 K61 ["FONT"]
      151 SETTABLEKS                       R11 R10 K53 ["Font"]
      153 GETUPVAL                         R11 5
      154 GETTABLEKS                       R11 R11 K62 ["FONT_SIZE_MEDIUM"]
      156 SETTABLEKS                       R11 R10 K54 ["TextSize"]
      158 GETUPVAL                         R12 1
      159 JUMPIFNOTEQ                      R12 R3 ; [+5]
      161 GETUPVAL                         R11 2
      162 GETTABLEKS                       R11 R11 K48 ["selectedTextColor"]
      164 JUMP                             ; [+3]
      165 GETUPVAL                         R11 2
      166 GETTABLEKS                       R11 R11 K49 ["textColor"]
      168 SETTABLEKS                       R11 R10 K55 ["TextColor3"]
      170 CALL                             R8 2 1
      171 SETTABLEKS                       R8 R7 K17 ["Text"]
      173 CALL                             R4 3 -1
      174 RETURN                           R4 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["OnTabSelect"]
        6 GETTABLEKS                       R4 R1 K3 ["SelectedTab"]
        8 GETTABLEKS                       R5 R1 K4 ["Stylizer"]
       10 GETTABLEKS                       R5 R5 K5 ["audioTabs"]
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R4
       15 CAPTURE                          VAL R5
       16 CAPTURE                          VAL R3
       17 CAPTURE                          VAL R2
       18 CAPTURE                          UPVAL U1
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K6 ["createElement"]
       22 LOADK                            R8 K7 ["Frame"]
       23 DUPTABLE                         R9 K11 [{["Size"], ["BackgroundTransparency"] = 1}]
       24 GETIMPORT                        R10 K14 [UDim2.fromScale]
       26 LOADN                            R11 1
       27 LOADN                            R12 1
       28 CALL                             R10 2 1
       29 SETTABLEKS                       R10 R9 K8 ["Size"]
       31 DUPTABLE                         R10 K18 [{"Layout", "SoundEffectTab", "MusicTab"}]
       32 GETUPVAL                         R11 0
       33 GETTABLEKS                       R11 R11 K6 ["createElement"]
       35 LOADK                            R12 K19 ["UIListLayout"]
       36 DUPTABLE                         R13 K24 [{"FillDirection", "SortOrder", "VerticalAlignment", "HorizontalAlignment"}]
       37 GETIMPORT                        R14 K27 [Enum.FillDirection.Horizontal]
       39 SETTABLEKS                       R14 R13 K20 ["FillDirection"]
       41 GETIMPORT                        R14 K29 [Enum.SortOrder.LayoutOrder]
       43 SETTABLEKS                       R14 R13 K21 ["SortOrder"]
       45 GETIMPORT                        R14 K31 [Enum.VerticalAlignment.Center]
       47 SETTABLEKS                       R14 R13 K22 ["VerticalAlignment"]
       49 GETIMPORT                        R14 K32 [Enum.HorizontalAlignment.Center]
       51 SETTABLEKS                       R14 R13 K23 ["HorizontalAlignment"]
       53 CALL                             R11 2 1
       54 SETTABLEKS                       R11 R10 K15 ["Layout"]
       56 MOVE                             R11 R6
       57 GETUPVAL                         R12 2
       58 GETTABLEKS                       R12 R12 K33 ["SOUND_EFFECTS"]
       60 GETUPVAL                         R13 3
       61 GETTABLEKS                       R13 R13 K34 ["SOUND_EFFECT_ICON"]
       63 LOADN                            R14 1
       64 CALL                             R11 3 1
       65 SETTABLEKS                       R11 R10 K16 ["SoundEffectTab"]
       67 MOVE                             R11 R6
       68 GETUPVAL                         R12 2
       69 GETTABLEKS                       R12 R12 K35 ["MUSIC"]
       71 GETUPVAL                         R13 3
       72 GETTABLEKS                       R13 R13 K36 ["MUSIC_ICON"]
       74 LOADN                            R14 2
       75 CALL                             R11 3 1
       76 SETTABLEKS                       R11 R10 K17 ["MusicTab"]
       78 CALL                             R7 3 -1
       79 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Roact"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R0 K9 ["Src"]
       21 GETTABLEKS                       R4 R4 K10 ["Util"]
       23 GETTABLEKS                       R5 R3 K11 ["ContextServices"]
       25 GETTABLEKS                       R6 R5 K12 ["withContext"]
       27 GETIMPORT                        R7 K6 [require]
       29 GETTABLEKS                       R8 R4 K13 ["Constants"]
       31 CALL                             R7 1 1
       32 GETIMPORT                        R8 K6 [require]
       34 GETTABLEKS                       R9 R0 K9 ["Src"]
       36 GETTABLEKS                       R9 R9 K14 ["Types"]
       38 GETTABLEKS                       R9 R9 K15 ["Category"]
       40 CALL                             R8 1 1
       41 GETIMPORT                        R9 K6 [require]
       43 GETTABLEKS                       R10 R0 K9 ["Src"]
       45 GETTABLEKS                       R10 R10 K10 ["Util"]
       47 GETTABLEKS                       R10 R10 K16 ["Images"]
       49 CALL                             R9 1 1
       50 GETTABLEKS                       R10 R2 K17 ["PureComponent"]
       52 LOADK                            R12 K18 ["AudioTabs"]
       53 NAMECALL                         R10 R10 K19 ["extend"]
       55 CALL                             R10 2 1
       56 DUPCLOSURE                       R11 K20 [PROTO_0]
       57 SETTABLEKS                       R11 R10 K21 ["init"]
       59 DUPCLOSURE                       R11 K22 [PROTO_3]
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R9
       64 SETTABLEKS                       R11 R10 K23 ["render"]
       66 MOVE                             R11 R6
       67 DUPTABLE                         R12 K26 [{"Stylizer", "Localization"}]
       68 GETTABLEKS                       R13 R5 K24 ["Stylizer"]
       70 SETTABLEKS                       R13 R12 K24 ["Stylizer"]
       72 GETTABLEKS                       R13 R5 K25 ["Localization"]
       74 SETTABLEKS                       R13 R12 K25 ["Localization"]
       76 CALL                             R11 1 1
       77 MOVE                             R12 R10
       78 CALL                             R11 1 1
       79 MOVE                             R10 R11
       80 RETURN                           R10 1
