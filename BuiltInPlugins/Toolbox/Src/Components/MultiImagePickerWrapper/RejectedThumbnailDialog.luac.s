PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R1 K1 ["Files"]
        4 JUMPIFEQKNIL                     R3 ; [+4]
        6 GETTABLEKS                       R2 R1 K1 ["Files"]
        8 JUMP                             ; [+2]
        9 NEWTABLE                         R2 0 0
       11 GETTABLEKS                       R3 R1 K2 ["Localization"]
       13 GETTABLEKS                       R4 R1 K3 ["Theme"]
       15 GETUPVAL                         R7 0
       16 LOADK                            R8 K4 ["MultiImagePicker"]
       17 LOADK                            R9 K5 ["RejectedDialogHeader"]
       18 NAMECALL                         R5 R3 K6 ["getProjectText"]
       20 CALL                             R5 4 1
       21 GETUPVAL                         R8 0
       22 LOADK                            R9 K4 ["MultiImagePicker"]
       23 LOADK                            R10 K7 ["RejectedDialogBody"]
       24 DUPTABLE                         R11 K9 [{"maxThumbnailSize"}]
       25 GETUPVAL                         R13 1
       26 DIVK                             R12 R13 K10 [1000000]
       27 SETTABLEKS                       R12 R11 K8 ["maxThumbnailSize"]
       29 NAMECALL                         R6 R3 K6 ["getProjectText"]
       31 CALL                             R6 5 1
       32 GETUPVAL                         R9 0
       33 LOADK                            R10 K4 ["MultiImagePicker"]
       34 LOADK                            R11 K11 ["ReplyOK"]
       35 NAMECALL                         R7 R3 K6 ["getProjectText"]
       37 CALL                             R7 4 1
       38 GETUPVAL                         R8 2
       39 JUMPIFNOT                        R8 ; [+63]
       40 GETTABLEKS                       R8 R1 K12 ["Enabled"]
       42 JUMPIF                           R8 ; [+2]
       43 LOADNIL                          R8
       44 RETURN                           R8 1
       45 GETUPVAL                         R8 3
       46 GETTABLEKS                       R8 R8 K13 ["createElement"]
       48 GETUPVAL                         R9 4
       49 DUPTABLE                         R10 K24 [{["uri"], ["windowTitle"], ["title"] = , ["description"], ["confirmText"], ["width"] = 460, ["onConfirm"], ["onClose"]}]
       50 GETUPVAL                         R11 5
       51 GETTABLEKS                       R11 R11 K25 ["join"]
       53 GETTABLEKS                       R12 R1 K26 ["Plugin"]
       55 NAMECALL                         R12 R12 K27 ["get"]
       57 CALL                             R12 1 1
       58 NAMECALL                         R12 R12 K28 ["GetUri"]
       60 CALL                             R12 1 1
       61 DUPTABLE                         R13 K33 [{["Category"] = "Widget", ["ItemId"] = "Dialog/RejectedThumbnail"}]
       62 CALL                             R11 2 1
       63 SETTABLEKS                       R11 R10 K14 ["uri"]
       65 SETTABLEKS                       R5 R10 K15 ["windowTitle"]
       67 SETTABLEKS                       R6 R10 K18 ["description"]
       69 SETTABLEKS                       R7 R10 K19 ["confirmText"]
       71 GETTABLEKS                       R11 R1 K34 ["OnClose"]
       73 SETTABLEKS                       R11 R10 K22 ["onConfirm"]
       75 GETTABLEKS                       R11 R1 K34 ["OnClose"]
       77 SETTABLEKS                       R11 R10 K23 ["onClose"]
       79 DUPTABLE                         R11 K36 [{"List"}]
       80 GETUPVAL                         R12 3
       81 GETTABLEKS                       R12 R12 K13 ["createElement"]
       83 GETUPVAL                         R13 6
       84 DUPTABLE                         R14 K40 [{"Items", "Size", "TextTruncate"}]
       85 SETTABLEKS                       R2 R14 K37 ["Items"]
       87 GETIMPORT                        R15 K43 [UDim2.fromScale]
       89 LOADN                            R16 1
       90 LOADN                            R17 0
       91 CALL                             R15 2 1
       92 SETTABLEKS                       R15 R14 K38 ["Size"]
       94 GETIMPORT                        R15 K46 [Enum.TextTruncate.AtEnd]
       96 SETTABLEKS                       R15 R14 K39 ["TextTruncate"]
       98 CALL                             R12 2 1
       99 SETTABLEKS                       R12 R11 K35 ["List"]
      101 CALL                             R8 3 -1
      102 RETURN                           R8 -1
      103 GETUPVAL                         R8 7
      104 GETTABLEKS                       R8 R8 K47 ["new"]
      106 CALL                             R8 0 1
      107 GETUPVAL                         R9 3
      108 GETTABLEKS                       R9 R9 K13 ["createElement"]
      110 GETUPVAL                         R10 8
      111 DUPTABLE                         R11 K55 [{["Buttons"], ["ButtonHorizontalAlignment"], ["Enabled"], ["MinContentSize"], ["OnButtonPressed"], ["OnClose"], ["Style"] = "Alert", ["Title"]}]
      112 NEWTABLE                         R12 0 1
      114 DUPTABLE                         R13 K59 [{["Key"] = "OK", ["Text"]}]
      115 SETTABLEKS                       R7 R13 K58 ["Text"]
      117 SETLIST                          R12 R13 1 [1]
      119 SETTABLEKS                       R12 R11 K48 ["Buttons"]
      121 GETIMPORT                        R12 K62 [Enum.HorizontalAlignment.Center]
      123 SETTABLEKS                       R12 R11 K49 ["ButtonHorizontalAlignment"]
      125 GETTABLEKS                       R12 R1 K12 ["Enabled"]
      127 SETTABLEKS                       R12 R11 K12 ["Enabled"]
      129 GETIMPORT                        R12 K64 [Vector2.new]
      131 LOADN                            R13 460
      132 LOADN                            R15 100
      133 LENGTH                           R17 R2
      134 GETTABLEKS                       R18 R4 K65 ["FontStyle"]
      136 GETTABLEKS                       R18 R18 K66 ["SemiBold"]
      138 GETTABLEKS                       R18 R18 K67 ["TextSize"]
      140 MUL                              R16 R17 R18
      141 ADD                              R14 R15 R16
      142 CALL                             R12 2 1
      143 SETTABLEKS                       R12 R11 K50 ["MinContentSize"]
      145 GETTABLEKS                       R12 R1 K34 ["OnClose"]
      147 SETTABLEKS                       R12 R11 K51 ["OnButtonPressed"]
      149 GETTABLEKS                       R12 R1 K34 ["OnClose"]
      151 SETTABLEKS                       R12 R11 K34 ["OnClose"]
      153 SETTABLEKS                       R5 R11 K54 ["Title"]
      155 DUPTABLE                         R12 K70 [{"Layout", "Header", "List"}]
      156 GETUPVAL                         R13 3
      157 GETTABLEKS                       R13 R13 K13 ["createElement"]
      159 LOADK                            R14 K71 ["UIListLayout"]
      160 DUPTABLE                         R15 K74 [{"SortOrder", "Padding"}]
      161 GETIMPORT                        R16 K76 [Enum.SortOrder.LayoutOrder]
      163 SETTABLEKS                       R16 R15 K72 ["SortOrder"]
      165 GETIMPORT                        R16 K78 [UDim.new]
      167 LOADN                            R17 0
      168 LOADN                            R18 16
      169 CALL                             R16 2 1
      170 SETTABLEKS                       R16 R15 K73 ["Padding"]
      172 CALL                             R13 2 1
      173 SETTABLEKS                       R13 R12 K68 ["Layout"]
      175 GETUPVAL                         R13 3
      176 GETTABLEKS                       R13 R13 K13 ["createElement"]
      178 GETUPVAL                         R14 9
      179 GETUPVAL                         R15 10
      180 GETTABLEKS                       R16 R4 K65 ["FontStyle"]
      182 GETTABLEKS                       R16 R16 K66 ["SemiBold"]
      184 DUPTABLE                         R17 K83 [{["AutomaticSize"], ["LayoutOrder"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True}]
      185 GETIMPORT                        R18 K85 [Enum.AutomaticSize.XY]
      187 SETTABLEKS                       R18 R17 K79 ["AutomaticSize"]
      189 NAMECALL                         R18 R8 K86 ["getNextOrder"]
      191 CALL                             R18 1 1
      192 SETTABLEKS                       R18 R17 K75 ["LayoutOrder"]
      194 SETTABLEKS                       R6 R17 K58 ["Text"]
      196 GETIMPORT                        R18 K88 [Enum.TextXAlignment.Left]
      198 SETTABLEKS                       R18 R17 K80 ["TextXAlignment"]
      200 CALL                             R15 2 -1
      201 CALL                             R13 -1 1
      202 SETTABLEKS                       R13 R12 K69 ["Header"]
      204 GETUPVAL                         R13 3
      205 GETTABLEKS                       R13 R13 K13 ["createElement"]
      207 GETUPVAL                         R14 6
      208 DUPTABLE                         R15 K89 [{"Items", "LayoutOrder", "TextTruncate"}]
      209 SETTABLEKS                       R2 R15 K37 ["Items"]
      211 NAMECALL                         R16 R8 K86 ["getNextOrder"]
      213 CALL                             R16 1 1
      214 SETTABLEKS                       R16 R15 K75 ["LayoutOrder"]
      216 GETIMPORT                        R16 K46 [Enum.TextTruncate.AtEnd]
      218 SETTABLEKS                       R16 R15 K39 ["TextTruncate"]
      220 CALL                             R13 2 1
      221 SETTABLEKS                       R13 R12 K35 ["List"]
      223 CALL                             R9 3 -1
      224 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["ContextServices"]
       26 GETTABLEKS                       R6 R2 K11 ["UI"]
       28 GETTABLEKS                       R7 R6 K12 ["TextLabel"]
       30 GETTABLEKS                       R8 R6 K13 ["BulletList"]
       32 GETTABLEKS                       R9 R6 K14 ["StyledDialog"]
       34 GETTABLEKS                       R10 R2 K15 ["Resources"]
       36 GETTABLEKS                       R11 R4 K16 ["Components"]
       38 GETTABLEKS                       R11 R11 K17 ["ConfirmDialog"]
       40 GETTABLEKS                       R12 R4 K18 ["Util"]
       42 GETTABLEKS                       R12 R12 K19 ["StudioUri"]
       44 GETTABLEKS                       R13 R2 K18 ["Util"]
       46 GETTABLEKS                       R13 R13 K20 ["LayoutOrderIterator"]
       48 GETIMPORT                        R14 K6 [require]
       50 GETTABLEKS                       R15 R0 K21 ["Src"]
       52 GETTABLEKS                       R15 R15 K18 ["Util"]
       54 GETTABLEKS                       R15 R15 K22 ["getFileMaxSizeBytesOrDefault"]
       56 CALL                             R14 1 1
       57 GETIMPORT                        R15 K6 [require]
       59 GETTABLEKS                       R16 R1 K23 ["Dash"]
       61 CALL                             R15 1 1
       62 GETTABLEKS                       R16 R15 K24 ["join"]
       64 GETIMPORT                        R17 K6 [require]
       66 GETTABLEKS                       R18 R0 K21 ["Src"]
       68 GETTABLEKS                       R18 R18 K25 ["Flags"]
       70 GETTABLEKS                       R18 R18 K26 ["getFFlagToolboxMigrateStyledDialog"]
       72 CALL                             R17 1 1
       73 CALL                             R17 0 1
       74 MOVE                             R18 R14
       75 CALL                             R18 0 1
       76 GETTABLEKS                       R19 R10 K27 ["LOCALIZATION_PROJECT_NAME"]
       78 GETTABLEKS                       R20 R3 K28 ["Component"]
       80 LOADK                            R22 K29 ["RejectedThumbnailDialog"]
       81 NAMECALL                         R20 R20 K30 ["extend"]
       83 CALL                             R20 2 1
       84 DUPCLOSURE                       R21 K31 [PROTO_0]
       85 CAPTURE                          VAL R19
       86 CAPTURE                          VAL R18
       87 CAPTURE                          VAL R17
       88 CAPTURE                          VAL R3
       89 CAPTURE                          VAL R11
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R13
       93 CAPTURE                          VAL R9
       94 CAPTURE                          VAL R7
       95 CAPTURE                          VAL R16
       96 SETTABLEKS                       R21 R20 K32 ["render"]
       98 GETTABLEKS                       R21 R5 K33 ["withContext"]
      100 DUPTABLE                         R22 K36 [{"Localization", "Plugin"}]
      101 GETTABLEKS                       R23 R5 K34 ["Localization"]
      103 SETTABLEKS                       R23 R22 K34 ["Localization"]
      105 GETTABLEKS                       R23 R5 K35 ["Plugin"]
      107 SETTABLEKS                       R23 R22 K35 ["Plugin"]
      109 CALL                             R21 1 1
      110 MOVE                             R22 R20
      111 CALL                             R21 1 1
      112 MOVE                             R20 R21
      113 RETURN                           R20 1
