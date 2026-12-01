PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["slicerStateHistory"]
        3 GETTABLEKS                       R1 R1 K1 ["observeValue"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["imageSize"]
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createComputed"]
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R0 R2
        5 SETTABLEKS                       R1 R0 K3 ["title"]
        7 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R0 R2
        5 GETIMPORT                        R2 K5 [Vector2.new]
        7 FASTCALL1                        MATH_FLOOR R1 ; [+3]
        8 MOVE                             R5 R1
        9 GETIMPORT                        R4 K8 [math.floor]
       11 CALL                             R4 1 1
       12 LOADN                            R5 1
       13 GETTABLEKS                       R6 R0 K9 ["imageSize"]
       15 GETTABLEKS                       R6 R6 K10 ["X"]
       17 FASTCALL                         MATH_CLAMP ; [+2]
       18 GETIMPORT                        R3 K12 [math.clamp]
       20 CALL                             R3 3 1
       21 GETTABLEKS                       R4 R0 K13 ["grid"]
       23 GETTABLEKS                       R4 R4 K14 ["Y"]
       25 CALL                             R2 2 1
       26 SETTABLEKS                       R2 R0 K13 ["grid"]
       28 RETURN                           R0 1

PROTO_4:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R0 R2
        5 GETIMPORT                        R2 K5 [Vector2.new]
        7 GETTABLEKS                       R3 R0 K6 ["grid"]
        9 GETTABLEKS                       R3 R3 K7 ["X"]
       11 FASTCALL1                        MATH_FLOOR R1 ; [+3]
       12 MOVE                             R6 R1
       13 GETIMPORT                        R5 K10 [math.floor]
       15 CALL                             R5 1 1
       16 LOADN                            R6 1
       17 GETTABLEKS                       R7 R0 K11 ["imageSize"]
       19 GETTABLEKS                       R7 R7 K12 ["Y"]
       21 FASTCALL                         MATH_CLAMP ; [+2]
       22 GETIMPORT                        R4 K14 [math.clamp]
       24 CALL                             R4 3 1
       25 CALL                             R2 2 1
       26 SETTABLEKS                       R2 R0 K6 ["grid"]
       28 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETTABLEKS                       R5 R0 K0 ["imageSize"]
        4 GETTABLEKS                       R5 R5 K1 ["X"]
        6 FASTCALL1                        MATH_FLOOR R1 ; [+3]
        7 MOVE                             R8 R1
        8 GETIMPORT                        R7 K4 [math.floor]
       10 CALL                             R7 1 1
       11 FASTCALL2K                       MATH_MAX R7 K5 ; [+4]
       13 LOADK                            R8 K5 [1]
       14 GETIMPORT                        R6 K7 [math.max]
       16 CALL                             R6 2 1
       17 IDIV                             R4 R5 R6
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETTABLEKS                       R5 R0 K0 ["imageSize"]
        4 GETTABLEKS                       R5 R5 K1 ["Y"]
        6 FASTCALL1                        MATH_FLOOR R1 ; [+3]
        7 MOVE                             R8 R1
        8 GETIMPORT                        R7 K4 [math.floor]
       10 CALL                             R7 1 1
       11 FASTCALL2K                       MATH_MAX R7 K5 ; [+4]
       13 LOADK                            R8 K5 [1]
       14 GETIMPORT                        R6 K7 [math.max]
       16 CALL                             R6 2 1
       17 IDIV                             R4 R5 R6
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1

PROTO_7:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R0 R2
        5 FASTCALL2K                       MATH_MAX R1 K3 ; [+5]
        7 MOVE                             R3 R1
        8 LOADK                            R4 K3 [1]
        9 GETIMPORT                        R2 K6 [math.max]
       11 CALL                             R2 2 1
       12 SETTABLEKS                       R2 R0 K7 ["fps"]
       14 RETURN                           R0 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["grid"]
        2 GETTABLEKS                       R1 R1 K1 ["X"]
        4 RETURN                           R1 1

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["imageSize"]
        2 GETTABLEKS                       R2 R2 K1 ["X"]
        4 GETTABLEKS                       R3 R0 K2 ["grid"]
        6 GETTABLEKS                       R3 R3 K1 ["X"]
        8 IDIV                             R1 R2 R3
        9 RETURN                           R1 1

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["grid"]
        2 GETTABLEKS                       R1 R1 K1 ["Y"]
        4 RETURN                           R1 1

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["imageSize"]
        2 GETTABLEKS                       R2 R2 K1 ["Y"]
        4 GETTABLEKS                       R3 R0 K2 ["grid"]
        6 GETTABLEKS                       R3 R3 K1 ["Y"]
        8 IDIV                             R1 R2 R3
        9 RETURN                           R1 1

PROTO_12:
        0 GETTABLEKS                       R1 R0 K0 ["fps"]
        2 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Common"]
        2 LOADK                            R4 K1 ["FrameCount"]
        3 DUPTABLE                         R5 K3 [{"count"}]
        4 GETTABLEKS                       R8 R0 K4 ["grid"]
        6 GETTABLEKS                       R8 R8 K5 ["X"]
        8 GETTABLEKS                       R9 R0 K4 ["grid"]
       10 GETTABLEKS                       R9 R9 K6 ["Y"]
       12 MUL                              R7 R8 R9
       13 FASTCALL1                        TOSTRING R7 ; [+2]
       14 GETIMPORT                        R6 K8 [tostring]
       16 CALL                             R6 1 1
       17 SETTABLEKS                       R6 R5 K2 ["count"]
       19 NAMECALL                         R1 R1 K9 ["getText"]
       21 CALL                             R1 4 -1
       22 RETURN                           R1 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Contexts"]
        6 GETTABLEKS                       R2 R2 K2 ["Localization"]
        8 GETTABLEKS                       R2 R2 K3 ["Context"]
       10 CALL                             R1 1 1
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K4 ["useSignalBinding"]
       14 GETTABLEKS                       R3 R0 K5 ["slicerStateHistory"]
       16 GETTABLEKS                       R3 R3 K6 ["observeValue"]
       18 CALL                             R2 1 1
       19 GETUPVAL                         R3 2
       20 GETTABLEKS                       R3 R3 K7 ["useSignalState"]
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K8 ["useMemo"]
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          VAL R0
       28 NEWTABLE                         R6 0 1
       30 GETTABLEKS                       R7 R0 K5 ["slicerStateHistory"]
       32 GETTABLEKS                       R7 R7 K6 ["observeValue"]
       34 SETLIST                          R6 R7 1 [1]
       36 CALL                             R4 2 -1
       37 CALL                             R3 -1 1
       38 GETUPVAL                         R4 4
       39 GETTABLEKS                       R4 R4 K9 ["useEventCallback"]
       41 DUPCLOSURE                       R5 K10 [PROTO_2]
       42 CALL                             R4 1 1
       43 GETUPVAL                         R5 4
       44 GETTABLEKS                       R5 R5 K9 ["useEventCallback"]
       46 DUPCLOSURE                       R6 K11 [PROTO_3]
       47 CALL                             R5 1 1
       48 GETUPVAL                         R6 4
       49 GETTABLEKS                       R6 R6 K9 ["useEventCallback"]
       51 DUPCLOSURE                       R7 K12 [PROTO_4]
       52 CALL                             R6 1 1
       53 GETUPVAL                         R7 4
       54 GETTABLEKS                       R7 R7 K9 ["useEventCallback"]
       56 NEWCLOSURE                       R8 P4
       57 CAPTURE                          VAL R5
       58 CALL                             R7 1 1
       59 GETUPVAL                         R8 4
       60 GETTABLEKS                       R8 R8 K9 ["useEventCallback"]
       62 NEWCLOSURE                       R9 P5
       63 CAPTURE                          VAL R6
       64 CALL                             R8 1 1
       65 GETUPVAL                         R9 4
       66 GETTABLEKS                       R9 R9 K9 ["useEventCallback"]
       68 DUPCLOSURE                       R10 K13 [PROTO_7]
       69 CALL                             R9 1 1
       70 GETUPVAL                         R10 4
       71 GETTABLEKS                       R10 R10 K14 ["createNextOrder"]
       73 CALL                             R10 0 1
       74 GETUPVAL                         R11 0
       75 GETTABLEKS                       R11 R11 K15 ["createElement"]
       77 GETUPVAL                         R12 5
       78 GETTABLEKS                       R12 R12 K16 ["View"]
       80 DUPTABLE                         R13 K19 [{["tag"] = "col gap-large size-full"}]
       81 DUPTABLE                         R14 K26 [{"Title", "SlicingOptions", "ClipOptions", "Actions", "Gap3", "FrameCount"}]
       82 GETUPVAL                         R15 0
       83 GETTABLEKS                       R15 R15 K15 ["createElement"]
       85 GETUPVAL                         R16 6
       86 DUPTABLE                         R17 K35 [{["text"], ["layoutOrder"], ["value"], ["historyState"], ["getNextState"], ["hasError"], ["errorTestId"] = "TitleError"}]
       87 LOADK                            R20 K36 ["Common"]
       88 LOADK                            R21 K20 ["Title"]
       89 NAMECALL                         R18 R1 K37 ["getText"]
       91 CALL                             R18 3 1
       92 SETTABLEKS                       R18 R17 K27 ["text"]
       94 MOVE                             R18 R10
       95 CALL                             R18 0 1
       96 SETTABLEKS                       R18 R17 K28 ["layoutOrder"]
       98 GETTABLEKS                       R18 R0 K38 ["title"]
      100 SETTABLEKS                       R18 R17 K29 ["value"]
      102 GETTABLEKS                       R18 R0 K5 ["slicerStateHistory"]
      104 SETTABLEKS                       R18 R17 K30 ["historyState"]
      106 SETTABLEKS                       R4 R17 K31 ["getNextState"]
      108 GETUPVAL                         R18 7
      109 GETTABLEKS                       R19 R0 K38 ["title"]
      111 CALL                             R18 1 1
      112 SETTABLEKS                       R18 R17 K32 ["hasError"]
      114 CALL                             R15 2 1
      115 SETTABLEKS                       R15 R14 K20 ["Title"]
      117 GETUPVAL                         R15 0
      118 GETTABLEKS                       R15 R15 K15 ["createElement"]
      120 GETUPVAL                         R16 8
      121 DUPTABLE                         R17 K39 [{"text", "layoutOrder"}]
      122 LOADK                            R20 K40 ["Slicer"]
      123 LOADK                            R21 K21 ["SlicingOptions"]
      124 NAMECALL                         R18 R1 K37 ["getText"]
      126 CALL                             R18 3 1
      127 SETTABLEKS                       R18 R17 K27 ["text"]
      129 MOVE                             R18 R10
      130 CALL                             R18 0 1
      131 SETTABLEKS                       R18 R17 K28 ["layoutOrder"]
      133 DUPTABLE                         R18 K43 [{"Columns", "Rows"}]
      134 GETUPVAL                         R19 0
      135 GETTABLEKS                       R19 R19 K15 ["createElement"]
      137 GETUPVAL                         R20 9
      138 DUPTABLE                         R21 K39 [{"text", "layoutOrder"}]
      139 LOADK                            R24 K40 ["Slicer"]
      140 LOADK                            R25 K41 ["Columns"]
      141 NAMECALL                         R22 R1 K37 ["getText"]
      143 CALL                             R22 3 1
      144 SETTABLEKS                       R22 R21 K27 ["text"]
      146 MOVE                             R22 R10
      147 CALL                             R22 0 1
      148 SETTABLEKS                       R22 R21 K28 ["layoutOrder"]
      150 DUPTABLE                         R22 K45 [{"Inputs"}]
      151 GETUPVAL                         R23 0
      152 GETTABLEKS                       R23 R23 K15 ["createElement"]
      154 GETUPVAL                         R24 5
      155 GETTABLEKS                       R24 R24 K16 ["View"]
      157 DUPTABLE                         R25 K47 [{["tag"] = "row gap-xsmall size-full-0 auto-y"}]
      158 DUPTABLE                         R26 K50 [{"Count", "Width"}]
      159 GETUPVAL                         R27 0
      160 GETTABLEKS                       R27 R27 K15 ["createElement"]
      162 GETUPVAL                         R28 5
      163 GETTABLEKS                       R28 R28 K16 ["View"]
      165 DUPTABLE                         R29 K53 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      166 MOVE                             R30 R10
      167 CALL                             R30 0 1
      168 SETTABLEKS                       R30 R29 K52 ["LayoutOrder"]
      170 DUPTABLE                         R30 K55 [{"Input"}]
      171 GETUPVAL                         R31 0
      172 GETTABLEKS                       R31 R31 K15 ["createElement"]
      174 GETUPVAL                         R32 10
      175 DUPTABLE                         R33 K60 [{["value"], ["testId"] = "Columns", ["historyState"], ["getNextState"], ["minimum"] = 1, ["maximum"]}]
      176 DUPCLOSURE                       R36 K61 [PROTO_8]
      177 NAMECALL                         R34 R2 K62 ["map"]
      179 CALL                             R34 2 1
      180 SETTABLEKS                       R34 R33 K29 ["value"]
      182 GETTABLEKS                       R34 R0 K5 ["slicerStateHistory"]
      184 SETTABLEKS                       R34 R33 K30 ["historyState"]
      186 SETTABLEKS                       R5 R33 K31 ["getNextState"]
      188 GETTABLEKS                       R34 R3 K63 ["X"]
      190 SETTABLEKS                       R34 R33 K59 ["maximum"]
      192 CALL                             R31 2 1
      193 SETTABLEKS                       R31 R30 K54 ["Input"]
      195 CALL                             R27 3 1
      196 SETTABLEKS                       R27 R26 K48 ["Count"]
      198 GETUPVAL                         R27 0
      199 GETTABLEKS                       R27 R27 K15 ["createElement"]
      201 GETUPVAL                         R28 5
      202 GETTABLEKS                       R28 R28 K16 ["View"]
      204 DUPTABLE                         R29 K53 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      205 MOVE                             R30 R10
      206 CALL                             R30 0 1
      207 SETTABLEKS                       R30 R29 K52 ["LayoutOrder"]
      209 DUPTABLE                         R30 K55 [{"Input"}]
      210 GETUPVAL                         R31 0
      211 GETTABLEKS                       R31 R31 K15 ["createElement"]
      213 GETUPVAL                         R32 10
      214 DUPTABLE                         R33 K67 [{["value"], ["testId"] = "ColumnWidth", ["historyState"], ["getNextState"], ["minimum"] = 1, ["maximum"], ["suffix"] = "px"}]
      215 DUPCLOSURE                       R36 K68 [PROTO_9]
      216 NAMECALL                         R34 R2 K62 ["map"]
      218 CALL                             R34 2 1
      219 SETTABLEKS                       R34 R33 K29 ["value"]
      221 GETTABLEKS                       R34 R0 K5 ["slicerStateHistory"]
      223 SETTABLEKS                       R34 R33 K30 ["historyState"]
      225 SETTABLEKS                       R7 R33 K31 ["getNextState"]
      227 GETTABLEKS                       R34 R3 K63 ["X"]
      229 SETTABLEKS                       R34 R33 K59 ["maximum"]
      231 CALL                             R31 2 1
      232 SETTABLEKS                       R31 R30 K54 ["Input"]
      234 CALL                             R27 3 1
      235 SETTABLEKS                       R27 R26 K49 ["Width"]
      237 CALL                             R23 3 1
      238 SETTABLEKS                       R23 R22 K44 ["Inputs"]
      240 CALL                             R19 3 1
      241 SETTABLEKS                       R19 R18 K41 ["Columns"]
      243 GETUPVAL                         R19 0
      244 GETTABLEKS                       R19 R19 K15 ["createElement"]
      246 GETUPVAL                         R20 9
      247 DUPTABLE                         R21 K39 [{"text", "layoutOrder"}]
      248 LOADK                            R24 K40 ["Slicer"]
      249 LOADK                            R25 K42 ["Rows"]
      250 NAMECALL                         R22 R1 K37 ["getText"]
      252 CALL                             R22 3 1
      253 SETTABLEKS                       R22 R21 K27 ["text"]
      255 MOVE                             R22 R10
      256 CALL                             R22 0 1
      257 SETTABLEKS                       R22 R21 K28 ["layoutOrder"]
      259 DUPTABLE                         R22 K45 [{"Inputs"}]
      260 GETUPVAL                         R23 0
      261 GETTABLEKS                       R23 R23 K15 ["createElement"]
      263 GETUPVAL                         R24 5
      264 GETTABLEKS                       R24 R24 K16 ["View"]
      266 DUPTABLE                         R25 K47 [{["tag"] = "row gap-xsmall size-full-0 auto-y"}]
      267 DUPTABLE                         R26 K70 [{"Count", "Height"}]
      268 GETUPVAL                         R27 0
      269 GETTABLEKS                       R27 R27 K15 ["createElement"]
      271 GETUPVAL                         R28 5
      272 GETTABLEKS                       R28 R28 K16 ["View"]
      274 DUPTABLE                         R29 K53 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      275 MOVE                             R30 R10
      276 CALL                             R30 0 1
      277 SETTABLEKS                       R30 R29 K52 ["LayoutOrder"]
      279 DUPTABLE                         R30 K55 [{"Input"}]
      280 GETUPVAL                         R31 0
      281 GETTABLEKS                       R31 R31 K15 ["createElement"]
      283 GETUPVAL                         R32 10
      284 DUPTABLE                         R33 K71 [{["value"], ["testId"] = "Rows", ["historyState"], ["getNextState"], ["minimum"] = 1, ["maximum"]}]
      285 DUPCLOSURE                       R36 K72 [PROTO_10]
      286 NAMECALL                         R34 R2 K62 ["map"]
      288 CALL                             R34 2 1
      289 SETTABLEKS                       R34 R33 K29 ["value"]
      291 GETTABLEKS                       R34 R0 K5 ["slicerStateHistory"]
      293 SETTABLEKS                       R34 R33 K30 ["historyState"]
      295 SETTABLEKS                       R6 R33 K31 ["getNextState"]
      297 GETTABLEKS                       R34 R3 K73 ["Y"]
      299 SETTABLEKS                       R34 R33 K59 ["maximum"]
      301 CALL                             R31 2 1
      302 SETTABLEKS                       R31 R30 K54 ["Input"]
      304 CALL                             R27 3 1
      305 SETTABLEKS                       R27 R26 K48 ["Count"]
      307 GETUPVAL                         R27 0
      308 GETTABLEKS                       R27 R27 K15 ["createElement"]
      310 GETUPVAL                         R28 5
      311 GETTABLEKS                       R28 R28 K16 ["View"]
      313 DUPTABLE                         R29 K53 [{["tag"] = "auto-y fill", ["LayoutOrder"]}]
      314 MOVE                             R30 R10
      315 CALL                             R30 0 1
      316 SETTABLEKS                       R30 R29 K52 ["LayoutOrder"]
      318 DUPTABLE                         R30 K55 [{"Input"}]
      319 GETUPVAL                         R31 0
      320 GETTABLEKS                       R31 R31 K15 ["createElement"]
      322 GETUPVAL                         R32 10
      323 DUPTABLE                         R33 K75 [{["value"], ["testId"] = "RowHeight", ["historyState"], ["getNextState"], ["minimum"] = 1, ["maximum"], ["suffix"] = "px"}]
      324 DUPCLOSURE                       R36 K76 [PROTO_11]
      325 NAMECALL                         R34 R2 K62 ["map"]
      327 CALL                             R34 2 1
      328 SETTABLEKS                       R34 R33 K29 ["value"]
      330 GETTABLEKS                       R34 R0 K5 ["slicerStateHistory"]
      332 SETTABLEKS                       R34 R33 K30 ["historyState"]
      334 SETTABLEKS                       R8 R33 K31 ["getNextState"]
      336 GETTABLEKS                       R34 R3 K73 ["Y"]
      338 SETTABLEKS                       R34 R33 K59 ["maximum"]
      340 CALL                             R31 2 1
      341 SETTABLEKS                       R31 R30 K54 ["Input"]
      343 CALL                             R27 3 1
      344 SETTABLEKS                       R27 R26 K69 ["Height"]
      346 CALL                             R23 3 1
      347 SETTABLEKS                       R23 R22 K44 ["Inputs"]
      349 CALL                             R19 3 1
      350 SETTABLEKS                       R19 R18 K42 ["Rows"]
      352 CALL                             R15 3 1
      353 SETTABLEKS                       R15 R14 K21 ["SlicingOptions"]
      355 GETUPVAL                         R15 0
      356 GETTABLEKS                       R15 R15 K15 ["createElement"]
      358 GETUPVAL                         R16 8
      359 DUPTABLE                         R17 K39 [{"text", "layoutOrder"}]
      360 LOADK                            R20 K40 ["Slicer"]
      361 LOADK                            R21 K22 ["ClipOptions"]
      362 NAMECALL                         R18 R1 K37 ["getText"]
      364 CALL                             R18 3 1
      365 SETTABLEKS                       R18 R17 K27 ["text"]
      367 MOVE                             R18 R10
      368 CALL                             R18 0 1
      369 SETTABLEKS                       R18 R17 K28 ["layoutOrder"]
      371 DUPTABLE                         R18 K78 [{"Speed"}]
      372 GETUPVAL                         R19 0
      373 GETTABLEKS                       R19 R19 K15 ["createElement"]
      375 GETUPVAL                         R20 11
      376 DUPTABLE                         R21 K80 [{["text"], ["layoutOrder"], ["historyState"], ["getNextState"], ["value"], ["minimum"] = 1, ["suffix"] = "FPS"}]
      377 LOADK                            R24 K81 ["Importer"]
      378 LOADK                            R25 K82 ["ClipFPS"]
      379 NAMECALL                         R22 R1 K37 ["getText"]
      381 CALL                             R22 3 1
      382 SETTABLEKS                       R22 R21 K27 ["text"]
      384 MOVE                             R22 R10
      385 CALL                             R22 0 1
      386 SETTABLEKS                       R22 R21 K28 ["layoutOrder"]
      388 GETTABLEKS                       R22 R0 K5 ["slicerStateHistory"]
      390 SETTABLEKS                       R22 R21 K30 ["historyState"]
      392 SETTABLEKS                       R9 R21 K31 ["getNextState"]
      394 DUPCLOSURE                       R24 K83 [PROTO_12]
      395 NAMECALL                         R22 R2 K62 ["map"]
      397 CALL                             R22 2 1
      398 SETTABLEKS                       R22 R21 K29 ["value"]
      400 CALL                             R19 2 1
      401 SETTABLEKS                       R19 R18 K77 ["Speed"]
      403 CALL                             R15 3 1
      404 SETTABLEKS                       R15 R14 K22 ["ClipOptions"]
      406 GETUPVAL                         R15 0
      407 GETTABLEKS                       R15 R15 K15 ["createElement"]
      409 GETUPVAL                         R16 5
      410 GETTABLEKS                       R16 R16 K16 ["View"]
      412 DUPTABLE                         R17 K85 [{["tag"] = "row align-x-right gap-medium size-full-0 auto-y padding-x-small", ["LayoutOrder"]}]
      413 MOVE                             R18 R10
      414 CALL                             R18 0 1
      415 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      417 DUPTABLE                         R18 K87 [{"Reset"}]
      418 GETUPVAL                         R19 0
      419 GETTABLEKS                       R19 R19 K15 ["createElement"]
      421 GETUPVAL                         R20 5
      422 GETTABLEKS                       R20 R20 K88 ["Button"]
      424 DUPTABLE                         R21 K93 [{"text", "variant", "size", "isDisabled", "onActivated", "LayoutOrder"}]
      425 LOADK                            R24 K40 ["Slicer"]
      426 LOADK                            R25 K86 ["Reset"]
      427 NAMECALL                         R22 R1 K37 ["getText"]
      429 CALL                             R22 3 1
      430 SETTABLEKS                       R22 R21 K27 ["text"]
      432 GETUPVAL                         R22 5
      433 GETTABLEKS                       R22 R22 K94 ["Enums"]
      435 GETTABLEKS                       R22 R22 K95 ["ButtonVariant"]
      437 GETTABLEKS                       R22 R22 K96 ["Utility"]
      439 SETTABLEKS                       R22 R21 K89 ["variant"]
      441 GETUPVAL                         R22 5
      442 GETTABLEKS                       R22 R22 K94 ["Enums"]
      444 GETTABLEKS                       R22 R22 K97 ["InputSize"]
      446 GETTABLEKS                       R22 R22 K98 ["Small"]
      448 SETTABLEKS                       R22 R21 K90 ["size"]
      450 GETTABLEKS                       R22 R0 K99 ["busy"]
      452 SETTABLEKS                       R22 R21 K91 ["isDisabled"]
      454 GETTABLEKS                       R22 R0 K100 ["onReset"]
      456 SETTABLEKS                       R22 R21 K92 ["onActivated"]
      458 MOVE                             R22 R10
      459 CALL                             R22 0 1
      460 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
      462 CALL                             R19 2 1
      463 SETTABLEKS                       R19 R18 K86 ["Reset"]
      465 CALL                             R15 3 1
      466 SETTABLEKS                       R15 R14 K23 ["Actions"]
      468 GETUPVAL                         R15 0
      469 GETTABLEKS                       R15 R15 K15 ["createElement"]
      471 GETUPVAL                         R16 5
      472 GETTABLEKS                       R16 R16 K16 ["View"]
      474 DUPTABLE                         R17 K102 [{["tag"] = "fill", ["LayoutOrder"]}]
      475 MOVE                             R18 R10
      476 CALL                             R18 0 1
      477 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      479 CALL                             R15 2 1
      480 SETTABLEKS                       R15 R14 K24 ["Gap3"]
      482 GETUPVAL                         R15 0
      483 GETTABLEKS                       R15 R15 K15 ["createElement"]
      485 GETUPVAL                         R16 5
      486 GETTABLEKS                       R16 R16 K103 ["Text"]
      488 DUPTABLE                         R17 K105 [{["Text"], ["LayoutOrder"], ["tag"] = "auto-xy text-caption-small"}]
      489 NEWCLOSURE                       R20 P12
      490 CAPTURE                          VAL R1
      491 NAMECALL                         R18 R2 K62 ["map"]
      493 CALL                             R18 2 1
      494 SETTABLEKS                       R18 R17 K103 ["Text"]
      496 MOVE                             R18 R10
      497 CALL                             R18 0 1
      498 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      500 CALL                             R15 2 1
      501 SETTABLEKS                       R15 R14 K25 ["FrameCount"]
      503 CALL                             R11 3 -1
      504 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["HistoryNumberInput"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Components"]
       29 GETTABLEKS                       R4 R4 K11 ["MetadataNumberInput"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K9 ["Components"]
       38 GETTABLEKS                       R5 R5 K12 ["MetadataRow"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K8 ["Src"]
       45 GETTABLEKS                       R6 R6 K9 ["Components"]
       47 GETTABLEKS                       R6 R6 K13 ["MetadataSection"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Src"]
       54 GETTABLEKS                       R7 R7 K9 ["Components"]
       56 GETTABLEKS                       R7 R7 K14 ["MetadataTextInput"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Packages"]
       63 GETTABLEKS                       R8 R8 K15 ["React"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Packages"]
       70 GETTABLEKS                       R9 R9 K16 ["ReactUtils"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K6 ["Packages"]
       77 GETTABLEKS                       R10 R10 K17 ["Signals"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETTABLEKS                       R11 R0 K6 ["Packages"]
       84 GETTABLEKS                       R11 R11 K18 ["SignalsReact"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K6 ["Packages"]
       91 GETTABLEKS                       R12 R12 K19 ["StudioFoundation"]
       93 CALL                             R11 1 1
       94 GETIMPORT                        R12 K5 [require]
       96 GETTABLEKS                       R13 R0 K8 ["Src"]
       98 GETTABLEKS                       R13 R13 K20 ["Types"]
      100 CALL                             R12 1 1
      101 GETIMPORT                        R13 K5 [require]
      103 GETTABLEKS                       R14 R0 K8 ["Src"]
      105 GETTABLEKS                       R14 R14 K21 ["Libraries"]
      107 GETTABLEKS                       R14 R14 K22 ["isBlank"]
      109 CALL                             R13 1 1
      110 GETIMPORT                        R14 K5 [require]
      112 GETTABLEKS                       R15 R0 K8 ["Src"]
      114 GETTABLEKS                       R15 R15 K21 ["Libraries"]
      116 GETTABLEKS                       R15 R15 K23 ["useHistoryState"]
      118 CALL                             R14 1 1
      119 DUPCLOSURE                       R15 K24 [PROTO_14]
      120 CAPTURE                          VAL R7
      121 CAPTURE                          VAL R11
      122 CAPTURE                          VAL R10
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R8
      125 CAPTURE                          VAL R1
      126 CAPTURE                          VAL R6
      127 CAPTURE                          VAL R13
      128 CAPTURE                          VAL R5
      129 CAPTURE                          VAL R4
      130 CAPTURE                          VAL R2
      131 CAPTURE                          VAL R3
      132 RETURN                           R15 1
