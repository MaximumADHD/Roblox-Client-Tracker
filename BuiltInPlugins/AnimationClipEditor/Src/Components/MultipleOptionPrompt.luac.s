PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 LOADNIL                          R2
        3 GETTABLEKS                       R3 R1 K1 ["SelectionGroupOptions"]
        5 JUMPIFNOT                        R3 ; [+26]
        6 GETTABLEKS                       R4 R1 K1 ["SelectionGroupOptions"]
        8 LENGTH                           R3 R4
        9 LOADN                            R4 0
       10 JUMPIFNOTLT                      R4 R3 ; [+21]
       12 GETIMPORT                        R3 K3 [ipairs]
       14 GETTABLEKS                       R4 R1 K1 ["SelectionGroupOptions"]
       16 CALL                             R3 1 3
       17 FORGPREP_INEXT                   R3
       18 GETTABLEKS                       R8 R7 K4 ["Default"]
       20 JUMPIFNOT                        R8 ; [+3]
       21 GETTABLEKS                       R2 R7 K5 ["Key"]
       23 JUMP                             ; [+2]
       24 FORGLOOP                         R3 2 [inext] ; [-7]
       26 JUMPIF                           R2 ; [+5]
       27 GETTABLEKS                       R4 R1 K1 ["SelectionGroupOptions"]
       29 GETTABLEN                        R3 R4 1
       30 GETTABLEKS                       R2 R3 K5 ["Key"]
       32 DUPTABLE                         R3 K7 [{"selectedValue"}]
       33 ORK                              R4 R2 K8 [""]
       34 SETTABLEKS                       R4 R3 K6 ["selectedValue"]
       36 GETUPVAL                         R4 0
       37 CALL                             R4 0 1
       38 JUMPIFNOT                        R4 ; [+6]
       39 LOADN                            R4 1
       40 SETTABLEKS                       R4 R3 K9 ["selectedScaleUnitIndex"]
       42 LOADK                            R4 K10 ["1.0"]
       43 SETTABLEKS                       R4 R3 K11 ["scaleFactorText"]
       45 GETUPVAL                         R4 1
       46 CALL                             R4 0 1
       47 JUMPIFNOT                        R4 ; [+12]
       48 GETUPVAL                         R4 2
       49 CALL                             R4 0 1
       50 JUMPIFNOT                        R4 ; [+6]
       51 GETTABLEKS                       R5 R1 K13 ["DefaultRigTypeIndex"]
       53 ORK                              R4 R5 K12 [1]
       54 SETTABLEKS                       R4 R3 K14 ["selectedRigTypeIndex"]
       56 JUMP                             ; [+3]
       57 LOADN                            R4 1
       58 SETTABLEKS                       R4 R3 K14 ["selectedRigTypeIndex"]
       60 GETUPVAL                         R4 3
       61 CALL                             R4 0 1
       62 JUMPIFNOT                        R4 ; [+3]
       63 LOADN                            R4 1
       64 SETTABLEKS                       R4 R3 K15 ["selectedDropdownIndex"]
       66 GETUPVAL                         R4 4
       67 CALL                             R4 0 1
       68 JUMPIFNOT                        R4 ; [+6]
       69 GETTABLEKS                       R4 R1 K16 ["TrackSelectionItems"]
       71 JUMPIFNOT                        R4 ; [+3]
       72 LOADN                            R4 1
       73 SETTABLEKS                       R4 R3 K17 ["selectedTrackIndex"]
       75 MOVE                             R6 R3
       76 NAMECALL                         R4 R0 K18 ["setState"]
       78 CALL                             R4 2 0
       79 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ConditionalDropdownItems"]
        3 GETIMPORT                        R2 K2 [ipairs]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 3
        7 FORGPREP_INEXT                   R2
        8 JUMPIFNOTEQ                      R6 R0 ; [+9]
       10 GETUPVAL                         R7 1
       11 DUPTABLE                         R9 K4 [{"selectedDropdownIndex"}]
       12 SETTABLEKS                       R5 R9 K3 ["selectedDropdownIndex"]
       14 NAMECALL                         R7 R7 K5 ["setState"]
       16 CALL                             R7 2 0
       17 RETURN                           R0 0
       18 FORGLOOP                         R2 2 [inext] ; [-11]
       20 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"selectedValue"}]
        2 SETTABLEKS                       R0 R3 K0 ["selectedValue"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETTABLEKS                       R5 R0 K1 ["state"]
        4 GETTABLEKS                       R6 R4 K2 ["SelectionGroupHeader"]
        6 GETTABLEKS                       R7 R4 K3 ["SelectionGroupOptions"]
        8 JUMPIFNOT                        R6 ; [+3]
        9 JUMPIFNOT                        R7 ; [+2]
       10 JUMPIFNOTEQKN                    R3 K4 [0] ; [+3]
       12 LOADNIL                          R8
       13 RETURN                           R8 1
       14 GETUPVAL                         R9 0
       15 CALL                             R9 0 1
       16 JUMPIFNOT                        R9 ; [+2]
       17 LOADN                            R8 150
       18 JUMP                             ; [+1]
       19 LOADN                            R8 120
       20 GETUPVAL                         R10 0
       21 CALL                             R10 0 1
       22 JUMPIFNOT                        R10 ; [+2]
       23 LOADN                            R9 280
       24 JUMP                             ; [+1]
       25 LOADN                            R9 180
       26 MULK                             R11 R3 K5 [20]
       27 LOADN                            R13 0
       28 JUMPIFNOTLT                      R13 R3 ; [+5]
       30 GETUPVAL                         R13 1
       31 SUBK                             R14 R3 K6 [1]
       32 MUL                              R12 R13 R14
       33 JUMPIF                           R12 ; [+1]
       34 LOADN                            R12 0
       35 ADD                              R10 R11 R12
       36 ADD                              R12 R8 R9
       37 ADDK                             R11 R12 K7 [10]
       38 GETTABLEKS                       R12 R2 K8 ["textColor"]
       40 NEWTABLE                         R13 0 0
       42 GETIMPORT                        R14 K10 [ipairs]
       44 MOVE                             R15 R7
       45 CALL                             R14 1 3
       46 FORGPREP_INEXT                   R14
       47 GETTABLEKS                       R20 R18 K12 ["Text"]
       49 ORK                              R19 R20 K11 ["(Missing Text)"]
       50 DUPTABLE                         R22 K14 [{"Key", "Text"}]
       51 GETTABLEKS                       R23 R18 K13 ["Key"]
       53 SETTABLEKS                       R23 R22 K13 ["Key"]
       55 SETTABLEKS                       R19 R22 K12 ["Text"]
       57 FASTCALL2                        TABLE_INSERT R13 R22 ; [+4]
       59 MOVE                             R21 R13
       60 GETIMPORT                        R20 K17 [table.insert]
       62 CALL                             R20 2 0
       63 FORGLOOP                         R14 2 [inext] ; [-17]
       65 LOADNIL                          R14
       66 GETUPVAL                         R15 2
       67 CALL                             R15 0 1
       68 JUMPIFNOT                        R15 ; [+74]
       69 GETTABLEKS                       R15 R4 K18 ["ConditionalDropdownKey"]
       71 JUMPIFNOT                        R15 ; [+71]
       72 GETTABLEKS                       R15 R4 K19 ["ConditionalDropdownItems"]
       74 JUMPIFNOT                        R15 ; [+68]
       75 LOADNIL                          R15
       76 GETIMPORT                        R16 K10 [ipairs]
       78 MOVE                             R17 R7
       79 CALL                             R16 1 3
       80 FORGPREP_INEXT                   R16
       81 GETTABLEKS                       R21 R20 K13 ["Key"]
       83 GETTABLEKS                       R22 R4 K18 ["ConditionalDropdownKey"]
       85 JUMPIFNOTEQ                      R21 R22 ; [+3]
       87 SUBK                             R15 R19 K6 [1]
       88 JUMP                             ; [+2]
       89 FORGLOOP                         R16 2 [inext] ; [-9]
       91 JUMPIFNOT                        R15 ; [+51]
       92 GETUPVAL                         R19 1
       93 ADDK                             R18 R19 K5 [20]
       94 MUL                              R17 R15 R18
       95 SUBK                             R16 R17 K20 [2]
       96 ADDK                             R18 R8 K7 [10]
       97 ADDK                             R17 R18 K21 [120]
       98 GETUPVAL                         R21 3
       99 ADDK                             R20 R21 K7 [10]
      100 GETUPVAL                         R21 4
      101 ADD                              R19 R20 R21
      102 SUB                              R18 R19 R17
      103 GETUPVAL                         R19 5
      104 GETTABLEKS                       R19 R19 K22 ["createElement"]
      106 GETUPVAL                         R20 6
      107 DUPTABLE                         R21 K29 [{"Size", "Position", "Items", "SelectedIndex", "TextTruncate", "OnItemActivated"}]
      108 GETIMPORT                        R22 K32 [UDim2.fromOffset]
      110 MOVE                             R23 R18
      111 LOADN                            R24 24
      112 CALL                             R22 2 1
      113 SETTABLEKS                       R22 R21 K23 ["Size"]
      115 GETIMPORT                        R22 K32 [UDim2.fromOffset]
      117 MOVE                             R23 R17
      118 MOVE                             R24 R16
      119 CALL                             R22 2 1
      120 SETTABLEKS                       R22 R21 K24 ["Position"]
      122 GETTABLEKS                       R22 R4 K19 ["ConditionalDropdownItems"]
      124 SETTABLEKS                       R22 R21 K25 ["Items"]
      126 GETTABLEKS                       R22 R0 K1 ["state"]
      128 GETTABLEKS                       R22 R22 K33 ["selectedDropdownIndex"]
      130 SETTABLEKS                       R22 R21 K26 ["SelectedIndex"]
      132 GETIMPORT                        R22 K36 [Enum.TextTruncate.AtEnd]
      134 SETTABLEKS                       R22 R21 K27 ["TextTruncate"]
      136 NEWCLOSURE                       R22 P0
      137 CAPTURE                          VAL R4
      138 CAPTURE                          VAL R0
      139 SETTABLEKS                       R22 R21 K28 ["OnItemActivated"]
      141 CALL                             R19 2 1
      142 MOVE                             R14 R19
      143 GETUPVAL                         R15 5
      144 GETTABLEKS                       R15 R15 K22 ["createElement"]
      146 LOADK                            R16 K37 ["Frame"]
      147 DUPTABLE                         R17 K40 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      148 GETIMPORT                        R18 K42 [UDim2.new]
      150 LOADN                            R19 1
      151 LOADN                            R20 0
      152 LOADN                            R21 0
      153 MOVE                             R22 R10
      154 CALL                             R18 4 1
      155 SETTABLEKS                       R18 R17 K23 ["Size"]
      157 GETUPVAL                         R19 7
      158 CALL                             R19 0 1
      159 JUMPIFNOT                        R19 ; [+2]
      160 LOADN                            R18 3
      161 JUMP                             ; [+1]
      162 LOADN                            R18 2
      163 SETTABLEKS                       R18 R17 K39 ["LayoutOrder"]
      165 DUPTABLE                         R18 K45 [{"Content", "InlineDropdown"}]
      166 GETUPVAL                         R19 5
      167 GETTABLEKS                       R19 R19 K22 ["createElement"]
      169 LOADK                            R20 K37 ["Frame"]
      170 DUPTABLE                         R21 K47 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      171 GETIMPORT                        R22 K42 [UDim2.new]
      173 LOADN                            R23 0
      174 MOVE                             R24 R11
      175 LOADN                            R25 1
      176 LOADN                            R26 0
      177 CALL                             R22 4 1
      178 SETTABLEKS                       R22 R21 K23 ["Size"]
      180 GETUPVAL                         R23 0
      181 CALL                             R23 0 1
      182 JUMPIFNOT                        R23 ; [+6]
      183 GETIMPORT                        R22 K49 [Vector2.new]
      185 LOADN                            R23 0
      186 LOADK                            R24 K50 [0.5]
      187 CALL                             R22 2 1
      188 JUMP                             ; [+5]
      189 GETIMPORT                        R22 K49 [Vector2.new]
      191 LOADK                            R23 K50 [0.5]
      192 LOADK                            R24 K50 [0.5]
      193 CALL                             R22 2 1
      194 SETTABLEKS                       R22 R21 K46 ["AnchorPoint"]
      196 GETUPVAL                         R23 0
      197 CALL                             R23 0 1
      198 JUMPIFNOT                        R23 ; [+6]
      199 GETIMPORT                        R22 K52 [UDim2.fromScale]
      201 LOADN                            R23 0
      202 LOADK                            R24 K50 [0.5]
      203 CALL                             R22 2 1
      204 JUMP                             ; [+5]
      205 GETIMPORT                        R22 K52 [UDim2.fromScale]
      207 LOADK                            R23 K50 [0.5]
      208 LOADK                            R24 K50 [0.5]
      209 CALL                             R22 2 1
      210 SETTABLEKS                       R22 R21 K24 ["Position"]
      212 DUPTABLE                         R22 K56 [{"Layout", "Header", "RadioButtons"}]
      213 GETUPVAL                         R23 5
      214 GETTABLEKS                       R23 R23 K22 ["createElement"]
      216 LOADK                            R24 K57 ["UIListLayout"]
      217 DUPTABLE                         R25 K63 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
      218 GETIMPORT                        R26 K64 [Enum.SortOrder.LayoutOrder]
      220 SETTABLEKS                       R26 R25 K58 ["SortOrder"]
      222 GETIMPORT                        R26 K66 [Enum.FillDirection.Horizontal]
      224 SETTABLEKS                       R26 R25 K59 ["FillDirection"]
      226 GETIMPORT                        R26 K68 [UDim.new]
      228 LOADN                            R27 0
      229 LOADN                            R28 10
      230 CALL                             R26 2 1
      231 SETTABLEKS                       R26 R25 K60 ["Padding"]
      233 GETUPVAL                         R27 0
      234 CALL                             R27 0 1
      235 JUMPIFNOT                        R27 ; [+3]
      236 GETIMPORT                        R26 K70 [Enum.HorizontalAlignment.Left]
      238 JUMP                             ; [+2]
      239 GETIMPORT                        R26 K72 [Enum.HorizontalAlignment.Center]
      241 SETTABLEKS                       R26 R25 K61 ["HorizontalAlignment"]
      243 GETIMPORT                        R26 K74 [Enum.VerticalAlignment.Top]
      245 SETTABLEKS                       R26 R25 K62 ["VerticalAlignment"]
      247 CALL                             R23 2 1
      248 SETTABLEKS                       R23 R22 K53 ["Layout"]
      250 GETUPVAL                         R23 5
      251 GETTABLEKS                       R23 R23 K22 ["createElement"]
      253 LOADK                            R24 K75 ["TextLabel"]
      254 DUPTABLE                         R25 K81 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
      255 GETIMPORT                        R26 K32 [UDim2.fromOffset]
      257 MOVE                             R27 R8
      258 LOADN                            R28 20
      259 CALL                             R26 2 1
      260 SETTABLEKS                       R26 R25 K23 ["Size"]
      262 SETTABLEKS                       R6 R25 K12 ["Text"]
      264 GETIMPORT                        R26 K82 [Enum.TextXAlignment.Left]
      266 SETTABLEKS                       R26 R25 K76 ["TextXAlignment"]
      268 GETIMPORT                        R26 K83 [Enum.TextYAlignment.Top]
      270 SETTABLEKS                       R26 R25 K77 ["TextYAlignment"]
      272 GETTABLEKS                       R26 R2 K84 ["textSize"]
      274 SETTABLEKS                       R26 R25 K78 ["TextSize"]
      276 SETTABLEKS                       R12 R25 K79 ["TextColor3"]
      278 GETTABLEKS                       R26 R1 K85 ["font"]
      280 SETTABLEKS                       R26 R25 K80 ["Font"]
      282 CALL                             R23 2 1
      283 SETTABLEKS                       R23 R22 K54 ["Header"]
      285 GETUPVAL                         R23 5
      286 GETTABLEKS                       R23 R23 K22 ["createElement"]
      288 GETUPVAL                         R24 8
      289 DUPTABLE                         R25 K89 [{["Buttons"], ["SelectedKey"], ["Size"], ["FillDirection"], ["LayoutOrder"] = 2, ["OnClick"]}]
      290 SETTABLEKS                       R13 R25 K86 ["Buttons"]
      292 GETTABLEKS                       R26 R5 K90 ["selectedValue"]
      294 SETTABLEKS                       R26 R25 K87 ["SelectedKey"]
      296 GETIMPORT                        R26 K32 [UDim2.fromOffset]
      298 MOVE                             R27 R9
      299 MOVE                             R28 R10
      300 CALL                             R26 2 1
      301 SETTABLEKS                       R26 R25 K23 ["Size"]
      303 GETIMPORT                        R26 K92 [Enum.FillDirection.Vertical]
      305 SETTABLEKS                       R26 R25 K59 ["FillDirection"]
      307 NEWCLOSURE                       R26 P1
      308 CAPTURE                          VAL R0
      309 SETTABLEKS                       R26 R25 K88 ["OnClick"]
      311 CALL                             R23 2 1
      312 SETTABLEKS                       R23 R22 K55 ["RadioButtons"]
      314 CALL                             R19 3 1
      315 SETTABLEKS                       R19 R18 K43 ["Content"]
      317 SETTABLEKS                       R14 R18 K44 ["InlineDropdown"]
      319 CALL                             R15 3 -1
      320 RETURN                           R15 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 NEWTABLE                         R2 0 2
        6 DUPTABLE                         R3 K5 [{["Key"] = "R15", ["Text"]}]
        7 LOADK                            R6 K6 ["Dialog"]
        8 LOADK                            R7 K7 ["RigTypeR15"]
        9 NAMECALL                         R4 R1 K8 ["getText"]
       11 CALL                             R4 3 1
       12 SETTABLEKS                       R4 R3 K4 ["Text"]
       14 DUPTABLE                         R4 K10 [{["Key"] = "Custom", ["Text"]}]
       15 LOADK                            R7 K6 ["Dialog"]
       16 LOADK                            R8 K11 ["RigTypeCustom"]
       17 NAMECALL                         R5 R1 K8 ["getText"]
       19 CALL                             R5 3 1
       20 SETTABLEKS                       R5 R4 K4 ["Text"]
       22 SETLIST                          R2 R3 2 [1]
       24 RETURN                           R2 1

PROTO_5:
        0 GETIMPORT                        R1 K1 [ipairs]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 3
        4 FORGPREP_INEXT                   R1
        5 GETTABLEKS                       R6 R5 K2 ["Text"]
        7 JUMPIFNOTEQ                      R6 R0 ; [+9]
        9 GETUPVAL                         R6 1
       10 DUPTABLE                         R8 K4 [{"selectedRigTypeIndex"}]
       11 SETTABLEKS                       R4 R8 K3 ["selectedRigTypeIndex"]
       13 NAMECALL                         R6 R6 K5 ["setState"]
       15 CALL                             R6 2 0
       16 RETURN                           R0 0
       17 FORGLOOP                         R1 2 [inext] ; [-13]
       19 RETURN                           R0 0

PROTO_6:
        0 NAMECALL                         R3 R0 K0 ["getRigTypeItems"]
        2 CALL                             R3 1 1
        3 NEWTABLE                         R4 0 0
        5 GETIMPORT                        R5 K2 [ipairs]
        7 MOVE                             R6 R3
        8 CALL                             R5 1 3
        9 FORGPREP_INEXT                   R5
       10 GETTABLEKS                       R12 R9 K3 ["Text"]
       12 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       14 MOVE                             R11 R4
       15 GETIMPORT                        R10 K6 [table.insert]
       17 CALL                             R10 2 0
       18 FORGLOOP                         R5 2 [inext] ; [-9]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K7 ["createElement"]
       23 LOADK                            R6 K8 ["Frame"]
       24 DUPTABLE                         R7 K14 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
       25 GETIMPORT                        R8 K17 [UDim2.new]
       27 LOADN                            R9 1
       28 LOADN                            R10 0
       29 LOADN                            R11 0
       30 LOADN                            R12 24
       31 CALL                             R8 4 1
       32 SETTABLEKS                       R8 R7 K9 ["Size"]
       34 DUPTABLE                         R8 K19 [{"Content"}]
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K7 ["createElement"]
       38 LOADK                            R10 K8 ["Frame"]
       39 DUPTABLE                         R11 K22 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       40 GETIMPORT                        R12 K17 [UDim2.new]
       42 LOADN                            R13 0
       43 GETUPVAL                         R16 1
       44 ADDK                             R15 R16 K23 [10]
       45 GETUPVAL                         R16 2
       46 ADD                              R14 R15 R16
       47 LOADN                            R15 1
       48 LOADN                            R16 0
       49 CALL                             R12 4 1
       50 SETTABLEKS                       R12 R11 K9 ["Size"]
       52 GETUPVAL                         R13 3
       53 CALL                             R13 0 1
       54 JUMPIFNOT                        R13 ; [+6]
       55 GETIMPORT                        R12 K25 [Vector2.new]
       57 LOADN                            R13 0
       58 LOADK                            R14 K26 [0.5]
       59 CALL                             R12 2 1
       60 JUMP                             ; [+5]
       61 GETIMPORT                        R12 K25 [Vector2.new]
       63 LOADK                            R13 K26 [0.5]
       64 LOADK                            R14 K26 [0.5]
       65 CALL                             R12 2 1
       66 SETTABLEKS                       R12 R11 K20 ["AnchorPoint"]
       68 GETUPVAL                         R13 3
       69 CALL                             R13 0 1
       70 JUMPIFNOT                        R13 ; [+6]
       71 GETIMPORT                        R12 K28 [UDim2.fromScale]
       73 LOADN                            R13 0
       74 LOADK                            R14 K26 [0.5]
       75 CALL                             R12 2 1
       76 JUMP                             ; [+5]
       77 GETIMPORT                        R12 K28 [UDim2.fromScale]
       79 LOADK                            R13 K26 [0.5]
       80 LOADK                            R14 K26 [0.5]
       81 CALL                             R12 2 1
       82 SETTABLEKS                       R12 R11 K21 ["Position"]
       84 DUPTABLE                         R12 K32 [{"Layout", "Label", "Dropdown"}]
       85 GETUPVAL                         R13 0
       86 GETTABLEKS                       R13 R13 K7 ["createElement"]
       88 LOADK                            R14 K33 ["UIListLayout"]
       89 DUPTABLE                         R15 K39 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
       90 GETIMPORT                        R16 K41 [Enum.SortOrder.LayoutOrder]
       92 SETTABLEKS                       R16 R15 K34 ["SortOrder"]
       94 GETIMPORT                        R16 K43 [Enum.FillDirection.Horizontal]
       96 SETTABLEKS                       R16 R15 K35 ["FillDirection"]
       98 GETIMPORT                        R16 K45 [UDim.new]
      100 LOADN                            R17 0
      101 LOADN                            R18 10
      102 CALL                             R16 2 1
      103 SETTABLEKS                       R16 R15 K36 ["Padding"]
      105 GETIMPORT                        R16 K47 [Enum.HorizontalAlignment.Left]
      107 SETTABLEKS                       R16 R15 K37 ["HorizontalAlignment"]
      109 GETIMPORT                        R16 K49 [Enum.VerticalAlignment.Center]
      111 SETTABLEKS                       R16 R15 K38 ["VerticalAlignment"]
      113 CALL                             R13 2 1
      114 SETTABLEKS                       R13 R12 K29 ["Layout"]
      116 GETUPVAL                         R13 0
      117 GETTABLEKS                       R13 R13 K7 ["createElement"]
      119 LOADK                            R14 K50 ["TextLabel"]
      120 DUPTABLE                         R15 K55 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
      121 GETIMPORT                        R16 K17 [UDim2.new]
      123 LOADN                            R17 0
      124 GETUPVAL                         R18 1
      125 LOADN                            R19 1
      126 LOADN                            R20 0
      127 CALL                             R16 4 1
      128 SETTABLEKS                       R16 R15 K9 ["Size"]
      130 GETTABLEKS                       R16 R0 K56 ["props"]
      132 GETTABLEKS                       R16 R16 K57 ["Localization"]
      134 LOADK                            R18 K58 ["Dialog"]
      135 LOADK                            R19 K59 ["RigType"]
      136 NAMECALL                         R16 R16 K60 ["getText"]
      138 CALL                             R16 3 1
      139 SETTABLEKS                       R16 R15 K3 ["Text"]
      141 GETIMPORT                        R16 K61 [Enum.TextXAlignment.Left]
      143 SETTABLEKS                       R16 R15 K51 ["TextXAlignment"]
      145 GETTABLEKS                       R16 R2 K62 ["textSize"]
      147 SETTABLEKS                       R16 R15 K52 ["TextSize"]
      149 GETTABLEKS                       R16 R2 K63 ["textColor"]
      151 SETTABLEKS                       R16 R15 K53 ["TextColor3"]
      153 GETTABLEKS                       R16 R1 K64 ["font"]
      155 SETTABLEKS                       R16 R15 K54 ["Font"]
      157 CALL                             R13 2 1
      158 SETTABLEKS                       R13 R12 K30 ["Label"]
      160 GETUPVAL                         R13 0
      161 GETTABLEKS                       R13 R13 K7 ["createElement"]
      163 GETUPVAL                         R14 4
      164 DUPTABLE                         R15 K68 [{["Size"], ["Items"], ["SelectedIndex"], ["LayoutOrder"] = 2, ["OnItemActivated"]}]
      165 GETIMPORT                        R16 K17 [UDim2.new]
      167 LOADN                            R17 0
      168 GETUPVAL                         R18 2
      169 LOADN                            R19 1
      170 LOADN                            R20 0
      171 CALL                             R16 4 1
      172 SETTABLEKS                       R16 R15 K9 ["Size"]
      174 SETTABLEKS                       R4 R15 K65 ["Items"]
      176 GETTABLEKS                       R16 R0 K69 ["state"]
      178 GETTABLEKS                       R16 R16 K70 ["selectedRigTypeIndex"]
      180 SETTABLEKS                       R16 R15 K66 ["SelectedIndex"]
      182 NEWCLOSURE                       R16 P0
      183 CAPTURE                          VAL R3
      184 CAPTURE                          VAL R0
      185 SETTABLEKS                       R16 R15 K67 ["OnItemActivated"]
      187 CALL                             R13 2 1
      188 SETTABLEKS                       R13 R12 K31 ["Dropdown"]
      190 CALL                             R9 3 1
      191 SETTABLEKS                       R9 R8 K18 ["Content"]
      193 CALL                             R5 3 -1
      194 RETURN                           R5 -1

PROTO_7:
        0 GETIMPORT                        R1 K1 [ipairs]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 3
        4 FORGPREP_INEXT                   R1
        5 GETTABLEKS                       R6 R5 K2 ["Text"]
        7 JUMPIFNOTEQ                      R6 R0 ; [+9]
        9 GETUPVAL                         R6 1
       10 DUPTABLE                         R8 K4 [{"selectedScaleUnitIndex"}]
       11 SETTABLEKS                       R4 R8 K3 ["selectedScaleUnitIndex"]
       13 NAMECALL                         R6 R6 K5 ["setState"]
       15 CALL                             R6 2 0
       16 RETURN                           R0 0
       17 FORGLOOP                         R1 2 [inext] ; [-13]
       19 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R4 K1 ["Localization"]
        4 NEWTABLE                         R5 0 0
        6 GETIMPORT                        R6 K3 [ipairs]
        8 GETUPVAL                         R7 0
        9 CALL                             R6 1 3
       10 FORGPREP_INEXT                   R6
       11 GETTABLEKS                       R13 R10 K4 ["Text"]
       13 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       15 MOVE                             R12 R5
       16 GETIMPORT                        R11 K7 [table.insert]
       18 CALL                             R11 2 0
       19 FORGLOOP                         R6 2 [inext] ; [-9]
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K8 ["createElement"]
       24 LOADK                            R7 K9 ["Frame"]
       25 DUPTABLE                         R8 K14 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       26 GETIMPORT                        R9 K17 [UDim2.new]
       28 LOADN                            R10 1
       29 LOADN                            R11 0
       30 LOADN                            R12 0
       31 LOADN                            R13 24
       32 CALL                             R9 4 1
       33 SETTABLEKS                       R9 R8 K10 ["Size"]
       35 ORK                              R9 R3 K18 [3]
       36 SETTABLEKS                       R9 R8 K13 ["LayoutOrder"]
       38 DUPTABLE                         R9 K20 [{"Content"}]
       39 GETUPVAL                         R10 1
       40 GETTABLEKS                       R10 R10 K8 ["createElement"]
       42 LOADK                            R11 K9 ["Frame"]
       43 DUPTABLE                         R12 K23 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       44 GETIMPORT                        R13 K17 [UDim2.new]
       46 LOADN                            R14 0
       47 GETUPVAL                         R17 2
       48 ADDK                             R16 R17 K24 [10]
       49 GETUPVAL                         R17 3
       50 ADD                              R15 R16 R17
       51 LOADN                            R16 1
       52 LOADN                            R17 0
       53 CALL                             R13 4 1
       54 SETTABLEKS                       R13 R12 K10 ["Size"]
       56 GETUPVAL                         R14 4
       57 CALL                             R14 0 1
       58 JUMPIFNOT                        R14 ; [+6]
       59 GETIMPORT                        R13 K26 [Vector2.new]
       61 LOADN                            R14 0
       62 LOADK                            R15 K27 [0.5]
       63 CALL                             R13 2 1
       64 JUMP                             ; [+5]
       65 GETIMPORT                        R13 K26 [Vector2.new]
       67 LOADK                            R14 K27 [0.5]
       68 LOADK                            R15 K27 [0.5]
       69 CALL                             R13 2 1
       70 SETTABLEKS                       R13 R12 K21 ["AnchorPoint"]
       72 GETUPVAL                         R14 4
       73 CALL                             R14 0 1
       74 JUMPIFNOT                        R14 ; [+6]
       75 GETIMPORT                        R13 K29 [UDim2.fromScale]
       77 LOADN                            R14 0
       78 LOADK                            R15 K27 [0.5]
       79 CALL                             R13 2 1
       80 JUMP                             ; [+5]
       81 GETIMPORT                        R13 K29 [UDim2.fromScale]
       83 LOADK                            R14 K27 [0.5]
       84 LOADK                            R15 K27 [0.5]
       85 CALL                             R13 2 1
       86 SETTABLEKS                       R13 R12 K22 ["Position"]
       88 DUPTABLE                         R13 K33 [{"Layout", "Label", "Dropdown"}]
       89 GETUPVAL                         R14 1
       90 GETTABLEKS                       R14 R14 K8 ["createElement"]
       92 LOADK                            R15 K34 ["UIListLayout"]
       93 DUPTABLE                         R16 K40 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
       94 GETIMPORT                        R17 K42 [Enum.SortOrder.LayoutOrder]
       96 SETTABLEKS                       R17 R16 K35 ["SortOrder"]
       98 GETIMPORT                        R17 K44 [Enum.FillDirection.Horizontal]
      100 SETTABLEKS                       R17 R16 K36 ["FillDirection"]
      102 GETIMPORT                        R17 K46 [UDim.new]
      104 LOADN                            R18 0
      105 LOADN                            R19 10
      106 CALL                             R17 2 1
      107 SETTABLEKS                       R17 R16 K37 ["Padding"]
      109 GETIMPORT                        R17 K48 [Enum.HorizontalAlignment.Left]
      111 SETTABLEKS                       R17 R16 K38 ["HorizontalAlignment"]
      113 GETIMPORT                        R17 K50 [Enum.VerticalAlignment.Center]
      115 SETTABLEKS                       R17 R16 K39 ["VerticalAlignment"]
      117 CALL                             R14 2 1
      118 SETTABLEKS                       R14 R13 K30 ["Layout"]
      120 GETUPVAL                         R14 1
      121 GETTABLEKS                       R14 R14 K8 ["createElement"]
      123 LOADK                            R15 K51 ["TextLabel"]
      124 DUPTABLE                         R16 K56 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
      125 GETIMPORT                        R17 K17 [UDim2.new]
      127 LOADN                            R18 0
      128 GETUPVAL                         R19 2
      129 LOADN                            R20 1
      130 LOADN                            R21 0
      131 CALL                             R17 4 1
      132 SETTABLEKS                       R17 R16 K10 ["Size"]
      134 LOADK                            R19 K57 ["Dialog"]
      135 LOADK                            R20 K58 ["ScaleUnit"]
      136 NAMECALL                         R17 R4 K59 ["getText"]
      138 CALL                             R17 3 1
      139 SETTABLEKS                       R17 R16 K4 ["Text"]
      141 GETIMPORT                        R17 K60 [Enum.TextXAlignment.Left]
      143 SETTABLEKS                       R17 R16 K52 ["TextXAlignment"]
      145 GETTABLEKS                       R17 R2 K61 ["textSize"]
      147 SETTABLEKS                       R17 R16 K53 ["TextSize"]
      149 GETTABLEKS                       R17 R2 K62 ["textColor"]
      151 SETTABLEKS                       R17 R16 K54 ["TextColor3"]
      153 GETTABLEKS                       R17 R1 K63 ["font"]
      155 SETTABLEKS                       R17 R16 K55 ["Font"]
      157 CALL                             R14 2 1
      158 SETTABLEKS                       R14 R13 K31 ["Label"]
      160 GETUPVAL                         R14 1
      161 GETTABLEKS                       R14 R14 K8 ["createElement"]
      163 GETUPVAL                         R15 5
      164 DUPTABLE                         R16 K68 [{["Size"], ["Items"], ["SelectedIndex"], ["LayoutOrder"] = 2, ["OnItemActivated"]}]
      165 GETIMPORT                        R17 K17 [UDim2.new]
      167 LOADN                            R18 0
      168 GETUPVAL                         R19 3
      169 LOADN                            R20 1
      170 LOADN                            R21 0
      171 CALL                             R17 4 1
      172 SETTABLEKS                       R17 R16 K10 ["Size"]
      174 SETTABLEKS                       R5 R16 K64 ["Items"]
      176 GETTABLEKS                       R17 R0 K69 ["state"]
      178 GETTABLEKS                       R17 R17 K70 ["selectedScaleUnitIndex"]
      180 SETTABLEKS                       R17 R16 K65 ["SelectedIndex"]
      182 NEWCLOSURE                       R17 P0
      183 CAPTURE                          UPVAL U0
      184 CAPTURE                          VAL R0
      185 SETTABLEKS                       R17 R16 K67 ["OnItemActivated"]
      187 CALL                             R14 2 1
      188 SETTABLEKS                       R14 R13 K32 ["Dropdown"]
      190 CALL                             R10 3 1
      191 SETTABLEKS                       R10 R9 K19 ["Content"]
      193 CALL                             R6 3 -1
      194 RETURN                           R6 -1

PROTO_9:
        0 ORK                              R2 R0 K0 [""]
        1 FASTCALL1                        TOSTRING R2 ; [+2]
        2 GETIMPORT                        R1 K2 [tostring]
        4 CALL                             R1 1 1
        5 LOADK                            R3 K3 ["^%s*(.-)%s*$"]
        6 NAMECALL                         R1 R1 K4 ["match"]
        8 CALL                             R1 2 1
        9 FASTCALL1                        TONUMBER R1 ; [+3]
       10 MOVE                             R3 R1
       11 GETIMPORT                        R2 K6 [tonumber]
       13 CALL                             R2 1 1
       14 JUMPIFNOT                        R2 ; [+16]
       15 LOADN                            R3 0
       16 JUMPIFNOTLT                      R3 R2 ; [+14]
       18 GETUPVAL                         R3 0
       19 DUPTABLE                         R5 K8 [{"scaleFactorText"}]
       20 GETIMPORT                        R6 K11 [string.format]
       22 LOADK                            R7 K12 ["%g"]
       23 MOVE                             R8 R2
       24 CALL                             R6 2 1
       25 SETTABLEKS                       R6 R5 K7 ["scaleFactorText"]
       27 NAMECALL                         R3 R3 K13 ["setState"]
       29 CALL                             R3 2 0
       30 RETURN                           R0 0
       31 GETUPVAL                         R3 0
       32 DUPTABLE                         R5 K8 [{"scaleFactorText"}]
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K14 ["state"]
       36 GETTABLEKS                       R6 R6 K7 ["scaleFactorText"]
       38 SETTABLEKS                       R6 R5 K7 ["scaleFactorText"]
       40 NAMECALL                         R3 R3 K13 ["setState"]
       42 CALL                             R3 2 0
       43 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R4 K1 ["Localization"]
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K2 ["createElement"]
        7 LOADK                            R6 K3 ["Frame"]
        8 DUPTABLE                         R7 K8 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
        9 GETIMPORT                        R8 K11 [UDim2.new]
       11 LOADN                            R9 1
       12 LOADN                            R10 0
       13 LOADN                            R11 0
       14 LOADN                            R12 24
       15 CALL                             R8 4 1
       16 SETTABLEKS                       R8 R7 K4 ["Size"]
       18 ORK                              R8 R3 K12 [4]
       19 SETTABLEKS                       R8 R7 K7 ["LayoutOrder"]
       21 DUPTABLE                         R8 K14 [{"Content"}]
       22 GETUPVAL                         R9 0
       23 GETTABLEKS                       R9 R9 K2 ["createElement"]
       25 LOADK                            R10 K3 ["Frame"]
       26 DUPTABLE                         R11 K17 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       27 GETIMPORT                        R12 K11 [UDim2.new]
       29 LOADN                            R13 0
       30 GETUPVAL                         R16 1
       31 ADDK                             R15 R16 K18 [10]
       32 GETUPVAL                         R16 2
       33 ADD                              R14 R15 R16
       34 LOADN                            R15 1
       35 LOADN                            R16 0
       36 CALL                             R12 4 1
       37 SETTABLEKS                       R12 R11 K4 ["Size"]
       39 GETUPVAL                         R13 3
       40 CALL                             R13 0 1
       41 JUMPIFNOT                        R13 ; [+6]
       42 GETIMPORT                        R12 K20 [Vector2.new]
       44 LOADN                            R13 0
       45 LOADK                            R14 K21 [0.5]
       46 CALL                             R12 2 1
       47 JUMP                             ; [+5]
       48 GETIMPORT                        R12 K20 [Vector2.new]
       50 LOADK                            R13 K21 [0.5]
       51 LOADK                            R14 K21 [0.5]
       52 CALL                             R12 2 1
       53 SETTABLEKS                       R12 R11 K15 ["AnchorPoint"]
       55 GETUPVAL                         R13 3
       56 CALL                             R13 0 1
       57 JUMPIFNOT                        R13 ; [+6]
       58 GETIMPORT                        R12 K23 [UDim2.fromScale]
       60 LOADN                            R13 0
       61 LOADK                            R14 K21 [0.5]
       62 CALL                             R12 2 1
       63 JUMP                             ; [+5]
       64 GETIMPORT                        R12 K23 [UDim2.fromScale]
       66 LOADK                            R13 K21 [0.5]
       67 LOADK                            R14 K21 [0.5]
       68 CALL                             R12 2 1
       69 SETTABLEKS                       R12 R11 K16 ["Position"]
       71 DUPTABLE                         R12 K27 [{"Layout", "Label", "Input"}]
       72 GETUPVAL                         R13 0
       73 GETTABLEKS                       R13 R13 K2 ["createElement"]
       75 LOADK                            R14 K28 ["UIListLayout"]
       76 DUPTABLE                         R15 K34 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
       77 GETIMPORT                        R16 K36 [Enum.SortOrder.LayoutOrder]
       79 SETTABLEKS                       R16 R15 K29 ["SortOrder"]
       81 GETIMPORT                        R16 K38 [Enum.FillDirection.Horizontal]
       83 SETTABLEKS                       R16 R15 K30 ["FillDirection"]
       85 GETIMPORT                        R16 K40 [UDim.new]
       87 LOADN                            R17 0
       88 LOADN                            R18 10
       89 CALL                             R16 2 1
       90 SETTABLEKS                       R16 R15 K31 ["Padding"]
       92 GETIMPORT                        R16 K42 [Enum.HorizontalAlignment.Left]
       94 SETTABLEKS                       R16 R15 K32 ["HorizontalAlignment"]
       96 GETIMPORT                        R16 K44 [Enum.VerticalAlignment.Center]
       98 SETTABLEKS                       R16 R15 K33 ["VerticalAlignment"]
      100 CALL                             R13 2 1
      101 SETTABLEKS                       R13 R12 K24 ["Layout"]
      103 GETUPVAL                         R13 0
      104 GETTABLEKS                       R13 R13 K2 ["createElement"]
      106 LOADK                            R14 K45 ["TextLabel"]
      107 DUPTABLE                         R15 K51 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
      108 GETIMPORT                        R16 K11 [UDim2.new]
      110 LOADN                            R17 0
      111 GETUPVAL                         R18 1
      112 LOADN                            R19 1
      113 LOADN                            R20 0
      114 CALL                             R16 4 1
      115 SETTABLEKS                       R16 R15 K4 ["Size"]
      117 LOADK                            R18 K52 ["Dialog"]
      118 LOADK                            R19 K53 ["ScaleFactor"]
      119 NAMECALL                         R16 R4 K54 ["getText"]
      121 CALL                             R16 3 1
      122 SETTABLEKS                       R16 R15 K46 ["Text"]
      124 GETIMPORT                        R16 K55 [Enum.TextXAlignment.Left]
      126 SETTABLEKS                       R16 R15 K47 ["TextXAlignment"]
      128 GETTABLEKS                       R16 R2 K56 ["textSize"]
      130 SETTABLEKS                       R16 R15 K48 ["TextSize"]
      132 GETTABLEKS                       R16 R2 K57 ["textColor"]
      134 SETTABLEKS                       R16 R15 K49 ["TextColor3"]
      136 GETTABLEKS                       R16 R1 K58 ["font"]
      138 SETTABLEKS                       R16 R15 K50 ["Font"]
      140 CALL                             R13 2 1
      141 SETTABLEKS                       R13 R12 K25 ["Label"]
      143 GETUPVAL                         R13 0
      144 GETTABLEKS                       R13 R13 K2 ["createElement"]
      146 GETUPVAL                         R14 4
      147 DUPTABLE                         R15 K61 [{["Size"], ["Text"], ["LayoutOrder"] = 2, ["OnFocusLost"]}]
      148 GETIMPORT                        R16 K11 [UDim2.new]
      150 LOADN                            R17 0
      151 GETUPVAL                         R18 2
      152 LOADN                            R19 1
      153 LOADN                            R20 0
      154 CALL                             R16 4 1
      155 SETTABLEKS                       R16 R15 K4 ["Size"]
      157 GETTABLEKS                       R16 R0 K62 ["state"]
      159 GETTABLEKS                       R16 R16 K63 ["scaleFactorText"]
      161 SETTABLEKS                       R16 R15 K46 ["Text"]
      163 NEWCLOSURE                       R16 P0
      164 CAPTURE                          VAL R0
      165 SETTABLEKS                       R16 R15 K60 ["OnFocusLost"]
      167 CALL                             R13 2 1
      168 SETTABLEKS                       R13 R12 K26 ["Input"]
      170 CALL                             R9 3 1
      171 SETTABLEKS                       R9 R8 K13 ["Content"]
      173 CALL                             R5 3 -1
      174 RETURN                           R5 -1

PROTO_11:
        0 GETIMPORT                        R1 K1 [ipairs]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 3
        4 FORGPREP_INEXT                   R1
        5 JUMPIFNOTEQ                      R5 R0 ; [+9]
        7 GETUPVAL                         R6 1
        8 DUPTABLE                         R8 K3 [{"selectedTrackIndex"}]
        9 SETTABLEKS                       R4 R8 K2 ["selectedTrackIndex"]
       11 NAMECALL                         R6 R6 K4 ["setState"]
       13 CALL                             R6 2 0
       14 RETURN                           R0 0
       15 FORGLOOP                         R1 2 [inext] ; [-11]
       17 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R4 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R4 K1 ["Localization"]
        4 GETTABLEKS                       R5 R0 K0 ["props"]
        6 GETTABLEKS                       R5 R5 K2 ["TrackSelectionItems"]
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K3 ["createElement"]
       11 LOADK                            R7 K4 ["Frame"]
       12 DUPTABLE                         R8 K9 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       13 GETIMPORT                        R9 K12 [UDim2.new]
       15 LOADN                            R10 1
       16 LOADN                            R11 0
       17 LOADN                            R12 0
       18 LOADN                            R13 24
       19 CALL                             R9 4 1
       20 SETTABLEKS                       R9 R8 K5 ["Size"]
       22 SETTABLEKS                       R3 R8 K8 ["LayoutOrder"]
       24 DUPTABLE                         R9 K14 [{"Content"}]
       25 GETUPVAL                         R10 0
       26 GETTABLEKS                       R10 R10 K3 ["createElement"]
       28 LOADK                            R11 K4 ["Frame"]
       29 DUPTABLE                         R12 K17 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
       30 GETIMPORT                        R13 K12 [UDim2.new]
       32 LOADN                            R14 0
       33 GETUPVAL                         R17 1
       34 ADDK                             R16 R17 K18 [10]
       35 GETUPVAL                         R17 2
       36 ADD                              R15 R16 R17
       37 LOADN                            R16 1
       38 LOADN                            R17 0
       39 CALL                             R13 4 1
       40 SETTABLEKS                       R13 R12 K5 ["Size"]
       42 GETIMPORT                        R13 K20 [Vector2.new]
       44 LOADN                            R14 0
       45 LOADK                            R15 K21 [0.5]
       46 CALL                             R13 2 1
       47 SETTABLEKS                       R13 R12 K15 ["AnchorPoint"]
       49 GETIMPORT                        R13 K23 [UDim2.fromScale]
       51 LOADN                            R14 0
       52 LOADK                            R15 K21 [0.5]
       53 CALL                             R13 2 1
       54 SETTABLEKS                       R13 R12 K16 ["Position"]
       56 DUPTABLE                         R13 K27 [{"Layout", "Label", "Dropdown"}]
       57 GETUPVAL                         R14 0
       58 GETTABLEKS                       R14 R14 K3 ["createElement"]
       60 LOADK                            R15 K28 ["UIListLayout"]
       61 DUPTABLE                         R16 K34 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
       62 GETIMPORT                        R17 K36 [Enum.SortOrder.LayoutOrder]
       64 SETTABLEKS                       R17 R16 K29 ["SortOrder"]
       66 GETIMPORT                        R17 K38 [Enum.FillDirection.Horizontal]
       68 SETTABLEKS                       R17 R16 K30 ["FillDirection"]
       70 GETIMPORT                        R17 K40 [UDim.new]
       72 LOADN                            R18 0
       73 LOADN                            R19 10
       74 CALL                             R17 2 1
       75 SETTABLEKS                       R17 R16 K31 ["Padding"]
       77 GETIMPORT                        R17 K42 [Enum.HorizontalAlignment.Left]
       79 SETTABLEKS                       R17 R16 K32 ["HorizontalAlignment"]
       81 GETIMPORT                        R17 K44 [Enum.VerticalAlignment.Center]
       83 SETTABLEKS                       R17 R16 K33 ["VerticalAlignment"]
       85 CALL                             R14 2 1
       86 SETTABLEKS                       R14 R13 K24 ["Layout"]
       88 GETUPVAL                         R14 0
       89 GETTABLEKS                       R14 R14 K3 ["createElement"]
       91 LOADK                            R15 K45 ["TextLabel"]
       92 DUPTABLE                         R16 K51 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
       93 GETIMPORT                        R17 K12 [UDim2.new]
       95 LOADN                            R18 0
       96 GETUPVAL                         R19 1
       97 LOADN                            R20 1
       98 LOADN                            R21 0
       99 CALL                             R17 4 1
      100 SETTABLEKS                       R17 R16 K5 ["Size"]
      102 LOADK                            R19 K52 ["Dialog"]
      103 LOADK                            R20 K53 ["AnimationTrack"]
      104 NAMECALL                         R17 R4 K54 ["getText"]
      106 CALL                             R17 3 1
      107 SETTABLEKS                       R17 R16 K46 ["Text"]
      109 GETIMPORT                        R17 K55 [Enum.TextXAlignment.Left]
      111 SETTABLEKS                       R17 R16 K47 ["TextXAlignment"]
      113 GETTABLEKS                       R17 R2 K56 ["textSize"]
      115 SETTABLEKS                       R17 R16 K48 ["TextSize"]
      117 GETTABLEKS                       R17 R2 K57 ["textColor"]
      119 SETTABLEKS                       R17 R16 K49 ["TextColor3"]
      121 GETTABLEKS                       R17 R1 K58 ["font"]
      123 SETTABLEKS                       R17 R16 K50 ["Font"]
      125 CALL                             R14 2 1
      126 SETTABLEKS                       R14 R13 K25 ["Label"]
      128 GETUPVAL                         R14 0
      129 GETTABLEKS                       R14 R14 K3 ["createElement"]
      131 GETUPVAL                         R15 3
      132 DUPTABLE                         R16 K64 [{["Size"], ["Items"], ["SelectedIndex"], ["LayoutOrder"] = 2, ["TextTruncate"], ["OnItemActivated"]}]
      133 GETIMPORT                        R17 K12 [UDim2.new]
      135 LOADN                            R18 0
      136 GETUPVAL                         R19 2
      137 LOADN                            R20 1
      138 LOADN                            R21 0
      139 CALL                             R17 4 1
      140 SETTABLEKS                       R17 R16 K5 ["Size"]
      142 SETTABLEKS                       R5 R16 K59 ["Items"]
      144 GETTABLEKS                       R17 R0 K65 ["state"]
      146 GETTABLEKS                       R17 R17 K66 ["selectedTrackIndex"]
      148 SETTABLEKS                       R17 R16 K60 ["SelectedIndex"]
      150 GETIMPORT                        R17 K68 [Enum.TextTruncate.AtEnd]
      152 SETTABLEKS                       R17 R16 K62 ["TextTruncate"]
      154 NEWCLOSURE                       R17 P0
      155 CAPTURE                          VAL R5
      156 CAPTURE                          VAL R0
      157 SETTABLEKS                       R17 R16 K63 ["OnItemActivated"]
      159 CALL                             R14 2 1
      160 SETTABLEKS                       R14 R13 K26 ["Dropdown"]
      162 CALL                             R10 3 1
      163 SETTABLEKS                       R10 R9 K13 ["Content"]
      165 CALL                             R6 3 -1
      166 RETURN                           R6 -1

PROTO_13:
        0 GETUPVAL                         R5 0
        1 CALL                             R5 0 1
        2 JUMPIFNOT                        R5 ; [+5]
        3 GETTABLEKS                       R4 R0 K0 ["state"]
        5 GETTABLEKS                       R4 R4 K1 ["selectedDropdownIndex"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R4
        9 GETUPVAL                         R6 1
       10 CALL                             R6 0 1
       11 JUMPIFNOT                        R6 ; [+5]
       12 GETTABLEKS                       R5 R0 K0 ["state"]
       14 GETTABLEKS                       R5 R5 K2 ["selectedTrackIndex"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R5
       18 GETUPVAL                         R6 2
       19 CALL                             R6 0 1
       20 JUMPIFNOT                        R6 ; [+66]
       21 GETUPVAL                         R7 3
       22 GETTABLEKS                       R8 R0 K0 ["state"]
       24 GETTABLEKS                       R8 R8 K3 ["selectedScaleUnitIndex"]
       26 GETTABLE                         R6 R7 R8
       27 GETTABLEKS                       R9 R0 K0 ["state"]
       29 GETTABLEKS                       R9 R9 K5 ["scaleFactorText"]
       31 FASTCALL1                        TONUMBER R9 ; [+2]
       32 GETIMPORT                        R8 K7 [tonumber]
       34 CALL                             R8 1 1
       35 ORK                              R7 R8 K4 [1]
       36 GETUPVAL                         R8 4
       37 CALL                             R8 0 1
       38 JUMPIFNOT                        R8 ; [+15]
       39 GETTABLEKS                       R8 R1 K8 ["OnButtonClicked"]
       41 MOVE                             R9 R2
       42 GETTABLEKS                       R10 R0 K0 ["state"]
       44 GETTABLEKS                       R10 R10 K9 ["selectedValue"]
       46 GETTABLEKS                       R12 R6 K10 ["Factor"]
       48 MUL                              R11 R12 R7
       49 MOVE                             R12 R4
       50 MOVE                             R13 R3
       51 MOVE                             R14 R5
       52 CALL                             R8 6 0
       53 RETURN                           R0 0
       54 GETUPVAL                         R8 0
       55 CALL                             R8 0 1
       56 JUMPIFNOT                        R8 ; [+15]
       57 GETTABLEKS                       R8 R1 K8 ["OnButtonClicked"]
       59 MOVE                             R9 R2
       60 GETTABLEKS                       R10 R0 K0 ["state"]
       62 GETTABLEKS                       R10 R10 K9 ["selectedValue"]
       64 GETTABLEKS                       R12 R6 K10 ["Factor"]
       66 MUL                              R11 R12 R7
       67 MOVE                             R12 R4
       68 LOADNIL                          R13
       69 MOVE                             R14 R5
       70 CALL                             R8 6 0
       71 RETURN                           R0 0
       72 GETTABLEKS                       R8 R1 K8 ["OnButtonClicked"]
       74 MOVE                             R9 R2
       75 GETTABLEKS                       R10 R0 K0 ["state"]
       77 GETTABLEKS                       R10 R10 K9 ["selectedValue"]
       79 GETTABLEKS                       R12 R6 K10 ["Factor"]
       81 MUL                              R11 R12 R7
       82 LOADNIL                          R12
       83 LOADNIL                          R13
       84 MOVE                             R14 R5
       85 CALL                             R8 6 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R6 4
       88 CALL                             R6 0 1
       89 JUMPIFNOT                        R6 ; [+13]
       90 GETTABLEKS                       R6 R1 K8 ["OnButtonClicked"]
       92 MOVE                             R7 R2
       93 GETTABLEKS                       R8 R0 K0 ["state"]
       95 GETTABLEKS                       R8 R8 K9 ["selectedValue"]
       97 LOADNIL                          R9
       98 MOVE                             R10 R4
       99 MOVE                             R11 R3
      100 MOVE                             R12 R5
      101 CALL                             R6 6 0
      102 RETURN                           R0 0
      103 GETUPVAL                         R6 0
      104 CALL                             R6 0 1
      105 JUMPIFNOT                        R6 ; [+13]
      106 GETTABLEKS                       R6 R1 K8 ["OnButtonClicked"]
      108 MOVE                             R7 R2
      109 GETTABLEKS                       R8 R0 K0 ["state"]
      111 GETTABLEKS                       R8 R8 K9 ["selectedValue"]
      113 LOADNIL                          R9
      114 MOVE                             R10 R4
      115 LOADNIL                          R11
      116 MOVE                             R12 R5
      117 CALL                             R6 6 0
      118 RETURN                           R0 0
      119 GETTABLEKS                       R6 R1 K8 ["OnButtonClicked"]
      121 MOVE                             R7 R2
      122 GETTABLEKS                       R8 R0 K0 ["state"]
      124 GETTABLEKS                       R8 R8 K9 ["selectedValue"]
      126 LOADNIL                          R9
      127 LOADNIL                          R10
      128 LOADNIL                          R11
      129 MOVE                             R12 R5
      130 CALL                             R6 6 0
      131 RETURN                           R0 0

PROTO_14:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 CALL                             R2 0 1
        3 JUMPIFNOT                        R2 ; [+16]
        4 GETUPVAL                         R2 1
        5 NAMECALL                         R2 R2 K0 ["getRigTypeItems"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K1 ["state"]
       11 GETTABLEKS                       R4 R4 K2 ["selectedRigTypeIndex"]
       13 GETTABLE                         R3 R2 R4
       14 JUMPIFNOT                        R3 ; [+3]
       15 GETTABLEKS                       R4 R3 K3 ["Key"]
       17 JUMPIF                           R4 ; [+1]
       18 LOADK                            R4 K4 ["R15"]
       19 MOVE                             R1 R4
       20 GETUPVAL                         R2 2
       21 CALL                             R2 0 1
       22 JUMPIF                           R2 ; [+3]
       23 GETUPVAL                         R2 3
       24 CALL                             R2 0 1
       25 JUMPIFNOT                        R2 ; [+9]
       26 GETUPVAL                         R2 4
       27 GETTABLEKS                       R2 R2 K5 ["invokeOnButtonClicked"]
       29 GETUPVAL                         R3 1
       30 GETUPVAL                         R4 5
       31 MOVE                             R5 R0
       32 MOVE                             R6 R1
       33 CALL                             R2 4 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R3 6
       36 CALL                             R3 0 1
       37 JUMPIFNOT                        R3 ; [+6]
       38 GETUPVAL                         R2 1
       39 GETTABLEKS                       R2 R2 K1 ["state"]
       41 GETTABLEKS                       R2 R2 K6 ["selectedTrackIndex"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R2
       45 GETUPVAL                         R3 0
       46 CALL                             R3 0 1
       47 JUMPIFNOT                        R3 ; [+15]
       48 GETUPVAL                         R3 5
       49 GETTABLEKS                       R3 R3 K7 ["OnButtonClicked"]
       51 MOVE                             R4 R0
       52 GETUPVAL                         R5 1
       53 GETTABLEKS                       R5 R5 K1 ["state"]
       55 GETTABLEKS                       R5 R5 K8 ["selectedValue"]
       57 LOADNIL                          R6
       58 LOADNIL                          R7
       59 MOVE                             R8 R1
       60 MOVE                             R9 R2
       61 CALL                             R3 6 0
       62 RETURN                           R0 0
       63 GETUPVAL                         R3 5
       64 GETTABLEKS                       R3 R3 K7 ["OnButtonClicked"]
       66 MOVE                             R4 R0
       67 GETUPVAL                         R5 1
       68 GETTABLEKS                       R5 R5 K1 ["state"]
       70 GETTABLEKS                       R5 R5 K8 ["selectedValue"]
       72 LOADNIL                          R6
       73 LOADNIL                          R7
       74 LOADNIL                          R8
       75 MOVE                             R9 R2
       76 CALL                             R3 6 0
       77 RETURN                           R0 0

PROTO_15:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["dialogTheme"]
        6 GETTABLEKS                       R5 R1 K4 ["HeaderText"]
        8 ORK                              R4 R5 K3 [""]
        9 GETTABLEKS                       R5 R1 K5 ["SelectionGroupOptions"]
       11 JUMPIF                           R5 ; [+2]
       12 NEWTABLE                         R5 0 0
       14 LENGTH                           R6 R5
       15 GETUPVAL                         R7 0
       16 MOVE                             R9 R4
       17 GETTABLEKS                       R10 R3 K6 ["textSize"]
       19 GETTABLEKS                       R11 R2 K7 ["font"]
       21 GETUPVAL                         R12 1
       22 NAMECALL                         R7 R7 K8 ["GetTextSize"]
       24 CALL                             R7 5 1
       25 MULK                             R9 R6 K9 [20]
       26 LOADN                            R11 0
       27 JUMPIFNOTLT                      R11 R6 ; [+5]
       29 GETUPVAL                         R11 2
       30 SUBK                             R12 R6 K10 [1]
       31 MUL                              R10 R11 R12
       32 JUMPIF                           R10 ; [+1]
       33 LOADN                            R10 0
       34 ADD                              R8 R9 R10
       35 LOADN                            R9 0
       36 GETUPVAL                         R10 3
       37 CALL                             R10 0 1
       38 JUMPIFNOT                        R10 ; [+2]
       39 GETUPVAL                         R10 4
       40 ADDK                             R9 R10 K11 [24]
       41 LOADN                            R10 0
       42 GETUPVAL                         R11 5
       43 CALL                             R11 0 1
       44 JUMPIFNOT                        R11 ; [+5]
       45 GETTABLEKS                       R11 R1 K12 ["TrackSelectionItems"]
       47 JUMPIFNOT                        R11 ; [+2]
       48 GETUPVAL                         R11 4
       49 ADDK                             R10 R11 K11 [24]
       50 LOADNIL                          R11
       51 GETUPVAL                         R12 6
       52 CALL                             R12 0 1
       53 JUMPIFNOT                        R12 ; [+28]
       54 GETTABLEKS                       R20 R7 K13 ["Y"]
       56 GETUPVAL                         R21 4
       57 ADD                              R19 R20 R21
       58 ADD                              R18 R19 R9
       59 ADD                              R17 R18 R10
       60 ADD                              R16 R17 R8
       61 GETUPVAL                         R17 4
       62 ADD                              R15 R16 R17
       63 ADDK                             R14 R15 K11 [24]
       64 GETUPVAL                         R15 4
       65 ADD                              R13 R14 R15
       66 ADDK                             R12 R13 K11 [24]
       67 GETUPVAL                         R16 7
       68 GETTABLEKS                       R16 R16 K15 ["PROMPT_VERTICAL_PADDING"]
       70 MULK                             R15 R16 K14 [2]
       71 GETUPVAL                         R17 4
       72 MULK                             R16 R17 K14 [2]
       73 ADD                              R14 R15 R16
       74 ADD                              R13 R14 R12
       75 GETUPVAL                         R14 7
       76 GETTABLEKS                       R14 R14 K16 ["PROMPT_BUTTON_SIZE"]
       78 GETTABLEKS                       R14 R14 K13 ["Y"]
       80 ADD                              R11 R13 R14
       81 JUMP                             ; [+22]
       82 GETUPVAL                         R16 7
       83 GETTABLEKS                       R16 R16 K17 ["TRACK_HEIGHT"]
       85 GETUPVAL                         R17 4
       86 ADD                              R15 R16 R17
       87 ADD                              R14 R15 R9
       88 ADD                              R13 R14 R10
       89 ADD                              R12 R13 R8
       90 GETUPVAL                         R16 7
       91 GETTABLEKS                       R16 R16 K15 ["PROMPT_VERTICAL_PADDING"]
       93 MULK                             R15 R16 K14 [2]
       94 GETUPVAL                         R17 4
       95 MULK                             R16 R17 K14 [2]
       96 ADD                              R14 R15 R16
       97 ADD                              R13 R14 R12
       98 GETUPVAL                         R14 7
       99 GETTABLEKS                       R14 R14 K16 ["PROMPT_BUTTON_SIZE"]
      101 GETTABLEKS                       R14 R14 K13 ["Y"]
      103 ADD                              R11 R13 R14
      104 MOVE                             R14 R2
      105 MOVE                             R15 R3
      106 MOVE                             R16 R6
      107 NAMECALL                         R12 R0 K18 ["renderRadioButtons"]
      109 CALL                             R12 4 1
      110 GETUPVAL                         R13 8
      111 GETTABLEKS                       R13 R13 K19 ["createElement"]
      113 GETUPVAL                         R14 9
      114 DUPTABLE                         R15 K24 [{"Size", "ContentHeight", "Buttons", "OnButtonClicked"}]
      115 GETIMPORT                        R16 K27 [UDim2.fromOffset]
      117 GETUPVAL                         R17 10
      118 MOVE                             R18 R11
      119 CALL                             R16 2 1
      120 SETTABLEKS                       R16 R15 K20 ["Size"]
      122 SETTABLEKS                       R11 R15 K21 ["ContentHeight"]
      124 GETTABLEKS                       R16 R0 K0 ["props"]
      126 GETTABLEKS                       R16 R16 K22 ["Buttons"]
      128 SETTABLEKS                       R16 R15 K22 ["Buttons"]
      130 NEWCLOSURE                       R16 P0
      131 CAPTURE                          UPVAL U3
      132 CAPTURE                          VAL R0
      133 CAPTURE                          UPVAL U6
      134 CAPTURE                          UPVAL U11
      135 CAPTURE                          UPVAL U12
      136 CAPTURE                          VAL R1
      137 CAPTURE                          UPVAL U5
      138 SETTABLEKS                       R16 R15 K23 ["OnButtonClicked"]
      140 DUPTABLE                         R16 K29 [{"Content"}]
      141 GETUPVAL                         R17 8
      142 GETTABLEKS                       R17 R17 K19 ["createElement"]
      144 LOADK                            R18 K30 ["Frame"]
      145 DUPTABLE                         R19 K32 [{["Size"], ["BackgroundTransparency"] = 1}]
      146 GETIMPORT                        R20 K34 [UDim2.fromScale]
      148 LOADN                            R21 1
      149 LOADN                            R22 1
      150 CALL                             R20 2 1
      151 SETTABLEKS                       R20 R19 K20 ["Size"]
      153 DUPTABLE                         R20 K43 [{"Padding", "Layout", "HeaderText", "RigTypeRow", "RadioGroup", "ScaleUnitRow", "ScaleFactorRow", "TrackSelectionRow", "BottomMargin"}]
      154 GETUPVAL                         R21 8
      155 GETTABLEKS                       R21 R21 K19 ["createElement"]
      157 LOADK                            R22 K44 ["UIPadding"]
      158 DUPTABLE                         R23 K47 [{"PaddingLeft", "PaddingRight"}]
      159 GETIMPORT                        R24 K50 [UDim.new]
      161 LOADN                            R25 0
      162 GETUPVAL                         R26 13
      163 CALL                             R24 2 1
      164 SETTABLEKS                       R24 R23 K45 ["PaddingLeft"]
      166 GETIMPORT                        R24 K50 [UDim.new]
      168 LOADN                            R25 0
      169 GETUPVAL                         R26 13
      170 CALL                             R24 2 1
      171 SETTABLEKS                       R24 R23 K46 ["PaddingRight"]
      173 CALL                             R21 2 1
      174 SETTABLEKS                       R21 R20 K35 ["Padding"]
      176 GETUPVAL                         R21 8
      177 GETTABLEKS                       R21 R21 K19 ["createElement"]
      179 LOADK                            R22 K51 ["UIListLayout"]
      180 DUPTABLE                         R23 K56 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
      181 GETIMPORT                        R24 K59 [Enum.SortOrder.LayoutOrder]
      183 SETTABLEKS                       R24 R23 K52 ["SortOrder"]
      185 GETIMPORT                        R24 K61 [Enum.FillDirection.Vertical]
      187 SETTABLEKS                       R24 R23 K53 ["FillDirection"]
      189 GETIMPORT                        R24 K50 [UDim.new]
      191 LOADN                            R25 0
      192 GETUPVAL                         R26 4
      193 CALL                             R24 2 1
      194 SETTABLEKS                       R24 R23 K35 ["Padding"]
      196 GETIMPORT                        R24 K63 [Enum.HorizontalAlignment.Left]
      198 SETTABLEKS                       R24 R23 K54 ["HorizontalAlignment"]
      200 GETIMPORT                        R24 K65 [Enum.VerticalAlignment.Top]
      202 SETTABLEKS                       R24 R23 K55 ["VerticalAlignment"]
      204 CALL                             R21 2 1
      205 SETTABLEKS                       R21 R20 K36 ["Layout"]
      207 MOVE                             R21 R4
      208 JUMPIFNOT                        R21 ; [+38]
      209 GETUPVAL                         R21 8
      210 GETTABLEKS                       R21 R21 K19 ["createElement"]
      212 LOADK                            R22 K66 ["TextLabel"]
      213 DUPTABLE                         R23 K75 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"], ["TextSize"], ["TextColor3"], ["Font"], ["LayoutOrder"] = 1}]
      214 GETIMPORT                        R24 K76 [UDim2.new]
      216 LOADN                            R25 1
      217 LOADN                            R26 0
      218 LOADN                            R27 0
      219 GETTABLEKS                       R28 R7 K13 ["Y"]
      221 CALL                             R24 4 1
      222 SETTABLEKS                       R24 R23 K20 ["Size"]
      224 SETTABLEKS                       R4 R23 K67 ["Text"]
      226 GETIMPORT                        R24 K77 [Enum.TextXAlignment.Left]
      228 SETTABLEKS                       R24 R23 K70 ["TextXAlignment"]
      230 GETIMPORT                        R24 K78 [Enum.TextYAlignment.Top]
      232 SETTABLEKS                       R24 R23 K71 ["TextYAlignment"]
      234 GETTABLEKS                       R24 R3 K79 ["headerTextSize"]
      236 SETTABLEKS                       R24 R23 K72 ["TextSize"]
      238 GETTABLEKS                       R24 R3 K80 ["textColor"]
      240 SETTABLEKS                       R24 R23 K73 ["TextColor3"]
      242 GETTABLEKS                       R24 R3 K81 ["headerFont"]
      244 SETTABLEKS                       R24 R23 K74 ["Font"]
      246 CALL                             R21 2 1
      247 SETTABLEKS                       R21 R20 K4 ["HeaderText"]
      249 GETUPVAL                         R22 3
      250 CALL                             R22 0 1
      251 JUMPIFNOT                        R22 ; [+6]
      252 MOVE                             R23 R2
      253 MOVE                             R24 R3
      254 NAMECALL                         R21 R0 K82 ["renderRigTypeRow"]
      256 CALL                             R21 3 1
      257 JUMP                             ; [+1]
      258 LOADNIL                          R21
      259 SETTABLEKS                       R21 R20 K37 ["RigTypeRow"]
      261 SETTABLEKS                       R12 R20 K38 ["RadioGroup"]
      263 GETUPVAL                         R22 6
      264 CALL                             R22 0 1
      265 JUMPIFNOT                        R22 ; [+12]
      266 MOVE                             R23 R2
      267 MOVE                             R24 R3
      268 GETUPVAL                         R26 3
      269 CALL                             R26 0 1
      270 JUMPIFNOT                        R26 ; [+2]
      271 LOADN                            R25 4
      272 JUMP                             ; [+1]
      273 LOADN                            R25 3
      274 NAMECALL                         R21 R0 K83 ["renderScaleUnitRow"]
      276 CALL                             R21 4 1
      277 JUMP                             ; [+1]
      278 LOADNIL                          R21
      279 SETTABLEKS                       R21 R20 K39 ["ScaleUnitRow"]
      281 GETUPVAL                         R22 6
      282 CALL                             R22 0 1
      283 JUMPIFNOT                        R22 ; [+12]
      284 MOVE                             R23 R2
      285 MOVE                             R24 R3
      286 GETUPVAL                         R26 3
      287 CALL                             R26 0 1
      288 JUMPIFNOT                        R26 ; [+2]
      289 LOADN                            R25 5
      290 JUMP                             ; [+1]
      291 LOADN                            R25 4
      292 NAMECALL                         R21 R0 K84 ["renderScaleFactorRow"]
      294 CALL                             R21 4 1
      295 JUMP                             ; [+1]
      296 LOADNIL                          R21
      297 SETTABLEKS                       R21 R20 K40 ["ScaleFactorRow"]
      299 GETUPVAL                         R22 5
      300 CALL                             R22 0 1
      301 JUMPIFNOT                        R22 ; [+25]
      302 GETTABLEKS                       R22 R1 K12 ["TrackSelectionItems"]
      304 JUMPIFNOT                        R22 ; [+22]
      305 MOVE                             R23 R2
      306 MOVE                             R24 R3
      307 GETUPVAL                         R26 6
      308 CALL                             R26 0 1
      309 JUMPIFNOT                        R26 ; [+7]
      310 GETUPVAL                         R26 3
      311 CALL                             R26 0 1
      312 JUMPIFNOT                        R26 ; [+2]
      313 LOADN                            R25 6
      314 JUMP                             ; [+8]
      315 LOADN                            R25 5
      316 JUMP                             ; [+6]
      317 GETUPVAL                         R26 3
      318 CALL                             R26 0 1
      319 JUMPIFNOT                        R26 ; [+2]
      320 LOADN                            R25 4
      321 JUMP                             ; [+1]
      322 LOADN                            R25 3
      323 NAMECALL                         R21 R0 K85 ["renderTrackSelectionRow"]
      325 CALL                             R21 4 1
      326 JUMP                             ; [+1]
      327 LOADNIL                          R21
      328 SETTABLEKS                       R21 R20 K41 ["TrackSelectionRow"]
      330 GETUPVAL                         R21 8
      331 GETTABLEKS                       R21 R21 K19 ["createElement"]
      333 LOADK                            R22 K30 ["Frame"]
      334 DUPTABLE                         R23 K86 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      335 GETIMPORT                        R24 K76 [UDim2.new]
      337 LOADN                            R25 1
      338 LOADN                            R26 0
      339 LOADN                            R27 0
      340 GETUPVAL                         R28 4
      341 CALL                             R24 4 1
      342 SETTABLEKS                       R24 R23 K20 ["Size"]
      344 GETUPVAL                         R25 5
      345 CALL                             R25 0 1
      346 JUMPIFNOT                        R25 ; [+20]
      347 GETTABLEKS                       R25 R1 K12 ["TrackSelectionItems"]
      349 JUMPIFNOT                        R25 ; [+17]
      350 GETUPVAL                         R25 6
      351 CALL                             R25 0 1
      352 JUMPIFNOT                        R25 ; [+7]
      353 GETUPVAL                         R25 3
      354 CALL                             R25 0 1
      355 JUMPIFNOT                        R25 ; [+2]
      356 LOADN                            R24 7
      357 JUMP                             ; [+25]
      358 LOADN                            R24 6
      359 JUMP                             ; [+23]
      360 GETUPVAL                         R25 3
      361 CALL                             R25 0 1
      362 JUMPIFNOT                        R25 ; [+2]
      363 LOADN                            R24 5
      364 JUMP                             ; [+18]
      365 LOADN                            R24 4
      366 JUMP                             ; [+16]
      367 GETUPVAL                         R25 6
      368 CALL                             R25 0 1
      369 JUMPIFNOT                        R25 ; [+7]
      370 GETUPVAL                         R25 3
      371 CALL                             R25 0 1
      372 JUMPIFNOT                        R25 ; [+2]
      373 LOADN                            R24 6
      374 JUMP                             ; [+8]
      375 LOADN                            R24 5
      376 JUMP                             ; [+6]
      377 GETUPVAL                         R25 3
      378 CALL                             R25 0 1
      379 JUMPIFNOT                        R25 ; [+2]
      380 LOADN                            R24 4
      381 JUMP                             ; [+1]
      382 LOADN                            R24 3
      383 SETTABLEKS                       R24 R23 K58 ["LayoutOrder"]
      385 CALL                             R21 2 1
      386 SETTABLEKS                       R21 R20 K42 ["BottomMargin"]
      388 CALL                             R17 3 1
      389 SETTABLEKS                       R17 R16 K28 ["Content"]
      391 CALL                             R13 3 -1
      392 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagACEImportScale"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Flags"]
       22 GETTABLEKS                       R3 R3 K9 ["getFFlagACEExtendedRestPoseOptions"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Flags"]
       31 GETTABLEKS                       R4 R4 K10 ["getFFlagACEImportSettingsDefaults"]
       33 CALL                             R3 1 1
       34 MOVE                             R5 R1
       35 CALL                             R5 0 1
       36 JUMPIFNOT                        R5 ; [+2]
       37 LOADN                            R4 520
       38 JUMP                             ; [+1]
       39 LOADN                            R4 380
       40 MOVE                             R6 R1
       41 CALL                             R6 0 1
       42 JUMPIFNOT                        R6 ; [+2]
       43 LOADN                            R5 30
       44 JUMP                             ; [+1]
       45 LOADN                            R5 8
       46 MOVE                             R7 R1
       47 CALL                             R7 0 1
       48 JUMPIFNOT                        R7 ; [+2]
       49 LOADN                            R6 12
       50 JUMP                             ; [+1]
       51 LOADN                            R6 8
       52 MOVE                             R8 R1
       53 CALL                             R8 0 1
       54 JUMPIFNOT                        R8 ; [+2]
       55 LOADN                            R7 8
       56 JUMP                             ; [+1]
       57 LOADN                            R7 5
       58 MOVE                             R9 R1
       59 CALL                             R9 0 1
       60 JUMPIFNOT                        R9 ; [+6]
       61 GETIMPORT                        R8 K13 [Vector2.new]
       63 LOADN                            R9 480
       64 LOADN                            R10 10000
       65 CALL                             R8 2 1
       66 JUMP                             ; [+5]
       67 GETIMPORT                        R8 K13 [Vector2.new]
       69 LOADN                            R9 340
       70 LOADN                            R10 10000
       71 CALL                             R8 2 1
       72 NEWTABLE                         R9 0 6
       74 DUPTABLE                         R10 K18 [{["Text"] = "Stud", ["Factor"] = 1}]
       75 DUPTABLE                         R11 K21 [{["Text"] = "Meter", ["Factor"] = 3.5714285714285716}]
       76 DUPTABLE                         R12 K24 [{["Text"] = "Centimeter", ["Factor"] = 0.03571428571428571}]
       77 DUPTABLE                         R13 K27 [{["Text"] = "Millimeter", ["Factor"] = 0.0035714285714285713}]
       78 DUPTABLE                         R14 K30 [{["Text"] = "Foot", ["Factor"] = 1.0885714285714285}]
       79 DUPTABLE                         R15 K33 [{["Text"] = "Inch", ["Factor"] = 0.09071428571428572}]
       80 SETLIST                          R9 R10 6 [1]
       82 MOVE                             R11 R1
       83 CALL                             R11 0 1
       84 JUMPIFNOT                        R11 ; [+2]
       85 LOADN                            R10 150
       86 JUMP                             ; [+1]
       87 LOADN                            R10 120
       88 MOVE                             R12 R1
       89 CALL                             R12 0 1
       90 JUMPIFNOT                        R12 ; [+2]
       91 LOADN                            R11 280
       92 JUMP                             ; [+1]
       93 LOADN                            R11 180
       94 GETIMPORT                        R12 K35 [game]
       96 LOADK                            R14 K36 ["TextService"]
       97 NAMECALL                         R12 R12 K37 ["GetService"]
       99 CALL                             R12 2 1
      100 GETIMPORT                        R13 K5 [require]
      102 GETTABLEKS                       R14 R0 K38 ["Packages"]
      104 GETTABLEKS                       R14 R14 K39 ["Roact"]
      106 CALL                             R13 1 1
      107 GETIMPORT                        R14 K5 [require]
      109 GETTABLEKS                       R15 R0 K6 ["Src"]
      111 GETTABLEKS                       R15 R15 K40 ["Util"]
      113 GETTABLEKS                       R15 R15 K41 ["Constants"]
      115 CALL                             R14 1 1
      116 GETIMPORT                        R15 K5 [require]
      118 GETTABLEKS                       R16 R0 K38 ["Packages"]
      120 GETTABLEKS                       R16 R16 K42 ["Framework"]
      122 CALL                             R15 1 1
      123 GETTABLEKS                       R16 R15 K43 ["UI"]
      125 GETTABLEKS                       R16 R16 K44 ["RadioButtonList"]
      127 GETTABLEKS                       R17 R15 K43 ["UI"]
      129 GETTABLEKS                       R17 R17 K45 ["SelectInput"]
      131 GETTABLEKS                       R18 R15 K43 ["UI"]
      133 GETTABLEKS                       R18 R18 K46 ["TextInput"]
      135 GETTABLEKS                       R19 R15 K47 ["ContextServices"]
      137 GETTABLEKS                       R20 R19 K48 ["withContext"]
      139 GETIMPORT                        R21 K5 [require]
      141 GETTABLEKS                       R22 R0 K6 ["Src"]
      143 GETTABLEKS                       R22 R22 K49 ["Components"]
      145 GETTABLEKS                       R22 R22 K50 ["EditEventsDialog"]
      147 GETTABLEKS                       R22 R22 K51 ["FocusedPrompt"]
      149 CALL                             R21 1 1
      150 GETIMPORT                        R22 K5 [require]
      152 GETTABLEKS                       R23 R0 K6 ["Src"]
      154 GETTABLEKS                       R23 R23 K7 ["Flags"]
      156 GETTABLEKS                       R23 R23 K52 ["getFFlagACEImportRigType"]
      158 CALL                             R22 1 1
      159 GETIMPORT                        R23 K5 [require]
      161 GETTABLEKS                       R24 R0 K6 ["Src"]
      163 GETTABLEKS                       R24 R24 K7 ["Flags"]
      165 GETTABLEKS                       R24 R24 K53 ["getFFlagACEImportTrackSelection"]
      167 CALL                             R23 1 1
      168 GETTABLEKS                       R24 R13 K54 ["PureComponent"]
      170 LOADK                            R26 K55 ["MultipleOptionPrompt"]
      171 NAMECALL                         R24 R24 K56 ["extend"]
      173 CALL                             R24 2 1
      174 DUPCLOSURE                       R25 K57 [PROTO_0]
      175 CAPTURE                          VAL R1
      176 CAPTURE                          VAL R22
      177 CAPTURE                          VAL R3
      178 CAPTURE                          VAL R2
      179 CAPTURE                          VAL R23
      180 SETTABLEKS                       R25 R24 K58 ["init"]
      182 DUPCLOSURE                       R25 K59 [PROTO_3]
      183 CAPTURE                          VAL R1
      184 CAPTURE                          VAL R7
      185 CAPTURE                          VAL R2
      186 CAPTURE                          VAL R10
      187 CAPTURE                          VAL R11
      188 CAPTURE                          VAL R13
      189 CAPTURE                          VAL R17
      190 CAPTURE                          VAL R22
      191 CAPTURE                          VAL R16
      192 SETTABLEKS                       R25 R24 K60 ["renderRadioButtons"]
      194 DUPCLOSURE                       R25 K61 [PROTO_4]
      195 SETTABLEKS                       R25 R24 K62 ["getRigTypeItems"]
      197 DUPCLOSURE                       R25 K63 [PROTO_6]
      198 CAPTURE                          VAL R13
      199 CAPTURE                          VAL R10
      200 CAPTURE                          VAL R11
      201 CAPTURE                          VAL R1
      202 CAPTURE                          VAL R17
      203 SETTABLEKS                       R25 R24 K64 ["renderRigTypeRow"]
      205 DUPCLOSURE                       R25 K65 [PROTO_8]
      206 CAPTURE                          VAL R9
      207 CAPTURE                          VAL R13
      208 CAPTURE                          VAL R10
      209 CAPTURE                          VAL R11
      210 CAPTURE                          VAL R1
      211 CAPTURE                          VAL R17
      212 SETTABLEKS                       R25 R24 K66 ["renderScaleUnitRow"]
      214 DUPCLOSURE                       R25 K67 [PROTO_10]
      215 CAPTURE                          VAL R13
      216 CAPTURE                          VAL R10
      217 CAPTURE                          VAL R11
      218 CAPTURE                          VAL R1
      219 CAPTURE                          VAL R18
      220 SETTABLEKS                       R25 R24 K68 ["renderScaleFactorRow"]
      222 DUPCLOSURE                       R25 K69 [PROTO_12]
      223 CAPTURE                          VAL R13
      224 CAPTURE                          VAL R10
      225 CAPTURE                          VAL R11
      226 CAPTURE                          VAL R17
      227 SETTABLEKS                       R25 R24 K70 ["renderTrackSelectionRow"]
      229 DUPCLOSURE                       R25 K71 [PROTO_13]
      230 CAPTURE                          VAL R2
      231 CAPTURE                          VAL R23
      232 CAPTURE                          VAL R1
      233 CAPTURE                          VAL R9
      234 CAPTURE                          VAL R22
      235 SETTABLEKS                       R25 R24 K72 ["invokeOnButtonClicked"]
      237 NEWCLOSURE                       R25 P8
      238 CAPTURE                          VAL R12
      239 CAPTURE                          VAL R8
      240 CAPTURE                          VAL R7
      241 CAPTURE                          VAL R22
      242 CAPTURE                          VAL R6
      243 CAPTURE                          VAL R23
      244 CAPTURE                          VAL R1
      245 CAPTURE                          VAL R14
      246 CAPTURE                          VAL R13
      247 CAPTURE                          VAL R21
      248 CAPTURE                          VAL R4
      249 CAPTURE                          VAL R2
      250 CAPTURE                          REF R24
      251 CAPTURE                          VAL R5
      252 SETTABLEKS                       R25 R24 K73 ["render"]
      254 MOVE                             R25 R20
      255 DUPTABLE                         R26 K76 [{"Stylizer", "Localization"}]
      256 GETTABLEKS                       R27 R19 K74 ["Stylizer"]
      258 SETTABLEKS                       R27 R26 K74 ["Stylizer"]
      260 GETTABLEKS                       R27 R19 K75 ["Localization"]
      262 SETTABLEKS                       R27 R26 K75 ["Localization"]
      264 CALL                             R25 1 1
      265 MOVE                             R26 R24
      266 CALL                             R25 1 1
      267 MOVE                             R24 R25
      268 CLOSEUPVALS                      R24
      269 RETURN                           R24 1
