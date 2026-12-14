PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R3 R0 K0 ["Disabled"]
        3 JUMPIFNOT                        R3 ; [+7]
        4 GETTABLEKS                       R3 R0 K1 ["Children"]
        6 JUMPIFNOT                        R3 ; [+2]
        7 LOADK                            R2 K2 ["State-ActionDisabled"]
        8 JUMP                             ; [+3]
        9 LOADK                            R2 K3 ["State-Disabled"]
       10 JUMP                             ; [+1]
       11 LOADK                            R2 K4 ["State-Default"]
       12 GETTABLEKS                       R4 R0 K5 ["Checkable"]
       14 JUMPIFNOT                        R4 ; [+5]
       15 GETTABLEKS                       R4 R0 K6 ["Checked"]
       17 JUMPIFNOT                        R4 ; [+2]
       18 LOADK                            R3 K7 ["State-Checked"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R3
       21 GETTABLEKS                       R5 R0 K8 ["Selected"]
       23 JUMPIFNOT                        R5 ; [+2]
       24 LOADK                            R4 K9 ["State-Selected"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R4
       27 CALL                             R1 3 1
       28 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 DUPTABLE                         R3 K1 [{"Type"}]
        3 GETTABLEKS                       R5 R0 K0 ["Type"]
        5 JUMPIFEQKS                       R5 K2 ["IconButton"] ; [+5]
        7 GETTABLEKS                       R5 R0 K0 ["Type"]
        9 JUMPIFNOTEQKS                    R5 K3 ["SplitButton"] ; [+3]
       11 LOADK                            R4 K4 ["Option"]
       12 JUMP                             ; [+2]
       13 GETTABLEKS                       R4 R0 K0 ["Type"]
       15 SETTABLEKS                       R4 R3 K0 ["Type"]
       17 CALL                             R1 2 -1
       18 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Children"]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 CAPTURE                          UPVAL U2
        6 CALL                             R0 2 1
        7 DUPTABLE                         R1 K4 [{["Type"] = "Column", [2]}]
        8 SETTABLEKS                       R0 R1 K0 ["Children"]
       10 GETUPVAL                         R2 3
       11 NEWTABLE                         R3 0 1
       13 MOVE                             R4 R1
       14 SETLIST                          R3 R4 1 [1]
       16 GETUPVAL                         R4 4
       17 DUPTABLE                         R5 K8 [{"TargetAnchorPoint", "SubjectAnchorPoint", "Offset"}]
       18 GETUPVAL                         R7 5
       19 GETTABLEKS                       R7 R7 K9 ["menuOnLeft"]
       21 JUMPIFNOT                        R7 ; [+6]
       22 GETIMPORT                        R6 K12 [Vector2.new]
       24 LOADN                            R7 0
       25 LOADN                            R8 0
       26 CALL                             R6 2 1
       27 JUMP                             ; [+5]
       28 GETIMPORT                        R6 K12 [Vector2.new]
       30 LOADN                            R7 1
       31 LOADN                            R8 0
       32 CALL                             R6 2 1
       33 SETTABLEKS                       R6 R5 K5 ["TargetAnchorPoint"]
       35 GETUPVAL                         R7 5
       36 GETTABLEKS                       R7 R7 K9 ["menuOnLeft"]
       38 JUMPIFNOT                        R7 ; [+6]
       39 GETIMPORT                        R6 K12 [Vector2.new]
       41 LOADN                            R7 1
       42 LOADN                            R8 0
       43 CALL                             R6 2 1
       44 JUMP                             ; [+5]
       45 GETIMPORT                        R6 K12 [Vector2.new]
       47 LOADN                            R7 0
       48 LOADN                            R8 0
       49 CALL                             R6 2 1
       50 SETTABLEKS                       R6 R5 K6 ["SubjectAnchorPoint"]
       52 GETUPVAL                         R6 6
       53 SETTABLEKS                       R6 R5 K7 ["Offset"]
       55 CALL                             R2 3 0
       56 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["depth"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Disabled"]
        3 JUMPIF                           R0 ; [+7]
        4 GETUPVAL                         R0 1
        5 JUMPIF                           R0 ; [+5]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K1 ["OnSelect"]
        9 GETUPVAL                         R1 2
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getPathForIcon"]
        3 GETTABLEKS                       R2 R0 K1 ["Icon"]
        5 GETTABLEKS                       R4 R0 K2 ["Size"]
        7 JUMPIFNOTEQKS                    R4 K3 ["Small"] ; [+4]
        9 GETTABLEKS                       R3 R0 K2 ["Size"]
       11 JUMP                             ; [+1]
       12 LOADK                            R3 K4 ["Large"]
       13 CALL                             R1 2 1
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R3 R0 K5 ["MenuView"]
       17 CALL                             R2 1 3
       18 GETUPVAL                         R5 2
       19 GETTABLEKS                       R5 R5 K6 ["child"]
       21 GETTABLEKS                       R6 R0 K7 ["WidgetUri"]
       23 GETTABLEKS                       R7 R0 K8 ["Id"]
       25 CALL                             R5 2 1
       26 GETUPVAL                         R6 3
       27 MOVE                             R7 R5
       28 CALL                             R6 1 1
       29 GETUPVAL                         R7 4
       30 DUPTABLE                         R8 K16 [{["Uri"], ["Title"], ["Text"], ["WidgetRef"], ["Location"], ["ShowInMenu"] = True}]
       31 SETTABLEKS                       R5 R8 K9 ["Uri"]
       33 GETTABLEKS                       R9 R0 K17 ["TooltipTitle"]
       35 SETTABLEKS                       R9 R8 K10 ["Title"]
       37 GETTABLEKS                       R9 R0 K18 ["Tooltip"]
       39 SETTABLEKS                       R9 R8 K11 ["Text"]
       41 SETTABLEKS                       R6 R8 K12 ["WidgetRef"]
       43 GETTABLEKS                       R10 R4 K19 ["menuOnLeft"]
       45 JUMPIFNOT                        R10 ; [+2]
       46 LOADK                            R9 K20 ["Left"]
       47 JUMP                             ; [+1]
       48 LOADK                            R9 K21 ["Right"]
       49 SETTABLEKS                       R9 R8 K13 ["Location"]
       51 CALL                             R7 1 2
       52 GETTABLEKS                       R10 R0 K2 ["Size"]
       54 JUMPIFNOTEQKS                    R10 K4 ["Large"] ; [+3]
       56 LOADN                            R9 10
       57 JUMP                             ; [+1]
       58 LOADN                            R9 8
       59 GETTABLEKS                       R11 R4 K19 ["menuOnLeft"]
       61 JUMPIFNOT                        R11 ; [+6]
       62 GETIMPORT                        R10 K24 [Vector2.new]
       64 MINUS                            R11 R9
       65 LOADN                            R12 0
       66 CALL                             R10 2 1
       67 JUMP                             ; [+5]
       68 GETIMPORT                        R10 K24 [Vector2.new]
       70 MOVE                             R11 R9
       71 LOADN                            R12 0
       72 CALL                             R10 2 1
       73 NEWCLOSURE                       R11 P0
       74 CAPTURE                          UPVAL U5
       75 CAPTURE                          VAL R0
       76 CAPTURE                          UPVAL U6
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R4
       80 CAPTURE                          VAL R10
       81 GETTABLEKS                       R13 R0 K25 ["Children"]
       83 JUMPIFNOT                        R13 ; [+2]
       84 MOVE                             R12 R11
       85 JUMP                             ; [+3]
       86 NEWCLOSURE                       R12 P1
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R4
       89 GETUPVAL                         R13 7
       90 CALL                             R13 0 1
       91 JUMPIFNOT                        R13 ; [+6]
       92 GETTABLEKS                       R14 R0 K26 ["IsHeaderItem"]
       94 JUMPIFEQKB                       R14 TRUE ; [+2]
       96 LOADB                            R13 0 +1
       97 LOADB                            R13 1
       98 GETUPVAL                         R15 7
       99 CALL                             R15 0 1
      100 JUMPIFNOT                        R15 ; [+3]
      101 GETTABLEKS                       R14 R0 K27 ["SecondaryText"]
      103 JUMP                             ; [+1]
      104 LOADNIL                          R14
      105 GETUPVAL                         R15 7
      106 CALL                             R15 0 1
      107 JUMPIFNOT                        R15 ; [+24]
      108 LOADB                            R15 0
      109 GETTABLEKS                       R16 R4 K28 ["allowInMenuTooltips"]
      111 JUMPIFNOTEQKB                    R16 TRUE ; [+20]
      113 GETTABLEKS                       R16 R0 K18 ["Tooltip"]
      115 JUMPIFEQKNIL                     R16 ; [+5]
      117 GETTABLEKS                       R16 R0 K18 ["Tooltip"]
      119 JUMPIFNOTEQKS                    R16 K29 [""] ; [+6]
      121 LOADB                            R15 0
      122 GETTABLEKS                       R16 R0 K17 ["TooltipTitle"]
      124 JUMPIFEQKNIL                     R16 ; [+7]
      126 LOADB                            R15 0
      127 GETTABLEKS                       R16 R0 K25 ["Children"]
      129 JUMPIFNOTEQKNIL                  R16 ; [+2]
      131 NOT                              R15 R13
      132 GETUPVAL                         R16 8
      133 GETTABLEKS                       R16 R16 K30 ["createElement"]
      135 LOADK                            R17 K31 ["TextButton"]
      136 NEWTABLE                         R18 8 0
      138 GETTABLEKS                       R19 R0 K32 ["LayoutOrder"]
      140 SETTABLEKS                       R19 R18 K32 ["LayoutOrder"]
      142 SETTABLEKS                       R6 R18 K33 ["ref"]
      144 GETTABLEKS                       R20 R0 K34 ["Visible"]
      146 JUMPIFEQKNIL                     R20 ; [+4]
      148 GETTABLEKS                       R19 R0 K34 ["Visible"]
      150 JUMP                             ; [+1]
      151 LOADB                            R19 1
      152 SETTABLEKS                       R19 R18 K34 ["Visible"]
      154 GETUPVAL                         R19 8
      155 GETTABLEKS                       R19 R19 K35 ["Event"]
      157 GETTABLEKS                       R19 R19 K36 ["Activated"]
      159 NEWCLOSURE                       R20 P2
      160 CAPTURE                          VAL R0
      161 CAPTURE                          VAL R13
      162 CAPTURE                          VAL R5
      163 SETTABLE                         R20 R18 R19
      164 GETUPVAL                         R19 8
      165 GETTABLEKS                       R19 R19 K35 ["Event"]
      167 GETTABLEKS                       R19 R19 K37 ["MouseEnter"]
      169 JUMPIFNOT                        R15 ; [+4]
      170 NEWCLOSURE                       R20 P3
      171 CAPTURE                          VAL R12
      172 CAPTURE                          VAL R7
      173 JUMP                             ; [+1]
      174 MOVE                             R20 R12
      175 SETTABLE                         R20 R18 R19
      176 GETUPVAL                         R19 8
      177 GETTABLEKS                       R19 R19 K35 ["Event"]
      179 GETTABLEKS                       R19 R19 K38 ["MouseLeave"]
      181 JUMPIFNOT                        R15 ; [+2]
      182 MOVE                             R20 R8
      183 JUMP                             ; [+1]
      184 LOADNIL                          R20
      185 SETTABLE                         R20 R18 R19
      186 GETUPVAL                         R19 8
      187 GETTABLEKS                       R19 R19 K39 ["Tag"]
      189 GETUPVAL                         R20 9
      190 LOADK                            R21 K40 ["Component-MenuItem X-FitY"]
      191 JUMPIFNOT                        R13 ; [+2]
      192 LOADK                            R22 K41 ["Header"]
      193 JUMP                             ; [+28]
      194 GETUPVAL                         R22 9
      195 GETTABLEKS                       R24 R0 K42 ["Disabled"]
      197 JUMPIFNOT                        R24 ; [+7]
      198 GETTABLEKS                       R24 R0 K25 ["Children"]
      200 JUMPIFNOT                        R24 ; [+2]
      201 LOADK                            R23 K43 ["State-ActionDisabled"]
      202 JUMP                             ; [+3]
      203 LOADK                            R23 K44 ["State-Disabled"]
      204 JUMP                             ; [+1]
      205 LOADK                            R23 K45 ["State-Default"]
      206 GETTABLEKS                       R25 R0 K46 ["Checkable"]
      208 JUMPIFNOT                        R25 ; [+5]
      209 GETTABLEKS                       R25 R0 K47 ["Checked"]
      211 JUMPIFNOT                        R25 ; [+2]
      212 LOADK                            R24 K48 ["State-Checked"]
      213 JUMP                             ; [+1]
      214 LOADNIL                          R24
      215 GETTABLEKS                       R26 R0 K49 ["Selected"]
      217 JUMPIFNOT                        R26 ; [+2]
      218 LOADK                            R25 K50 ["State-Selected"]
      219 JUMP                             ; [+1]
      220 LOADNIL                          R25
      221 CALL                             R22 3 1
      222 JUMPIFNOT                        R14 ; [+2]
      223 LOADK                            R23 K51 ["Has-SecondaryText"]
      224 JUMP                             ; [+1]
      225 LOADNIL                          R23
      226 GETTABLEKS                       R25 R0 K2 ["Size"]
      228 JUMPIFNOTEQKS                    R25 K3 ["Small"] ; [+4]
      230 GETTABLEKS                       R24 R0 K2 ["Size"]
      232 JUMP                             ; [+1]
      233 LOADNIL                          R24
      234 GETTABLEKS                       R26 R0 K7 ["WidgetUri"]
      236 JUMPIFNOT                        R26 ; [+9]
      237 LOADK                            R25 K52 ["data-testid=%*"]
      238 GETUPVAL                         R27 10
      239 GETTABLEKS                       R28 R0 K7 ["WidgetUri"]
      241 CALL                             R27 1 1
      242 NAMECALL                         R25 R25 K53 ["format"]
      244 CALL                             R25 2 1
      245 JUMP                             ; [+1]
      246 LOADNIL                          R25
      247 CALL                             R20 5 1
      248 SETTABLE                         R20 R18 R19
      249 DUPTABLE                         R19 K57 [{"Row", "Arrow", "Trailing"}]
      250 GETUPVAL                         R20 8
      251 GETTABLEKS                       R20 R20 K30 ["createElement"]
      253 LOADK                            R21 K58 ["Frame"]
      254 NEWTABLE                         R22 1 0
      256 GETUPVAL                         R23 8
      257 GETTABLEKS                       R23 R23 K39 ["Tag"]
      259 LOADK                            R24 K59 ["Role-Surface X-Middle X-Fit"]
      260 SETTABLE                         R24 R22 R23
      261 DUPTABLE                         R23 K65 [{"Check", "CheckSpace", "Image", "Text", "SecondarySpace", "ArrowSpace"}]
      262 GETTABLEKS                       R25 R0 K66 ["ReserveCheckmarkSpace"]
      264 JUMPIFNOT                        R25 ; [+9]
      265 GETTABLEKS                       R25 R0 K46 ["Checkable"]
      267 JUMPIFNOT                        R25 ; [+6]
      268 GETUPVAL                         R24 8
      269 GETTABLEKS                       R24 R24 K30 ["createElement"]
      271 LOADK                            R25 K67 ["ImageLabel"]
      272 CALL                             R24 1 1
      273 JUMP                             ; [+1]
      274 LOADNIL                          R24
      275 SETTABLEKS                       R24 R23 K60 ["Check"]
      277 GETTABLEKS                       R25 R0 K66 ["ReserveCheckmarkSpace"]
      279 JUMPIFNOT                        R25 ; [+16]
      280 GETTABLEKS                       R25 R0 K46 ["Checkable"]
      282 JUMPIF                           R25 ; [+13]
      283 GETUPVAL                         R24 8
      284 GETTABLEKS                       R24 R24 K30 ["createElement"]
      286 LOADK                            R25 K58 ["Frame"]
      287 NEWTABLE                         R26 1 0
      289 GETUPVAL                         R27 8
      290 GETTABLEKS                       R27 R27 K39 ["Tag"]
      292 LOADK                            R28 K68 ["Role-Surface X-Fit"]
      293 SETTABLE                         R28 R26 R27
      294 CALL                             R24 2 1
      295 JUMP                             ; [+1]
      296 LOADNIL                          R24
      297 SETTABLEKS                       R24 R23 K61 ["CheckSpace"]
      299 JUMPIFNOT                        R1 ; [+9]
      300 GETUPVAL                         R24 8
      301 GETTABLEKS                       R24 R24 K30 ["createElement"]
      303 LOADK                            R25 K67 ["ImageLabel"]
      304 DUPTABLE                         R26 K69 [{"Image"}]
      305 SETTABLEKS                       R1 R26 K62 ["Image"]
      307 CALL                             R24 2 1
      308 JUMP                             ; [+1]
      309 LOADNIL                          R24
      310 SETTABLEKS                       R24 R23 K62 ["Image"]
      312 GETUPVAL                         R24 8
      313 GETTABLEKS                       R24 R24 K30 ["createElement"]
      315 LOADK                            R25 K70 ["TextLabel"]
      316 NEWTABLE                         R26 2 0
      318 GETTABLEKS                       R28 R0 K11 ["Text"]
      320 ORK                              R27 R28 K29 [""]
      321 SETTABLEKS                       R27 R26 K11 ["Text"]
      323 GETUPVAL                         R27 8
      324 GETTABLEKS                       R27 R27 K39 ["Tag"]
      326 LOADK                            R28 K71 ["X-Fit"]
      327 SETTABLE                         R28 R26 R27
      328 CALL                             R24 2 1
      329 SETTABLEKS                       R24 R23 K11 ["Text"]
      331 JUMPIFNOT                        R14 ; [+15]
      332 GETUPVAL                         R24 8
      333 GETTABLEKS                       R24 R24 K30 ["createElement"]
      335 LOADK                            R25 K70 ["TextLabel"]
      336 NEWTABLE                         R26 2 0
      338 SETTABLEKS                       R14 R26 K11 ["Text"]
      340 GETUPVAL                         R27 8
      341 GETTABLEKS                       R27 R27 K39 ["Tag"]
      343 LOADK                            R28 K71 ["X-Fit"]
      344 SETTABLE                         R28 R26 R27
      345 CALL                             R24 2 1
      346 JUMP                             ; [+1]
      347 LOADNIL                          R24
      348 SETTABLEKS                       R24 R23 K63 ["SecondarySpace"]
      350 GETTABLEKS                       R25 R0 K25 ["Children"]
      352 JUMPIFNOT                        R25 ; [+13]
      353 GETUPVAL                         R24 8
      354 GETTABLEKS                       R24 R24 K30 ["createElement"]
      356 LOADK                            R25 K58 ["Frame"]
      357 NEWTABLE                         R26 1 0
      359 GETUPVAL                         R27 8
      360 GETTABLEKS                       R27 R27 K39 ["Tag"]
      362 LOADK                            R28 K68 ["Role-Surface X-Fit"]
      363 SETTABLE                         R28 R26 R27
      364 CALL                             R24 2 1
      365 JUMP                             ; [+1]
      366 LOADNIL                          R24
      367 SETTABLEKS                       R24 R23 K64 ["ArrowSpace"]
      369 CALL                             R20 3 1
      370 SETTABLEKS                       R20 R19 K54 ["Row"]
      372 GETTABLEKS                       R21 R0 K25 ["Children"]
      374 JUMPIFNOT                        R21 ; [+7]
      375 JUMPIF                           R14 ; [+6]
      376 GETUPVAL                         R20 8
      377 GETTABLEKS                       R20 R20 K30 ["createElement"]
      379 LOADK                            R21 K67 ["ImageLabel"]
      380 CALL                             R20 1 1
      381 JUMP                             ; [+1]
      382 LOADNIL                          R20
      383 SETTABLEKS                       R20 R19 K55 ["Arrow"]
      385 JUMPIFNOT                        R14 ; [+42]
      386 GETUPVAL                         R20 8
      387 GETTABLEKS                       R20 R20 K30 ["createElement"]
      389 LOADK                            R21 K58 ["Frame"]
      390 NEWTABLE                         R22 1 0
      392 GETUPVAL                         R23 8
      393 GETTABLEKS                       R23 R23 K39 ["Tag"]
      395 LOADK                            R24 K72 ["X-RowS X-Middle X-Fit"]
      396 SETTABLE                         R24 R22 R23
      397 DUPTABLE                         R23 K74 [{"Secondary", "Arrow"}]
      398 GETUPVAL                         R24 8
      399 GETTABLEKS                       R24 R24 K30 ["createElement"]
      401 LOADK                            R25 K70 ["TextLabel"]
      402 NEWTABLE                         R26 2 0
      404 SETTABLEKS                       R14 R26 K11 ["Text"]
      406 GETUPVAL                         R27 8
      407 GETTABLEKS                       R27 R27 K39 ["Tag"]
      409 LOADK                            R28 K71 ["X-Fit"]
      410 SETTABLE                         R28 R26 R27
      411 CALL                             R24 2 1
      412 SETTABLEKS                       R24 R23 K73 ["Secondary"]
      414 GETTABLEKS                       R25 R0 K25 ["Children"]
      416 JUMPIFNOT                        R25 ; [+6]
      417 GETUPVAL                         R24 8
      418 GETTABLEKS                       R24 R24 K30 ["createElement"]
      420 LOADK                            R25 K67 ["ImageLabel"]
      421 CALL                             R24 1 1
      422 JUMP                             ; [+1]
      423 LOADNIL                          R24
      424 SETTABLEKS                       R24 R23 K55 ["Arrow"]
      426 CALL                             R20 3 1
      427 JUMP                             ; [+1]
      428 LOADNIL                          R20
      429 SETTABLEKS                       R20 R19 K56 ["Trailing"]
      431 CALL                             R16 3 -1
      432 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["IconHelper"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["StudioFoundation"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R4 K10 ["Util"]
       39 GETTABLEKS                       R5 R5 K13 ["StudioUri"]
       41 GETTABLEKS                       R6 R4 K14 ["Hooks"]
       43 GETTABLEKS                       R6 R6 K15 ["useWidgetRef"]
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K8 ["Src"]
       49 GETTABLEKS                       R8 R8 K10 ["Util"]
       51 GETTABLEKS                       R8 R8 K16 ["uriToTestId"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K6 ["Packages"]
       58 GETTABLEKS                       R9 R9 K17 ["Dash"]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R9 R8 K18 ["join"]
       63 GETTABLEKS                       R10 R8 K19 ["map"]
       65 GETIMPORT                        R11 K5 [require]
       67 GETTABLEKS                       R12 R0 K6 ["Packages"]
       69 GETTABLEKS                       R12 R12 K20 ["Framework"]
       71 CALL                             R11 1 1
       72 GETTABLEKS                       R12 R11 K21 ["Styling"]
       74 GETTABLEKS                       R13 R12 K22 ["joinTags"]
       76 GETIMPORT                        R14 K5 [require]
       78 GETTABLEKS                       R15 R0 K8 ["Src"]
       80 GETTABLEKS                       R15 R15 K23 ["SharedFlags"]
       82 GETTABLEKS                       R15 R15 K24 ["getFFlagRibbonMenuInMenuTooltips"]
       84 CALL                             R14 1 1
       85 GETIMPORT                        R15 K5 [require]
       87 GETTABLEKS                       R16 R0 K8 ["Src"]
       89 GETTABLEKS                       R16 R16 K14 ["Hooks"]
       91 GETTABLEKS                       R16 R16 K25 ["useMenu"]
       93 CALL                             R15 1 1
       94 GETIMPORT                        R16 K5 [require]
       96 GETTABLEKS                       R17 R0 K8 ["Src"]
       98 GETTABLEKS                       R17 R17 K14 ["Hooks"]
      100 GETTABLEKS                       R17 R17 K26 ["useTooltip"]
      102 CALL                             R16 1 1
      103 DUPCLOSURE                       R17 K27 [PROTO_0]
      104 CAPTURE                          VAL R13
      105 DUPCLOSURE                       R18 K28 [PROTO_6]
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R15
      108 CAPTURE                          VAL R5
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R16
      111 CAPTURE                          VAL R10
      112 CAPTURE                          VAL R9
      113 CAPTURE                          VAL R14
      114 CAPTURE                          VAL R1
      115 CAPTURE                          VAL R13
      116 CAPTURE                          VAL R7
      117 RETURN                           R18 1
