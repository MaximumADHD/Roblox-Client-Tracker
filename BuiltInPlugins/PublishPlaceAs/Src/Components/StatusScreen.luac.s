PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 LOADK                            R4 K3 ["Frame"]
        8 DUPTABLE                         R5 K8 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
        9 GETIMPORT                        R6 K11 [UDim2.fromScale]
       11 LOADN                            R7 1
       12 LOADN                            R8 1
       13 CALL                             R6 2 1
       14 SETTABLEKS                       R6 R5 K4 ["Size"]
       16 GETTABLEKS                       R6 R2 K12 ["backgroundColor"]
       18 SETTABLEKS                       R6 R5 K5 ["BackgroundColor3"]
       20 DUPTABLE                         R6 K15 [{"Body", "Footer"}]
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K2 ["createElement"]
       24 LOADK                            R8 K16 ["ScrollingFrame"]
       25 DUPTABLE                         R9 K24 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["CanvasSize"], ["AutomaticCanvasSize"], ["ScrollingDirection"], ["ScrollBarThickness"] = 6}]
       26 GETIMPORT                        R10 K26 [UDim2.new]
       28 LOADN                            R11 1
       29 LOADN                            R12 0
       30 LOADN                            R13 1
       31 GETTABLEKS                       R15 R2 K27 ["FOOTER_HEIGHT"]
       33 MINUS                            R14 R15
       34 CALL                             R10 4 1
       35 SETTABLEKS                       R10 R9 K4 ["Size"]
       37 GETIMPORT                        R10 K26 [UDim2.new]
       39 CALL                             R10 0 1
       40 SETTABLEKS                       R10 R9 K19 ["CanvasSize"]
       42 GETIMPORT                        R10 K31 [Enum.AutomaticSize.Y]
       44 SETTABLEKS                       R10 R9 K20 ["AutomaticCanvasSize"]
       46 GETIMPORT                        R10 K32 [Enum.ScrollingDirection.Y]
       48 SETTABLEKS                       R10 R9 K21 ["ScrollingDirection"]
       50 DUPTABLE                         R10 K34 [{"Content"}]
       51 GETUPVAL                         R11 0
       52 GETTABLEKS                       R11 R11 K2 ["createElement"]
       54 LOADK                            R12 K3 ["Frame"]
       55 DUPTABLE                         R13 K36 [{["Size"], ["Position"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
       56 GETIMPORT                        R14 K26 [UDim2.new]
       58 LOADN                            R15 1
       59 LOADN                            R16 -48
       60 LOADN                            R17 0
       61 LOADN                            R18 0
       62 CALL                             R14 4 1
       63 SETTABLEKS                       R14 R13 K4 ["Size"]
       65 GETIMPORT                        R14 K38 [UDim2.fromOffset]
       67 LOADN                            R15 24
       68 LOADN                            R16 0
       69 CALL                             R14 2 1
       70 SETTABLEKS                       R14 R13 K35 ["Position"]
       72 GETIMPORT                        R14 K31 [Enum.AutomaticSize.Y]
       74 SETTABLEKS                       R14 R13 K29 ["AutomaticSize"]
       76 DUPTABLE                         R14 K42 [{"Padding", "Layout", "Children"}]
       77 GETUPVAL                         R15 0
       78 GETTABLEKS                       R15 R15 K2 ["createElement"]
       80 LOADK                            R16 K43 ["UIPadding"]
       81 DUPTABLE                         R17 K46 [{"PaddingTop", "PaddingBottom"}]
       82 GETIMPORT                        R18 K48 [UDim.new]
       84 LOADN                            R19 0
       85 LOADN                            R20 24
       86 CALL                             R18 2 1
       87 SETTABLEKS                       R18 R17 K44 ["PaddingTop"]
       89 GETIMPORT                        R18 K48 [UDim.new]
       91 LOADN                            R19 0
       92 LOADN                            R20 24
       93 CALL                             R18 2 1
       94 SETTABLEKS                       R18 R17 K45 ["PaddingBottom"]
       96 CALL                             R15 2 1
       97 SETTABLEKS                       R15 R14 K39 ["Padding"]
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R15 R15 K2 ["createElement"]
      102 LOADK                            R16 K49 ["UIListLayout"]
      103 DUPTABLE                         R17 K53 [{"FillDirection", "HorizontalAlignment", "SortOrder", "Padding"}]
      104 GETIMPORT                        R18 K55 [Enum.FillDirection.Vertical]
      106 SETTABLEKS                       R18 R17 K50 ["FillDirection"]
      108 GETIMPORT                        R18 K57 [Enum.HorizontalAlignment.Center]
      110 SETTABLEKS                       R18 R17 K51 ["HorizontalAlignment"]
      112 GETIMPORT                        R18 K59 [Enum.SortOrder.LayoutOrder]
      114 SETTABLEKS                       R18 R17 K52 ["SortOrder"]
      116 GETIMPORT                        R18 K48 [UDim.new]
      118 LOADN                            R19 0
      119 LOADN                            R20 12
      120 CALL                             R18 2 1
      121 SETTABLEKS                       R18 R17 K39 ["Padding"]
      123 CALL                             R15 2 1
      124 SETTABLEKS                       R15 R14 K40 ["Layout"]
      126 GETUPVAL                         R15 0
      127 GETTABLEKS                       R15 R15 K60 ["createFragment"]
      129 GETUPVAL                         R17 0
      130 GETTABLEKS                       R17 R17 K41 ["Children"]
      132 GETTABLE                         R16 R1 R17
      133 CALL                             R15 1 1
      134 SETTABLEKS                       R15 R14 K41 ["Children"]
      136 CALL                             R11 3 1
      137 SETTABLEKS                       R11 R10 K33 ["Content"]
      139 CALL                             R7 3 1
      140 SETTABLEKS                       R7 R6 K13 ["Body"]
      142 GETUPVAL                         R7 0
      143 GETTABLEKS                       R7 R7 K2 ["createElement"]
      145 LOADK                            R8 K3 ["Frame"]
      146 DUPTABLE                         R9 K62 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1}]
      147 GETIMPORT                        R10 K26 [UDim2.new]
      149 LOADN                            R11 1
      150 LOADN                            R12 0
      151 LOADN                            R13 0
      152 GETTABLEKS                       R14 R2 K27 ["FOOTER_HEIGHT"]
      154 CALL                             R10 4 1
      155 SETTABLEKS                       R10 R9 K4 ["Size"]
      157 GETIMPORT                        R10 K11 [UDim2.fromScale]
      159 LOADN                            R11 0
      160 LOADN                            R12 1
      161 CALL                             R10 2 1
      162 SETTABLEKS                       R10 R9 K35 ["Position"]
      164 GETIMPORT                        R10 K64 [Vector2.new]
      166 LOADN                            R11 0
      167 LOADN                            R12 1
      168 CALL                             R10 2 1
      169 SETTABLEKS                       R10 R9 K61 ["AnchorPoint"]
      171 DUPTABLE                         R10 K66 [{"Buttons"}]
      172 GETTABLEKS                       R11 R1 K14 ["Footer"]
      174 SETTABLEKS                       R11 R10 K65 ["Buttons"]
      176 CALL                             R7 3 1
      177 SETTABLEKS                       R7 R6 K14 ["Footer"]
      179 CALL                             R3 3 -1
      180 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R1 K9 ["PureComponent"]
       27 LOADK                            R6 K10 ["StatusScreen"]
       28 NAMECALL                         R4 R4 K11 ["extend"]
       30 CALL                             R4 2 1
       31 DUPCLOSURE                       R5 K12 [PROTO_0]
       32 CAPTURE                          VAL R1
       33 SETTABLEKS                       R5 R4 K13 ["render"]
       35 GETTABLEKS                       R5 R3 K14 ["withContext"]
       37 DUPTABLE                         R6 K16 [{"Stylizer"}]
       38 GETTABLEKS                       R7 R3 K15 ["Stylizer"]
       40 SETTABLEKS                       R7 R6 K15 ["Stylizer"]
       42 CALL                             R5 1 1
       43 MOVE                             R6 R4
       44 CALL                             R5 1 -1
       45 RETURN                           R5 -1
