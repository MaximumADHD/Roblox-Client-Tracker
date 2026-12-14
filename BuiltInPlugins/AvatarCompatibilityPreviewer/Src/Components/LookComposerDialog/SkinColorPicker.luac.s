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
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADB                            R3 0
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R4 R0 K1 ["selectedColor"]
       10 CALL                             R3 1 1
       11 GETUPVAL                         R4 3
       12 GETTABLEKS                       R4 R4 K2 ["useState"]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 2
       16 GETUPVAL                         R6 3
       17 GETTABLEKS                       R6 R6 K2 ["useState"]
       19 LOADNIL                          R7
       20 CALL                             R6 1 2
       21 GETUPVAL                         R8 3
       22 GETTABLEKS                       R8 R8 K2 ["useState"]
       24 LOADN                            R9 0
       25 CALL                             R8 1 2
       26 GETUPVAL                         R10 3
       27 GETTABLEKS                       R10 R10 K3 ["useRef"]
       29 DUPTABLE                         R11 K7 [{["fromPicker"] = False, ["previousColor"]}]
       30 GETTABLEKS                       R12 R0 K1 ["selectedColor"]
       32 SETTABLEKS                       R12 R11 K6 ["previousColor"]
       34 CALL                             R10 1 1
       35 GETUPVAL                         R11 3
       36 GETTABLEKS                       R11 R11 K8 ["useEffect"]
       38 NEWCLOSURE                       R12 P0
       39 CAPTURE                          VAL R10
       40 CAPTURE                          VAL R0
       41 CAPTURE                          VAL R5
       42 CAPTURE                          UPVAL U2
       43 CAPTURE                          VAL R7
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R9
       46 NEWTABLE                         R13 0 2
       48 GETTABLEKS                       R14 R0 K1 ["selectedColor"]
       50 GETTABLEKS                       R15 R2 K9 ["enabled"]
       52 SETLIST                          R13 R14 2 [1]
       54 CALL                             R11 2 0
       55 GETUPVAL                         R11 3
       56 GETTABLEKS                       R11 R11 K10 ["useCallback"]
       58 NEWCLOSURE                       R12 P1
       59 CAPTURE                          VAL R10
       60 CAPTURE                          VAL R0
       61 NEWTABLE                         R13 0 1
       63 GETTABLEKS                       R14 R0 K11 ["onColorChanged"]
       65 SETLIST                          R13 R14 1 [1]
       67 CALL                             R11 2 1
       68 GETUPVAL                         R12 3
       69 GETTABLEKS                       R12 R12 K10 ["useCallback"]
       71 NEWCLOSURE                       R13 P2
       72 CAPTURE                          VAL R10
       73 CAPTURE                          VAL R0
       74 NEWTABLE                         R14 0 1
       76 GETTABLEKS                       R15 R0 K11 ["onColorChanged"]
       78 SETLIST                          R14 R15 1 [1]
       80 CALL                             R12 2 1
       81 GETUPVAL                         R13 3
       82 GETTABLEKS                       R13 R13 K10 ["useCallback"]
       84 NEWCLOSURE                       R14 P3
       85 CAPTURE                          VAL R5
       86 CAPTURE                          UPVAL U4
       87 CAPTURE                          VAL R7
       88 NEWTABLE                         R15 0 0
       90 CALL                             R13 2 1
       91 GETUPVAL                         R14 3
       92 GETTABLEKS                       R14 R14 K10 ["useCallback"]
       94 NEWCLOSURE                       R15 P4
       95 CAPTURE                          UPVAL U4
       96 CAPTURE                          VAL R4
       97 CAPTURE                          VAL R10
       98 CAPTURE                          VAL R0
       99 CAPTURE                          VAL R7
      100 NEWTABLE                         R16 0 2
      102 MOVE                             R17 R4
      103 GETTABLEKS                       R18 R0 K11 ["onColorChanged"]
      105 SETLIST                          R16 R17 2 [1]
      107 CALL                             R14 2 1
      108 GETUPVAL                         R15 3
      109 GETTABLEKS                       R15 R15 K10 ["useCallback"]
      111 NEWCLOSURE                       R16 P5
      112 CAPTURE                          VAL R6
      113 CAPTURE                          VAL R2
      114 NEWTABLE                         R17 0 2
      116 MOVE                             R18 R6
      117 GETTABLEKS                       R19 R2 K12 ["disable"]
      119 SETLIST                          R17 R18 2 [1]
      121 CALL                             R15 2 1
      122 GETUPVAL                         R16 3
      123 GETTABLEKS                       R16 R16 K13 ["useMemo"]
      125 NEWCLOSURE                       R17 P6
      126 CAPTURE                          UPVAL U5
      127 CAPTURE                          VAL R0
      128 CAPTURE                          UPVAL U3
      129 CAPTURE                          UPVAL U6
      130 CAPTURE                          VAL R12
      131 NEWTABLE                         R18 0 2
      133 GETTABLEKS                       R19 R0 K1 ["selectedColor"]
      135 MOVE                             R20 R12
      136 SETLIST                          R18 R19 2 [1]
      138 CALL                             R16 2 1
      139 JUMPIFNOT                        R6 ; [+12]
      140 GETUPVAL                         R19 7
      141 GETTABLE                         R18 R19 R6
      142 JUMPIFNOT                        R18 ; [+7]
      143 LOADK                            R19 K14 ["LookComposerDialog"]
      144 GETUPVAL                         R21 7
      145 GETTABLE                         R20 R21 R6
      146 NAMECALL                         R17 R1 K15 ["getText"]
      148 CALL                             R17 3 1
      149 JUMPIF                           R17 ; [+3]
      150 MOVE                             R17 R6
      151 JUMP                             ; [+1]
      152 LOADNIL                          R17
      153 GETUPVAL                         R18 8
      154 GETTABLEKS                       R18 R18 K16 ["new"]
      156 CALL                             R18 0 1
      157 GETUPVAL                         R19 3
      158 GETTABLEKS                       R19 R19 K17 ["createElement"]
      160 GETUPVAL                         R20 6
      161 DUPTABLE                         R21 K23 [{["tag"] = "col gap-small auto-y", ["Size"], ["AutomaticSize"], ["LayoutOrder"]}]
      162 GETIMPORT                        R22 K26 [UDim2.fromScale]
      164 LOADN                            R23 1
      165 LOADN                            R24 0
      166 CALL                             R22 2 1
      167 SETTABLEKS                       R22 R21 K20 ["Size"]
      169 GETIMPORT                        R22 K29 [Enum.AutomaticSize.Y]
      171 SETTABLEKS                       R22 R21 K21 ["AutomaticSize"]
      173 GETTABLEKS                       R22 R0 K22 ["LayoutOrder"]
      175 SETTABLEKS                       R22 R21 K22 ["LayoutOrder"]
      177 DUPTABLE                         R22 K32 [{"Title", "PopoverWrapper"}]
      178 GETUPVAL                         R23 3
      179 GETTABLEKS                       R23 R23 K17 ["createElement"]
      181 GETUPVAL                         R24 9
      182 DUPTABLE                         R25 K35 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"]}]
      183 LOADK                            R28 K14 ["LookComposerDialog"]
      184 LOADK                            R29 K36 ["ThumbnailSkinTone"]
      185 NAMECALL                         R26 R1 K15 ["getText"]
      187 CALL                             R26 3 1
      188 SETTABLEKS                       R26 R25 K33 ["Text"]
      190 NAMECALL                         R26 R18 K37 ["getNextOrder"]
      192 CALL                             R26 1 1
      193 SETTABLEKS                       R26 R25 K22 ["LayoutOrder"]
      195 CALL                             R23 2 1
      196 SETTABLEKS                       R23 R22 K30 ["Title"]
      198 GETUPVAL                         R23 3
      199 GETTABLEKS                       R23 R23 K17 ["createElement"]
      201 GETUPVAL                         R24 6
      202 DUPTABLE                         R25 K39 [{["tag"] = "col gap-xsmall", ["Size"], ["LayoutOrder"]}]
      203 GETIMPORT                        R26 K40 [UDim2.new]
      205 LOADN                            R27 1
      206 LOADN                            R28 0
      207 LOADN                            R29 0
      208 LOADN                            R30 32
      209 CALL                             R26 4 1
      210 SETTABLEKS                       R26 R25 K20 ["Size"]
      212 NAMECALL                         R26 R18 K37 ["getNextOrder"]
      214 CALL                             R26 1 1
      215 SETTABLEKS                       R26 R25 K22 ["LayoutOrder"]
      217 DUPTABLE                         R26 K42 [{"PopoverRoot"}]
      218 GETUPVAL                         R27 3
      219 GETTABLEKS                       R27 R27 K17 ["createElement"]
      221 GETUPVAL                         R28 6
      222 DUPTABLE                         R29 K43 [{"LayoutOrder", "Size"}]
      223 NAMECALL                         R30 R18 K37 ["getNextOrder"]
      225 CALL                             R30 1 1
      226 SETTABLEKS                       R30 R29 K22 ["LayoutOrder"]
      228 GETIMPORT                        R30 K40 [UDim2.new]
      230 LOADN                            R31 1
      231 LOADN                            R32 0
      232 LOADN                            R33 0
      233 LOADN                            R34 28
      234 CALL                             R30 4 1
      235 SETTABLEKS                       R30 R29 K20 ["Size"]
      237 DUPTABLE                         R30 K45 [{"Root"}]
      238 GETUPVAL                         R31 3
      239 GETTABLEKS                       R31 R31 K17 ["createElement"]
      241 GETUPVAL                         R32 10
      242 GETTABLEKS                       R32 R32 K44 ["Root"]
      244 DUPTABLE                         R33 K47 [{"isOpen"}]
      245 GETTABLEKS                       R34 R2 K9 ["enabled"]
      247 SETTABLEKS                       R34 R33 K46 ["isOpen"]
      249 DUPTABLE                         R34 K50 [{"Anchor", "Content"}]
      250 GETUPVAL                         R35 3
      251 GETTABLEKS                       R35 R35 K17 ["createElement"]
      253 GETUPVAL                         R36 10
      254 GETTABLEKS                       R36 R36 K48 ["Anchor"]
      256 NEWTABLE                         R37 0 0
      258 DUPTABLE                         R38 K52 [{"ColorSwatchButton"}]
      259 GETUPVAL                         R39 3
      260 GETTABLEKS                       R39 R39 K17 ["createElement"]
      262 GETUPVAL                         R40 6
      263 DUPTABLE                         R41 K54 [{"tag", "Size", "onActivated"}]
      264 NEWTABLE                         R42 4 0
      266 LOADB                            R43 1
      267 SETTABLEKS                       R43 R42 K55 ["row align-y-center gap-small padding-small radius-small bg-surface-100"]
      269 JUMPIFNOTEQKNIL                  R6 ; [+2]
      271 LOADB                            R43 0 +1
      272 LOADB                            R43 1
      273 SETTABLEKS                       R43 R42 K56 ["stroke-system-alert"]
      275 JUMPIFEQKNIL                     R6 ; [+2]
      277 LOADB                            R43 0 +1
      278 LOADB                            R43 1
      279 SETTABLEKS                       R43 R42 K57 ["stroke-default"]
      281 SETTABLEKS                       R42 R41 K18 ["tag"]
      283 GETIMPORT                        R42 K40 [UDim2.new]
      285 LOADN                            R43 1
      286 LOADN                            R44 0
      287 LOADN                            R45 0
      288 LOADN                            R46 28
      289 CALL                             R42 4 1
      290 SETTABLEKS                       R42 R41 K20 ["Size"]
      292 GETTABLEKS                       R42 R2 K58 ["toggle"]
      294 SETTABLEKS                       R42 R41 K53 ["onActivated"]
      296 DUPTABLE                         R42 K61 [{"ColorSwatch", "ColorLabelContainer"}]
      297 GETUPVAL                         R43 3
      298 GETTABLEKS                       R43 R43 K17 ["createElement"]
      300 LOADK                            R44 K62 ["Frame"]
      301 DUPTABLE                         R45 K66 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
      302 GETIMPORT                        R46 K68 [UDim2.fromOffset]
      304 LOADN                            R47 18
      305 LOADN                            R48 18
      306 CALL                             R46 2 1
      307 SETTABLEKS                       R46 R45 K20 ["Size"]
      309 GETTABLEKS                       R46 R0 K1 ["selectedColor"]
      311 SETTABLEKS                       R46 R45 K63 ["BackgroundColor3"]
      313 NAMECALL                         R46 R18 K37 ["getNextOrder"]
      315 CALL                             R46 1 1
      316 SETTABLEKS                       R46 R45 K22 ["LayoutOrder"]
      318 DUPTABLE                         R46 K70 [{"UICorner"}]
      319 GETUPVAL                         R47 3
      320 GETTABLEKS                       R47 R47 K17 ["createElement"]
      322 LOADK                            R48 K69 ["UICorner"]
      323 DUPTABLE                         R49 K72 [{"CornerRadius"}]
      324 GETIMPORT                        R50 K74 [UDim.new]
      326 LOADN                            R51 0
      327 LOADN                            R52 4
      328 CALL                             R50 2 1
      329 SETTABLEKS                       R50 R49 K71 ["CornerRadius"]
      331 CALL                             R47 2 1
      332 SETTABLEKS                       R47 R46 K69 ["UICorner"]
      334 CALL                             R43 3 1
      335 SETTABLEKS                       R43 R42 K59 ["ColorSwatch"]
      337 GETUPVAL                         R43 3
      338 GETTABLEKS                       R43 R43 K17 ["createElement"]
      340 GETUPVAL                         R44 6
      341 DUPTABLE                         R45 K76 [{["tag"] = "row align-y-center gap-xsmall", ["LayoutOrder"], ["AutomaticSize"]}]
      342 NAMECALL                         R46 R18 K37 ["getNextOrder"]
      344 CALL                             R46 1 1
      345 SETTABLEKS                       R46 R45 K22 ["LayoutOrder"]
      347 GETIMPORT                        R46 K78 [Enum.AutomaticSize.X]
      349 SETTABLEKS                       R46 R45 K21 ["AutomaticSize"]
      351 DUPTABLE                         R46 K81 [{"ColorLabel", "HexErrorMessage"}]
      352 GETUPVAL                         R47 3
      353 GETTABLEKS                       R47 R47 K17 ["createElement"]
      355 GETUPVAL                         R48 11
      356 DUPTABLE                         R49 K89 [{["text"], ["label"] = "", ["size"], ["width"], ["onChanged"], ["onFocusLost"]}]
      357 SETTABLEKS                       R4 R49 K82 ["text"]
      359 GETUPVAL                         R50 12
      360 GETTABLEKS                       R50 R50 K90 ["Enums"]
      362 GETTABLEKS                       R50 R50 K91 ["InputSize"]
      364 GETTABLEKS                       R50 R50 K92 ["XSmall"]
      366 SETTABLEKS                       R50 R49 K85 ["size"]
      368 GETIMPORT                        R50 K74 [UDim.new]
      370 LOADN                            R51 0
      371 LOADN                            R52 80
      372 CALL                             R50 2 1
      373 SETTABLEKS                       R50 R49 K86 ["width"]
      375 SETTABLEKS                       R13 R49 K87 ["onChanged"]
      377 SETTABLEKS                       R14 R49 K88 ["onFocusLost"]
      379 CALL                             R47 2 1
      380 SETTABLEKS                       R47 R46 K79 ["ColorLabel"]
      382 JUMPIFNOT                        R6 ; [+52]
      383 GETUPVAL                         R47 3
      384 GETTABLEKS                       R47 R47 K17 ["createElement"]
      386 GETUPVAL                         R48 6
      387 DUPTABLE                         R49 K94 [{["tag"] = "row align-y-center", ["LayoutOrder"], ["AutomaticSize"]}]
      388 NAMECALL                         R50 R18 K37 ["getNextOrder"]
      390 CALL                             R50 1 1
      391 SETTABLEKS                       R50 R49 K22 ["LayoutOrder"]
      393 GETIMPORT                        R50 K78 [Enum.AutomaticSize.X]
      395 SETTABLEKS                       R50 R49 K21 ["AutomaticSize"]
      397 DUPTABLE                         R50 K97 [{"Spacer", "ErrorText"}]
      398 GETUPVAL                         R51 3
      399 GETTABLEKS                       R51 R51 K17 ["createElement"]
      401 LOADK                            R52 K62 ["Frame"]
      402 DUPTABLE                         R53 K100 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
      403 GETIMPORT                        R54 K68 [UDim2.fromOffset]
      405 LOADN                            R55 8
      406 LOADN                            R56 0
      407 CALL                             R54 2 1
      408 SETTABLEKS                       R54 R53 K20 ["Size"]
      410 NAMECALL                         R54 R18 K37 ["getNextOrder"]
      412 CALL                             R54 1 1
      413 SETTABLEKS                       R54 R53 K22 ["LayoutOrder"]
      415 CALL                             R51 2 1
      416 SETTABLEKS                       R51 R50 K95 ["Spacer"]
      418 GETUPVAL                         R51 3
      419 GETTABLEKS                       R51 R51 K17 ["createElement"]
      421 GETUPVAL                         R52 9
      422 DUPTABLE                         R53 K102 [{["tag"] = "auto-xy text-body-small content-alert", ["Text"], ["LayoutOrder"]}]
      423 SETTABLEKS                       R17 R53 K33 ["Text"]
      425 NAMECALL                         R54 R18 K37 ["getNextOrder"]
      427 CALL                             R54 1 1
      428 SETTABLEKS                       R54 R53 K22 ["LayoutOrder"]
      430 CALL                             R51 2 1
      431 SETTABLEKS                       R51 R50 K96 ["ErrorText"]
      433 CALL                             R47 3 1
      434 JUMPIF                           R47 ; [+1]
      435 LOADNIL                          R47
      436 SETTABLEKS                       R47 R46 K80 ["HexErrorMessage"]
      438 CALL                             R43 3 1
      439 SETTABLEKS                       R43 R42 K60 ["ColorLabelContainer"]
      441 CALL                             R39 3 1
      442 SETTABLEKS                       R39 R38 K51 ["ColorSwatchButton"]
      444 CALL                             R35 3 1
      445 SETTABLEKS                       R35 R34 K48 ["Anchor"]
      447 GETUPVAL                         R35 3
      448 GETTABLEKS                       R35 R35 K17 ["createElement"]
      450 GETUPVAL                         R36 10
      451 GETTABLEKS                       R36 R36 K49 ["Content"]
      453 DUPTABLE                         R37 K107 [{["onPressedOutside"], ["side"], ["align"], ["hasArrow"] = False}]
      454 SETTABLEKS                       R15 R37 K103 ["onPressedOutside"]
      456 GETUPVAL                         R38 12
      457 GETTABLEKS                       R38 R38 K90 ["Enums"]
      459 GETTABLEKS                       R38 R38 K108 ["PopoverSide"]
      461 GETTABLEKS                       R38 R38 K109 ["Bottom"]
      463 SETTABLEKS                       R38 R37 K104 ["side"]
      465 GETUPVAL                         R38 12
      466 GETTABLEKS                       R38 R38 K90 ["Enums"]
      468 GETTABLEKS                       R38 R38 K110 ["PopoverAlign"]
      470 GETTABLEKS                       R38 R38 K111 ["Start"]
      472 SETTABLEKS                       R38 R37 K105 ["align"]
      474 GETTABLEKS                       R38 R2 K9 ["enabled"]
      476 JUMPIFNOT                        R38 ; [+93]
      477 GETUPVAL                         R38 3
      478 GETTABLEKS                       R38 R38 K17 ["createElement"]
      480 GETUPVAL                         R39 6
      481 DUPTABLE                         R40 K114 [{["tag"] = "col gap-small auto-xy padding-small stroke-default radius-small bg-surface-100", ["ClipsDescendants"] = False}]
      482 DUPTABLE                         R41 K117 [{"Picker", "Spacer", "PresetsSection"}]
      483 GETUPVAL                         R42 3
      484 GETTABLEKS                       R42 R42 K17 ["createElement"]
      486 GETUPVAL                         R43 6
      487 DUPTABLE                         R44 K118 [{"Size", "LayoutOrder"}]
      488 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      490 LOADN                            R46 282
      491 LOADN                            R47 150
      492 CALL                             R45 2 1
      493 SETTABLEKS                       R45 R44 K20 ["Size"]
      495 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      497 CALL                             R45 1 1
      498 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      500 DUPTABLE                         R45 K120 [{"ColorPickerComponent"}]
      501 GETUPVAL                         R46 3
      502 GETTABLEKS                       R46 R46 K17 ["createElement"]
      504 GETUPVAL                         R47 12
      505 GETTABLEKS                       R47 R47 K121 ["ColorPicker"]
      507 DUPTABLE                         R48 K125 [{"key", "initialColor", "availableModes", "onColorChanged"}]
      508 SETTABLEKS                       R8 R48 K122 ["key"]
      510 GETTABLEKS                       R49 R0 K1 ["selectedColor"]
      512 SETTABLEKS                       R49 R48 K123 ["initialColor"]
      514 GETUPVAL                         R49 13
      515 SETTABLEKS                       R49 R48 K124 ["availableModes"]
      517 SETTABLEKS                       R11 R48 K11 ["onColorChanged"]
      519 CALL                             R46 2 1
      520 SETTABLEKS                       R46 R45 K119 ["ColorPickerComponent"]
      522 CALL                             R42 3 1
      523 SETTABLEKS                       R42 R41 K115 ["Picker"]
      525 GETUPVAL                         R42 3
      526 GETTABLEKS                       R42 R42 K17 ["createElement"]
      528 GETUPVAL                         R43 6
      529 DUPTABLE                         R44 K118 [{"Size", "LayoutOrder"}]
      530 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      532 LOADN                            R46 282
      533 LOADN                            R47 65
      534 CALL                             R45 2 1
      535 SETTABLEKS                       R45 R44 K20 ["Size"]
      537 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      539 CALL                             R45 1 1
      540 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      542 CALL                             R42 2 1
      543 SETTABLEKS                       R42 R41 K95 ["Spacer"]
      545 GETUPVAL                         R42 3
      546 GETTABLEKS                       R42 R42 K17 ["createElement"]
      548 GETUPVAL                         R43 6
      549 DUPTABLE                         R44 K128 [{["tag"] = "align-x-center", ["layout"], ["LayoutOrder"], ["Size"]}]
      550 GETUPVAL                         R45 14
      551 SETTABLEKS                       R45 R44 K127 ["layout"]
      553 NAMECALL                         R45 R18 K37 ["getNextOrder"]
      555 CALL                             R45 1 1
      556 SETTABLEKS                       R45 R44 K22 ["LayoutOrder"]
      558 GETIMPORT                        R45 K68 [UDim2.fromOffset]
      560 LOADN                            R46 282
      561 LOADN                            R47 52
      562 CALL                             R45 2 1
      563 SETTABLEKS                       R45 R44 K20 ["Size"]
      565 MOVE                             R45 R16
      566 CALL                             R42 3 1
      567 SETTABLEKS                       R42 R41 K116 ["PresetsSection"]
      569 CALL                             R38 3 1
      570 CALL                             R35 3 1
      571 SETTABLEKS                       R35 R34 K49 ["Content"]
      573 CALL                             R31 3 1
      574 SETTABLEKS                       R31 R30 K44 ["Root"]
      576 CALL                             R27 3 1
      577 SETTABLEKS                       R27 R26 K41 ["PopoverRoot"]
      579 CALL                             R23 3 1
      580 SETTABLEKS                       R23 R22 K31 ["PopoverWrapper"]
      582 CALL                             R19 3 -1
      583 RETURN                           R19 -1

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
       57 GETTABLEKS                       R12 R12 K16 ["Util"]
       59 GETTABLEKS                       R12 R12 K21 ["ColorPickerUtil"]
       61 CALL                             R11 1 1
       62 GETTABLEKS                       R12 R11 K22 ["color3ToHex"]
       64 GETTABLEKS                       R13 R11 K23 ["hexToColor3"]
       66 DUPTABLE                         R14 K29 [{["FillDirection"], ["SortOrder"], ["Wraps"] = True, ["Padding"]}]
       67 GETIMPORT                        R15 K32 [Enum.FillDirection.Horizontal]
       69 SETTABLEKS                       R15 R14 K24 ["FillDirection"]
       71 GETIMPORT                        R15 K34 [Enum.SortOrder.LayoutOrder]
       73 SETTABLEKS                       R15 R14 K25 ["SortOrder"]
       75 GETIMPORT                        R15 K37 [UDim.new]
       77 LOADN                            R16 0
       78 LOADN                            R17 4
       79 CALL                             R15 2 1
       80 SETTABLEKS                       R15 R14 K28 ["Padding"]
       82 NEWTABLE                         R15 0 20
       84 GETIMPORT                        R16 K40 [Color3.fromHex]
       86 LOADK                            R17 K41 ["#312C25"]
       87 CALL                             R16 1 1
       88 GETIMPORT                        R17 K40 [Color3.fromHex]
       90 LOADK                            R18 K42 ["#3D2F25"]
       91 CALL                             R17 1 1
       92 GETIMPORT                        R18 K40 [Color3.fromHex]
       94 LOADK                            R19 K43 ["#5A462E"]
       95 CALL                             R18 1 1
       96 GETIMPORT                        R19 K40 [Color3.fromHex]
       98 LOADK                            R20 K44 ["#60392D"]
       99 CALL                             R19 1 1
      100 GETIMPORT                        R20 K40 [Color3.fromHex]
      102 LOADK                            R21 K45 ["#594234"]
      103 CALL                             R20 1 1
      104 GETIMPORT                        R21 K40 [Color3.fromHex]
      106 LOADK                            R22 K46 ["#8F5424"]
      107 CALL                             R21 1 1
      108 GETIMPORT                        R22 K40 [Color3.fromHex]
      110 LOADK                            R23 K47 ["#74573E"]
      111 CALL                             R22 1 1
      112 GETIMPORT                        R23 K40 [Color3.fromHex]
      114 LOADK                            R24 K48 ["#765243"]
      115 CALL                             R23 1 1
      116 GETIMPORT                        R24 K40 [Color3.fromHex]
      118 LOADK                            R25 K49 ["#AE7966"]
      119 CALL                             R24 1 1
      120 GETIMPORT                        R25 K40 [Color3.fromHex]
      122 LOADK                            R26 K50 ["#AE9381"]
      123 CALL                             R25 1 1
      124 GETIMPORT                        R26 K40 [Color3.fromHex]
      126 LOADK                            R27 K51 ["#CC8E69"]
      127 CALL                             R26 1 1
      128 GETIMPORT                        R27 K40 [Color3.fromHex]
      130 LOADK                            R28 K52 ["#D4A784"]
      131 CALL                             R27 1 1
      132 GETIMPORT                        R28 K40 [Color3.fromHex]
      134 LOADK                            R29 K53 ["#D49E8C"]
      135 CALL                             R28 1 1
      136 GETIMPORT                        R29 K40 [Color3.fromHex]
      138 LOADK                            R30 K54 ["#E8BAAA"]
      139 CALL                             R29 1 1
      140 GETIMPORT                        R30 K40 [Color3.fromHex]
      142 LOADK                            R31 K55 ["#E8B995"]
      143 CALL                             R30 1 1
      144 GETIMPORT                        R31 K40 [Color3.fromHex]
      146 LOADK                            R32 K56 ["#EED6B5"]
      147 CALL                             R31 1 1
      148 SETLIST                          R15 R16 16 [1]
      150 GETIMPORT                        R16 K40 [Color3.fromHex]
      152 LOADK                            R17 K57 ["#F8F8F8"]
      153 CALL                             R16 1 1
      154 GETIMPORT                        R17 K40 [Color3.fromHex]
      156 LOADK                            R18 K58 ["#CDCDCD"]
      157 CALL                             R17 1 1
      158 GETIMPORT                        R18 K40 [Color3.fromHex]
      160 LOADK                            R19 K59 ["#A3A2A5"]
      161 CALL                             R18 1 1
      162 GETIMPORT                        R19 K40 [Color3.fromHex]
      164 LOADK                            R20 K60 ["#635F62"]
      165 CALL                             R19 1 -1
      166 SETLIST                          R15 R16 -1 [17]
      168 DUPTABLE                         R16 K67 [{["InvalidHexCharacters"] = "ErrorInvalidHexCharacters", ["HexCharCount"] = "ErrorHexCharCount", ["FailedToParseHex"] = "ErrorFailedToParseHex"}]
      169 NEWTABLE                         R17 0 2
      171 LOADK                            R18 K68 ["RGB"]
      172 LOADK                            R19 K69 ["HSV"]
      173 SETLIST                          R17 R18 2 [1]
      175 DUPCLOSURE                       R18 K70 [PROTO_9]
      176 CAPTURE                          VAL R8
      177 CAPTURE                          VAL R10
      178 CAPTURE                          VAL R12
      179 CAPTURE                          VAL R1
      180 CAPTURE                          VAL R13
      181 CAPTURE                          VAL R15
      182 CAPTURE                          VAL R3
      183 CAPTURE                          VAL R16
      184 CAPTURE                          VAL R9
      185 CAPTURE                          VAL R4
      186 CAPTURE                          VAL R6
      187 CAPTURE                          VAL R5
      188 CAPTURE                          VAL R2
      189 CAPTURE                          VAL R17
      190 CAPTURE                          VAL R14
      191 RETURN                           R18 1
