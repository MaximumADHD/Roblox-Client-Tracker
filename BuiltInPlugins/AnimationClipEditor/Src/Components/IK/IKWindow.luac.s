PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["ShowTree"]
        5 JUMPIFNOT                        R1 ; [+4]
        6 GETTABLEKS                       R1 R0 K2 ["SetShowTree"]
        8 LOADB                            R2 0
        9 CALL                             R1 1 0
       10 GETTABLEKS                       R1 R0 K3 ["IKEnabled"]
       12 JUMPIFNOT                        R1 ; [+4]
       13 GETTABLEKS                       R1 R0 K4 ["SetIKEnabled"]
       15 LOADB                            R2 0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"treeArray"}]
        2 SETTABLEKS                       R0 R3 K0 ["treeArray"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["props"]
        6 GETTABLEKS                       R3 R1 K2 ["treeArray"]
        8 GETTABLEKS                       R4 R2 K3 ["SelectedTrack"]
       10 GETTABLEKS                       R5 R2 K4 ["SetSelectedTracks"]
       12 LOADN                            R6 0
       13 GETIMPORT                        R7 K6 [ipairs]
       15 MOVE                             R8 R3
       16 CALL                             R7 1 3
       17 FORGPREP_INEXT                   R7
       18 JUMPIFNOT                        R4 ; [+5]
       19 GETTABLEN                        R12 R4 1
       20 JUMPIFNOTEQ                      R12 R11 ; [+3]
       22 MOVE                             R6 R10
       23 JUMP                             ; [+2]
       24 FORGLOOP                         R7 2 [inext] ; [-7]
       26 ADD                              R8 R6 R0
       27 LOADN                            R9 1
       28 LENGTH                           R10 R3
       29 FASTCALL                         MATH_CLAMP ; [+2]
       30 GETIMPORT                        R7 K9 [math.clamp]
       32 CALL                             R7 3 1
       33 NEWTABLE                         R8 0 1
       35 GETTABLE                         R9 R3 R7
       36 SETLIST                          R8 R9 1 [1]
       38 MOVE                             R9 R5
       39 NEWTABLE                         R10 0 1
       41 MOVE                             R11 R8
       42 SETLIST                          R10 R11 1 [1]
       44 CALL                             R9 1 0
       45 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R1 K0 ["UserInputType"]
        2 GETIMPORT                        R3 K3 [Enum.UserInputType.Keyboard]
        4 JUMPIFNOTEQ                      R2 R3 ; [+26]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K4 ["isUp"]
        9 GETTABLEKS                       R3 R1 K5 ["KeyCode"]
       11 CALL                             R2 1 1
       12 JUMPIFNOT                        R2 ; [+6]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K6 ["changeSelectedTrack"]
       16 LOADN                            R3 -1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K7 ["isDown"]
       22 GETTABLEKS                       R3 R1 K5 ["KeyCode"]
       24 CALL                             R2 1 1
       25 JUMPIFNOT                        R2 ; [+5]
       26 GETUPVAL                         R2 1
       27 GETTABLEKS                       R2 R2 K6 ["changeSelectedTrack"]
       29 LOADN                            R3 1
       30 CALL                             R2 1 0
       31 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K1 [{"treeArray"}]
        1 NEWTABLE                         R2 0 0
        3 SETTABLEKS                       R2 R1 K0 ["treeArray"]
        5 SETTABLEKS                       R1 R0 K2 ["state"]
        7 NEWCLOSURE                       R1 P0
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R1 R0 K3 ["hideTree"]
       11 NEWCLOSURE                       R1 P1
       12 CAPTURE                          VAL R0
       13 SETTABLEKS                       R1 R0 K4 ["onTreeUpdated"]
       15 NEWCLOSURE                       R1 P2
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R1 R0 K5 ["changeSelectedTrack"]
       19 NEWCLOSURE                       R1 P3
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R1 R0 K6 ["onInputBegan"]
       24 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["hideTree"]
        2 CALL                             R1 0 0
        3 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R2 K3 ["RootInstance"]
       10 GETTABLEKS                       R5 R2 K4 ["PinnedParts"]
       12 GETTABLEKS                       R6 R2 K5 ["IsR15"]
       14 GETTABLEKS                       R7 R2 K6 ["IKMode"]
       16 GETTABLEKS                       R8 R2 K7 ["IKEnabled"]
       18 GETTABLEKS                       R9 R2 K8 ["SelectedTrack"]
       20 GETTABLEKS                       R10 R2 K9 ["SetSelectedTracks"]
       22 GETTABLEKS                       R11 R2 K10 ["TogglePinnedPart"]
       24 GETTABLEKS                       R12 R2 K11 ["ToggleIKEnabled"]
       26 GETTABLEKS                       R13 R2 K12 ["SetIKMode"]
       28 JUMPIFNOT                        R6 ; [+2]
       29 LOADN                            R14 40
       30 JUMP                             ; [+1]
       31 LOADN                            R14 0
       32 JUMPIFNOT                        R6 ; [+2]
       33 LOADN                            R15 -96
       34 JUMP                             ; [+1]
       35 LOADN                            R15 -56
       36 GETUPVAL                         R16 0
       37 GETTABLEKS                       R16 R16 K13 ["createElement"]
       39 GETUPVAL                         R17 1
       40 DUPTABLE                         R18 K27 [{["Id"] = "ManageIK", ["Title"], ["Name"] = "ManageIK", ["ZIndexBehavior"], ["InitialDockState"], ["InitialEnabled"] = True, ["InitialEnabledShouldOverrideRestore"] = True, ["Size"], ["MinSize"], ["OnClose"], ["Enabled"] = True}]
       41 LOADK                            R21 K16 ["Title"]
       42 LOADK                            R22 K15 ["ManageIK"]
       43 NAMECALL                         R19 R1 K28 ["getText"]
       45 CALL                             R19 3 1
       46 SETTABLEKS                       R19 R18 K16 ["Title"]
       48 GETIMPORT                        R19 K31 [Enum.ZIndexBehavior.Global]
       50 SETTABLEKS                       R19 R18 K18 ["ZIndexBehavior"]
       52 GETIMPORT                        R19 K33 [Enum.InitialDockState.Left]
       54 SETTABLEKS                       R19 R18 K19 ["InitialDockState"]
       56 GETUPVAL                         R19 2
       57 SETTABLEKS                       R19 R18 K23 ["Size"]
       59 GETUPVAL                         R19 2
       60 SETTABLEKS                       R19 R18 K24 ["MinSize"]
       62 GETTABLEKS                       R19 R0 K34 ["hideTree"]
       64 SETTABLEKS                       R19 R18 K25 ["OnClose"]
       66 DUPTABLE                         R19 K36 [{"Container"}]
       67 GETUPVAL                         R20 0
       68 GETTABLEKS                       R20 R20 K13 ["createElement"]
       70 LOADK                            R21 K37 ["Frame"]
       71 NEWTABLE                         R22 4 0
       73 LOADN                            R23 0
       74 SETTABLEKS                       R23 R22 K38 ["BorderSizePixel"]
       76 GETTABLEKS                       R23 R3 K39 ["backgroundColor"]
       78 SETTABLEKS                       R23 R22 K40 ["BackgroundColor3"]
       80 GETIMPORT                        R23 K43 [UDim2.fromScale]
       82 LOADN                            R24 1
       83 LOADN                            R25 1
       84 CALL                             R23 2 1
       85 SETTABLEKS                       R23 R22 K23 ["Size"]
       87 GETUPVAL                         R23 0
       88 GETTABLEKS                       R23 R23 K44 ["Event"]
       90 GETTABLEKS                       R23 R23 K45 ["InputBegan"]
       92 GETTABLEKS                       R24 R0 K46 ["onInputBegan"]
       94 SETTABLE                         R24 R22 R23
       95 DUPTABLE                         R23 K51 [{"IKModeControls", "TreeView", "EnableIKPrompt", "BottomFrame"}]
       96 MOVE                             R24 R6
       97 JUMPIFNOT                        R24 ; [+12]
       98 MOVE                             R24 R8
       99 JUMPIFNOT                        R24 ; [+10]
      100 GETUPVAL                         R24 0
      101 GETTABLEKS                       R24 R24 K13 ["createElement"]
      103 GETUPVAL                         R25 3
      104 DUPTABLE                         R26 K54 [{["Height"] = 32, ["IKMode"], ["SetIKMode"]}]
      105 SETTABLEKS                       R7 R26 K6 ["IKMode"]
      107 SETTABLEKS                       R13 R26 K12 ["SetIKMode"]
      109 CALL                             R24 2 1
      110 SETTABLEKS                       R24 R23 K47 ["IKModeControls"]
      112 MOVE                             R24 R4
      113 JUMPIFNOT                        R24 ; [+50]
      114 MOVE                             R24 R8
      115 JUMPIFNOT                        R24 ; [+48]
      116 GETUPVAL                         R24 0
      117 GETTABLEKS                       R24 R24 K13 ["createElement"]
      119 GETUPVAL                         R25 4
      120 DUPTABLE                         R26 K59 [{"Size", "Position", "RootInstance", "PinnedParts", "TogglePinnedPart", "SelectedTrack", "SetSelectedTracks", "Chain", "IKMode", "TreeArray", "OnTreeUpdated"}]
      121 GETIMPORT                        R27 K61 [UDim2.new]
      123 LOADN                            R28 1
      124 LOADN                            R29 0
      125 LOADN                            R30 1
      126 MOVE                             R31 R15
      127 CALL                             R27 4 1
      128 SETTABLEKS                       R27 R26 K23 ["Size"]
      130 GETIMPORT                        R27 K63 [UDim2.fromOffset]
      132 LOADN                            R28 0
      133 MOVE                             R29 R14
      134 CALL                             R27 2 1
      135 SETTABLEKS                       R27 R26 K55 ["Position"]
      137 SETTABLEKS                       R4 R26 K3 ["RootInstance"]
      139 SETTABLEKS                       R5 R26 K4 ["PinnedParts"]
      141 SETTABLEKS                       R11 R26 K10 ["TogglePinnedPart"]
      143 SETTABLEKS                       R9 R26 K8 ["SelectedTrack"]
      145 SETTABLEKS                       R10 R26 K9 ["SetSelectedTracks"]
      147 GETTABLEKS                       R27 R2 K56 ["Chain"]
      149 SETTABLEKS                       R27 R26 K56 ["Chain"]
      151 SETTABLEKS                       R7 R26 K6 ["IKMode"]
      153 GETTABLEKS                       R27 R0 K64 ["state"]
      155 GETTABLEKS                       R27 R27 K65 ["treeArray"]
      157 SETTABLEKS                       R27 R26 K57 ["TreeArray"]
      159 GETTABLEKS                       R27 R0 K66 ["onTreeUpdated"]
      161 SETTABLEKS                       R27 R26 K58 ["OnTreeUpdated"]
      163 CALL                             R24 2 1
      164 SETTABLEKS                       R24 R23 K48 ["TreeView"]
      166 NOT                              R24 R8
      167 JUMPIFNOT                        R24 ; [+60]
      168 GETUPVAL                         R24 0
      169 GETTABLEKS                       R24 R24 K13 ["createElement"]
      171 LOADK                            R25 K67 ["TextLabel"]
      172 DUPTABLE                         R26 K78 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"], ["TextColor3"], ["TextWrapped"] = True, ["Font"], ["Text"]}]
      173 GETIMPORT                        R27 K80 [Vector2.new]
      175 LOADK                            R28 K81 [0.5]
      176 LOADK                            R29 K81 [0.5]
      177 CALL                             R27 2 1
      178 SETTABLEKS                       R27 R26 K68 ["AnchorPoint"]
      180 GETIMPORT                        R27 K43 [UDim2.fromScale]
      182 LOADK                            R28 K81 [0.5]
      183 LOADK                            R29 K81 [0.5]
      184 CALL                             R27 2 1
      185 SETTABLEKS                       R27 R26 K55 ["Position"]
      187 GETIMPORT                        R27 K61 [UDim2.new]
      189 LOADN                            R28 1
      190 LOADN                            R29 -8
      191 LOADN                            R30 1
      192 LOADN                            R31 -40
      193 CALL                             R27 4 1
      194 SETTABLEKS                       R27 R26 K23 ["Size"]
      196 GETIMPORT                        R27 K83 [Enum.TextXAlignment.Center]
      198 SETTABLEKS                       R27 R26 K71 ["TextXAlignment"]
      200 GETIMPORT                        R27 K84 [Enum.TextYAlignment.Center]
      202 SETTABLEKS                       R27 R26 K72 ["TextYAlignment"]
      204 GETTABLEKS                       R27 R3 K85 ["ikTheme"]
      206 GETTABLEKS                       R27 R27 K86 ["textSize"]
      208 SETTABLEKS                       R27 R26 K73 ["TextSize"]
      210 GETTABLEKS                       R27 R3 K85 ["ikTheme"]
      212 GETTABLEKS                       R27 R27 K87 ["textColor"]
      214 SETTABLEKS                       R27 R26 K74 ["TextColor3"]
      216 GETTABLEKS                       R27 R3 K88 ["font"]
      218 SETTABLEKS                       R27 R26 K76 ["Font"]
      220 LOADK                            R29 K89 ["IKMenu"]
      221 LOADK                            R30 K90 ["Prompt"]
      222 NAMECALL                         R27 R1 K28 ["getText"]
      224 CALL                             R27 3 1
      225 SETTABLEKS                       R27 R26 K77 ["Text"]
      227 CALL                             R24 2 1
      228 SETTABLEKS                       R24 R23 K49 ["EnableIKPrompt"]
      230 GETUPVAL                         R24 0
      231 GETTABLEKS                       R24 R24 K13 ["createElement"]
      233 LOADK                            R25 K37 ["Frame"]
      234 DUPTABLE                         R26 K92 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"]}]
      235 GETIMPORT                        R27 K61 [UDim2.new]
      237 LOADN                            R28 1
      238 LOADN                            R29 0
      239 LOADN                            R30 0
      240 LOADN                            R31 48
      241 CALL                             R27 4 1
      242 SETTABLEKS                       R27 R26 K23 ["Size"]
      244 GETIMPORT                        R27 K43 [UDim2.fromScale]
      246 LOADN                            R28 0
      247 LOADN                            R29 1
      248 CALL                             R27 2 1
      249 SETTABLEKS                       R27 R26 K55 ["Position"]
      251 GETIMPORT                        R27 K80 [Vector2.new]
      253 LOADN                            R28 0
      254 LOADN                            R29 1
      255 CALL                             R27 2 1
      256 SETTABLEKS                       R27 R26 K68 ["AnchorPoint"]
      258 GETTABLEKS                       R27 R3 K85 ["ikTheme"]
      260 GETTABLEKS                       R27 R27 K93 ["headerColor"]
      262 SETTABLEKS                       R27 R26 K40 ["BackgroundColor3"]
      264 GETTABLEKS                       R27 R3 K85 ["ikTheme"]
      266 GETTABLEKS                       R27 R27 K94 ["headerBorder"]
      268 SETTABLEKS                       R27 R26 K91 ["BorderColor3"]
      270 DUPTABLE                         R27 K96 [{"EnableIKButton"}]
      271 GETUPVAL                         R28 0
      272 GETTABLEKS                       R28 R28 K13 ["createElement"]
      274 GETUPVAL                         R29 5
      275 DUPTABLE                         R30 K99 [{["AnchorPoint"], ["Position"], ["IsRound"] = True, ["Size"], ["OnClick"]}]
      276 GETIMPORT                        R31 K80 [Vector2.new]
      278 LOADK                            R32 K81 [0.5]
      279 LOADN                            R33 1
      280 CALL                             R31 2 1
      281 SETTABLEKS                       R31 R30 K68 ["AnchorPoint"]
      283 GETIMPORT                        R31 K61 [UDim2.new]
      285 LOADK                            R32 K81 [0.5]
      286 LOADN                            R33 0
      287 LOADN                            R34 1
      288 LOADN                            R35 -8
      289 CALL                             R31 4 1
      290 SETTABLEKS                       R31 R30 K55 ["Position"]
      292 GETIMPORT                        R31 K61 [UDim2.new]
      294 LOADN                            R32 1
      295 LOADN                            R33 -8
      296 LOADN                            R34 0
      297 LOADN                            R35 32
      298 CALL                             R31 4 1
      299 SETTABLEKS                       R31 R30 K23 ["Size"]
      301 SETTABLEKS                       R12 R30 K98 ["OnClick"]
      303 DUPTABLE                         R31 K100 [{"TextLabel"}]
      304 GETUPVAL                         R32 0
      305 GETTABLEKS                       R32 R32 K13 ["createElement"]
      307 LOADK                            R33 K67 ["TextLabel"]
      308 DUPTABLE                         R34 K101 [{["BackgroundTransparency"] = 1, ["Size"], ["TextYAlignment"], ["TextSize"], ["Text"], ["Font"], ["TextColor3"]}]
      309 GETIMPORT                        R35 K43 [UDim2.fromScale]
      311 LOADN                            R36 1
      312 LOADN                            R37 1
      313 CALL                             R35 2 1
      314 SETTABLEKS                       R35 R34 K23 ["Size"]
      316 GETIMPORT                        R35 K84 [Enum.TextYAlignment.Center]
      318 SETTABLEKS                       R35 R34 K72 ["TextYAlignment"]
      320 GETTABLEKS                       R35 R3 K85 ["ikTheme"]
      322 GETTABLEKS                       R35 R35 K86 ["textSize"]
      324 SETTABLEKS                       R35 R34 K73 ["TextSize"]
      326 JUMPIFNOT                        R8 ; [+6]
      327 LOADK                            R37 K89 ["IKMenu"]
      328 LOADK                            R38 K102 ["DisableIK"]
      329 NAMECALL                         R35 R1 K28 ["getText"]
      331 CALL                             R35 3 1
      332 JUMPIF                           R35 ; [+5]
      333 LOADK                            R37 K89 ["IKMenu"]
      334 LOADK                            R38 K103 ["EnableIK"]
      335 NAMECALL                         R35 R1 K28 ["getText"]
      337 CALL                             R35 3 1
      338 SETTABLEKS                       R35 R34 K77 ["Text"]
      340 GETTABLEKS                       R35 R3 K88 ["font"]
      342 SETTABLEKS                       R35 R34 K76 ["Font"]
      344 GETTABLEKS                       R35 R3 K85 ["ikTheme"]
      346 GETTABLEKS                       R35 R35 K87 ["textColor"]
      348 SETTABLEKS                       R35 R34 K74 ["TextColor3"]
      350 CALL                             R32 2 1
      351 SETTABLEKS                       R32 R31 K67 ["TextLabel"]
      353 CALL                             R28 3 1
      354 SETTABLEKS                       R28 R27 K95 ["EnableIKButton"]
      356 CALL                             R24 3 1
      357 SETTABLEKS                       R24 R23 K50 ["BottomFrame"]
      359 CALL                             R20 3 1
      360 SETTABLEKS                       R20 R19 K35 ["Container"]
      362 CALL                             R16 3 -1
      363 RETURN                           R16 -1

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
       21 GETTABLEKS                       R3 R2 K9 ["UI"]
       23 GETTABLEKS                       R4 R3 K10 ["Button"]
       25 GETTABLEKS                       R5 R3 K11 ["DockWidget"]
       27 GETTABLEKS                       R6 R2 K12 ["ContextServices"]
       29 GETTABLEKS                       R7 R6 K13 ["withContext"]
       31 GETIMPORT                        R8 K5 [require]
       33 GETTABLEKS                       R9 R0 K14 ["Src"]
       35 GETTABLEKS                       R9 R9 K15 ["Util"]
       37 GETTABLEKS                       R9 R9 K16 ["Input"]
       39 CALL                             R8 1 1
       40 GETIMPORT                        R9 K5 [require]
       42 GETTABLEKS                       R10 R0 K14 ["Src"]
       44 GETTABLEKS                       R10 R10 K17 ["Components"]
       46 GETTABLEKS                       R10 R10 K18 ["IK"]
       48 GETTABLEKS                       R10 R10 K19 ["IKTreeView"]
       50 CALL                             R9 1 1
       51 GETIMPORT                        R10 K5 [require]
       53 GETTABLEKS                       R11 R0 K14 ["Src"]
       55 GETTABLEKS                       R11 R11 K17 ["Components"]
       57 GETTABLEKS                       R11 R11 K18 ["IK"]
       59 GETTABLEKS                       R11 R11 K20 ["IKModeButtons"]
       61 CALL                             R10 1 1
       62 GETTABLEKS                       R11 R1 K21 ["PureComponent"]
       64 LOADK                            R13 K22 ["IKWindow"]
       65 NAMECALL                         R11 R11 K23 ["extend"]
       67 CALL                             R11 2 1
       68 GETIMPORT                        R12 K26 [Vector2.new]
       70 LOADN                            R13 260
       71 LOADN                            R14 440
       72 CALL                             R12 2 1
       73 DUPCLOSURE                       R13 K27 [PROTO_4]
       74 CAPTURE                          VAL R8
       75 SETTABLEKS                       R13 R11 K28 ["init"]
       77 DUPCLOSURE                       R13 K29 [PROTO_5]
       78 SETTABLEKS                       R13 R11 K30 ["willUnmount"]
       80 DUPCLOSURE                       R13 K31 [PROTO_6]
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R12
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R9
       86 CAPTURE                          VAL R4
       87 SETTABLEKS                       R13 R11 K32 ["render"]
       89 MOVE                             R13 R7
       90 DUPTABLE                         R14 K36 [{"Stylizer", "Localization", "Plugin"}]
       91 GETTABLEKS                       R15 R6 K33 ["Stylizer"]
       93 SETTABLEKS                       R15 R14 K33 ["Stylizer"]
       95 GETTABLEKS                       R15 R6 K34 ["Localization"]
       97 SETTABLEKS                       R15 R14 K34 ["Localization"]
       99 GETTABLEKS                       R15 R6 K35 ["Plugin"]
      101 SETTABLEKS                       R15 R14 K35 ["Plugin"]
      103 CALL                             R13 1 1
      104 MOVE                             R14 R11
      105 CALL                             R13 1 1
      106 MOVE                             R11 R13
      107 RETURN                           R11 1
