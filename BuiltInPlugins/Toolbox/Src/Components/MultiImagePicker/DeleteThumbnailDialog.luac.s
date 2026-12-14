PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["DeleteThumbnail"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnClose"]
        3 CALL                             R1 0 0
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["DeleteThumbnail"]
        8 CALL                             R1 0 0
        9 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Theme"]
        4 GETTABLEKS                       R3 R2 K2 ["DeleteThumbnailDialog"]
        6 GETTABLEKS                       R4 R1 K3 ["Localization"]
        8 GETUPVAL                         R7 0
        9 LOADK                            R8 K4 ["MultiImagePicker"]
       10 LOADK                            R9 K5 ["DeleteDialogHeader"]
       11 NAMECALL                         R5 R4 K6 ["getProjectText"]
       13 CALL                             R5 4 1
       14 GETUPVAL                         R8 0
       15 LOADK                            R9 K4 ["MultiImagePicker"]
       16 LOADK                            R10 K7 ["DeleteDialogBody"]
       17 NAMECALL                         R6 R4 K6 ["getProjectText"]
       19 CALL                             R6 4 1
       20 GETUPVAL                         R7 1
       21 JUMPIFNOT                        R7 ; [+63]
       22 GETTABLEKS                       R7 R1 K8 ["Enabled"]
       24 JUMPIF                           R7 ; [+2]
       25 LOADNIL                          R7
       26 RETURN                           R7 1
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K9 ["createElement"]
       30 GETUPVAL                         R8 3
       31 DUPTABLE                         R9 K21 [{["uri"], ["windowTitle"], ["title"] = , ["description"], ["confirmText"], ["cancelText"], ["width"], ["onConfirm"], ["onCancel"], ["onClose"]}]
       32 GETUPVAL                         R10 4
       33 GETTABLEKS                       R10 R10 K22 ["join"]
       35 GETTABLEKS                       R11 R1 K23 ["Plugin"]
       37 NAMECALL                         R11 R11 K24 ["get"]
       39 CALL                             R11 1 1
       40 NAMECALL                         R11 R11 K25 ["GetUri"]
       42 CALL                             R11 1 1
       43 DUPTABLE                         R12 K30 [{["Category"] = "Widget", ["ItemId"] = "Dialog/DeleteThumbnail"}]
       44 CALL                             R10 2 1
       45 SETTABLEKS                       R10 R9 K10 ["uri"]
       47 SETTABLEKS                       R5 R9 K11 ["windowTitle"]
       49 SETTABLEKS                       R6 R9 K14 ["description"]
       51 GETUPVAL                         R12 0
       52 LOADK                            R13 K4 ["MultiImagePicker"]
       53 LOADK                            R14 K31 ["ReplyYes"]
       54 NAMECALL                         R10 R4 K6 ["getProjectText"]
       56 CALL                             R10 4 1
       57 SETTABLEKS                       R10 R9 K15 ["confirmText"]
       59 GETUPVAL                         R12 0
       60 LOADK                            R13 K4 ["MultiImagePicker"]
       61 LOADK                            R14 K32 ["ReplyNo"]
       62 NAMECALL                         R10 R4 K6 ["getProjectText"]
       64 CALL                             R10 4 1
       65 SETTABLEKS                       R10 R9 K16 ["cancelText"]
       67 GETTABLEKS                       R10 R3 K33 ["MinContentWidth"]
       69 SETTABLEKS                       R10 R9 K17 ["width"]
       71 NEWCLOSURE                       R10 P0
       72 CAPTURE                          VAL R1
       73 SETTABLEKS                       R10 R9 K18 ["onConfirm"]
       75 GETTABLEKS                       R10 R1 K34 ["OnClose"]
       77 SETTABLEKS                       R10 R9 K19 ["onCancel"]
       79 GETTABLEKS                       R10 R1 K34 ["OnClose"]
       81 SETTABLEKS                       R10 R9 K20 ["onClose"]
       83 CALL                             R7 2 -1
       84 RETURN                           R7 -1
       85 GETUPVAL                         R7 5
       86 MOVE                             R9 R6
       87 GETTABLEKS                       R10 R2 K35 ["FontStyle"]
       89 GETTABLEKS                       R10 R10 K36 ["Normal"]
       91 GETTABLEKS                       R10 R10 K37 ["TextSize"]
       93 GETTABLEKS                       R11 R2 K35 ["FontStyle"]
       95 GETTABLEKS                       R11 R11 K36 ["Normal"]
       97 GETTABLEKS                       R11 R11 K38 ["Font"]
       99 GETIMPORT                        R12 K41 [Vector2.new]
      101 GETTABLEKS                       R13 R3 K33 ["MinContentWidth"]
      103 GETTABLEKS                       R14 R3 K42 ["MinContentHeight"]
      105 CALL                             R12 2 -1
      106 NAMECALL                         R7 R7 K43 ["GetTextSize"]
      108 CALL                             R7 -1 1
      109 GETUPVAL                         R8 2
      110 GETTABLEKS                       R8 R8 K9 ["createElement"]
      112 GETUPVAL                         R9 6
      113 DUPTABLE                         R10 K51 [{["Buttons"], ["ButtonHorizontalAlignment"], ["Enabled"], ["MinContentSize"], ["OnButtonPressed"], ["OnClose"], ["Style"] = "Alert", ["Title"]}]
      114 NEWTABLE                         R11 0 2
      116 DUPTABLE                         R12 K56 [{["Key"] = False, ["Text"], ["Style"] = "RoundLargeText"}]
      117 GETUPVAL                         R15 0
      118 LOADK                            R16 K4 ["MultiImagePicker"]
      119 LOADK                            R17 K32 ["ReplyNo"]
      120 NAMECALL                         R13 R4 K6 ["getProjectText"]
      122 CALL                             R13 4 1
      123 SETTABLEKS                       R13 R12 K54 ["Text"]
      125 DUPTABLE                         R13 K59 [{["Key"] = True, ["Text"], ["Style"] = "RoundLargeTextPrimary"}]
      126 GETUPVAL                         R16 0
      127 LOADK                            R17 K4 ["MultiImagePicker"]
      128 LOADK                            R18 K31 ["ReplyYes"]
      129 NAMECALL                         R14 R4 K6 ["getProjectText"]
      131 CALL                             R14 4 1
      132 SETTABLEKS                       R14 R13 K54 ["Text"]
      134 SETLIST                          R11 R12 2 [1]
      136 SETTABLEKS                       R11 R10 K44 ["Buttons"]
      138 GETIMPORT                        R11 K63 [Enum.HorizontalAlignment.Center]
      140 SETTABLEKS                       R11 R10 K45 ["ButtonHorizontalAlignment"]
      142 GETTABLEKS                       R11 R1 K8 ["Enabled"]
      144 SETTABLEKS                       R11 R10 K8 ["Enabled"]
      146 GETIMPORT                        R11 K41 [Vector2.new]
      148 GETTABLEKS                       R12 R3 K33 ["MinContentWidth"]
      150 GETTABLEKS                       R13 R7 K64 ["Y"]
      152 CALL                             R11 2 1
      153 SETTABLEKS                       R11 R10 K46 ["MinContentSize"]
      155 NEWCLOSURE                       R11 P1
      156 CAPTURE                          VAL R1
      157 SETTABLEKS                       R11 R10 K47 ["OnButtonPressed"]
      159 GETTABLEKS                       R11 R1 K34 ["OnClose"]
      161 SETTABLEKS                       R11 R10 K34 ["OnClose"]
      163 SETTABLEKS                       R5 R10 K50 ["Title"]
      165 DUPTABLE                         R11 K66 [{"TextLabel"}]
      166 GETUPVAL                         R12 2
      167 GETTABLEKS                       R12 R12 K9 ["createElement"]
      169 GETUPVAL                         R13 7
      170 DUPTABLE                         R14 K72 [{["LayoutOrder"] = 1, ["TextWrapped"] = True, ["Style"] = "Normal", ["Size"], ["AutomaticSize"], ["Text"]}]
      171 GETIMPORT                        R15 K75 [UDim2.fromScale]
      173 LOADN                            R16 1
      174 LOADN                            R17 1
      175 CALL                             R15 2 1
      176 SETTABLEKS                       R15 R14 K70 ["Size"]
      178 GETIMPORT                        R15 K76 [Enum.AutomaticSize.Y]
      180 SETTABLEKS                       R15 R14 K71 ["AutomaticSize"]
      182 SETTABLEKS                       R6 R14 K54 ["Text"]
      184 CALL                             R12 2 1
      185 SETTABLEKS                       R12 R11 K65 ["TextLabel"]
      187 CALL                             R8 3 -1
      188 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [game]
       11 LOADK                            R4 K7 ["TextService"]
       12 NAMECALL                         R2 R2 K8 ["GetService"]
       14 CALL                             R2 2 1
       15 GETIMPORT                        R3 K10 [require]
       17 GETTABLEKS                       R4 R1 K11 ["Framework"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K10 [require]
       22 GETTABLEKS                       R5 R1 K12 ["Roact"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K10 [require]
       27 GETTABLEKS                       R6 R1 K13 ["StudioFoundation"]
       29 CALL                             R5 1 1
       30 GETTABLEKS                       R6 R3 K14 ["ContextServices"]
       32 GETTABLEKS                       R7 R3 K15 ["UI"]
       34 GETTABLEKS                       R7 R7 K16 ["TextLabel"]
       36 GETTABLEKS                       R8 R3 K15 ["UI"]
       38 GETTABLEKS                       R8 R8 K17 ["StyledDialog"]
       40 GETTABLEKS                       R9 R3 K18 ["Resources"]
       42 GETTABLEKS                       R10 R5 K19 ["Components"]
       44 GETTABLEKS                       R10 R10 K20 ["ConfirmDialog"]
       46 GETTABLEKS                       R11 R5 K21 ["Util"]
       48 GETTABLEKS                       R11 R11 K22 ["StudioUri"]
       50 GETIMPORT                        R12 K10 [require]
       52 GETTABLEKS                       R13 R0 K23 ["Src"]
       54 GETTABLEKS                       R13 R13 K24 ["Flags"]
       56 GETTABLEKS                       R13 R13 K25 ["getFFlagToolboxMigrateStyledDialog"]
       58 CALL                             R12 1 1
       59 CALL                             R12 0 1
       60 GETTABLEKS                       R13 R9 K26 ["LOCALIZATION_PROJECT_NAME"]
       62 GETTABLEKS                       R14 R4 K27 ["Component"]
       64 LOADK                            R16 K28 ["DeleteThumbnailDialog"]
       65 NAMECALL                         R14 R14 K29 ["extend"]
       67 CALL                             R14 2 1
       68 DUPCLOSURE                       R15 K30 [PROTO_2]
       69 CAPTURE                          VAL R13
       70 CAPTURE                          VAL R12
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R10
       73 CAPTURE                          VAL R11
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R7
       77 SETTABLEKS                       R15 R14 K31 ["render"]
       79 GETTABLEKS                       R15 R6 K32 ["withContext"]
       81 DUPTABLE                         R16 K35 [{"Localization", "Plugin"}]
       82 GETTABLEKS                       R17 R6 K33 ["Localization"]
       84 SETTABLEKS                       R17 R16 K33 ["Localization"]
       86 GETTABLEKS                       R17 R6 K34 ["Plugin"]
       88 SETTABLEKS                       R17 R16 K34 ["Plugin"]
       90 CALL                             R15 1 1
       91 MOVE                             R16 R14
       92 CALL                             R15 1 1
       93 MOVE                             R14 R15
       94 RETURN                           R14 1
