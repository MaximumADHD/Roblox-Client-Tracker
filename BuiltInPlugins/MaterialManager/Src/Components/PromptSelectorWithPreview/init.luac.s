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
        5 SETTABLEKS                       R1 R0 K4 ["openExpandedPreview"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K5 ["closeExpandedPreview"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R4 R1 K3 ["Stylizer"]
        8 GETTABLEKS                       R4 R4 K4 ["PromptSelectorWithPreview"]
       10 GETTABLEKS                       R6 R1 K6 ["SelectionName"]
       12 ORK                              R5 R6 K5 [""]
       13 GETTABLEKS                       R7 R1 K7 ["PreviewTitle"]
       15 ORK                              R6 R7 K5 [""]
       16 GETTABLEKS                       R7 R1 K8 ["ColumnWidth"]
       18 JUMPIF                           R7 ; [+2]
       19 GETTABLEKS                       R7 R4 K8 ["ColumnWidth"]
       21 SUBK                             R10 R7 K11 [60]
       22 DIVK                             R9 R10 K10 [2]
       23 SUBK                             R8 R9 K9 [5]
       24 SUBK                             R11 R7 K11 [60]
       25 DIVK                             R10 R11 K10 [2]
       26 ADDK                             R9 R10 K9 [5]
       27 GETTABLEKS                       R11 R4 K12 ["LabelColumnWidth"]
       29 GETTABLEKS                       R11 R11 K13 ["Offset"]
       31 ADD                              R10 R7 R11
       32 GETTABLEKS                       R11 R4 K14 ["PreviewSize"]
       34 GETTABLEKS                       R12 R1 K15 ["LabelWidth"]
       36 GETTABLEKS                       R13 R4 K16 ["ButtonHeight"]
       38 GETTABLEKS                       R14 R3 K17 ["showingExpandedPreview"]
       40 LOADNIL                          R15
       41 JUMPIFNOT                        R14 ; [+6]
       42 NEWTABLE                         R16 0 1
       44 MOVE                             R17 R5
       45 SETLIST                          R16 R17 1 [1]
       47 MOVE                             R15 R16
       48 GETUPVAL                         R16 0
       49 GETTABLEKS                       R16 R16 K18 ["createElement"]
       51 LOADK                            R17 K19 ["Frame"]
       52 DUPTABLE                         R18 K23 [{["BackgroundTransparency"] = 1, ["Size"]}]
       53 GETIMPORT                        R19 K26 [UDim2.fromOffset]
       55 MOVE                             R20 R10
       56 GETTABLEKS                       R22 R4 K27 ["PaddingVertical"]
       58 ADD                              R21 R11 R22
       59 CALL                             R19 2 1
       60 SETTABLEKS                       R19 R18 K22 ["Size"]
       62 DUPTABLE                         R19 K30 [{"UIListLayout", "TwoColumn"}]
       63 GETUPVAL                         R20 0
       64 GETTABLEKS                       R20 R20 K18 ["createElement"]
       66 LOADK                            R21 K28 ["UIListLayout"]
       67 DUPTABLE                         R22 K33 [{"SortOrder", "Padding"}]
       68 GETIMPORT                        R23 K36 [Enum.SortOrder.LayoutOrder]
       70 SETTABLEKS                       R23 R22 K31 ["SortOrder"]
       72 GETIMPORT                        R23 K39 [UDim.new]
       74 LOADN                            R24 0
       75 GETTABLEKS                       R25 R4 K27 ["PaddingVertical"]
       77 CALL                             R23 2 1
       78 SETTABLEKS                       R23 R22 K32 ["Padding"]
       80 CALL                             R20 2 1
       81 SETTABLEKS                       R20 R19 K28 ["UIListLayout"]
       83 GETUPVAL                         R20 0
       84 GETTABLEKS                       R20 R20 K18 ["createElement"]
       86 GETUPVAL                         R21 1
       87 DUPTABLE                         R22 K43 [{"HorizontalAlignment", "Layout", "Size", "Spacing"}]
       88 GETIMPORT                        R23 K45 [Enum.HorizontalAlignment.Left]
       90 SETTABLEKS                       R23 R22 K40 ["HorizontalAlignment"]
       92 GETIMPORT                        R23 K48 [Enum.FillDirection.Horizontal]
       94 SETTABLEKS                       R23 R22 K41 ["Layout"]
       96 GETIMPORT                        R23 K49 [UDim2.new]
       98 LOADN                            R24 1
       99 LOADN                            R25 0
      100 LOADN                            R26 0
      101 MOVE                             R27 R11
      102 CALL                             R23 4 1
      103 SETTABLEKS                       R23 R22 K22 ["Size"]
      105 GETTABLEKS                       R23 R4 K50 ["PaddingHorizontal"]
      107 SETTABLEKS                       R23 R22 K42 ["Spacing"]
      109 DUPTABLE                         R23 K53 [{"PreviewColumn", "ImportColumn"}]
      110 GETUPVAL                         R24 0
      111 GETTABLEKS                       R24 R24 K18 ["createElement"]
      113 GETUPVAL                         R25 1
      114 DUPTABLE                         R26 K54 [{["LayoutOrder"] = 1, ["Size"]}]
      115 GETIMPORT                        R27 K49 [UDim2.new]
      117 MOVE                             R28 R12
      118 GETIMPORT                        R29 K39 [UDim.new]
      120 LOADN                            R30 1
      121 LOADN                            R31 0
      122 CALL                             R29 2 -1
      123 CALL                             R27 -1 1
      124 SETTABLEKS                       R27 R26 K22 ["Size"]
      126 DUPTABLE                         R27 K57 [{"PreviewImage", "ExpandedPreview"}]
      127 GETUPVAL                         R28 0
      128 GETTABLEKS                       R28 R28 K18 ["createElement"]
      130 GETUPVAL                         R29 2
      131 DUPTABLE                         R30 K62 [{"ImageId", "IsTempId", "ClearSelection", "OpenExpandedPreview"}]
      132 GETTABLEKS                       R31 R1 K58 ["ImageId"]
      134 SETTABLEKS                       R31 R30 K58 ["ImageId"]
      136 GETTABLEKS                       R31 R1 K59 ["IsTempId"]
      138 SETTABLEKS                       R31 R30 K59 ["IsTempId"]
      140 GETTABLEKS                       R31 R1 K60 ["ClearSelection"]
      142 SETTABLEKS                       R31 R30 K60 ["ClearSelection"]
      144 GETTABLEKS                       R31 R0 K63 ["openExpandedPreview"]
      146 SETTABLEKS                       R31 R30 K61 ["OpenExpandedPreview"]
      148 CALL                             R28 2 1
      149 SETTABLEKS                       R28 R27 K55 ["PreviewImage"]
      151 MOVE                             R28 R14
      152 JUMPIFNOT                        R28 ; [+22]
      153 GETUPVAL                         R28 0
      154 GETTABLEKS                       R28 R28 K18 ["createElement"]
      156 GETUPVAL                         R29 3
      157 DUPTABLE                         R30 K66 [{"PreviewTitle", "ImageId", "IsTempId", "Metadata", "OnClose"}]
      158 SETTABLEKS                       R6 R30 K7 ["PreviewTitle"]
      160 GETTABLEKS                       R31 R1 K58 ["ImageId"]
      162 SETTABLEKS                       R31 R30 K58 ["ImageId"]
      164 GETTABLEKS                       R31 R1 K59 ["IsTempId"]
      166 SETTABLEKS                       R31 R30 K59 ["IsTempId"]
      168 SETTABLEKS                       R15 R30 K64 ["Metadata"]
      170 GETTABLEKS                       R31 R0 K67 ["closeExpandedPreview"]
      172 SETTABLEKS                       R31 R30 K65 ["OnClose"]
      174 CALL                             R28 2 1
      175 SETTABLEKS                       R28 R27 K56 ["ExpandedPreview"]
      177 CALL                             R24 3 1
      178 SETTABLEKS                       R24 R23 K51 ["PreviewColumn"]
      180 GETUPVAL                         R24 0
      181 GETTABLEKS                       R24 R24 K18 ["createElement"]
      183 GETUPVAL                         R25 1
      184 DUPTABLE                         R26 K72 [{["Size"], ["Style"] = "RoundBox", ["Spacing"] = 10, ["VerticalAlignment"], ["Layout"], ["LayoutOrder"] = 2}]
      185 GETIMPORT                        R27 K49 [UDim2.new]
      187 LOADN                            R28 0
      188 MOVE                             R29 R7
      189 LOADN                            R30 1
      190 LOADN                            R31 0
      191 CALL                             R27 4 1
      192 SETTABLEKS                       R27 R26 K22 ["Size"]
      194 GETIMPORT                        R27 K74 [Enum.VerticalAlignment.Top]
      196 SETTABLEKS                       R27 R26 K71 ["VerticalAlignment"]
      198 GETIMPORT                        R27 K76 [Enum.FillDirection.Vertical]
      200 SETTABLEKS                       R27 R26 K41 ["Layout"]
      202 DUPTABLE                         R27 K79 [{"UrlImport", "IconImport"}]
      203 GETUPVAL                         R28 0
      204 GETTABLEKS                       R28 R28 K18 ["createElement"]
      206 GETUPVAL                         R29 4
      207 DUPTABLE                         R30 K84 [{["PlaceholderText"], ["Text"], ["Size"], ["OnFocusLost"], ["Style"] = "FilledRoundedBorder"}]
      208 LOADK                            R33 K85 ["CreateDialog"]
      209 LOADK                            R34 K86 ["InsertAssetURL"]
      210 NAMECALL                         R31 R2 K87 ["getText"]
      212 CALL                             R31 3 1
      213 SETTABLEKS                       R31 R30 K80 ["PlaceholderText"]
      215 GETTABLEKS                       R31 R1 K88 ["SearchUrl"]
      217 SETTABLEKS                       R31 R30 K81 ["Text"]
      219 GETIMPORT                        R31 K49 [UDim2.new]
      221 LOADN                            R32 1
      222 LOADN                            R33 0
      223 LOADN                            R34 0
      224 MOVE                             R35 R13
      225 CALL                             R31 4 1
      226 SETTABLEKS                       R31 R30 K22 ["Size"]
      228 GETTABLEKS                       R31 R1 K82 ["OnFocusLost"]
      230 SETTABLEKS                       R31 R30 K82 ["OnFocusLost"]
      232 CALL                             R28 2 1
      233 SETTABLEKS                       R28 R27 K77 ["UrlImport"]
      235 GETUPVAL                         R28 0
      236 GETTABLEKS                       R28 R28 K18 ["createElement"]
      238 GETUPVAL                         R29 5
      239 DUPTABLE                         R30 K94 [{"Size", "Text", "TextXAlignment", "LeftIcon", "IconColor", "BackgroundColor", "OnClick", "Padding"}]
      240 GETIMPORT                        R31 K49 [UDim2.new]
      242 LOADN                            R32 1
      243 LOADN                            R33 0
      244 LOADN                            R34 0
      245 MOVE                             R35 R13
      246 CALL                             R31 4 1
      247 SETTABLEKS                       R31 R30 K22 ["Size"]
      249 LOADK                            R33 K85 ["CreateDialog"]
      250 LOADK                            R34 K95 ["Import"]
      251 NAMECALL                         R31 R2 K87 ["getText"]
      253 CALL                             R31 3 1
      254 SETTABLEKS                       R31 R30 K81 ["Text"]
      256 GETIMPORT                        R31 K96 [Enum.TextXAlignment.Left]
      258 SETTABLEKS                       R31 R30 K89 ["TextXAlignment"]
      260 GETTABLEKS                       R31 R4 K97 ["ImportIcon"]
      262 SETTABLEKS                       R31 R30 K90 ["LeftIcon"]
      264 GETTABLEKS                       R31 R4 K98 ["ImportIconColor"]
      266 SETTABLEKS                       R31 R30 K91 ["IconColor"]
      268 GETTABLEKS                       R31 R4 K99 ["ButtonColor"]
      270 SETTABLEKS                       R31 R30 K92 ["BackgroundColor"]
      272 GETTABLEKS                       R31 R1 K100 ["PromptSelection"]
      274 SETTABLEKS                       R31 R30 K93 ["OnClick"]
      276 DUPTABLE                         R31 K102 [{"Left", "Right"}]
      277 SETTABLEKS                       R8 R31 K44 ["Left"]
      279 SETTABLEKS                       R9 R31 K101 ["Right"]
      281 SETTABLEKS                       R31 R30 K32 ["Padding"]
      283 CALL                             R28 2 1
      284 SETTABLEKS                       R28 R27 K78 ["IconImport"]
      286 CALL                             R24 3 1
      287 SETTABLEKS                       R24 R23 K52 ["ImportColumn"]
      289 CALL                             R20 3 1
      290 SETTABLEKS                       R20 R19 K29 ["TwoColumn"]
      292 CALL                             R16 3 -1
      293 RETURN                           R16 -1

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
       25 GETTABLEKS                       R4 R3 K9 ["Localization"]
       27 GETTABLEKS                       R5 R3 K10 ["withContext"]
       29 GETTABLEKS                       R6 R2 K11 ["Style"]
       31 GETTABLEKS                       R6 R6 K12 ["Stylizer"]
       33 GETTABLEKS                       R7 R2 K13 ["UI"]
       35 GETTABLEKS                       R8 R7 K14 ["Pane"]
       37 GETTABLEKS                       R9 R7 K15 ["IconButton"]
       39 GETTABLEKS                       R10 R7 K16 ["DEPRECATED_TextInput"]
       41 GETTABLEKS                       R11 R0 K17 ["Src"]
       43 GETTABLEKS                       R11 R11 K18 ["Components"]
       45 GETIMPORT                        R12 K4 [require]
       47 GETTABLEKS                       R13 R11 K19 ["PromptSelectorWithPreview"]
       49 GETTABLEKS                       R13 R13 K20 ["PreviewDialog"]
       51 CALL                             R12 1 1
       52 GETIMPORT                        R13 K4 [require]
       54 GETTABLEKS                       R14 R11 K19 ["PromptSelectorWithPreview"]
       56 GETTABLEKS                       R14 R14 K21 ["PreviewImage"]
       58 CALL                             R13 1 1
       59 GETTABLEKS                       R14 R1 K22 ["PureComponent"]
       61 LOADK                            R16 K19 ["PromptSelectorWithPreview"]
       62 NAMECALL                         R14 R14 K23 ["extend"]
       64 CALL                             R14 2 1
       65 DUPCLOSURE                       R15 K24 [PROTO_2]
       66 SETTABLEKS                       R15 R14 K25 ["init"]
       68 DUPCLOSURE                       R15 K26 [PROTO_3]
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R13
       72 CAPTURE                          VAL R12
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R9
       75 SETTABLEKS                       R15 R14 K27 ["render"]
       77 MOVE                             R15 R5
       78 DUPTABLE                         R16 K28 [{"Stylizer", "Localization"}]
       79 SETTABLEKS                       R6 R16 K12 ["Stylizer"]
       81 SETTABLEKS                       R4 R16 K9 ["Localization"]
       83 CALL                             R15 1 1
       84 MOVE                             R16 R14
       85 CALL                             R15 1 1
       86 MOVE                             R14 R15
       87 RETURN                           R14 1
