PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"StyleModifier"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["Hover"]
        5 SETTABLEKS                       R3 R2 K0 ["StyleModifier"]
        7 NAMECALL                         R0 R0 K3 ["setState"]
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K4 ["props"]
       13 GETTABLEKS                       R0 R0 K5 ["onHover"]
       15 JUMPIFNOT                        R0 ; [+7]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K4 ["props"]
       19 GETTABLEKS                       R0 R0 K5 ["onHover"]
       21 LOADB                            R1 1
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"StyleModifier"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["None"]
        5 SETTABLEKS                       R3 R2 K0 ["StyleModifier"]
        7 NAMECALL                         R0 R0 K3 ["setState"]
        9 CALL                             R0 2 0
       10 GETUPVAL                         R0 0
       11 GETTABLEKS                       R0 R0 K4 ["props"]
       13 GETTABLEKS                       R0 R0 K5 ["onHover"]
       15 JUMPIFNOT                        R0 ; [+7]
       16 GETUPVAL                         R0 0
       17 GETTABLEKS                       R0 R0 K4 ["props"]
       19 GETTABLEKS                       R0 R0 K5 ["onHover"]
       21 LOADB                            R1 0
       22 CALL                             R0 1 0
       23 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R1 0 0
        2 SETTABLEKS                       R1 R0 K0 ["state"]
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U0
        7 SETTABLEKS                       R1 R0 K1 ["mouseEnter"]
        9 NEWCLOSURE                       R1 P1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U1
       12 SETTABLEKS                       R1 R0 K2 ["mouseLeave"]
       14 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R2 K2 ["StyleModifier"]
        6 GETTABLEKS                       R4 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R5 R1 K4 ["Size"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R7 R1 K5 ["Font"]
       13 GETTABLEKS                       R8 R4 K5 ["Font"]
       15 CALL                             R6 2 1
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R8 R1 K6 ["TextSize"]
       19 GETTABLEKS                       R9 R4 K6 ["TextSize"]
       21 CALL                             R7 2 1
       22 GETTABLEKS                       R9 R1 K8 ["Text"]
       24 ORK                              R8 R9 K7 [""]
       25 GETTABLEKS                       R9 R4 K9 ["TextColor"]
       27 GETTABLEKS                       R10 R4 K10 ["TextColorHovered"]
       29 GETTABLEKS                       R11 R1 K11 ["TextTruncate"]
       31 GETTABLEKS                       R12 R1 K12 ["TextWrapped"]
       33 GETTABLEKS                       R13 R1 K13 ["TextXAlignment"]
       35 GETTABLEKS                       R14 R1 K14 ["TextYAlignment"]
       37 LOADNIL                          R15
       38 JUMPIFNOT                        R12 ; [+3]
       39 GETIMPORT                        R15 K18 [Enum.AutomaticSize.Y]
       41 JUMP                             ; [+2]
       42 GETIMPORT                        R15 K20 [Enum.AutomaticSize.XY]
       44 LOADNIL                          R16
       45 JUMPIFNOT                        R11 ; [+2]
       46 MOVE                             R16 R5
       47 JUMP                             ; [+12]
       48 MOVE                             R17 R5
       49 JUMPIF                           R17 ; [+9]
       50 GETIMPORT                        R17 K23 [UDim2.fromScale]
       52 JUMPIF                           R11 ; [+1]
       53 JUMPIFNOT                        R12 ; [+2]
       54 LOADN                            R18 1
       55 JUMP                             ; [+1]
       56 LOADN                            R18 0
       57 LOADN                            R19 0
       58 CALL                             R17 2 1
       59 MOVE                             R16 R17
       60 GETTABLEKS                       R17 R1 K24 ["OnClick"]
       62 GETTABLEKS                       R18 R1 K25 ["Position"]
       64 GETTABLEKS                       R19 R1 K26 ["AnchorPoint"]
       66 GETTABLEKS                       R20 R1 K27 ["ZIndex"]
       68 GETTABLEKS                       R21 R1 K28 ["LayoutOrder"]
       70 LOADB                            R22 1
       71 GETUPVAL                         R23 1
       72 GETTABLEKS                       R23 R23 K29 ["Hover"]
       74 JUMPIFEQ                         R3 R23 ; [+3]
       76 GETTABLEKS                       R22 R1 K30 ["isHovered"]
       78 GETTABLEKS                       R24 R4 K31 ["EnableHover"]
       80 JUMPIFNOTEQKNIL                  R24 ; [+3]
       82 LOADB                            R23 1
       83 JUMP                             ; [+2]
       84 GETTABLEKS                       R23 R4 K31 ["EnableHover"]
       86 GETTABLEKS                       R24 R4 K32 ["ShowUnderline"]
       88 GETTABLEKS                       R26 R4 K33 ["ForceUnderline"]
       90 JUMPIFNOT                        R26 ; [+2]
       91 LOADB                            R25 1
       92 JUMP                             ; [+5]
       93 MOVE                             R25 R24
       94 JUMPIFNOT                        R25 ; [+3]
       95 MOVE                             R25 R22
       96 JUMPIFNOT                        R25 ; [+1]
       97 NOT                              R25 R12
       98 MOVE                             R26 R9
       99 JUMPIFNOT                        R22 ; [+1]
      100 OR                               R26 R10 R9
      101 GETUPVAL                         R27 2
      102 GETTABLEKS                       R27 R27 K34 ["createElement"]
      104 LOADK                            R28 K35 ["TextButton"]
      105 GETUPVAL                         R29 3
      106 NEWTABLE                         R30 32 0
      108 SETTABLEKS                       R6 R30 K5 ["Font"]
      110 SETTABLEKS                       R7 R30 K6 ["TextSize"]
      112 SETTABLEKS                       R26 R30 K36 ["TextColor3"]
      114 SETTABLEKS                       R11 R30 K11 ["TextTruncate"]
      116 SETTABLEKS                       R12 R30 K12 ["TextWrapped"]
      118 SETTABLEKS                       R13 R30 K13 ["TextXAlignment"]
      120 SETTABLEKS                       R14 R30 K14 ["TextYAlignment"]
      122 SETTABLEKS                       R15 R30 K16 ["AutomaticSize"]
      124 LOADN                            R31 1
      125 SETTABLEKS                       R31 R30 K37 ["BackgroundTransparency"]
      127 SETTABLEKS                       R16 R30 K4 ["Size"]
      129 JUMPIFNOT                        R23 ; [+2]
      130 LOADNIL                          R31
      131 JUMP                             ; [+1]
      132 MOVE                             R31 R18
      133 SETTABLEKS                       R31 R30 K25 ["Position"]
      135 GETTABLEKS                       R31 R1 K38 ["RichText"]
      137 SETTABLEKS                       R31 R30 K38 ["RichText"]
      139 JUMPIFNOT                        R23 ; [+2]
      140 LOADNIL                          R31
      141 JUMP                             ; [+1]
      142 MOVE                             R31 R19
      143 SETTABLEKS                       R31 R30 K26 ["AnchorPoint"]
      145 SETTABLEKS                       R20 R30 K27 ["ZIndex"]
      147 SETTABLEKS                       R21 R30 K28 ["LayoutOrder"]
      149 SETTABLEKS                       R8 R30 K8 ["Text"]
      151 GETUPVAL                         R31 2
      152 GETTABLEKS                       R31 R31 K39 ["Event"]
      154 GETTABLEKS                       R31 R31 K40 ["Activated"]
      156 SETTABLE                         R17 R30 R31
      157 GETTABLEKS                       R31 R1 K41 ["WrapperProps"]
      159 NEWTABLE                         R32 1 0
      161 GETUPVAL                         R33 2
      162 GETTABLEKS                       R33 R33 K42 ["Ref"]
      164 GETTABLEKS                       R34 R1 K43 ["ForwardRef"]
      166 JUMPIF                           R34 ; [+6]
      167 GETTABLEKS                       R35 R1 K41 ["WrapperProps"]
      169 GETUPVAL                         R36 2
      170 GETTABLEKS                       R36 R36 K42 ["Ref"]
      172 GETTABLE                         R34 R35 R36
      173 SETTABLE                         R34 R32 R33
      174 CALL                             R29 3 -1
      175 CALL                             R27 -1 1
      176 JUMPIFNOT                        R23 ; [+78]
      177 GETUPVAL                         R28 2
      178 GETTABLEKS                       R28 R28 K34 ["createElement"]
      180 GETUPVAL                         R29 4
      181 DUPTABLE                         R30 K48 [{["AnchorPoint"], ["AutomaticSize"], ["Cursor"] = "PointingHand", ["LayoutOrder"], ["MouseEnter"], ["MouseLeave"], ["Size"], ["Position"], ["ZIndex"]}]
      182 SETTABLEKS                       R19 R30 K26 ["AnchorPoint"]
      184 GETIMPORT                        R31 K20 [Enum.AutomaticSize.XY]
      186 SETTABLEKS                       R31 R30 K16 ["AutomaticSize"]
      188 SETTABLEKS                       R21 R30 K28 ["LayoutOrder"]
      190 GETTABLEKS                       R31 R0 K49 ["mouseEnter"]
      192 SETTABLEKS                       R31 R30 K46 ["MouseEnter"]
      194 GETTABLEKS                       R31 R0 K50 ["mouseLeave"]
      196 SETTABLEKS                       R31 R30 K47 ["MouseLeave"]
      198 GETTABLEKS                       R31 R1 K51 ["HoverAreaSize"]
      200 SETTABLEKS                       R31 R30 K4 ["Size"]
      202 SETTABLEKS                       R18 R30 K25 ["Position"]
      204 SETTABLEKS                       R20 R30 K27 ["ZIndex"]
      206 DUPTABLE                         R31 K54 [{"Button", "Underline"}]
      207 SETTABLEKS                       R27 R31 K52 ["Button"]
      209 GETUPVAL                         R32 2
      210 GETTABLEKS                       R32 R32 K34 ["createElement"]
      212 LOADK                            R33 K55 ["Frame"]
      213 DUPTABLE                         R34 K60 [{["Position"], ["LayoutOrder"] = 1, ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"]}]
      214 GETIMPORT                        R35 K62 [UDim2.new]
      216 LOADN                            R36 0
      217 LOADN                            R37 0
      218 LOADN                            R38 1
      219 LOADN                            R39 -1
      220 CALL                             R35 4 1
      221 SETTABLEKS                       R35 R34 K25 ["Position"]
      223 JUMPIFNOT                        R12 ; [+8]
      224 GETIMPORT                        R35 K62 [UDim2.new]
      226 LOADN                            R36 1
      227 LOADN                            R37 0
      228 LOADN                            R38 0
      229 LOADN                            R39 1
      230 CALL                             R35 4 1
      231 JUMP                             ; [+8]
      232 GETIMPORT                        R35 K64 [UDim2.fromOffset]
      234 GETTABLEKS                       R36 R1 K65 ["AbsoluteSize"]
      236 GETTABLEKS                       R36 R36 K66 ["X"]
      238 LOADN                            R37 1
      239 CALL                             R35 2 1
      240 SETTABLEKS                       R35 R34 K4 ["Size"]
      242 SETTABLEKS                       R26 R34 K57 ["BackgroundColor3"]
      244 JUMPIFNOT                        R25 ; [+2]
      245 LOADN                            R35 0
      246 JUMP                             ; [+1]
      247 LOADN                            R35 1
      248 SETTABLEKS                       R35 R34 K37 ["BackgroundTransparency"]
      250 CALL                             R32 2 1
      251 SETTABLEKS                       R32 R31 K53 ["Underline"]
      253 CALL                             R28 3 -1
      254 RETURN                           R28 -1
      255 RETURN                           R27 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K2 ["UI"]
       20 GETTABLEKS                       R3 R3 K8 ["ContextServices"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K9 ["withContext"]
       25 GETIMPORT                        R4 K6 [require]
       27 GETTABLEKS                       R5 R0 K10 ["Wrappers"]
       29 GETTABLEKS                       R5 R5 K11 ["withAbsoluteSize"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K6 [require]
       34 GETTABLEKS                       R6 R0 K10 ["Wrappers"]
       36 GETTABLEKS                       R6 R6 K12 ["withForwardRef"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K6 [require]
       41 GETTABLEKS                       R7 R0 K4 ["Parent"]
       43 GETTABLEKS                       R7 R7 K13 ["Dash"]
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R6 K14 ["join"]
       48 GETTABLEKS                       R8 R0 K15 ["Util"]
       50 GETIMPORT                        R9 K6 [require]
       52 GETTABLEKS                       R10 R8 K16 ["StyleModifier"]
       54 CALL                             R9 1 1
       55 GETIMPORT                        R10 K6 [require]
       57 GETTABLEKS                       R11 R8 K17 ["prioritize"]
       59 CALL                             R10 1 1
       60 GETIMPORT                        R11 K6 [require]
       62 GETTABLEKS                       R12 R0 K2 ["UI"]
       64 GETTABLEKS                       R12 R12 K18 ["Components"]
       66 GETTABLEKS                       R12 R12 K19 ["HoverArea"]
       68 CALL                             R11 1 1
       69 GETTABLEKS                       R12 R1 K20 ["PureComponent"]
       71 LOADK                            R14 K21 ["LinkText"]
       72 NAMECALL                         R12 R12 K22 ["extend"]
       74 CALL                             R12 2 1
       75 DUPCLOSURE                       R13 K23 [PROTO_2]
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R1
       78 SETTABLEKS                       R13 R12 K24 ["init"]
       80 DUPCLOSURE                       R13 K25 [PROTO_3]
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R1
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R11
       86 SETTABLEKS                       R13 R12 K26 ["render"]
       88 MOVE                             R13 R3
       89 DUPTABLE                         R14 K28 [{"Stylizer"}]
       90 GETTABLEKS                       R15 R2 K27 ["Stylizer"]
       92 SETTABLEKS                       R15 R14 K27 ["Stylizer"]
       94 CALL                             R13 1 1
       95 MOVE                             R14 R12
       96 CALL                             R13 1 1
       97 MOVE                             R12 R13
       98 MOVE                             R13 R4
       99 MOVE                             R14 R12
      100 CALL                             R13 1 1
      101 MOVE                             R12 R13
      102 MOVE                             R13 R5
      103 MOVE                             R14 R12
      104 CALL                             R13 1 1
      105 MOVE                             R12 R13
      106 RETURN                           R12 1
