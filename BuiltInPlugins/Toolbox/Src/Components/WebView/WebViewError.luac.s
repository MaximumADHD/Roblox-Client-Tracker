PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onWebViewRetryShown"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["reason"]
        8 GETTABLEKS                       R3 R0 K3 ["AbsoluteSize"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnRetryClicked"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R2 R0 K1 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Stylizer"]
        8 GETTABLEKS                       R3 R0 K1 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Localization"]
       12 GETTABLEKS                       R4 R0 K1 ["props"]
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          VAL R0
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K4 ["createElement"]
       20 GETUPVAL                         R7 3
       21 NEWTABLE                         R8 8 0
       23 GETTABLEKS                       R9 R2 K5 ["backgroundColor"]
       25 SETTABLEKS                       R9 R8 K6 ["BackgroundColor3"]
       27 GETIMPORT                        R9 K9 [UDim2.fromOffset]
       29 LOADN                            R10 0
       30 GETUPVAL                         R11 4
       31 CALL                             R9 2 1
       32 SETTABLEKS                       R9 R8 K10 ["Position"]
       34 GETIMPORT                        R9 K11 [UDim2.new]
       36 LOADN                            R10 1
       37 LOADN                            R11 0
       38 LOADN                            R12 1
       39 GETUPVAL                         R14 4
       40 MINUS                            R13 R14
       41 CALL                             R9 4 1
       42 SETTABLEKS                       R9 R8 K12 ["Size"]
       44 LOADN                            R9 8
       45 SETTABLEKS                       R9 R8 K13 ["Spacing"]
       47 GETIMPORT                        R9 K17 [Enum.HorizontalAlignment.Center]
       49 SETTABLEKS                       R9 R8 K15 ["HorizontalAlignment"]
       51 GETIMPORT                        R9 K19 [Enum.VerticalAlignment.Center]
       53 SETTABLEKS                       R9 R8 K18 ["VerticalAlignment"]
       55 GETIMPORT                        R9 K22 [Enum.FillDirection.Vertical]
       57 SETTABLEKS                       R9 R8 K23 ["Layout"]
       59 GETUPVAL                         R9 2
       60 GETTABLEKS                       R9 R9 K24 ["Change"]
       62 GETTABLEKS                       R9 R9 K25 ["AbsoluteSize"]
       64 SETTABLE                         R5 R8 R9
       65 DUPTABLE                         R9 K29 [{"Icon", "Text", "Button"}]
       66 GETUPVAL                         R10 5
       67 GETTABLEKS                       R10 R10 K4 ["createElement"]
       69 GETUPVAL                         R11 6
       70 DUPTABLE                         R12 K32 [{"Image", "Size", "LayoutOrder"}]
       71 GETTABLEKS                       R13 R2 K33 ["dialog"]
       73 GETTABLEKS                       R13 R13 K34 ["errorIcon"]
       75 SETTABLEKS                       R13 R12 K30 ["Image"]
       77 GETIMPORT                        R13 K9 [UDim2.fromOffset]
       79 LOADN                            R14 32
       80 LOADN                            R15 32
       81 CALL                             R13 2 1
       82 SETTABLEKS                       R13 R12 K12 ["Size"]
       84 NAMECALL                         R13 R1 K35 ["getNextOrder"]
       86 CALL                             R13 1 1
       87 SETTABLEKS                       R13 R12 K31 ["LayoutOrder"]
       89 CALL                             R10 2 1
       90 SETTABLEKS                       R10 R9 K26 ["Icon"]
       92 GETUPVAL                         R10 2
       93 GETTABLEKS                       R10 R10 K4 ["createElement"]
       95 GETUPVAL                         R11 7
       96 DUPTABLE                         R12 K42 [{["AutomaticSize"], ["Font"], ["LayoutOrder"], ["Size"], ["Text"], ["TextColor"], ["TextWrapped"] = True, ["TextXAlignment"]}]
       97 GETIMPORT                        R13 K44 [Enum.AutomaticSize.Y]
       99 SETTABLEKS                       R13 R12 K36 ["AutomaticSize"]
      101 GETIMPORT                        R13 K46 [Enum.Font.SourceSansSemibold]
      103 SETTABLEKS                       R13 R12 K37 ["Font"]
      105 NAMECALL                         R13 R1 K35 ["getNextOrder"]
      107 CALL                             R13 1 1
      108 SETTABLEKS                       R13 R12 K31 ["LayoutOrder"]
      110 GETIMPORT                        R13 K48 [UDim2.fromScale]
      112 LOADN                            R14 1
      113 LOADN                            R15 0
      114 CALL                             R13 2 1
      115 SETTABLEKS                       R13 R12 K12 ["Size"]
      117 LOADK                            R15 K49 ["General"]
      118 LOADK                            R16 K50 ["GenericError"]
      119 NAMECALL                         R13 R3 K51 ["getText"]
      121 CALL                             R13 3 1
      122 SETTABLEKS                       R13 R12 K27 ["Text"]
      124 GETTABLEKS                       R13 R2 K52 ["textColor"]
      126 SETTABLEKS                       R13 R12 K38 ["TextColor"]
      128 GETIMPORT                        R13 K53 [Enum.TextXAlignment.Center]
      130 SETTABLEKS                       R13 R12 K41 ["TextXAlignment"]
      132 CALL                             R10 2 1
      133 SETTABLEKS                       R10 R9 K27 ["Text"]
      135 GETUPVAL                         R10 2
      136 GETTABLEKS                       R10 R10 K4 ["createElement"]
      138 GETUPVAL                         R11 8
      139 DUPTABLE                         R12 K57 [{["LayoutOrder"], ["Size"], ["Style"] = "RoundPrimary", ["Text"], ["OnClick"]}]
      140 NAMECALL                         R13 R1 K35 ["getNextOrder"]
      142 CALL                             R13 1 1
      143 SETTABLEKS                       R13 R12 K31 ["LayoutOrder"]
      145 GETIMPORT                        R13 K9 [UDim2.fromOffset]
      147 LOADN                            R14 120
      148 LOADN                            R15 32
      149 CALL                             R13 2 1
      150 SETTABLEKS                       R13 R12 K12 ["Size"]
      152 LOADK                            R15 K58 ["Common"]
      153 LOADK                            R16 K59 ["Retry"]
      154 NAMECALL                         R13 R3 K51 ["getText"]
      156 CALL                             R13 3 1
      157 SETTABLEKS                       R13 R12 K27 ["Text"]
      159 NEWCLOSURE                       R13 P1
      160 CAPTURE                          VAL R4
      161 SETTABLEKS                       R13 R12 K56 ["OnClick"]
      163 DUPTABLE                         R13 K61 [{"Hover"}]
      164 GETUPVAL                         R14 2
      165 GETTABLEKS                       R14 R14 K4 ["createElement"]
      167 GETUPVAL                         R15 9
      168 DUPTABLE                         R16 K64 [{["Cursor"] = "PointingHand"}]
      169 CALL                             R14 2 1
      170 SETTABLEKS                       R14 R13 K60 ["Hover"]
      172 CALL                             R10 3 1
      173 SETTABLEKS                       R10 R9 K28 ["Button"]
      175 CALL                             R6 3 -1
      176 RETURN                           R6 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["createElement"]
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 MOVE                             R5 R1
        6 CALL                             R2 3 -1
        7 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Util"]
       13 GETIMPORT                        R3 K8 [require]
       15 GETTABLEKS                       R4 R1 K9 ["Roact"]
       17 CALL                             R3 1 1
       18 GETIMPORT                        R4 K8 [require]
       20 GETTABLEKS                       R5 R1 K10 ["React"]
       22 CALL                             R4 1 1
       23 GETIMPORT                        R5 K8 [require]
       25 GETTABLEKS                       R6 R1 K11 ["Framework"]
       27 CALL                             R5 1 1
       28 GETIMPORT                        R6 K8 [require]
       30 GETTABLEKS                       R7 R0 K5 ["Src"]
       32 GETTABLEKS                       R7 R7 K6 ["Util"]
       34 GETTABLEKS                       R7 R7 K12 ["Constants"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K8 [require]
       39 GETTABLEKS                       R8 R2 K13 ["Analytics"]
       41 GETTABLEKS                       R8 R8 K13 ["Analytics"]
       43 CALL                             R7 1 1
       44 GETTABLEKS                       R8 R5 K14 ["ContextServices"]
       46 GETTABLEKS                       R9 R8 K15 ["withContext"]
       48 GETTABLEKS                       R10 R5 K6 ["Util"]
       50 GETTABLEKS                       R10 R10 K16 ["GetTextSize"]
       52 GETTABLEKS                       R11 R5 K17 ["UI"]
       54 GETTABLEKS                       R12 R11 K18 ["Button"]
       56 GETTABLEKS                       R13 R11 K19 ["HoverArea"]
       58 GETTABLEKS                       R14 R11 K20 ["Image"]
       60 GETTABLEKS                       R15 R11 K21 ["Pane"]
       62 GETTABLEKS                       R16 R11 K22 ["TextLabel"]
       64 GETTABLEKS                       R17 R5 K6 ["Util"]
       66 GETTABLEKS                       R17 R17 K23 ["LayoutOrderIterator"]
       68 GETTABLEKS                       R18 R6 K24 ["TAB_WIDGET_HEIGHT"]
       70 GETTABLEKS                       R19 R3 K25 ["PureComponent"]
       72 LOADK                            R21 K26 ["WebViewError"]
       73 NAMECALL                         R19 R19 K27 ["extend"]
       75 CALL                             R19 2 1
       76 DUPCLOSURE                       R20 K28 [PROTO_2]
       77 CAPTURE                          VAL R17
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R15
       81 CAPTURE                          VAL R18
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R14
       84 CAPTURE                          VAL R16
       85 CAPTURE                          VAL R12
       86 CAPTURE                          VAL R13
       87 SETTABLEKS                       R20 R19 K29 ["render"]
       89 MOVE                             R20 R9
       90 DUPTABLE                         R21 K32 [{"Stylizer", "Localization"}]
       91 GETTABLEKS                       R22 R8 K30 ["Stylizer"]
       93 SETTABLEKS                       R22 R21 K30 ["Stylizer"]
       95 GETTABLEKS                       R22 R8 K31 ["Localization"]
       97 SETTABLEKS                       R22 R21 K31 ["Localization"]
       99 CALL                             R20 1 1
      100 MOVE                             R21 R19
      101 CALL                             R20 1 1
      102 MOVE                             R19 R20
      103 NEWCLOSURE                       R20 P1
      104 CAPTURE                          VAL R3
      105 CAPTURE                          REF R19
      106 SETGLOBAL                        R20 K33 ["TypedComponent"]
      108 GETGLOBAL                        R20 K33 ["TypedComponent"]
      110 CLOSEUPVALS                      R19
      111 RETURN                           R20 1
