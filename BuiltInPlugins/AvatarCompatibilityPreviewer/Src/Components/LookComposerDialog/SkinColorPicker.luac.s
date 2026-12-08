PROTO_0:
        0 ADDK                             R1 R0 K0 [1]
        1 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETTABLEKS                       R2 R0 K1 ["fromPicker"]
        5 NOT                              R1 R2
        6 GETUPVAL                         R2 0
        7 DUPTABLE                         R3 K4 [{["fromPicker"] = False, ["previousColor"]}]
        8 GETUPVAL                         R4 1
        9 GETTABLEKS                       R4 R4 K5 ["selectedColor"]
       11 SETTABLEKS                       R4 R3 K3 ["previousColor"]
       13 SETTABLEKS                       R3 R2 K0 ["current"]
       15 GETUPVAL                         R2 2
       16 GETUPVAL                         R3 3
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K5 ["selectedColor"]
       20 CALL                             R3 1 -1
       21 CALL                             R2 -1 0
       22 GETUPVAL                         R2 4
       23 LOADNIL                          R3
       24 CALL                             R2 1 0
       25 GETUPVAL                         R2 5
       26 GETTABLEKS                       R2 R2 K6 ["enabled"]
       28 JUMPIFNOT                        R2 ; [+11]
       29 JUMPIFNOT                        R1 ; [+10]
       30 GETTABLEKS                       R2 R0 K3 ["previousColor"]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K5 ["selectedColor"]
       35 JUMPIFEQ                         R2 R3 ; [+4]
       37 GETUPVAL                         R2 6
       38 DUPCLOSURE                       R3 K7 [PROTO_0]
       39 CALL                             R2 1 0
       40 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 LOADB                            R3 1
        4 SETTABLEKS                       R3 R2 K1 ["fromPicker"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["onColorChanged"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R1 K1 ["fromPicker"]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K2 ["onColorChanged"]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 2
        6 JUMPIFNOT                        R1 ; [+4]
        7 GETUPVAL                         R3 2
        8 LOADNIL                          R4
        9 CALL                             R3 1 0
       10 RETURN                           R0 0
       11 GETUPVAL                         R3 2
       12 MOVE                             R4 R2
       13 CALL                             R3 1 0
       14 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 2
        3 JUMPIFNOT                        R0 ; [+15]
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K0 ["current"]
        7 LOADB                            R3 0
        8 SETTABLEKS                       R3 R2 K1 ["fromPicker"]
       10 GETUPVAL                         R2 3
       11 GETTABLEKS                       R2 R2 K2 ["onColorChanged"]
       13 MOVE                             R3 R0
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 4
       16 LOADNIL                          R3
       17 CALL                             R2 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 4
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["disable"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 NEWTABLE                         R0 0 0
        2 GETIMPORT                        R1 K1 [ipairs]
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 3
        6 FORGPREP_INEXT                   R1
        7 GETUPVAL                         R7 1
        8 GETTABLEKS                       R7 R7 K2 ["selectedColor"]
       10 JUMPIFEQ                         R5 R7 ; [+2]
       12 LOADB                            R6 0 +1
       13 LOADB                            R6 1
       14 FASTCALL1                        TOSTRING R4 ; [+3]
       15 MOVE                             R8 R4
       16 GETIMPORT                        R7 K4 [tostring]
       18 CALL                             R7 1 1
       19 GETUPVAL                         R8 2
       20 GETTABLEKS                       R8 R8 K5 ["createElement"]
       22 GETUPVAL                         R9 3
       23 DUPTABLE                         R10 K11 [{["tag"] = "stroke-standard stroke-default radius-small", ["Size"], ["LayoutOrder"], ["onActivated"]}]
       24 GETIMPORT                        R11 K14 [UDim2.fromOffset]
       26 LOADN                            R12 24
       27 LOADN                            R13 24
       28 CALL                             R11 2 1
       29 SETTABLEKS                       R11 R10 K8 ["Size"]
       31 SETTABLEKS                       R4 R10 K9 ["LayoutOrder"]
       33 NEWCLOSURE                       R11 P0
       34 CAPTURE                          UPVAL U4
       35 CAPTURE                          VAL R5
       36 SETTABLEKS                       R11 R10 K10 ["onActivated"]
       38 DUPTABLE                         R11 K16 [{"ColorSwatch"}]
       39 GETUPVAL                         R12 2
       40 GETTABLEKS                       R12 R12 K5 ["createElement"]
       42 LOADK                            R13 K17 ["Frame"]
       43 DUPTABLE                         R14 K20 [{"Size", "BackgroundColor3", "BorderSizePixel"}]
       44 GETIMPORT                        R15 K22 [UDim2.fromScale]
       46 LOADN                            R16 1
       47 LOADN                            R17 1
       48 CALL                             R15 2 1
       49 SETTABLEKS                       R15 R14 K8 ["Size"]
       51 SETTABLEKS                       R5 R14 K18 ["BackgroundColor3"]
       53 JUMPIFNOT                        R6 ; [+2]
       54 LOADN                            R15 2
       55 JUMP                             ; [+1]
       56 LOADN                            R15 1
       57 SETTABLEKS                       R15 R14 K19 ["BorderSizePixel"]
       59 DUPTABLE                         R15 K24 [{"UICorner"}]
       60 GETUPVAL                         R16 2
       61 GETTABLEKS                       R16 R16 K5 ["createElement"]
       63 LOADK                            R17 K23 ["UICorner"]
       64 DUPTABLE                         R18 K26 [{"CornerRadius"}]
       65 GETIMPORT                        R19 K29 [UDim.new]
       67 LOADN                            R20 0
       68 LOADN                            R21 4
       69 CALL                             R19 2 1
       70 SETTABLEKS                       R19 R18 K25 ["CornerRadius"]
       72 CALL                             R16 2 1
       73 SETTABLEKS                       R16 R15 K23 ["UICorner"]
       75 CALL                             R12 3 1
       76 SETTABLEKS                       R12 R11 K15 ["ColorSwatch"]
       78 CALL                             R8 3 1
       79 SETTABLE                         R8 R0 R7
       80 FORGLOOP                         R1 2 [inext] ; [-74]
       82 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 GETUPVAL                         R1 1
        6 NAMECALL                         R1 R1 K0 ["use"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 2
       10 LOADB                            R3 0
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R4 R0 K1 ["selectedColor"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 4
       17 GETTABLEKS                       R4 R4 K2 ["useState"]
       19 MOVE                             R5 R3
       20 CALL                             R4 1 2
       21 GETUPVAL                         R6 4
       22 GETTABLEKS                       R6 R6 K2 ["useState"]
       24 LOADNIL                          R7
       25 CALL                             R6 1 2
       26 GETUPVAL                         R8 4
       27 GETTABLEKS                       R8 R8 K2 ["useState"]
       29 LOADN                            R9 0
       30 CALL                             R8 1 2
       31 GETUPVAL                         R10 4
       32 GETTABLEKS                       R10 R10 K3 ["useRef"]
       34 DUPTABLE                         R11 K7 [{["fromPicker"] = False, ["previousColor"]}]
       35 GETTABLEKS                       R12 R0 K1 ["selectedColor"]
       37 SETTABLEKS                       R12 R11 K6 ["previousColor"]
       39 CALL                             R10 1 1
       40 GETUPVAL                         R11 4
       41 GETTABLEKS                       R11 R11 K8 ["useEffect"]
       43 NEWCLOSURE                       R12 P0
       44 CAPTURE                          VAL R10
       45 CAPTURE                          VAL R0
       46 CAPTURE                          VAL R5
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R7
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R9
       51 NEWTABLE                         R13 0 2
       53 GETTABLEKS                       R14 R0 K1 ["selectedColor"]
       55 GETTABLEKS                       R15 R2 K9 ["enabled"]
       57 SETLIST                          R13 R14 2 [1]
       59 CALL                             R11 2 0
       60 GETUPVAL                         R11 4
       61 GETTABLEKS                       R11 R11 K10 ["useCallback"]
       63 NEWCLOSURE                       R12 P1
       64 CAPTURE                          VAL R10
       65 CAPTURE                          VAL R0
       66 NEWTABLE                         R13 0 1
       68 GETTABLEKS                       R14 R0 K11 ["onColorChanged"]
       70 SETLIST                          R13 R14 1 [1]
       72 CALL                             R11 2 1
       73 GETUPVAL                         R12 4
       74 GETTABLEKS                       R12 R12 K10 ["useCallback"]
       76 NEWCLOSURE                       R13 P2
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R0
       79 NEWTABLE                         R14 0 1
       81 GETTABLEKS                       R15 R0 K11 ["onColorChanged"]
       83 SETLIST                          R14 R15 1 [1]
       85 CALL                             R12 2 1
       86 GETUPVAL                         R13 4
       87 GETTABLEKS                       R13 R13 K10 ["useCallback"]
       89 NEWCLOSURE                       R14 P3
       90 CAPTURE                          VAL R5
       91 CAPTURE                          UPVAL U5
       92 CAPTURE                          VAL R7
       93 NEWTABLE                         R15 0 0
       95 CALL                             R13 2 1
       96 GETUPVAL                         R14 4
       97 GETTABLEKS                       R14 R14 K10 ["useCallback"]
       99 NEWCLOSURE                       R15 P4
      100 CAPTURE                          UPVAL U5
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R0
      104 CAPTURE                          VAL R7
      105 NEWTABLE                         R16 0 2
      107 MOVE                             R17 R4
      108 GETTABLEKS                       R18 R0 K11 ["onColorChanged"]
      110 SETLIST                          R16 R17 2 [1]
      112 CALL                             R14 2 1
      113 GETUPVAL                         R15 4
      114 GETTABLEKS                       R15 R15 K10 ["useCallback"]
      116 NEWCLOSURE                       R16 P5
      117 CAPTURE                          VAL R6
      118 CAPTURE                          VAL R2
      119 NEWTABLE                         R17 0 2
      121 MOVE                             R18 R6
      122 GETTABLEKS                       R19 R2 K12 ["disable"]
      124 SETLIST                          R17 R18 2 [1]
      126 CALL                             R15 2 1
      127 GETUPVAL                         R16 4
      128 GETTABLEKS                       R16 R16 K13 ["useMemo"]
      130 NEWCLOSURE                       R17 P6
      131 CAPTURE                          UPVAL U6
      132 CAPTURE                          VAL R0
      133 CAPTURE                          UPVAL U4
      134 CAPTURE                          UPVAL U7
      135 CAPTURE                          VAL R12
      136 NEWTABLE                         R18 0 2
      138 GETTABLEKS                       R19 R0 K1 ["selectedColor"]
      140 MOVE                             R20 R12
      141 SETLIST                          R18 R19 2 [1]
      143 CALL                             R16 2 1
      144 JUMPIFNOT                        R6 ; [+12]
      145 GETUPVAL                         R19 8
      146 GETTABLE                         R18 R19 R6
      147 JUMPIFNOT                        R18 ; [+7]
      148 LOADK                            R19 K14 ["LookComposerDialog"]
      149 GETUPVAL                         R21 8
      150 GETTABLE                         R20 R21 R6
      151 NAMECALL                         R17 R1 K15 ["getText"]
      153 CALL                             R17 3 1
      154 JUMPIF                           R17 ; [+3]
      155 MOVE                             R17 R6
      156 JUMP                             ; [+1]
      157 LOADNIL                          R17
      158 GETUPVAL                         R18 9
      159 GETTABLEKS                       R18 R18 K16 ["new"]
      161 CALL                             R18 0 1
      162 GETUPVAL                         R19 4
      163 GETTABLEKS                       R19 R19 K17 ["createElement"]
      165 GETUPVAL                         R20 7
      166 DUPTABLE                         R21 K23 [{["tag"] = "col gap-small auto-y", ["Size"], ["AutomaticSize"], ["LayoutOrder"]}]
      167 GETIMPORT                        R22 K26 [UDim2.fromScale]
      169 LOADN                            R23 1
      170 LOADN                            R24 0
      171 CALL                             R22 2 1
      172 SETTABLEKS                       R22 R21 K20 ["Size"]
      174 GETIMPORT                        R22 K29 [Enum.AutomaticSize.Y]
      176 SETTABLEKS                       R22 R21 K21 ["AutomaticSize"]
      178 GETTABLEKS                       R22 R0 K22 ["LayoutOrder"]
      180 SETTABLEKS                       R22 R21 K22 ["LayoutOrder"]
      182 DUPTABLE                         R22 K32 [{"Title", "PopoverWrapper"}]
      183 GETUPVAL                         R23 4
      184 GETTABLEKS                       R23 R23 K17 ["createElement"]
      186 GETUPVAL                         R24 10
      187 DUPTABLE                         R25 K35 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"]}]
      188 LOADK                            R28 K14 ["LookComposerDialog"]
      189 LOADK                            R29 K36 ["ThumbnailSkinTone"]
      190 NAMECALL                         R26 R1 K15 ["getText"]
      192 CALL                             R26 3 1
      193 SETTABLEKS                       R26 R25 K33 ["Text"]
      195 NAMECALL                         R26 R18 K37 ["getNextOrder"]
      197 CALL                             R26 1 1
      198 SETTABLEKS                       R26 R25 K22 ["LayoutOrder"]
      200 CALL                             R23 2 1
      201 SETTABLEKS                       R23 R22 K30 ["Title"]
      203 GETUPVAL                         R23 4
      204 GETTABLEKS                       R23 R23 K17 ["createElement"]
      206 GETUPVAL                         R24 7
      207 DUPTABLE                         R25 K39 [{["tag"] = "col gap-xsmall", ["Size"], ["LayoutOrder"]}]
      208 GETIMPORT                        R26 K40 [UDim2.new]
      210 LOADN                            R27 1
      211 LOADN                            R28 0
      212 LOADN                            R29 0
      213 LOADN                            R30 32
      214 CALL                             R26 4 1
      215 SETTABLEKS                       R26 R25 K20 ["Size"]
      217 NAMECALL                         R26 R18 K37 ["getNextOrder"]
      219 CALL                             R26 1 1
      220 SETTABLEKS                       R26 R25 K22 ["LayoutOrder"]
      222 DUPTABLE                         R26 K42 [{"PopoverRoot"}]
      223 GETUPVAL                         R27 4
      224 GETTABLEKS                       R27 R27 K17 ["createElement"]
      226 GETUPVAL                         R28 7
      227 DUPTABLE                         R29 K43 [{"LayoutOrder", "Size"}]
      228 NAMECALL                         R30 R18 K37 ["getNextOrder"]
      230 CALL                             R30 1 1
      231 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      233 GETIMPORT                        R30 K40 [UDim2.new]
      235 LOADN                            R31 1
      236 LOADN                            R32 0
      237 LOADN                            R33 0
      238 LOADN                            R34 28
      239 CALL                             R30 4 1
      240 SETTABLEKS                       R30 R29 K20 ["Size"]
      242 DUPTABLE                         R30 K45 [{"Root"}]
      243 GETUPVAL                         R31 4
      244 GETTABLEKS                       R31 R31 K17 ["createElement"]
      246 GETUPVAL                         R32 11
      247 GETTABLEKS                       R32 R32 K44 ["Root"]
      249 DUPTABLE                         R33 K47 [{"isOpen"}]
      250 GETTABLEKS                       R34 R2 K9 ["enabled"]
      252 SETTABLEKS                       R34 R33 K46 ["isOpen"]
      254 DUPTABLE                         R34 K50 [{"Anchor", "Content"}]
      255 GETUPVAL                         R35 4
      256 GETTABLEKS                       R35 R35 K17 ["createElement"]
      258 GETUPVAL                         R36 11
      259 GETTABLEKS                       R36 R36 K48 ["Anchor"]
      261 NEWTABLE                         R37 0 0
      263 DUPTABLE                         R38 K52 [{"ColorSwatchButton"}]
      264 GETUPVAL                         R39 4
      265 GETTABLEKS                       R39 R39 K17 ["createElement"]
      267 GETUPVAL                         R40 7
      268 DUPTABLE                         R41 K54 [{"tag", "Size", "onActivated"}]
      269 NEWTABLE                         R42 4 0
      271 LOADB                            R43 1
      272 SETTABLEKS                       R43 R42 K55 ["row align-y-center gap-small padding-small radius-small bg-surface-100"]
      274 JUMPIFNOTEQKNIL                  R6 ; [+2]
      276 LOADB                            R43 0 +1
      277 LOADB                            R43 1
      278 SETTABLEKS                       R43 R42 K56 ["stroke-system-alert"]
      280 JUMPIFEQKNIL                     R6 ; [+2]
      282 LOADB                            R43 0 +1
      283 LOADB                            R43 1
      284 SETTABLEKS                       R43 R42 K57 ["stroke-default"]
      286 SETTABLEKS                       R42 R41 K18 ["tag"]
      288 GETIMPORT                        R42 K40 [UDim2.new]
      290 LOADN                            R43 1
      291 LOADN                            R44 0
      292 LOADN                            R45 0
      293 LOADN                            R46 28
      294 CALL                             R42 4 1
      295 SETTABLEKS                       R42 R41 K20 ["Size"]
      297 GETTABLEKS                       R42 R2 K58 ["toggle"]
      299 SETTABLEKS                       R42 R41 K53 ["onActivated"]
      301 DUPTABLE                         R42 K61 [{"ColorSwatch", "ColorLabelContainer"}]
      302 GETUPVAL                         R43 4
      303 GETTABLEKS                       R43 R43 K17 ["createElement"]
      305 LOADK                            R44 K62 ["Frame"]
      306 DUPTABLE                         R45 K66 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      307 GETIMPORT                        R46 K68 [UDim2.fromOffset]
      309 LOADN                            R47 18
      310 LOADN                            R48 18
      311 CALL                             R46 2 1
      312 SETTABLEKS                       R46 R45 K20 ["Size"]
      314 GETTABLEKS                       R46 R0 K1 ["selectedColor"]
      316 SETTABLEKS                       R46 R45 K63 ["BackgroundColor3"]
      318 NAMECALL                         R46 R18 K37 ["getNextOrder"]
      320 CALL                             R46 1 1
      321 SETTABLEKS                       R46 R45 K22 ["LayoutOrder"]
      323 DUPTABLE                         R46 K70 [{"UICorner"}]
      324 GETUPVAL                         R47 4
      325 GETTABLEKS                       R47 R47 K17 ["createElement"]
      327 LOADK                            R48 K69 ["UICorner"]
      328 DUPTABLE                         R49 K72 [{"CornerRadius"}]
      329 GETIMPORT                        R50 K74 [UDim.new]
      331 LOADN                            R51 0
      332 LOADN                            R52 4
      333 CALL                             R50 2 1
      334 SETTABLEKS                       R50 R49 K71 ["CornerRadius"]
      336 CALL                             R47 2 1
      337 SETTABLEKS                       R47 R46 K69 ["UICorner"]
      339 CALL                             R43 3 1
      340 SETTABLEKS                       R43 R42 K59 ["ColorSwatch"]
      342 GETUPVAL                         R43 4
      343 GETTABLEKS                       R43 R43 K17 ["createElement"]
      345 GETUPVAL                         R44 7
      346 DUPTABLE                         R45 K76 [{["tag"] = "row align-y-center gap-xsmall", ["LayoutOrder"], ["AutomaticSize"]}]
      347 NAMECALL                         R46 R18 K37 ["getNextOrder"]
      349 CALL                             R46 1 1
      350 SETTABLEKS                       R46 R45 K22 ["LayoutOrder"]
      352 GETIMPORT                        R46 K78 [Enum.AutomaticSize.X]
      354 SETTABLEKS                       R46 R45 K21 ["AutomaticSize"]
      356 DUPTABLE                         R46 K81 [{"ColorLabel", "HexErrorMessage"}]
      357 GETUPVAL                         R47 4
      358 GETTABLEKS                       R47 R47 K17 ["createElement"]
      360 GETUPVAL                         R48 12
      361 DUPTABLE                         R49 K89 [{["text"], ["label"] = "", ["size"], ["width"], ["onChanged"], ["onFocusLost"]}]
      362 SETTABLEKS                       R4 R49 K82 ["text"]
      364 GETUPVAL                         R50 13
      365 GETTABLEKS                       R50 R50 K90 ["Enums"]
      367 GETTABLEKS                       R50 R50 K91 ["InputSize"]
      369 GETTABLEKS                       R50 R50 K92 ["XSmall"]
      371 SETTABLEKS                       R50 R49 K85 ["size"]
      373 GETIMPORT                        R50 K74 [UDim.new]
      375 LOADN                            R51 0
      376 LOADN                            R52 80
      377 CALL                             R50 2 1
      378 SETTABLEKS                       R50 R49 K86 ["width"]
      380 SETTABLEKS                       R13 R49 K87 ["onChanged"]
      382 SETTABLEKS                       R14 R49 K88 ["onFocusLost"]
      384 CALL                             R47 2 1
      385 SETTABLEKS                       R47 R46 K79 ["ColorLabel"]
      387 JUMPIFNOT                        R6 ; [+52]
      388 GETUPVAL                         R47 4
      389 GETTABLEKS                       R47 R47 K17 ["createElement"]
      391 GETUPVAL                         R48 7
      392 DUPTABLE                         R49 K94 [{["tag"] = "row align-y-center", ["LayoutOrder"], ["AutomaticSize"]}]
      393 NAMECALL                         R50 R18 K37 ["getNextOrder"]
      395 CALL                             R50 1 1
      396 SETTABLEKS                       R50 R49 K22 ["LayoutOrder"]
      398 GETIMPORT                        R50 K78 [Enum.AutomaticSize.X]
      400 SETTABLEKS                       R50 R49 K21 ["AutomaticSize"]
      402 DUPTABLE                         R50 K97 [{"Spacer", "ErrorText"}]
      403 GETUPVAL                         R51 4
      404 GETTABLEKS                       R51 R51 K17 ["createElement"]
      406 LOADK                            R52 K62 ["Frame"]
      407 DUPTABLE                         R53 K100 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      408 GETIMPORT                        R54 K68 [UDim2.fromOffset]
      410 LOADN                            R55 8
      411 LOADN                            R56 0
      412 CALL                             R54 2 1
      413 SETTABLEKS                       R54 R53 K20 ["Size"]
      415 NAMECALL                         R54 R18 K37 ["getNextOrder"]
      417 CALL                             R54 1 1
      418 SETTABLEKS                       R54 R53 K22 ["LayoutOrder"]
      420 CALL                             R51 2 1
      421 SETTABLEKS                       R51 R50 K95 ["Spacer"]
      423 GETUPVAL                         R51 4
      424 GETTABLEKS                       R51 R51 K17 ["createElement"]
      426 GETUPVAL                         R52 10
      427 DUPTABLE                         R53 K102 [{["tag"] = "auto-xy text-body-small content-alert", ["Text"], ["LayoutOrder"]}]
      428 SETTABLEKS                       R17 R53 K33 ["Text"]
      430 NAMECALL                         R54 R18 K37 ["getNextOrder"]
      432 CALL                             R54 1 1
      433 SETTABLEKS                       R54 R53 K22 ["LayoutOrder"]
      435 CALL                             R51 2 1
      436 SETTABLEKS                       R51 R50 K96 ["ErrorText"]
      438 CALL                             R47 3 1
      439 JUMPIF                           R47 ; [+1]
      440 LOADNIL                          R47
      441 SETTABLEKS                       R47 R46 K80 ["HexErrorMessage"]
      443 CALL                             R43 3 1
      444 SETTABLEKS                       R43 R42 K60 ["ColorLabelContainer"]
      446 CALL                             R39 3 1
      447 SETTABLEKS                       R39 R38 K51 ["ColorSwatchButton"]
      449 CALL                             R35 3 1
      450 SETTABLEKS                       R35 R34 K48 ["Anchor"]
      452 GETUPVAL                         R35 4
      453 GETTABLEKS                       R35 R35 K17 ["createElement"]
      455 GETUPVAL                         R36 11
      456 GETTABLEKS                       R36 R36 K49 ["Content"]
      458 DUPTABLE                         R37 K107 [{["onPressedOutside"], ["side"], ["align"], ["hasArrow"] = False}]
      459 SETTABLEKS                       R15 R37 K103 ["onPressedOutside"]
      461 GETUPVAL                         R38 13
      462 GETTABLEKS                       R38 R38 K90 ["Enums"]
      464 GETTABLEKS                       R38 R38 K108 ["PopoverSide"]
      466 GETTABLEKS                       R38 R38 K109 ["Bottom"]
      468 SETTABLEKS                       R38 R37 K104 ["side"]
      470 GETUPVAL                         R38 13
      471 GETTABLEKS                       R38 R38 K90 ["Enums"]
      473 GETTABLEKS                       R38 R38 K110 ["PopoverAlign"]
      475 GETTABLEKS                       R38 R38 K111 ["Start"]
      477 SETTABLEKS                       R38 R37 K105 ["align"]
      479 GETTABLEKS                       R38 R2 K9 ["enabled"]
      481 JUMPIFNOT                        R38 ; [+93]
      482 GETUPVAL                         R38 4
      483 GETTABLEKS                       R38 R38 K17 ["createElement"]
      485 GETUPVAL                         R39 7
      486 DUPTABLE                         R40 K114 [{["tag"] = "col gap-small auto-xy padding-small stroke-default radius-small bg-surface-100", ["ClipsDescendants"] = False}]
      487 DUPTABLE                         R41 K117 [{"Picker", "Spacer", "PresetsSection"}]
      488 GETUPVAL                         R42 4
      489 GETTABLEKS                       R42 R42 K17 ["createElement"]
      491 GETUPVAL                         R43 7
      492 DUPTABLE                         R44 K118 [{"Size", "LayoutOrder"}]
      493 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      495 LOADN                            R46 282
      496 LOADN                            R47 150
      497 CALL                             R45 2 1
      498 SETTABLEKS                       R45 R44 K20 ["Size"]
      500 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      502 CALL                             R45 1 1
      503 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      505 DUPTABLE                         R45 K120 [{"ColorPickerComponent"}]
      506 GETUPVAL                         R46 4
      507 GETTABLEKS                       R46 R46 K17 ["createElement"]
      509 GETUPVAL                         R47 13
      510 GETTABLEKS                       R47 R47 K121 ["ColorPicker"]
      512 DUPTABLE                         R48 K125 [{"key", "initialColor", "availableModes", "onColorChanged"}]
      513 SETTABLEKS                       R8 R48 K122 ["key"]
      515 GETTABLEKS                       R49 R0 K1 ["selectedColor"]
      517 SETTABLEKS                       R49 R48 K123 ["initialColor"]
      519 GETUPVAL                         R49 14
      520 SETTABLEKS                       R49 R48 K124 ["availableModes"]
      522 SETTABLEKS                       R11 R48 K11 ["onColorChanged"]
      524 CALL                             R46 2 1
      525 SETTABLEKS                       R46 R45 K119 ["ColorPickerComponent"]
      527 CALL                             R42 3 1
      528 SETTABLEKS                       R42 R41 K115 ["Picker"]
      530 GETUPVAL                         R42 4
      531 GETTABLEKS                       R42 R42 K17 ["createElement"]
      533 GETUPVAL                         R43 7
      534 DUPTABLE                         R44 K118 [{"Size", "LayoutOrder"}]
      535 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      537 LOADN                            R46 282
      538 LOADN                            R47 65
      539 CALL                             R45 2 1
      540 SETTABLEKS                       R45 R44 K20 ["Size"]
      542 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      544 CALL                             R45 1 1
      545 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      547 CALL                             R42 2 1
      548 SETTABLEKS                       R42 R41 K95 ["Spacer"]
      550 GETUPVAL                         R42 4
      551 GETTABLEKS                       R42 R42 K17 ["createElement"]
      553 GETUPVAL                         R43 7
      554 DUPTABLE                         R44 K128 [{["tag"] = "align-x-center", ["layout"], ["LayoutOrder"], ["Size"]}]
      555 GETUPVAL                         R45 15
      556 SETTABLEKS                       R45 R44 K127 ["layout"]
      558 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      560 CALL                             R45 1 1
      561 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      563 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      565 LOADN                            R46 282
      566 LOADN                            R47 52
      567 CALL                             R45 2 1
      568 SETTABLEKS                       R45 R44 K20 ["Size"]
      570 MOVE                             R45 R16
      571 CALL                             R42 3 1
      572 SETTABLEKS                       R42 R41 K116 ["PresetsSection"]
      574 CALL                             R38 3 1
      575 CALL                             R35 3 1
      576 SETTABLEKS                       R35 R34 K49 ["Content"]
      578 CALL                             R31 3 1
      579 SETTABLEKS                       R31 R30 K44 ["Root"]
      581 CALL                             R27 3 1
      582 SETTABLEKS                       R27 R26 K41 ["PopoverRoot"]
      584 CALL                             R23 3 1
      585 SETTABLEKS                       R23 R22 K31 ["PopoverWrapper"]
      587 CALL                             R19 3 -1
      588 RETURN                           R19 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["TextInput"]
       27 GETTABLEKS                       R6 R2 K12 ["Popover"]
       29 GETIMPORT                        R7 K5 [require]
       31 GETTABLEKS                       R8 R0 K6 ["Packages"]
       33 GETTABLEKS                       R8 R8 K13 ["Framework"]
       35 CALL                             R7 1 1
       36 GETTABLEKS                       R8 R7 K14 ["ContextServices"]
       38 GETTABLEKS                       R8 R8 K15 ["Localization"]
       40 GETTABLEKS                       R9 R7 K16 ["Util"]
       42 GETTABLEKS                       R9 R9 K17 ["LayoutOrderIterator"]
       44 GETIMPORT                        R10 K5 [require]
       46 GETTABLEKS                       R11 R0 K18 ["Src"]
       48 GETTABLEKS                       R11 R11 K19 ["Hooks"]
       50 GETTABLEKS                       R11 R11 K20 ["useToggleState"]
       52 CALL                             R10 1 1
       53 GETIMPORT                        R11 K5 [require]
       55 GETTABLEKS                       R12 R0 K18 ["Src"]
       57 GETTABLEKS                       R12 R12 K21 ["Flags"]
       59 GETTABLEKS                       R12 R12 K22 ["getFFlagAvatarPreviewerLookComposer"]
       61 CALL                             R11 1 1
       62 GETIMPORT                        R12 K5 [require]
       64 GETTABLEKS                       R13 R0 K18 ["Src"]
       66 GETTABLEKS                       R13 R13 K16 ["Util"]
       68 GETTABLEKS                       R13 R13 K23 ["ColorPickerUtil"]
       70 CALL                             R12 1 1
       71 GETTABLEKS                       R13 R12 K24 ["color3ToHex"]
       73 GETTABLEKS                       R14 R12 K25 ["hexToColor3"]
       75 DUPTABLE                         R15 K31 [{["FillDirection"], ["SortOrder"], ["Wraps"] = True, ["Padding"]}]
       76 GETIMPORT                        R16 K34 [Enum.FillDirection.Horizontal]
       78 SETTABLEKS                       R16 R15 K26 ["FillDirection"]
       80 GETIMPORT                        R16 K36 [Enum.SortOrder.LayoutOrder]
       82 SETTABLEKS                       R16 R15 K27 ["SortOrder"]
       84 GETIMPORT                        R16 K39 [UDim.new]
       86 LOADN                            R17 0
       87 LOADN                            R18 4
       88 CALL                             R16 2 1
       89 SETTABLEKS                       R16 R15 K30 ["Padding"]
       91 NEWTABLE                         R16 0 20
       93 GETIMPORT                        R17 K42 [Color3.fromHex]
       95 LOADK                            R18 K43 ["#312C25"]
       96 CALL                             R17 1 1
       97 GETIMPORT                        R18 K42 [Color3.fromHex]
       99 LOADK                            R19 K44 ["#3D2F25"]
      100 CALL                             R18 1 1
      101 GETIMPORT                        R19 K42 [Color3.fromHex]
      103 LOADK                            R20 K45 ["#5A462E"]
      104 CALL                             R19 1 1
      105 GETIMPORT                        R20 K42 [Color3.fromHex]
      107 LOADK                            R21 K46 ["#60392D"]
      108 CALL                             R20 1 1
      109 GETIMPORT                        R21 K42 [Color3.fromHex]
      111 LOADK                            R22 K47 ["#594234"]
      112 CALL                             R21 1 1
      113 GETIMPORT                        R22 K42 [Color3.fromHex]
      115 LOADK                            R23 K48 ["#8F5424"]
      116 CALL                             R22 1 1
      117 GETIMPORT                        R23 K42 [Color3.fromHex]
      119 LOADK                            R24 K49 ["#74573E"]
      120 CALL                             R23 1 1
      121 GETIMPORT                        R24 K42 [Color3.fromHex]
      123 LOADK                            R25 K50 ["#765243"]
      124 CALL                             R24 1 1
      125 GETIMPORT                        R25 K42 [Color3.fromHex]
      127 LOADK                            R26 K51 ["#AE7966"]
      128 CALL                             R25 1 1
      129 GETIMPORT                        R26 K42 [Color3.fromHex]
      131 LOADK                            R27 K52 ["#AE9381"]
      132 CALL                             R26 1 1
      133 GETIMPORT                        R27 K42 [Color3.fromHex]
      135 LOADK                            R28 K53 ["#CC8E69"]
      136 CALL                             R27 1 1
      137 GETIMPORT                        R28 K42 [Color3.fromHex]
      139 LOADK                            R29 K54 ["#D4A784"]
      140 CALL                             R28 1 1
      141 GETIMPORT                        R29 K42 [Color3.fromHex]
      143 LOADK                            R30 K55 ["#D49E8C"]
      144 CALL                             R29 1 1
      145 GETIMPORT                        R30 K42 [Color3.fromHex]
      147 LOADK                            R31 K56 ["#E8BAAA"]
      148 CALL                             R30 1 1
      149 GETIMPORT                        R31 K42 [Color3.fromHex]
      151 LOADK                            R32 K57 ["#E8B995"]
      152 CALL                             R31 1 1
      153 GETIMPORT                        R32 K42 [Color3.fromHex]
      155 LOADK                            R33 K58 ["#EED6B5"]
      156 CALL                             R32 1 1
      157 SETLIST                          R16 R17 16 [1]
      159 GETIMPORT                        R17 K42 [Color3.fromHex]
      161 LOADK                            R18 K59 ["#F8F8F8"]
      162 CALL                             R17 1 1
      163 GETIMPORT                        R18 K42 [Color3.fromHex]
      165 LOADK                            R19 K60 ["#CDCDCD"]
      166 CALL                             R18 1 1
      167 GETIMPORT                        R19 K42 [Color3.fromHex]
      169 LOADK                            R20 K61 ["#A3A2A5"]
      170 CALL                             R19 1 1
      171 GETIMPORT                        R20 K42 [Color3.fromHex]
      173 LOADK                            R21 K62 ["#635F62"]
      174 CALL                             R20 1 -1
      175 SETLIST                          R16 R17 -1 [17]
      177 DUPTABLE                         R17 K69 [{["InvalidHexCharacters"] = "ErrorInvalidHexCharacters", ["HexCharCount"] = "ErrorHexCharCount", ["FailedToParseHex"] = "ErrorFailedToParseHex"}]
      178 NEWTABLE                         R18 0 2
      180 LOADK                            R19 K70 ["RGB"]
      181 LOADK                            R20 K71 ["HSV"]
      182 SETLIST                          R18 R19 2 [1]
      184 DUPCLOSURE                       R19 K72 [PROTO_9]
      185 CAPTURE                          VAL R11
      186 CAPTURE                          VAL R8
      187 CAPTURE                          VAL R10
      188 CAPTURE                          VAL R13
      189 CAPTURE                          VAL R1
      190 CAPTURE                          VAL R14
      191 CAPTURE                          VAL R16
      192 CAPTURE                          VAL R3
      193 CAPTURE                          VAL R17
      194 CAPTURE                          VAL R9
      195 CAPTURE                          VAL R4
      196 CAPTURE                          VAL R6
      197 CAPTURE                          VAL R5
      198 CAPTURE                          VAL R2
      199 CAPTURE                          VAL R18
      200 CAPTURE                          VAL R15
      201 RETURN                           R19 1
