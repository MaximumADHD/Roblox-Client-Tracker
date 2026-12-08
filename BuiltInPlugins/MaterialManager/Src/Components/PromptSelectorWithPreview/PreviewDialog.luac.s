PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R2 K2 ["PromptSelectorWithPreview"]
        6 GETTABLEKS                       R4 R1 K4 ["PreviewTitle"]
        8 ORK                              R3 R4 K3 [""]
        9 GETTABLEKS                       R4 R1 K5 ["Metadata"]
       11 JUMPIF                           R4 ; [+2]
       12 NEWTABLE                         R4 0 0
       14 LENGTH                           R6 R4
       15 LOADN                            R7 0
       16 JUMPIFNOTLT                      R7 R6 ; [+5]
       18 GETTABLEKS                       R6 R2 K7 ["TextHeight"]
       20 ADDK                             R5 R6 K6 [8]
       21 JUMPIF                           R5 ; [+1]
       22 LOADN                            R5 0
       23 GETUPVAL                         R6 0
       24 GETTABLEKS                       R6 R6 K8 ["new"]
       26 CALL                             R6 0 1
       27 DUPTABLE                         R7 K12 [{"UIListLayout", "PreviewContentContainer", "EmptyRow"}]
       28 GETUPVAL                         R8 1
       29 GETTABLEKS                       R8 R8 K13 ["createElement"]
       31 LOADK                            R9 K9 ["UIListLayout"]
       32 DUPTABLE                         R10 K16 [{"SortOrder", "Padding"}]
       33 GETIMPORT                        R11 K19 [Enum.SortOrder.LayoutOrder]
       35 SETTABLEKS                       R11 R10 K14 ["SortOrder"]
       37 GETIMPORT                        R11 K21 [UDim.new]
       39 LOADN                            R12 0
       40 LOADN                            R13 4
       41 CALL                             R11 2 1
       42 SETTABLEKS                       R11 R10 K15 ["Padding"]
       44 CALL                             R8 2 1
       45 SETTABLEKS                       R8 R7 K9 ["UIListLayout"]
       47 GETUPVAL                         R8 1
       48 GETTABLEKS                       R8 R8 K13 ["createElement"]
       50 LOADK                            R9 K22 ["Frame"]
       51 DUPTABLE                         R10 K26 [{"LayoutOrder", "Size", "BackgroundColor3", "BorderColor3"}]
       52 NAMECALL                         R11 R6 K27 ["getNextOrder"]
       54 CALL                             R11 1 1
       55 SETTABLEKS                       R11 R10 K18 ["LayoutOrder"]
       57 GETIMPORT                        R11 K29 [UDim2.new]
       59 LOADN                            R12 1
       60 LOADN                            R13 0
       61 LOADN                            R14 1
       62 MINUS                            R15 R5
       63 CALL                             R11 4 1
       64 SETTABLEKS                       R11 R10 K23 ["Size"]
       66 GETTABLEKS                       R11 R2 K30 ["PreviewBackgroundColor"]
       68 SETTABLEKS                       R11 R10 K24 ["BackgroundColor3"]
       70 GETTABLEKS                       R11 R2 K31 ["PreviewBorderColor"]
       72 SETTABLEKS                       R11 R10 K25 ["BorderColor3"]
       74 DUPTABLE                         R11 K33 [{"PreviewContent"}]
       75 GETTABLEKS                       R13 R1 K34 ["IsTempId"]
       77 JUMPIFNOTEQKB                    R13 TRUE ; [+23]
       79 GETUPVAL                         R12 1
       80 GETTABLEKS                       R12 R12 K13 ["createElement"]
       82 GETUPVAL                         R13 2
       83 DUPTABLE                         R14 K39 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["ScaleType"]}]
       84 GETIMPORT                        R15 K41 [UDim2.fromScale]
       86 LOADN                            R16 1
       87 LOADN                            R17 1
       88 CALL                             R15 2 1
       89 SETTABLEKS                       R15 R14 K23 ["Size"]
       91 GETTABLEKS                       R15 R1 K42 ["ImageId"]
       93 SETTABLEKS                       R15 R14 K37 ["Image"]
       95 GETIMPORT                        R15 K44 [Enum.ScaleType.Fit]
       97 SETTABLEKS                       R15 R14 K38 ["ScaleType"]
       99 CALL                             R12 2 1
      100 JUMP                             ; [+17]
      101 GETUPVAL                         R12 1
      102 GETTABLEKS                       R12 R12 K13 ["createElement"]
      104 GETUPVAL                         R13 3
      105 DUPTABLE                         R14 K45 [{"Size", "Image"}]
      106 GETIMPORT                        R15 K41 [UDim2.fromScale]
      108 LOADN                            R16 1
      109 LOADN                            R17 1
      110 CALL                             R15 2 1
      111 SETTABLEKS                       R15 R14 K23 ["Size"]
      113 GETTABLEKS                       R15 R1 K42 ["ImageId"]
      115 SETTABLEKS                       R15 R14 K37 ["Image"]
      117 CALL                             R12 2 1
      118 SETTABLEKS                       R12 R11 K32 ["PreviewContent"]
      120 CALL                             R8 3 1
      121 SETTABLEKS                       R8 R7 K10 ["PreviewContentContainer"]
      123 GETUPVAL                         R8 1
      124 GETTABLEKS                       R8 R8 K13 ["createElement"]
      126 GETUPVAL                         R9 4
      127 DUPTABLE                         R10 K46 [{"LayoutOrder", "Size"}]
      128 NAMECALL                         R11 R6 K27 ["getNextOrder"]
      130 CALL                             R11 1 1
      131 SETTABLEKS                       R11 R10 K18 ["LayoutOrder"]
      133 GETIMPORT                        R11 K41 [UDim2.fromScale]
      135 LOADN                            R12 1
      136 LOADN                            R13 0
      137 CALL                             R11 2 1
      138 SETTABLEKS                       R11 R10 K23 ["Size"]
      140 CALL                             R8 2 1
      141 SETTABLEKS                       R8 R7 K11 ["EmptyRow"]
      143 GETIMPORT                        R8 K48 [ipairs]
      145 MOVE                             R9 R4
      146 CALL                             R8 1 3
      147 FORGPREP_INEXT                   R8
      148 LOADK                            R14 K49 ["Metadata_"]
      149 FASTCALL1                        TOSTRING R11 ; [+3]
      150 MOVE                             R16 R11
      151 GETIMPORT                        R15 K51 [tostring]
      153 CALL                             R15 1 1
      154 CONCAT                           R13 R14 R15
      155 GETUPVAL                         R14 1
      156 GETTABLEKS                       R14 R14 K13 ["createElement"]
      158 GETUPVAL                         R15 5
      159 DUPTABLE                         R16 K57 [{["LayoutOrder"], ["Size"], ["Text"], ["TextSelectable"] = True, ["TextSize"], ["TextXAlignment"]}]
      160 NAMECALL                         R17 R6 K27 ["getNextOrder"]
      162 CALL                             R17 1 1
      163 SETTABLEKS                       R17 R16 K18 ["LayoutOrder"]
      165 GETIMPORT                        R17 K29 [UDim2.new]
      167 LOADN                            R18 1
      168 LOADN                            R19 0
      169 LOADN                            R20 0
      170 GETTABLEKS                       R21 R2 K7 ["TextHeight"]
      172 CALL                             R17 4 1
      173 SETTABLEKS                       R17 R16 K23 ["Size"]
      175 SETTABLEKS                       R12 R16 K52 ["Text"]
      177 GETTABLEKS                       R17 R2 K7 ["TextHeight"]
      179 SETTABLEKS                       R17 R16 K55 ["TextSize"]
      181 GETIMPORT                        R17 K59 [Enum.TextXAlignment.Left]
      183 SETTABLEKS                       R17 R16 K56 ["TextXAlignment"]
      185 CALL                             R14 2 1
      186 SETTABLE                         R14 R7 R13
      187 FORGLOOP                         R8 2 [inext] ; [-40]
      189 GETUPVAL                         R8 1
      190 GETTABLEKS                       R8 R8 K13 ["createElement"]
      192 GETUPVAL                         R9 6
      193 DUPTABLE                         R10 K66 [{["Title"], ["Size"], ["MinSize"], ["Resizable"] = True, ["Enabled"] = True, ["Modal"] = True, ["OnClose"]}]
      194 SETTABLEKS                       R3 R10 K60 ["Title"]
      196 GETTABLEKS                       R11 R2 K67 ["ExpandedPreviewDefaultSize"]
      198 SETTABLEKS                       R11 R10 K23 ["Size"]
      200 GETTABLEKS                       R11 R2 K68 ["ExpandedPreviewMinSize"]
      202 SETTABLEKS                       R11 R10 K61 ["MinSize"]
      204 GETTABLEKS                       R11 R1 K65 ["OnClose"]
      206 SETTABLEKS                       R11 R10 K65 ["OnClose"]
      208 DUPTABLE                         R11 K70 [{"Background"}]
      209 GETUPVAL                         R12 1
      210 GETTABLEKS                       R12 R12 K13 ["createElement"]
      212 LOADK                            R13 K22 ["Frame"]
      213 DUPTABLE                         R14 K71 [{"Size", "BackgroundColor3"}]
      214 GETIMPORT                        R15 K41 [UDim2.fromScale]
      216 LOADN                            R16 1
      217 LOADN                            R17 1
      218 CALL                             R15 2 1
      219 SETTABLEKS                       R15 R14 K23 ["Size"]
      221 GETTABLEKS                       R15 R2 K30 ["PreviewBackgroundColor"]
      223 SETTABLEKS                       R15 R14 K24 ["BackgroundColor3"]
      225 DUPTABLE                         R15 K74 [{"UIPadding", "Container"}]
      226 GETUPVAL                         R16 1
      227 GETTABLEKS                       R16 R16 K13 ["createElement"]
      229 LOADK                            R17 K72 ["UIPadding"]
      230 DUPTABLE                         R18 K79 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      231 GETTABLEKS                       R19 R2 K80 ["ExpandedPreviewPadding"]
      233 SETTABLEKS                       R19 R18 K75 ["PaddingTop"]
      235 GETTABLEKS                       R19 R2 K80 ["ExpandedPreviewPadding"]
      237 SETTABLEKS                       R19 R18 K76 ["PaddingBottom"]
      239 GETTABLEKS                       R19 R2 K80 ["ExpandedPreviewPadding"]
      241 SETTABLEKS                       R19 R18 K77 ["PaddingLeft"]
      243 GETTABLEKS                       R19 R2 K80 ["ExpandedPreviewPadding"]
      245 SETTABLEKS                       R19 R18 K78 ["PaddingRight"]
      247 CALL                             R16 2 1
      248 SETTABLEKS                       R16 R15 K72 ["UIPadding"]
      250 GETUPVAL                         R16 1
      251 GETTABLEKS                       R16 R16 K13 ["createElement"]
      253 GETUPVAL                         R17 4
      254 NEWTABLE                         R18 0 0
      256 MOVE                             R19 R7
      257 CALL                             R16 3 1
      258 SETTABLEKS                       R16 R15 K73 ["Container"]
      260 CALL                             R12 3 1
      261 SETTABLEKS                       R12 R11 K69 ["Background"]
      263 CALL                             R8 3 -1
      264 RETURN                           R8 -1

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
       33 GETTABLEKS                       R6 R2 K12 ["UI"]
       35 GETTABLEKS                       R7 R6 K13 ["Container"]
       37 GETTABLEKS                       R8 R2 K14 ["Util"]
       39 GETTABLEKS                       R8 R8 K15 ["LayoutOrderIterator"]
       41 GETTABLEKS                       R9 R6 K16 ["Dialog"]
       43 GETTABLEKS                       R10 R6 K17 ["Image"]
       45 GETTABLEKS                       R11 R6 K18 ["TextLabel"]
       47 GETIMPORT                        R12 K4 [require]
       49 GETTABLEKS                       R13 R0 K19 ["Src"]
       51 GETTABLEKS                       R13 R13 K20 ["Components"]
       53 GETTABLEKS                       R13 R13 K21 ["LoadingImage"]
       55 CALL                             R12 1 1
       56 GETTABLEKS                       R13 R1 K22 ["PureComponent"]
       58 LOADK                            R15 K23 ["PreviewDialog"]
       59 NAMECALL                         R13 R13 K24 ["extend"]
       61 CALL                             R13 2 1
       62 DUPCLOSURE                       R14 K25 [PROTO_0]
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R1
       65 CAPTURE                          VAL R12
       66 CAPTURE                          VAL R10
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R11
       69 CAPTURE                          VAL R9
       70 SETTABLEKS                       R14 R13 K26 ["render"]
       72 MOVE                             R14 R4
       73 DUPTABLE                         R15 K27 [{"Stylizer"}]
       74 SETTABLEKS                       R5 R15 K11 ["Stylizer"]
       76 CALL                             R14 1 1
       77 MOVE                             R15 R13
       78 CALL                             R14 1 1
       79 MOVE                             R13 R14
       80 RETURN                           R13 1
