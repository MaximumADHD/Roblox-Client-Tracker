PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnAbsoluteSizeChanged"]
        3 GETTABLEKS                       R2 R0 K1 ["AbsoluteSize"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["setToolIndex"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R4 K2 [Vector2.new]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K3 ["CellSize"]
        5 GETTABLEKS                       R5 R5 K4 ["X"]
        7 GETTABLEKS                       R5 R5 K5 ["Offset"]
        9 GETUPVAL                         R6 0
       10 GETTABLEKS                       R6 R6 K3 ["CellSize"]
       12 GETTABLEKS                       R6 R6 K6 ["Y"]
       14 GETTABLEKS                       R6 R6 K5 ["Offset"]
       16 CALL                             R4 2 1
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R7 R0 K7 ["name"]
       20 GETUPVAL                         R8 0
       21 GETTABLEKS                       R8 R8 K8 ["TextSize"]
       23 GETIMPORT                        R9 K12 [Enum.Font.SourceSans]
       25 MOVE                             R10 R4
       26 NAMECALL                         R5 R5 K13 ["GetTextSize"]
       28 CALL                             R5 5 1
       29 GETTABLEKS                       R7 R5 K4 ["X"]
       31 GETUPVAL                         R8 0
       32 GETTABLEKS                       R8 R8 K14 ["OverflowThreshold"]
       34 JUMPIFNOTLT                      R8 R7 ; [+5]
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K15 ["OverflowTextSize"]
       39 JUMP                             ; [+3]
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K8 ["TextSize"]
       43 DUPTABLE                         R7 K24 [{"Icon", "Id", "Key", "Name", "OnClick", "Position", "Selected", "Size", "TextSize"}]
       44 GETTABLEKS                       R8 R0 K25 ["icon"]
       46 SETTABLEKS                       R8 R7 K16 ["Icon"]
       48 GETTABLEKS                       R8 R0 K26 ["id"]
       50 SETTABLEKS                       R8 R7 K17 ["Id"]
       52 SETTABLEKS                       R1 R7 K18 ["Key"]
       54 GETTABLEKS                       R8 R0 K7 ["name"]
       56 SETTABLEKS                       R8 R7 K19 ["Name"]
       58 NEWCLOSURE                       R8 P0
       59 CAPTURE                          UPVAL U2
       60 SETTABLEKS                       R8 R7 K20 ["OnClick"]
       62 SETTABLEKS                       R2 R7 K21 ["Position"]
       64 GETUPVAL                         R8 3
       65 GETTABLEKS                       R8 R8 K27 ["ToolIndex"]
       67 SETTABLEKS                       R8 R7 K22 ["Selected"]
       69 SETTABLEKS                       R3 R7 K23 ["Size"]
       71 SETTABLEKS                       R6 R7 K8 ["TextSize"]
       73 RETURN                           R7 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["Key"]
        3 NAMECALL                         R1 R1 K1 ["setTabIndex"]
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Toolbar"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["new"]
        8 CALL                             R2 0 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K1 ["use"]
       12 CALL                             R3 0 1
       13 GETUPVAL                         R4 3
       14 MOVE                             R5 R3
       15 CALL                             R4 1 1
       16 NEWTABLE                         R5 0 0
       18 GETTABLEKS                       R6 R4 K3 ["Tools"]
       20 LOADNIL                          R7
       21 LOADNIL                          R8
       22 FORGPREP                         R6
       23 DUPTABLE                         R11 K7 [{"icon", "name", "id"}]
       24 DUPTABLE                         R12 K10 [{"Image", "Size"}]
       25 GETIMPORT                        R13 K13 [string.format]
       27 GETTABLEKS                       R14 R10 K4 ["icon"]
       29 GETTABLEKS                       R14 R14 K8 ["Image"]
       31 GETTABLEKS                       R15 R1 K14 ["StudioTheme"]
       33 CALL                             R13 2 1
       34 SETTABLEKS                       R13 R12 K8 ["Image"]
       36 GETTABLEKS                       R13 R1 K15 ["IconSize"]
       38 SETTABLEKS                       R13 R12 K9 ["Size"]
       40 SETTABLEKS                       R12 R11 K4 ["icon"]
       42 GETTABLEKS                       R12 R10 K5 ["name"]
       44 SETTABLEKS                       R12 R11 K5 ["name"]
       46 GETTABLEKS                       R12 R10 K6 ["id"]
       48 SETTABLEKS                       R12 R11 K6 ["id"]
       50 SETTABLE                         R11 R5 R9
       51 FORGLOOP                         R6 2 ; [-29]
       53 NEWCLOSURE                       R6 P0
       54 CAPTURE                          VAL R0
       55 NEWCLOSURE                       R7 P1
       56 CAPTURE                          VAL R1
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R4
       60 NEWCLOSURE                       R8 P2
       61 CAPTURE                          VAL R3
       62 GETUPVAL                         R9 5
       63 GETTABLEKS                       R9 R9 K16 ["createElement"]
       65 GETUPVAL                         R10 6
       66 NEWTABLE                         R11 8 0
       68 GETIMPORT                        R12 K20 [Enum.AutomaticSize.Y]
       70 SETTABLEKS                       R12 R11 K18 ["AutomaticSize"]
       72 GETIMPORT                        R12 K23 [Enum.HorizontalAlignment.Left]
       74 SETTABLEKS                       R12 R11 K21 ["HorizontalAlignment"]
       76 GETIMPORT                        R12 K26 [Enum.FillDirection.Vertical]
       78 SETTABLEKS                       R12 R11 K27 ["Layout"]
       80 GETTABLEKS                       R12 R0 K28 ["LayoutOrder"]
       82 SETTABLEKS                       R12 R11 K28 ["LayoutOrder"]
       84 GETIMPORT                        R12 K31 [Enum.VerticalAlignment.Top]
       86 SETTABLEKS                       R12 R11 K29 ["VerticalAlignment"]
       88 GETUPVAL                         R12 5
       89 GETTABLEKS                       R12 R12 K32 ["Change"]
       91 GETTABLEKS                       R12 R12 K33 ["AbsoluteSize"]
       93 SETTABLE                         R6 R11 R12
       94 DUPTABLE                         R12 K35 [{"Category", "Tools"}]
       95 GETUPVAL                         R13 5
       96 GETTABLEKS                       R13 R13 K16 ["createElement"]
       98 GETUPVAL                         R14 6
       99 DUPTABLE                         R15 K37 [{"AutomaticSize", "BackgroundColor", "LayoutOrder", "Size"}]
      100 GETIMPORT                        R16 K20 [Enum.AutomaticSize.Y]
      102 SETTABLEKS                       R16 R15 K18 ["AutomaticSize"]
      104 GETTABLEKS                       R16 R1 K38 ["TabBackgroundColor"]
      106 SETTABLEKS                       R16 R15 K36 ["BackgroundColor"]
      108 NAMECALL                         R16 R2 K39 ["getNextOrder"]
      110 CALL                             R16 1 1
      111 SETTABLEKS                       R16 R15 K28 ["LayoutOrder"]
      113 GETIMPORT                        R16 K42 [UDim2.fromScale]
      115 LOADN                            R17 1
      116 LOADN                            R18 0
      117 CALL                             R16 2 1
      118 SETTABLEKS                       R16 R15 K9 ["Size"]
      120 DUPTABLE                         R16 K44 [{"Tabs"}]
      121 GETUPVAL                         R17 5
      122 GETTABLEKS                       R17 R17 K16 ["createElement"]
      124 GETUPVAL                         R18 7
      125 DUPTABLE                         R19 K47 [{"LayoutOrder", "OnTabSelected", "SelectedTab", "Tabs"}]
      126 NAMECALL                         R20 R2 K39 ["getNextOrder"]
      128 CALL                             R20 1 1
      129 SETTABLEKS                       R20 R19 K28 ["LayoutOrder"]
      131 SETTABLEKS                       R8 R19 K45 ["OnTabSelected"]
      133 GETTABLEKS                       R20 R4 K48 ["TabIndex"]
      135 SETTABLEKS                       R20 R19 K46 ["SelectedTab"]
      137 GETTABLEKS                       R20 R4 K43 ["Tabs"]
      139 SETTABLEKS                       R20 R19 K43 ["Tabs"]
      141 CALL                             R17 2 1
      142 SETTABLEKS                       R17 R16 K43 ["Tabs"]
      144 CALL                             R13 3 1
      145 SETTABLEKS                       R13 R12 K34 ["Category"]
      147 GETUPVAL                         R13 5
      148 GETTABLEKS                       R13 R13 K16 ["createElement"]
      150 GETUPVAL                         R14 6
      151 DUPTABLE                         R15 K49 [{"AutomaticSize", "LayoutOrder", "Size"}]
      152 GETIMPORT                        R16 K20 [Enum.AutomaticSize.Y]
      154 SETTABLEKS                       R16 R15 K18 ["AutomaticSize"]
      156 NAMECALL                         R16 R2 K39 ["getNextOrder"]
      158 CALL                             R16 1 1
      159 SETTABLEKS                       R16 R15 K28 ["LayoutOrder"]
      161 GETIMPORT                        R16 K42 [UDim2.fromScale]
      163 LOADN                            R17 1
      164 LOADN                            R18 0
      165 CALL                             R16 2 1
      166 SETTABLEKS                       R16 R15 K9 ["Size"]
      168 DUPTABLE                         R16 K51 [{"Grid"}]
      169 GETUPVAL                         R17 5
      170 GETTABLEKS                       R17 R17 K16 ["createElement"]
      172 GETUPVAL                         R18 8
      173 DUPTABLE                         R19 K58 [{"AutomaticSize", "Cells", "CellComponent", "CellPadding", "CellSize", "GetCellProps", "ScrollingDirection", "Size"}]
      174 GETIMPORT                        R20 K20 [Enum.AutomaticSize.Y]
      176 SETTABLEKS                       R20 R19 K18 ["AutomaticSize"]
      178 SETTABLEKS                       R5 R19 K52 ["Cells"]
      180 GETUPVAL                         R20 9
      181 SETTABLEKS                       R20 R19 K53 ["CellComponent"]
      183 GETTABLEKS                       R20 R1 K54 ["CellPadding"]
      185 SETTABLEKS                       R20 R19 K54 ["CellPadding"]
      187 GETTABLEKS                       R20 R1 K55 ["CellSize"]
      189 SETTABLEKS                       R20 R19 K55 ["CellSize"]
      191 SETTABLEKS                       R7 R19 K56 ["GetCellProps"]
      193 GETIMPORT                        R20 K59 [Enum.ScrollingDirection.Y]
      195 SETTABLEKS                       R20 R19 K57 ["ScrollingDirection"]
      197 GETIMPORT                        R20 K42 [UDim2.fromScale]
      199 LOADN                            R21 1
      200 LOADN                            R22 0
      201 CALL                             R20 2 1
      202 SETTABLEKS                       R20 R19 K9 ["Size"]
      204 CALL                             R17 2 1
      205 SETTABLEKS                       R17 R16 K50 ["Grid"]
      207 CALL                             R13 3 1
      208 SETTABLEKS                       R13 R12 K3 ["Tools"]
      210 CALL                             R9 3 -1
      211 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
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
       21 GETTABLEKS                       R3 R1 K9 ["ContextServices"]
       23 GETTABLEKS                       R3 R3 K10 ["Stylizer"]
       25 GETTABLEKS                       R4 R1 K11 ["Util"]
       27 GETTABLEKS                       R4 R4 K12 ["LayoutOrderIterator"]
       29 GETIMPORT                        R5 K5 [require]
       31 GETIMPORT                        R6 K1 [script]
       33 GETTABLEKS                       R6 R6 K13 ["Tile"]
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R1 K14 ["UI"]
       38 GETTABLEKS                       R7 R6 K15 ["Grid"]
       40 GETTABLEKS                       R8 R6 K16 ["Pane"]
       42 GETTABLEKS                       R9 R6 K17 ["Tabs"]
       44 GETIMPORT                        R10 K5 [require]
       46 GETTABLEKS                       R11 R0 K18 ["Src"]
       48 GETTABLEKS                       R11 R11 K19 ["Controllers"]
       50 GETTABLEKS                       R11 R11 K20 ["ToolController"]
       52 CALL                             R10 1 1
       53 GETIMPORT                        R11 K5 [require]
       55 GETTABLEKS                       R12 R0 K18 ["Src"]
       57 GETTABLEKS                       R12 R12 K21 ["Hooks"]
       59 GETTABLEKS                       R12 R12 K22 ["useToolbar"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K5 [require]
       64 GETTABLEKS                       R13 R0 K18 ["Src"]
       66 GETTABLEKS                       R13 R13 K23 ["Resources"]
       68 GETTABLEKS                       R13 R13 K24 ["Theme"]
       70 CALL                             R12 1 1
       71 GETIMPORT                        R13 K26 [game]
       73 LOADK                            R15 K27 ["TextService"]
       74 NAMECALL                         R13 R13 K28 ["GetService"]
       76 CALL                             R13 2 1
       77 DUPCLOSURE                       R14 K29 [PROTO_4]
       78 CAPTURE                          VAL R3
       79 CAPTURE                          VAL R4
       80 CAPTURE                          VAL R10
       81 CAPTURE                          VAL R11
       82 CAPTURE                          VAL R13
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R8
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R7
       87 CAPTURE                          VAL R5
       88 RETURN                           R14 1
