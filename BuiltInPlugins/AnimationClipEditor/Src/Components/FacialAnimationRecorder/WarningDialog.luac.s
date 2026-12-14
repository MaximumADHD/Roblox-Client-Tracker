PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["learnMoreUrl"]
        4 NAMECALL                         R0 R0 K1 ["OpenBrowserWindow"]
        6 CALL                             R0 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Title"]
        6 JUMPIF                           R3 ; [+5]
        7 LOADK                            R5 K3 ["Dialog"]
        8 LOADK                            R6 K4 ["DefaultTitle"]
        9 NAMECALL                         R3 R2 K5 ["getText"]
       11 CALL                             R3 3 1
       12 GETTABLEKS                       R4 R1 K6 ["Stylizer"]
       14 GETTABLEKS                       R5 R1 K7 ["learnMoreLabel"]
       16 JUMPIF                           R5 ; [+5]
       17 LOADK                            R7 K8 ["FaceCapture"]
       18 LOADK                            R8 K9 ["DefaultLearnMoreLabel"]
       19 NAMECALL                         R5 R2 K5 ["getText"]
       21 CALL                             R5 3 1
       22 GETTABLEKS                       R6 R1 K10 ["TitleText"]
       24 GETIMPORT                        R7 K14 [Enum.Font.SourceSansBold]
       26 GETUPVAL                         R8 0
       27 MOVE                             R9 R6
       28 LOADN                            R10 20
       29 MOVE                             R11 R7
       30 GETIMPORT                        R12 K17 [Vector2.new]
       32 LOADN                            R13 450
       33 LOADN                            R14 1000
       34 CALL                             R12 2 -1
       35 CALL                             R8 -1 1
       36 GETTABLEKS                       R9 R1 K18 ["BodyText"]
       38 GETIMPORT                        R10 K20 [Enum.Font.SourceSans]
       40 GETUPVAL                         R11 0
       41 MOVE                             R12 R9
       42 LOADN                            R13 20
       43 MOVE                             R14 R10
       44 GETIMPORT                        R15 K17 [Vector2.new]
       46 LOADN                            R16 450
       47 LOADN                            R17 1000
       48 CALL                             R15 2 -1
       49 CALL                             R11 -1 1
       50 GETTABLEKS                       R14 R8 K22 ["Y"]
       52 ADDK                             R13 R14 K21 [10]
       53 GETTABLEKS                       R14 R11 K22 ["Y"]
       55 ADD                              R12 R13 R14
       56 GETIMPORT                        R13 K17 [Vector2.new]
       58 LOADN                            R14 450
       59 MOVE                             R15 R12
       60 CALL                             R13 2 1
       61 DUPTABLE                         R14 K25 [{"Message", "Message2"}]
       62 GETUPVAL                         R15 1
       63 GETTABLEKS                       R15 R15 K26 ["createElement"]
       65 GETUPVAL                         R16 2
       66 DUPTABLE                         R17 K38 [{["AutomaticSize"], ["TextXAlignment"], ["Text"], ["Font"], ["TextSize"] = 20, ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
       67 GETIMPORT                        R18 K40 [Enum.AutomaticSize.XY]
       69 SETTABLEKS                       R18 R17 K27 ["AutomaticSize"]
       71 GETIMPORT                        R18 K42 [Enum.TextXAlignment.Left]
       73 SETTABLEKS                       R18 R17 K28 ["TextXAlignment"]
       75 SETTABLEKS                       R6 R17 K29 ["Text"]
       77 SETTABLEKS                       R7 R17 K12 ["Font"]
       79 GETTABLEKS                       R18 R4 K43 ["TextColor"]
       81 SETTABLEKS                       R18 R17 K32 ["TextColor3"]
       83 CALL                             R15 2 1
       84 SETTABLEKS                       R15 R14 K23 ["Message"]
       86 GETUPVAL                         R15 1
       87 GETTABLEKS                       R15 R15 K26 ["createElement"]
       89 GETUPVAL                         R16 2
       90 DUPTABLE                         R17 K45 [{["AutomaticSize"], ["TextXAlignment"], ["Text"], ["Font"], ["TextSize"] = 20, ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextWrapped"] = True, ["LayoutOrder"] = 2}]
       91 GETIMPORT                        R18 K40 [Enum.AutomaticSize.XY]
       93 SETTABLEKS                       R18 R17 K27 ["AutomaticSize"]
       95 GETIMPORT                        R18 K42 [Enum.TextXAlignment.Left]
       97 SETTABLEKS                       R18 R17 K28 ["TextXAlignment"]
       99 SETTABLEKS                       R9 R17 K29 ["Text"]
      101 SETTABLEKS                       R10 R17 K12 ["Font"]
      103 GETTABLEKS                       R18 R4 K43 ["TextColor"]
      105 SETTABLEKS                       R18 R17 K32 ["TextColor3"]
      107 CALL                             R15 2 1
      108 SETTABLEKS                       R15 R14 K24 ["Message2"]
      110 NEWCLOSURE                       R15 P0
      111 CAPTURE                          UPVAL U3
      112 CAPTURE                          VAL R1
      113 DUPTABLE                         R16 K47 [{["Font"], ["TextColor"], ["TextSize"] = 20, ["ShowUnderline"] = True}]
      114 GETIMPORT                        R17 K20 [Enum.Font.SourceSans]
      116 SETTABLEKS                       R17 R16 K12 ["Font"]
      118 GETUPVAL                         R17 4
      119 GETTABLEKS                       R17 R17 K48 ["Blue"]
      121 SETTABLEKS                       R17 R16 K43 ["TextColor"]
      123 GETUPVAL                         R17 5
      124 CALL                             R17 0 1
      125 JUMPIFNOT                        R17 ; [+104]
      126 GETTABLEKS                       R17 R1 K49 ["DialogUri"]
      128 JUMPIF                           R17 ; [+1]
      129 GETUPVAL                         R17 6
      130 GETUPVAL                         R18 7
      131 MOVE                             R19 R17
      132 GETTABLEKS                       R20 R1 K50 ["Buttons"]
      134 GETTABLEKS                       R21 R1 K51 ["OnButtonPressed"]
      136 CALL                             R18 3 1
      137 GETTABLEKS                       R19 R1 K52 ["learnMoreUrl"]
      139 JUMPIFNOT                        R19 ; [+16]
      140 GETUPVAL                         R19 1
      141 GETTABLEKS                       R19 R19 K26 ["createElement"]
      143 GETUPVAL                         R20 8
      144 DUPTABLE                         R21 K57 [{["LayoutOrder"] = 3, ["Text"], ["TextYAlignment"], ["OnClick"], ["Style"]}]
      145 SETTABLEKS                       R5 R21 K29 ["Text"]
      147 GETIMPORT                        R22 K59 [Enum.TextYAlignment.Bottom]
      149 SETTABLEKS                       R22 R21 K54 ["TextYAlignment"]
      151 SETTABLEKS                       R15 R21 K55 ["OnClick"]
      153 SETTABLEKS                       R16 R21 K56 ["Style"]
      155 CALL                             R19 2 1
      156 GETUPVAL                         R20 1
      157 GETTABLEKS                       R20 R20 K26 ["createElement"]
      159 GETUPVAL                         R21 9
      160 DUPTABLE                         R22 K75 [{["primaryAction"], ["secondaryAction"], ["tertiaryAction"], ["uri"], ["type"] = "Default", ["description"] = , ["image"] = , ["showIndeterminateProgressIndicator"] = , ["title"] = , ["windowTitle"], ["modal"] = True, ["width"], ["escapeAction"]}]
      161 GETTABLEKS                       R23 R18 K60 ["primaryAction"]
      163 SETTABLEKS                       R23 R22 K60 ["primaryAction"]
      165 GETTABLEKS                       R23 R18 K61 ["secondaryAction"]
      167 SETTABLEKS                       R23 R22 K61 ["secondaryAction"]
      169 GETTABLEKS                       R23 R18 K62 ["tertiaryAction"]
      171 SETTABLEKS                       R23 R22 K62 ["tertiaryAction"]
      173 SETTABLEKS                       R17 R22 K63 ["uri"]
      175 SETTABLEKS                       R3 R22 K71 ["windowTitle"]
      177 GETTABLEKS                       R24 R13 K77 ["X"]
      179 ADDK                             R23 R24 K76 [40]
      180 SETTABLEKS                       R23 R22 K73 ["width"]
      182 DUPTABLE                         R23 K79 [{"uri", "onClose"}]
      183 GETUPVAL                         R24 10
      184 GETTABLEKS                       R24 R24 K80 ["child"]
      186 MOVE                             R25 R17
      187 LOADK                            R26 K81 ["Escape"]
      188 CALL                             R24 2 1
      189 SETTABLEKS                       R24 R23 K63 ["uri"]
      191 GETTABLEKS                       R24 R1 K82 ["OnClose"]
      193 SETTABLEKS                       R24 R23 K78 ["onClose"]
      195 SETTABLEKS                       R23 R22 K74 ["escapeAction"]
      197 DUPTABLE                         R23 K84 [{"Content"}]
      198 GETUPVAL                         R24 1
      199 GETTABLEKS                       R24 R24 K26 ["createElement"]
      201 GETUPVAL                         R25 11
      202 DUPTABLE                         R26 K88 [{["Layout"], ["HorizontalAlignment"], ["AutomaticSize"], ["Spacing"] = 10}]
      203 GETIMPORT                        R27 K91 [Enum.FillDirection.Vertical]
      205 SETTABLEKS                       R27 R26 K85 ["Layout"]
      207 GETIMPORT                        R27 K92 [Enum.HorizontalAlignment.Left]
      209 SETTABLEKS                       R27 R26 K86 ["HorizontalAlignment"]
      211 GETIMPORT                        R27 K40 [Enum.AutomaticSize.XY]
      213 SETTABLEKS                       R27 R26 K27 ["AutomaticSize"]
      215 GETUPVAL                         R27 12
      216 GETTABLEKS                       R27 R27 K93 ["Dictionary"]
      218 GETTABLEKS                       R27 R27 K94 ["join"]
      220 MOVE                             R28 R14
      221 DUPTABLE                         R29 K96 [{"LinkText"}]
      222 SETTABLEKS                       R19 R29 K95 ["LinkText"]
      224 CALL                             R27 2 -1
      225 CALL                             R24 -1 1
      226 SETTABLEKS                       R24 R23 K83 ["Content"]
      228 CALL                             R20 3 -1
      229 RETURN                           R20 -1
      230 GETUPVAL                         R17 1
      231 GETTABLEKS                       R17 R17 K26 ["createElement"]
      233 GETUPVAL                         R18 13
      234 DUPTABLE                         R19 K101 [{["Title"], ["OnClose"], ["BorderPadding"] = 20, ["OnButtonPressed"], ["Buttons"], ["ButtonHorizontalAlignment"], ["MinContentSize"], ["Modal"] = True}]
      235 SETTABLEKS                       R3 R19 K2 ["Title"]
      237 GETTABLEKS                       R20 R1 K82 ["OnClose"]
      239 SETTABLEKS                       R20 R19 K82 ["OnClose"]
      241 GETTABLEKS                       R20 R1 K51 ["OnButtonPressed"]
      243 SETTABLEKS                       R20 R19 K51 ["OnButtonPressed"]
      245 GETTABLEKS                       R20 R1 K50 ["Buttons"]
      247 SETTABLEKS                       R20 R19 K50 ["Buttons"]
      249 GETIMPORT                        R20 K103 [Enum.HorizontalAlignment.Right]
      251 SETTABLEKS                       R20 R19 K98 ["ButtonHorizontalAlignment"]
      253 SETTABLEKS                       R13 R19 K99 ["MinContentSize"]
      255 DUPTABLE                         R20 K104 [{"Content", "LinkText"}]
      256 GETUPVAL                         R21 1
      257 GETTABLEKS                       R21 R21 K26 ["createElement"]
      259 GETUPVAL                         R22 11
      260 DUPTABLE                         R23 K88 [{["Layout"], ["HorizontalAlignment"], ["AutomaticSize"], ["Spacing"] = 10}]
      261 GETIMPORT                        R24 K91 [Enum.FillDirection.Vertical]
      263 SETTABLEKS                       R24 R23 K85 ["Layout"]
      265 GETIMPORT                        R24 K92 [Enum.HorizontalAlignment.Left]
      267 SETTABLEKS                       R24 R23 K86 ["HorizontalAlignment"]
      269 GETIMPORT                        R24 K40 [Enum.AutomaticSize.XY]
      271 SETTABLEKS                       R24 R23 K27 ["AutomaticSize"]
      273 MOVE                             R24 R14
      274 CALL                             R21 3 1
      275 SETTABLEKS                       R21 R20 K83 ["Content"]
      277 GETTABLEKS                       R21 R1 K52 ["learnMoreUrl"]
      279 JUMPIFNOT                        R21 ; [+23]
      280 GETUPVAL                         R21 1
      281 GETTABLEKS                       R21 R21 K26 ["createElement"]
      283 GETUPVAL                         R22 8
      284 DUPTABLE                         R23 K106 [{["LayoutOrder"] = 3, ["Text"], ["TextYAlignment"], ["OnClick"], ["Style"], ["Position"]}]
      285 SETTABLEKS                       R5 R23 K29 ["Text"]
      287 GETIMPORT                        R24 K59 [Enum.TextYAlignment.Bottom]
      289 SETTABLEKS                       R24 R23 K54 ["TextYAlignment"]
      291 SETTABLEKS                       R15 R23 K55 ["OnClick"]
      293 SETTABLEKS                       R16 R23 K56 ["Style"]
      295 GETIMPORT                        R24 K109 [UDim2.fromOffset]
      297 LOADN                            R25 0
      298 LOADN                            R26 157
      299 CALL                             R24 2 1
      300 SETTABLEKS                       R24 R23 K105 ["Position"]
      302 CALL                             R21 2 1
      303 SETTABLEKS                       R21 R20 K95 ["LinkText"]
      305 CALL                             R17 3 -1
      306 RETURN                           R17 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["Cryo"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["UI"]
       30 GETTABLEKS                       R5 R4 K11 ["LinkText"]
       32 GETTABLEKS                       R6 R3 K12 ["ContextServices"]
       34 GETTABLEKS                       R7 R6 K13 ["withContext"]
       36 GETIMPORT                        R8 K15 [game]
       38 LOADK                            R10 K16 ["BrowserService"]
       39 NAMECALL                         R8 R8 K17 ["GetService"]
       41 CALL                             R8 2 1
       42 GETIMPORT                        R9 K5 [require]
       44 GETTABLEKS                       R10 R0 K6 ["Packages"]
       46 GETTABLEKS                       R10 R10 K18 ["StudioFoundation"]
       48 CALL                             R9 1 1
       49 GETTABLEKS                       R10 R4 K19 ["Pane"]
       51 GETTABLEKS                       R11 R4 K20 ["TextLabel"]
       53 GETTABLEKS                       R12 R3 K21 ["Util"]
       55 GETTABLEKS                       R12 R12 K22 ["GetTextSize"]
       57 GETTABLEKS                       R13 R4 K23 ["StyledDialog"]
       59 GETTABLEKS                       R14 R9 K24 ["Components"]
       61 GETTABLEKS                       R14 R14 K25 ["Dialog"]
       63 GETTABLEKS                       R15 R9 K21 ["Util"]
       65 GETTABLEKS                       R15 R15 K26 ["StudioUri"]
       67 GETTABLEKS                       R16 R15 K27 ["fromWidget"]
       69 LOADK                            R17 K2 ["AnimationClipEditor"]
       70 LOADK                            R18 K28 ["WarningDialog"]
       71 CALL                             R16 2 1
       72 GETIMPORT                        R17 K5 [require]
       74 GETTABLEKS                       R18 R0 K29 ["Src"]
       76 GETTABLEKS                       R18 R18 K21 ["Util"]
       78 GETTABLEKS                       R18 R18 K30 ["getFoundationDialogActions"]
       80 CALL                             R17 1 1
       81 GETIMPORT                        R18 K5 [require]
       83 GETTABLEKS                       R19 R0 K29 ["Src"]
       85 GETTABLEKS                       R19 R19 K31 ["Flags"]
       87 GETTABLEKS                       R19 R19 K32 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
       89 CALL                             R18 1 1
       90 GETTABLEKS                       R19 R1 K33 ["PureComponent"]
       92 LOADK                            R21 K28 ["WarningDialog"]
       93 NAMECALL                         R19 R19 K34 ["extend"]
       95 CALL                             R19 2 1
       96 GETTABLEKS                       R20 R3 K21 ["Util"]
       98 GETTABLEKS                       R21 R20 K35 ["Typecheck"]
      100 GETTABLEKS                       R22 R21 K36 ["wrap"]
      102 MOVE                             R23 R19
      103 GETIMPORT                        R24 K1 [script]
      105 CALL                             R22 2 0
      106 GETTABLEKS                       R22 R3 K37 ["Style"]
      108 GETTABLEKS                       R22 R22 K38 ["Colors"]
      110 DUPCLOSURE                       R23 K39 [PROTO_0]
      111 SETTABLEKS                       R23 R19 K40 ["init"]
      113 DUPCLOSURE                       R23 K41 [PROTO_2]
      114 CAPTURE                          VAL R12
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R11
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R22
      119 CAPTURE                          VAL R18
      120 CAPTURE                          VAL R16
      121 CAPTURE                          VAL R17
      122 CAPTURE                          VAL R5
      123 CAPTURE                          VAL R14
      124 CAPTURE                          VAL R15
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R2
      127 CAPTURE                          VAL R13
      128 SETTABLEKS                       R23 R19 K42 ["render"]
      130 MOVE                             R23 R7
      131 DUPTABLE                         R24 K46 [{"Mouse", "Stylizer", "Localization"}]
      132 GETTABLEKS                       R25 R6 K43 ["Mouse"]
      134 SETTABLEKS                       R25 R24 K43 ["Mouse"]
      136 GETTABLEKS                       R25 R6 K44 ["Stylizer"]
      138 SETTABLEKS                       R25 R24 K44 ["Stylizer"]
      140 GETTABLEKS                       R25 R6 K45 ["Localization"]
      142 SETTABLEKS                       R25 R24 K45 ["Localization"]
      144 CALL                             R23 1 1
      145 MOVE                             R24 R19
      146 CALL                             R23 1 1
      147 MOVE                             R19 R23
      148 RETURN                           R19 1
