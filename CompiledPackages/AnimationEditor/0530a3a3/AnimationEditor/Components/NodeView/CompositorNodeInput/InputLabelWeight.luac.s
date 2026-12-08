PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 NAMECALL                         R1 R1 K2 ["use"]
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["createNextOrder"]
       11 CALL                             R2 0 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R4 R0 K4 ["Weight"]
       15 CALL                             R3 1 1
       16 GETTABLEKS                       R5 R0 K5 ["HideWeight"]
       18 NOT                              R4 R5
       19 JUMPIFNOT                        R4 ; [+4]
       20 JUMPIFNOTEQKNIL                  R3 ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 GETTABLEKS                       R5 R0 K6 ["OnDelete"]
       26 JUMPIFNOT                        R5 ; [+2]
       27 GETTABLEKS                       R5 R0 K7 ["IsHovered"]
       29 GETUPVAL                         R6 3
       30 GETTABLEKS                       R6 R6 K8 ["translateLabel"]
       32 MOVE                             R7 R1
       33 GETTABLEKS                       R8 R0 K9 ["Label"]
       35 JUMPIF                           R8 ; [+2]
       36 GETTABLEKS                       R8 R0 K10 ["Name"]
       38 CALL                             R6 2 1
       39 GETTABLEKS                       R9 R0 K9 ["Label"]
       41 FASTCALL1                        TYPE R9 ; [+2]
       42 GETIMPORT                        R8 K12 [type]
       44 CALL                             R8 1 1
       45 JUMPIFNOTEQKS                    R8 K13 ["string"] ; [+2]
       47 LOADB                            R7 0 +1
       48 LOADB                            R7 1
       49 GETUPVAL                         R8 4
       50 CALL                             R8 0 1
       51 JUMPIFNOT                        R8 ; [+6]
       52 GETTABLEKS                       R9 R0 K14 ["OnRename"]
       54 JUMPIFNOTEQKNIL                  R9 ; [+2]
       56 LOADB                            R8 0 +1
       57 LOADB                            R8 1
       58 GETTABLEKS                       R10 R0 K15 ["TrailingValue"]
       60 JUMPIFNOTEQKNIL                  R10 ; [+2]
       62 LOADB                            R9 0 +1
       63 LOADB                            R9 1
       64 GETUPVAL                         R10 5
       65 GETTABLEKS                       R10 R10 K16 ["createElement"]
       67 GETUPVAL                         R11 6
       68 GETTABLEKS                       R11 R11 K17 ["View"]
       70 DUPTABLE                         R12 K23 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"], ["testId"] = "input-label-weight"}]
       71 GETTABLEKS                       R13 R0 K20 ["LayoutOrder"]
       73 SETTABLEKS                       R13 R12 K20 ["LayoutOrder"]
       75 DUPTABLE                         R13 K30 [{"InputLabel", "DuplicateWarning", "InputDelete", "InputDeleteSpacer", "InputWeight", "WeightOrDelete", "TrailingValue"}]
       76 JUMPIFNOT                        R8 ; [+23]
       77 GETUPVAL                         R14 5
       78 GETTABLEKS                       R14 R14 K16 ["createElement"]
       80 GETUPVAL                         R15 7
       81 DUPTABLE                         R16 K32 [{"Name", "OnRename", "HasDuplicateName", "LayoutOrder"}]
       82 GETTABLEKS                       R17 R0 K10 ["Name"]
       84 SETTABLEKS                       R17 R16 K10 ["Name"]
       86 GETTABLEKS                       R17 R0 K14 ["OnRename"]
       88 SETTABLEKS                       R17 R16 K14 ["OnRename"]
       90 GETTABLEKS                       R17 R0 K31 ["HasDuplicateName"]
       92 SETTABLEKS                       R17 R16 K31 ["HasDuplicateName"]
       94 MOVE                             R17 R2
       95 CALL                             R17 0 1
       96 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
       98 CALL                             R14 2 1
       99 JUMP                             ; [+18]
      100 GETUPVAL                         R14 5
      101 GETTABLEKS                       R14 R14 K16 ["createElement"]
      103 GETUPVAL                         R15 8
      104 DUPTABLE                         R16 K37 [{["tag"] = "auto-xy text-body-small text-align-x-left content-emphasis shrink", ["Text"], ["TextTruncate"], ["LayoutOrder"], ["isDisabled"]}]
      105 SETTABLEKS                       R6 R16 K34 ["Text"]
      107 GETIMPORT                        R17 K40 [Enum.TextTruncate.SplitWord]
      109 SETTABLEKS                       R17 R16 K35 ["TextTruncate"]
      111 MOVE                             R17 R2
      112 CALL                             R17 0 1
      113 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      115 SETTABLEKS                       R7 R16 K36 ["isDisabled"]
      117 CALL                             R14 2 1
      118 SETTABLEKS                       R14 R13 K24 ["InputLabel"]
      120 NOT                              R14 R8
      121 JUMPIFNOT                        R14 ; [+73]
      122 NOT                              R14 R5
      123 JUMPIFNOT                        R14 ; [+71]
      124 GETTABLEKS                       R14 R0 K31 ["HasDuplicateName"]
      126 JUMPIFNOT                        R14 ; [+68]
      127 GETUPVAL                         R14 5
      128 GETTABLEKS                       R14 R14 K16 ["createElement"]
      130 GETUPVAL                         R15 6
      131 GETTABLEKS                       R15 R15 K41 ["Tooltip"]
      133 DUPTABLE                         R16 K45 [{"title", "side", "align", "LayoutOrder"}]
      134 LOADK                            R19 K46 ["Common"]
      135 LOADK                            R20 K47 ["AnimationEditor"]
      136 LOADK                            R21 K48 ["InputPanel"]
      137 LOADK                            R22 K49 ["DuplicateName"]
      138 DUPTABLE                         R23 K51 [{"name"}]
      139 SETTABLEKS                       R6 R23 K50 ["name"]
      141 NAMECALL                         R17 R1 K52 ["getExternalText"]
      143 CALL                             R17 6 1
      144 SETTABLEKS                       R17 R16 K42 ["title"]
      146 GETUPVAL                         R17 6
      147 GETTABLEKS                       R17 R17 K53 ["Enums"]
      149 GETTABLEKS                       R17 R17 K54 ["PopoverSide"]
      151 GETTABLEKS                       R17 R17 K55 ["Bottom"]
      153 SETTABLEKS                       R17 R16 K43 ["side"]
      155 GETUPVAL                         R17 6
      156 GETTABLEKS                       R17 R17 K53 ["Enums"]
      158 GETTABLEKS                       R17 R17 K56 ["PopoverAlign"]
      160 GETTABLEKS                       R17 R17 K57 ["Start"]
      162 SETTABLEKS                       R17 R16 K44 ["align"]
      164 MOVE                             R17 R2
      165 CALL                             R17 0 1
      166 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      168 GETUPVAL                         R17 5
      169 GETTABLEKS                       R17 R17 K16 ["createElement"]
      171 GETUPVAL                         R18 6
      172 GETTABLEKS                       R18 R18 K58 ["Icon"]
      174 DUPTABLE                         R19 K64 [{["tag"] = "auto-xy", ["name"] = "triangle-exclamation", ["size"], ["variant"], ["testId"] = "input-duplicate-warning"}]
      175 GETUPVAL                         R20 6
      176 GETTABLEKS                       R20 R20 K53 ["Enums"]
      178 GETTABLEKS                       R20 R20 K65 ["IconSize"]
      180 GETTABLEKS                       R20 R20 K66 ["XSmall"]
      182 SETTABLEKS                       R20 R19 K61 ["size"]
      184 GETUPVAL                         R20 6
      185 GETTABLEKS                       R20 R20 K53 ["Enums"]
      187 GETTABLEKS                       R20 R20 K67 ["IconVariant"]
      189 GETTABLEKS                       R20 R20 K68 ["Regular"]
      191 SETTABLEKS                       R20 R19 K62 ["variant"]
      193 CALL                             R17 2 -1
      194 CALL                             R14 -1 1
      195 SETTABLEKS                       R14 R13 K25 ["DuplicateWarning"]
      197 NOT                              R14 R8
      198 JUMPIFNOT                        R14 ; [+16]
      199 MOVE                             R14 R5
      200 JUMPIFNOT                        R14 ; [+14]
      201 GETUPVAL                         R14 5
      202 GETTABLEKS                       R14 R14 K16 ["createElement"]
      204 GETUPVAL                         R15 9
      205 DUPTABLE                         R16 K69 [{"LayoutOrder", "OnDelete"}]
      206 MOVE                             R17 R2
      207 CALL                             R17 0 1
      208 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      210 GETTABLEKS                       R17 R0 K6 ["OnDelete"]
      212 SETTABLEKS                       R17 R16 K6 ["OnDelete"]
      214 CALL                             R14 2 1
      215 SETTABLEKS                       R14 R13 K26 ["InputDelete"]
      217 NOT                              R14 R8
      218 JUMPIFNOT                        R14 ; [+14]
      219 MOVE                             R14 R5
      220 JUMPIFNOT                        R14 ; [+12]
      221 GETUPVAL                         R14 5
      222 GETTABLEKS                       R14 R14 K16 ["createElement"]
      224 GETUPVAL                         R15 6
      225 GETTABLEKS                       R15 R15 K17 ["View"]
      227 DUPTABLE                         R16 K71 [{["tag"] = "fill auto-y", ["LayoutOrder"]}]
      228 MOVE                             R17 R2
      229 CALL                             R17 0 1
      230 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      232 CALL                             R14 2 1
      233 SETTABLEKS                       R14 R13 K27 ["InputDeleteSpacer"]
      235 NOT                              R14 R8
      236 JUMPIFNOT                        R14 ; [+25]
      237 MOVE                             R14 R4
      238 JUMPIFNOT                        R14 ; [+23]
      239 NOT                              R14 R5
      240 JUMPIFNOT                        R14 ; [+21]
      241 GETUPVAL                         R14 5
      242 GETTABLEKS                       R14 R14 K16 ["createElement"]
      244 GETUPVAL                         R15 6
      245 GETTABLEKS                       R15 R15 K34 ["Text"]
      247 DUPTABLE                         R16 K75 [{["tag"] = "auto-y text-body-small text-align-x-left content-muted", ["Size"], ["Text"], ["LayoutOrder"], ["testId"] = "input-weight"}]
      248 GETIMPORT                        R17 K78 [UDim2.fromOffset]
      250 LOADN                            R18 30
      251 LOADN                            R19 0
      252 CALL                             R17 2 1
      253 SETTABLEKS                       R17 R16 K73 ["Size"]
      255 SETTABLEKS                       R3 R16 K34 ["Text"]
      257 MOVE                             R17 R2
      258 CALL                             R17 0 1
      259 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      261 CALL                             R14 2 1
      262 SETTABLEKS                       R14 R13 K28 ["InputWeight"]
      264 MOVE                             R14 R8
      265 JUMPIFNOT                        R14 ; [+61]
      266 GETTABLEKS                       R15 R0 K6 ["OnDelete"]
      268 JUMPIFNOTEQKNIL                  R15 ; [+5]
      270 GETTABLEKS                       R15 R0 K5 ["HideWeight"]
      272 NOT                              R14 R15
      273 JUMPIFNOT                        R14 ; [+53]
      274 GETUPVAL                         R14 5
      275 GETTABLEKS                       R14 R14 K16 ["createElement"]
      277 GETUPVAL                         R15 6
      278 GETTABLEKS                       R15 R15 K17 ["View"]
      280 DUPTABLE                         R16 K80 [{["tag"] = "row align-y-center auto-y", ["Size"], ["LayoutOrder"]}]
      281 GETIMPORT                        R17 K78 [UDim2.fromOffset]
      283 GETUPVAL                         R18 10
      284 GETTABLEKS                       R18 R18 K81 ["WEIGHT_WIDTH"]
      286 LOADN                            R19 0
      287 CALL                             R17 2 1
      288 SETTABLEKS                       R17 R16 K73 ["Size"]
      290 MOVE                             R17 R2
      291 CALL                             R17 0 1
      292 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      294 DUPTABLE                         R17 K83 [{"Delete", "Weight"}]
      295 JUMPIFNOT                        R5 ; [+11]
      296 GETUPVAL                         R18 5
      297 GETTABLEKS                       R18 R18 K16 ["createElement"]
      299 GETUPVAL                         R19 9
      300 DUPTABLE                         R20 K84 [{"OnDelete"}]
      301 GETTABLEKS                       R21 R0 K6 ["OnDelete"]
      303 SETTABLEKS                       R21 R20 K6 ["OnDelete"]
      305 CALL                             R18 2 1
      306 JUMP                             ; [+1]
      307 LOADNIL                          R18
      308 SETTABLEKS                       R18 R17 K82 ["Delete"]
      310 JUMPIF                           R5 ; [+12]
      311 JUMPIFNOT                        R4 ; [+11]
      312 GETUPVAL                         R18 5
      313 GETTABLEKS                       R18 R18 K16 ["createElement"]
      315 GETUPVAL                         R19 6
      316 GETTABLEKS                       R19 R19 K34 ["Text"]
      318 DUPTABLE                         R20 K86 [{["tag"] = "auto-y text-body-small text-align-x-left content-muted fill", ["Text"], ["testId"] = "input-weight"}]
      319 SETTABLEKS                       R3 R20 K34 ["Text"]
      321 CALL                             R18 2 1
      322 JUMP                             ; [+1]
      323 LOADNIL                          R18
      324 SETTABLEKS                       R18 R17 K4 ["Weight"]
      326 CALL                             R14 3 1
      327 SETTABLEKS                       R14 R13 K29 ["WeightOrDelete"]
      329 MOVE                             R14 R9
      330 JUMPIFNOT                        R14 ; [+42]
      331 GETUPVAL                         R14 5
      332 GETTABLEKS                       R14 R14 K16 ["createElement"]
      334 GETUPVAL                         R15 6
      335 GETTABLEKS                       R15 R15 K17 ["View"]
      337 DUPTABLE                         R16 K87 [{"tag", "Size", "LayoutOrder"}]
      338 NEWTABLE                         R17 2 0
      340 LOADB                            R18 1
      341 SETTABLEKS                       R18 R17 K79 ["row align-y-center auto-y"]
      343 GETUPVAL                         R18 11
      344 CALL                             R18 0 1
      345 SETTABLEKS                       R18 R17 K88 ["fill"]
      347 SETTABLEKS                       R17 R16 K18 ["tag"]
      349 GETUPVAL                         R18 11
      350 CALL                             R18 0 1
      351 JUMPIFNOT                        R18 ; [+2]
      352 LOADNIL                          R17
      353 JUMP                             ; [+7]
      354 GETIMPORT                        R17 K78 [UDim2.fromOffset]
      356 GETUPVAL                         R18 10
      357 GETTABLEKS                       R18 R18 K89 ["PROPERTY_WIDTH"]
      359 LOADN                            R19 0
      360 CALL                             R17 2 1
      361 SETTABLEKS                       R17 R16 K73 ["Size"]
      363 MOVE                             R17 R2
      364 CALL                             R17 0 1
      365 SETTABLEKS                       R17 R16 K20 ["LayoutOrder"]
      367 DUPTABLE                         R17 K91 [{"Content"}]
      368 GETTABLEKS                       R18 R0 K15 ["TrailingValue"]
      370 SETTABLEKS                       R18 R17 K90 ["Content"]
      372 CALL                             R14 3 1
      373 SETTABLEKS                       R14 R13 K15 ["TrailingValue"]
      375 CALL                             R10 3 -1
      376 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodeInput"]
       15 GETTABLEKS                       R2 R2 K9 ["DeleteInputButton"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Parent"]
       22 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K10 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Components"]
       36 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K8 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K13 ["InputNameField"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K10 ["Parent"]
       47 GETTABLEKS                       R6 R6 K14 ["NodeGraphing"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K15 ["Util"]
       54 GETTABLEKS                       R7 R7 K16 ["Nodes"]
       56 GETTABLEKS                       R7 R7 K17 ["NodeNameFormattingUtils"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Components"]
       63 GETTABLEKS                       R8 R8 K7 ["NodeView"]
       65 GETTABLEKS                       R8 R8 K18 ["CompositorNodeProperty"]
       67 GETTABLEKS                       R8 R8 K19 ["PropertyConstants"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K5 [require]
       72 GETTABLEKS                       R9 R0 K6 ["Components"]
       74 GETTABLEKS                       R9 R9 K7 ["NodeView"]
       76 GETTABLEKS                       R9 R9 K18 ["CompositorNodeProperty"]
       78 GETTABLEKS                       R9 R9 K20 ["PropertyLabel"]
       80 CALL                             R8 1 1
       81 GETIMPORT                        R9 K5 [require]
       83 GETTABLEKS                       R10 R0 K10 ["Parent"]
       85 GETTABLEKS                       R10 R10 K21 ["React"]
       87 CALL                             R9 1 1
       88 GETIMPORT                        R10 K5 [require]
       90 GETTABLEKS                       R11 R0 K10 ["Parent"]
       92 GETTABLEKS                       R11 R11 K22 ["ReactUtils"]
       94 CALL                             R10 1 1
       95 GETIMPORT                        R11 K5 [require]
       97 GETTABLEKS                       R12 R0 K6 ["Components"]
       99 GETTABLEKS                       R12 R12 K7 ["NodeView"]
      101 GETTABLEKS                       R12 R12 K8 ["CompositorNodeInput"]
      103 GETTABLEKS                       R12 R12 K23 ["formatInputWeight"]
      105 CALL                             R11 1 1
      106 GETIMPORT                        R12 K5 [require]
      108 GETTABLEKS                       R13 R0 K24 ["Flags"]
      110 GETTABLEKS                       R13 R13 K25 ["getFFlagAnimGraphUIInputIds"]
      112 CALL                             R12 1 1
      113 GETTABLEKS                       R13 R5 K26 ["getFFlagAnimGraphUINodeFieldLayout"]
      115 DUPCLOSURE                       R14 K27 [PROTO_0]
      116 CAPTURE                          VAL R3
      117 CAPTURE                          VAL R10
      118 CAPTURE                          VAL R11
      119 CAPTURE                          VAL R6
      120 CAPTURE                          VAL R12
      121 CAPTURE                          VAL R9
      122 CAPTURE                          VAL R2
      123 CAPTURE                          VAL R4
      124 CAPTURE                          VAL R8
      125 CAPTURE                          VAL R1
      126 CAPTURE                          VAL R7
      127 CAPTURE                          VAL R13
      128 RETURN                           R14 1
