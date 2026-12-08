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
      177 DUPTABLE                         R22 K26 [{"isPlaying", "currentTime", "isPreviewEnabled"}]
      178 GETTABLEKS                       R23 R5 K7 ["enabled"]
      180 SETTABLEKS                       R23 R22 K24 ["isPlaying"]
      182 SETTABLEKS                       R12 R22 K17 ["currentTime"]
      184 GETUPVAL                         R24 7
      185 CALL                             R24 0 1
      186 JUMPIFNOT                        R24 ; [+10]
      187 GETTABLEKS                       R23 R6 K7 ["enabled"]
      189 JUMPIFNOT                        R23 ; [+9]
      190 GETTABLEKS                       R24 R0 K27 ["isGraphPreviewEnabled"]
      192 JUMPIFNOTEQKB                    R24 FALSE ; [+2]
      194 LOADB                            R23 0 +1
      195 LOADB                            R23 1
      196 JUMP                             ; [+2]
      197 GETTABLEKS                       R23 R6 K7 ["enabled"]
      199 SETTABLEKS                       R23 R22 K25 ["isPreviewEnabled"]
      201 CALL                             R21 1 2
      202 GETUPVAL                         R24 8
      203 JUMPIFNOT                        R24 ; [+5]
      204 GETUPVAL                         R23 9
      205 GETTABLEKS                       R23 R23 K28 ["useConsumer"]
      207 CALL                             R23 0 1
      208 JUMP                             ; [+1]
      209 LOADNIL                          R23
      210 GETUPVAL                         R24 0
      211 GETTABLEKS                       R24 R24 K21 ["useCallback"]
      213 NEWCLOSURE                       R25 P6
      214 CAPTURE                          UPVAL U8
      215 CAPTURE                          VAL R21
      216 CAPTURE                          VAL R23
      217 NEWTABLE                         R26 0 2
      219 MOVE                             R27 R21
      220 MOVE                             R28 R23
      221 SETLIST                          R26 R27 2 [1]
      223 CALL                             R24 2 1
      224 GETUPVAL                         R26 8
      225 JUMPIFNOT                        R26 ; [+8]
      226 GETUPVAL                         R26 10
      227 CALL                             R26 0 1
      228 JUMPIFNOT                        R26 ; [+5]
      229 GETUPVAL                         R25 11
      230 GETTABLEKS                       R25 R25 K28 ["useConsumer"]
      232 CALL                             R25 0 1
      233 JUMP                             ; [+1]
      234 LOADNIL                          R25
      235 GETUPVAL                         R26 0
      236 GETTABLEKS                       R26 R26 K21 ["useCallback"]
      238 NEWCLOSURE                       R27 P7
      239 CAPTURE                          VAL R25
      240 CAPTURE                          VAL R22
      241 CAPTURE                          VAL R14
      242 NEWTABLE                         R28 0 3
      244 MOVE                             R29 R22
      245 MOVE                             R30 R14
      246 MOVE                             R31 R25
      247 SETLIST                          R28 R29 3 [1]
      249 CALL                             R26 2 1
      250 GETUPVAL                         R27 12
      251 GETTABLEKS                       R27 R27 K29 ["useReplicatedState"]
      253 LOADK                            R28 K30 ["PlayStateContext_IsPlaying"]
      254 GETTABLEKS                       R29 R5 K7 ["enabled"]
      256 CALL                             R27 2 0
      257 GETUPVAL                         R27 13
      258 GETTABLEKS                       R27 R27 K6 ["useProducer"]
      260 GETTABLEKS                       R28 R6 K7 ["enabled"]
      262 CALL                             R27 1 0
      263 GETUPVAL                         R27 14
      264 GETTABLEKS                       R27 R27 K6 ["useProducer"]
      266 GETTABLEKS                       R28 R11 K31 ["initialState"]
      268 CALL                             R27 1 0
      269 GETUPVAL                         R27 12
      270 GETTABLEKS                       R27 R27 K29 ["useReplicatedState"]
      272 LOADK                            R28 K32 ["PlayStateContext_IsScrubbing"]
      273 MOVE                             R29 R7
      274 CALL                             R27 2 0
      275 GETUPVAL                         R27 12
      276 GETTABLEKS                       R27 R27 K33 ["useBoundAction"]
      278 LOADK                            R28 K34 ["PlayStateContext_ToggleIsPlayingAsync"]
      279 GETTABLEKS                       R29 R5 K35 ["toggle"]
      281 CALL                             R27 2 0
      282 GETUPVAL                         R27 12
      283 GETTABLEKS                       R27 R27 K33 ["useBoundAction"]
      285 LOADK                            R28 K36 ["PlayStateContext_IncrementIsScrubbing"]
      286 MOVE                             R29 R16
      287 CALL                             R27 2 0
      288 GETUPVAL                         R27 0
      289 GETTABLEKS                       R27 R27 K21 ["useCallback"]
      291 NEWCLOSURE                       R28 P8
      292 CAPTURE                          VAL R14
      293 NEWTABLE                         R29 0 1
      295 MOVE                             R30 R14
      296 SETLIST                          R29 R30 1 [1]
      298 CALL                             R27 2 1
      299 GETUPVAL                         R28 12
      300 GETTABLEKS                       R28 R28 K33 ["useBoundAction"]
      302 LOADK                            R29 K37 ["PlayStateContext_SetCurrentTime"]
      303 MOVE                             R30 R27
      304 CALL                             R28 2 0
      305 GETUPVAL                         R28 15
      306 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      308 GETTABLEKS                       R29 R6 K35 ["toggle"]
      310 CALL                             R28 1 0
      311 GETUPVAL                         R28 7
      312 CALL                             R28 0 1
      313 JUMPIFNOT                        R28 ; [+12]
      314 GETUPVAL                         R28 16
      315 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      317 GETTABLEKS                       R29 R5 K38 ["set"]
      319 CALL                             R28 1 0
      320 GETUPVAL                         R28 17
      321 GETTABLEKS                       R28 R28 K6 ["useProducer"]
      323 GETTABLEKS                       R29 R6 K38 ["set"]
      325 CALL                             R28 1 0
      326 GETUPVAL                         R28 0
      327 GETTABLEKS                       R28 R28 K39 ["useMemo"]
      329 NEWCLOSURE                       R29 P9
      330 CAPTURE                          VAL R5
      331 CAPTURE                          VAL R6
      332 CAPTURE                          VAL R14
      333 CAPTURE                          VAL R16
      334 CAPTURE                          VAL R9
      335 CAPTURE                          VAL R18
      336 CAPTURE                          VAL R17
      337 CAPTURE                          VAL R19
      338 CAPTURE                          VAL R24
      339 CAPTURE                          VAL R26
      340 CAPTURE                          VAL R12
      341 CAPTURE                          VAL R13
      342 CAPTURE                          VAL R7
      343 CAPTURE                          VAL R8
      344 NEWTABLE                         R30 0 18
      346 GETTABLEKS                       R31 R5 K35 ["toggle"]
      348 GETTABLEKS                       R32 R5 K38 ["set"]
      350 MOVE                             R33 R14
      351 MOVE                             R34 R16
      352 MOVE                             R35 R9
      353 MOVE                             R36 R18
      354 MOVE                             R37 R17
      355 MOVE                             R38 R19
      356 MOVE                             R39 R24
      357 MOVE                             R40 R26
      358 GETTABLEKS                       R41 R5 K7 ["enabled"]
      360 MOVE                             R42 R12
      361 MOVE                             R43 R13
      362 MOVE                             R44 R7
      363 MOVE                             R45 R8
      364 GETTABLEKS                       R46 R6 K35 ["toggle"]
      366 SETLIST                          R30 R31 16 [1]
      368 GETTABLEKS                       R31 R6 K38 ["set"]
      370 GETTABLEKS                       R32 R6 K7 ["enabled"]
      372 SETLIST                          R30 R31 2 [17]
      374 CALL                             R28 2 1
      375 GETUPVAL                         R29 0
      376 GETTABLEKS                       R29 R29 K40 ["createElement"]
      378 GETUPVAL                         R30 18
      379 GETTABLEKS                       R30 R30 K41 ["Provider"]
      381 DUPTABLE                         R31 K43 [{"value"}]
      382 SETTABLEKS                       R28 R31 K42 ["value"]
      384 GETTABLEKS                       R32 R0 K44 ["children"]
      386 CALL                             R29 3 -1
      387 RETURN                           R29 -1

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
      131 DUPTABLE                         R15 K27 [{"isPlaying", "currentTime", "overrideRig", "isPreviewEnabled"}]
      132 SETTABLEKS                       R5 R15 K24 ["isPlaying"]
      134 SETTABLEKS                       R10 R15 K17 ["currentTime"]
      136 GETTABLEKS                       R17 R2 K28 ["selectedRigId"]
      138 JUMPIFNOT                        R17 ; [+8]
      139 GETTABLEKS                       R16 R3 K29 ["instanceRegistry"]
      141 GETTABLEKS                       R18 R2 K28 ["selectedRigId"]
      143 NAMECALL                         R16 R16 K30 ["idToInstance"]
      145 CALL                             R16 2 1
      146 JUMP                             ; [+1]
      147 LOADNIL                          R16
      148 SETTABLEKS                       R16 R15 K25 ["overrideRig"]
      150 GETUPVAL                         R17 8
      151 CALL                             R17 0 1
      152 JUMPIFNOT                        R17 ; [+9]
      153 MOVE                             R16 R6
      154 JUMPIFNOT                        R16 ; [+8]
      155 GETTABLEKS                       R17 R0 K31 ["isGraphPreviewEnabled"]
      157 JUMPIFNOTEQKB                    R17 FALSE ; [+2]
      159 LOADB                            R16 0 +1
      160 LOADB                            R16 1
      161 JUMP                             ; [+1]
      162 MOVE                             R16 R6
      163 SETTABLEKS                       R16 R15 K26 ["isPreviewEnabled"]
      165 CALL                             R14 1 2
      166 GETTABLEKS                       R16 R9 K32 ["setCurrentTime"]
      168 GETUPVAL                         R17 0
      169 GETTABLEKS                       R17 R17 K20 ["useCallback"]
      171 NEWCLOSURE                       R18 P2
      172 CAPTURE                          VAL R15
      173 CAPTURE                          VAL R12
      174 CAPTURE                          VAL R16
      175 NEWTABLE                         R19 0 3
      177 MOVE                             R20 R15
      178 MOVE                             R21 R12
      179 MOVE                             R22 R16
      180 SETLIST                          R19 R20 3 [1]
      182 CALL                             R17 2 1
      183 GETUPVAL                         R18 11
      184 JUMPIFNOT                        R18 ; [+13]
      185 GETUPVAL                         R18 12
      186 GETTABLEKS                       R18 R18 K33 ["useProducer"]
      188 MOVE                             R19 R14
      189 CALL                             R18 1 0
      190 GETUPVAL                         R18 13
      191 CALL                             R18 0 1
      192 JUMPIFNOT                        R18 ; [+5]
      193 GETUPVAL                         R18 14
      194 GETTABLEKS                       R18 R18 K33 ["useProducer"]
      196 MOVE                             R19 R17
      197 CALL                             R18 1 0
      198 GETUPVAL                         R18 4
      199 GETTABLEKS                       R18 R18 K34 ["useBoundAction"]
      201 LOADK                            R19 K35 ["PlayStateContext_ToggleIsPlayingAsync"]
      202 CALL                             R18 1 1
      203 GETUPVAL                         R19 4
      204 GETTABLEKS                       R19 R19 K34 ["useBoundAction"]
      206 LOADK                            R20 K36 ["PlayStateContext_SetCurrentTime"]
      207 CALL                             R19 1 1
      208 GETUPVAL                         R20 4
      209 GETTABLEKS                       R20 R20 K34 ["useBoundAction"]
      211 LOADK                            R21 K37 ["PlayStateContext_IncrementIsScrubbing"]
      212 CALL                             R20 1 1
      213 GETUPVAL                         R21 15
      214 GETTABLEKS                       R21 R21 K6 ["useConsumer"]
      216 CALL                             R21 0 1
      217 GETUPVAL                         R22 16
      218 GETTABLEKS                       R22 R22 K6 ["useConsumer"]
      220 CALL                             R22 0 1
      221 GETUPVAL                         R24 8
      222 CALL                             R24 0 1
      223 JUMPIFNOT                        R24 ; [+5]
      224 GETUPVAL                         R23 17
      225 GETTABLEKS                       R23 R23 K6 ["useConsumer"]
      227 CALL                             R23 0 1
      228 JUMP                             ; [+3]
      229 GETUPVAL                         R23 18
      230 GETTABLEKS                       R23 R23 K38 ["setIsPlayingAsync"]
      232 GETUPVAL                         R25 8
      233 CALL                             R25 0 1
      234 JUMPIFNOT                        R25 ; [+5]
      235 GETUPVAL                         R24 19
      236 GETTABLEKS                       R24 R24 K6 ["useConsumer"]
      238 CALL                             R24 0 1
      239 JUMP                             ; [+3]
      240 GETUPVAL                         R24 18
      241 GETTABLEKS                       R24 R24 K39 ["setIsPreviewEnabledAsync"]
      243 GETTABLEKS                       R25 R1 K9 ["timeRange"]
      245 GETTABLEKS                       R25 R25 K40 ["Min"]
      247 GETUPVAL                         R26 0
      248 GETTABLEKS                       R26 R26 K20 ["useCallback"]
      250 NEWCLOSURE                       R27 P3
      251 CAPTURE                          VAL R19
      252 CAPTURE                          VAL R25
      253 NEWTABLE                         R28 0 2
      255 MOVE                             R29 R19
      256 MOVE                             R30 R25
      257 SETLIST                          R28 R29 2 [1]
      259 CALL                             R26 2 1
      260 GETUPVAL                         R27 0
      261 GETTABLEKS                       R27 R27 K41 ["useMemo"]
      263 NEWCLOSURE                       R28 P4
      264 CAPTURE                          VAL R18
      265 CAPTURE                          VAL R23
      266 CAPTURE                          VAL R19
      267 CAPTURE                          VAL R20
      268 CAPTURE                          VAL R22
      269 CAPTURE                          VAL R24
      270 CAPTURE                          VAL R5
      271 CAPTURE                          VAL R6
      272 CAPTURE                          VAL R10
      273 CAPTURE                          VAL R11
      274 CAPTURE                          VAL R4
      275 CAPTURE                          UPVAL U20
      276 CAPTURE                          VAL R26
      277 CAPTURE                          VAL R14
      278 CAPTURE                          VAL R17
      279 CAPTURE                          VAL R7
      280 CAPTURE                          VAL R21
      281 NEWTABLE                         R29 0 16
      283 MOVE                             R30 R18
      284 MOVE                             R31 R23
      285 MOVE                             R32 R24
      286 MOVE                             R33 R26
      287 MOVE                             R34 R11
      288 MOVE                             R35 R19
      289 MOVE                             R36 R20
      290 MOVE                             R37 R22
      291 MOVE                             R38 R6
      292 MOVE                             R39 R5
      293 MOVE                             R40 R10
      294 MOVE                             R41 R4
      295 MOVE                             R42 R7
      296 MOVE                             R43 R21
      297 MOVE                             R44 R14
      298 MOVE                             R45 R17
      299 SETLIST                          R29 R30 16 [1]
      301 CALL                             R27 2 1
      302 GETUPVAL                         R28 0
      303 GETTABLEKS                       R28 R28 K42 ["createElement"]
      305 GETUPVAL                         R29 21
      306 GETTABLEKS                       R29 R29 K43 ["Provider"]
      308 DUPTABLE                         R30 K45 [{"value"}]
      309 SETTABLEKS                       R27 R30 K44 ["value"]
      311 GETTABLEKS                       R31 R0 K46 ["children"]
      313 CALL                             R28 3 -1
      314 RETURN                           R28 -1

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
       25 GETTABLEKS                       R4 R0 K11 ["Parent"]
       27 GETTABLEKS                       R4 R4 K12 ["React"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K11 ["Parent"]
       34 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K6 ["Contexts"]
       41 GETTABLEKS                       R6 R6 K14 ["RigListContext"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Contexts"]
       48 GETTABLEKS                       R7 R7 K15 ["TimeRangeContext"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K16 ["Flags"]
       55 GETTABLEKS                       R8 R8 K17 ["getFFlagAnimGraphUI_SwitchToState"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K16 ["Flags"]
       62 GETTABLEKS                       R9 R9 K18 ["getFFlagAnimationEditorPluginUI"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K6 ["Contexts"]
       69 GETTABLEKS                       R10 R10 K19 ["PlayStateContext"]
       71 GETTABLEKS                       R10 R10 K20 ["usePlayedCurrentTime"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K6 ["Contexts"]
       78 GETTABLEKS                       R11 R11 K19 ["PlayStateContext"]
       80 GETTABLEKS                       R11 R11 K21 ["usePreviewPlayback"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K23 [game]
       85 LOADK                            R13 K24 ["AnimGraphResetAPI"]
       86 NAMECALL                         R11 R11 K25 ["GetEngineFeature"]
       88 CALL                             R11 2 1
       89 DUPTABLE                         R12 K30 [{["IS_PLAYING"] = "PlayStateContext_IsPlaying", ["IS_SCRUBBING"] = "PlayStateContext_IsScrubbing"}]
       90 DUPTABLE                         R13 K41 [{["TOGGLE_IS_PLAYING_ASYNC"] = "PlayStateContext_ToggleIsPlayingAsync", ["SET_CURRENT_TIME_ASYNC"] = "PlayStateContext_SetCurrentTime", ["INCREMENT_IS_SCRUBBING_ASYNC"] = "PlayStateContext_IncrementIsScrubbing", ["STEP_BACK_ASYNC"] = "PlayStateContext_StepBack", ["STEP_FORWARD_ASYNC"] = "PlayStateContext_StepForward"}]
       91 DUPTABLE                         R14 K64 [{["isPreviewEnabled"] = True, ["isPlaying"] = False, ["isScrubbing"] = False, ["toggleIsPlayingAsync"], ["setIsPlayingAsync"], ["stepBackAsync"], ["stepForwardAsync"], ["goToStartAsync"], ["resetGraphAsync"], ["switchToStateAsync"], ["setCurrentTimeAsync"], ["incrementIsScrubbingAsync"], ["toggleIsPreviewEnabledAsync"], ["setIsPreviewEnabledAsync"], ["currentTime"] = 0, ["currentTimeRef"], ["playbackSpeed"] = 1, ["setPlaybackSpeedAsync"]}]
       92 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
       94 LOADK                            R16 K47 ["toggleIsPlayingAsync"]
       95 CALL                             R15 1 1
       96 SETTABLEKS                       R15 R14 K47 ["toggleIsPlayingAsync"]
       98 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      100 LOADK                            R16 K48 ["setIsPlayingAsync"]
      101 CALL                             R15 1 1
      102 SETTABLEKS                       R15 R14 K48 ["setIsPlayingAsync"]
      104 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      106 LOADK                            R16 K49 ["stepBackAsync"]
      107 CALL                             R15 1 1
      108 SETTABLEKS                       R15 R14 K49 ["stepBackAsync"]
      110 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      112 LOADK                            R16 K50 ["stepForwardAsync"]
      113 CALL                             R15 1 1
      114 SETTABLEKS                       R15 R14 K50 ["stepForwardAsync"]
      116 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      118 LOADK                            R16 K51 ["goToStartAsync"]
      119 CALL                             R15 1 1
      120 SETTABLEKS                       R15 R14 K51 ["goToStartAsync"]
      122 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      124 LOADK                            R16 K52 ["resetGraphAsync"]
      125 CALL                             R15 1 1
      126 SETTABLEKS                       R15 R14 K52 ["resetGraphAsync"]
      128 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      130 LOADK                            R16 K53 ["switchToStateAsync"]
      131 CALL                             R15 1 1
      132 SETTABLEKS                       R15 R14 K53 ["switchToStateAsync"]
      134 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      136 LOADK                            R16 K54 ["setCurrentTimeAsync"]
      137 CALL                             R15 1 1
      138 SETTABLEKS                       R15 R14 K54 ["setCurrentTimeAsync"]
      140 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      142 LOADK                            R16 K55 ["incrementIsScrubbingAsync"]
      143 CALL                             R15 1 1
      144 SETTABLEKS                       R15 R14 K55 ["incrementIsScrubbingAsync"]
      146 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      148 LOADK                            R16 K56 ["toggleIsPreviewEnabledAsync"]
      149 CALL                             R15 1 1
      150 SETTABLEKS                       R15 R14 K56 ["toggleIsPreviewEnabledAsync"]
      152 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      154 LOADK                            R16 K57 ["setIsPreviewEnabledAsync"]
      155 CALL                             R15 1 1
      156 SETTABLEKS                       R15 R14 K57 ["setIsPreviewEnabledAsync"]
      158 DUPTABLE                         R15 K67 [{["current"] = 0}]
      159 SETTABLEKS                       R15 R14 K60 ["currentTimeRef"]
      161 GETTABLEKS                       R15 R4 K65 ["createUnimplemented"]
      163 LOADK                            R16 K63 ["setPlaybackSpeedAsync"]
      164 CALL                             R15 1 1
      165 SETTABLEKS                       R15 R14 K63 ["setPlaybackSpeedAsync"]
      167 GETTABLEKS                       R15 R3 K68 ["createContext"]
      169 MOVE                             R16 R14
      170 CALL                             R15 1 1
      171 GETTABLEKS                       R16 R2 K69 ["createBoundAction"]
      173 LOADK                            R17 K70 ["PlayStateContext_SetIsPlayingAsync"]
      174 CALL                             R16 1 1
      175 GETTABLEKS                       R17 R2 K69 ["createBoundAction"]
      177 LOADK                            R18 K71 ["PlayStateContext_SetIsPreviewEnabledAsync"]
      178 CALL                             R17 1 1
      179 GETTABLEKS                       R18 R2 K69 ["createBoundAction"]
      181 LOADK                            R19 K72 ["PlayStateContext_SetPlaybackSpeed"]
      182 CALL                             R18 1 1
      183 GETTABLEKS                       R19 R2 K69 ["createBoundAction"]
      185 LOADK                            R20 K73 ["PlayStateContext_ToggleIsPreviewEnabledAsync"]
      186 CALL                             R19 1 1
      187 GETTABLEKS                       R20 R2 K69 ["createBoundAction"]
      189 LOADK                            R21 K74 ["PlayStateContext_ResetGraph"]
      190 DUPTABLE                         R22 K76 [{["sendToAll"] = True}]
      191 CALL                             R20 2 1
      192 GETTABLEKS                       R21 R2 K69 ["createBoundAction"]
      194 LOADK                            R22 K77 ["PlayStateContext_SwitchToState"]
      195 DUPTABLE                         R23 K76 [{["sendToAll"] = True}]
      196 CALL                             R21 2 1
      197 GETTABLEKS                       R22 R2 K78 ["createReplicatedState"]
      199 LOADK                            R23 K79 ["PlayStateContext_PlaybackSpeed"]
      200 CALL                             R22 1 1
      201 GETTABLEKS                       R23 R2 K78 ["createReplicatedState"]
      203 LOADK                            R24 K80 ["PlayStateContext_PlayedCurrentTimeInitialState"]
      204 CALL                             R23 1 1
      205 GETTABLEKS                       R24 R2 K78 ["createReplicatedState"]
      207 LOADK                            R25 K81 ["PlayStateContext_IsPreviewEnabled"]
      208 CALL                             R24 1 1
      209 DUPCLOSURE                       R25 K82 [PROTO_12]
      210 CAPTURE                          VAL R3
      211 CAPTURE                          VAL R6
      212 CAPTURE                          VAL R4
      213 CAPTURE                          VAL R18
      214 CAPTURE                          VAL R22
      215 CAPTURE                          VAL R9
      216 CAPTURE                          VAL R10
      217 CAPTURE                          VAL R8
      218 CAPTURE                          VAL R11
      219 CAPTURE                          VAL R20
      220 CAPTURE                          VAL R7
      221 CAPTURE                          VAL R21
      222 CAPTURE                          VAL R2
      223 CAPTURE                          VAL R24
      224 CAPTURE                          VAL R23
      225 CAPTURE                          VAL R19
      226 CAPTURE                          VAL R16
      227 CAPTURE                          VAL R17
      228 CAPTURE                          VAL R15
      229 DUPCLOSURE                       R26 K83 [PROTO_18]
      230 CAPTURE                          VAL R3
      231 CAPTURE                          VAL R6
      232 CAPTURE                          VAL R5
      233 CAPTURE                          VAL R1
      234 CAPTURE                          VAL R2
      235 CAPTURE                          VAL R24
      236 CAPTURE                          VAL R22
      237 CAPTURE                          VAL R9
      238 CAPTURE                          VAL R8
      239 CAPTURE                          VAL R23
      240 CAPTURE                          VAL R10
      241 CAPTURE                          VAL R11
      242 CAPTURE                          VAL R20
      243 CAPTURE                          VAL R7
      244 CAPTURE                          VAL R21
      245 CAPTURE                          VAL R18
      246 CAPTURE                          VAL R19
      247 CAPTURE                          VAL R16
      248 CAPTURE                          VAL R14
      249 CAPTURE                          VAL R17
      250 CAPTURE                          VAL R4
      251 CAPTURE                          VAL R15
      252 DUPTABLE                         R27 K87 [{"Context", "EditableDataModelProvider", "UIDataModelProvider"}]
      253 SETTABLEKS                       R15 R27 K84 ["Context"]
      255 SETTABLEKS                       R26 R27 K85 ["EditableDataModelProvider"]
      257 SETTABLEKS                       R25 R27 K86 ["UIDataModelProvider"]
      259 RETURN                           R27 1
