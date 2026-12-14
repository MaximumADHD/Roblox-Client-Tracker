PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["submitResults"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["submitResults"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 1
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADK                            R4 K1 ["SurveyDialog"]
        6 NAMECALL                         R2 R2 K0 ["use"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 NAMECALL                         R3 R3 K0 ["use"]
       12 CALL                             R3 1 1
       13 NAMECALL                         R3 R3 K2 ["get"]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R5 R0 K3 ["survey"]
       18 JUMPIFNOTEQKS                    R5 K4 ["AvatarCreation"] ; [+3]
       20 LOADK                            R4 K5 ["PromptToAvatarSurvey"]
       21 JUMP                             ; [+1]
       22 LOADK                            R4 K6 ["Survey"]
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K7 ["useState"]
       26 DUPTABLE                         R6 K13 [{["rating"] = , ["message"] = "", ["problems"]}]
       27 NEWTABLE                         R7 0 0
       29 SETTABLEKS                       R7 R6 K12 ["problems"]
       31 CALL                             R5 1 2
       32 GETUPVAL                         R7 3
       33 GETTABLEKS                       R7 R7 K7 ["useState"]
       35 LOADN                            R8 100
       36 CALL                             R7 1 2
       37 GETUPVAL                         R9 3
       38 GETTABLEKS                       R9 R9 K7 ["useState"]
       40 LOADB                            R10 0
       41 CALL                             R9 1 2
       42 JUMPIFNOT                        R9 ; [+151]
       43 GETUPVAL                         R11 3
       44 GETTABLEKS                       R11 R11 K14 ["createElement"]
       46 GETUPVAL                         R12 4
       47 DUPTABLE                         R13 K16 [{"Text"}]
       48 LOADK                            R16 K1 ["SurveyDialog"]
       49 LOADK                            R17 K17 ["FinishAlert"]
       50 NAMECALL                         R14 R1 K18 ["getText"]
       52 CALL                             R14 3 1
       53 SETTABLEKS                       R14 R13 K15 ["Text"]
       55 CALL                             R11 2 1
       56 GETUPVAL                         R12 5
       57 CALL                             R12 0 1
       58 JUMPIFNOT                        R12 ; [+92]
       59 GETUPVAL                         R12 6
       60 GETTABLEKS                       R12 R12 K19 ["join"]
       62 NAMECALL                         R13 R3 K20 ["GetUri"]
       64 CALL                             R13 1 1
       65 DUPTABLE                         R14 K25 [{["Category"] = "Widget", ["ItemId"] = "Dialog/SurveyFinish"}]
       66 CALL                             R12 2 1
       67 GETUPVAL                         R13 3
       68 GETTABLEKS                       R13 R13 K14 ["createElement"]
       70 GETUPVAL                         R14 7
       71 DUPTABLE                         R15 K36 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"], ["primaryAction"], ["escapeAction"]}]
       72 SETTABLEKS                       R12 R15 K26 ["uri"]
       74 MOVE                             R18 R4
       75 LOADK                            R19 K37 ["Title"]
       76 NAMECALL                         R16 R1 K18 ["getText"]
       78 CALL                             R16 3 1
       79 SETTABLEKS                       R16 R15 K30 ["windowTitle"]
       81 GETTABLEKS                       R17 R2 K39 ["FinishDialogSize"]
       83 GETTABLEKS                       R17 R17 K40 ["X"]
       85 ADDK                             R16 R17 K38 [40]
       86 SETTABLEKS                       R16 R15 K33 ["width"]
       88 DUPTABLE                         R16 K43 [{"uri", "text", "onActivated"}]
       89 GETUPVAL                         R17 6
       90 GETTABLEKS                       R17 R17 K44 ["child"]
       92 MOVE                             R18 R12
       93 LOADK                            R19 K45 ["close"]
       94 CALL                             R17 2 1
       95 SETTABLEKS                       R17 R16 K26 ["uri"]
       97 LOADK                            R19 K1 ["SurveyDialog"]
       98 LOADK                            R20 K46 ["Close"]
       99 NAMECALL                         R17 R1 K18 ["getText"]
      101 CALL                             R17 3 1
      102 SETTABLEKS                       R17 R16 K41 ["text"]
      104 GETTABLEKS                       R17 R0 K45 ["close"]
      106 SETTABLEKS                       R17 R16 K42 ["onActivated"]
      108 SETTABLEKS                       R16 R15 K34 ["primaryAction"]
      110 DUPTABLE                         R16 K48 [{"uri", "onClose"}]
      111 GETUPVAL                         R17 6
      112 GETTABLEKS                       R17 R17 K44 ["child"]
      114 MOVE                             R18 R12
      115 LOADK                            R19 K49 ["Escape"]
      116 CALL                             R17 2 1
      117 SETTABLEKS                       R17 R16 K26 ["uri"]
      119 GETTABLEKS                       R17 R0 K45 ["close"]
      121 SETTABLEKS                       R17 R16 K47 ["onClose"]
      123 SETTABLEKS                       R16 R15 K35 ["escapeAction"]
      125 DUPTABLE                         R16 K51 [{"Contents"}]
      126 GETUPVAL                         R17 3
      127 GETTABLEKS                       R17 R17 K14 ["createElement"]
      129 LOADK                            R18 K52 ["Frame"]
      130 DUPTABLE                         R19 K56 [{["BackgroundTransparency"] = 1, ["Size"]}]
      131 GETIMPORT                        R20 K59 [UDim2.new]
      133 LOADN                            R21 1
      134 LOADN                            R22 0
      135 LOADN                            R23 0
      136 GETTABLEKS                       R24 R2 K39 ["FinishDialogSize"]
      138 GETTABLEKS                       R24 R24 K60 ["Y"]
      140 CALL                             R20 4 1
      141 SETTABLEKS                       R20 R19 K55 ["Size"]
      143 DUPTABLE                         R20 K62 [{"Label"}]
      144 SETTABLEKS                       R11 R20 K61 ["Label"]
      146 CALL                             R17 3 1
      147 SETTABLEKS                       R17 R16 K50 ["Contents"]
      149 CALL                             R13 3 -1
      150 RETURN                           R13 -1
      151 GETUPVAL                         R12 3
      152 GETTABLEKS                       R12 R12 K14 ["createElement"]
      154 GETUPVAL                         R13 8
      155 DUPTABLE                         R14 K71 [{["key"] = "Finish", ["Enabled"] = True, ["Modal"] = True, ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      156 MOVE                             R17 R4
      157 LOADK                            R18 K37 ["Title"]
      158 NAMECALL                         R15 R1 K18 ["getText"]
      160 CALL                             R15 3 1
      161 SETTABLEKS                       R15 R14 K37 ["Title"]
      163 GETTABLEKS                       R15 R2 K39 ["FinishDialogSize"]
      165 SETTABLEKS                       R15 R14 K67 ["MinContentSize"]
      167 NEWTABLE                         R15 0 1
      169 DUPTABLE                         R16 K73 [{["Key"] = "close", ["Text"]}]
      170 LOADK                            R19 K1 ["SurveyDialog"]
      171 LOADK                            R20 K46 ["Close"]
      172 NAMECALL                         R17 R1 K18 ["getText"]
      174 CALL                             R17 3 1
      175 SETTABLEKS                       R17 R16 K15 ["Text"]
      177 SETLIST                          R15 R16 1 [1]
      179 SETTABLEKS                       R15 R14 K68 ["Buttons"]
      181 GETTABLEKS                       R15 R0 K45 ["close"]
      183 SETTABLEKS                       R15 R14 K69 ["OnButtonPressed"]
      185 GETTABLEKS                       R15 R0 K45 ["close"]
      187 SETTABLEKS                       R15 R14 K70 ["OnClose"]
      189 DUPTABLE                         R15 K62 [{"Label"}]
      190 SETTABLEKS                       R11 R15 K61 ["Label"]
      192 CALL                             R12 3 -1
      193 RETURN                           R12 -1
      194 GETUPVAL                         R11 3
      195 GETTABLEKS                       R11 R11 K14 ["createElement"]
      197 GETUPVAL                         R12 9
      198 DUPTABLE                         R13 K77 [{"survey", "results", "setResults", "setHeight"}]
      199 GETTABLEKS                       R14 R0 K3 ["survey"]
      201 SETTABLEKS                       R14 R13 K3 ["survey"]
      203 SETTABLEKS                       R5 R13 K74 ["results"]
      205 SETTABLEKS                       R6 R13 K75 ["setResults"]
      207 SETTABLEKS                       R8 R13 K76 ["setHeight"]
      209 CALL                             R11 2 1
      210 GETUPVAL                         R12 5
      211 CALL                             R12 0 1
      212 JUMPIFNOT                        R12 ; [+97]
      213 GETUPVAL                         R12 6
      214 GETTABLEKS                       R12 R12 K19 ["join"]
      216 NAMECALL                         R13 R3 K20 ["GetUri"]
      218 CALL                             R13 1 1
      219 DUPTABLE                         R14 K79 [{["Category"] = "Widget", ["ItemId"] = "Dialog/Survey"}]
      220 CALL                             R12 2 1
      221 GETUPVAL                         R13 3
      222 GETTABLEKS                       R13 R13 K14 ["createElement"]
      224 GETUPVAL                         R14 7
      225 DUPTABLE                         R15 K36 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"], ["primaryAction"], ["escapeAction"]}]
      226 SETTABLEKS                       R12 R15 K26 ["uri"]
      228 MOVE                             R18 R4
      229 LOADK                            R19 K37 ["Title"]
      230 NAMECALL                         R16 R1 K18 ["getText"]
      232 CALL                             R16 3 1
      233 SETTABLEKS                       R16 R15 K30 ["windowTitle"]
      235 GETTABLEKS                       R17 R2 K80 ["Width"]
      237 ADDK                             R16 R17 K38 [40]
      238 SETTABLEKS                       R16 R15 K33 ["width"]
      240 DUPTABLE                         R16 K82 [{"uri", "text", "disabled", "onActivated"}]
      241 GETUPVAL                         R17 6
      242 GETTABLEKS                       R17 R17 K44 ["child"]
      244 MOVE                             R18 R12
      245 LOADK                            R19 K83 ["send"]
      246 CALL                             R17 2 1
      247 SETTABLEKS                       R17 R16 K26 ["uri"]
      249 LOADK                            R19 K1 ["SurveyDialog"]
      250 LOADK                            R20 K84 ["SendFeedback"]
      251 NAMECALL                         R17 R1 K18 ["getText"]
      253 CALL                             R17 3 1
      254 SETTABLEKS                       R17 R16 K41 ["text"]
      256 GETTABLEKS                       R18 R5 K8 ["rating"]
      258 JUMPIFEQKNIL                     R18 ; [+2]
      260 LOADB                            R17 0 +1
      261 LOADB                            R17 1
      262 SETTABLEKS                       R17 R16 K81 ["disabled"]
      264 NEWCLOSURE                       R17 P0
      265 CAPTURE                          VAL R0
      266 CAPTURE                          VAL R5
      267 CAPTURE                          VAL R10
      268 SETTABLEKS                       R17 R16 K42 ["onActivated"]
      270 SETTABLEKS                       R16 R15 K34 ["primaryAction"]
      272 DUPTABLE                         R16 K48 [{"uri", "onClose"}]
      273 GETUPVAL                         R17 6
      274 GETTABLEKS                       R17 R17 K44 ["child"]
      276 MOVE                             R18 R12
      277 LOADK                            R19 K49 ["Escape"]
      278 CALL                             R17 2 1
      279 SETTABLEKS                       R17 R16 K26 ["uri"]
      281 GETTABLEKS                       R17 R0 K45 ["close"]
      283 SETTABLEKS                       R17 R16 K47 ["onClose"]
      285 SETTABLEKS                       R16 R15 K35 ["escapeAction"]
      287 DUPTABLE                         R16 K51 [{"Contents"}]
      288 GETUPVAL                         R17 3
      289 GETTABLEKS                       R17 R17 K14 ["createElement"]
      291 LOADK                            R18 K52 ["Frame"]
      292 DUPTABLE                         R19 K56 [{["BackgroundTransparency"] = 1, ["Size"]}]
      293 GETIMPORT                        R20 K59 [UDim2.new]
      295 LOADN                            R21 1
      296 LOADN                            R22 0
      297 LOADN                            R23 0
      298 MOVE                             R24 R7
      299 CALL                             R20 4 1
      300 SETTABLEKS                       R20 R19 K55 ["Size"]
      302 DUPTABLE                         R20 K85 [{"Survey"}]
      303 SETTABLEKS                       R11 R20 K6 ["Survey"]
      305 CALL                             R17 3 1
      306 SETTABLEKS                       R17 R16 K50 ["Contents"]
      308 CALL                             R13 3 -1
      309 RETURN                           R13 -1
      310 GETUPVAL                         R12 3
      311 GETTABLEKS                       R12 R12 K14 ["createElement"]
      313 GETUPVAL                         R13 8
      314 DUPTABLE                         R14 K86 [{["key"] = "Survey", ["Enabled"] = True, ["Modal"] = True, ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      315 MOVE                             R17 R4
      316 LOADK                            R18 K37 ["Title"]
      317 NAMECALL                         R15 R1 K18 ["getText"]
      319 CALL                             R15 3 1
      320 SETTABLEKS                       R15 R14 K37 ["Title"]
      322 GETIMPORT                        R15 K88 [Vector2.new]
      324 GETTABLEKS                       R16 R2 K80 ["Width"]
      326 MOVE                             R17 R7
      327 CALL                             R15 2 1
      328 SETTABLEKS                       R15 R14 K67 ["MinContentSize"]
      330 NEWTABLE                         R15 0 1
      332 DUPTABLE                         R16 K92 [{["Key"] = "send", ["Text"], ["Style"] = "RoundPrimary", ["StyleModifier"]}]
      333 LOADK                            R19 K1 ["SurveyDialog"]
      334 LOADK                            R20 K84 ["SendFeedback"]
      335 NAMECALL                         R17 R1 K18 ["getText"]
      337 CALL                             R17 3 1
      338 SETTABLEKS                       R17 R16 K15 ["Text"]
      340 GETTABLEKS                       R18 R5 K8 ["rating"]
      342 JUMPIFNOTEQKNIL                  R18 ; [+5]
      344 GETUPVAL                         R17 10
      345 GETTABLEKS                       R17 R17 K93 ["Disabled"]
      347 JUMP                             ; [+1]
      348 LOADNIL                          R17
      349 SETTABLEKS                       R17 R16 K91 ["StyleModifier"]
      351 SETLIST                          R15 R16 1 [1]
      353 SETTABLEKS                       R15 R14 K68 ["Buttons"]
      355 NEWCLOSURE                       R15 P1
      356 CAPTURE                          VAL R0
      357 CAPTURE                          VAL R5
      358 CAPTURE                          VAL R10
      359 SETTABLEKS                       R15 R14 K69 ["OnButtonPressed"]
      361 GETTABLEKS                       R15 R0 K45 ["close"]
      363 SETTABLEKS                       R15 R14 K70 ["OnClose"]
      365 MOVE                             R15 R11
      366 CALL                             R12 3 -1
      367 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETIMPORT                        R5 K1 [script]
       32 GETTABLEKS                       R5 R5 K10 ["Survey"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Resources"]
       41 GETTABLEKS                       R6 R6 K13 ["Theme"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Types"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K11 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Flags"]
       57 GETTABLEKS                       R8 R8 K16 ["getFFlagAvatarCompatibilityPreviewerMigrateStyledDialog"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R1 K17 ["UI"]
       62 GETTABLEKS                       R9 R8 K18 ["StyledDialog"]
       64 GETTABLEKS                       R10 R8 K19 ["TextLabel"]
       66 GETTABLEKS                       R11 R3 K20 ["Components"]
       68 GETTABLEKS                       R11 R11 K21 ["Dialog"]
       70 GETTABLEKS                       R12 R3 K22 ["Util"]
       72 GETTABLEKS                       R12 R12 K23 ["StudioUri"]
       74 GETTABLEKS                       R13 R1 K24 ["ContextServices"]
       76 GETTABLEKS                       R13 R13 K25 ["Localization"]
       78 GETTABLEKS                       R14 R1 K24 ["ContextServices"]
       80 GETTABLEKS                       R14 R14 K26 ["Plugin"]
       82 GETTABLEKS                       R15 R1 K24 ["ContextServices"]
       84 GETTABLEKS                       R15 R15 K27 ["Stylizer"]
       86 GETTABLEKS                       R16 R1 K22 ["Util"]
       88 GETTABLEKS                       R16 R16 K28 ["StyleModifier"]
       90 DUPCLOSURE                       R17 K29 [PROTO_2]
       91 CAPTURE                          VAL R13
       92 CAPTURE                          VAL R15
       93 CAPTURE                          VAL R14
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R12
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R4
      101 CAPTURE                          VAL R16
      102 RETURN                           R17 1
