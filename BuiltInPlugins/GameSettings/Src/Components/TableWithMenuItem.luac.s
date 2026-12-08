PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 LENGTH                           R6 R1
        3 ADDK                             R5 R6 K0 [1]
        4 DIVRK                            R4 K0 [1] R5
        5 LOADN                            R7 0
        6 LENGTH                           R5 R1
        7 LOADN                            R6 1
        8 FORNPREP                         R5
        9 GETTABLE                         R8 R1 R7
       10 LOADNIL                          R9
       11 JUMPIFNOTEQKN                    R7 K1 [0] ; [+54]
       13 GETUPVAL                         R10 0
       14 GETTABLEKS                       R10 R10 K2 ["createElement"]
       16 LOADK                            R11 K3 ["Frame"]
       17 DUPTABLE                         R12 K6 [{["Size"], ["BackgroundTransparency"] = 1}]
       18 GETIMPORT                        R13 K9 [UDim2.fromOffset]
       20 GETTABLEKS                       R14 R0 K10 ["table"]
       22 GETTABLEKS                       R14 R14 K11 ["icon"]
       24 GETTABLEKS                       R14 R14 K12 ["height"]
       26 GETTABLEKS                       R15 R0 K10 ["table"]
       28 GETTABLEKS                       R15 R15 K11 ["icon"]
       30 GETTABLEKS                       R15 R15 K12 ["height"]
       32 CALL                             R13 2 1
       33 SETTABLEKS                       R13 R12 K4 ["Size"]
       35 DUPTABLE                         R13 K14 [{"Icon"}]
       36 SETTABLEKS                       R2 R13 K13 ["Icon"]
       38 CALL                             R10 3 1
       39 GETUPVAL                         R11 0
       40 GETTABLEKS                       R11 R11 K2 ["createElement"]
       42 LOADK                            R12 K3 ["Frame"]
       43 DUPTABLE                         R13 K16 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
       44 SETTABLEKS                       R7 R13 K15 ["LayoutOrder"]
       46 GETIMPORT                        R14 K18 [UDim2.new]
       48 MOVE                             R15 R4
       49 LOADN                            R16 0
       50 LOADN                            R17 0
       51 GETTABLEKS                       R18 R0 K10 ["table"]
       53 GETTABLEKS                       R18 R18 K11 ["icon"]
       55 GETTABLEKS                       R18 R18 K12 ["height"]
       57 CALL                             R14 4 1
       58 SETTABLEKS                       R14 R13 K4 ["Size"]
       60 DUPTABLE                         R14 K14 [{"Icon"}]
       61 SETTABLEKS                       R10 R14 K13 ["Icon"]
       63 CALL                             R11 3 1
       64 MOVE                             R9 R11
       65 JUMP                             ; [+118]
       66 LENGTH                           R10 R1
       67 JUMPIFEQ                         R7 R10 ; [+56]
       69 GETUPVAL                         R10 0
       70 GETTABLEKS                       R10 R10 K2 ["createElement"]
       72 LOADK                            R11 K19 ["TextLabel"]
       73 GETUPVAL                         R12 1
       74 GETTABLEKS                       R12 R12 K20 ["Dictionary"]
       76 GETTABLEKS                       R12 R12 K21 ["join"]
       78 GETTABLEKS                       R13 R0 K22 ["fontStyle"]
       80 GETTABLEKS                       R13 R13 K23 ["Smaller"]
       82 DUPTABLE                         R14 K27 [{["Size"], ["LayoutOrder"], ["Text"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextTruncate"]}]
       83 GETIMPORT                        R15 K18 [UDim2.new]
       85 MOVE                             R16 R4
       86 LOADN                            R17 0
       87 LOADN                            R18 0
       88 GETTABLEKS                       R19 R0 K10 ["table"]
       90 GETTABLEKS                       R19 R19 K28 ["item"]
       92 GETTABLEKS                       R19 R19 K12 ["height"]
       94 CALL                             R15 4 1
       95 SETTABLEKS                       R15 R14 K4 ["Size"]
       97 SETTABLEKS                       R7 R14 K15 ["LayoutOrder"]
       99 SETTABLEKS                       R8 R14 K24 ["Text"]
      101 GETIMPORT                        R15 K31 [Enum.TextXAlignment.Left]
      103 SETTABLEKS                       R15 R14 K25 ["TextXAlignment"]
      105 GETIMPORT                        R15 K33 [Enum.TextTruncate.AtEnd]
      107 SETTABLEKS                       R15 R14 K26 ["TextTruncate"]
      109 CALL                             R12 2 1
      110 DUPTABLE                         R13 K35 [{"Tooltip"}]
      111 GETUPVAL                         R14 0
      112 GETTABLEKS                       R14 R14 K2 ["createElement"]
      114 GETUPVAL                         R15 2
      115 DUPTABLE                         R16 K38 [{["Text"], ["Enabled"] = True}]
      116 SETTABLEKS                       R8 R16 K24 ["Text"]
      118 CALL                             R14 2 1
      119 SETTABLEKS                       R14 R13 K34 ["Tooltip"]
      121 CALL                             R10 3 1
      122 MOVE                             R9 R10
      123 JUMP                             ; [+60]
      124 GETUPVAL                         R10 0
      125 GETTABLEKS                       R10 R10 K2 ["createElement"]
      127 LOADK                            R11 K19 ["TextLabel"]
      128 GETUPVAL                         R12 1
      129 GETTABLEKS                       R12 R12 K20 ["Dictionary"]
      131 GETTABLEKS                       R12 R12 K21 ["join"]
      133 GETTABLEKS                       R13 R0 K22 ["fontStyle"]
      135 GETTABLEKS                       R13 R13 K23 ["Smaller"]
      137 DUPTABLE                         R14 K27 [{["Size"], ["LayoutOrder"], ["Text"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextTruncate"]}]
      138 GETIMPORT                        R15 K18 [UDim2.new]
      140 MOVE                             R16 R4
      141 GETTABLEKS                       R18 R0 K10 ["table"]
      143 GETTABLEKS                       R18 R18 K39 ["menu"]
      145 GETTABLEKS                       R18 R18 K40 ["buttonSize"]
      147 MINUS                            R17 R18
      148 LOADN                            R18 0
      149 GETTABLEKS                       R19 R0 K10 ["table"]
      151 GETTABLEKS                       R19 R19 K28 ["item"]
      153 GETTABLEKS                       R19 R19 K12 ["height"]
      155 CALL                             R15 4 1
      156 SETTABLEKS                       R15 R14 K4 ["Size"]
      158 SETTABLEKS                       R7 R14 K15 ["LayoutOrder"]
      160 SETTABLEKS                       R8 R14 K24 ["Text"]
      162 GETIMPORT                        R15 K31 [Enum.TextXAlignment.Left]
      164 SETTABLEKS                       R15 R14 K25 ["TextXAlignment"]
      166 GETIMPORT                        R15 K33 [Enum.TextTruncate.AtEnd]
      168 SETTABLEKS                       R15 R14 K26 ["TextTruncate"]
      170 CALL                             R12 2 1
      171 DUPTABLE                         R13 K35 [{"Tooltip"}]
      172 GETUPVAL                         R14 0
      173 GETTABLEKS                       R14 R14 K2 ["createElement"]
      175 GETUPVAL                         R15 2
      176 DUPTABLE                         R16 K38 [{["Text"], ["Enabled"] = True}]
      177 SETTABLEKS                       R8 R16 K24 ["Text"]
      179 CALL                             R14 2 1
      180 SETTABLEKS                       R14 R13 K34 ["Tooltip"]
      182 CALL                             R10 3 1
      183 MOVE                             R9 R10
      184 SETTABLE                         R9 R3 R7
      185 FORNLOOP                         R5
      186 RETURN                           R3 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 LOADN                            R5 1
        3 LENGTH                           R3 R1
        4 LOADN                            R4 1
        5 FORNPREP                         R3
        6 GETTABLE                         R6 R1 R5
        7 LOADNIL                          R7
        8 LENGTH                           R8 R1
        9 JUMPIFEQ                         R5 R8 ; [+57]
       11 GETUPVAL                         R8 0
       12 GETTABLEKS                       R8 R8 K0 ["createElement"]
       14 LOADK                            R9 K1 ["TextLabel"]
       15 GETUPVAL                         R10 1
       16 GETTABLEKS                       R10 R10 K2 ["Dictionary"]
       18 GETTABLEKS                       R10 R10 K3 ["join"]
       20 GETTABLEKS                       R11 R0 K4 ["fontStyle"]
       22 GETTABLEKS                       R11 R11 K5 ["Smaller"]
       24 DUPTABLE                         R12 K13 [{["Size"], ["LayoutOrder"], ["Text"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextTruncate"]}]
       25 GETIMPORT                        R13 K16 [UDim2.new]
       27 LENGTH                           R15 R1
       28 DIVRK                            R14 K10 [1] R15
       29 LOADN                            R15 0
       30 LOADN                            R16 0
       31 GETTABLEKS                       R17 R0 K17 ["table"]
       33 GETTABLEKS                       R17 R17 K18 ["item"]
       35 GETTABLEKS                       R17 R17 K19 ["height"]
       37 CALL                             R13 4 1
       38 SETTABLEKS                       R13 R12 K6 ["Size"]
       40 SETTABLEKS                       R5 R12 K7 ["LayoutOrder"]
       42 SETTABLEKS                       R6 R12 K8 ["Text"]
       44 GETIMPORT                        R13 K22 [Enum.TextXAlignment.Left]
       46 SETTABLEKS                       R13 R12 K11 ["TextXAlignment"]
       48 GETIMPORT                        R13 K24 [Enum.TextTruncate.AtEnd]
       50 SETTABLEKS                       R13 R12 K12 ["TextTruncate"]
       52 CALL                             R10 2 1
       53 DUPTABLE                         R11 K26 [{"Tooltip"}]
       54 GETUPVAL                         R12 0
       55 GETTABLEKS                       R12 R12 K0 ["createElement"]
       57 GETUPVAL                         R13 2
       58 DUPTABLE                         R14 K29 [{["Text"], ["Enabled"] = True}]
       59 SETTABLEKS                       R6 R14 K8 ["Text"]
       61 CALL                             R12 2 1
       62 SETTABLEKS                       R12 R11 K25 ["Tooltip"]
       64 CALL                             R8 3 1
       65 MOVE                             R7 R8
       66 JUMP                             ; [+61]
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K0 ["createElement"]
       70 LOADK                            R9 K1 ["TextLabel"]
       71 GETUPVAL                         R10 1
       72 GETTABLEKS                       R10 R10 K2 ["Dictionary"]
       74 GETTABLEKS                       R10 R10 K3 ["join"]
       76 GETTABLEKS                       R11 R0 K4 ["fontStyle"]
       78 GETTABLEKS                       R11 R11 K5 ["Smaller"]
       80 DUPTABLE                         R12 K13 [{["Size"], ["LayoutOrder"], ["Text"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextTruncate"]}]
       81 GETIMPORT                        R13 K16 [UDim2.new]
       83 LENGTH                           R15 R1
       84 DIVRK                            R14 K10 [1] R15
       85 GETTABLEKS                       R16 R0 K17 ["table"]
       87 GETTABLEKS                       R16 R16 K30 ["menu"]
       89 GETTABLEKS                       R16 R16 K31 ["buttonSize"]
       91 MINUS                            R15 R16
       92 LOADN                            R16 0
       93 GETTABLEKS                       R17 R0 K17 ["table"]
       95 GETTABLEKS                       R17 R17 K18 ["item"]
       97 GETTABLEKS                       R17 R17 K19 ["height"]
       99 CALL                             R13 4 1
      100 SETTABLEKS                       R13 R12 K6 ["Size"]
      102 SETTABLEKS                       R5 R12 K7 ["LayoutOrder"]
      104 SETTABLEKS                       R6 R12 K8 ["Text"]
      106 GETIMPORT                        R13 K22 [Enum.TextXAlignment.Left]
      108 SETTABLEKS                       R13 R12 K11 ["TextXAlignment"]
      110 GETIMPORT                        R13 K24 [Enum.TextTruncate.AtEnd]
      112 SETTABLEKS                       R13 R12 K12 ["TextTruncate"]
      114 CALL                             R10 2 1
      115 DUPTABLE                         R11 K26 [{"Tooltip"}]
      116 GETUPVAL                         R12 0
      117 GETTABLEKS                       R12 R12 K0 ["createElement"]
      119 GETUPVAL                         R13 2
      120 DUPTABLE                         R14 K29 [{["Text"], ["Enabled"] = True}]
      121 SETTABLEKS                       R6 R14 K8 ["Text"]
      123 CALL                             R12 2 1
      124 SETTABLEKS                       R12 R11 K25 ["Tooltip"]
      126 CALL                             R8 3 1
      127 MOVE                             R7 R8
      128 SETTABLE                         R7 R2 R5
      129 FORNLOOP                         R3
      130 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["OnItemClicked"]
        5 GETTABLEKS                       R2 R0 K2 ["Key"]
        7 CALL                             R1 1 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["hideMenu"]
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K3 [{[1] = False, ["menuItem"]}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K4 ["None"]
        5 SETTABLEKS                       R3 R2 K2 ["menuItem"]
        7 NAMECALL                         R0 R0 K5 ["setState"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"menuItem"}]
        2 SETTABLEKS                       R0 R3 K0 ["menuItem"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["menuItem"]
        5 JUMPIFNOTEQ                      R1 R0 ; [+11]
        7 GETUPVAL                         R1 0
        8 DUPTABLE                         R3 K2 [{"menuItem"}]
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K3 ["None"]
       12 SETTABLEKS                       R4 R3 K1 ["menuItem"]
       14 NAMECALL                         R1 R1 K4 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R1 K5 [{[1] = False, ["isButtonHovered"] = False, ["menuItem"] = }]
        1 SETTABLEKS                       R1 R0 K6 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K7 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K8 ["buttonRef"]
        9 NEWCLOSURE                       R1 P0
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K9 ["onItemClicked"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K0 ["showMenu"]
       17 NEWCLOSURE                       R1 P2
       18 CAPTURE                          VAL R0
       19 CAPTURE                          UPVAL U0
       20 SETTABLEKS                       R1 R0 K10 ["hideMenu"]
       22 NEWCLOSURE                       R1 P3
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R1 R0 K11 ["onMenuItemEnter"]
       26 NEWCLOSURE                       R1 P4
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U0
       29 SETTABLEKS                       R1 R0 K12 ["onMenuItemLeave"]
       31 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onMenuItemEnter"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onMenuItemLeave"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_10:
        0 GETTABLEKS                       R6 R1 K0 ["Key"]
        2 GETTABLEKS                       R7 R1 K1 ["Text"]
        4 GETTABLEKS                       R9 R0 K2 ["state"]
        6 GETTABLEKS                       R9 R9 K3 ["menuItem"]
        8 JUMPIFEQ                         R9 R6 ; [+2]
       10 LOADB                            R8 0 +1
       11 LOADB                            R8 1
       12 GETUPVAL                         R9 0
       13 MOVE                             R11 R7
       14 GETTABLEKS                       R12 R4 K4 ["fontStyle"]
       16 GETTABLEKS                       R12 R12 K5 ["Normal"]
       18 GETTABLEKS                       R12 R12 K6 ["TextSize"]
       20 GETTABLEKS                       R13 R4 K4 ["fontStyle"]
       22 GETTABLEKS                       R13 R13 K5 ["Normal"]
       24 GETTABLEKS                       R13 R13 K7 ["Font"]
       26 GETIMPORT                        R14 K10 [Vector2.new]
       28 MOVE                             R15 R5
       29 LOADK                            R16 K11 [Infinity]
       30 CALL                             R14 2 -1
       31 NAMECALL                         R9 R9 K12 ["GetTextSize"]
       33 CALL                             R9 -1 1
       34 GETTABLEKS                       R10 R4 K13 ["dropDownEntry"]
       36 GETTABLEKS                       R10 R10 K14 ["background"]
       38 JUMPIFNOT                        R8 ; [+4]
       39 GETTABLEKS                       R11 R4 K13 ["dropDownEntry"]
       41 GETTABLEKS                       R10 R11 K15 ["hovered"]
       43 GETUPVAL                         R11 1
       44 GETTABLEKS                       R11 R11 K16 ["createElement"]
       46 LOADK                            R12 K17 ["ImageButton"]
       47 NEWTABLE                         R13 8 0
       49 GETIMPORT                        R14 K20 [UDim2.fromOffset]
       51 MOVE                             R15 R5
       52 GETTABLEKS                       R17 R9 K21 ["Y"]
       54 GETTABLEKS                       R18 R4 K22 ["table"]
       56 GETTABLEKS                       R18 R18 K23 ["menu"]
       58 GETTABLEKS                       R18 R18 K24 ["buttonPaddingY"]
       60 ADD                              R16 R17 R18
       61 CALL                             R14 2 1
       62 SETTABLEKS                       R14 R13 K25 ["Size"]
       64 SETTABLEKS                       R10 R13 K26 ["BackgroundColor3"]
       66 LOADN                            R14 0
       67 SETTABLEKS                       R14 R13 K27 ["BorderSizePixel"]
       69 SETTABLEKS                       R2 R13 K28 ["LayoutOrder"]
       71 LOADB                            R14 0
       72 SETTABLEKS                       R14 R13 K29 ["AutoButtonColor"]
       74 GETUPVAL                         R14 1
       75 GETTABLEKS                       R14 R14 K30 ["Event"]
       77 GETTABLEKS                       R14 R14 K31 ["Activated"]
       79 SETTABLE                         R3 R13 R14
       80 GETUPVAL                         R14 1
       81 GETTABLEKS                       R14 R14 K30 ["Event"]
       83 GETTABLEKS                       R14 R14 K32 ["MouseEnter"]
       85 NEWCLOSURE                       R15 P0
       86 CAPTURE                          VAL R0
       87 CAPTURE                          VAL R6
       88 SETTABLE                         R15 R13 R14
       89 GETUPVAL                         R14 1
       90 GETTABLEKS                       R14 R14 K30 ["Event"]
       92 GETTABLEKS                       R14 R14 K33 ["MouseLeave"]
       94 NEWCLOSURE                       R15 P1
       95 CAPTURE                          VAL R0
       96 CAPTURE                          VAL R6
       97 SETTABLE                         R15 R13 R14
       98 NEWTABLE                         R14 1 1
      100 GETUPVAL                         R15 1
      101 GETTABLEKS                       R15 R15 K16 ["createElement"]
      103 GETUPVAL                         R16 2
      104 DUPTABLE                         R17 K36 [{["Cursor"] = "PointingHand"}]
      105 CALL                             R15 2 1
      106 SETLIST                          R14 R15 1 [1]
      108 GETUPVAL                         R16 1
      109 GETTABLEKS                       R16 R16 K16 ["createElement"]
      111 LOADK                            R17 K37 ["TextLabel"]
      112 GETUPVAL                         R18 3
      113 GETTABLEKS                       R18 R18 K38 ["Dictionary"]
      115 GETTABLEKS                       R18 R18 K39 ["join"]
      117 GETTABLEKS                       R19 R4 K4 ["fontStyle"]
      119 GETTABLEKS                       R19 R19 K40 ["Smaller"]
      121 DUPTABLE                         R20 K46 [{["Size"], ["Position"], ["AnchorPoint"], ["Text"], ["TextXAlignment"], ["BackgroundTransparency"] = 1}]
      122 GETIMPORT                        R21 K47 [UDim2.new]
      124 LOADN                            R22 1
      125 LOADN                            R23 0
      126 LOADN                            R24 0
      127 GETTABLEKS                       R25 R9 K21 ["Y"]
      129 CALL                             R21 4 1
      130 SETTABLEKS                       R21 R20 K25 ["Size"]
      132 GETIMPORT                        R21 K47 [UDim2.new]
      134 LOADN                            R22 0
      135 GETTABLEKS                       R23 R4 K22 ["table"]
      137 GETTABLEKS                       R23 R23 K48 ["textPadding"]
      139 LOADK                            R24 K49 [0.5]
      140 LOADN                            R25 0
      141 CALL                             R21 4 1
      142 SETTABLEKS                       R21 R20 K41 ["Position"]
      144 GETIMPORT                        R21 K10 [Vector2.new]
      146 LOADN                            R22 0
      147 LOADK                            R23 K49 [0.5]
      148 CALL                             R21 2 1
      149 SETTABLEKS                       R21 R20 K42 ["AnchorPoint"]
      151 SETTABLEKS                       R7 R20 K1 ["Text"]
      153 GETIMPORT                        R21 K52 [Enum.TextXAlignment.Left]
      155 SETTABLEKS                       R21 R20 K43 ["TextXAlignment"]
      157 CALL                             R18 2 -1
      158 CALL                             R16 -1 1
      159 SETTABLEKS                       R16 R14 K53 ["Label"]
      161 CALL                             R11 3 -1
      162 RETURN                           R11 -1

PROTO_11:
        0 GETUPVAL                         R3 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 GETUPVAL                         R8 1
        5 GETUPVAL                         R9 2
        6 NAMECALL                         R3 R3 K0 ["renderMenuItem"]
        8 CALL                             R3 6 -1
        9 RETURN                           R3 -1

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["RowData"]
        8 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
       10 GETTABLEKS                       R6 R1 K5 ["Icon"]
       12 JUMPIFNOT                        R6 ; [+6]
       13 GETUPVAL                         R7 0
       14 MOVE                             R8 R3
       15 MOVE                             R9 R4
       16 MOVE                             R10 R6
       17 CALL                             R7 3 1
       18 JUMPIF                           R7 ; [+4]
       19 GETUPVAL                         R7 1
       20 MOVE                             R8 R3
       21 MOVE                             R9 R4
       22 CALL                             R7 2 1
       23 GETTABLEKS                       R8 R2 K6 ["showMenu"]
       25 GETTABLEKS                       R9 R1 K7 ["MenuItems"]
       27 LOADN                            R10 0
       28 GETIMPORT                        R11 K9 [ipairs]
       30 MOVE                             R12 R9
       31 CALL                             R11 1 3
       32 FORGPREP_INEXT                   R11
       33 GETUPVAL                         R16 2
       34 GETTABLEKS                       R18 R15 K10 ["Text"]
       36 GETTABLEKS                       R19 R3 K11 ["fontStyle"]
       38 GETTABLEKS                       R19 R19 K12 ["Normal"]
       40 GETTABLEKS                       R19 R19 K13 ["TextSize"]
       42 GETTABLEKS                       R20 R3 K11 ["fontStyle"]
       44 GETTABLEKS                       R20 R20 K12 ["Normal"]
       46 GETTABLEKS                       R20 R20 K14 ["Font"]
       48 GETIMPORT                        R21 K17 [Vector2.new]
       50 LOADK                            R22 K18 [Infinity]
       51 LOADK                            R23 K18 [Infinity]
       52 CALL                             R21 2 -1
       53 NAMECALL                         R16 R16 K19 ["GetTextSize"]
       55 CALL                             R16 -1 1
       56 GETTABLEKS                       R18 R16 K20 ["X"]
       58 GETTABLEKS                       R19 R3 K21 ["table"]
       60 GETTABLEKS                       R19 R19 K22 ["menu"]
       62 GETTABLEKS                       R19 R19 K23 ["itemPadding"]
       64 ADD                              R17 R18 R19
       65 FASTCALL2                        MATH_MAX R10 R17 ; [+5]
       67 MOVE                             R19 R10
       68 MOVE                             R20 R17
       69 GETIMPORT                        R18 K26 [math.max]
       71 CALL                             R18 2 1
       72 MOVE                             R10 R18
       73 FORGLOOP                         R11 2 [inext] ; [-41]
       75 LENGTH                           R12 R4
       76 ADDK                             R11 R12 K27 [1]
       77 GETUPVAL                         R12 3
       78 GETTABLEKS                       R12 R12 K28 ["createElement"]
       80 LOADK                            R13 K29 ["ImageButton"]
       81 NEWTABLE                         R14 8 0
       83 GETIMPORT                        R15 K32 [UDim2.fromOffset]
       85 GETTABLEKS                       R16 R3 K21 ["table"]
       87 GETTABLEKS                       R16 R16 K22 ["menu"]
       89 GETTABLEKS                       R16 R16 K33 ["buttonSize"]
       91 GETTABLEKS                       R17 R3 K21 ["table"]
       93 GETTABLEKS                       R17 R17 K22 ["menu"]
       95 GETTABLEKS                       R17 R17 K33 ["buttonSize"]
       97 CALL                             R15 2 1
       98 SETTABLEKS                       R15 R14 K34 ["Size"]
      100 LENGTH                           R16 R4
      101 ADDK                             R15 R16 K27 [1]
      102 SETTABLEKS                       R15 R14 K4 ["LayoutOrder"]
      104 LOADN                            R15 1
      105 SETTABLEKS                       R15 R14 K35 ["BackgroundTransparency"]
      107 GETUPVAL                         R15 3
      108 GETTABLEKS                       R15 R15 K36 ["Ref"]
      110 GETTABLEKS                       R16 R0 K37 ["buttonRef"]
      112 SETTABLE                         R16 R14 R15
      113 GETUPVAL                         R15 3
      114 GETTABLEKS                       R15 R15 K38 ["Event"]
      116 GETTABLEKS                       R15 R15 K39 ["Activated"]
      118 GETTABLEKS                       R16 R0 K6 ["showMenu"]
      120 SETTABLE                         R16 R14 R15
      121 NEWTABLE                         R15 4 1
      123 GETUPVAL                         R17 3
      124 GETTABLEKS                       R17 R17 K28 ["createElement"]
      126 LOADK                            R18 K40 ["UIPadding"]
      127 DUPTABLE                         R19 K42 [{"PaddingBottom"}]
      128 GETIMPORT                        R20 K44 [UDim.new]
      130 LOADN                            R21 0
      131 GETTABLEKS                       R22 R3 K21 ["table"]
      133 GETTABLEKS                       R22 R22 K45 ["item"]
      135 GETTABLEKS                       R22 R22 K46 ["padding"]
      137 CALL                             R20 2 1
      138 SETTABLEKS                       R20 R19 K41 ["PaddingBottom"]
      140 CALL                             R17 2 1
      141 SETTABLEKS                       R17 R15 K47 ["Padding"]
      143 GETUPVAL                         R17 3
      144 GETTABLEKS                       R17 R17 K28 ["createElement"]
      146 GETUPVAL                         R18 4
      147 GETUPVAL                         R19 5
      148 GETTABLEKS                       R19 R19 K48 ["Dictionary"]
      150 GETTABLEKS                       R19 R19 K49 ["join"]
      152 GETTABLEKS                       R20 R3 K11 ["fontStyle"]
      154 GETTABLEKS                       R20 R20 K12 ["Normal"]
      156 DUPTABLE                         R21 K54 [{["Position"], ["AnchorPoint"], ["Text"] = "...", ["Font"], ["BackgroundTransparency"] = 1, ["width"]}]
      157 GETIMPORT                        R22 K56 [UDim2.fromScale]
      159 LOADK                            R23 K57 [0.5]
      160 LOADK                            R24 K57 [0.5]
      161 CALL                             R22 2 1
      162 SETTABLEKS                       R22 R21 K50 ["Position"]
      164 GETIMPORT                        R22 K17 [Vector2.new]
      166 LOADK                            R23 K57 [0.5]
      167 LOADK                            R24 K57 [0.5]
      168 CALL                             R22 2 1
      169 SETTABLEKS                       R22 R21 K51 ["AnchorPoint"]
      171 GETIMPORT                        R22 K60 [Enum.Font.SourceSansBold]
      173 SETTABLEKS                       R22 R21 K14 ["Font"]
      175 GETTABLEKS                       R22 R3 K21 ["table"]
      177 GETTABLEKS                       R22 R22 K22 ["menu"]
      179 GETTABLEKS                       R22 R22 K33 ["buttonSize"]
      181 SETTABLEKS                       R22 R21 K53 ["width"]
      183 CALL                             R19 2 -1
      184 CALL                             R17 -1 1
      185 SETTABLEKS                       R17 R15 K61 ["Dots"]
      187 GETUPVAL                         R17 3
      188 GETTABLEKS                       R17 R17 K28 ["createElement"]
      190 GETUPVAL                         R18 6
      191 DUPTABLE                         R19 K68 [{"Hide", "Items", "OnFocusLost", "OnItemActivated", "OnRenderItem", "Width"}]
      192 NOT                              R20 R8
      193 SETTABLEKS                       R20 R19 K62 ["Hide"]
      195 SETTABLEKS                       R9 R19 K63 ["Items"]
      197 GETTABLEKS                       R20 R0 K69 ["hideMenu"]
      199 SETTABLEKS                       R20 R19 K64 ["OnFocusLost"]
      201 GETTABLEKS                       R20 R0 K70 ["onItemClicked"]
      203 SETTABLEKS                       R20 R19 K65 ["OnItemActivated"]
      205 NEWCLOSURE                       R20 P0
      206 CAPTURE                          VAL R0
      207 CAPTURE                          VAL R3
      208 CAPTURE                          REF R10
      209 SETTABLEKS                       R20 R19 K66 ["OnRenderItem"]
      211 SETTABLEKS                       R10 R19 K67 ["Width"]
      213 CALL                             R17 2 1
      214 SETTABLEKS                       R17 R15 K71 ["Menu"]
      216 GETUPVAL                         R16 3
      217 GETTABLEKS                       R16 R16 K28 ["createElement"]
      219 GETUPVAL                         R17 7
      220 DUPTABLE                         R18 K74 [{["Cursor"] = "PointingHand"}]
      221 CALL                             R16 2 -1
      222 SETLIST                          R15 R16 -1 [1]
      224 CALL                             R12 3 1
      225 SETTABLE                         R12 R7 R11
      226 JUMPIFNOT                        R6 ; [+8]
      227 GETTABLEKS                       R12 R3 K21 ["table"]
      229 GETTABLEKS                       R12 R12 K76 ["icon"]
      231 GETTABLEKS                       R12 R12 K77 ["height"]
      233 ADDK                             R11 R12 K75 [10]
      234 JUMPIF                           R11 ; [+6]
      235 GETTABLEKS                       R11 R3 K21 ["table"]
      237 GETTABLEKS                       R11 R11 K45 ["item"]
      239 GETTABLEKS                       R11 R11 K77 ["height"]
      241 GETUPVAL                         R12 3
      242 GETTABLEKS                       R12 R12 K28 ["createElement"]
      244 LOADK                            R13 K78 ["Frame"]
      245 DUPTABLE                         R14 K82 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      246 GETIMPORT                        R15 K83 [UDim2.new]
      248 LOADN                            R16 1
      249 LOADN                            R17 0
      250 LOADN                            R18 0
      251 MOVE                             R19 R11
      252 CALL                             R15 4 1
      253 SETTABLEKS                       R15 R14 K34 ["Size"]
      255 GETTABLEKS                       R15 R3 K21 ["table"]
      257 GETTABLEKS                       R15 R15 K45 ["item"]
      259 GETTABLEKS                       R15 R15 K84 ["background"]
      261 SETTABLEKS                       R15 R14 K79 ["BackgroundColor3"]
      263 SETTABLEKS                       R5 R14 K4 ["LayoutOrder"]
      265 GETUPVAL                         R15 5
      266 GETTABLEKS                       R15 R15 K48 ["Dictionary"]
      268 GETTABLEKS                       R15 R15 K49 ["join"]
      270 DUPTABLE                         R16 K86 [{"RowLayout", "Padding"}]
      271 GETUPVAL                         R17 3
      272 GETTABLEKS                       R17 R17 K28 ["createElement"]
      274 LOADK                            R18 K87 ["UIListLayout"]
      275 DUPTABLE                         R19 K92 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      276 GETIMPORT                        R20 K94 [Enum.FillDirection.Horizontal]
      278 SETTABLEKS                       R20 R19 K88 ["FillDirection"]
      280 GETIMPORT                        R20 K96 [Enum.HorizontalAlignment.Left]
      282 SETTABLEKS                       R20 R19 K89 ["HorizontalAlignment"]
      284 GETIMPORT                        R20 K98 [Enum.VerticalAlignment.Center]
      286 SETTABLEKS                       R20 R19 K90 ["VerticalAlignment"]
      288 GETIMPORT                        R20 K99 [Enum.SortOrder.LayoutOrder]
      290 SETTABLEKS                       R20 R19 K91 ["SortOrder"]
      292 CALL                             R17 2 1
      293 SETTABLEKS                       R17 R16 K85 ["RowLayout"]
      295 GETUPVAL                         R17 3
      296 GETTABLEKS                       R17 R17 K28 ["createElement"]
      298 LOADK                            R18 K40 ["UIPadding"]
      299 DUPTABLE                         R19 K102 [{"PaddingLeft", "PaddingRight"}]
      300 GETIMPORT                        R20 K44 [UDim.new]
      302 LOADN                            R21 0
      303 GETTABLEKS                       R22 R3 K21 ["table"]
      305 GETTABLEKS                       R22 R22 K103 ["textPadding"]
      307 CALL                             R20 2 1
      308 SETTABLEKS                       R20 R19 K100 ["PaddingLeft"]
      310 GETIMPORT                        R20 K44 [UDim.new]
      312 LOADN                            R21 0
      313 GETTABLEKS                       R22 R3 K21 ["table"]
      315 GETTABLEKS                       R22 R22 K103 ["textPadding"]
      317 CALL                             R20 2 1
      318 SETTABLEKS                       R20 R19 K101 ["PaddingRight"]
      320 CALL                             R17 2 1
      321 SETTABLEKS                       R17 R16 K47 ["Padding"]
      323 MOVE                             R17 R7
      324 CALL                             R15 2 -1
      325 CALL                             R12 -1 -1
      326 CLOSEUPVALS                      R10
      327 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["FitFrame"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Roact"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Cryo"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K4 [require]
       32 GETTABLEKS                       R5 R0 K5 ["Packages"]
       34 GETTABLEKS                       R5 R5 K9 ["Framework"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K10 ["ContextServices"]
       39 GETTABLEKS                       R6 R5 K11 ["withContext"]
       41 GETTABLEKS                       R7 R4 K12 ["UI"]
       43 GETTABLEKS                       R8 R7 K13 ["HoverArea"]
       45 GETTABLEKS                       R9 R7 K14 ["DropdownMenu"]
       47 GETTABLEKS                       R10 R1 K15 ["FitTextLabel"]
       49 GETTABLEKS                       R11 R7 K16 ["Tooltip"]
       51 GETIMPORT                        R12 K18 [game]
       53 LOADK                            R14 K19 ["TextService"]
       54 NAMECALL                         R12 R12 K20 ["GetService"]
       56 CALL                             R12 2 1
       57 GETTABLEKS                       R13 R2 K21 ["PureComponent"]
       59 LOADK                            R15 K22 ["TableWithMenuItem"]
       60 NAMECALL                         R13 R13 K23 ["extend"]
       62 CALL                             R13 2 1
       63 DUPCLOSURE                       R14 K24 [PROTO_0]
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R3
       66 CAPTURE                          VAL R11
       67 DUPCLOSURE                       R15 K25 [PROTO_1]
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R11
       71 DUPCLOSURE                       R16 K26 [PROTO_7]
       72 CAPTURE                          VAL R2
       73 SETTABLEKS                       R16 R13 K27 ["init"]
       75 DUPCLOSURE                       R16 K28 [PROTO_10]
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R3
       80 SETTABLEKS                       R16 R13 K29 ["renderMenuItem"]
       82 DUPCLOSURE                       R16 K30 [PROTO_12]
       83 CAPTURE                          VAL R14
       84 CAPTURE                          VAL R15
       85 CAPTURE                          VAL R12
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R3
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R8
       91 SETTABLEKS                       R16 R13 K31 ["render"]
       93 MOVE                             R16 R6
       94 DUPTABLE                         R17 K34 [{"Stylizer", "Mouse"}]
       95 GETTABLEKS                       R18 R5 K32 ["Stylizer"]
       97 SETTABLEKS                       R18 R17 K32 ["Stylizer"]
       99 GETTABLEKS                       R18 R5 K33 ["Mouse"]
      101 SETTABLEKS                       R18 R17 K33 ["Mouse"]
      103 CALL                             R16 1 1
      104 MOVE                             R17 R13
      105 CALL                             R16 1 1
      106 MOVE                             R13 R16
      107 RETURN                           R13 1
