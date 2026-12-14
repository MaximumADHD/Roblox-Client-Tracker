PROTO_0:
        0 GETUPVAL                         R2 0
        1 ADD                              R1 R0 R2
        2 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["current"]
        3 ADD                              R2 R2 R0
        4 SETTABLEKS                       R2 R1 K0 ["current"]
        6 GETUPVAL                         R1 1
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          VAL R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["disable"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 2
        6 ADDK                             R1 R2 K1 [0.03333333333333333]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["disable"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 2
        6 SUBK                             R1 R2 K1 [0.03333333333333333]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADN                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["disable"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R0 K2 [task.spawn]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isOpen"]
        3 JUMPIFNOTEQKB                    R0 FALSE ; [+5]
        5 GETIMPORT                        R0 K3 [task.spawn]
        7 GETUPVAL                         R1 1
        8 CALL                             R0 1 0
        9 NEWCLOSURE                       R0 P0
       10 CAPTURE                          UPVAL U1
       11 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 GETUPVAL                         R2 2
        6 JUMPIFNOTEQKNIL                  R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 FASTCALL2K                       ASSERT R1 K0 ; [+4]
       12 LOADK                            R2 K0 ["Luau"]
       13 GETIMPORT                        R0 K2 [assert]
       15 CALL                             R0 2 0
       16 GETUPVAL                         R0 2
       17 CALL                             R0 0 0
       18 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQKNIL                  R2 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 MOVE                             R4 R1
        7 CALL                             R2 2 0
        8 GETUPVAL                         R2 2
        9 LOADN                            R3 0
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 0
       12 MOVE                             R4 R0
       13 MOVE                             R5 R1
       14 MOVE                             R6 R2
       15 CALL                             R3 3 0
       16 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_11:
        0 DUPTABLE                         R0 K18 [{"toggleIsPlayingAsync", "setIsPlayingAsync", "toggleIsPreviewEnabledAsync", "setIsPreviewEnabledAsync", "setCurrentTimeAsync", "incrementIsScrubbingAsync", "setPlaybackSpeedAsync", "stepBackAsync", "stepForwardAsync", "goToStartAsync", "resetGraphAsync", "switchToStateAsync", "isPlaying", "isPreviewEnabled", "currentTime", "currentTimeRef", "isScrubbing", "playbackSpeed"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K19 ["toggle"]
        4 SETTABLEKS                       R1 R0 K0 ["toggleIsPlayingAsync"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K20 ["set"]
        9 SETTABLEKS                       R1 R0 K1 ["setIsPlayingAsync"]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K19 ["toggle"]
       14 SETTABLEKS                       R1 R0 K2 ["toggleIsPreviewEnabledAsync"]
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K20 ["set"]
       19 SETTABLEKS                       R1 R0 K3 ["setIsPreviewEnabledAsync"]
       21 GETUPVAL                         R1 2
       22 SETTABLEKS                       R1 R0 K4 ["setCurrentTimeAsync"]
       24 GETUPVAL                         R1 3
       25 SETTABLEKS                       R1 R0 K5 ["incrementIsScrubbingAsync"]
       27 GETUPVAL                         R1 4
       28 SETTABLEKS                       R1 R0 K6 ["setPlaybackSpeedAsync"]
       30 GETUPVAL                         R1 5
       31 SETTABLEKS                       R1 R0 K7 ["stepBackAsync"]
       33 GETUPVAL                         R1 6
       34 SETTABLEKS                       R1 R0 K8 ["stepForwardAsync"]
       36 GETUPVAL                         R1 7
       37 SETTABLEKS                       R1 R0 K9 ["goToStartAsync"]
       39 GETUPVAL                         R1 8
       40 SETTABLEKS                       R1 R0 K10 ["resetGraphAsync"]
       42 GETUPVAL                         R1 9
       43 SETTABLEKS                       R1 R0 K11 ["switchToStateAsync"]
       45 GETUPVAL                         R1 0
       46 GETTABLEKS                       R1 R1 K21 ["enabled"]
       48 SETTABLEKS                       R1 R0 K12 ["isPlaying"]
       50 GETUPVAL                         R1 1
       51 GETTABLEKS                       R1 R1 K21 ["enabled"]
       53 SETTABLEKS                       R1 R0 K13 ["isPreviewEnabled"]
       55 GETUPVAL                         R1 10
       56 SETTABLEKS                       R1 R0 K14 ["currentTime"]
       58 GETUPVAL                         R1 11
       59 SETTABLEKS                       R1 R0 K15 ["currentTimeRef"]
       61 GETUPVAL                         R1 12
       62 SETTABLEKS                       R1 R0 K16 ["isScrubbing"]
       64 GETUPVAL                         R1 13
       65 SETTABLEKS                       R1 R0 K17 ["playbackSpeed"]
       67 RETURN                           R0 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useRef"]
       10 LOADN                            R3 0
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K3 ["useState"]
       15 LOADN                            R4 0
       16 CALL                             R3 1 2
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R5 R5 K4 ["useToggleState"]
       20 GETTABLEKS                       R7 R0 K5 ["defaultPlayingState"]
       22 JUMPIFNOTEQKNIL                  R7 ; [+3]
       24 LOADB                            R6 0
       25 JUMP                             ; [+2]
       26 GETTABLEKS                       R6 R0 K5 ["defaultPlayingState"]
       28 CALL                             R5 1 1
       29 GETUPVAL                         R6 2
       30 GETTABLEKS                       R6 R6 K4 ["useToggleState"]
       32 LOADB                            R7 1
       33 CALL                             R6 1 1
       34 LOADN                            R8 0
       35 JUMPIFLT                         R8 R3 ; [+2]
       37 LOADB                            R7 0 +1
       38 LOADB                            R7 1
       39 GETUPVAL                         R8 0
       40 GETTABLEKS                       R8 R8 K3 ["useState"]
       42 LOADN                            R9 1
       43 CALL                             R8 1 2
       44 GETUPVAL                         R10 3
       45 GETTABLEKS                       R10 R10 K6 ["useProducer"]
       47 MOVE                             R11 R9
       48 CALL                             R10 1 0
       49 GETUPVAL                         R10 4
       50 GETTABLEKS                       R10 R10 K6 ["useProducer"]
       52 MOVE                             R11 R8
       53 CALL                             R10 1 0
       54 GETUPVAL                         R10 0
       55 GETTABLEKS                       R10 R10 K2 ["useRef"]
       57 LOADB                            R11 0
       58 CALL                             R10 1 1
       59 GETTABLEKS                       R11 R5 K7 ["enabled"]
       61 JUMPIFNOT                        R11 ; [+1]
       62 NOT                              R11 R7
       63 SETTABLEKS                       R11 R10 K8 ["current"]
       65 GETUPVAL                         R11 5
       66 DUPTABLE                         R12 K15 [{"isAutomaticallyPlayingRef", "timeRange", "playbackSpeed", "defaultTime", "wrapPausedTime", "clampTimeToRange"}]
       67 SETTABLEKS                       R10 R12 K9 ["isAutomaticallyPlayingRef"]
       69 GETTABLEKS                       R13 R1 K10 ["timeRange"]
       71 SETTABLEKS                       R13 R12 K10 ["timeRange"]
       73 SETTABLEKS                       R8 R12 K11 ["playbackSpeed"]
       75 GETTABLEKS                       R13 R0 K16 ["defaultCurrentTime"]
       77 SETTABLEKS                       R13 R12 K12 ["defaultTime"]
       79 GETTABLEKS                       R13 R0 K13 ["wrapPausedTime"]
       81 SETTABLEKS                       R13 R12 K13 ["wrapPausedTime"]
       83 GETTABLEKS                       R13 R0 K14 ["clampTimeToRange"]
       85 SETTABLEKS                       R13 R12 K14 ["clampTimeToRange"]
       87 CALL                             R11 1 1
       88 GETTABLEKS                       R12 R11 K17 ["currentTime"]
       90 GETTABLEKS                       R13 R11 K18 ["currentTimeRef"]
       92 GETTABLEKS                       R14 R11 K19 ["setCurrentTime"]
       94 GETTABLEKS                       R15 R1 K10 ["timeRange"]
       96 GETTABLEKS                       R15 R15 K20 ["Min"]
       98 GETUPVAL                         R16 0
       99 GETTABLEKS                       R16 R16 K21 ["useCallback"]
      101 NEWCLOSURE                       R17 P0
      102 CAPTURE                          VAL R2
      103 CAPTURE                          VAL R4
      104 NEWTABLE                         R18 0 2
      106 MOVE                             R19 R4
      107 MOVE                             R20 R2
      108 SETLIST                          R18 R19 2 [1]
      110 CALL                             R16 2 1
      111 GETUPVAL                         R17 0
      112 GETTABLEKS                       R17 R17 K21 ["useCallback"]
      114 NEWCLOSURE                       R18 P1
      115 CAPTURE                          VAL R5
      116 CAPTURE                          VAL R14
      117 CAPTURE                          VAL R12
      118 NEWTABLE                         R19 0 2
      120 MOVE                             R20 R12
      121 MOVE                             R21 R14
      122 SETLIST                          R19 R20 2 [1]
      124 CALL                             R17 2 1
      125 GETUPVAL                         R18 0
      126 GETTABLEKS                       R18 R18 K21 ["useCallback"]
      128 NEWCLOSURE                       R19 P2
      129 CAPTURE                          VAL R5
      130 CAPTURE                          VAL R14
      131 CAPTURE                          VAL R12
      132 NEWTABLE                         R20 0 2
      134 MOVE                             R21 R12
      135 MOVE                             R22 R14
      136 SETLIST                          R20 R21 2 [1]
      138 CALL                             R18 2 1
      139 GETUPVAL                         R19 0
      140 GETTABLEKS                       R19 R19 K21 ["useCallback"]
      142 NEWCLOSURE                       R20 P3
      143 CAPTURE                          VAL R14
      144 CAPTURE                          VAL R15
      145 NEWTABLE                         R21 0 2
      147 MOVE                             R22 R14
      148 MOVE                             R23 R15
      149 SETLIST                          R21 R22 2 [1]
      151 CALL                             R19 2 1
      152 GETUPVAL                         R20 0
      153 GETTABLEKS                       R20 R20 K21 ["useCallback"]
      155 NEWCLOSURE                       R21 P4
      156 CAPTURE                          VAL R10
      157 CAPTURE                          VAL R14
      158 CAPTURE                          VAL R5
      159 NEWTABLE                         R22 0 0
      161 CALL                             R20 2 1
      162 GETUPVAL                         R21 0
      163 GETTABLEKS                       R21 R21 K22 ["useEffect"]
      165 NEWCLOSURE                       R22 P5
      166 CAPTURE                          VAL R0
      167 CAPTURE                          VAL R20
      168 NEWTABLE                         R23 0 2
      170 GETTABLEKS                       R24 R0 K23 ["isOpen"]
      172 MOVE                             R25 R20
      173 SETLIST                          R23 R24 2 [1]
      175 CALL                             R21 2 0
      176 GETUPVAL                         R21 6
      177 DUPTABLE                         R22 K28 [{"isPlaying", "currentTime", "isPreviewEnabled", "previewLoopBehavior", "previewStartBehavior"}]
      178 GETTABLEKS                       R23 R5 K7 ["enabled"]
      180 SETTABLEKS                       R23 R22 K24 ["isPlaying"]
      182 SETTABLEKS                       R12 R22 K17 ["currentTime"]
      184 GETUPVAL                         R24 7
      185 CALL                             R24 0 1
      186 JUMPIFNOT                        R24 ; [+10]
      187 GETTABLEKS                       R23 R6 K7 ["enabled"]
      189 JUMPIFNOT                        R23 ; [+9]
      190 GETTABLEKS                       R24 R0 K29 ["isGraphPreviewEnabled"]
      192 JUMPIFNOTEQKB                    R24 FALSE ; [+2]
      194 LOADB                            R23 0 +1
      195 LOADB                            R23 1
      196 JUMP                             ; [+2]
      197 GETTABLEKS                       R23 R6 K7 ["enabled"]
      199 SETTABLEKS                       R23 R22 K25 ["isPreviewEnabled"]
      201 GETTABLEKS                       R23 R0 K26 ["previewLoopBehavior"]
      203 SETTABLEKS                       R23 R22 K26 ["previewLoopBehavior"]
      205 GETTABLEKS                       R23 R0 K27 ["previewStartBehavior"]
      207 SETTABLEKS                       R23 R22 K27 ["previewStartBehavior"]
      209 CALL                             R21 1 2
      210 GETUPVAL                         R24 8
      211 JUMPIFNOT                        R24 ; [+5]
      212 GETUPVAL                         R23 9
      213 GETTABLEKS                       R23 R23 K30 ["useConsumer"]
      215 CALL                             R23 0 1
      216 JUMP                             ; [+1]
      217 LOADNIL                          R23
      218 GETUPVAL                         R24 0
      219 GETTABLEKS                       R24 R24 K21 ["useCallback"]
      221 NEWCLOSURE                       R25 P6
      222 CAPTURE                          UPVAL U8
      223 CAPTURE                          VAL R21
      224 CAPTURE                          VAL R23
      225 NEWTABLE                         R26 0 2
      227 MOVE                             R27 R21
      228 MOVE                             R28 R23
      229 SETLIST                          R26 R27 2 [1]
      231 CALL                             R24 2 1
      232 GETUPVAL                         R26 8
      233 JUMPIFNOT                        R26 ; [+8]
      234 GETUPVAL                         R26 10
      235 CALL                             R26 0 1
      236 JUMPIFNOT                        R26 ; [+5]
      237 GETUPVAL                         R25 11
      238 GETTABLEKS                       R25 R25 K30 ["useConsumer"]
      240 CALL                             R25 0 1
      241 JUMP                             ; [+1]
      242 LOADNIL                          R25
      243 GETUPVAL                         R26 0
      244 GETTABLEKS                       R26 R26 K21 ["useCallback"]
      246 NEWCLOSURE                       R27 P7
      247 CAPTURE                          VAL R25
      248 CAPTURE                          VAL R22
      249 CAPTURE                          VAL R14
      250 NEWTABLE                         R28 0 3
      252 MOVE                             R29 R22
      253 MOVE                             R30 R14
      254 MOVE                             R31 R25
      255 SETLIST                          R28 R29 3 [1]
      257 CALL                             R26 2 1
      258 GETUPVAL                         R27 12
      259 GETTABLEKS                       R27 R27 K31 ["useReplicatedState"]
      261 LOADK                            R28 K32 ["PlayStateContext_IsPlaying"]
      262 GETTABLEKS                       R29 R5 K7 ["enabled"]
      264 CALL                             R27 2 0
      265 GETUPVAL                         R27 13
      266 GETTABLEKS                       R27 R27 K6 ["useProducer"]
      268 GETTABLEKS                       R28 R6 K7 ["enabled"]
      270 CALL                             R27 1 0
      271 GETUPVAL                         R27 14
      272 GETTABLEKS                       R27 R27 K6 ["useProducer"]
      274 GETTABLEKS                       R28 R11 K33 ["initialState"]
      276 CALL                             R27 1 0
      277 GETUPVAL                         R27 12
      278 GETTABLEKS                       R27 R27 K31 ["useReplicatedState"]
      280 LOADK                            R28 K34 ["PlayStateContext_IsScrubbing"]
      281 MOVE                             R29 R7
      282 CALL                             R27 2 0
      283 GETUPVAL                         R27 12
      284 GETTABLEKS                       R27 R27 K35 ["useBoundAction"]
      286 LOADK                            R28 K36 ["PlayStateContext_ToggleIsPlayingAsync"]
      287 GETTABLEKS                       R29 R5 K37 ["toggle"]
      289 CALL                             R27 2 0
      290 GETUPVAL                         R27 12
      291 GETTABLEKS                       R27 R27 K35 ["useBoundAction"]
      293 LOADK                            R28 K38 ["PlayStateContext_IncrementIsScrubbing"]
      294 MOVE                             R29 R16
      295 CALL                             R27 2 0
      296 GETUPVAL                         R27 0
      297 GETTABLEKS                       R27 R27 K21 ["useCallback"]
      299 NEWCLOSURE                       R28 P8
      300 CAPTURE                          VAL R14
      301 NEWTABLE                         R29 0 1
      303 MOVE                             R30 R14
      304 SETLIST                          R29 R30 1 [1]
      306 CALL                             R27 2 1
      307 GETUPVAL                         R28 12
      308 GETTABLEKS                       R28 R28 K35 ["useBoundAction"]
      310 LOADK                            R29 K39 ["PlayStateContext_SetCurrentTime"]
      311 MOVE                             R30 R27
      312 CALL                             R28 2 0
      313 GETUPVAL                         R28 15
      314 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      316 GETTABLEKS                       R29 R6 K37 ["toggle"]
      318 CALL                             R28 1 0
      319 GETUPVAL                         R28 7
      320 CALL                             R28 0 1
      321 JUMPIFNOT                        R28 ; [+12]
      322 GETUPVAL                         R28 16
      323 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      325 GETTABLEKS                       R29 R5 K40 ["set"]
      327 CALL                             R28 1 0
      328 GETUPVAL                         R28 17
      329 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      331 GETTABLEKS                       R29 R6 K40 ["set"]
      333 CALL                             R28 1 0
      334 GETUPVAL                         R28 0
      335 GETTABLEKS                       R28 R28 K41 ["useMemo"]
      337 NEWCLOSURE                       R29 P9
      338 CAPTURE                          VAL R5
      339 CAPTURE                          VAL R6
      340 CAPTURE                          VAL R14
      341 CAPTURE                          VAL R16
      342 CAPTURE                          VAL R9
      343 CAPTURE                          VAL R18
      344 CAPTURE                          VAL R17
      345 CAPTURE                          VAL R19
      346 CAPTURE                          VAL R24
      347 CAPTURE                          VAL R26
      348 CAPTURE                          VAL R12
      349 CAPTURE                          VAL R13
      350 CAPTURE                          VAL R7
      351 CAPTURE                          VAL R8
      352 NEWTABLE                         R30 0 18
      354 GETTABLEKS                       R31 R5 K37 ["toggle"]
      356 GETTABLEKS                       R32 R5 K40 ["set"]
      358 MOVE                             R33 R14
      359 MOVE                             R34 R16
      360 MOVE                             R35 R9
      361 MOVE                             R36 R18
      362 MOVE                             R37 R17
      363 MOVE                             R38 R19
      364 MOVE                             R39 R24
      365 MOVE                             R40 R26
      366 GETTABLEKS                       R41 R5 K7 ["enabled"]
      368 MOVE                             R42 R12
      369 MOVE                             R43 R13
      370 MOVE                             R44 R7
      371 MOVE                             R45 R8
      372 GETTABLEKS                       R46 R6 K37 ["toggle"]
      374 SETLIST                          R30 R31 16 [1]
      376 GETTABLEKS                       R31 R6 K40 ["set"]
      378 GETTABLEKS                       R32 R6 K7 ["enabled"]
      380 SETLIST                          R30 R31 2 [17]
      382 CALL                             R28 2 1
      383 GETUPVAL                         R29 0
      384 GETTABLEKS                       R29 R29 K42 ["createElement"]
      386 GETUPVAL                         R30 18
      387 GETTABLEKS                       R30 R30 K43 ["Provider"]
      389 DUPTABLE                         R31 K45 [{"value"}]
      390 SETTABLEKS                       R28 R31 K44 ["value"]
      392 GETTABLEKS                       R32 R0 K46 ["children"]
      394 CALL                             R29 3 -1
      395 RETURN                           R29 -1

PROTO_13:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 GETUPVAL                         R1 0
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 CALL                             R3 2 0
        4 JUMPIFEQKNIL                     R2 ; [+5]
        6 GETUPVAL                         R3 1
        7 MOVE                             R4 R2
        8 CALL                             R3 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R3 2
       11 LOADN                            R4 0
       12 CALL                             R3 1 0
       13 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_17:
        0 DUPTABLE                         R0 K18 [{"toggleIsPlayingAsync", "setIsPlayingAsync", "setCurrentTimeAsync", "incrementIsScrubbingAsync", "toggleIsPreviewEnabledAsync", "setIsPreviewEnabledAsync", "isPlaying", "isPreviewEnabled", "currentTime", "currentTimeRef", "isScrubbing", "stepBackAsync", "stepForwardAsync", "goToStartAsync", "resetGraphAsync", "switchToStateAsync", "playbackSpeed", "setPlaybackSpeedAsync"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["toggleIsPlayingAsync"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["setIsPlayingAsync"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["setCurrentTimeAsync"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K3 ["incrementIsScrubbingAsync"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K4 ["toggleIsPreviewEnabledAsync"]
       16 GETUPVAL                         R1 5
       17 SETTABLEKS                       R1 R0 K5 ["setIsPreviewEnabledAsync"]
       19 GETUPVAL                         R1 6
       20 SETTABLEKS                       R1 R0 K6 ["isPlaying"]
       22 GETUPVAL                         R1 7
       23 SETTABLEKS                       R1 R0 K7 ["isPreviewEnabled"]
       25 GETUPVAL                         R1 8
       26 SETTABLEKS                       R1 R0 K8 ["currentTime"]
       28 GETUPVAL                         R1 9
       29 SETTABLEKS                       R1 R0 K9 ["currentTimeRef"]
       31 GETUPVAL                         R1 10
       32 SETTABLEKS                       R1 R0 K10 ["isScrubbing"]
       34 GETUPVAL                         R1 11
       35 GETTABLEKS                       R1 R1 K19 ["createUnimplemented"]
       37 LOADK                            R2 K11 ["stepBackAsync"]
       38 CALL                             R1 1 1
       39 SETTABLEKS                       R1 R0 K11 ["stepBackAsync"]
       41 GETUPVAL                         R1 11
       42 GETTABLEKS                       R1 R1 K19 ["createUnimplemented"]
       44 LOADK                            R2 K12 ["stepForwardAsync"]
       45 CALL                             R1 1 1
       46 SETTABLEKS                       R1 R0 K12 ["stepForwardAsync"]
       48 GETUPVAL                         R1 12
       49 SETTABLEKS                       R1 R0 K13 ["goToStartAsync"]
       51 GETUPVAL                         R1 13
       52 SETTABLEKS                       R1 R0 K14 ["resetGraphAsync"]
       54 GETUPVAL                         R1 14
       55 SETTABLEKS                       R1 R0 K15 ["switchToStateAsync"]
       57 GETUPVAL                         R1 15
       58 SETTABLEKS                       R1 R0 K16 ["playbackSpeed"]
       60 GETUPVAL                         R1 16
       61 SETTABLEKS                       R1 R0 K17 ["setPlaybackSpeedAsync"]
       63 RETURN                           R0 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K1 ["Context"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 4
       22 GETTABLEKS                       R4 R4 K2 ["useReplicatedStateListener"]
       24 LOADK                            R5 K3 ["PlayStateContext_IsScrubbing"]
       25 LOADB                            R6 0
       26 CALL                             R4 2 1
       27 GETUPVAL                         R5 4
       28 GETTABLEKS                       R5 R5 K2 ["useReplicatedStateListener"]
       30 LOADK                            R6 K4 ["PlayStateContext_IsPlaying"]
       31 GETTABLEKS                       R8 R0 K5 ["defaultPlayingState"]
       33 JUMPIFNOTEQKNIL                  R8 ; [+3]
       35 LOADB                            R7 0
       36 JUMP                             ; [+2]
       37 GETTABLEKS                       R7 R0 K5 ["defaultPlayingState"]
       39 CALL                             R5 2 1
       40 GETUPVAL                         R6 5
       41 GETTABLEKS                       R6 R6 K6 ["useConsumer"]
       43 LOADB                            R7 1
       44 CALL                             R6 1 1
       45 GETUPVAL                         R7 6
       46 GETTABLEKS                       R7 R7 K6 ["useConsumer"]
       48 LOADN                            R8 1
       49 CALL                             R7 1 1
       50 GETUPVAL                         R8 0
       51 GETTABLEKS                       R8 R8 K7 ["useRef"]
       53 LOADB                            R9 0
       54 CALL                             R8 1 1
       55 MOVE                             R9 R5
       56 JUMPIFNOT                        R9 ; [+1]
       57 NOT                              R9 R4
       58 SETTABLEKS                       R9 R8 K8 ["current"]
       60 GETUPVAL                         R9 7
       61 DUPTABLE                         R10 K15 [{"timeRange", "isAutomaticallyPlayingRef", "playbackSpeed", "defaultTime", "wrapPausedTime", "clampTimeToRange"}]
       62 GETTABLEKS                       R11 R1 K9 ["timeRange"]
       64 SETTABLEKS                       R11 R10 K9 ["timeRange"]
       66 SETTABLEKS                       R8 R10 K10 ["isAutomaticallyPlayingRef"]
       68 SETTABLEKS                       R7 R10 K11 ["playbackSpeed"]
       70 GETTABLEKS                       R11 R0 K16 ["defaultCurrentTime"]
       72 SETTABLEKS                       R11 R10 K12 ["defaultTime"]
       74 GETTABLEKS                       R11 R0 K13 ["wrapPausedTime"]
       76 SETTABLEKS                       R11 R10 K13 ["wrapPausedTime"]
       78 GETTABLEKS                       R11 R0 K14 ["clampTimeToRange"]
       80 SETTABLEKS                       R11 R10 K14 ["clampTimeToRange"]
       82 CALL                             R9 1 1
       83 GETTABLEKS                       R10 R9 K17 ["currentTime"]
       85 GETTABLEKS                       R11 R9 K18 ["currentTimeRef"]
       87 GETTABLEKS                       R12 R9 K19 ["setInitialState"]
       89 GETUPVAL                         R13 0
       90 GETTABLEKS                       R13 R13 K20 ["useCallback"]
       92 NEWCLOSURE                       R14 P0
       93 CAPTURE                          VAL R12
       94 NEWTABLE                         R15 0 1
       96 MOVE                             R16 R12
       97 SETLIST                          R15 R16 1 [1]
       99 CALL                             R13 2 1
      100 GETUPVAL                         R14 8
      101 CALL                             R14 0 1
      102 JUMPIFNOT                        R14 ; [+9]
      103 GETUPVAL                         R14 4
      104 GETTABLEKS                       R14 R14 K21 ["useReplicatedStateListenerCallback"]
      106 GETUPVAL                         R15 9
      107 GETTABLEKS                       R15 R15 K22 ["networkId"]
      109 MOVE                             R16 R13
      110 CALL                             R14 2 0
      111 JUMP                             ; [+18]
      112 GETUPVAL                         R14 9
      113 GETTABLEKS                       R14 R14 K6 ["useConsumer"]
      115 LOADNIL                          R15
      116 CALL                             R14 1 1
      117 GETUPVAL                         R15 0
      118 GETTABLEKS                       R15 R15 K23 ["useEffect"]
      120 NEWCLOSURE                       R16 P1
      121 CAPTURE                          VAL R13
      122 CAPTURE                          VAL R14
      123 NEWTABLE                         R17 0 2
      125 MOVE                             R18 R14
      126 MOVE                             R19 R13
      127 SETLIST                          R17 R18 2 [1]
      129 CALL                             R15 2 0
      130 GETUPVAL                         R14 10
      131 DUPTABLE                         R15 K29 [{"isPlaying", "currentTime", "overrideRig", "isPreviewEnabled", "previewLoopBehavior", "previewStartBehavior"}]
      132 SETTABLEKS                       R5 R15 K24 ["isPlaying"]
      134 SETTABLEKS                       R10 R15 K17 ["currentTime"]
      136 GETTABLEKS                       R17 R2 K30 ["selectedRigId"]
      138 JUMPIFNOT                        R17 ; [+8]
      139 GETTABLEKS                       R16 R3 K31 ["instanceRegistry"]
      141 GETTABLEKS                       R18 R2 K30 ["selectedRigId"]
      143 NAMECALL                         R16 R16 K32 ["idToInstance"]
      145 CALL                             R16 2 1
      146 JUMP                             ; [+1]
      147 LOADNIL                          R16
      148 SETTABLEKS                       R16 R15 K25 ["overrideRig"]
      150 GETUPVAL                         R17 8
      151 CALL                             R17 0 1
      152 JUMPIFNOT                        R17 ; [+9]
      153 MOVE                             R16 R6
      154 JUMPIFNOT                        R16 ; [+8]
      155 GETTABLEKS                       R17 R0 K33 ["isGraphPreviewEnabled"]
      157 JUMPIFNOTEQKB                    R17 FALSE ; [+2]
      159 LOADB                            R16 0 +1
      160 LOADB                            R16 1
      161 JUMP                             ; [+1]
      162 MOVE                             R16 R6
      163 SETTABLEKS                       R16 R15 K26 ["isPreviewEnabled"]
      165 GETTABLEKS                       R16 R0 K27 ["previewLoopBehavior"]
      167 SETTABLEKS                       R16 R15 K27 ["previewLoopBehavior"]
      169 GETTABLEKS                       R16 R0 K28 ["previewStartBehavior"]
      171 SETTABLEKS                       R16 R15 K28 ["previewStartBehavior"]
      173 CALL                             R14 1 2
      174 GETTABLEKS                       R16 R9 K34 ["setCurrentTime"]
      176 GETUPVAL                         R17 0
      177 GETTABLEKS                       R17 R17 K20 ["useCallback"]
      179 NEWCLOSURE                       R18 P2
      180 CAPTURE                          VAL R15
      181 CAPTURE                          VAL R12
      182 CAPTURE                          VAL R16
      183 NEWTABLE                         R19 0 3
      185 MOVE                             R20 R15
      186 MOVE                             R21 R12
      187 MOVE                             R22 R16
      188 SETLIST                          R19 R20 3 [1]
      190 CALL                             R17 2 1
      191 GETUPVAL                         R18 11
      192 JUMPIFNOT                        R18 ; [+13]
      193 GETUPVAL                         R18 12
      194 GETTABLEKS                       R18 R18 K35 ["useProducer"]
      196 MOVE                             R19 R14
      197 CALL                             R18 1 0
      198 GETUPVAL                         R18 13
      199 CALL                             R18 0 1
      200 JUMPIFNOT                        R18 ; [+5]
      201 GETUPVAL                         R18 14
      202 GETTABLEKS                       R18 R18 K35 ["useProducer"]
      204 MOVE                             R19 R17
      205 CALL                             R18 1 0
      206 GETUPVAL                         R18 4
      207 GETTABLEKS                       R18 R18 K36 ["useBoundAction"]
      209 LOADK                            R19 K37 ["PlayStateContext_ToggleIsPlayingAsync"]
      210 CALL                             R18 1 1
      211 GETUPVAL                         R19 4
      212 GETTABLEKS                       R19 R19 K36 ["useBoundAction"]
      214 LOADK                            R20 K38 ["PlayStateContext_SetCurrentTime"]
      215 CALL                             R19 1 1
      216 GETUPVAL                         R20 4
      217 GETTABLEKS                       R20 R20 K36 ["useBoundAction"]
      219 LOADK                            R21 K39 ["PlayStateContext_IncrementIsScrubbing"]
      220 CALL                             R20 1 1
      221 GETUPVAL                         R21 15
      222 GETTABLEKS                       R21 R21 K6 ["useConsumer"]
      224 CALL                             R21 0 1
      225 GETUPVAL                         R22 16
      226 GETTABLEKS                       R22 R22 K6 ["useConsumer"]
      228 CALL                             R22 0 1
      229 GETUPVAL                         R24 8
      230 CALL                             R24 0 1
      231 JUMPIFNOT                        R24 ; [+5]
      232 GETUPVAL                         R23 17
      233 GETTABLEKS                       R23 R23 K6 ["useConsumer"]
      235 CALL                             R23 0 1
      236 JUMP                             ; [+3]
      237 GETUPVAL                         R23 18
      238 GETTABLEKS                       R23 R23 K40 ["setIsPlayingAsync"]
      240 GETUPVAL                         R25 8
      241 CALL                             R25 0 1
      242 JUMPIFNOT                        R25 ; [+5]
      243 GETUPVAL                         R24 19
      244 GETTABLEKS                       R24 R24 K6 ["useConsumer"]
      246 CALL                             R24 0 1
      247 JUMP                             ; [+3]
      248 GETUPVAL                         R24 18
      249 GETTABLEKS                       R24 R24 K41 ["setIsPreviewEnabledAsync"]
      251 GETTABLEKS                       R25 R1 K9 ["timeRange"]
      253 GETTABLEKS                       R25 R25 K42 ["Min"]
      255 GETUPVAL                         R26 0
      256 GETTABLEKS                       R26 R26 K20 ["useCallback"]
      258 NEWCLOSURE                       R27 P3
      259 CAPTURE                          VAL R19
      260 CAPTURE                          VAL R25
      261 NEWTABLE                         R28 0 2
      263 MOVE                             R29 R19
      264 MOVE                             R30 R25
      265 SETLIST                          R28 R29 2 [1]
      267 CALL                             R26 2 1
      268 GETUPVAL                         R27 0
      269 GETTABLEKS                       R27 R27 K43 ["useMemo"]
      271 NEWCLOSURE                       R28 P4
      272 CAPTURE                          VAL R18
      273 CAPTURE                          VAL R23
      274 CAPTURE                          VAL R19
      275 CAPTURE                          VAL R20
      276 CAPTURE                          VAL R22
      277 CAPTURE                          VAL R24
      278 CAPTURE                          VAL R5
      279 CAPTURE                          VAL R6
      280 CAPTURE                          VAL R10
      281 CAPTURE                          VAL R11
      282 CAPTURE                          VAL R4
      283 CAPTURE                          UPVAL U20
      284 CAPTURE                          VAL R26
      285 CAPTURE                          VAL R14
      286 CAPTURE                          VAL R17
      287 CAPTURE                          VAL R7
      288 CAPTURE                          VAL R21
      289 NEWTABLE                         R29 0 16
      291 MOVE                             R30 R18
      292 MOVE                             R31 R23
      293 MOVE                             R32 R24
      294 MOVE                             R33 R26
      295 MOVE                             R34 R11
      296 MOVE                             R35 R19
      297 MOVE                             R36 R20
      298 MOVE                             R37 R22
      299 MOVE                             R38 R6
      300 MOVE                             R39 R5
      301 MOVE                             R40 R10
      302 MOVE                             R41 R4
      303 MOVE                             R42 R7
      304 MOVE                             R43 R21
      305 MOVE                             R44 R14
      306 MOVE                             R45 R17
      307 SETLIST                          R29 R30 16 [1]
      309 CALL                             R27 2 1
      310 GETUPVAL                         R28 0
      311 GETTABLEKS                       R28 R28 K44 ["createElement"]
      313 GETUPVAL                         R29 21
      314 GETTABLEKS                       R29 R29 K45 ["Provider"]
      316 DUPTABLE                         R30 K47 [{"value"}]
      317 SETTABLEKS                       R27 R30 K46 ["value"]
      319 GETTABLEKS                       R31 R0 K48 ["children"]
      321 CALL                             R28 3 -1
      322 RETURN                           R28 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["InstanceRegistryContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Util"]
       18 GETTABLEKS                       R3 R3 K9 ["Networking"]
       20 GETTABLEKS                       R3 R3 K10 ["NetworkUtils"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Contexts"]
       27 GETTABLEKS                       R4 R4 K11 ["PlayStateContext"]
       29 GETTABLEKS                       R4 R4 K12 ["Enums"]
       31 GETTABLEKS                       R4 R4 K13 ["PreviewLoopBehavior"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Contexts"]
       38 GETTABLEKS                       R5 R5 K11 ["PlayStateContext"]
       40 GETTABLEKS                       R5 R5 K12 ["Enums"]
       42 GETTABLEKS                       R5 R5 K14 ["PreviewStartBehavior"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K15 ["Parent"]
       49 GETTABLEKS                       R6 R6 K16 ["React"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K15 ["Parent"]
       56 GETTABLEKS                       R7 R7 K17 ["ReactUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Contexts"]
       63 GETTABLEKS                       R8 R8 K18 ["RigListContext"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Contexts"]
       70 GETTABLEKS                       R9 R9 K19 ["TimeRangeContext"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K20 ["Flags"]
       77 GETTABLEKS                       R10 R10 K21 ["getFFlagAnimGraphUI_SwitchToState"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K20 ["Flags"]
       84 GETTABLEKS                       R11 R11 K22 ["getFFlagAnimationEditorPluginUI"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K6 ["Contexts"]
       91 GETTABLEKS                       R12 R12 K11 ["PlayStateContext"]
       93 GETTABLEKS                       R12 R12 K23 ["usePlayedCurrentTime"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETTABLEKS                       R13 R0 K6 ["Contexts"]
      100 GETTABLEKS                       R13 R13 K11 ["PlayStateContext"]
      102 GETTABLEKS                       R13 R13 K24 ["usePreviewPlayback"]
      104 CALL                             R12 1 1
      105 GETIMPORT                        R13 K26 [game]
      107 LOADK                            R15 K27 ["AnimGraphResetAPI"]
      108 NAMECALL                         R13 R13 K28 ["GetEngineFeature"]
      110 CALL                             R13 2 1
      111 DUPTABLE                         R14 K33 [{["IS_PLAYING"] = "PlayStateContext_IsPlaying", ["IS_SCRUBBING"] = "PlayStateContext_IsScrubbing"}]
      112 DUPTABLE                         R15 K44 [{["TOGGLE_IS_PLAYING_ASYNC"] = "PlayStateContext_ToggleIsPlayingAsync", ["SET_CURRENT_TIME_ASYNC"] = "PlayStateContext_SetCurrentTime", ["INCREMENT_IS_SCRUBBING_ASYNC"] = "PlayStateContext_IncrementIsScrubbing", ["STEP_BACK_ASYNC"] = "PlayStateContext_StepBack", ["STEP_FORWARD_ASYNC"] = "PlayStateContext_StepForward"}]
      113 DUPTABLE                         R16 K67 [{["isPreviewEnabled"] = True, ["isPlaying"] = False, ["isScrubbing"] = False, ["toggleIsPlayingAsync"], ["setIsPlayingAsync"], ["stepBackAsync"], ["stepForwardAsync"], ["goToStartAsync"], ["resetGraphAsync"], ["switchToStateAsync"], ["setCurrentTimeAsync"], ["incrementIsScrubbingAsync"], ["toggleIsPreviewEnabledAsync"], ["setIsPreviewEnabledAsync"], ["currentTime"] = 0, ["currentTimeRef"], ["playbackSpeed"] = 1, ["setPlaybackSpeedAsync"]}]
      114 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      116 LOADK                            R18 K50 ["toggleIsPlayingAsync"]
      117 CALL                             R17 1 1
      118 SETTABLEKS                       R17 R16 K50 ["toggleIsPlayingAsync"]
      120 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      122 LOADK                            R18 K51 ["setIsPlayingAsync"]
      123 CALL                             R17 1 1
      124 SETTABLEKS                       R17 R16 K51 ["setIsPlayingAsync"]
      126 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      128 LOADK                            R18 K52 ["stepBackAsync"]
      129 CALL                             R17 1 1
      130 SETTABLEKS                       R17 R16 K52 ["stepBackAsync"]
      132 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      134 LOADK                            R18 K53 ["stepForwardAsync"]
      135 CALL                             R17 1 1
      136 SETTABLEKS                       R17 R16 K53 ["stepForwardAsync"]
      138 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      140 LOADK                            R18 K54 ["goToStartAsync"]
      141 CALL                             R17 1 1
      142 SETTABLEKS                       R17 R16 K54 ["goToStartAsync"]
      144 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      146 LOADK                            R18 K55 ["resetGraphAsync"]
      147 CALL                             R17 1 1
      148 SETTABLEKS                       R17 R16 K55 ["resetGraphAsync"]
      150 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      152 LOADK                            R18 K56 ["switchToStateAsync"]
      153 CALL                             R17 1 1
      154 SETTABLEKS                       R17 R16 K56 ["switchToStateAsync"]
      156 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      158 LOADK                            R18 K57 ["setCurrentTimeAsync"]
      159 CALL                             R17 1 1
      160 SETTABLEKS                       R17 R16 K57 ["setCurrentTimeAsync"]
      162 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      164 LOADK                            R18 K58 ["incrementIsScrubbingAsync"]
      165 CALL                             R17 1 1
      166 SETTABLEKS                       R17 R16 K58 ["incrementIsScrubbingAsync"]
      168 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      170 LOADK                            R18 K59 ["toggleIsPreviewEnabledAsync"]
      171 CALL                             R17 1 1
      172 SETTABLEKS                       R17 R16 K59 ["toggleIsPreviewEnabledAsync"]
      174 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      176 LOADK                            R18 K60 ["setIsPreviewEnabledAsync"]
      177 CALL                             R17 1 1
      178 SETTABLEKS                       R17 R16 K60 ["setIsPreviewEnabledAsync"]
      180 DUPTABLE                         R17 K70 [{["current"] = 0}]
      181 SETTABLEKS                       R17 R16 K63 ["currentTimeRef"]
      183 GETTABLEKS                       R17 R6 K68 ["createUnimplemented"]
      185 LOADK                            R18 K66 ["setPlaybackSpeedAsync"]
      186 CALL                             R17 1 1
      187 SETTABLEKS                       R17 R16 K66 ["setPlaybackSpeedAsync"]
      189 GETTABLEKS                       R17 R5 K71 ["createContext"]
      191 MOVE                             R18 R16
      192 CALL                             R17 1 1
      193 GETTABLEKS                       R18 R2 K72 ["createBoundAction"]
      195 LOADK                            R19 K73 ["PlayStateContext_SetIsPlayingAsync"]
      196 CALL                             R18 1 1
      197 GETTABLEKS                       R19 R2 K72 ["createBoundAction"]
      199 LOADK                            R20 K74 ["PlayStateContext_SetIsPreviewEnabledAsync"]
      200 CALL                             R19 1 1
      201 GETTABLEKS                       R20 R2 K72 ["createBoundAction"]
      203 LOADK                            R21 K75 ["PlayStateContext_SetPlaybackSpeed"]
      204 CALL                             R20 1 1
      205 GETTABLEKS                       R21 R2 K72 ["createBoundAction"]
      207 LOADK                            R22 K76 ["PlayStateContext_ToggleIsPreviewEnabledAsync"]
      208 CALL                             R21 1 1
      209 GETTABLEKS                       R22 R2 K72 ["createBoundAction"]
      211 LOADK                            R23 K77 ["PlayStateContext_ResetGraph"]
      212 DUPTABLE                         R24 K79 [{["sendToAll"] = True}]
      213 CALL                             R22 2 1
      214 GETTABLEKS                       R23 R2 K72 ["createBoundAction"]
      216 LOADK                            R24 K80 ["PlayStateContext_SwitchToState"]
      217 DUPTABLE                         R25 K79 [{["sendToAll"] = True}]
      218 CALL                             R23 2 1
      219 GETTABLEKS                       R24 R2 K81 ["createReplicatedState"]
      221 LOADK                            R25 K82 ["PlayStateContext_PlaybackSpeed"]
      222 CALL                             R24 1 1
      223 GETTABLEKS                       R25 R2 K81 ["createReplicatedState"]
      225 LOADK                            R26 K83 ["PlayStateContext_PlayedCurrentTimeInitialState"]
      226 CALL                             R25 1 1
      227 GETTABLEKS                       R26 R2 K81 ["createReplicatedState"]
      229 LOADK                            R27 K84 ["PlayStateContext_IsPreviewEnabled"]
      230 CALL                             R26 1 1
      231 DUPCLOSURE                       R27 K85 [PROTO_12]
      232 CAPTURE                          VAL R5
      233 CAPTURE                          VAL R8
      234 CAPTURE                          VAL R6
      235 CAPTURE                          VAL R20
      236 CAPTURE                          VAL R24
      237 CAPTURE                          VAL R11
      238 CAPTURE                          VAL R12
      239 CAPTURE                          VAL R10
      240 CAPTURE                          VAL R13
      241 CAPTURE                          VAL R22
      242 CAPTURE                          VAL R9
      243 CAPTURE                          VAL R23
      244 CAPTURE                          VAL R2
      245 CAPTURE                          VAL R26
      246 CAPTURE                          VAL R25
      247 CAPTURE                          VAL R21
      248 CAPTURE                          VAL R18
      249 CAPTURE                          VAL R19
      250 CAPTURE                          VAL R17
      251 DUPCLOSURE                       R28 K86 [PROTO_18]
      252 CAPTURE                          VAL R5
      253 CAPTURE                          VAL R8
      254 CAPTURE                          VAL R7
      255 CAPTURE                          VAL R1
      256 CAPTURE                          VAL R2
      257 CAPTURE                          VAL R26
      258 CAPTURE                          VAL R24
      259 CAPTURE                          VAL R11
      260 CAPTURE                          VAL R10
      261 CAPTURE                          VAL R25
      262 CAPTURE                          VAL R12
      263 CAPTURE                          VAL R13
      264 CAPTURE                          VAL R22
      265 CAPTURE                          VAL R9
      266 CAPTURE                          VAL R23
      267 CAPTURE                          VAL R20
      268 CAPTURE                          VAL R21
      269 CAPTURE                          VAL R18
      270 CAPTURE                          VAL R16
      271 CAPTURE                          VAL R19
      272 CAPTURE                          VAL R6
      273 CAPTURE                          VAL R17
      274 DUPTABLE                         R29 K90 [{"Context", "EditableDataModelProvider", "UIDataModelProvider"}]
      275 SETTABLEKS                       R17 R29 K87 ["Context"]
      277 SETTABLEKS                       R28 R29 K88 ["EditableDataModelProvider"]
      279 SETTABLEKS                       R27 R29 K89 ["UIDataModelProvider"]
      281 RETURN                           R29 1
