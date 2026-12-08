PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Title"]
        6 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
        8 ORK                              R4 R5 K3 [1]
        9 GETTABLEKS                       R5 R1 K5 ["Boxes"]
       11 GETTABLEKS                       R7 R1 K6 ["Enabled"]
       13 JUMPIFNOTEQKNIL                  R7 ; [+3]
       15 LOADB                            R6 1
       16 JUMP                             ; [+2]
       17 GETTABLEKS                       R6 R1 K6 ["Enabled"]
       19 GETTABLEKS                       R7 R1 K7 ["EntryClicked"]
       21 GETTABLEKS                       R8 R1 K8 ["ErrorMessage"]
       23 FASTCALL1                        TYPE R5 ; [+3]
       24 MOVE                             R12 R5
       25 GETIMPORT                        R11 K10 [type]
       27 CALL                             R11 1 1
       28 JUMPIFEQKS                       R11 K11 ["table"] ; [+2]
       30 LOADB                            R10 0 +1
       31 LOADB                            R10 1
       32 FASTCALL2K                       ASSERT R10 K12 ; [+4]
       34 LOADK                            R11 K12 ["CheckBoxSet.Boxes must be a table"]
       35 GETIMPORT                        R9 K14 [assert]
       37 CALL                             R9 2 0
       38 DUPTABLE                         R9 K16 [{"Layout"}]
       39 GETUPVAL                         R10 0
       40 GETTABLEKS                       R10 R10 K17 ["createElement"]
       42 LOADK                            R11 K18 ["UIListLayout"]
       43 DUPTABLE                         R12 K21 [{"Padding", "SortOrder"}]
       44 GETIMPORT                        R13 K24 [UDim.new]
       46 LOADN                            R14 0
       47 LOADN                            R15 8
       48 CALL                             R13 2 1
       49 SETTABLEKS                       R13 R12 K19 ["Padding"]
       51 GETIMPORT                        R13 K26 [Enum.SortOrder.LayoutOrder]
       53 SETTABLEKS                       R13 R12 K20 ["SortOrder"]
       55 CALL                             R10 2 1
       56 SETTABLEKS                       R10 R9 K15 ["Layout"]
       58 LOADNIL                          R10
       59 MOVE                             R11 R9
       60 GETTABLEKS                       R12 R1 K27 ["UseGridLayout"]
       62 JUMPIFNOT                        R12 ; [+46]
       63 NEWTABLE                         R12 0 1
       65 GETUPVAL                         R13 0
       66 GETTABLEKS                       R13 R13 K17 ["createElement"]
       68 LOADK                            R14 K28 ["UIGridLayout"]
       69 NEWTABLE                         R15 8 0
       71 GETIMPORT                        R16 K31 [UDim2.fromOffset]
       73 GETTABLEKS                       R17 R2 K32 ["SCREEN_CHOOSE_GAME"]
       75 GETTABLEKS                       R17 R17 K33 ["ICON_SIZE"]
       77 LOADN                            R18 25
       78 CALL                             R16 2 1
       79 SETTABLEKS                       R16 R15 K34 ["CellSize"]
       81 GETIMPORT                        R16 K31 [UDim2.fromOffset]
       83 GETTABLEKS                       R17 R2 K32 ["SCREEN_CHOOSE_GAME"]
       85 GETTABLEKS                       R17 R17 K35 ["CELL_PADDING_X"]
       87 LOADN                            R18 2
       88 CALL                             R16 2 1
       89 SETTABLEKS                       R16 R15 K36 ["CellPadding"]
       91 GETUPVAL                         R16 0
       92 GETTABLEKS                       R16 R16 K37 ["Ref"]
       94 GETTABLEKS                       R17 R0 K38 ["layoutRef"]
       96 SETTABLE                         R17 R15 R16
       97 LOADN                            R16 2
       98 SETTABLEKS                       R16 R15 K39 ["FillDirectionMaxCells"]
      100 GETIMPORT                        R16 K42 [Enum.FillDirection.Vertical]
      102 SETTABLEKS                       R16 R15 K40 ["FillDirection"]
      104 CALL                             R13 2 -1
      105 SETLIST                          R12 R13 -1 [1]
      107 MOVE                             R10 R12
      108 MOVE                             R11 R10
      109 GETIMPORT                        R12 K44 [ipairs]
      111 MOVE                             R13 R5
      112 CALL                             R12 1 3
      113 FORGPREP_INEXT                   R12
      114 MOVE                             R18 R11
      115 GETUPVAL                         R19 0
      116 GETTABLEKS                       R19 R19 K17 ["createElement"]
      118 GETUPVAL                         R20 1
      119 DUPTABLE                         R21 K50 [{"Checked", "Disabled", "Key", "LayoutOrder", "OnClick", "Text"}]
      120 LOADB                            R22 0
      121 GETTABLEKS                       R23 R16 K51 ["Selected"]
      123 JUMPIFEQKNIL                     R23 ; [+3]
      125 GETTABLEKS                       R22 R16 K51 ["Selected"]
      127 SETTABLEKS                       R22 R21 K45 ["Checked"]
      129 NOT                              R22 R6
      130 SETTABLEKS                       R22 R21 K46 ["Disabled"]
      132 GETTABLEKS                       R22 R16 K52 ["Id"]
      134 SETTABLEKS                       R22 R21 K47 ["Key"]
      136 SETTABLEKS                       R15 R21 K4 ["LayoutOrder"]
      138 NEWCLOSURE                       R22 P0
      139 CAPTURE                          VAL R7
      140 CAPTURE                          VAL R16
      141 SETTABLEKS                       R22 R21 K48 ["OnClick"]
      143 GETTABLEKS                       R22 R16 K2 ["Title"]
      145 SETTABLEKS                       R22 R21 K49 ["Text"]
      147 DUPTABLE                         R22 K54 [{"Link"}]
      148 GETTABLEKS                       R23 R16 K55 ["LinkTextFrame"]
      150 SETTABLEKS                       R23 R22 K53 ["Link"]
      152 CALL                             R19 3 -1
      153 FASTCALL                         TABLE_INSERT ; [+2]
      154 GETIMPORT                        R17 K57 [table.insert]
      156 CALL                             R17 -1 0
      157 FORGLOOP                         R12 2 [inext] ; [-44]
      159 GETTABLEKS                       R12 R1 K27 ["UseGridLayout"]
      161 JUMPIFNOT                        R12 ; [+14]
      162 GETIMPORT                        R12 K44 [ipairs]
      164 MOVE                             R13 R10
      165 CALL                             R12 1 3
      166 FORGPREP_INEXT                   R12
      167 FASTCALL2                        TABLE_INSERT R9 R16 ; [+5]
      169 MOVE                             R18 R9
      170 MOVE                             R19 R16
      171 GETIMPORT                        R17 K57 [table.insert]
      173 CALL                             R17 2 0
      174 FORGLOOP                         R12 2 [inext] ; [-8]
      176 GETUPVAL                         R13 0
      177 GETTABLEKS                       R13 R13 K58 ["Children"]
      179 GETTABLE                         R12 R1 R13
      180 JUMPIFNOT                        R12 ; [+12]
      181 GETUPVAL                         R12 2
      182 GETTABLEKS                       R12 R12 K59 ["Dictionary"]
      184 GETTABLEKS                       R12 R12 K60 ["join"]
      186 GETUPVAL                         R14 0
      187 GETTABLEKS                       R14 R14 K58 ["Children"]
      189 GETTABLE                         R13 R1 R14
      190 MOVE                             R14 R9
      191 CALL                             R12 2 1
      192 MOVE                             R9 R12
      193 JUMPIFNOT                        R8 ; [+43]
      194 GETUPVAL                         R12 0
      195 GETTABLEKS                       R12 R12 K17 ["createElement"]
      197 LOADK                            R13 K61 ["TextLabel"]
      198 DUPTABLE                         R14 K70 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"] = 16, ["TextXAlignment"], ["TextYAlignment"], ["Font"], ["TextColor3"]}]
      199 LENGTH                           R16 R5
      200 ADDK                             R15 R16 K3 [1]
      201 SETTABLEKS                       R15 R14 K4 ["LayoutOrder"]
      203 GETIMPORT                        R15 K71 [UDim2.new]
      205 LOADN                            R16 1
      206 LOADN                            R17 0
      207 LOADN                            R18 0
      208 LOADN                            R19 20
      209 CALL                             R15 4 1
      210 SETTABLEKS                       R15 R14 K62 ["Size"]
      212 SETTABLEKS                       R8 R14 K49 ["Text"]
      214 GETIMPORT                        R15 K73 [Enum.TextXAlignment.Left]
      216 SETTABLEKS                       R15 R14 K66 ["TextXAlignment"]
      218 GETIMPORT                        R15 K75 [Enum.TextYAlignment.Center]
      220 SETTABLEKS                       R15 R14 K67 ["TextYAlignment"]
      222 GETTABLEKS                       R15 R2 K76 ["checkboxset"]
      224 GETTABLEKS                       R15 R15 K77 ["font"]
      226 SETTABLEKS                       R15 R14 K68 ["Font"]
      228 GETTABLEKS                       R15 R2 K76 ["checkboxset"]
      230 GETTABLEKS                       R15 R15 K78 ["error"]
      232 SETTABLEKS                       R15 R14 K69 ["TextColor3"]
      234 CALL                             R12 2 1
      235 SETTABLEKS                       R12 R9 K79 ["Error"]
      237 LENGTH                           R13 R5
      238 MULK                             R12 R13 K80 [28]
      239 GETTABLEKS                       R13 R1 K81 ["MaxHeight"]
      241 JUMPIFNOT                        R13 ; [+3]
      242 GETTABLEKS                       R13 R1 K81 ["MaxHeight"]
      244 ADD                              R12 R12 R13
      245 GETTABLEKS                       R13 R1 K82 ["AbsoluteMaxHeight"]
      247 JUMPIFNOT                        R13 ; [+2]
      248 GETTABLEKS                       R12 R1 K82 ["AbsoluteMaxHeight"]
      250 GETUPVAL                         R13 0
      251 GETTABLEKS                       R13 R13 K17 ["createElement"]
      253 GETUPVAL                         R14 3
      254 DUPTABLE                         R15 K83 [{"LayoutOrder", "Title"}]
      255 SETTABLEKS                       R4 R15 K4 ["LayoutOrder"]
      257 SETTABLEKS                       R3 R15 K2 ["Title"]
      259 MOVE                             R16 R9
      260 CALL                             R13 3 -1
      261 RETURN                           R13 -1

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
       20 GETTABLEKS                       R3 R3 K7 ["Cryo"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETTABLEKS                       R6 R3 K11 ["UI"]
       36 GETTABLEKS                       R7 R6 K12 ["TitledFrame"]
       38 GETTABLEKS                       R8 R6 K13 ["Checkbox"]
       40 GETTABLEKS                       R9 R1 K14 ["PureComponent"]
       42 LOADK                            R11 K15 ["CheckBoxSet"]
       43 NAMECALL                         R9 R9 K16 ["extend"]
       45 CALL                             R9 2 1
       46 DUPCLOSURE                       R10 K17 [PROTO_1]
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R8
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R7
       51 SETTABLEKS                       R10 R9 K18 ["render"]
       53 MOVE                             R10 R5
       54 DUPTABLE                         R11 K20 [{"Stylizer"}]
       55 GETTABLEKS                       R12 R4 K19 ["Stylizer"]
       57 SETTABLEKS                       R12 R11 K19 ["Stylizer"]
       59 CALL                             R10 1 1
       60 MOVE                             R11 R9
       61 CALL                             R10 1 1
       62 MOVE                             R9 R10
       63 RETURN                           R9 1
