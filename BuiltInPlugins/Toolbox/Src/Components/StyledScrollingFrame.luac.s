PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["AutomaticCanvasSize"]
        6 GETTABLEKS                       R4 R1 K3 ["Position"]
        8 JUMPIF                           R4 ; [+7]
        9 GETIMPORT                        R4 K6 [UDim2.new]
       11 LOADN                            R5 0
       12 LOADN                            R6 0
       13 LOADN                            R7 0
       14 LOADN                            R8 0
       15 CALL                             R4 4 1
       16 GETTABLEKS                       R5 R1 K7 ["Size"]
       18 JUMPIF                           R5 ; [+5]
       19 GETIMPORT                        R5 K9 [UDim2.fromScale]
       21 LOADN                            R6 1
       22 LOADN                            R7 1
       23 CALL                             R5 2 1
       24 GETTABLEKS                       R6 R1 K10 ["CanvasSize"]
       26 JUMPIF                           R6 ; [+5]
       27 GETIMPORT                        R6 K9 [UDim2.fromScale]
       29 LOADN                            R7 1
       30 LOADN                            R8 1
       31 CALL                             R6 2 1
       32 GETTABLEKS                       R8 R1 K12 ["LayoutOrder"]
       34 ORK                              R7 R8 K11 [1]
       35 GETTABLEKS                       R9 R1 K13 ["ZIndex"]
       37 ORK                              R8 R9 K11 [1]
       38 GETTABLEKS                       R10 R1 K14 ["Visible"]
       40 JUMPIFEQKNIL                     R10 ; [+4]
       42 GETTABLEKS                       R9 R1 K14 ["Visible"]
       44 JUMPIF                           R9 ; [+6]
       45 GETTABLEKS                       R10 R1 K14 ["Visible"]
       47 JUMPIFEQKNIL                     R10 ; [+2]
       49 LOADB                            R9 0 +1
       50 LOADB                            R9 1
       51 GETTABLEKS                       R10 R1 K15 ["onScroll"]
       53 GETTABLEKS                       R11 R1 K16 ["ForwardRef"]
       55 GETUPVAL                         R13 0
       56 GETTABLEKS                       R13 R13 K17 ["Children"]
       58 GETTABLE                         R12 R1 R13
       59 GETTABLEKS                       R13 R1 K18 ["scrollingEnabled"]
       61 GETTABLEKS                       R14 R2 K19 ["scrollingFrame"]
       63 GETTABLEKS                       R15 R1 K20 ["BackgroundColor"]
       65 JUMPIF                           R15 ; [+2]
       66 GETTABLEKS                       R15 R14 K21 ["scrollbarBackgroundColor"]
       68 GETUPVAL                         R16 0
       69 GETTABLEKS                       R16 R16 K22 ["createElement"]
       71 LOADK                            R17 K23 ["ImageButton"]
       72 DUPTABLE                         R18 K27 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"], ["ZIndex"], ["Visible"], ["AutoButtonColor"] = False}]
       73 SETTABLEKS                       R4 R18 K3 ["Position"]
       75 SETTABLEKS                       R5 R18 K7 ["Size"]
       77 SETTABLEKS                       R7 R18 K12 ["LayoutOrder"]
       79 SETTABLEKS                       R8 R18 K13 ["ZIndex"]
       81 SETTABLEKS                       R9 R18 K14 ["Visible"]
       83 DUPTABLE                         R19 K30 [{"ScrollBarBackground", "ScrollingFrame"}]
       84 GETUPVAL                         R20 0
       85 GETTABLEKS                       R20 R20 K22 ["createElement"]
       87 LOADK                            R21 K31 ["Frame"]
       88 DUPTABLE                         R22 K36 [{["AnchorPoint"], ["Position"], ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"]}]
       89 GETIMPORT                        R23 K38 [Vector2.new]
       91 LOADN                            R24 1
       92 LOADN                            R25 0
       93 CALL                             R23 2 1
       94 SETTABLEKS                       R23 R22 K32 ["AnchorPoint"]
       96 GETIMPORT                        R23 K9 [UDim2.fromScale]
       98 LOADN                            R24 1
       99 LOADN                            R25 0
      100 CALL                             R23 2 1
      101 SETTABLEKS                       R23 R22 K3 ["Position"]
      103 GETIMPORT                        R23 K6 [UDim2.new]
      105 LOADN                            R24 0
      106 GETUPVAL                         R25 1
      107 GETTABLEKS                       R25 R25 K39 ["SCROLLBAR_BACKGROUND_THICKNESS"]
      109 LOADN                            R26 1
      110 LOADN                            R27 0
      111 CALL                             R23 4 1
      112 SETTABLEKS                       R23 R22 K7 ["Size"]
      114 SETTABLEKS                       R15 R22 K35 ["BackgroundColor3"]
      116 CALL                             R20 2 1
      117 SETTABLEKS                       R20 R19 K28 ["ScrollBarBackground"]
      119 GETUPVAL                         R20 0
      120 GETTABLEKS                       R20 R20 K22 ["createElement"]
      122 LOADK                            R21 K29 ["ScrollingFrame"]
      123 NEWTABLE                         R22 32 0
      125 GETIMPORT                        R23 K6 [UDim2.new]
      127 LOADN                            R24 0
      128 LOADN                            R25 0
      129 LOADN                            R26 0
      130 LOADN                            R27 0
      131 CALL                             R23 4 1
      132 SETTABLEKS                       R23 R22 K3 ["Position"]
      134 GETIMPORT                        R23 K6 [UDim2.new]
      136 LOADN                            R24 1
      137 GETUPVAL                         R26 1
      138 GETTABLEKS                       R26 R26 K40 ["SCROLLBAR_PADDING"]
      140 MINUS                            R25 R26
      141 LOADN                            R26 1
      142 LOADN                            R27 0
      143 CALL                             R23 4 1
      144 SETTABLEKS                       R23 R22 K7 ["Size"]
      146 SETTABLEKS                       R6 R22 K10 ["CanvasSize"]
      148 LOADN                            R23 0
      149 SETTABLEKS                       R23 R22 K33 ["BorderSizePixel"]
      151 LOADN                            R23 1
      152 SETTABLEKS                       R23 R22 K24 ["BackgroundTransparency"]
      154 GETUPVAL                         R23 1
      155 GETTABLEKS                       R23 R23 K41 ["SCROLLBAR_THICKNESS"]
      157 SETTABLEKS                       R23 R22 K42 ["ScrollBarThickness"]
      159 LOADN                            R23 2
      160 SETTABLEKS                       R23 R22 K13 ["ZIndex"]
      162 GETUPVAL                         R23 2
      163 GETTABLEKS                       R23 R23 K43 ["SCROLLBAR_TOP_IMAGE"]
      165 SETTABLEKS                       R23 R22 K44 ["TopImage"]
      167 GETUPVAL                         R23 2
      168 GETTABLEKS                       R23 R23 K45 ["SCROLLBAR_MIDDLE_IMAGE"]
      170 SETTABLEKS                       R23 R22 K46 ["MidImage"]
      172 GETUPVAL                         R23 2
      173 GETTABLEKS                       R23 R23 K47 ["SCROLLBAR_BOTTOM_IMAGE"]
      175 SETTABLEKS                       R23 R22 K48 ["BottomImage"]
      177 GETTABLEKS                       R23 R14 K49 ["scrollbarImageColor"]
      179 SETTABLEKS                       R23 R22 K50 ["ScrollBarImageColor3"]
      181 SETTABLEKS                       R13 R22 K51 ["ScrollingEnabled"]
      183 GETIMPORT                        R23 K55 [Enum.ElasticBehavior.Always]
      185 SETTABLEKS                       R23 R22 K53 ["ElasticBehavior"]
      187 GETIMPORT                        R23 K58 [Enum.ScrollingDirection.Y]
      189 SETTABLEKS                       R23 R22 K56 ["ScrollingDirection"]
      191 GETUPVAL                         R23 0
      192 GETTABLEKS                       R23 R23 K59 ["Change"]
      194 GETTABLEKS                       R23 R23 K60 ["AbsoluteSize"]
      196 GETTABLEKS                       R24 R1 K61 ["OnAbsoluteSizeChanged"]
      198 SETTABLE                         R24 R22 R23
      199 GETUPVAL                         R23 0
      200 GETTABLEKS                       R23 R23 K59 ["Change"]
      202 GETTABLEKS                       R23 R23 K62 ["CanvasPosition"]
      204 SETTABLE                         R10 R22 R23
      205 GETUPVAL                         R23 0
      206 GETTABLEKS                       R23 R23 K63 ["Ref"]
      208 SETTABLE                         R11 R22 R23
      209 SETTABLEKS                       R3 R22 K2 ["AutomaticCanvasSize"]
      211 MOVE                             R23 R12
      212 CALL                             R20 3 1
      213 SETTABLEKS                       R20 R19 K29 ["ScrollingFrame"]
      215 CALL                             R16 3 -1
      216 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Framework"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K5 [require]
       23 GETTABLEKS                       R5 R0 K8 ["Src"]
       25 GETTABLEKS                       R5 R5 K9 ["Util"]
       27 GETTABLEKS                       R5 R5 K10 ["Constants"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K5 [require]
       32 GETTABLEKS                       R6 R0 K8 ["Src"]
       34 GETTABLEKS                       R6 R6 K9 ["Util"]
       36 GETTABLEKS                       R6 R6 K11 ["Images"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R3 K12 ["ContextServices"]
       41 GETTABLEKS                       R7 R6 K13 ["withContext"]
       43 GETTABLEKS                       R8 R3 K14 ["Wrappers"]
       45 GETTABLEKS                       R8 R8 K15 ["withForwardRef"]
       47 GETTABLEKS                       R9 R2 K16 ["PureComponent"]
       49 LOADK                            R11 K17 ["StyledScrollingFrame"]
       50 NAMECALL                         R9 R9 K18 ["extend"]
       52 CALL                             R9 2 1
       53 DUPCLOSURE                       R10 K19 [PROTO_0]
       54 CAPTURE                          VAL R2
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R5
       57 SETTABLEKS                       R10 R9 K20 ["render"]
       59 MOVE                             R10 R7
       60 DUPTABLE                         R11 K22 [{"Stylizer"}]
       61 GETTABLEKS                       R12 R6 K21 ["Stylizer"]
       63 SETTABLEKS                       R12 R11 K21 ["Stylizer"]
       65 CALL                             R10 1 1
       66 MOVE                             R11 R9
       67 CALL                             R10 1 1
       68 MOVE                             R9 R10
       69 MOVE                             R10 R8
       70 MOVE                             R11 R9
       71 CALL                             R10 1 1
       72 MOVE                             R9 R10
       73 RETURN                           R9 1
