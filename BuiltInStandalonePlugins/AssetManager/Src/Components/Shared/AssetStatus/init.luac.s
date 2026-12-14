PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 2
        6 GETUPVAL                         R4 2
        7 CALL                             R4 0 1
        8 GETUPVAL                         R5 3
        9 GETTABLEKS                       R5 R5 K1 ["Hooks"]
       11 GETTABLEKS                       R5 R5 K2 ["useTokens"]
       13 CALL                             R5 0 1
       14 LOADNIL                          R6
       15 NEWTABLE                         R7 0 0
       17 GETUPVAL                         R8 4
       18 CALL                             R8 0 1
       19 JUMPIFNOT                        R8 ; [+58]
       20 GETTABLEKS                       R8 R0 K3 ["IsModerated"]
       22 JUMPIFNOT                        R8 ; [+30]
       23 DUPTABLE                         R8 K7 [{"name", "style", "variant"}]
       24 GETUPVAL                         R9 3
       25 GETTABLEKS                       R9 R9 K8 ["Enums"]
       27 GETTABLEKS                       R9 R9 K9 ["IconName"]
       29 GETTABLEKS                       R9 R9 K10 ["TriangleExclamation"]
       31 SETTABLEKS                       R9 R8 K4 ["name"]
       33 GETTABLEKS                       R9 R5 K11 ["Color"]
       35 GETTABLEKS                       R9 R9 K12 ["System"]
       37 GETTABLEKS                       R9 R9 K13 ["Warning"]
       39 SETTABLEKS                       R9 R8 K5 ["style"]
       41 GETUPVAL                         R9 3
       42 GETTABLEKS                       R9 R9 K8 ["Enums"]
       44 GETTABLEKS                       R9 R9 K14 ["IconVariant"]
       46 GETTABLEKS                       R9 R9 K15 ["Filled"]
       48 SETTABLEKS                       R9 R8 K6 ["variant"]
       50 MOVE                             R7 R8
       51 LOADK                            R6 K16 ["Violation"]
       52 JUMP                             ; [+26]
       53 GETTABLEKS                       R8 R0 K17 ["IsDraft"]
       55 JUMPIFNOT                        R8 ; [+23]
       56 DUPTABLE                         R8 K18 [{"name", "variant"}]
       57 GETUPVAL                         R9 3
       58 GETTABLEKS                       R9 R9 K8 ["Enums"]
       60 GETTABLEKS                       R9 R9 K9 ["IconName"]
       62 GETTABLEKS                       R9 R9 K19 ["Pencil"]
       64 SETTABLEKS                       R9 R8 K4 ["name"]
       66 GETUPVAL                         R9 3
       67 GETTABLEKS                       R9 R9 K8 ["Enums"]
       69 GETTABLEKS                       R9 R9 K14 ["IconVariant"]
       71 GETTABLEKS                       R9 R9 K15 ["Filled"]
       73 SETTABLEKS                       R9 R8 K6 ["variant"]
       75 MOVE                             R7 R8
       76 LOADK                            R6 K20 ["Draft"]
       77 JUMP                             ; [+1]
       78 LOADK                            R6 K16 ["Violation"]
       79 GETUPVAL                         R8 5
       80 GETTABLEKS                       R8 R8 K21 ["useState"]
       82 LOADB                            R9 0
       83 CALL                             R8 1 2
       84 GETUPVAL                         R10 5
       85 GETTABLEKS                       R10 R10 K22 ["useRef"]
       87 LOADNIL                          R11
       88 CALL                             R10 1 1
       89 GETUPVAL                         R12 6
       90 GETTABLEKS                       R12 R12 K23 ["GridCellIconPadding"]
       92 GETTABLEKS                       R13 R5 K24 ["Padding"]
       94 GETTABLEKS                       R13 R13 K25 ["XSmall"]
       96 SUB                              R11 R12 R13
       97 GETTABLEKS                       R13 R0 K26 ["IsGrid"]
       99 JUMPIFNOT                        R13 ; [+8]
      100 GETUPVAL                         R12 3
      101 GETTABLEKS                       R12 R12 K8 ["Enums"]
      103 GETTABLEKS                       R12 R12 K27 ["IconSize"]
      105 GETTABLEKS                       R12 R12 K28 ["Small"]
      107 JUMP                             ; [+7]
      108 GETUPVAL                         R12 3
      109 GETTABLEKS                       R12 R12 K8 ["Enums"]
      111 GETTABLEKS                       R12 R12 K27 ["IconSize"]
      113 GETTABLEKS                       R12 R12 K25 ["XSmall"]
      115 GETUPVAL                         R14 4
      116 CALL                             R14 0 1
      117 JUMPIFNOT                        R14 ; [+16]
      118 GETUPVAL                         R13 5
      119 GETTABLEKS                       R13 R13 K29 ["createElement"]
      121 GETUPVAL                         R14 3
      122 GETTABLEKS                       R14 R14 K30 ["Icon"]
      124 GETUPVAL                         R15 7
      125 GETTABLEKS                       R15 R15 K31 ["join"]
      127 DUPTABLE                         R16 K35 [{["size"], ["testId"] = "asset-status-icon"}]
      128 SETTABLEKS                       R12 R16 K32 ["size"]
      130 MOVE                             R17 R7
      131 CALL                             R15 2 -1
      132 CALL                             R13 -1 1
      133 JUMP                             ; [+43]
      134 GETUPVAL                         R13 5
      135 GETTABLEKS                       R13 R13 K29 ["createElement"]
      137 GETUPVAL                         R14 3
      138 GETTABLEKS                       R14 R14 K30 ["Icon"]
      140 DUPTABLE                         R15 K36 [{["name"], ["size"], ["style"], ["variant"], ["testId"] = "asset-status-icon"}]
      141 GETUPVAL                         R16 3
      142 GETTABLEKS                       R16 R16 K8 ["Enums"]
      144 GETTABLEKS                       R16 R16 K9 ["IconName"]
      146 GETTABLEKS                       R16 R16 K10 ["TriangleExclamation"]
      148 SETTABLEKS                       R16 R15 K4 ["name"]
      150 GETUPVAL                         R16 3
      151 GETTABLEKS                       R16 R16 K8 ["Enums"]
      153 GETTABLEKS                       R16 R16 K27 ["IconSize"]
      155 GETTABLEKS                       R16 R16 K28 ["Small"]
      157 SETTABLEKS                       R16 R15 K32 ["size"]
      159 GETTABLEKS                       R16 R5 K11 ["Color"]
      161 GETTABLEKS                       R16 R16 K12 ["System"]
      163 GETTABLEKS                       R16 R16 K13 ["Warning"]
      165 SETTABLEKS                       R16 R15 K5 ["style"]
      167 GETUPVAL                         R16 3
      168 GETTABLEKS                       R16 R16 K8 ["Enums"]
      170 GETTABLEKS                       R16 R16 K14 ["IconVariant"]
      172 GETTABLEKS                       R16 R16 K15 ["Filled"]
      174 SETTABLEKS                       R16 R15 K6 ["variant"]
      176 CALL                             R13 2 1
      177 GETUPVAL                         R14 5
      178 GETTABLEKS                       R14 R14 K29 ["createElement"]
      180 GETUPVAL                         R15 3
      181 GETTABLEKS                       R15 R15 K37 ["Popover"]
      183 GETTABLEKS                       R15 R15 K38 ["Root"]
      185 DUPTABLE                         R16 K40 [{"isOpen"}]
      186 SETTABLEKS                       R8 R16 K39 ["isOpen"]
      188 DUPTABLE                         R17 K43 [{"Anchor", "Content"}]
      189 GETUPVAL                         R18 5
      190 GETTABLEKS                       R18 R18 K29 ["createElement"]
      192 GETUPVAL                         R19 3
      193 GETTABLEKS                       R19 R19 K37 ["Popover"]
      195 GETTABLEKS                       R19 R19 K41 ["Anchor"]
      197 GETUPVAL                         R20 7
      198 GETTABLEKS                       R20 R20 K31 ["join"]
      200 DUPTABLE                         R21 K45 [{"LayoutOrder"}]
      201 GETTABLEKS                       R22 R0 K44 ["LayoutOrder"]
      203 SETTABLEKS                       R22 R21 K44 ["LayoutOrder"]
      205 GETTABLEKS                       R23 R0 K26 ["IsGrid"]
      207 JUMPIFNOT                        R23 ; [+18]
      208 DUPTABLE                         R22 K50 [{["ZIndex"] = 4, ["AnchorPoint"], ["Position"]}]
      209 GETIMPORT                        R23 K53 [Vector2.new]
      211 LOADN                            R24 0
      212 LOADN                            R25 1
      213 CALL                             R23 2 1
      214 SETTABLEKS                       R23 R22 K48 ["AnchorPoint"]
      216 GETIMPORT                        R23 K55 [UDim2.new]
      218 LOADN                            R24 0
      219 MOVE                             R25 R11
      220 LOADN                            R26 1
      221 MINUS                            R27 R11
      222 CALL                             R23 4 1
      223 SETTABLEKS                       R23 R22 K49 ["Position"]
      225 JUMP                             ; [+2]
      226 NEWTABLE                         R22 0 0
      228 CALL                             R20 2 1
      229 GETUPVAL                         R21 5
      230 GETTABLEKS                       R21 R21 K29 ["createElement"]
      232 GETUPVAL                         R22 3
      233 GETTABLEKS                       R22 R22 K56 ["Tooltip"]
      235 DUPTABLE                         R23 K58 [{"title"}]
      236 LOADK                            R26 K59 ["AssetStatus"]
      237 MOVE                             R27 R6
      238 NAMECALL                         R24 R1 K60 ["getText"]
      240 CALL                             R24 3 1
      241 SETTABLEKS                       R24 R23 K57 ["title"]
      243 GETUPVAL                         R24 5
      244 GETTABLEKS                       R24 R24 K29 ["createElement"]
      246 GETUPVAL                         R25 3
      247 GETTABLEKS                       R25 R25 K61 ["View"]
      249 DUPTABLE                         R26 K66 [{["onActivated"], ["stateLayer"], ["tag"] = "auto-xy padding-xsmall radius-small"}]
      250 NEWCLOSURE                       R27 P0
      251 CAPTURE                          VAL R9
      252 CAPTURE                          VAL R8
      253 SETTABLEKS                       R27 R26 K62 ["onActivated"]
      255 DUPTABLE                         R27 K68 [{"affordance"}]
      256 GETUPVAL                         R28 3
      257 GETTABLEKS                       R28 R28 K8 ["Enums"]
      259 GETTABLEKS                       R28 R28 K69 ["StateLayerAffordance"]
      261 GETTABLEKS                       R28 R28 K70 ["None"]
      263 SETTABLEKS                       R28 R27 K67 ["affordance"]
      265 SETTABLEKS                       R27 R26 K63 ["stateLayer"]
      267 MOVE                             R27 R13
      268 CALL                             R24 3 -1
      269 CALL                             R21 -1 -1
      270 CALL                             R18 -1 1
      271 SETTABLEKS                       R18 R17 K41 ["Anchor"]
      273 GETTABLEKS                       R19 R0 K3 ["IsModerated"]
      275 JUMPIFNOT                        R19 ; [+66]
      276 GETUPVAL                         R18 5
      277 GETTABLEKS                       R18 R18 K29 ["createElement"]
      279 GETUPVAL                         R19 3
      280 GETTABLEKS                       R19 R19 K37 ["Popover"]
      282 GETTABLEKS                       R19 R19 K42 ["Content"]
      284 DUPTABLE                         R20 K76 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"]}]
      285 DUPTABLE                         R21 K80 [{["position"], ["offset"] = 5}]
      286 GETUPVAL                         R23 8
      287 CALL                             R23 0 1
      288 JUMPIF                           R23 ; [+1]
      289 JUMPIF                           R4 ; [+8]
      290 GETUPVAL                         R22 3
      291 GETTABLEKS                       R22 R22 K8 ["Enums"]
      293 GETTABLEKS                       R22 R22 K81 ["PopoverSide"]
      295 GETTABLEKS                       R22 R22 K82 ["Right"]
      297 JUMP                             ; [+7]
      298 GETUPVAL                         R22 3
      299 GETTABLEKS                       R22 R22 K8 ["Enums"]
      301 GETTABLEKS                       R22 R22 K81 ["PopoverSide"]
      303 GETTABLEKS                       R22 R22 K83 ["Bottom"]
      305 SETTABLEKS                       R22 R21 K77 ["position"]
      307 SETTABLEKS                       R21 R20 K71 ["side"]
      309 GETUPVAL                         R21 3
      310 GETTABLEKS                       R21 R21 K8 ["Enums"]
      312 GETTABLEKS                       R21 R21 K84 ["PopoverAlign"]
      314 GETTABLEKS                       R21 R21 K85 ["Center"]
      316 SETTABLEKS                       R21 R20 K72 ["align"]
      318 NEWCLOSURE                       R21 P1
      319 CAPTURE                          VAL R9
      320 SETTABLEKS                       R21 R20 K75 ["onPressedOutside"]
      322 GETUPVAL                         R21 5
      323 GETTABLEKS                       R21 R21 K29 ["createElement"]
      325 GETUPVAL                         R22 9
      326 DUPTABLE                         R23 K90 [{"FrameRef", "AssetId", "AssetPath", "MaxWidth"}]
      327 SETTABLEKS                       R10 R23 K86 ["FrameRef"]
      329 GETTABLEKS                       R24 R0 K87 ["AssetId"]
      331 SETTABLEKS                       R24 R23 K87 ["AssetId"]
      333 GETTABLEKS                       R24 R0 K88 ["AssetPath"]
      335 SETTABLEKS                       R24 R23 K88 ["AssetPath"]
      337 SETTABLEKS                       R2 R23 K89 ["MaxWidth"]
      339 CALL                             R21 2 -1
      340 CALL                             R18 -1 1
      341 JUMP                             ; [+1]
      342 LOADNIL                          R18
      343 SETTABLEKS                       R18 R17 K42 ["Content"]
      345 CALL                             R14 3 -1
      346 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R3 K11 ["ContextServices"]
       37 GETTABLEKS                       R6 R5 K12 ["Localization"]
       39 GETIMPORT                        R7 K5 [require]
       41 GETIMPORT                        R8 K1 [script]
       43 GETTABLEKS                       R8 R8 K13 ["Details"]
       45 CALL                             R7 1 1
       46 GETIMPORT                        R8 K5 [require]
       48 GETTABLEKS                       R9 R0 K14 ["Src"]
       50 GETTABLEKS                       R9 R9 K15 ["Resources"]
       52 GETTABLEKS                       R9 R9 K16 ["StyleConstants"]
       54 CALL                             R8 1 1
       55 GETIMPORT                        R9 K5 [require]
       57 GETTABLEKS                       R10 R0 K14 ["Src"]
       59 GETTABLEKS                       R10 R10 K17 ["Flags"]
       61 GETTABLEKS                       R10 R10 K18 ["getFFlagAmrEnableDraftStatus"]
       63 CALL                             R9 1 1
       64 GETIMPORT                        R10 K5 [require]
       66 GETTABLEKS                       R11 R0 K14 ["Src"]
       68 GETTABLEKS                       R11 R11 K17 ["Flags"]
       70 GETTABLEKS                       R11 R11 K19 ["getFFlagAmrUseQWidgetPopovers"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K5 [require]
       75 GETTABLEKS                       R12 R0 K14 ["Src"]
       77 GETTABLEKS                       R12 R12 K20 ["Hooks"]
       79 GETTABLEKS                       R12 R12 K21 ["useIsCompact"]
       81 CALL                             R11 1 1
       82 GETIMPORT                        R12 K5 [require]
       84 GETTABLEKS                       R13 R0 K14 ["Src"]
       86 GETTABLEKS                       R13 R13 K20 ["Hooks"]
       88 GETTABLEKS                       R13 R13 K22 ["usePluginSize"]
       90 CALL                             R12 1 1
       91 DUPCLOSURE                       R13 K23 [PROTO_2]
       92 CAPTURE                          VAL R6
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R11
       95 CAPTURE                          VAL R2
       96 CAPTURE                          VAL R9
       97 CAPTURE                          VAL R4
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R7
      102 RETURN                           R13 1
