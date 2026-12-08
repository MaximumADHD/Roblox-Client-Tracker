PROTO_0:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R5 K2 [{[1] = True}]
        2 NAMECALL                         R3 R3 K3 ["setState"]
        4 CALL                             R3 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R5 K2 [{[1] = False}]
        2 NAMECALL                         R3 R3 K3 ["setState"]
        4 CALL                             R3 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onActivated"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K0 ["onActivated"]
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R2 K2 [{[1] = False}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R2 R0 K4 ["onMouseEnter"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R2 R0 K5 ["onMouseLeave"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R1
       13 SETTABLEKS                       R2 R0 K6 ["onActivated"]
       15 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R3 K3 ["linkButton"]
        8 GETUPVAL                         R6 0
        9 CALL                             R6 0 1
       10 JUMPIFNOT                        R6 ; [+7]
       11 GETTABLEKS                       R6 R1 K4 ["Enabled"]
       13 JUMPIFNOTEQKB                    R6 FALSE ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 JUMP                             ; [+1]
       18 LOADB                            R5 1
       19 GETUPVAL                         R6 1
       20 GETTABLEKS                       R7 R1 K5 ["Text"]
       22 LOADNIL                          R8
       23 LOADNIL                          R9
       24 GETIMPORT                        R10 K8 [Vector2.new]
       26 LOADN                            R11 9999
       27 LOADN                            R12 9999
       28 CALL                             R10 2 -1
       29 CALL                             R6 -1 1
       30 GETUPVAL                         R7 2
       31 GETTABLEKS                       R7 R7 K9 ["createElement"]
       33 LOADK                            R8 K10 ["Frame"]
       34 DUPTABLE                         R9 K17 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
       35 GETTABLEKS                       R10 R1 K11 ["Size"]
       37 SETTABLEKS                       R10 R9 K11 ["Size"]
       39 GETTABLEKS                       R10 R1 K16 ["LayoutOrder"]
       41 SETTABLEKS                       R10 R9 K16 ["LayoutOrder"]
       43 DUPTABLE                         R10 K19 [{"Link"}]
       44 GETUPVAL                         R11 2
       45 GETTABLEKS                       R11 R11 K9 ["createElement"]
       47 LOADK                            R12 K20 ["TextButton"]
       48 NEWTABLE                         R13 16 0
       50 GETIMPORT                        R14 K23 [UDim2.fromOffset]
       52 GETTABLEKS                       R15 R6 K24 ["X"]
       54 GETTABLEKS                       R16 R6 K25 ["Y"]
       56 CALL                             R14 2 1
       57 SETTABLEKS                       R14 R13 K11 ["Size"]
       59 LOADN                            R14 1
       60 SETTABLEKS                       R14 R13 K12 ["BackgroundTransparency"]
       62 LOADN                            R14 0
       63 SETTABLEKS                       R14 R13 K14 ["BorderSizePixel"]
       65 SETTABLEKS                       R5 R13 K26 ["Active"]
       67 SETTABLEKS                       R5 R13 K27 ["AutoButtonColor"]
       69 GETTABLEKS                       R14 R1 K5 ["Text"]
       71 SETTABLEKS                       R14 R13 K5 ["Text"]
       73 GETTABLEKS                       R14 R1 K28 ["TextSize"]
       75 SETTABLEKS                       R14 R13 K28 ["TextSize"]
       77 GETUPVAL                         R14 3
       78 GETTABLEKS                       R14 R14 K29 ["FONT"]
       80 SETTABLEKS                       R14 R13 K30 ["Font"]
       82 LOADB                            R14 1
       83 SETTABLEKS                       R14 R13 K31 ["TextScaled"]
       85 GETTABLEKS                       R14 R4 K32 ["textColor"]
       87 SETTABLEKS                       R14 R13 K33 ["TextColor3"]
       89 JUMPIFNOT                        R5 ; [+2]
       90 LOADN                            R14 0
       91 JUMP                             ; [+1]
       92 LOADK                            R14 K34 [0.5]
       93 SETTABLEKS                       R14 R13 K35 ["TextTransparency"]
       95 GETIMPORT                        R14 K39 [Enum.TextXAlignment.Left]
       97 SETTABLEKS                       R14 R13 K37 ["TextXAlignment"]
       99 GETIMPORT                        R14 K42 [Enum.TextYAlignment.Center]
      101 SETTABLEKS                       R14 R13 K40 ["TextYAlignment"]
      103 GETUPVAL                         R14 2
      104 GETTABLEKS                       R14 R14 K43 ["Event"]
      106 GETTABLEKS                       R14 R14 K44 ["MouseEnter"]
      108 JUMPIFNOT                        R5 ; [+3]
      109 GETTABLEKS                       R15 R0 K45 ["onMouseEnter"]
      111 JUMPIF                           R15 ; [+1]
      112 LOADNIL                          R15
      113 SETTABLE                         R15 R13 R14
      114 GETUPVAL                         R14 2
      115 GETTABLEKS                       R14 R14 K43 ["Event"]
      117 GETTABLEKS                       R14 R14 K46 ["MouseLeave"]
      119 JUMPIFNOT                        R5 ; [+3]
      120 GETTABLEKS                       R15 R0 K47 ["onMouseLeave"]
      122 JUMPIF                           R15 ; [+1]
      123 LOADNIL                          R15
      124 SETTABLE                         R15 R13 R14
      125 GETUPVAL                         R14 2
      126 GETTABLEKS                       R14 R14 K43 ["Event"]
      128 GETTABLEKS                       R14 R14 K48 ["Activated"]
      130 JUMPIFNOT                        R5 ; [+3]
      131 GETTABLEKS                       R15 R0 K49 ["onActivated"]
      133 JUMPIF                           R15 ; [+1]
      134 LOADNIL                          R15
      135 SETTABLE                         R15 R13 R14
      136 DUPTABLE                         R14 K51 [{"UnderLine"}]
      137 MOVE                             R15 R5
      138 JUMPIFNOT                        R15 ; [+35]
      139 GETTABLEKS                       R15 R2 K52 ["hovered"]
      141 JUMPIFNOT                        R15 ; [+32]
      142 GETUPVAL                         R15 2
      143 GETTABLEKS                       R15 R15 K9 ["createElement"]
      145 LOADK                            R16 K10 ["Frame"]
      146 DUPTABLE                         R17 K56 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      147 GETIMPORT                        R18 K8 [Vector2.new]
      149 LOADN                            R19 0
      150 LOADN                            R20 1
      151 CALL                             R18 2 1
      152 SETTABLEKS                       R18 R17 K53 ["AnchorPoint"]
      154 GETIMPORT                        R18 K58 [UDim2.fromScale]
      156 LOADN                            R19 0
      157 LOADN                            R20 1
      158 CALL                             R18 2 1
      159 SETTABLEKS                       R18 R17 K54 ["Position"]
      161 GETIMPORT                        R18 K23 [UDim2.fromOffset]
      163 GETTABLEKS                       R19 R6 K24 ["X"]
      165 LOADN                            R20 1
      166 CALL                             R18 2 1
      167 SETTABLEKS                       R18 R17 K11 ["Size"]
      169 GETTABLEKS                       R18 R4 K32 ["textColor"]
      171 SETTABLEKS                       R18 R17 K55 ["BackgroundColor3"]
      173 CALL                             R15 2 1
      174 SETTABLEKS                       R15 R14 K50 ["UnderLine"]
      176 CALL                             R11 3 1
      177 SETTABLEKS                       R11 R10 K18 ["Link"]
      179 CALL                             R7 3 -1
      180 RETURN                           R7 -1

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
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K9 ["Util"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R4 K10 ["Constants"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K8 ["Src"]
       36 GETTABLEKS                       R7 R7 K11 ["Flags"]
       38 GETTABLEKS                       R7 R7 K12 ["getFFlagEnableUpdateAvatarItem"]
       40 CALL                             R6 1 1
       41 GETTABLEKS                       R7 R3 K13 ["ContextServices"]
       43 GETTABLEKS                       R8 R7 K14 ["withContext"]
       45 GETTABLEKS                       R9 R3 K9 ["Util"]
       47 GETTABLEKS                       R9 R9 K15 ["GetTextSize"]
       49 GETTABLEKS                       R10 R2 K16 ["PureComponent"]
       51 LOADK                            R12 K17 ["LinkButton"]
       52 NAMECALL                         R10 R10 K18 ["extend"]
       54 CALL                             R10 2 1
       55 DUPCLOSURE                       R11 K19 [PROTO_3]
       56 SETTABLEKS                       R11 R10 K20 ["init"]
       58 DUPCLOSURE                       R11 K21 [PROTO_4]
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R9
       61 CAPTURE                          VAL R2
       62 CAPTURE                          VAL R5
       63 SETTABLEKS                       R11 R10 K22 ["render"]
       65 MOVE                             R11 R8
       66 DUPTABLE                         R12 K24 [{"Stylizer"}]
       67 GETTABLEKS                       R13 R7 K23 ["Stylizer"]
       69 SETTABLEKS                       R13 R12 K23 ["Stylizer"]
       71 CALL                             R11 1 1
       72 MOVE                             R12 R10
       73 CALL                             R11 1 1
       74 MOVE                             R10 R11
       75 RETURN                           R10 1
