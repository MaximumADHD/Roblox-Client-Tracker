PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R2 K2 ["TableHeader"]
        6 NEWTABLE                         R3 0 0
        8 GETIMPORT                        R4 K4 [ipairs]
       10 GETTABLEKS                       R5 R1 K5 ["Groups"]
       12 CALL                             R4 1 3
       13 FORGPREP_INEXT                   R4
       14 GETTABLEKS                       R9 R8 K6 ["Name"]
       16 GETTABLEKS                       R10 R8 K6 ["Name"]
       18 GETUPVAL                         R11 0
       19 GETTABLEKS                       R11 R11 K7 ["createElement"]
       21 GETUPVAL                         R12 1
       22 DUPTABLE                         R13 K13 [{["Size"], ["Style"] = "GroupLabel", ["StyleModifier"], ["LayoutOrder"]}]
       23 GETUPVAL                         R14 2
       24 GETTABLEKS                       R14 R14 K14 ["GridHeaderLabelSize"]
       26 SETTABLEKS                       R14 R13 K8 ["Size"]
       28 GETTABLEKS                       R15 R8 K6 ["Name"]
       30 GETTABLEKS                       R16 R1 K15 ["ColHovered"]
       32 JUMPIFNOTEQ                      R15 R16 ; [+5]
       34 GETUPVAL                         R14 3
       35 GETTABLEKS                       R14 R14 K16 ["Hover"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R14
       39 SETTABLEKS                       R14 R13 K11 ["StyleModifier"]
       41 GETTABLEKS                       R16 R1 K5 ["Groups"]
       43 LENGTH                           R15 R16
       44 SUB                              R14 R15 R7
       45 SETTABLEKS                       R14 R13 K12 ["LayoutOrder"]
       47 DUPTABLE                         R14 K18 [{"TextLabel"}]
       48 GETUPVAL                         R15 0
       49 GETTABLEKS                       R15 R15 K7 ["createElement"]
       51 GETUPVAL                         R16 4
       52 DUPTABLE                         R17 K23 [{["Style"] = "GroupLabel", ["TextWrapped"] = True, ["TextTruncate"], ["Size"], ["Text"]}]
       53 GETIMPORT                        R18 K26 [Enum.TextTruncate.AtEnd]
       55 SETTABLEKS                       R18 R17 K21 ["TextTruncate"]
       57 GETIMPORT                        R18 K29 [UDim2.fromScale]
       59 LOADN                            R19 1
       60 LOADN                            R20 1
       61 CALL                             R18 2 1
       62 SETTABLEKS                       R18 R17 K8 ["Size"]
       64 SETTABLEKS                       R9 R17 K22 ["Text"]
       66 CALL                             R15 2 1
       67 SETTABLEKS                       R15 R14 K17 ["TextLabel"]
       69 CALL                             R11 3 1
       70 SETTABLE                         R11 R3 R10
       71 FORGLOOP                         R4 2 [inext] ; [-58]
       73 GETUPVAL                         R4 0
       74 GETTABLEKS                       R4 R4 K7 ["createElement"]
       76 GETUPVAL                         R5 1
       77 DUPTABLE                         R6 K34 [{["Size"], ["LayoutOrder"], ["Layout"], ["Padding"], ["Spacing"] = -1}]
       78 GETIMPORT                        R7 K36 [UDim2.new]
       80 LOADN                            R8 1
       81 LOADN                            R9 0
       82 LOADN                            R10 0
       83 GETUPVAL                         R11 2
       84 GETTABLEKS                       R11 R11 K37 ["GroupRowHeight"]
       86 CALL                             R7 4 1
       87 SETTABLEKS                       R7 R6 K8 ["Size"]
       89 GETTABLEKS                       R7 R1 K12 ["LayoutOrder"]
       91 SETTABLEKS                       R7 R6 K12 ["LayoutOrder"]
       93 GETIMPORT                        R7 K40 [Enum.FillDirection.Horizontal]
       95 SETTABLEKS                       R7 R6 K30 ["Layout"]
       97 GETTABLEKS                       R7 R2 K31 ["Padding"]
       99 SETTABLEKS                       R7 R6 K31 ["Padding"]
      101 DUPTABLE                         R7 K43 [{"GroupCountDisplay", "Headers"}]
      102 GETUPVAL                         R8 0
      103 GETTABLEKS                       R8 R8 K7 ["createElement"]
      105 GETUPVAL                         R9 5
      106 DUPTABLE                         R10 K46 [{["GroupCount"], ["LayoutOrder"] = 1}]
      107 GETTABLEKS                       R12 R1 K5 ["Groups"]
      109 LENGTH                           R11 R12
      110 SETTABLEKS                       R11 R10 K44 ["GroupCount"]
      112 CALL                             R8 2 1
      113 SETTABLEKS                       R8 R7 K41 ["GroupCountDisplay"]
      115 GETUPVAL                         R8 0
      116 GETTABLEKS                       R8 R8 K7 ["createElement"]
      118 GETUPVAL                         R9 6
      119 DUPTABLE                         R10 K55 [{["Size"], ["AutomaticCanvasSize"], ["CanvasPosition"], ["ScrollingDirection"], ["Layout"], ["Padding"], ["LayoutOrder"] = 2, ["ScrollBarThickness"] = 0, ["ScrollingEnabled"] = False}]
      120 GETTABLEKS                       R11 R2 K56 ["ScrollingFrameSize"]
      122 SETTABLEKS                       R11 R10 K8 ["Size"]
      124 GETIMPORT                        R11 K59 [Enum.AutomaticSize.XY]
      126 SETTABLEKS                       R11 R10 K47 ["AutomaticCanvasSize"]
      128 GETIMPORT                        R11 K61 [Vector2.new]
      130 GETTABLEKS                       R12 R1 K62 ["ScrollPositionX"]
      132 LOADN                            R13 0
      133 CALL                             R11 2 1
      134 SETTABLEKS                       R11 R10 K48 ["CanvasPosition"]
      136 GETIMPORT                        R11 K64 [Enum.ScrollingDirection.X]
      138 SETTABLEKS                       R11 R10 K49 ["ScrollingDirection"]
      140 GETIMPORT                        R11 K40 [Enum.FillDirection.Horizontal]
      142 SETTABLEKS                       R11 R10 K30 ["Layout"]
      144 GETTABLEKS                       R11 R2 K65 ["ScrollingFramePadding"]
      146 SETTABLEKS                       R11 R10 K31 ["Padding"]
      148 MOVE                             R11 R3
      149 CALL                             R8 3 1
      150 SETTABLEKS                       R8 R7 K42 ["Headers"]
      152 CALL                             R4 3 -1
      153 RETURN                           R4 -1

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
       25 GETTABLEKS                       R4 R2 K9 ["UI"]
       27 GETTABLEKS                       R5 R4 K10 ["Pane"]
       29 GETTABLEKS                       R6 R4 K11 ["ScrollingFrame"]
       31 GETTABLEKS                       R7 R4 K12 ["TextLabel"]
       33 GETTABLEKS                       R8 R2 K13 ["Util"]
       35 GETTABLEKS                       R8 R8 K14 ["StyleModifier"]
       37 GETIMPORT                        R9 K4 [require]
       39 GETIMPORT                        R10 K1 [script]
       41 GETTABLEKS                       R10 R10 K2 ["Parent"]
       43 GETTABLEKS                       R10 R10 K2 ["Parent"]
       45 GETTABLEKS                       R10 R10 K15 ["Constants"]
       47 CALL                             R9 1 1
       48 GETIMPORT                        R10 K4 [require]
       50 GETIMPORT                        R11 K1 [script]
       52 GETTABLEKS                       R11 R11 K2 ["Parent"]
       54 GETTABLEKS                       R11 R11 K16 ["GroupCountDisplay"]
       56 CALL                             R10 1 1
       57 GETTABLEKS                       R11 R1 K17 ["Component"]
       59 LOADK                            R13 K18 ["TableHeader"]
       60 NAMECALL                         R11 R11 K19 ["extend"]
       62 CALL                             R11 2 1
       63 DUPCLOSURE                       R12 K20 [PROTO_0]
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R5
       66 CAPTURE                          VAL R9
       67 CAPTURE                          VAL R8
       68 CAPTURE                          VAL R7
       69 CAPTURE                          VAL R10
       70 CAPTURE                          VAL R6
       71 SETTABLEKS                       R12 R11 K21 ["render"]
       73 GETTABLEKS                       R12 R3 K22 ["withContext"]
       75 DUPTABLE                         R13 K24 [{"Stylizer"}]
       76 GETTABLEKS                       R14 R3 K23 ["Stylizer"]
       78 SETTABLEKS                       R14 R13 K23 ["Stylizer"]
       80 CALL                             R12 1 1
       81 MOVE                             R13 R11
       82 CALL                             R12 1 1
       83 MOVE                             R11 R12
       84 RETURN                           R11 1
