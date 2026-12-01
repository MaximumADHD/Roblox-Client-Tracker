PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["selection"]
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_1:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["importerStateHistory"]
        3 GETTABLEKS                       R0 R0 K1 ["set"]
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U0
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 2
       10 DUPCLOSURE                       R1 K2 [PROTO_1]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKN                       R0 K0 [0] ; [+6]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["current"]
        6 JUMPIFNOTEQKNIL                  R0 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K1 ["current"]
       12 GETTABLEKS                       R0 R0 K2 ["focus"]
       14 CALL                             R0 0 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["type"]
        3 JUMPIFEQKS                       R0 K1 ["single"] ; [+3]
        5 LOADB                            R0 0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["importerState"]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K3 ["selection"]
       14 CALL                             R0 2 2
       15 GETUPVAL                         R2 3
       16 GETUPVAL                         R3 2
       17 GETTABLEKS                       R3 R3 K2 ["importerState"]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K4 ["number"]
       22 CALL                             R2 2 2
       23 LOADB                            R4 0
       24 JUMPIFNOTEQ                      R2 R0 ; [+5]
       26 JUMPIFEQ                         R3 R1 ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 RETURN                           R4 1

PROTO_5:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["importerState"]
        5 GETTABLEKS                       R1 R1 K1 ["clips"]
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 FORGPREP                         R1
       10 GETTABLEKS                       R6 R5 K2 ["number"]
       12 GETTABLEKS                       R7 R5 K3 ["fps"]
       14 SETTABLE                         R7 R0 R6
       15 FORGLOOP                         R1 2 ; [-6]
       17 GETUPVAL                         R1 1
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K4 ["selection"]
       21 CALL                             R1 1 2
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K0 ["importerState"]
       25 GETTABLEKS                       R4 R4 K5 ["sourceIndexToClipNumbers"]
       27 GETTABLE                         R3 R4 R1
       28 JUMPIFNOT                        R3 ; [+2]
       29 GETTABLE                         R4 R0 R3
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K0 ["importerState"]
       34 GETTABLEKS                       R4 R4 K6 ["unclippedFps"]
       36 ADDK                             R7 R1 K7 [1]
       37 MOVE                             R5 R2
       38 LOADN                            R6 1
       39 FORNPREP                         R5
       40 GETUPVAL                         R9 0
       41 GETTABLEKS                       R9 R9 K0 ["importerState"]
       43 GETTABLEKS                       R9 R9 K5 ["sourceIndexToClipNumbers"]
       45 GETTABLE                         R8 R9 R7
       46 JUMPIFNOTEQKNIL                  R8 ; [+11]
       48 GETUPVAL                         R9 0
       49 GETTABLEKS                       R9 R9 K0 ["importerState"]
       51 GETTABLEKS                       R9 R9 K6 ["unclippedFps"]
       53 JUMPIFEQ                         R4 R9 ; [+9]
       55 LOADNIL                          R9
       56 RETURN                           R9 1
       57 JUMP                             ; [+5]
       58 GETTABLE                         R9 R0 R8
       59 JUMPIFEQ                         R9 R4 ; [+3]
       61 LOADNIL                          R9
       62 RETURN                           R9 1
       63 FORNLOOP                         R5
       64 RETURN                           R4 1

PROTO_6:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R0 R2
        5 SETTABLEKS                       R1 R0 K3 ["title"]
        7 RETURN                           R0 1

PROTO_7:
        0 MOVE                             R2 R0
        1 GETIMPORT                        R3 K2 [table.clone]
        3 MOVE                             R4 R2
        4 CALL                             R3 1 1
        5 MOVE                             R2 R3
        6 GETIMPORT                        R3 K2 [table.clone]
        8 GETTABLEKS                       R4 R2 K3 ["clips"]
       10 CALL                             R3 1 1
       11 SETTABLEKS                       R3 R2 K3 ["clips"]
       13 NEWTABLE                         R3 0 0
       15 GETUPVAL                         R4 0
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K4 ["selection"]
       19 CALL                             R4 1 2
       20 LOADB                            R6 0
       21 MOVE                             R9 R4
       22 MOVE                             R7 R5
       23 LOADN                            R8 1
       24 FORNPREP                         R7
       25 GETTABLEKS                       R11 R2 K5 ["sourceIndexToClipNumbers"]
       27 GETTABLE                         R10 R11 R9
       28 JUMPIFNOTEQKNIL                  R10 ; [+3]
       30 LOADB                            R6 1
       31 JUMP                             ; [+2]
       32 LOADB                            R11 1
       33 SETTABLE                         R11 R3 R10
       34 FORNLOOP                         R7
       35 LOADB                            R7 0
       36 GETTABLEKS                       R8 R2 K3 ["clips"]
       38 LOADNIL                          R9
       39 LOADNIL                          R10
       40 FORGPREP                         R8
       41 GETTABLEKS                       R14 R12 K6 ["number"]
       43 GETTABLE                         R13 R3 R14
       44 JUMPIFNOT                        R13 ; [+22]
       45 GETTABLEKS                       R14 R2 K3 ["clips"]
       47 GETTABLE                         R13 R14 R11
       48 GETTABLEKS                       R13 R13 K7 ["fps"]
       50 JUMPIFEQ                         R13 R1 ; [+16]
       52 LOADB                            R7 1
       53 GETTABLEKS                       R13 R2 K3 ["clips"]
       55 GETIMPORT                        R14 K2 [table.clone]
       57 GETTABLEKS                       R16 R2 K3 ["clips"]
       59 GETTABLE                         R15 R16 R11
       60 CALL                             R14 1 1
       61 SETTABLE                         R14 R13 R11
       62 GETTABLEKS                       R14 R2 K3 ["clips"]
       64 GETTABLE                         R13 R14 R11
       65 SETTABLEKS                       R1 R13 K7 ["fps"]
       67 FORGLOOP                         R8 2 ; [-27]
       69 JUMPIFNOT                        R6 ; [+7]
       70 GETTABLEKS                       R8 R2 K8 ["unclippedFps"]
       72 JUMPIFEQ                         R8 R1 ; [+4]
       74 LOADB                            R7 1
       75 SETTABLEKS                       R1 R2 K8 ["unclippedFps"]
       77 JUMPIF                           R7 ; [+1]
       78 RETURN                           R0 1
       79 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R3 R0 K4 ["importerState"]
       14 GETTABLEKS                       R4 R0 K5 ["selection"]
       16 CALL                             R2 2 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R3 R3 K6 ["useRef"]
       20 LOADNIL                          R4
       21 CALL                             R3 1 1
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K7 ["useState"]
       25 LOADN                            R5 0
       26 CALL                             R4 1 2
       27 GETUPVAL                         R6 3
       28 GETTABLEKS                       R6 R6 K8 ["useEventCallback"]
       30 NEWCLOSURE                       R7 P0
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          VAL R5
       34 CALL                             R6 1 1
       35 GETUPVAL                         R7 0
       36 GETTABLEKS                       R7 R7 K9 ["useEffect"]
       38 NEWCLOSURE                       R8 P1
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R3
       41 NEWTABLE                         R9 0 1
       43 MOVE                             R10 R4
       44 SETLIST                          R9 R10 1 [1]
       46 CALL                             R7 2 0
       47 GETUPVAL                         R7 5
       48 GETTABLEKS                       R8 R0 K4 ["importerState"]
       50 GETTABLEKS                       R9 R0 K5 ["selection"]
       52 CALL                             R7 2 1
       53 GETUPVAL                         R8 0
       54 GETTABLEKS                       R8 R8 K10 ["useMemo"]
       56 NEWCLOSURE                       R9 P2
       57 CAPTURE                          VAL R7
       58 CAPTURE                          UPVAL U6
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U7
       61 NEWTABLE                         R10 0 3
       63 GETTABLEKS                       R11 R0 K4 ["importerState"]
       65 GETTABLEKS                       R12 R0 K5 ["selection"]
       67 MOVE                             R13 R7
       68 SETLIST                          R10 R11 3 [1]
       70 CALL                             R8 2 1
       71 GETUPVAL                         R9 0
       72 GETTABLEKS                       R9 R9 K10 ["useMemo"]
       74 NEWCLOSURE                       R10 P3
       75 CAPTURE                          VAL R0
       76 CAPTURE                          UPVAL U8
       77 NEWTABLE                         R11 0 4
       79 GETTABLEKS                       R12 R0 K4 ["importerState"]
       81 GETTABLEKS                       R12 R12 K11 ["clips"]
       83 GETTABLEKS                       R13 R0 K5 ["selection"]
       85 GETTABLEKS                       R14 R0 K4 ["importerState"]
       87 GETTABLEKS                       R14 R14 K12 ["sourceIndexToClipNumbers"]
       89 GETTABLEKS                       R15 R0 K4 ["importerState"]
       91 GETTABLEKS                       R15 R15 K13 ["unclippedFps"]
       93 SETLIST                          R11 R12 4 [1]
       95 CALL                             R9 2 1
       96 GETUPVAL                         R10 3
       97 GETTABLEKS                       R10 R10 K8 ["useEventCallback"]
       99 DUPCLOSURE                       R11 K14 [PROTO_6]
      100 CALL                             R10 1 1
      101 GETUPVAL                         R11 3
      102 GETTABLEKS                       R11 R11 K8 ["useEventCallback"]
      104 NEWCLOSURE                       R12 P5
      105 CAPTURE                          UPVAL U8
      106 CAPTURE                          VAL R0
      107 CALL                             R11 1 1
      108 GETUPVAL                         R12 3
      109 GETTABLEKS                       R12 R12 K15 ["createNextOrder"]
      111 CALL                             R12 0 1
      112 GETUPVAL                         R13 0
      113 GETTABLEKS                       R13 R13 K16 ["createElement"]
      115 GETUPVAL                         R14 9
      116 GETTABLEKS                       R14 R14 K17 ["View"]
      118 DUPTABLE                         R15 K20 [{["tag"] = "col size-full-full"}]
      119 DUPTABLE                         R16 K31 [{"Title", "Gap0", "Preview", "Gap1", "ClipFPS", "PlaybackControls", "Gap2", "NewClipButton", "Gap3", "Metadata"}]
      120 GETUPVAL                         R17 0
      121 GETTABLEKS                       R17 R17 K16 ["createElement"]
      123 GETUPVAL                         R18 10
      124 DUPTABLE                         R19 K40 [{["text"], ["layoutOrder"], ["value"], ["historyState"], ["getNextState"], ["hasError"], ["errorTestId"] = "TitleError"}]
      125 LOADK                            R22 K41 ["Common"]
      126 LOADK                            R23 K21 ["Title"]
      127 NAMECALL                         R20 R1 K42 ["getText"]
      129 CALL                             R20 3 1
      130 SETTABLEKS                       R20 R19 K32 ["text"]
      132 MOVE                             R20 R12
      133 CALL                             R20 0 1
      134 SETTABLEKS                       R20 R19 K33 ["layoutOrder"]
      136 GETTABLEKS                       R20 R0 K4 ["importerState"]
      138 GETTABLEKS                       R20 R20 K43 ["title"]
      140 SETTABLEKS                       R20 R19 K34 ["value"]
      142 GETTABLEKS                       R20 R0 K44 ["importerStateHistory"]
      144 SETTABLEKS                       R20 R19 K35 ["historyState"]
      146 SETTABLEKS                       R10 R19 K36 ["getNextState"]
      148 GETUPVAL                         R20 11
      149 GETTABLEKS                       R21 R0 K4 ["importerState"]
      151 GETTABLEKS                       R21 R21 K43 ["title"]
      153 CALL                             R20 1 1
      154 SETTABLEKS                       R20 R19 K37 ["hasError"]
      156 CALL                             R17 2 1
      157 SETTABLEKS                       R17 R16 K21 ["Title"]
      159 GETUPVAL                         R17 0
      160 GETTABLEKS                       R17 R17 K16 ["createElement"]
      162 GETUPVAL                         R18 9
      163 GETTABLEKS                       R18 R18 K17 ["View"]
      165 DUPTABLE                         R19 K47 [{["tag"] = "size-0-400", ["LayoutOrder"]}]
      166 MOVE                             R20 R12
      167 CALL                             R20 0 1
      168 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      170 CALL                             R17 2 1
      171 SETTABLEKS                       R17 R16 K22 ["Gap0"]
      173 GETUPVAL                         R17 0
      174 GETTABLEKS                       R17 R17 K16 ["createElement"]
      176 GETUPVAL                         R18 12
      177 DUPTABLE                         R19 K49 [{"layoutOrder", "playback"}]
      178 MOVE                             R20 R12
      179 CALL                             R20 0 1
      180 SETTABLEKS                       R20 R19 K33 ["layoutOrder"]
      182 SETTABLEKS                       R2 R19 K48 ["playback"]
      184 CALL                             R17 2 1
      185 SETTABLEKS                       R17 R16 K23 ["Preview"]
      187 GETUPVAL                         R17 0
      188 GETTABLEKS                       R17 R17 K16 ["createElement"]
      190 GETUPVAL                         R18 9
      191 GETTABLEKS                       R18 R18 K17 ["View"]
      193 DUPTABLE                         R19 K51 [{["tag"] = "size-0-200", ["LayoutOrder"]}]
      194 MOVE                             R20 R12
      195 CALL                             R20 0 1
      196 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      198 CALL                             R17 2 1
      199 SETTABLEKS                       R17 R16 K24 ["Gap1"]
      201 GETUPVAL                         R17 0
      202 GETTABLEKS                       R17 R17 K16 ["createElement"]
      204 GETUPVAL                         R18 13
      205 DUPTABLE                         R19 K56 [{["text"], ["layoutOrder"], ["historyState"], ["getNextState"], ["value"], ["suffix"] = "FPS", ["minimum"] = 1}]
      206 LOADK                            R22 K57 ["Importer"]
      207 LOADK                            R23 K25 ["ClipFPS"]
      208 NAMECALL                         R20 R1 K42 ["getText"]
      210 CALL                             R20 3 1
      211 SETTABLEKS                       R20 R19 K32 ["text"]
      213 MOVE                             R20 R12
      214 CALL                             R20 0 1
      215 SETTABLEKS                       R20 R19 K33 ["layoutOrder"]
      217 GETTABLEKS                       R20 R0 K44 ["importerStateHistory"]
      219 SETTABLEKS                       R20 R19 K35 ["historyState"]
      221 SETTABLEKS                       R11 R19 K36 ["getNextState"]
      223 SETTABLEKS                       R9 R19 K34 ["value"]
      225 CALL                             R17 2 1
      226 SETTABLEKS                       R17 R16 K25 ["ClipFPS"]
      228 GETUPVAL                         R17 0
      229 GETTABLEKS                       R17 R17 K16 ["createElement"]
      231 GETUPVAL                         R18 14
      232 DUPTABLE                         R19 K58 [{"playback", "layoutOrder"}]
      233 SETTABLEKS                       R2 R19 K48 ["playback"]
      235 MOVE                             R20 R12
      236 CALL                             R20 0 1
      237 SETTABLEKS                       R20 R19 K33 ["layoutOrder"]
      239 CALL                             R17 2 1
      240 SETTABLEKS                       R17 R16 K26 ["PlaybackControls"]
      242 GETUPVAL                         R17 0
      243 GETTABLEKS                       R17 R17 K16 ["createElement"]
      245 GETUPVAL                         R18 9
      246 GETTABLEKS                       R18 R18 K17 ["View"]
      248 DUPTABLE                         R19 K51 [{["tag"] = "size-0-200", ["LayoutOrder"]}]
      249 MOVE                             R20 R12
      250 CALL                             R20 0 1
      251 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      253 CALL                             R17 2 1
      254 SETTABLEKS                       R17 R16 K27 ["Gap2"]
      256 GETUPVAL                         R17 0
      257 GETTABLEKS                       R17 R17 K16 ["createElement"]
      259 GETUPVAL                         R18 9
      260 GETTABLEKS                       R18 R18 K59 ["Button"]
      262 DUPTABLE                         R19 K66 [{"text", "icon", "variant", "size", "width", "isDisabled", "onActivated", "LayoutOrder"}]
      263 LOADK                            R22 K57 ["Importer"]
      264 LOADK                            R23 K67 ["NewClip"]
      265 NAMECALL                         R20 R1 K42 ["getText"]
      267 CALL                             R20 3 1
      268 SETTABLEKS                       R20 R19 K32 ["text"]
      270 GETUPVAL                         R20 9
      271 GETTABLEKS                       R20 R20 K68 ["Enums"]
      273 GETTABLEKS                       R20 R20 K69 ["IconName"]
      275 GETTABLEKS                       R20 R20 K70 ["PlusLarge"]
      277 SETTABLEKS                       R20 R19 K60 ["icon"]
      279 GETUPVAL                         R20 9
      280 GETTABLEKS                       R20 R20 K68 ["Enums"]
      282 GETTABLEKS                       R20 R20 K71 ["ButtonVariant"]
      284 GETTABLEKS                       R20 R20 K72 ["Standard"]
      286 SETTABLEKS                       R20 R19 K61 ["variant"]
      288 GETUPVAL                         R20 9
      289 GETTABLEKS                       R20 R20 K68 ["Enums"]
      291 GETTABLEKS                       R20 R20 K73 ["InputSize"]
      293 GETTABLEKS                       R20 R20 K74 ["Small"]
      295 SETTABLEKS                       R20 R19 K62 ["size"]
      297 GETIMPORT                        R20 K77 [UDim.new]
      299 LOADN                            R21 1
      300 LOADN                            R22 0
      301 CALL                             R20 2 1
      302 SETTABLEKS                       R20 R19 K63 ["width"]
      304 SETTABLEKS                       R8 R19 K64 ["isDisabled"]
      306 SETTABLEKS                       R6 R19 K65 ["onActivated"]
      308 MOVE                             R20 R12
      309 CALL                             R20 0 1
      310 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      312 CALL                             R17 2 1
      313 SETTABLEKS                       R17 R16 K28 ["NewClipButton"]
      315 GETUPVAL                         R17 0
      316 GETTABLEKS                       R17 R17 K16 ["createElement"]
      318 GETUPVAL                         R18 9
      319 GETTABLEKS                       R18 R18 K17 ["View"]
      321 DUPTABLE                         R19 K47 [{["tag"] = "size-0-400", ["LayoutOrder"]}]
      322 MOVE                             R20 R12
      323 CALL                             R20 0 1
      324 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      326 CALL                             R17 2 1
      327 SETTABLEKS                       R17 R16 K29 ["Gap3"]
      329 GETUPVAL                         R17 0
      330 GETTABLEKS                       R17 R17 K16 ["createElement"]
      332 GETUPVAL                         R18 9
      333 GETTABLEKS                       R18 R18 K17 ["View"]
      335 DUPTABLE                         R19 K79 [{["tag"] = "col gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      336 MOVE                             R20 R12
      337 CALL                             R20 0 1
      338 SETTABLEKS                       R20 R19 K46 ["LayoutOrder"]
      340 DUPTABLE                         R20 K82 [{"ClipNameInput", "ClipFrames"}]
      341 GETUPVAL                         R21 0
      342 GETTABLEKS                       R21 R21 K16 ["createElement"]
      344 GETUPVAL                         R22 15
      345 DUPTABLE                         R23 K83 [{"text", "layoutOrder"}]
      346 LOADK                            R26 K57 ["Importer"]
      347 LOADK                            R27 K84 ["ClipName"]
      348 NAMECALL                         R24 R1 K42 ["getText"]
      350 CALL                             R24 3 1
      351 SETTABLEKS                       R24 R23 K32 ["text"]
      353 MOVE                             R24 R12
      354 CALL                             R24 0 1
      355 SETTABLEKS                       R24 R23 K33 ["layoutOrder"]
      357 GETUPVAL                         R24 0
      358 GETTABLEKS                       R24 R24 K16 ["createElement"]
      360 GETUPVAL                         R25 16
      361 DUPTABLE                         R26 K87 [{"historyState", "selection", "selectedClipNumber", "textBoxRef"}]
      362 GETTABLEKS                       R27 R0 K44 ["importerStateHistory"]
      364 SETTABLEKS                       R27 R26 K35 ["historyState"]
      366 GETTABLEKS                       R27 R0 K5 ["selection"]
      368 SETTABLEKS                       R27 R26 K5 ["selection"]
      370 SETTABLEKS                       R7 R26 K85 ["selectedClipNumber"]
      372 SETTABLEKS                       R3 R26 K86 ["textBoxRef"]
      374 CALL                             R24 2 -1
      375 CALL                             R21 -1 1
      376 SETTABLEKS                       R21 R20 K80 ["ClipNameInput"]
      378 GETTABLEKS                       R22 R7 K88 ["type"]
      380 JUMPIFNOTEQKS                    R22 K89 ["single"] ; [+32]
      382 GETUPVAL                         R21 0
      383 GETTABLEKS                       R21 R21 K16 ["createElement"]
      385 GETUPVAL                         R22 17
      386 DUPTABLE                         R23 K92 [{"importerState", "historyState", "clipNumber", "layoutOrder", "selection", "setSelection"}]
      387 GETTABLEKS                       R24 R0 K4 ["importerState"]
      389 SETTABLEKS                       R24 R23 K4 ["importerState"]
      391 GETTABLEKS                       R24 R0 K44 ["importerStateHistory"]
      393 SETTABLEKS                       R24 R23 K35 ["historyState"]
      395 GETTABLEKS                       R24 R7 K93 ["number"]
      397 SETTABLEKS                       R24 R23 K90 ["clipNumber"]
      399 MOVE                             R24 R12
      400 CALL                             R24 0 1
      401 SETTABLEKS                       R24 R23 K33 ["layoutOrder"]
      403 GETTABLEKS                       R24 R0 K5 ["selection"]
      405 SETTABLEKS                       R24 R23 K5 ["selection"]
      407 GETTABLEKS                       R24 R0 K91 ["setSelection"]
      409 SETTABLEKS                       R24 R23 K91 ["setSelection"]
      411 CALL                             R21 2 1
      412 JUMP                             ; [+1]
      413 LOADNIL                          R21
      414 SETTABLEKS                       R21 R20 K81 ["ClipFrames"]
      416 CALL                             R17 3 1
      417 SETTABLEKS                       R17 R16 K30 ["Metadata"]
      419 CALL                             R13 3 -1
      420 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["Importer"]
       15 GETTABLEKS                       R2 R2 K9 ["ClipFramesInput"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K8 ["Importer"]
       26 GETTABLEKS                       R3 R3 K10 ["ClipNameInput"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K11 ["Packages"]
       33 GETTABLEKS                       R4 R4 K12 ["Foundation"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K7 ["Components"]
       42 GETTABLEKS                       R5 R5 K13 ["MetadataNumberInput"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K6 ["Src"]
       49 GETTABLEKS                       R6 R6 K7 ["Components"]
       51 GETTABLEKS                       R6 R6 K14 ["MetadataRow"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K6 ["Src"]
       58 GETTABLEKS                       R7 R7 K7 ["Components"]
       60 GETTABLEKS                       R7 R7 K15 ["MetadataTextInput"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K5 [require]
       65 GETTABLEKS                       R8 R0 K6 ["Src"]
       67 GETTABLEKS                       R8 R8 K7 ["Components"]
       69 GETTABLEKS                       R8 R8 K8 ["Importer"]
       71 GETTABLEKS                       R8 R8 K16 ["PlaybackControls"]
       73 CALL                             R7 1 1
       74 GETIMPORT                        R8 K5 [require]
       76 GETTABLEKS                       R9 R0 K6 ["Src"]
       78 GETTABLEKS                       R9 R9 K7 ["Components"]
       80 GETTABLEKS                       R9 R9 K8 ["Importer"]
       82 GETTABLEKS                       R9 R9 K17 ["Preview"]
       84 CALL                             R8 1 1
       85 GETIMPORT                        R9 K5 [require]
       87 GETTABLEKS                       R10 R0 K11 ["Packages"]
       89 GETTABLEKS                       R10 R10 K18 ["React"]
       91 CALL                             R9 1 1
       92 GETIMPORT                        R10 K5 [require]
       94 GETTABLEKS                       R11 R0 K11 ["Packages"]
       96 GETTABLEKS                       R11 R11 K19 ["ReactUtils"]
       98 CALL                             R10 1 1
       99 GETIMPORT                        R11 K5 [require]
      101 GETTABLEKS                       R12 R0 K11 ["Packages"]
      103 GETTABLEKS                       R12 R12 K20 ["StudioFoundation"]
      105 CALL                             R11 1 1
      106 GETIMPORT                        R12 K5 [require]
      108 GETTABLEKS                       R13 R0 K6 ["Src"]
      110 GETTABLEKS                       R13 R13 K21 ["Types"]
      112 CALL                             R12 1 1
      113 GETIMPORT                        R13 K5 [require]
      115 GETTABLEKS                       R14 R0 K6 ["Src"]
      117 GETTABLEKS                       R14 R14 K22 ["Libraries"]
      119 GETTABLEKS                       R14 R14 K23 ["createClip"]
      121 CALL                             R13 1 1
      122 GETIMPORT                        R14 K5 [require]
      124 GETTABLEKS                       R15 R0 K6 ["Src"]
      126 GETTABLEKS                       R15 R15 K22 ["Libraries"]
      128 GETTABLEKS                       R15 R15 K24 ["getClipFrameRange"]
      130 CALL                             R14 1 1
      131 GETIMPORT                        R15 K5 [require]
      133 GETTABLEKS                       R16 R0 K6 ["Src"]
      135 GETTABLEKS                       R16 R16 K22 ["Libraries"]
      137 GETTABLEKS                       R16 R16 K25 ["getNewClipRange"]
      139 CALL                             R15 1 1
      140 GETIMPORT                        R16 K5 [require]
      142 GETTABLEKS                       R17 R0 K6 ["Src"]
      144 GETTABLEKS                       R17 R17 K22 ["Libraries"]
      146 GETTABLEKS                       R17 R17 K26 ["isBlank"]
      148 CALL                             R16 1 1
      149 GETIMPORT                        R17 K5 [require]
      151 GETTABLEKS                       R18 R0 K6 ["Src"]
      153 GETTABLEKS                       R18 R18 K22 ["Libraries"]
      155 GETTABLEKS                       R18 R18 K27 ["minMax"]
      157 CALL                             R17 1 1
      158 GETIMPORT                        R18 K5 [require]
      160 GETTABLEKS                       R19 R0 K6 ["Src"]
      162 GETTABLEKS                       R19 R19 K22 ["Libraries"]
      164 GETTABLEKS                       R19 R19 K28 ["useHistoryState"]
      166 CALL                             R18 1 1
      167 GETIMPORT                        R19 K5 [require]
      169 GETTABLEKS                       R20 R0 K6 ["Src"]
      171 GETTABLEKS                       R20 R20 K7 ["Components"]
      173 GETTABLEKS                       R20 R20 K8 ["Importer"]
      175 GETTABLEKS                       R20 R20 K29 ["usePlayback"]
      177 CALL                             R19 1 1
      178 GETIMPORT                        R20 K5 [require]
      180 GETTABLEKS                       R21 R0 K6 ["Src"]
      182 GETTABLEKS                       R21 R21 K7 ["Components"]
      184 GETTABLEKS                       R21 R21 K8 ["Importer"]
      186 GETTABLEKS                       R21 R21 K30 ["useSelectedClipNumber"]
      188 CALL                             R20 1 1
      189 DUPCLOSURE                       R21 K31 [PROTO_8]
      190 CAPTURE                          VAL R9
      191 CAPTURE                          VAL R11
      192 CAPTURE                          VAL R19
      193 CAPTURE                          VAL R10
      194 CAPTURE                          VAL R13
      195 CAPTURE                          VAL R20
      196 CAPTURE                          VAL R15
      197 CAPTURE                          VAL R14
      198 CAPTURE                          VAL R17
      199 CAPTURE                          VAL R3
      200 CAPTURE                          VAL R6
      201 CAPTURE                          VAL R16
      202 CAPTURE                          VAL R8
      203 CAPTURE                          VAL R4
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R5
      206 CAPTURE                          VAL R2
      207 CAPTURE                          VAL R1
      208 RETURN                           R21 1
