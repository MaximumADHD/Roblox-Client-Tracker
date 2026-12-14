PROTO_0:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Style"]
        3 JUMPIFEQKNIL                     R2 ; [+11]
        5 GETIMPORT                        R2 K3 [string.find]
        7 GETTABLEKS                       R3 R0 K0 ["Style"]
        9 LOADK                            R4 K4 ["Primary"]
       10 CALL                             R2 2 1
       11 JUMPIFNOTEQKNIL                  R2 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["Key"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R1 K3 [{"uri", "text", "onActivated"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K4 ["child"]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R4 R0 K5 ["Key"]
        7 CALL                             R2 2 1
        8 SETTABLEKS                       R2 R1 K0 ["uri"]
       10 GETTABLEKS                       R2 R0 K6 ["Text"]
       12 SETTABLEKS                       R2 R1 K1 ["text"]
       14 NEWCLOSURE                       R2 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R2 R1 K2 ["onActivated"]
       19 RETURN                           R1 1

PROTO_3:
        0 LENGTH                           R3 R1
        1 MOVE                             R4 R1
        2 LOADNIL                          R5
        3 LOADNIL                          R6
        4 FORGPREP                         R4
        5 LOADB                            R9 0
        6 GETTABLEKS                       R10 R8 K0 ["Style"]
        8 JUMPIFEQKNIL                     R10 ; [+11]
       10 GETIMPORT                        R10 K3 [string.find]
       12 GETTABLEKS                       R11 R8 K0 ["Style"]
       14 LOADK                            R12 K4 ["Primary"]
       15 CALL                             R10 2 1
       16 JUMPIFNOTEQKNIL                  R10 ; [+2]
       18 LOADB                            R9 0 +1
       19 LOADB                            R9 1
       20 JUMPIFNOT                        R9 ; [+2]
       21 MOVE                             R3 R7
       22 JUMP                             ; [+2]
       23 FORGLOOP                         R4 2 ; [-19]
       25 NEWCLOSURE                       R4 P0
       26 CAPTURE                          UPVAL U0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          VAL R2
       29 NEWTABLE                         R5 0 0
       31 MOVE                             R6 R1
       32 LOADNIL                          R7
       33 LOADNIL                          R8
       34 FORGPREP                         R6
       35 JUMPIFEQ                         R9 R3 ; [+10]
       37 MOVE                             R13 R4
       38 MOVE                             R14 R10
       39 CALL                             R13 1 1
       40 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       42 MOVE                             R12 R5
       43 GETIMPORT                        R11 K7 [table.insert]
       45 CALL                             R11 2 0
       46 FORGLOOP                         R6 2 ; [-12]
       48 GETTABLE                         R7 R1 R3
       49 JUMPIFNOT                        R7 ; [+4]
       50 MOVE                             R6 R4
       51 GETTABLE                         R7 R1 R3
       52 CALL                             R6 1 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R6
       55 GETTABLEN                        R7 R5 1
       56 GETTABLEN                        R8 R5 2
       57 RETURN                           R6 3

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Title"]
        6 GETTABLEKS                       R4 R1 K3 ["Header"]
        8 GETTABLEKS                       R5 R1 K4 ["Entries"]
       10 GETTABLEKS                       R6 R1 K5 ["Buttons"]
       12 GETTABLEKS                       R7 R1 K6 ["OnButtonClicked"]
       14 GETTABLEKS                       R8 R1 K7 ["OnClose"]
       16 GETUPVAL                         R9 0
       17 JUMPIFNOT                        R9 ; [+92]
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R9 R9 K8 ["join"]
       21 GETTABLEKS                       R10 R1 K9 ["Plugin"]
       23 NAMECALL                         R10 R10 K10 ["get"]
       25 CALL                             R10 1 1
       26 NAMECALL                         R10 R10 K11 ["GetUri"]
       28 CALL                             R10 1 1
       29 DUPTABLE                         R11 K16 [{["Category"] = "Widget", ["ItemId"] = "Dialog/List"}]
       30 CALL                             R9 2 1
       31 GETUPVAL                         R10 2
       32 MOVE                             R11 R9
       33 MOVE                             R12 R6
       34 JUMPIF                           R12 ; [+2]
       35 NEWTABLE                         R12 0 0
       37 MOVE                             R13 R7
       38 CALL                             R10 3 3
       39 GETTABLEKS                       R13 R0 K0 ["props"]
       41 GETTABLEKS                       R13 R13 K17 ["minContentSize"]
       43 JUMPIF                           R13 ; [+5]
       44 GETIMPORT                        R13 K20 [Vector2.new]
       46 LOADN                            R14 450
       47 LOADN                            R15 220
       48 CALL                             R13 2 1
       49 GETUPVAL                         R14 3
       50 GETTABLEKS                       R14 R14 K21 ["createElement"]
       52 GETUPVAL                         R15 4
       53 DUPTABLE                         R16 K34 [{["uri"], ["type"] = "Default", ["windowTitle"], ["title"], ["modal"] = True, ["width"], ["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["escapeAction"]}]
       54 SETTABLEKS                       R9 R16 K22 ["uri"]
       56 SETTABLEKS                       R3 R16 K25 ["windowTitle"]
       58 SETTABLEKS                       R4 R16 K26 ["title"]
       60 GETTABLEKS                       R17 R13 K35 ["X"]
       62 SETTABLEKS                       R17 R16 K29 ["width"]
       64 SETTABLEKS                       R10 R16 K30 ["primaryAction"]
       66 SETTABLEKS                       R11 R16 K31 ["secondaryAction"]
       68 SETTABLEKS                       R12 R16 K32 ["tertiaryAction"]
       70 JUMPIFNOT                        R8 ; [+12]
       71 DUPTABLE                         R17 K37 [{"uri", "onClose"}]
       72 GETUPVAL                         R18 1
       73 GETTABLEKS                       R18 R18 K38 ["child"]
       75 MOVE                             R19 R9
       76 LOADK                            R20 K39 ["Escape"]
       77 CALL                             R18 2 1
       78 SETTABLEKS                       R18 R17 K22 ["uri"]
       80 SETTABLEKS                       R8 R17 K36 ["onClose"]
       82 JUMP                             ; [+1]
       83 LOADNIL                          R17
       84 SETTABLEKS                       R17 R16 K33 ["escapeAction"]
       86 DUPTABLE                         R17 K41 [{"List"}]
       87 GETUPVAL                         R18 3
       88 GETTABLEKS                       R18 R18 K21 ["createElement"]
       90 GETUPVAL                         R19 5
       91 DUPTABLE                         R20 K45 [{"Items", "Size", "TextTruncate"}]
       92 SETTABLEKS                       R5 R20 K42 ["Items"]
       94 GETIMPORT                        R21 K48 [UDim2.fromScale]
       96 LOADN                            R22 1
       97 LOADN                            R23 0
       98 CALL                             R21 2 1
       99 SETTABLEKS                       R21 R20 K43 ["Size"]
      101 GETIMPORT                        R21 K51 [Enum.TextTruncate.AtEnd]
      103 SETTABLEKS                       R21 R20 K44 ["TextTruncate"]
      105 CALL                             R18 2 1
      106 SETTABLEKS                       R18 R17 K40 ["List"]
      108 CALL                             R14 3 -1
      109 RETURN                           R14 -1
      110 GETUPVAL                         R9 6
      111 GETTABLEKS                       R9 R9 K19 ["new"]
      113 CALL                             R9 0 1
      114 DUPTABLE                         R10 K54 [{"Layout", "Padding", "Header"}]
      115 GETUPVAL                         R11 3
      116 GETTABLEKS                       R11 R11 K21 ["createElement"]
      118 LOADK                            R12 K55 ["UIListLayout"]
      119 DUPTABLE                         R13 K57 [{"Padding", "SortOrder"}]
      120 GETIMPORT                        R14 K59 [UDim.new]
      122 LOADN                            R15 0
      123 LOADN                            R16 45
      124 CALL                             R14 2 1
      125 SETTABLEKS                       R14 R13 K53 ["Padding"]
      127 GETIMPORT                        R14 K61 [Enum.SortOrder.LayoutOrder]
      129 SETTABLEKS                       R14 R13 K56 ["SortOrder"]
      131 CALL                             R11 2 1
      132 SETTABLEKS                       R11 R10 K52 ["Layout"]
      134 GETUPVAL                         R11 3
      135 GETTABLEKS                       R11 R11 K21 ["createElement"]
      137 LOADK                            R12 K62 ["UIPadding"]
      138 DUPTABLE                         R13 K66 [{"PaddingTop", "PaddingLeft", "PaddingRight"}]
      139 GETIMPORT                        R14 K59 [UDim.new]
      141 LOADN                            R15 0
      142 LOADN                            R16 10
      143 CALL                             R14 2 1
      144 SETTABLEKS                       R14 R13 K63 ["PaddingTop"]
      146 GETIMPORT                        R14 K59 [UDim.new]
      148 LOADN                            R15 0
      149 LOADN                            R16 30
      150 CALL                             R14 2 1
      151 SETTABLEKS                       R14 R13 K64 ["PaddingLeft"]
      153 GETIMPORT                        R14 K59 [UDim.new]
      155 LOADN                            R15 0
      156 LOADN                            R16 30
      157 CALL                             R14 2 1
      158 SETTABLEKS                       R14 R13 K65 ["PaddingRight"]
      160 CALL                             R11 2 1
      161 SETTABLEKS                       R11 R10 K53 ["Padding"]
      163 GETUPVAL                         R11 3
      164 GETTABLEKS                       R11 R11 K21 ["createElement"]
      166 LOADK                            R12 K67 ["TextLabel"]
      167 DUPTABLE                         R13 K78 [{["LayoutOrder"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["Font"], ["TextSize"] = 22, ["TextColor3"]}]
      168 NAMECALL                         R14 R9 K79 ["getNextOrder"]
      170 CALL                             R14 1 1
      171 SETTABLEKS                       R14 R13 K60 ["LayoutOrder"]
      173 GETIMPORT                        R14 K81 [Enum.AutomaticSize.XY]
      175 SETTABLEKS                       R14 R13 K68 ["AutomaticSize"]
      177 SETTABLEKS                       R4 R13 K71 ["Text"]
      179 GETIMPORT                        R14 K83 [Enum.TextXAlignment.Left]
      181 SETTABLEKS                       R14 R13 K72 ["TextXAlignment"]
      183 GETTABLEKS                       R14 R2 K84 ["listDialog"]
      185 GETTABLEKS                       R14 R14 K85 ["font"]
      187 SETTABLEKS                       R14 R13 K74 ["Font"]
      189 GETTABLEKS                       R14 R2 K84 ["listDialog"]
      191 GETTABLEKS                       R14 R14 K86 ["textColor"]
      193 SETTABLEKS                       R14 R13 K77 ["TextColor3"]
      195 CALL                             R11 2 1
      196 SETTABLEKS                       R11 R10 K3 ["Header"]
      198 GETUPVAL                         R11 3
      199 GETTABLEKS                       R11 R11 K21 ["createElement"]
      201 GETUPVAL                         R12 5
      202 DUPTABLE                         R13 K87 [{"Items", "LayoutOrder", "TextTruncate"}]
      203 SETTABLEKS                       R5 R13 K42 ["Items"]
      205 NAMECALL                         R14 R9 K79 ["getNextOrder"]
      207 CALL                             R14 1 1
      208 SETTABLEKS                       R14 R13 K60 ["LayoutOrder"]
      210 GETIMPORT                        R14 K51 [Enum.TextTruncate.AtEnd]
      212 SETTABLEKS                       R14 R13 K44 ["TextTruncate"]
      214 CALL                             R11 2 1
      215 SETTABLEKS                       R11 R10 K40 ["List"]
      217 GETUPVAL                         R11 3
      218 GETTABLEKS                       R11 R11 K21 ["createElement"]
      220 GETUPVAL                         R12 7
      221 DUPTABLE                         R13 K94 [{["Title"], ["Modal"] = True, ["Buttons"], ["MinContentSize"], ["ButtonHorizontalAlignment"], ["Style"] = "LargeCenterButtons", ["OnButtonPressed"], ["OnClose"]}]
      222 SETTABLEKS                       R3 R13 K2 ["Title"]
      224 SETTABLEKS                       R6 R13 K5 ["Buttons"]
      226 GETTABLEKS                       R14 R0 K0 ["props"]
      228 GETTABLEKS                       R14 R14 K17 ["minContentSize"]
      230 JUMPIF                           R14 ; [+5]
      231 GETIMPORT                        R14 K20 [Vector2.new]
      233 LOADN                            R15 450
      234 LOADN                            R16 220
      235 CALL                             R14 2 1
      236 SETTABLEKS                       R14 R13 K89 ["MinContentSize"]
      238 GETIMPORT                        R14 K97 [Enum.HorizontalAlignment.Center]
      240 SETTABLEKS                       R14 R13 K90 ["ButtonHorizontalAlignment"]
      242 SETTABLEKS                       R7 R13 K93 ["OnButtonPressed"]
      244 SETTABLEKS                       R8 R13 K7 ["OnClose"]
      246 MOVE                             R14 R10
      247 CALL                             R11 3 -1
      248 RETURN                           R11 -1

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
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["StudioFoundation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETTABLEKS                       R6 R2 K11 ["UI"]
       36 GETTABLEKS                       R7 R6 K12 ["BulletList"]
       38 GETTABLEKS                       R8 R2 K13 ["Util"]
       40 GETTABLEKS                       R8 R8 K14 ["LayoutOrderIterator"]
       42 GETTABLEKS                       R9 R6 K15 ["StyledDialog"]
       44 GETTABLEKS                       R10 R3 K16 ["Components"]
       46 GETTABLEKS                       R10 R10 K17 ["Dialog"]
       48 GETTABLEKS                       R11 R3 K13 ["Util"]
       50 GETTABLEKS                       R11 R11 K18 ["StudioUri"]
       52 GETIMPORT                        R12 K4 [require]
       54 GETTABLEKS                       R13 R0 K19 ["Src"]
       56 GETTABLEKS                       R13 R13 K20 ["Flags"]
       58 GETTABLEKS                       R13 R13 K21 ["getFFlagPublishPlaceAsMigrateStyledDialog"]
       60 CALL                             R12 1 1
       61 CALL                             R12 0 1
       62 GETTABLEKS                       R13 R1 K22 ["PureComponent"]
       64 LOADK                            R15 K23 ["ListDialog"]
       65 NAMECALL                         R13 R13 K24 ["extend"]
       67 CALL                             R13 2 1
       68 DUPCLOSURE                       R14 K25 [PROTO_0]
       69 DUPCLOSURE                       R15 K26 [PROTO_3]
       70 CAPTURE                          VAL R11
       71 DUPCLOSURE                       R16 K27 [PROTO_4]
       72 CAPTURE                          VAL R12
       73 CAPTURE                          VAL R11
       74 CAPTURE                          VAL R15
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R10
       77 CAPTURE                          VAL R7
       78 CAPTURE                          VAL R8
       79 CAPTURE                          VAL R9
       80 SETTABLEKS                       R16 R13 K28 ["render"]
       82 MOVE                             R16 R5
       83 DUPTABLE                         R17 K31 [{"Plugin", "Stylizer"}]
       84 GETTABLEKS                       R18 R4 K29 ["Plugin"]
       86 SETTABLEKS                       R18 R17 K29 ["Plugin"]
       88 GETTABLEKS                       R18 R4 K30 ["Stylizer"]
       90 SETTABLEKS                       R18 R17 K30 ["Stylizer"]
       92 CALL                             R16 1 1
       93 MOVE                             R17 R13
       94 CALL                             R16 1 1
       95 MOVE                             R13 R16
       96 RETURN                           R13 1
