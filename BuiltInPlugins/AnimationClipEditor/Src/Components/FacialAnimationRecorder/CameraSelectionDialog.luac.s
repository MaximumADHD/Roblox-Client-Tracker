PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnClose"]
        3 CALL                             R1 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          VAL R1
        4 SETTABLEKS                       R2 R0 K1 ["onMessageBoxButtonClicked"]
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R1
        2 GETUPVAL                         R3 1
        3 SETTABLEKS                       R2 R3 K0 ["CameraID"]
        5 GETUPVAL                         R3 2
        6 DUPTABLE                         R5 K2 [{"selectedGuid"}]
        7 SETTABLEKS                       R2 R5 K1 ["selectedGuid"]
        9 NAMECALL                         R3 R3 K3 ["setState"]
       11 CALL                             R3 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETUPVAL                         R5 0
        9 NAMECALL                         R5 R5 K4 ["GetCameraDevices"]
       11 CALL                             R5 1 1
       12 GETUPVAL                         R6 0
       13 GETTABLEKS                       R6 R6 K5 ["CameraID"]
       15 NEWTABLE                         R7 0 0
       17 NEWTABLE                         R8 0 0
       19 LOADNIL                          R9
       20 LOADN                            R10 1
       21 GETIMPORT                        R11 K7 [pairs]
       23 MOVE                             R12 R5
       24 CALL                             R11 1 3
       25 FORGPREP_NEXT                    R11
       26 FASTCALL2                        TABLE_INSERT R7 R15 ; [+5]
       28 MOVE                             R17 R7
       29 MOVE                             R18 R15
       30 GETIMPORT                        R16 K10 [table.insert]
       32 CALL                             R16 2 0
       33 FASTCALL2                        TABLE_INSERT R8 R14 ; [+5]
       35 MOVE                             R17 R8
       36 MOVE                             R18 R14
       37 GETIMPORT                        R16 K10 [table.insert]
       39 CALL                             R16 2 0
       40 JUMPIFNOTEQ                      R14 R6 ; [+2]
       42 MOVE                             R9 R10
       43 ADDK                             R10 R10 K11 [1]
       44 FORGLOOP                         R11 2 ; [-19]
       46 LOADK                            R13 K12 ["FaceCapture"]
       47 LOADK                            R14 K13 ["CameraSelectionTitle"]
       48 NAMECALL                         R11 R2 K14 ["getText"]
       50 CALL                             R11 3 1
       51 GETIMPORT                        R12 K18 [Enum.Font.SourceSansBold]
       53 GETUPVAL                         R13 1
       54 MOVE                             R14 R11
       55 LOADN                            R15 20
       56 MOVE                             R16 R12
       57 GETIMPORT                        R17 K21 [Vector2.new]
       59 LOADN                            R18 450
       60 LOADN                            R19 1000
       61 CALL                             R17 2 -1
       62 CALL                             R13 -1 1
       63 LOADK                            R16 K12 ["FaceCapture"]
       64 LOADK                            R17 K22 ["CameraSelectionBody"]
       65 NAMECALL                         R14 R2 K14 ["getText"]
       67 CALL                             R14 3 1
       68 GETIMPORT                        R15 K24 [Enum.Font.SourceSans]
       70 GETUPVAL                         R16 1
       71 MOVE                             R17 R14
       72 LOADN                            R18 20
       73 MOVE                             R19 R15
       74 GETIMPORT                        R20 K21 [Vector2.new]
       76 LOADN                            R21 450
       77 LOADN                            R22 1000
       78 CALL                             R20 2 -1
       79 CALL                             R16 -1 1
       80 MULK                             R18 R10 K25 [30]
       81 FASTCALL2K                       MATH_MAX R18 K26 ; [+4]
       83 LOADK                            R19 K26 [40]
       84 GETIMPORT                        R17 K29 [math.max]
       86 CALL                             R17 2 1
       87 GETTABLEKS                       R21 R13 K31 ["Y"]
       89 GETTABLEKS                       R22 R16 K31 ["Y"]
       91 ADD                              R20 R21 R22
       92 ADDK                             R19 R20 K30 [20]
       93 ADD                              R18 R19 R17
       94 GETIMPORT                        R19 K21 [Vector2.new]
       96 LOADN                            R20 450
       97 MOVE                             R21 R18
       98 CALL                             R19 2 1
       99 DUPTABLE                         R20 K40 [{["Title"], ["OnClose"], ["BorderPadding"] = 20, ["OnButtonPressed"], ["Buttons"], ["ButtonHorizontalAlignment"], ["MinContentSize"], ["Modal"] = True}]
      100 SETTABLEKS                       R11 R20 K32 ["Title"]
      102 SETTABLEKS                       R4 R20 K3 ["OnClose"]
      104 GETTABLEKS                       R21 R0 K41 ["onMessageBoxButtonClicked"]
      106 SETTABLEKS                       R21 R20 K34 ["OnButtonPressed"]
      108 NEWTABLE                         R21 0 1
      110 DUPTABLE                         R22 K47 [{["Text"], ["Key"] = "Confirm", ["Style"] = "RoundPrimary"}]
      111 GETTABLEKS                       R23 R1 K1 ["Localization"]
      113 LOADK                            R25 K48 ["Dialog"]
      114 LOADK                            R26 K44 ["Confirm"]
      115 NAMECALL                         R23 R23 K14 ["getText"]
      117 CALL                             R23 3 1
      118 SETTABLEKS                       R23 R22 K42 ["Text"]
      120 SETLIST                          R21 R22 1 [1]
      122 SETTABLEKS                       R21 R20 K35 ["Buttons"]
      124 GETIMPORT                        R21 K51 [Enum.HorizontalAlignment.Center]
      126 SETTABLEKS                       R21 R20 K36 ["ButtonHorizontalAlignment"]
      128 SETTABLEKS                       R19 R20 K37 ["MinContentSize"]
      130 DUPTABLE                         R21 K53 [{"Content"}]
      131 GETUPVAL                         R22 2
      132 GETTABLEKS                       R22 R22 K54 ["createElement"]
      134 GETUPVAL                         R23 3
      135 DUPTABLE                         R24 K59 [{["Layout"], ["HorizontalAlignment"], ["AutomaticSize"], ["Spacing"] = 10}]
      136 GETIMPORT                        R25 K62 [Enum.FillDirection.Vertical]
      138 SETTABLEKS                       R25 R24 K55 ["Layout"]
      140 GETIMPORT                        R25 K64 [Enum.HorizontalAlignment.Left]
      142 SETTABLEKS                       R25 R24 K49 ["HorizontalAlignment"]
      144 GETIMPORT                        R25 K66 [Enum.AutomaticSize.XY]
      146 SETTABLEKS                       R25 R24 K56 ["AutomaticSize"]
      148 DUPTABLE                         R25 K70 [{"TitleLabel", "BodyLabel", "SelectInputWrapper"}]
      149 GETUPVAL                         R26 2
      150 GETTABLEKS                       R26 R26 K54 ["createElement"]
      152 GETUPVAL                         R27 4
      153 DUPTABLE                         R28 K77 [{["AutomaticSize"], ["TextXAlignment"], ["Text"], ["Font"], ["TextSize"] = 20, ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
      154 GETIMPORT                        R29 K66 [Enum.AutomaticSize.XY]
      156 SETTABLEKS                       R29 R28 K56 ["AutomaticSize"]
      158 GETIMPORT                        R29 K78 [Enum.TextXAlignment.Left]
      160 SETTABLEKS                       R29 R28 K71 ["TextXAlignment"]
      162 SETTABLEKS                       R11 R28 K42 ["Text"]
      164 SETTABLEKS                       R12 R28 K16 ["Font"]
      166 GETTABLEKS                       R29 R3 K79 ["TextColor"]
      168 SETTABLEKS                       R29 R28 K73 ["TextColor3"]
      170 CALL                             R26 2 1
      171 SETTABLEKS                       R26 R25 K67 ["TitleLabel"]
      173 GETUPVAL                         R26 2
      174 GETTABLEKS                       R26 R26 K54 ["createElement"]
      176 GETUPVAL                         R27 4
      177 DUPTABLE                         R28 K81 [{["AutomaticSize"], ["TextXAlignment"], ["Text"], ["Font"], ["TextSize"] = 20, ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
      178 GETIMPORT                        R29 K66 [Enum.AutomaticSize.XY]
      180 SETTABLEKS                       R29 R28 K56 ["AutomaticSize"]
      182 GETIMPORT                        R29 K78 [Enum.TextXAlignment.Left]
      184 SETTABLEKS                       R29 R28 K71 ["TextXAlignment"]
      186 SETTABLEKS                       R14 R28 K42 ["Text"]
      188 SETTABLEKS                       R15 R28 K16 ["Font"]
      190 GETTABLEKS                       R29 R3 K79 ["TextColor"]
      192 SETTABLEKS                       R29 R28 K73 ["TextColor3"]
      194 CALL                             R26 2 1
      195 SETTABLEKS                       R26 R25 K68 ["BodyLabel"]
      197 GETUPVAL                         R26 2
      198 GETTABLEKS                       R26 R26 K54 ["createElement"]
      200 GETUPVAL                         R27 3
      201 DUPTABLE                         R28 K83 [{["AutomaticSize"], ["LayoutOrder"] = 4}]
      202 GETIMPORT                        R29 K66 [Enum.AutomaticSize.XY]
      204 SETTABLEKS                       R29 R28 K56 ["AutomaticSize"]
      206 DUPTABLE                         R29 K85 [{"CameraSelection"}]
      207 GETUPVAL                         R30 2
      208 GETTABLEKS                       R30 R30 K54 ["createElement"]
      210 GETUPVAL                         R31 5
      211 DUPTABLE                         R32 K92 [{["PlaceholderText"], ["Width"] = 450, ["SelectedIndex"], ["Items"], ["OnItemActivated"]}]
      212 LOADK                            R35 K12 ["FaceCapture"]
      213 LOADK                            R36 K93 ["CameraSelectionPlaceholder"]
      214 NAMECALL                         R33 R2 K14 ["getText"]
      216 CALL                             R33 3 1
      217 SETTABLEKS                       R33 R32 K86 ["PlaceholderText"]
      219 SETTABLEKS                       R9 R32 K89 ["SelectedIndex"]
      221 SETTABLEKS                       R7 R32 K90 ["Items"]
      223 NEWCLOSURE                       R33 P0
      224 CAPTURE                          VAL R8
      225 CAPTURE                          UPVAL U0
      226 CAPTURE                          VAL R0
      227 SETTABLEKS                       R33 R32 K91 ["OnItemActivated"]
      229 CALL                             R30 2 1
      230 SETTABLEKS                       R30 R29 K84 ["CameraSelection"]
      232 CALL                             R26 3 1
      233 SETTABLEKS                       R26 R25 K69 ["SelectInputWrapper"]
      235 CALL                             R22 3 1
      236 SETTABLEKS                       R22 R21 K52 ["Content"]
      238 GETUPVAL                         R22 6
      239 JUMPIFNOT                        R22 ; [+62]
      240 GETUPVAL                         R22 7
      241 GETTABLEKS                       R22 R22 K94 ["join"]
      243 GETTABLEKS                       R23 R1 K95 ["Plugin"]
      245 NAMECALL                         R23 R23 K96 ["get"]
      247 CALL                             R23 1 1
      248 NAMECALL                         R23 R23 K97 ["GetUri"]
      250 CALL                             R23 1 1
      251 DUPTABLE                         R24 K102 [{["Category"] = "Widget", ["ItemId"] = "Dialog/FaceCaptureCameraSelection"}]
      252 CALL                             R22 2 1
      253 GETUPVAL                         R23 8
      254 MOVE                             R24 R22
      255 GETTABLEKS                       R25 R20 K35 ["Buttons"]
      257 GETTABLEKS                       R26 R0 K41 ["onMessageBoxButtonClicked"]
      259 CALL                             R23 3 1
      260 GETUPVAL                         R24 2
      261 GETTABLEKS                       R24 R24 K54 ["createElement"]
      263 GETUPVAL                         R25 9
      264 DUPTABLE                         R26 K118 [{["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["uri"], ["type"] = "Default", ["description"] = , ["image"] = , ["showIndeterminateProgressIndicator"] = , ["title"] = , ["windowTitle"], ["modal"] = True, ["width"], ["escapeAction"]}]
      265 GETTABLEKS                       R27 R23 K103 ["primaryAction"]
      267 SETTABLEKS                       R27 R26 K103 ["primaryAction"]
      269 GETTABLEKS                       R27 R23 K104 ["secondaryAction"]
      271 SETTABLEKS                       R27 R26 K104 ["secondaryAction"]
      273 GETTABLEKS                       R27 R23 K105 ["tertiaryAction"]
      275 SETTABLEKS                       R27 R26 K105 ["tertiaryAction"]
      277 SETTABLEKS                       R22 R26 K106 ["uri"]
      279 SETTABLEKS                       R11 R26 K114 ["windowTitle"]
      281 GETTABLEKS                       R28 R19 K119 ["X"]
      283 ADDK                             R27 R28 K26 [40]
      284 SETTABLEKS                       R27 R26 K116 ["width"]
      286 DUPTABLE                         R27 K121 [{"uri", "onClose"}]
      287 GETUPVAL                         R28 7
      288 GETTABLEKS                       R28 R28 K122 ["child"]
      290 MOVE                             R29 R22
      291 LOADK                            R30 K123 ["Escape"]
      292 CALL                             R28 2 1
      293 SETTABLEKS                       R28 R27 K106 ["uri"]
      295 SETTABLEKS                       R4 R27 K120 ["onClose"]
      297 SETTABLEKS                       R27 R26 K117 ["escapeAction"]
      299 MOVE                             R27 R21
      300 CALL                             R24 3 -1
      301 RETURN                           R24 -1
      302 GETUPVAL                         R22 2
      303 GETTABLEKS                       R22 R22 K54 ["createElement"]
      305 GETUPVAL                         R23 10
      306 MOVE                             R24 R20
      307 MOVE                             R25 R21
      308 CALL                             R22 3 -1
      309 RETURN                           R22 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["withContext"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["Components"]
       34 GETTABLEKS                       R6 R6 K13 ["Dialog"]
       36 GETTABLEKS                       R7 R5 K14 ["Util"]
       38 GETTABLEKS                       R7 R7 K15 ["StudioUri"]
       40 GETIMPORT                        R8 K5 [require]
       42 GETTABLEKS                       R9 R0 K16 ["Src"]
       44 GETTABLEKS                       R9 R9 K14 ["Util"]
       46 GETTABLEKS                       R9 R9 K17 ["getFoundationDialogActions"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K5 [require]
       51 GETTABLEKS                       R10 R0 K16 ["Src"]
       53 GETTABLEKS                       R10 R10 K18 ["Flags"]
       55 GETTABLEKS                       R10 R10 K19 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
       57 CALL                             R9 1 1
       58 CALL                             R9 0 1
       59 GETTABLEKS                       R10 R2 K20 ["UI"]
       61 GETTABLEKS                       R11 R10 K21 ["SelectInput"]
       63 GETTABLEKS                       R12 R10 K22 ["Pane"]
       65 GETTABLEKS                       R13 R10 K23 ["TextLabel"]
       67 GETTABLEKS                       R14 R2 K14 ["Util"]
       69 GETTABLEKS                       R14 R14 K24 ["GetTextSize"]
       71 GETTABLEKS                       R15 R10 K25 ["StyledDialog"]
       73 GETIMPORT                        R16 K27 [game]
       75 LOADK                            R18 K28 ["VideoCaptureService"]
       76 NAMECALL                         R16 R16 K29 ["GetService"]
       78 CALL                             R16 2 1
       79 GETTABLEKS                       R17 R1 K30 ["PureComponent"]
       81 LOADK                            R19 K31 ["CameraSelectionDialog"]
       82 NAMECALL                         R17 R17 K32 ["extend"]
       84 CALL                             R17 2 1
       85 GETTABLEKS                       R18 R2 K14 ["Util"]
       87 GETTABLEKS                       R19 R18 K33 ["Typecheck"]
       89 GETTABLEKS                       R20 R19 K34 ["wrap"]
       91 MOVE                             R21 R17
       92 GETIMPORT                        R22 K1 [script]
       94 CALL                             R20 2 0
       95 DUPCLOSURE                       R20 K35 [PROTO_1]
       96 SETTABLEKS                       R20 R17 K36 ["init"]
       98 DUPCLOSURE                       R20 K37 [PROTO_3]
       99 CAPTURE                          VAL R16
      100 CAPTURE                          VAL R14
      101 CAPTURE                          VAL R1
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R9
      106 CAPTURE                          VAL R7
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R6
      109 CAPTURE                          VAL R15
      110 SETTABLEKS                       R20 R17 K38 ["render"]
      112 MOVE                             R20 R4
      113 DUPTABLE                         R21 K42 [{"Stylizer", "Localization", "Plugin"}]
      114 GETTABLEKS                       R22 R3 K39 ["Stylizer"]
      116 SETTABLEKS                       R22 R21 K39 ["Stylizer"]
      118 GETTABLEKS                       R22 R3 K40 ["Localization"]
      120 SETTABLEKS                       R22 R21 K40 ["Localization"]
      122 GETTABLEKS                       R22 R3 K41 ["Plugin"]
      124 SETTABLEKS                       R22 R21 K41 ["Plugin"]
      126 CALL                             R20 1 1
      127 MOVE                             R21 R17
      128 CALL                             R20 1 1
      129 MOVE                             R17 R20
      130 RETURN                           R17 1
