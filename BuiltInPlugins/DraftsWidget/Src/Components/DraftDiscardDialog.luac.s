PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 NAMECALL                         R1 R0 K0 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Name"]
        2 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Stylizer"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["Drafts"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["ChoiceSelected"]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K5 ["createElement"]
       19 GETUPVAL                         R6 1
       20 DUPTABLE                         R7 K8 [{"TextTruncate", "Items"}]
       21 GETIMPORT                        R8 K11 [Enum.TextTruncate.AtEnd]
       23 SETTABLEKS                       R8 R7 K6 ["TextTruncate"]
       25 GETUPVAL                         R8 2
       26 MOVE                             R9 R3
       27 DUPCLOSURE                       R10 K12 [PROTO_1]
       28 CALL                             R8 2 1
       29 SETTABLEKS                       R8 R7 K7 ["Items"]
       31 CALL                             R5 2 1
       32 DUPTABLE                         R6 K17 [{"Layout", "Padding", "Header", "DraftList"}]
       33 GETUPVAL                         R7 0
       34 GETTABLEKS                       R7 R7 K5 ["createElement"]
       36 LOADK                            R8 K18 ["UIListLayout"]
       37 DUPTABLE                         R9 K23 [{"SortOrder", "FillDirection", "Padding", "HorizontalAlignment", "VerticalAlignment"}]
       38 GETIMPORT                        R10 K25 [Enum.SortOrder.LayoutOrder]
       40 SETTABLEKS                       R10 R9 K19 ["SortOrder"]
       42 GETIMPORT                        R10 K27 [Enum.FillDirection.Vertical]
       44 SETTABLEKS                       R10 R9 K20 ["FillDirection"]
       46 GETUPVAL                         R10 3
       47 SETTABLEKS                       R10 R9 K14 ["Padding"]
       49 GETIMPORT                        R10 K29 [Enum.HorizontalAlignment.Center]
       51 SETTABLEKS                       R10 R9 K21 ["HorizontalAlignment"]
       53 GETIMPORT                        R10 K30 [Enum.VerticalAlignment.Center]
       55 SETTABLEKS                       R10 R9 K22 ["VerticalAlignment"]
       57 CALL                             R7 2 1
       58 SETTABLEKS                       R7 R6 K13 ["Layout"]
       60 GETUPVAL                         R7 0
       61 GETTABLEKS                       R7 R7 K5 ["createElement"]
       63 LOADK                            R8 K31 ["UIPadding"]
       64 GETUPVAL                         R9 4
       65 CALL                             R7 2 1
       66 SETTABLEKS                       R7 R6 K14 ["Padding"]
       68 GETUPVAL                         R7 0
       69 GETTABLEKS                       R7 R7 K5 ["createElement"]
       71 GETUPVAL                         R8 5
       72 DUPTABLE                         R9 K43 [{["LayoutOrder"] = 1, ["AutomaticSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["Text"], ["TextSize"] = 22, ["Font"], ["TextColor"]}]
       73 GETIMPORT                        R10 K45 [Enum.AutomaticSize.XY]
       75 SETTABLEKS                       R10 R9 K33 ["AutomaticSize"]
       77 GETIMPORT                        R10 K46 [Enum.TextXAlignment.Center]
       79 SETTABLEKS                       R10 R9 K34 ["TextXAlignment"]
       81 GETIMPORT                        R10 K48 [Enum.TextYAlignment.Top]
       83 SETTABLEKS                       R10 R9 K35 ["TextYAlignment"]
       85 LOADK                            R12 K49 ["DiscardDialog"]
       86 LOADK                            R13 K50 ["ConfirmQuestion"]
       87 NAMECALL                         R10 R1 K51 ["getText"]
       89 CALL                             R10 3 1
       90 SETTABLEKS                       R10 R9 K38 ["Text"]
       92 GETTABLEKS                       R10 R2 K52 ["dialogUILibrary"]
       94 GETTABLEKS                       R10 R10 K53 ["HeaderFont"]
       96 SETTABLEKS                       R10 R9 K41 ["Font"]
       98 GETTABLEKS                       R10 R2 K52 ["dialogUILibrary"]
      100 GETTABLEKS                       R10 R10 K54 ["HeaderTextColor"]
      102 SETTABLEKS                       R10 R9 K42 ["TextColor"]
      104 CALL                             R7 2 1
      105 SETTABLEKS                       R7 R6 K15 ["Header"]
      107 GETUPVAL                         R7 0
      108 GETTABLEKS                       R7 R7 K5 ["createElement"]
      110 GETUPVAL                         R8 6
      111 DUPTABLE                         R9 K57 [{["AutomaticCanvasSize"], ["LayoutOrder"] = 2}]
      112 GETIMPORT                        R10 K59 [Enum.AutomaticSize.Y]
      114 SETTABLEKS                       R10 R9 K55 ["AutomaticCanvasSize"]
      116 DUPTABLE                         R10 K61 [{"Bullets"}]
      117 SETTABLEKS                       R5 R10 K60 ["Bullets"]
      119 CALL                             R7 3 1
      120 SETTABLEKS                       R7 R6 K16 ["DraftList"]
      122 GETUPVAL                         R7 7
      123 JUMPIFNOT                        R7 ; [+88]
      124 GETUPVAL                         R7 0
      125 GETTABLEKS                       R7 R7 K5 ["createElement"]
      127 GETUPVAL                         R8 8
      128 DUPTABLE                         R9 K73 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      129 GETUPVAL                         R10 9
      130 SETTABLEKS                       R10 R9 K62 ["uri"]
      132 LOADK                            R12 K49 ["DiscardDialog"]
      133 LOADK                            R13 K74 ["Title"]
      134 NAMECALL                         R10 R1 K51 ["getText"]
      136 CALL                             R10 3 1
      137 SETTABLEKS                       R10 R9 K67 ["windowTitle"]
      139 GETUPVAL                         R11 10
      140 GETTABLEKS                       R11 R11 K76 ["X"]
      142 ADDK                             R10 R11 K75 [40]
      143 SETTABLEKS                       R10 R9 K69 ["width"]
      145 DUPTABLE                         R10 K79 [{"uri", "text", "onActivated"}]
      146 GETUPVAL                         R11 11
      147 SETTABLEKS                       R11 R10 K62 ["uri"]
      149 LOADK                            R13 K80 ["Dialog"]
      150 LOADK                            R14 K81 ["No"]
      151 NAMECALL                         R11 R1 K51 ["getText"]
      153 CALL                             R11 3 1
      154 SETTABLEKS                       R11 R10 K77 ["text"]
      156 NEWCLOSURE                       R11 P1
      157 CAPTURE                          VAL R4
      158 SETTABLEKS                       R11 R10 K78 ["onActivated"]
      160 SETTABLEKS                       R10 R9 K70 ["primaryAction"]
      162 DUPTABLE                         R10 K79 [{"uri", "text", "onActivated"}]
      163 GETUPVAL                         R11 12
      164 SETTABLEKS                       R11 R10 K62 ["uri"]
      166 LOADK                            R13 K80 ["Dialog"]
      167 LOADK                            R14 K82 ["Yes"]
      168 NAMECALL                         R11 R1 K51 ["getText"]
      170 CALL                             R11 3 1
      171 SETTABLEKS                       R11 R10 K77 ["text"]
      173 NEWCLOSURE                       R11 P2
      174 CAPTURE                          VAL R4
      175 SETTABLEKS                       R11 R10 K78 ["onActivated"]
      177 SETTABLEKS                       R10 R9 K71 ["secondaryAction"]
      179 DUPTABLE                         R10 K84 [{"uri", "onClose"}]
      180 GETUPVAL                         R11 13
      181 SETTABLEKS                       R11 R10 K62 ["uri"]
      183 NEWCLOSURE                       R11 P3
      184 CAPTURE                          VAL R4
      185 SETTABLEKS                       R11 R10 K83 ["onClose"]
      187 SETTABLEKS                       R10 R9 K72 ["escapeAction"]
      189 DUPTABLE                         R10 K86 [{"Contents"}]
      190 GETUPVAL                         R11 0
      191 GETTABLEKS                       R11 R11 K5 ["createElement"]
      193 LOADK                            R12 K87 ["Frame"]
      194 DUPTABLE                         R13 K90 [{["BackgroundTransparency"] = 1, ["Size"]}]
      195 GETIMPORT                        R14 K93 [UDim2.new]
      197 LOADN                            R15 1
      198 LOADN                            R16 0
      199 LOADN                            R17 0
      200 GETUPVAL                         R18 10
      201 GETTABLEKS                       R18 R18 K58 ["Y"]
      203 CALL                             R14 4 1
      204 SETTABLEKS                       R14 R13 K89 ["Size"]
      206 MOVE                             R14 R6
      207 CALL                             R11 3 1
      208 SETTABLEKS                       R11 R10 K85 ["Contents"]
      210 CALL                             R7 3 -1
      211 RETURN                           R7 -1
      212 GETUPVAL                         R7 0
      213 GETTABLEKS                       R7 R7 K5 ["createElement"]
      215 GETUPVAL                         R8 14
      216 DUPTABLE                         R9 K100 [{["Title"], ["Modal"] = True, ["Buttons"], ["ButtonHorizontalAlignment"], ["OnButtonPressed"], ["OnClose"], ["MinContentSize"]}]
      217 LOADK                            R12 K49 ["DiscardDialog"]
      218 LOADK                            R13 K74 ["Title"]
      219 NAMECALL                         R10 R1 K51 ["getText"]
      221 CALL                             R10 3 1
      222 SETTABLEKS                       R10 R9 K74 ["Title"]
      224 NEWTABLE                         R10 0 2
      226 DUPTABLE                         R11 K104 [{["Key"] = True, ["Text"], ["Style"] = "RoundLargeText"}]
      227 LOADK                            R14 K80 ["Dialog"]
      228 LOADK                            R15 K82 ["Yes"]
      229 NAMECALL                         R12 R1 K51 ["getText"]
      231 CALL                             R12 3 1
      232 SETTABLEKS                       R12 R11 K38 ["Text"]
      234 DUPTABLE                         R12 K107 [{["Key"] = False, ["Text"], ["Style"] = "RoundLargeTextPrimary"}]
      235 LOADK                            R15 K80 ["Dialog"]
      236 LOADK                            R16 K81 ["No"]
      237 NAMECALL                         R13 R1 K51 ["getText"]
      239 CALL                             R13 3 1
      240 SETTABLEKS                       R13 R12 K38 ["Text"]
      242 SETLIST                          R10 R11 2 [1]
      244 SETTABLEKS                       R10 R9 K95 ["Buttons"]
      246 GETIMPORT                        R10 K29 [Enum.HorizontalAlignment.Center]
      248 SETTABLEKS                       R10 R9 K96 ["ButtonHorizontalAlignment"]
      250 SETTABLEKS                       R4 R9 K97 ["OnButtonPressed"]
      252 NEWCLOSURE                       R10 P4
      253 CAPTURE                          VAL R4
      254 SETTABLEKS                       R10 R9 K98 ["OnClose"]
      256 GETUPVAL                         R10 10
      257 SETTABLEKS                       R10 R9 K99 ["MinContentSize"]
      259 MOVE                             R10 R6
      260 CALL                             R7 3 -1
      261 RETURN                           R7 -1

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
       30 GETTABLEKS                       R4 R2 K9 ["UI"]
       32 GETTABLEKS                       R5 R4 K10 ["BulletList"]
       34 GETTABLEKS                       R6 R3 K11 ["Components"]
       36 GETTABLEKS                       R6 R6 K12 ["Dialog"]
       38 GETTABLEKS                       R7 R3 K13 ["Util"]
       40 GETTABLEKS                       R7 R7 K14 ["StudioUri"]
       42 GETTABLEKS                       R8 R2 K15 ["Dash"]
       44 GETTABLEKS                       R9 R8 K16 ["map"]
       46 GETTABLEKS                       R10 R2 K17 ["ContextServices"]
       48 GETTABLEKS                       R11 R10 K18 ["withContext"]
       50 GETTABLEKS                       R12 R4 K19 ["StyledDialog"]
       52 GETTABLEKS                       R13 R4 K20 ["ScrollingFrame"]
       54 GETTABLEKS                       R14 R4 K21 ["TextLabel"]
       56 GETIMPORT                        R15 K4 [require]
       58 GETTABLEKS                       R16 R0 K22 ["Src"]
       60 GETTABLEKS                       R16 R16 K23 ["Flags"]
       62 GETTABLEKS                       R16 R16 K24 ["getFFlagDraftsWidgetMigrateStyledDialog"]
       64 CALL                             R15 1 1
       65 CALL                             R15 0 1
       66 GETIMPORT                        R16 K27 [Vector2.new]
       68 LOADN                            R17 430
       69 LOADN                            R18 200
       70 CALL                             R16 2 1
       71 GETIMPORT                        R17 K29 [UDim.new]
       73 LOADN                            R18 0
       74 LOADN                            R19 32
       75 CALL                             R17 2 1
       76 DUPTABLE                         R18 K34 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
       77 GETIMPORT                        R19 K29 [UDim.new]
       79 LOADN                            R20 0
       80 LOADN                            R21 16
       81 CALL                             R19 2 1
       82 SETTABLEKS                       R19 R18 K30 ["PaddingLeft"]
       84 GETIMPORT                        R19 K29 [UDim.new]
       86 LOADN                            R20 0
       87 LOADN                            R21 16
       88 CALL                             R19 2 1
       89 SETTABLEKS                       R19 R18 K31 ["PaddingRight"]
       91 GETIMPORT                        R19 K29 [UDim.new]
       93 LOADN                            R20 0
       94 LOADN                            R21 48
       95 CALL                             R19 2 1
       96 SETTABLEKS                       R19 R18 K32 ["PaddingTop"]
       98 GETIMPORT                        R19 K29 [UDim.new]
      100 LOADN                            R20 0
      101 LOADN                            R21 48
      102 CALL                             R19 2 1
      103 SETTABLEKS                       R19 R18 K33 ["PaddingBottom"]
      105 GETTABLEKS                       R19 R7 K35 ["fromWidget"]
      107 LOADK                            R20 K36 ["DraftsWidget"]
      108 LOADK                            R21 K37 ["DraftDiscard"]
      109 CALL                             R19 2 1
      110 GETTABLEKS                       R20 R7 K38 ["child"]
      112 MOVE                             R21 R19
      113 LOADK                            R22 K39 ["Yes"]
      114 CALL                             R20 2 1
      115 GETTABLEKS                       R21 R7 K38 ["child"]
      117 MOVE                             R22 R19
      118 LOADK                            R23 K40 ["No"]
      119 CALL                             R21 2 1
      120 GETTABLEKS                       R22 R7 K38 ["child"]
      122 MOVE                             R23 R19
      123 LOADK                            R24 K41 ["Escape"]
      124 CALL                             R22 2 1
      125 GETTABLEKS                       R23 R1 K42 ["PureComponent"]
      127 LOADK                            R25 K43 ["DraftDiscardDialog"]
      128 NAMECALL                         R23 R23 K44 ["extend"]
      130 CALL                             R23 2 1
      131 DUPCLOSURE                       R24 K45 [PROTO_0]
      132 SETTABLEKS                       R24 R23 K46 ["init"]
      134 DUPCLOSURE                       R24 K47 [PROTO_6]
      135 CAPTURE                          VAL R1
      136 CAPTURE                          VAL R5
      137 CAPTURE                          VAL R9
      138 CAPTURE                          VAL R17
      139 CAPTURE                          VAL R18
      140 CAPTURE                          VAL R14
      141 CAPTURE                          VAL R13
      142 CAPTURE                          VAL R15
      143 CAPTURE                          VAL R6
      144 CAPTURE                          VAL R19
      145 CAPTURE                          VAL R16
      146 CAPTURE                          VAL R21
      147 CAPTURE                          VAL R20
      148 CAPTURE                          VAL R22
      149 CAPTURE                          VAL R12
      150 SETTABLEKS                       R24 R23 K48 ["render"]
      152 MOVE                             R24 R11
      153 DUPTABLE                         R25 K51 [{"Localization", "Stylizer"}]
      154 GETTABLEKS                       R26 R10 K49 ["Localization"]
      156 SETTABLEKS                       R26 R25 K49 ["Localization"]
      158 GETTABLEKS                       R26 R10 K50 ["Stylizer"]
      160 SETTABLEKS                       R26 R25 K50 ["Stylizer"]
      162 CALL                             R24 1 1
      163 MOVE                             R25 R23
      164 CALL                             R24 1 1
      165 MOVE                             R23 R24
      166 RETURN                           R23 1
