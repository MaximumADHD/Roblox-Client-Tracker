PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R2
        5 NAMECALL                         R0 R0 K0 ["SetFocusedElement"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R2
        5 NAMECALL                         R0 R0 K0 ["SetFocusedElement"]
        7 CALL                             R0 2 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R2 R2 K0 ["GetFocusedElement"]
        4 CALL                             R2 1 1
        5 NOT                              R1 R2
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FocusedElementChangedSignal"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U0
        6 NAMECALL                         R0 R0 K1 ["Connect"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnSelect"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 0
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 3
        9 LOADB                            R1 0
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 4
       12 LOADNIL                          R2
       13 NAMECALL                         R0 R0 K1 ["SetFocusedElement"]
       15 CALL                             R0 2 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 0
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 3
        9 LOADNIL                          R2
       10 NAMECALL                         R0 R0 K0 ["SetFocusedElement"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 LOADB                            R1 0
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 3
        9 LOADNIL                          R2
       10 NAMECALL                         R0 R0 K0 ["SetFocusedElement"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 GETUPVAL                         R2 3
        7 GETTABLEKS                       R2 R2 K0 ["current"]
        9 NAMECALL                         R0 R0 K1 ["SetFocusedElement"]
       11 CALL                             R0 2 0
       12 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Dictionary"]
        3 GETTABLEKS                       R1 R1 K1 ["join"]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 CALL                             R1 2 1
        8 GETTABLEKS                       R3 R1 K2 ["NoPadding"]
       10 JUMPIFNOT                        R3 ; [+2]
       11 LOADN                            R2 16
       12 JUMP                             ; [+1]
       13 LOADN                            R2 20
       14 GETTABLEKS                       R4 R1 K2 ["NoPadding"]
       16 JUMPIFNOT                        R4 ; [+2]
       17 LOADN                            R3 24
       18 JUMP                             ; [+1]
       19 LOADN                            R3 28
       20 GETUPVAL                         R4 2
       21 NAMECALL                         R4 R4 K3 ["use"]
       23 CALL                             R4 1 1
       24 NAMECALL                         R4 R4 K4 ["get"]
       26 CALL                             R4 1 1
       27 GETUPVAL                         R5 3
       28 NAMECALL                         R5 R5 K3 ["use"]
       30 CALL                             R5 1 1
       31 GETUPVAL                         R6 4
       32 GETTABLEKS                       R6 R6 K5 ["useState"]
       34 GETTABLEKS                       R8 R1 K6 ["Disabled"]
       36 NOT                              R7 R8
       37 CALL                             R6 1 2
       38 GETUPVAL                         R8 4
       39 GETTABLEKS                       R8 R8 K5 ["useState"]
       41 LOADB                            R9 0
       42 CALL                             R8 1 2
       43 GETUPVAL                         R10 4
       44 GETTABLEKS                       R10 R10 K5 ["useState"]
       46 LOADB                            R11 0
       47 CALL                             R10 1 2
       48 GETUPVAL                         R12 5
       49 CALL                             R12 0 1
       50 GETUPVAL                         R13 4
       51 GETTABLEKS                       R13 R13 K7 ["useEffect"]
       53 NEWCLOSURE                       R14 P0
       54 CAPTURE                          VAL R11
       55 CAPTURE                          VAL R5
       56 NEWTABLE                         R15 0 1
       58 MOVE                             R16 R12
       59 SETLIST                          R15 R16 1 [1]
       61 CALL                             R13 2 0
       62 GETUPVAL                         R13 4
       63 GETTABLEKS                       R13 R13 K8 ["useRef"]
       65 LOADNIL                          R14
       66 CALL                             R13 1 1
       67 GETUPVAL                         R14 4
       68 GETTABLEKS                       R14 R14 K5 ["useState"]
       70 GETIMPORT                        R15 K11 [Vector2.zero]
       72 CALL                             R14 1 2
       73 GETUPVAL                         R16 6
       74 GETTABLEKS                       R18 R13 K12 ["current"]
       76 JUMPIFNOT                        R18 ; [+21]
       77 GETIMPORT                        R17 K15 [UDim2.fromOffset]
       79 GETTABLEKS                       R20 R13 K12 ["current"]
       81 GETTABLEKS                       R20 R20 K16 ["AbsolutePosition"]
       83 GETTABLEKS                       R20 R20 K17 ["X"]
       85 GETTABLEKS                       R21 R14 K17 ["X"]
       87 SUB                              R19 R20 R21
       88 ADD                              R18 R19 R2
       89 GETTABLEKS                       R20 R13 K12 ["current"]
       91 GETTABLEKS                       R20 R20 K16 ["AbsolutePosition"]
       93 GETTABLEKS                       R20 R20 K18 ["Y"]
       95 ADD                              R19 R20 R3
       96 CALL                             R17 2 1
       97 JUMP                             ; [+3]
       98 GETIMPORT                        R17 K20 [UDim2.new]
      100 CALL                             R17 0 1
      101 GETTABLEKS                       R18 R14 K17 ["X"]
      103 GETTABLEKS                       R19 R14 K18 ["Y"]
      105 CALL                             R16 3 1
      106 GETUPVAL                         R17 7
      107 MOVE                             R18 R8
      108 NEWCLOSURE                       R19 P1
      109 CAPTURE                          VAL R11
      110 CAPTURE                          VAL R5
      111 CALL                             R17 2 0
      112 GETUPVAL                         R17 4
      113 GETTABLEKS                       R17 R17 K7 ["useEffect"]
      115 NEWCLOSURE                       R18 P2
      116 CAPTURE                          VAL R5
      117 CAPTURE                          VAL R7
      118 NEWTABLE                         R19 0 0
      120 CALL                             R17 2 0
      121 GETUPVAL                         R17 8
      122 GETTABLEKS                       R17 R17 K21 ["Design"]
      124 NAMECALL                         R17 R17 K3 ["use"]
      126 CALL                             R17 1 1
      127 NAMECALL                         R17 R17 K4 ["get"]
      129 CALL                             R17 1 1
      130 DUPTABLE                         R18 K23 [{"StyleLink"}]
      131 GETUPVAL                         R19 4
      132 GETTABLEKS                       R19 R19 K24 ["createElement"]
      134 LOADK                            R20 K22 ["StyleLink"]
      135 DUPTABLE                         R21 K26 [{"StyleSheet"}]
      136 SETTABLEKS                       R17 R21 K25 ["StyleSheet"]
      138 CALL                             R19 2 1
      139 SETTABLEKS                       R19 R18 K22 ["StyleLink"]
      141 GETTABLEKS                       R19 R1 K27 ["DropdownItems"]
      143 LOADNIL                          R20
      144 LOADNIL                          R21
      145 FORGPREP                         R19
      146 FASTCALL1                        TYPE R23 ; [+3]
      147 MOVE                             R25 R23
      148 GETIMPORT                        R24 K29 [type]
      150 CALL                             R24 1 1
      151 JUMPIFNOTEQKS                    R24 K30 ["string"] ; [+37]
      153 GETTABLEKS                       R25 R1 K31 ["OnSelect"]
      155 FASTCALL2K                       ASSERT R25 K32 ; [+4]
      157 LOADK                            R26 K32 ["String items must have an OnSelect fn defined."]
      158 GETIMPORT                        R24 K34 [assert]
      160 CALL                             R24 2 0
      161 GETUPVAL                         R24 4
      162 GETTABLEKS                       R24 R24 K24 ["createElement"]
      164 LOADK                            R25 K35 ["TextButton"]
      165 NEWTABLE                         R26 4 0
      167 SETTABLEKS                       R23 R26 K36 ["Text"]
      169 GETUPVAL                         R27 4
      170 GETTABLEKS                       R27 R27 K37 ["Event"]
      172 GETTABLEKS                       R27 R27 K38 ["Activated"]
      174 NEWCLOSURE                       R28 P3
      175 CAPTURE                          VAL R1
      176 CAPTURE                          VAL R23
      177 CAPTURE                          VAL R11
      178 CAPTURE                          VAL R9
      179 CAPTURE                          VAL R5
      180 SETTABLE                         R28 R26 R27
      181 GETUPVAL                         R27 4
      182 GETTABLEKS                       R27 R27 K39 ["Tag"]
      184 LOADK                            R28 K40 ["Component-DropdownItem"]
      185 SETTABLE                         R28 R26 R27
      186 CALL                             R24 2 1
      187 SETTABLE                         R24 R18 R22
      188 JUMP                             ; [+90]
      189 FASTCALL1                        TYPE R23 ; [+3]
      190 MOVE                             R25 R23
      191 GETIMPORT                        R24 K29 [type]
      193 CALL                             R24 1 1
      194 JUMPIFNOTEQKS                    R24 K41 ["table"] ; [+41]
      196 GETTABLEKS                       R24 R23 K42 ["props"]
      198 JUMPIFNOT                        R24 ; [+37]
      199 GETTABLEKS                       R24 R23 K42 ["props"]
      201 GETTABLEKS                       R24 R24 K43 ["children"]
      203 JUMPIFNOT                        R24 ; [+32]
      204 GETTABLEKS                       R25 R23 K42 ["props"]
      206 GETTABLEKS                       R25 R25 K43 ["children"]
      208 GETTABLEKS                       R24 R25 K44 ["Checkbox"]
      210 JUMPIFNOT                        R24 ; [+25]
      211 GETTABLEKS                       R24 R23 K42 ["props"]
      213 GETTABLEKS                       R24 R24 K45 ["onActivated"]
      215 NEWCLOSURE                       R25 P4
      216 CAPTURE                          VAL R24
      217 CAPTURE                          VAL R11
      218 CAPTURE                          VAL R9
      219 CAPTURE                          VAL R5
      220 GETTABLEKS                       R26 R23 K42 ["props"]
      222 SETTABLEKS                       R25 R26 K45 ["onActivated"]
      224 GETTABLEKS                       R27 R23 K42 ["props"]
      226 GETTABLEKS                       R27 R27 K43 ["children"]
      228 GETTABLEKS                       R26 R27 K44 ["Checkbox"]
      230 GETTABLEKS                       R26 R26 K42 ["props"]
      232 SETTABLEKS                       R25 R26 K45 ["onActivated"]
      234 SETTABLE                         R23 R18 R22
      235 JUMP                             ; [+43]
      236 FASTCALL1                        TYPE R23 ; [+3]
      237 MOVE                             R25 R23
      238 GETIMPORT                        R24 K29 [type]
      240 CALL                             R24 1 1
      241 JUMPIFNOTEQKS                    R24 K41 ["table"] ; [+15]
      243 GETTABLEKS                       R24 R23 K42 ["props"]
      245 GETTABLEKS                       R24 R24 K43 ["children"]
      247 JUMPIFNOT                        R24 ; [+9]
      248 GETTABLEKS                       R25 R23 K42 ["props"]
      250 GETTABLEKS                       R25 R25 K43 ["children"]
      252 GETTABLEKS                       R24 R25 K36 ["Text"]
      254 JUMPIFNOT                        R24 ; [+2]
      255 SETTABLE                         R23 R18 R22
      256 JUMP                             ; [+22]
      257 GETTABLEKS                       R25 R23 K42 ["props"]
      259 GETUPVAL                         R26 4
      260 GETTABLEKS                       R26 R26 K37 ["Event"]
      262 GETTABLEKS                       R26 R26 K38 ["Activated"]
      264 GETTABLE                         R24 R25 R26
      265 GETTABLEKS                       R25 R23 K42 ["props"]
      267 GETUPVAL                         R26 4
      268 GETTABLEKS                       R26 R26 K37 ["Event"]
      270 GETTABLEKS                       R26 R26 K38 ["Activated"]
      272 NEWCLOSURE                       R27 P5
      273 CAPTURE                          VAL R24
      274 CAPTURE                          VAL R11
      275 CAPTURE                          VAL R9
      276 CAPTURE                          VAL R5
      277 SETTABLE                         R27 R25 R26
      278 SETTABLE                         R23 R18 R22
      279 FORGLOOP                         R19 2 ; [-134]
      281 GETUPVAL                         R19 4
      282 GETTABLEKS                       R19 R19 K24 ["createElement"]
      284 LOADK                            R20 K46 ["ImageButton"]
      285 NEWTABLE                         R21 8 0
      287 SETTABLEKS                       R13 R21 K47 ["ref"]
      289 MOVE                             R22 R6
      290 JUMPIFNOT                        R22 ; [+3]
      291 GETTABLEKS                       R23 R1 K6 ["Disabled"]
      293 NOT                              R22 R23
      294 SETTABLEKS                       R22 R21 K48 ["Interactable"]
      296 GETTABLEKS                       R23 R1 K49 ["Hidden"]
      298 NOT                              R22 R23
      299 SETTABLEKS                       R22 R21 K50 ["Visible"]
      301 GETTABLEKS                       R22 R1 K51 ["LayoutOrder"]
      303 SETTABLEKS                       R22 R21 K51 ["LayoutOrder"]
      305 GETTABLEKS                       R22 R1 K52 ["ButtonSize"]
      307 SETTABLEKS                       R22 R21 K53 ["Size"]
      309 GETUPVAL                         R22 4
      310 GETTABLEKS                       R22 R22 K37 ["Event"]
      312 GETTABLEKS                       R22 R22 K38 ["Activated"]
      314 NEWCLOSURE                       R23 P6
      315 CAPTURE                          VAL R6
      316 CAPTURE                          VAL R11
      317 CAPTURE                          VAL R5
      318 CAPTURE                          VAL R13
      319 SETTABLE                         R23 R21 R22
      320 GETUPVAL                         R22 4
      321 GETTABLEKS                       R22 R22 K39 ["Tag"]
      323 GETUPVAL                         R23 9
      324 LOADK                            R24 K54 ["Component-DropdownButton"]
      325 GETUPVAL                         R26 4
      326 GETTABLEKS                       R26 R26 K39 ["Tag"]
      328 GETTABLE                         R25 R1 R26
      329 GETTABLEKS                       R27 R1 K6 ["Disabled"]
      331 JUMPIFNOT                        R27 ; [+2]
      332 LOADK                            R26 K6 ["Disabled"]
      333 JUMP                             ; [+1]
      334 LOADNIL                          R26
      335 GETTABLEKS                       R28 R1 K2 ["NoPadding"]
      337 JUMPIFNOT                        R28 ; [+2]
      338 LOADNIL                          R27
      339 JUMP                             ; [+1]
      340 LOADK                            R27 K55 ["AddPadding"]
      341 CALL                             R23 4 1
      342 SETTABLE                         R23 R21 R22
      343 DUPTABLE                         R22 K58 [{"Icon", "Dropdown"}]
      344 GETUPVAL                         R23 4
      345 GETTABLEKS                       R23 R23 K24 ["createElement"]
      347 LOADK                            R24 K59 ["ImageLabel"]
      348 NEWTABLE                         R25 1 0
      350 GETUPVAL                         R26 4
      351 GETTABLEKS                       R26 R26 K39 ["Tag"]
      353 GETUPVAL                         R27 9
      354 GETTABLEKS                       R28 R1 K60 ["ImageTag"]
      356 LOADK                            R29 K61 ["X-Transparent"]
      357 CALL                             R27 2 1
      358 SETTABLE                         R27 R25 R26
      359 CALL                             R23 2 1
      360 SETTABLEKS                       R23 R22 K56 ["Icon"]
      362 JUMPIFNOT                        R10 ; [+76]
      363 GETUPVAL                         R23 10
      364 GETTABLEKS                       R23 R23 K62 ["createPortal"]
      366 GETUPVAL                         R24 4
      367 GETTABLEKS                       R24 R24 K24 ["createElement"]
      369 LOADK                            R25 K63 ["CanvasGroup"]
      370 NEWTABLE                         R26 8 0
      372 SETTABLEKS                       R16 R26 K64 ["Position"]
      374 GETTABLEKS                       R27 R1 K53 ["Size"]
      376 SETTABLEKS                       R27 R26 K53 ["Size"]
      378 GETTABLEKS                       R27 R1 K65 ["AutomaticSize"]
      380 SETTABLEKS                       R27 R26 K65 ["AutomaticSize"]
      382 GETUPVAL                         R27 4
      383 GETTABLEKS                       R27 R27 K37 ["Event"]
      385 GETTABLEKS                       R27 R27 K66 ["MouseEnter"]
      387 NEWCLOSURE                       R28 P7
      388 CAPTURE                          VAL R9
      389 SETTABLE                         R28 R26 R27
      390 GETUPVAL                         R27 4
      391 GETTABLEKS                       R27 R27 K37 ["Event"]
      393 GETTABLEKS                       R27 R27 K67 ["MouseLeave"]
      395 NEWCLOSURE                       R28 P8
      396 CAPTURE                          VAL R9
      397 SETTABLE                         R28 R26 R27
      398 GETUPVAL                         R27 4
      399 GETTABLEKS                       R27 R27 K68 ["Change"]
      401 GETTABLEKS                       R27 R27 K69 ["AbsoluteSize"]
      403 NEWCLOSURE                       R28 P9
      404 CAPTURE                          VAL R15
      405 SETTABLE                         R28 R26 R27
      406 GETUPVAL                         R27 4
      407 GETTABLEKS                       R27 R27 K39 ["Tag"]
      409 LOADK                            R28 K70 ["Component-Dropdown"]
      410 SETTABLE                         R28 R26 R27
      411 DUPTABLE                         R27 K72 [{"Wrapper"}]
      412 GETUPVAL                         R28 4
      413 GETTABLEKS                       R28 R28 K24 ["createElement"]
      415 LOADK                            R29 K73 ["Frame"]
      416 NEWTABLE                         R30 4 0
      418 GETTABLEKS                       R31 R1 K53 ["Size"]
      420 SETTABLEKS                       R31 R30 K53 ["Size"]
      422 GETTABLEKS                       R31 R1 K65 ["AutomaticSize"]
      424 SETTABLEKS                       R31 R30 K65 ["AutomaticSize"]
      426 GETUPVAL                         R31 4
      427 GETTABLEKS                       R31 R31 K39 ["Tag"]
      429 LOADK                            R32 K74 ["X-Fill X-Column X-Transparent"]
      430 SETTABLE                         R32 R30 R31
      431 MOVE                             R31 R18
      432 CALL                             R28 3 1
      433 SETTABLEKS                       R28 R27 K71 ["Wrapper"]
      435 CALL                             R24 3 1
      436 MOVE                             R25 R4
      437 CALL                             R23 2 1
      438 JUMP                             ; [+1]
      439 LOADNIL                          R23
      440 SETTABLEKS                       R23 R22 K57 ["Dropdown"]
      442 CALL                             R19 3 -1
      443 RETURN                           R19 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PlaceAnnotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactRoblox"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Cryo"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R3 K11 ["Styling"]
       37 GETTABLEKS                       R5 R5 K12 ["joinTags"]
       39 GETTABLEKS                       R6 R3 K13 ["ContextServices"]
       41 GETTABLEKS                       R7 R6 K14 ["Focus"]
       43 GETIMPORT                        R8 K5 [require]
       45 GETTABLEKS                       R9 R0 K15 ["Src"]
       47 GETTABLEKS                       R9 R9 K16 ["Hooks"]
       49 GETTABLEKS                       R9 R9 K17 ["useFocusLost"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K5 [require]
       54 GETTABLEKS                       R10 R0 K15 ["Src"]
       56 GETTABLEKS                       R10 R10 K16 ["Hooks"]
       58 GETTABLEKS                       R10 R10 K18 ["useViewportPosition"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K5 [require]
       63 GETTABLEKS                       R11 R0 K15 ["Src"]
       65 GETTABLEKS                       R11 R11 K19 ["Contexts"]
       67 GETTABLEKS                       R11 R11 K20 ["InputListenerContext"]
       69 CALL                             R10 1 1
       70 GETIMPORT                        R11 K5 [require]
       72 GETTABLEKS                       R12 R0 K15 ["Src"]
       74 GETTABLEKS                       R12 R12 K16 ["Hooks"]
       76 GETTABLEKS                       R12 R12 K21 ["useTheme"]
       78 CALL                             R11 1 1
       79 DUPTABLE                         R12 K32 [{["Size"], ["AutomaticSize"], ["ImageTag"] = "MoreIcon", ["Disabled"] = False, ["LayoutOrder"] = 0, ["ButtonSize"], ["NoPadding"] = False}]
       80 GETIMPORT                        R13 K35 [UDim2.fromOffset]
       82 LOADN                            R14 128
       83 LOADN                            R15 0
       84 CALL                             R13 2 1
       85 SETTABLEKS                       R13 R12 K22 ["Size"]
       87 GETIMPORT                        R13 K38 [Enum.AutomaticSize.Y]
       89 SETTABLEKS                       R13 R12 K23 ["AutomaticSize"]
       91 GETIMPORT                        R13 K35 [UDim2.fromOffset]
       93 LOADN                            R14 20
       94 LOADN                            R15 20
       95 CALL                             R13 2 1
       96 SETTABLEKS                       R13 R12 K30 ["ButtonSize"]
       98 DUPCLOSURE                       R13 K39 [PROTO_11]
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R12
      101 CAPTURE                          VAL R7
      102 CAPTURE                          VAL R10
      103 CAPTURE                          VAL R1
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R9
      106 CAPTURE                          VAL R8
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R5
      109 CAPTURE                          VAL R2
      110 RETURN                           R13 1
