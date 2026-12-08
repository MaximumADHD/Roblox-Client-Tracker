PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isPlaying"]
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K1 ["setPlaying"]
        7 LOADB                            R2 0
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K2 ["seek"]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K3 ["currentTime"]
       15 ADD                              R3 R4 R0
       16 LOADN                            R4 0
       17 GETUPVAL                         R5 1
       18 FASTCALL                         MATH_CLAMP ; [+2]
       19 GETIMPORT                        R2 K6 [math.clamp]
       21 CALL                             R2 3 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DIVRK                            R1 K0 [-1] R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DIVRK                            R1 K0 [1] R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETTABLEKS                       R2 R0 K2 ["toolUseId"]
        8 GETUPVAL                         R3 1
        9 DUPTABLE                         R4 K5 [{"toolUseId", "duration", "disabled"}]
       10 SETTABLEKS                       R2 R4 K2 ["toolUseId"]
       12 GETTABLEKS                       R6 R0 K3 ["duration"]
       14 ORK                              R5 R6 K6 [10]
       15 SETTABLEKS                       R5 R4 K3 ["duration"]
       17 GETTABLEKS                       R5 R0 K4 ["disabled"]
       19 SETTABLEKS                       R5 R4 K4 ["disabled"]
       21 CALL                             R3 1 1
       22 GETTABLEKS                       R4 R3 K3 ["duration"]
       24 LOADB                            R5 1
       25 GETTABLEKS                       R6 R0 K4 ["disabled"]
       27 JUMPIFEQKB                       R6 TRUE ; [+4]
       29 GETTABLEKS                       R6 R3 K7 ["available"]
       31 NOT                              R5 R6
       32 GETUPVAL                         R6 2
       33 GETTABLEKS                       R6 R6 K8 ["useCallback"]
       35 NEWCLOSURE                       R7 P0
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R4
       38 NEWTABLE                         R8 0 2
       40 MOVE                             R9 R3
       41 MOVE                             R10 R4
       42 SETLIST                          R8 R9 2 [1]
       44 CALL                             R6 2 1
       45 GETIMPORT                        R7 K11 [UDim2.fromOffset]
       47 GETTABLEKS                       R8 R1 K12 ["Size"]
       49 GETTABLEKS                       R8 R8 K13 ["Size_600"]
       51 GETTABLEKS                       R9 R1 K12 ["Size"]
       53 GETTABLEKS                       R9 R9 K13 ["Size_600"]
       55 CALL                             R7 2 1
       56 GETUPVAL                         R8 3
       57 CALL                             R8 0 1
       58 GETUPVAL                         R9 4
       59 GETUPVAL                         R10 5
       60 DUPTABLE                         R11 K17 [{["tag"] = "col gap-small size-full-0 auto-y padding-small", ["LayoutOrder"]}]
       61 GETTABLEKS                       R12 R0 K18 ["layoutOrder"]
       63 SETTABLEKS                       R12 R11 K16 ["LayoutOrder"]
       65 DUPTABLE                         R12 K21 [{"ScrubBar", "PlaybackRow"}]
       66 GETUPVAL                         R13 4
       67 GETUPVAL                         R14 6
       68 DUPTABLE                         R15 K28 [{"LayoutOrder", "value", "range", "isDisabled", "onValueChanged", "onDragStarted", "onDragEnded"}]
       69 MOVE                             R16 R8
       70 CALL                             R16 0 1
       71 SETTABLEKS                       R16 R15 K16 ["LayoutOrder"]
       73 GETTABLEKS                       R16 R3 K29 ["currentTime"]
       75 SETTABLEKS                       R16 R15 K22 ["value"]
       77 GETIMPORT                        R16 K32 [NumberRange.new]
       79 LOADN                            R17 0
       80 MOVE                             R18 R4
       81 CALL                             R16 2 1
       82 SETTABLEKS                       R16 R15 K23 ["range"]
       84 GETTABLEKS                       R16 R0 K4 ["disabled"]
       86 SETTABLEKS                       R16 R15 K24 ["isDisabled"]
       88 GETTABLEKS                       R16 R3 K33 ["seek"]
       90 SETTABLEKS                       R16 R15 K25 ["onValueChanged"]
       92 GETTABLEKS                       R16 R3 K34 ["beginScrub"]
       94 SETTABLEKS                       R16 R15 K26 ["onDragStarted"]
       96 GETTABLEKS                       R16 R3 K35 ["endScrub"]
       98 SETTABLEKS                       R16 R15 K27 ["onDragEnded"]
      100 CALL                             R13 2 1
      101 SETTABLEKS                       R13 R12 K19 ["ScrubBar"]
      103 GETUPVAL                         R13 4
      104 GETUPVAL                         R14 5
      105 DUPTABLE                         R15 K37 [{["tag"] = "row flex-x-between align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      106 MOVE                             R16 R8
      107 CALL                             R16 0 1
      108 SETTABLEKS                       R16 R15 K16 ["LayoutOrder"]
      110 DUPTABLE                         R16 K40 [{"PlaybackUI", "TrailingContent"}]
      111 GETUPVAL                         R17 4
      112 GETUPVAL                         R18 5
      113 DUPTABLE                         R19 K42 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"]}]
      114 MOVE                             R20 R8
      115 CALL                             R20 0 1
      116 SETTABLEKS                       R20 R19 K16 ["LayoutOrder"]
      118 DUPTABLE                         R20 K48 [{"PlayPauseSlot", "PlayPauseButton", "BackButton", "ForwardButton", "Timestamp"}]
      119 GETUPVAL                         R22 7
      120 GETTABLEKS                       R22 R22 K49 ["FFlagAssistantAnimationGenClipPreviewLoadingSpinner"]
      122 JUMPIFNOT                        R22 ; [+78]
      123 GETUPVAL                         R21 4
      124 GETUPVAL                         R22 5
      125 DUPTABLE                         R23 K51 [{["tag"] = "row align-x-center align-y-center", ["Size"], ["LayoutOrder"]}]
      126 SETTABLEKS                       R7 R23 K12 ["Size"]
      128 MOVE                             R24 R8
      129 CALL                             R24 0 1
      130 SETTABLEKS                       R24 R23 K16 ["LayoutOrder"]
      132 DUPTABLE                         R24 K53 [{"Loading", "PlayPauseButton"}]
      133 GETTABLEKS                       R26 R0 K54 ["isLoading"]
      135 JUMPIFNOT                        R26 ; [+14]
      136 GETUPVAL                         R25 4
      137 GETUPVAL                         R26 8
      138 DUPTABLE                         R27 K56 [{"size"}]
      139 GETUPVAL                         R28 0
      140 GETTABLEKS                       R28 R28 K57 ["Enums"]
      142 GETTABLEKS                       R28 R28 K58 ["IconSize"]
      144 GETTABLEKS                       R28 R28 K59 ["Small"]
      146 SETTABLEKS                       R28 R27 K55 ["size"]
      148 CALL                             R25 2 1
      149 JUMP                             ; [+1]
      150 LOADNIL                          R25
      151 SETTABLEKS                       R25 R24 K52 ["Loading"]
      153 GETTABLEKS                       R26 R0 K54 ["isLoading"]
      155 JUMPIF                           R26 ; [+40]
      156 GETUPVAL                         R25 4
      157 GETUPVAL                         R26 9
      158 DUPTABLE                         R27 K62 [{"icon", "size", "isDisabled", "onActivated"}]
      159 GETTABLEKS                       R29 R3 K63 ["isPlaying"]
      161 JUMPIFNOT                        R29 ; [+8]
      162 GETUPVAL                         R28 0
      163 GETTABLEKS                       R28 R28 K57 ["Enums"]
      165 GETTABLEKS                       R28 R28 K64 ["IconName"]
      167 GETTABLEKS                       R28 R28 K65 ["PauseLarge"]
      169 JUMP                             ; [+7]
      170 GETUPVAL                         R28 0
      171 GETTABLEKS                       R28 R28 K57 ["Enums"]
      173 GETTABLEKS                       R28 R28 K64 ["IconName"]
      175 GETTABLEKS                       R28 R28 K66 ["PlayLarge"]
      177 SETTABLEKS                       R28 R27 K60 ["icon"]
      179 GETUPVAL                         R28 0
      180 GETTABLEKS                       R28 R28 K57 ["Enums"]
      182 GETTABLEKS                       R28 R28 K58 ["IconSize"]
      184 GETTABLEKS                       R28 R28 K67 ["XSmall"]
      186 SETTABLEKS                       R28 R27 K55 ["size"]
      188 SETTABLEKS                       R5 R27 K24 ["isDisabled"]
      190 GETTABLEKS                       R28 R3 K68 ["togglePlaying"]
      192 SETTABLEKS                       R28 R27 K61 ["onActivated"]
      194 CALL                             R25 2 1
      195 JUMP                             ; [+1]
      196 LOADNIL                          R25
      197 SETTABLEKS                       R25 R24 K44 ["PlayPauseButton"]
      199 CALL                             R21 3 1
      200 JUMP                             ; [+1]
      201 LOADNIL                          R21
      202 SETTABLEKS                       R21 R20 K43 ["PlayPauseSlot"]
      204 GETUPVAL                         R22 7
      205 GETTABLEKS                       R22 R22 K49 ["FFlagAssistantAnimationGenClipPreviewLoadingSpinner"]
      207 JUMPIF                           R22 ; [+44]
      208 GETUPVAL                         R21 4
      209 GETUPVAL                         R22 9
      210 DUPTABLE                         R23 K69 [{"LayoutOrder", "icon", "size", "isDisabled", "onActivated"}]
      211 MOVE                             R24 R8
      212 CALL                             R24 0 1
      213 SETTABLEKS                       R24 R23 K16 ["LayoutOrder"]
      215 GETTABLEKS                       R25 R3 K63 ["isPlaying"]
      217 JUMPIFNOT                        R25 ; [+8]
      218 GETUPVAL                         R24 0
      219 GETTABLEKS                       R24 R24 K57 ["Enums"]
      221 GETTABLEKS                       R24 R24 K64 ["IconName"]
      223 GETTABLEKS                       R24 R24 K65 ["PauseLarge"]
      225 JUMP                             ; [+7]
      226 GETUPVAL                         R24 0
      227 GETTABLEKS                       R24 R24 K57 ["Enums"]
      229 GETTABLEKS                       R24 R24 K64 ["IconName"]
      231 GETTABLEKS                       R24 R24 K66 ["PlayLarge"]
      233 SETTABLEKS                       R24 R23 K60 ["icon"]
      235 GETUPVAL                         R24 0
      236 GETTABLEKS                       R24 R24 K57 ["Enums"]
      238 GETTABLEKS                       R24 R24 K58 ["IconSize"]
      240 GETTABLEKS                       R24 R24 K67 ["XSmall"]
      242 SETTABLEKS                       R24 R23 K55 ["size"]
      244 SETTABLEKS                       R5 R23 K24 ["isDisabled"]
      246 GETTABLEKS                       R24 R3 K68 ["togglePlaying"]
      248 SETTABLEKS                       R24 R23 K61 ["onActivated"]
      250 CALL                             R21 2 1
      251 JUMP                             ; [+1]
      252 LOADNIL                          R21
      253 SETTABLEKS                       R21 R20 K44 ["PlayPauseButton"]
      255 GETUPVAL                         R21 4
      256 GETUPVAL                         R22 9
      257 DUPTABLE                         R23 K69 [{"LayoutOrder", "icon", "size", "isDisabled", "onActivated"}]
      258 MOVE                             R24 R8
      259 CALL                             R24 0 1
      260 SETTABLEKS                       R24 R23 K16 ["LayoutOrder"]
      262 GETUPVAL                         R24 0
      263 GETTABLEKS                       R24 R24 K57 ["Enums"]
      265 GETTABLEKS                       R24 R24 K64 ["IconName"]
      267 GETTABLEKS                       R24 R24 K70 ["SkipStartSmall"]
      269 SETTABLEKS                       R24 R23 K60 ["icon"]
      271 GETUPVAL                         R24 0
      272 GETTABLEKS                       R24 R24 K57 ["Enums"]
      274 GETTABLEKS                       R24 R24 K58 ["IconSize"]
      276 GETTABLEKS                       R24 R24 K67 ["XSmall"]
      278 SETTABLEKS                       R24 R23 K55 ["size"]
      280 SETTABLEKS                       R5 R23 K24 ["isDisabled"]
      282 NEWCLOSURE                       R24 P1
      283 CAPTURE                          VAL R6
      284 CAPTURE                          UPVAL U10
      285 SETTABLEKS                       R24 R23 K61 ["onActivated"]
      287 CALL                             R21 2 1
      288 SETTABLEKS                       R21 R20 K45 ["BackButton"]
      290 GETUPVAL                         R21 4
      291 GETUPVAL                         R22 9
      292 DUPTABLE                         R23 K69 [{"LayoutOrder", "icon", "size", "isDisabled", "onActivated"}]
      293 MOVE                             R24 R8
      294 CALL                             R24 0 1
      295 SETTABLEKS                       R24 R23 K16 ["LayoutOrder"]
      297 GETUPVAL                         R24 0
      298 GETTABLEKS                       R24 R24 K57 ["Enums"]
      300 GETTABLEKS                       R24 R24 K64 ["IconName"]
      302 GETTABLEKS                       R24 R24 K71 ["SkipEndSmall"]
      304 SETTABLEKS                       R24 R23 K60 ["icon"]
      306 GETUPVAL                         R24 0
      307 GETTABLEKS                       R24 R24 K57 ["Enums"]
      309 GETTABLEKS                       R24 R24 K58 ["IconSize"]
      311 GETTABLEKS                       R24 R24 K67 ["XSmall"]
      313 SETTABLEKS                       R24 R23 K55 ["size"]
      315 SETTABLEKS                       R5 R23 K24 ["isDisabled"]
      317 NEWCLOSURE                       R24 P2
      318 CAPTURE                          VAL R6
      319 CAPTURE                          UPVAL U10
      320 SETTABLEKS                       R24 R23 K61 ["onActivated"]
      322 CALL                             R21 2 1
      323 SETTABLEKS                       R21 R20 K46 ["ForwardButton"]
      325 GETUPVAL                         R21 4
      326 GETUPVAL                         R22 11
      327 DUPTABLE                         R23 K74 [{["LayoutOrder"], ["tag"] = "shrink auto-xy text-body-small text-wrap text-align-x-left", ["Text"]}]
      328 MOVE                             R24 R8
      329 CALL                             R24 0 1
      330 SETTABLEKS                       R24 R23 K16 ["LayoutOrder"]
      332 GETIMPORT                        R24 K77 [string.format]
      334 LOADK                            R25 K78 ["%.2f / %.2f"]
      335 GETTABLEKS                       R26 R3 K29 ["currentTime"]
      337 MOVE                             R27 R4
      338 CALL                             R24 3 1
      339 SETTABLEKS                       R24 R23 K73 ["Text"]
      341 CALL                             R21 2 1
      342 SETTABLEKS                       R21 R20 K47 ["Timestamp"]
      344 CALL                             R17 3 1
      345 SETTABLEKS                       R17 R16 K38 ["PlaybackUI"]
      347 GETTABLEKS                       R17 R0 K79 ["trailingContent"]
      349 JUMPIFNOT                        R17 ; [+10]
      350 GETUPVAL                         R17 4
      351 GETUPVAL                         R18 5
      352 DUPTABLE                         R19 K81 [{["tag"] = "auto-xy", ["LayoutOrder"]}]
      353 MOVE                             R20 R8
      354 CALL                             R20 0 1
      355 SETTABLEKS                       R20 R19 K16 ["LayoutOrder"]
      357 GETTABLEKS                       R20 R0 K79 ["trailingContent"]
      359 CALL                             R17 3 1
      360 SETTABLEKS                       R17 R16 K39 ["TrailingContent"]
      362 CALL                             R13 3 1
      363 SETTABLEKS                       R13 R12 K20 ["PlaybackRow"]
      365 CALL                             R9 3 -1
      366 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Util"]
       13 GETTABLEKS                       R3 R3 K8 ["AnimationGen"]
       15 GETTABLEKS                       R3 R3 K9 ["AnimationGenConstants"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K6 [require]
       20 GETTABLEKS                       R4 R0 K10 ["Flags"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R1 K11 ["Foundation"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K6 [require]
       30 GETTABLEKS                       R6 R1 K12 ["React"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K6 [require]
       35 GETTABLEKS                       R7 R1 K13 ["ReactUtils"]
       37 CALL                             R6 1 1
       38 GETIMPORT                        R7 K6 [require]
       40 GETTABLEKS                       R8 R0 K14 ["Hooks"]
       42 GETTABLEKS                       R8 R8 K15 ["useAnimationPlaybackController"]
       44 CALL                             R7 1 1
       45 GETTABLEKS                       R8 R4 K16 ["IconButton"]
       47 GETTABLEKS                       R9 R4 K17 ["Loading"]
       49 GETTABLEKS                       R10 R4 K18 ["Slider"]
       51 GETTABLEKS                       R11 R4 K19 ["Text"]
       53 GETTABLEKS                       R12 R4 K20 ["View"]
       55 GETTABLEKS                       R13 R6 K21 ["createNextOrder"]
       57 GETTABLEKS                       R14 R5 K22 ["createElement"]
       59 GETTABLEKS                       R15 R2 K23 ["DEFAULT_GENERATION_FPS"]
       61 DUPCLOSURE                       R16 K24 [PROTO_3]
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R13
       66 CAPTURE                          VAL R14
       67 CAPTURE                          VAL R12
       68 CAPTURE                          VAL R10
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R9
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R15
       73 CAPTURE                          VAL R11
       74 RETURN                           R16 1
