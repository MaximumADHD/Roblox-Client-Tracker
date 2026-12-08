PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K2 [{[1] = False}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R1 R0 K4 ["onHovered"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["onHoverEnded"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R3 R3 K3 ["PromptSelectorWithPreview"]
        8 GETTABLEKS                       R5 R3 K5 ["ToolbarHeight"]
       10 SUBK                             R4 R5 K4 [4]
       11 SUBK                             R5 R4 K6 [10]
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K7 ["join"]
       15 MOVE                             R7 R1
       16 NEWTABLE                         R8 16 0
       18 GETIMPORT                        R9 K10 [UDim2.fromScale]
       20 LOADN                            R10 1
       21 LOADN                            R11 1
       22 CALL                             R9 2 1
       23 SETTABLEKS                       R9 R8 K11 ["Size"]
       25 GETIMPORT                        R9 K15 [Enum.SizeConstraint.RelativeYY]
       27 SETTABLEKS                       R9 R8 K13 ["SizeConstraint"]
       29 LOADN                            R9 1
       30 SETTABLEKS                       R9 R8 K16 ["BackgroundTransparency"]
       32 LOADN                            R9 0
       33 SETTABLEKS                       R9 R8 K17 ["BorderSizePixel"]
       35 GETUPVAL                         R9 1
       36 GETTABLEKS                       R9 R9 K18 ["Event"]
       38 GETTABLEKS                       R9 R9 K19 ["MouseEnter"]
       40 GETTABLEKS                       R10 R0 K20 ["onHovered"]
       42 SETTABLE                         R10 R8 R9
       43 GETUPVAL                         R9 1
       44 GETTABLEKS                       R9 R9 K18 ["Event"]
       46 GETTABLEKS                       R9 R9 K21 ["MouseLeave"]
       48 GETTABLEKS                       R10 R0 K22 ["onHoverEnded"]
       50 SETTABLE                         R10 R8 R9
       51 LOADK                            R9 K23 [""]
       52 SETTABLEKS                       R9 R8 K24 ["Image"]
       54 GETUPVAL                         R9 0
       55 GETTABLEKS                       R9 R9 K25 ["None"]
       57 SETTABLEKS                       R9 R8 K26 ["Icon"]
       59 GETUPVAL                         R9 0
       60 GETTABLEKS                       R9 R9 K25 ["None"]
       62 SETTABLEKS                       R9 R8 K2 ["Stylizer"]
       64 CALL                             R6 2 1
       65 GETUPVAL                         R7 1
       66 GETTABLEKS                       R7 R7 K27 ["createElement"]
       68 LOADK                            R8 K28 ["ImageButton"]
       69 MOVE                             R9 R6
       70 DUPTABLE                         R10 K30 [{"Background"}]
       71 GETUPVAL                         R11 1
       72 GETTABLEKS                       R11 R11 K27 ["createElement"]
       74 LOADK                            R12 K31 ["Frame"]
       75 DUPTABLE                         R13 K36 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"], ["BorderSizePixel"] = 1, ["BackgroundColor3"]}]
       76 GETIMPORT                        R14 K39 [Vector2.new]
       78 LOADK                            R15 K40 [0.5]
       79 LOADK                            R16 K40 [0.5]
       80 CALL                             R14 2 1
       81 SETTABLEKS                       R14 R13 K32 ["AnchorPoint"]
       83 GETIMPORT                        R14 K10 [UDim2.fromScale]
       85 LOADK                            R15 K40 [0.5]
       86 LOADK                            R16 K40 [0.5]
       87 CALL                             R14 2 1
       88 SETTABLEKS                       R14 R13 K33 ["Position"]
       90 GETIMPORT                        R14 K42 [UDim2.fromOffset]
       92 MOVE                             R15 R4
       93 MOVE                             R16 R4
       94 CALL                             R14 2 1
       95 SETTABLEKS                       R14 R13 K11 ["Size"]
       97 GETTABLEKS                       R15 R2 K43 ["isHovered"]
       99 JUMPIFNOT                        R15 ; [+2]
      100 LOADN                            R14 0
      101 JUMP                             ; [+1]
      102 LOADN                            R14 1
      103 SETTABLEKS                       R14 R13 K16 ["BackgroundTransparency"]
      105 GETTABLEKS                       R14 R3 K44 ["ToolbarButtonBackgroundColor"]
      107 SETTABLEKS                       R14 R13 K35 ["BackgroundColor3"]
      109 DUPTABLE                         R14 K45 [{"Icon"}]
      110 GETUPVAL                         R15 1
      111 GETTABLEKS                       R15 R15 K27 ["createElement"]
      113 LOADK                            R16 K46 ["ImageLabel"]
      114 DUPTABLE                         R17 K48 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 1, ["Image"], ["ImageColor3"]}]
      115 GETIMPORT                        R18 K39 [Vector2.new]
      117 LOADK                            R19 K40 [0.5]
      118 LOADK                            R20 K40 [0.5]
      119 CALL                             R18 2 1
      120 SETTABLEKS                       R18 R17 K32 ["AnchorPoint"]
      122 GETIMPORT                        R18 K10 [UDim2.fromScale]
      124 LOADK                            R19 K40 [0.5]
      125 LOADK                            R20 K40 [0.5]
      126 CALL                             R18 2 1
      127 SETTABLEKS                       R18 R17 K33 ["Position"]
      129 GETIMPORT                        R18 K42 [UDim2.fromOffset]
      131 MOVE                             R19 R5
      132 MOVE                             R20 R5
      133 CALL                             R18 2 1
      134 SETTABLEKS                       R18 R17 K11 ["Size"]
      136 GETTABLEKS                       R18 R1 K26 ["Icon"]
      138 SETTABLEKS                       R18 R17 K24 ["Image"]
      140 GETTABLEKS                       R19 R2 K43 ["isHovered"]
      142 JUMPIFNOT                        R19 ; [+3]
      143 GETTABLEKS                       R18 R3 K49 ["ButtonIconHoveredColor"]
      145 JUMPIF                           R18 ; [+2]
      146 GETTABLEKS                       R18 R3 K50 ["ButtonIconColor"]
      148 SETTABLEKS                       R18 R17 K47 ["ImageColor3"]
      150 CALL                             R15 2 1
      151 SETTABLEKS                       R15 R14 K26 ["Icon"]
      153 CALL                             R11 3 1
      154 SETTABLEKS                       R11 R10 K29 ["Background"]
      156 CALL                             R7 3 -1
      157 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Framework"]
       24 CALL                             R2 1 1
       25 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       27 GETTABLEKS                       R4 R3 K9 ["withContext"]
       29 GETTABLEKS                       R5 R2 K10 ["Style"]
       31 GETTABLEKS                       R5 R5 K11 ["Stylizer"]
       33 GETTABLEKS                       R6 R2 K12 ["Dash"]
       35 GETTABLEKS                       R7 R1 K13 ["PureComponent"]
       37 LOADK                            R9 K14 ["PreviewToolbarButton"]
       38 NAMECALL                         R7 R7 K15 ["extend"]
       40 CALL                             R7 2 1
       41 DUPCLOSURE                       R8 K16 [PROTO_2]
       42 SETTABLEKS                       R8 R7 K17 ["init"]
       44 DUPCLOSURE                       R8 K18 [PROTO_3]
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R1
       47 SETTABLEKS                       R8 R7 K19 ["render"]
       49 MOVE                             R8 R4
       50 DUPTABLE                         R9 K20 [{"Stylizer"}]
       51 SETTABLEKS                       R5 R9 K11 ["Stylizer"]
       53 CALL                             R8 1 1
       54 MOVE                             R9 R7
       55 CALL                             R8 1 1
       56 MOVE                             R7 R8
       57 RETURN                           R7 1
