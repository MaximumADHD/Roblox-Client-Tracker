PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["datum"]
        3 GETTABLEKS                       R3 R3 K1 ["id"]
        5 GETTABLE                         R1 R2 R3
        6 JUMPIFNOT                        R1 ; [+2]
        7 LOADK                            R1 K2 ["Selected"]
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["parent"]
       11 JUMPIFEQKNIL                     R1 ; [+13]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R4 R1 K0 ["datum"]
       16 GETTABLEKS                       R4 R4 K1 ["id"]
       18 GETTABLE                         R2 R3 R4
       19 JUMPIFNOT                        R2 ; [+2]
       20 LOADK                            R2 K4 ["ParentSelected"]
       21 RETURN                           R2 1
       22 GETTABLEKS                       R1 R1 K3 ["parent"]
       24 JUMPBACK                         ; [-14]
       25 LOADNIL                          R2
       26 RETURN                           R2 1

PROTO_1:
        0 LOADB                            R1 0
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R4 R0 K0 ["datum"]
        4 GETTABLEKS                       R4 R4 K1 ["id"]
        6 GETTABLE                         R2 R3 R4
        7 JUMPIFNOTEQKB                    R2 TRUE ; [+13]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K2 ["getExpandState"]
       12 GETTABLEKS                       R3 R0 K0 ["datum"]
       14 GETTABLEKS                       R3 R3 K1 ["id"]
       16 CALL                             R2 1 1
       17 JUMPIFEQKS                       R2 K3 ["Collapsed"] ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["uiState"]
        3 JUMPIFNOT                        R2 ; [+7]
        4 GETIMPORT                        R1 K3 [table.clone]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["uiState"]
        9 CALL                             R1 1 1
       10 JUMP                             ; [+2]
       11 NEWTABLE                         R1 0 0
       13 SETTABLEKS                       R0 R1 K4 ["textWidth"]
       15 GETUPVAL                         R2 0
       16 GETIMPORT                        R3 K6 [table.freeze]
       18 MOVE                             R4 R1
       19 CALL                             R3 1 1
       20 SETTABLEKS                       R3 R2 K0 ["uiState"]
       22 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getNthDescendant"]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R1 2 1
        6 JUMPIFNOTEQKNIL                  R1 ; [+3]
        8 LOADNIL                          R2
        9 RETURN                           R2 1
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R5 R1 K1 ["datum"]
       13 GETTABLEKS                       R5 R5 K2 ["id"]
       15 GETTABLE                         R3 R4 R5
       16 JUMPIFNOT                        R3 ; [+2]
       17 LOADK                            R2 K3 ["Selected"]
       18 RETURN                           R2 1
       19 GETTABLEKS                       R3 R1 K4 ["parent"]
       21 JUMPIFEQKNIL                     R3 ; [+13]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R6 R3 K1 ["datum"]
       26 GETTABLEKS                       R6 R6 K2 ["id"]
       28 GETTABLE                         R4 R5 R6
       29 JUMPIFNOT                        R4 ; [+2]
       30 LOADK                            R2 K5 ["ParentSelected"]
       31 RETURN                           R2 1
       32 GETTABLEKS                       R3 R3 K4 ["parent"]
       34 JUMPBACK                         ; [-14]
       35 LOADNIL                          R2
       36 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectedIdsObservable"]
        3 GETTABLEKS                       R0 R0 K1 ["get"]
        5 CALL                             R0 0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["selectedWithinIdsObservable"]
        9 GETTABLEKS                       R1 R1 K1 ["get"]
       11 CALL                             R1 0 1
       12 NEWCLOSURE                       R2 P0
       13 CAPTURE                          VAL R0
       14 NEWCLOSURE                       R3 P1
       15 CAPTURE                          VAL R1
       16 CAPTURE                          UPVAL U0
       17 GETUPVAL                         R4 0
       18 GETTABLEKS                       R4 R4 K3 ["focusedRootObservable"]
       20 GETTABLEKS                       R4 R4 K1 ["get"]
       22 CALL                             R4 0 1
       23 GETTABLEKS                       R4 R4 K4 ["children"]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K5 ["hoveredObservable"]
       28 GETTABLEKS                       R5 R5 K1 ["get"]
       30 CALL                             R5 0 1
       31 GETUPVAL                         R6 1
       32 GETTABLEKS                       R6 R6 K1 ["get"]
       34 CALL                             R6 0 1
       35 NEWTABLE                         R7 0 0
       37 LOADN                            R9 1
       38 LOADN                            R12 1
       39 GETUPVAL                         R14 2
       40 GETTABLEKS                       R14 R14 K6 ["explorerRowHeight"]
       42 IDIV                             R13 R6 R14
       43 ADD                              R11 R12 R13
       44 GETUPVAL                         R12 3
       45 GETTABLEKS                       R12 R12 K7 ["extraNodes"]
       47 SUB                              R10 R11 R12
       48 FASTCALL2                        MATH_MAX R9 R10 ; [+3]
       50 GETIMPORT                        R8 K10 [math.max]
       52 CALL                             R8 2 1
       53 MOVE                             R11 R8
       54 GETUPVAL                         R13 4
       55 ADD                              R12 R8 R13
       56 SUBK                             R9 R12 K11 [1]
       57 LOADN                            R10 1
       58 FORNPREP                         R9
       59 GETUPVAL                         R12 5
       60 GETTABLEKS                       R12 R12 K12 ["getNthDescendant"]
       62 MOVE                             R13 R4
       63 MOVE                             R14 R11
       64 CALL                             R12 2 1
       65 JUMPIFNOTEQKNIL                  R12 ; [+9]
       67 GETUPVAL                         R15 6
       68 FASTCALL2                        TABLE_INSERT R7 R15 ; [+4]
       70 MOVE                             R14 R7
       71 GETIMPORT                        R13 K15 [table.insert]
       73 CALL                             R13 2 0
       74 JUMP                             ; [+255]
       75 GETTABLEKS                       R15 R12 K16 ["datum"]
       77 GETTABLEKS                       R15 R15 K17 ["id"]
       79 GETTABLE                         R14 R0 R15
       80 JUMPIFNOT                        R14 ; [+2]
       81 LOADK                            R13 K18 ["Selected"]
       82 JUMP                             ; [+16]
       83 GETTABLEKS                       R14 R12 K19 ["parent"]
       85 JUMPIFEQKNIL                     R14 ; [+12]
       87 GETTABLEKS                       R16 R14 K16 ["datum"]
       89 GETTABLEKS                       R16 R16 K17 ["id"]
       91 GETTABLE                         R15 R0 R16
       92 JUMPIFNOT                        R15 ; [+2]
       93 LOADK                            R13 K20 ["ParentSelected"]
       94 JUMP                             ; [+4]
       95 GETTABLEKS                       R14 R14 K19 ["parent"]
       97 JUMPBACK                         ; [-13]
       98 LOADNIL                          R13
       99 GETTABLEKS                       R15 R12 K16 ["datum"]
      101 GETTABLEKS                       R15 R15 K21 ["className"]
      103 GETTABLEKS                       R16 R12 K16 ["datum"]
      105 GETTABLEKS                       R16 R16 K22 ["name"]
      107 JUMPIFEQ                         R15 R16 ; [+2]
      109 LOADB                            R14 0 +1
      110 LOADB                            R14 1
      111 GETTABLEKS                       R15 R12 K16 ["datum"]
      113 GETTABLEKS                       R15 R15 K22 ["name"]
      115 NEWCLOSURE                       R16 P2
      116 CAPTURE                          VAL R12
      117 GETTABLEKS                       R17 R12 K23 ["uiState"]
      119 JUMPIFEQKNIL                     R17 ; [+7]
      121 GETTABLEKS                       R17 R12 K23 ["uiState"]
      123 GETTABLEKS                       R17 R17 K24 ["textWidth"]
      125 JUMPIFNOTEQKNIL                  R17 ; [+84]
      127 GETTABLEKS                       R17 R12 K16 ["datum"]
      129 GETTABLEKS                       R17 R17 K17 ["id"]
      131 GETUPVAL                         R18 2
      132 GETTABLEKS                       R18 R18 K25 ["nilId"]
      134 JUMPIFEQ                         R17 R18 ; [+75]
      136 LOADB                            R17 1
      137 JUMPIFNOT                        R14 ; [+26]
      138 GETUPVAL                         R19 7
      139 GETTABLE                         R18 R19 R15
      140 JUMPIFEQKNIL                     R18 ; [+23]
      142 LOADB                            R17 0
      143 GETUPVAL                         R19 7
      144 GETTABLE                         R18 R19 R15
      145 GETTABLEKS                       R20 R12 K23 ["uiState"]
      147 JUMPIFNOT                        R20 ; [+6]
      148 GETIMPORT                        R19 K27 [table.clone]
      150 GETTABLEKS                       R20 R12 K23 ["uiState"]
      152 CALL                             R19 1 1
      153 JUMP                             ; [+2]
      154 NEWTABLE                         R19 0 0
      156 SETTABLEKS                       R18 R19 K24 ["textWidth"]
      158 GETIMPORT                        R20 K29 [table.freeze]
      160 MOVE                             R21 R19
      161 CALL                             R20 1 1
      162 SETTABLEKS                       R20 R12 K23 ["uiState"]
      164 JUMPIFNOT                        R17 ; [+45]
      165 GETUPVAL                         R18 8
      166 GETTABLEKS                       R20 R12 K16 ["datum"]
      168 GETTABLEKS                       R20 R20 K22 ["name"]
      170 GETUPVAL                         R21 2
      171 GETTABLEKS                       R21 R21 K30 ["standardTextSize"]
      173 GETUPVAL                         R22 2
      174 GETTABLEKS                       R22 R22 K31 ["defaultFont"]
      176 GETIMPORT                        R23 K34 [Vector2.new]
      178 LOADK                            R24 K35 [Infinity]
      179 GETUPVAL                         R25 2
      180 GETTABLEKS                       R25 R25 K6 ["explorerRowHeight"]
      182 CALL                             R23 2 -1
      183 NAMECALL                         R18 R18 K36 ["GetTextSize"]
      185 CALL                             R18 -1 1
      186 GETTABLEKS                       R18 R18 K37 ["X"]
      188 GETTABLEKS                       R20 R12 K23 ["uiState"]
      190 JUMPIFNOT                        R20 ; [+6]
      191 GETIMPORT                        R19 K27 [table.clone]
      193 GETTABLEKS                       R20 R12 K23 ["uiState"]
      195 CALL                             R19 1 1
      196 JUMP                             ; [+2]
      197 NEWTABLE                         R19 0 0
      199 SETTABLEKS                       R18 R19 K24 ["textWidth"]
      201 GETIMPORT                        R20 K29 [table.freeze]
      203 MOVE                             R21 R19
      204 CALL                             R20 1 1
      205 SETTABLEKS                       R20 R12 K23 ["uiState"]
      207 JUMPIFNOT                        R14 ; [+2]
      208 GETUPVAL                         R19 7
      209 SETTABLE                         R18 R19 R15
      210 LOADB                            R17 0
      211 GETTABLEKS                       R18 R12 K16 ["datum"]
      213 GETTABLEKS                       R18 R18 K38 ["isGhost"]
      215 JUMPIFNOTEQKB                    R18 TRUE ; [+9]
      217 GETUPVAL                         R17 0
      218 GETTABLEKS                       R17 R17 K39 ["isInstancePinned"]
      220 GETTABLEKS                       R18 R12 K16 ["datum"]
      222 GETTABLEKS                       R18 R18 K17 ["id"]
      224 CALL                             R17 1 1
      225 DUPTABLE                         R18 K46 [{"datum", "uiState", "depth", "hoverState", "selectionState", "isStreamingIn", "isSelectedWithin", "yPixels"}]
      226 GETTABLEKS                       R19 R12 K16 ["datum"]
      228 SETTABLEKS                       R19 R18 K16 ["datum"]
      230 GETIMPORT                        R19 K29 [table.freeze]
      232 DUPTABLE                         R20 K48 [{"textWidth", "isExpanded"}]
      233 GETTABLEKS                       R22 R12 K23 ["uiState"]
      235 JUMPIFNOT                        R22 ; [+5]
      236 GETTABLEKS                       R21 R12 K23 ["uiState"]
      238 GETTABLEKS                       R21 R21 K24 ["textWidth"]
      240 JUMPIF                           R21 ; [+1]
      241 LOADN                            R21 0
      242 SETTABLEKS                       R21 R20 K24 ["textWidth"]
      244 GETTABLEKS                       R22 R12 K23 ["uiState"]
      246 JUMPIFNOT                        R22 ; [+5]
      247 GETTABLEKS                       R21 R12 K23 ["uiState"]
      249 GETTABLEKS                       R21 R21 K47 ["isExpanded"]
      251 JUMPIF                           R21 ; [+1]
      252 LOADB                            R21 0
      253 SETTABLEKS                       R21 R20 K47 ["isExpanded"]
      255 CALL                             R19 1 1
      256 SETTABLEKS                       R19 R18 K23 ["uiState"]
      258 GETUPVAL                         R19 9
      259 MOVE                             R20 R12
      260 CALL                             R19 1 1
      261 SETTABLEKS                       R19 R18 K40 ["depth"]
      263 JUMPIFEQKNIL                     R5 ; [+16]
      265 GETTABLEKS                       R20 R5 K49 ["instanceId"]
      267 GETTABLEKS                       R21 R12 K16 ["datum"]
      269 GETTABLEKS                       R21 R21 K17 ["id"]
      271 JUMPIFNOTEQ                      R20 R21 ; [+8]
      273 GETTABLEKS                       R20 R5 K50 ["hoveredWithin"]
      275 JUMPIFNOT                        R20 ; [+2]
      276 LOADK                            R19 K51 ["HoveredWithin"]
      277 JUMP                             ; [+3]
      278 LOADK                            R19 K52 ["Hovered"]
      279 JUMP                             ; [+1]
      280 LOADNIL                          R19
      281 SETTABLEKS                       R19 R18 K41 ["hoverState"]
      283 MOVE                             R19 R13
      284 JUMPIFNOT                        R19 ; [+3]
      285 DUPTABLE                         R19 K56 [{["kind"], ["segment"] = "Only"}]
      286 SETTABLEKS                       R13 R19 K53 ["kind"]
      288 SETTABLEKS                       R19 R18 K42 ["selectionState"]
      290 SETTABLEKS                       R17 R18 K43 ["isStreamingIn"]
      292 LOADB                            R19 0
      293 GETTABLEKS                       R21 R12 K16 ["datum"]
      295 GETTABLEKS                       R21 R21 K17 ["id"]
      297 GETTABLE                         R20 R1 R21
      298 JUMPIFNOTEQKB                    R20 TRUE ; [+13]
      300 GETUPVAL                         R20 0
      301 GETTABLEKS                       R20 R20 K57 ["getExpandState"]
      303 GETTABLEKS                       R21 R12 K16 ["datum"]
      305 GETTABLEKS                       R21 R21 K17 ["id"]
      307 CALL                             R20 1 1
      308 JUMPIFEQKS                       R20 K58 ["Collapsed"] ; [+2]
      310 LOADB                            R19 0 +1
      311 LOADB                            R19 1
      312 SETTABLEKS                       R19 R18 K44 ["isSelectedWithin"]
      314 SUBK                             R20 R11 K11 [1]
      315 GETUPVAL                         R21 2
      316 GETTABLEKS                       R21 R21 K6 ["explorerRowHeight"]
      318 MUL                              R19 R20 R21
      319 SETTABLEKS                       R19 R18 K45 ["yPixels"]
      321 MOVE                             R20 R7
      322 GETIMPORT                        R21 K29 [table.freeze]
      324 MOVE                             R22 R18
      325 CALL                             R21 1 -1
      326 FASTCALL                         TABLE_INSERT ; [+2]
      327 GETIMPORT                        R19 K15 [table.insert]
      329 CALL                             R19 -1 0
      330 FORNLOOP                         R9
      331 NEWCLOSURE                       R9 P3
      332 CAPTURE                          UPVAL U5
      333 CAPTURE                          VAL R4
      334 CAPTURE                          VAL R0
      335 JUMPIFNOTEQKN                    R8 K11 [1] ; [+3]
      337 LOADB                            R10 0
      338 JUMP                             ; [+39]
      339 SUBK                             R12 R8 K11 [1]
      340 GETUPVAL                         R13 5
      341 GETTABLEKS                       R13 R13 K12 ["getNthDescendant"]
      343 MOVE                             R14 R4
      344 MOVE                             R15 R12
      345 CALL                             R13 2 1
      346 JUMPIFNOTEQKNIL                  R13 ; [+3]
      348 LOADNIL                          R11
      349 JUMP                             ; [+24]
      350 GETTABLEKS                       R15 R13 K16 ["datum"]
      352 GETTABLEKS                       R15 R15 K17 ["id"]
      354 GETTABLE                         R14 R0 R15
      355 JUMPIFNOT                        R14 ; [+2]
      356 LOADK                            R11 K18 ["Selected"]
      357 JUMP                             ; [+16]
      358 GETTABLEKS                       R14 R13 K19 ["parent"]
      360 JUMPIFEQKNIL                     R14 ; [+12]
      362 GETTABLEKS                       R16 R14 K16 ["datum"]
      364 GETTABLEKS                       R16 R16 K17 ["id"]
      366 GETTABLE                         R15 R0 R16
      367 JUMPIFNOT                        R15 ; [+2]
      368 LOADK                            R11 K20 ["ParentSelected"]
      369 JUMP                             ; [+4]
      370 GETTABLEKS                       R14 R14 K19 ["parent"]
      372 JUMPBACK                         ; [-13]
      373 LOADNIL                          R11
      374 JUMPIFNOTEQKNIL                  R11 ; [+2]
      376 LOADB                            R10 0 +1
      377 LOADB                            R10 1
      378 MOVE                             R11 R7
      379 LOADNIL                          R12
      380 LOADNIL                          R13
      381 FORGPREP                         R11
      382 ADDK                             R17 R14 K11 [1]
      383 GETTABLE                         R16 R7 R17
      384 GETTABLEKS                       R17 R15 K42 ["selectionState"]
      386 JUMPIFNOTEQKNIL                  R17 ; [+3]
      388 LOADB                            R10 0
      389 JUMP                             ; [+78]
      390 LENGTH                           R19 R7
      391 JUMPIFNOTEQ                      R14 R19 ; [+38]
      393 GETUPVAL                         R20 4
      394 ADD                              R19 R8 R20
      395 GETUPVAL                         R20 5
      396 GETTABLEKS                       R20 R20 K12 ["getNthDescendant"]
      398 MOVE                             R21 R4
      399 MOVE                             R22 R19
      400 CALL                             R20 2 1
      401 JUMPIFNOTEQKNIL                  R20 ; [+3]
      403 LOADNIL                          R18
      404 JUMP                             ; [+35]
      405 GETTABLEKS                       R22 R20 K16 ["datum"]
      407 GETTABLEKS                       R22 R22 K17 ["id"]
      409 GETTABLE                         R21 R0 R22
      410 JUMPIFNOT                        R21 ; [+2]
      411 LOADK                            R18 K18 ["Selected"]
      412 JUMP                             ; [+27]
      413 GETTABLEKS                       R21 R20 K19 ["parent"]
      415 JUMPIFEQKNIL                     R21 ; [+12]
      417 GETTABLEKS                       R23 R21 K16 ["datum"]
      419 GETTABLEKS                       R23 R23 K17 ["id"]
      421 GETTABLE                         R22 R0 R23
      422 JUMPIFNOT                        R22 ; [+2]
      423 LOADK                            R18 K20 ["ParentSelected"]
      424 JUMP                             ; [+15]
      425 GETTABLEKS                       R21 R21 K19 ["parent"]
      427 JUMPBACK                         ; [-13]
      428 LOADNIL                          R18
      429 JUMP                             ; [+10]
      430 LOADB                            R18 0
      431 JUMPIFEQKNIL                     R16 ; [+8]
      433 GETTABLEKS                       R18 R16 K42 ["selectionState"]
      435 JUMPIFNOT                        R18 ; [+4]
      436 GETTABLEKS                       R18 R16 K42 ["selectionState"]
      438 GETTABLEKS                       R18 R18 K53 ["kind"]
      440 JUMPIFNOTEQKNIL                  R18 ; [+2]
      442 LOADB                            R17 0 +1
      443 LOADB                            R17 1
      444 JUMPIFNOT                        R10 ; [+7]
      445 JUMPIFNOT                        R17 ; [+6]
      446 GETTABLEKS                       R18 R15 K42 ["selectionState"]
      448 LOADK                            R19 K59 ["Middle"]
      449 SETTABLEKS                       R19 R18 K54 ["segment"]
      451 JUMP                             ; [+15]
      452 JUMPIF                           R10 ; [+7]
      453 JUMPIFNOT                        R17 ; [+6]
      454 GETTABLEKS                       R18 R15 K42 ["selectionState"]
      456 LOADK                            R19 K60 ["Top"]
      457 SETTABLEKS                       R19 R18 K54 ["segment"]
      459 JUMP                             ; [+7]
      460 JUMPIFNOT                        R10 ; [+6]
      461 JUMPIF                           R17 ; [+5]
      462 GETTABLEKS                       R18 R15 K42 ["selectionState"]
      464 LOADK                            R19 K61 ["Bottom"]
      465 SETTABLEKS                       R19 R18 K54 ["segment"]
      467 LOADB                            R10 1
      468 FORGLOOP                         R11 2 ; [-87]
      470 RETURN                           R7 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["observable"]
        2 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKS                       R0 K0 ["idle"] ; [+9]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["logCounter"]
        6 GETUPVAL                         R2 2
        7 CALL                             R1 1 0
        8 LOADK                            R1 K2 ["queued"]
        9 SETUPVAL                         R1 0
       10 RETURN                           R0 0
       11 LOADK                            R1 K3 ["active"]
       12 SETUPVAL                         R1 0
       13 GETUPVAL                         R1 3
       14 CALL                             R1 0 1
       15 LENGTH                           R4 R1
       16 GETUPVAL                         R5 4
       17 JUMPIFEQ                         R4 R5 ; [+2]
       19 LOADB                            R3 0 +1
       20 LOADB                            R3 1
       21 FASTCALL2K                       ASSERT R3 K4 ; [+4]
       23 LOADK                            R4 K4 ["Amount of visible nodes changed"]
       24 GETIMPORT                        R2 K6 [assert]
       26 CALL                             R2 2 0
       27 NEWTABLE                         R2 0 0
       29 NEWTABLE                         R3 0 0
       31 MOVE                             R4 R1
       32 LOADNIL                          R5
       33 LOADNIL                          R6
       34 FORGPREP                         R4
       35 GETTABLEKS                       R9 R8 K7 ["datum"]
       37 GETTABLEKS                       R9 R9 K8 ["id"]
       39 GETUPVAL                         R10 5
       40 GETTABLEKS                       R10 R10 K9 ["nilId"]
       42 JUMPIFEQ                         R9 R10 ; [+16]
       44 GETTABLEKS                       R11 R8 K7 ["datum"]
       46 GETTABLEKS                       R11 R11 K8 ["id"]
       48 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       50 MOVE                             R10 R2
       51 GETIMPORT                        R9 K12 [table.insert]
       53 CALL                             R9 2 0
       54 GETTABLEKS                       R9 R8 K7 ["datum"]
       56 GETTABLEKS                       R9 R9 K8 ["id"]
       58 SETTABLE                         R8 R3 R9
       59 FORGLOOP                         R4 2 ; [-25]
       61 GETUPVAL                         R4 6
       62 MOVE                             R5 R2
       63 GETUPVAL                         R6 7
       64 CALL                             R4 2 3
       65 NEWTABLE                         R7 0 0
       67 MOVE                             R8 R4
       68 LOADNIL                          R9
       69 LOADNIL                          R10
       70 FORGPREP                         R8
       71 GETTABLE                         R13 R5 R11
       72 GETUPVAL                         R14 5
       73 GETTABLEKS                       R14 R14 K9 ["nilId"]
       75 JUMPIFNOTEQ                      R13 R14 ; [+8]
       77 GETIMPORT                        R14 K14 [table.remove]
       79 MOVE                             R15 R5
       80 MOVE                             R16 R11
       81 CALL                             R14 2 0
       82 GETTABLE                         R13 R5 R11
       83 JUMPBACK                         ; [-12]
       84 JUMPIFNOTEQKNIL                  R13 ; [+56]
       86 GETIMPORT                        R14 K14 [table.remove]
       88 GETUPVAL                         R15 8
       89 CALL                             R14 1 1
       90 JUMPIFNOTEQKNIL                  R14 ; [+2]
       92 LOADB                            R16 0 +1
       93 LOADB                            R16 1
       94 FASTCALL2K                       ASSERT R16 K15 ; [+4]
       96 LOADK                            R17 K15 ["Couldn't get a new nil index"]
       97 GETIMPORT                        R15 K6 [assert]
       99 CALL                             R15 2 0
      100 GETUPVAL                         R16 9
      101 GETTABLE                         R15 R16 R14
      102 JUMPIFNOTEQKNIL                  R15 ; [+2]
      104 LOADB                            R17 0 +1
      105 LOADB                            R17 1
      106 FASTCALL2K                       ASSERT R17 K16 ; [+4]
      108 LOADK                            R18 K16 ["Couldn't find highest nil node"]
      109 GETIMPORT                        R16 K6 [assert]
      111 CALL                             R16 2 0
      112 GETTABLEKS                       R18 R15 K17 ["observable"]
      114 GETTABLEKS                       R18 R18 K18 ["get"]
      116 CALL                             R18 0 1
      117 GETTABLEKS                       R18 R18 K7 ["datum"]
      119 GETTABLEKS                       R18 R18 K8 ["id"]
      121 GETUPVAL                         R19 5
      122 GETTABLEKS                       R19 R19 K9 ["nilId"]
      124 JUMPIFEQ                         R18 R19 ; [+2]
      126 LOADB                            R17 0 +1
      127 LOADB                            R17 1
      128 FASTCALL2K                       ASSERT R17 K19 ; [+4]
      130 LOADK                            R18 K19 ["Highest nil node is not actually a nil node"]
      131 GETIMPORT                        R16 K6 [assert]
      133 CALL                             R16 2 0
      134 GETTABLEKS                       R16 R15 K20 ["set"]
      136 GETTABLE                         R17 R3 R12
      137 CALL                             R16 1 0
      138 GETUPVAL                         R16 10
      139 SETTABLE                         R14 R16 R12
      140 JUMP                             ; [+27]
      141 LOADB                            R14 1
      142 SETTABLE                         R14 R7 R13
      143 GETUPVAL                         R15 10
      144 GETTABLE                         R14 R15 R13
      145 JUMPIFNOTEQKNIL                  R14 ; [+11]
      147 GETIMPORT                        R15 K22 [error]
      149 LOADK                            R16 K23 ["Couldn't find visible node index of old ID that is being replaced (%* being replaced by %*, with a visibleNodeIndex of %*)"]
      150 MOVE                             R18 R13
      151 MOVE                             R19 R12
      152 MOVE                             R20 R14
      153 NAMECALL                         R16 R16 K24 ["format"]
      155 CALL                             R16 4 1
      156 CALL                             R15 1 0
      157 GETUPVAL                         R16 9
      158 GETTABLE                         R15 R16 R14
      159 GETTABLEKS                       R15 R15 K20 ["set"]
      161 GETTABLE                         R16 R3 R12
      162 CALL                             R15 1 0
      163 GETUPVAL                         R15 10
      164 LOADNIL                          R16
      165 SETTABLE                         R16 R15 R13
      166 GETUPVAL                         R15 10
      167 SETTABLE                         R14 R15 R12
      168 FORGLOOP                         R8 2 ; [-98]
      170 MOVE                             R8 R5
      171 LOADNIL                          R9
      172 LOADNIL                          R10
      173 FORGPREP                         R8
      174 GETUPVAL                         R13 5
      175 GETTABLEKS                       R13 R13 K9 ["nilId"]
      177 JUMPIFEQ                         R12 R13 ; [+36]
      179 GETTABLE                         R13 R7 R12
      180 JUMPIF                           R13 ; [+33]
      181 GETUPVAL                         R14 10
      182 GETTABLE                         R13 R14 R12
      183 JUMPIFNOTEQKNIL                  R13 ; [+14]
      185 GETIMPORT                        R14 K22 [error]
      187 LOADK                            R15 K25 ["Couldn't find visible node index of old ID that is being removed (%*)\ndatumIdToVisibleNodeIndex = %*"]
      188 MOVE                             R17 R12
      189 GETUPVAL                         R18 11
      190 GETUPVAL                         R20 10
      191 NAMECALL                         R18 R18 K26 ["JSONEncode"]
      193 CALL                             R18 2 1
      194 NAMECALL                         R15 R15 K24 ["format"]
      196 CALL                             R15 3 1
      197 CALL                             R14 1 0
      198 GETUPVAL                         R15 9
      199 GETTABLE                         R14 R15 R13
      200 GETTABLEKS                       R14 R14 K20 ["set"]
      202 GETUPVAL                         R15 12
      203 CALL                             R14 1 0
      204 GETUPVAL                         R14 10
      205 LOADNIL                          R15
      206 SETTABLE                         R15 R14 R12
      207 GETUPVAL                         R15 8
      208 FASTCALL2                        TABLE_INSERT R15 R13 ; [+4]
      210 MOVE                             R16 R13
      211 GETIMPORT                        R14 K12 [table.insert]
      213 CALL                             R14 2 0
      214 FORGLOOP                         R8 2 ; [-41]
      216 MOVE                             R8 R6
      217 LOADNIL                          R9
      218 LOADNIL                          R10
      219 FORGPREP                         R8
      220 GETUPVAL                         R14 10
      221 GETTABLE                         R13 R14 R12
      222 JUMPIFNOTEQKNIL                  R13 ; [+2]
      224 LOADB                            R15 0 +1
      225 LOADB                            R15 1
      226 FASTCALL2K                       ASSERT R15 K27 ; [+4]
      228 LOADK                            R16 K27 ["Couldn't find visible node index of ID we already saw"]
      229 GETIMPORT                        R14 K6 [assert]
      231 CALL                             R14 2 0
      232 GETUPVAL                         R15 9
      233 GETTABLE                         R14 R15 R13
      234 GETTABLE                         R15 R3 R12
      235 GETUPVAL                         R16 13
      236 GETTABLEKS                       R17 R14 K17 ["observable"]
      238 GETTABLEKS                       R17 R17 K18 ["get"]
      240 CALL                             R17 0 1
      241 MOVE                             R18 R15
      242 CALL                             R16 2 1
      243 JUMPIF                           R16 ; [+4]
      244 GETTABLEKS                       R16 R14 K20 ["set"]
      246 MOVE                             R17 R15
      247 CALL                             R16 1 0
      248 FORGLOOP                         R8 2 ; [-29]
      250 SETUPVAL                         R2 7
      251 GETUPVAL                         R8 14
      252 CALL                             R8 0 1
      253 JUMPIFNOT                        R8 ; [+73]
      254 GETUPVAL                         R8 9
      255 LOADNIL                          R9
      256 LOADNIL                          R10
      257 FORGPREP                         R8
      258 GETTABLEKS                       R13 R12 K17 ["observable"]
      260 GETTABLEKS                       R13 R13 K18 ["get"]
      262 CALL                             R13 0 1
      263 GETTABLEKS                       R14 R13 K7 ["datum"]
      265 GETTABLEKS                       R14 R14 K8 ["id"]
      267 GETUPVAL                         R15 5
      268 GETTABLEKS                       R15 R15 K9 ["nilId"]
      270 JUMPIFNOTEQ                      R14 R15 ; [+33]
      272 GETUPVAL                         R17 10
      273 GETTABLEKS                       R18 R13 K7 ["datum"]
      275 GETTABLEKS                       R18 R18 K8 ["id"]
      277 GETTABLE                         R16 R17 R18
      278 JUMPIFEQKNIL                     R16 ; [+2]
      280 LOADB                            R15 0 +1
      281 LOADB                            R15 1
      282 FASTCALL2K                       ASSERT R15 K28 ; [+4]
      284 LOADK                            R16 K28 ["datumIdToVisibleNodeIndex[nilId] was not nil"]
      285 GETIMPORT                        R14 K6 [assert]
      287 CALL                             R14 2 0
      288 GETIMPORT                        R16 K30 [table.find]
      290 GETUPVAL                         R17 8
      291 MOVE                             R18 R11
      292 CALL                             R16 2 1
      293 JUMPIFNOTEQKNIL                  R16 ; [+2]
      295 LOADB                            R15 0 +1
      296 LOADB                            R15 1
      297 FASTCALL2K                       ASSERT R15 K31 ; [+4]
      299 LOADK                            R16 K31 ["Couldn't find nil index in nilIndexes"]
      300 GETIMPORT                        R14 K6 [assert]
      302 CALL                             R14 2 0
      303 JUMP                             ; [+21]
      304 GETUPVAL                         R15 10
      305 GETTABLEKS                       R16 R13 K7 ["datum"]
      307 GETTABLEKS                       R16 R16 K8 ["id"]
      309 GETTABLE                         R14 R15 R16
      310 JUMPIFEQ                         R14 R11 ; [+14]
      312 GETIMPORT                        R15 K22 [error]
      314 LOADK                            R16 K32 ["Reported node index of %* is %*, but we found it at %*"]
      315 GETTABLEKS                       R18 R13 K7 ["datum"]
      317 GETTABLEKS                       R18 R18 K8 ["id"]
      319 MOVE                             R19 R14
      320 MOVE                             R20 R11
      321 NAMECALL                         R16 R16 K24 ["format"]
      323 CALL                             R16 4 1
      324 CALL                             R15 1 0
      325 FORGLOOP                         R8 2 ; [-68]
      327 GETUPVAL                         R8 15
      328 GETTABLEKS                       R8 R8 K33 ["setViewingInstances"]
      330 MOVE                             R9 R2
      331 CALL                             R8 1 0
      332 GETUPVAL                         R8 0
      333 JUMPIFNOTEQKS                    R8 K2 ["queued"] ; [+6]
      335 LOADK                            R8 K0 ["idle"]
      336 SETUPVAL                         R8 0
      337 GETUPVAL                         R8 16
      338 CALL                             R8 0 0
      339 RETURN                           R0 0
      340 LOADK                            R8 K0 ["idle"]
      341 SETUPVAL                         R8 0
      342 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_8:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          UPVAL U7
        9 CAPTURE                          UPVAL U8
       10 CAPTURE                          UPVAL U9
       11 MOVE                             R1 R0
       12 CALL                             R1 0 1
       13 NEWTABLE                         R2 0 0
       15 NEWTABLE                         R3 0 0
       17 NEWTABLE                         R4 0 0
       19 NEWTABLE                         R5 0 0
       21 MOVE                             R6 R1
       22 LOADNIL                          R7
       23 LOADNIL                          R8
       24 FORGPREP                         R6
       25 GETTABLEKS                       R11 R10 K0 ["datum"]
       27 GETTABLEKS                       R11 R11 K1 ["id"]
       29 GETUPVAL                         R12 2
       30 GETTABLEKS                       R12 R12 K2 ["nilId"]
       32 JUMPIFNOTEQ                      R11 R12 ; [+9]
       34 FASTCALL2                        TABLE_INSERT R4 R9 ; [+5]
       36 MOVE                             R12 R4
       37 MOVE                             R13 R9
       38 GETIMPORT                        R11 K5 [table.insert]
       40 CALL                             R11 2 0
       41 JUMP                             ; [+15]
       42 GETTABLEKS                       R13 R10 K0 ["datum"]
       44 GETTABLEKS                       R13 R13 K1 ["id"]
       46 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
       48 MOVE                             R12 R5
       49 GETIMPORT                        R11 K5 [table.insert]
       51 CALL                             R11 2 0
       52 GETTABLEKS                       R11 R10 K0 ["datum"]
       54 GETTABLEKS                       R11 R11 K1 ["id"]
       56 SETTABLE                         R9 R3 R11
       57 GETUPVAL                         R11 10
       58 GETTABLEKS                       R11 R11 K6 ["create"]
       60 MOVE                             R12 R10
       61 CALL                             R11 1 2
       62 DUPTABLE                         R13 K9 [{"observable", "set"}]
       63 SETTABLEKS                       R11 R13 K7 ["observable"]
       65 SETTABLEKS                       R12 R13 K8 ["set"]
       67 SETTABLE                         R13 R2 R9
       68 FORGLOOP                         R6 2 ; [-44]
       70 GETUPVAL                         R6 0
       71 GETTABLEKS                       R6 R6 K10 ["setViewingInstances"]
       73 MOVE                             R7 R5
       74 CALL                             R6 1 0
       75 GETUPVAL                         R6 11
       76 GETUPVAL                         R7 12
       77 MOVE                             R8 R2
       78 DUPCLOSURE                       R9 K11 [PROTO_5]
       79 CALL                             R7 2 -1
       80 CALL                             R6 -1 0
       81 LOADK                            R6 K12 ["idle"]
       82 NEWCLOSURE                       R7 P2
       83 CAPTURE                          REF R6
       84 CAPTURE                          UPVAL U13
       85 CAPTURE                          UPVAL U14
       86 CAPTURE                          VAL R0
       87 CAPTURE                          UPVAL U4
       88 CAPTURE                          UPVAL U2
       89 CAPTURE                          UPVAL U15
       90 CAPTURE                          REF R5
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R2
       93 CAPTURE                          VAL R3
       94 CAPTURE                          UPVAL U16
       95 CAPTURE                          UPVAL U6
       96 CAPTURE                          UPVAL U17
       97 CAPTURE                          UPVAL U18
       98 CAPTURE                          UPVAL U0
       99 CAPTURE                          VAL R7
      100 NEWTABLE                         R8 0 5
      102 GETUPVAL                         R9 0
      103 GETTABLEKS                       R9 R9 K13 ["hoveredObservable"]
      105 GETTABLEKS                       R9 R9 K14 ["changedSignal"]
      107 MOVE                             R11 R7
      108 NAMECALL                         R9 R9 K15 ["Connect"]
      110 CALL                             R9 2 1
      111 GETUPVAL                         R10 0
      112 GETTABLEKS                       R10 R10 K16 ["focusedRootObservable"]
      114 GETTABLEKS                       R10 R10 K14 ["changedSignal"]
      116 MOVE                             R12 R7
      117 NAMECALL                         R10 R10 K15 ["Connect"]
      119 CALL                             R10 2 1
      120 GETUPVAL                         R11 0
      121 GETTABLEKS                       R11 R11 K17 ["selectedIdsObservable"]
      123 GETTABLEKS                       R11 R11 K14 ["changedSignal"]
      125 MOVE                             R13 R7
      126 NAMECALL                         R11 R11 K15 ["Connect"]
      128 CALL                             R11 2 1
      129 GETUPVAL                         R12 0
      130 GETTABLEKS                       R12 R12 K18 ["selectedWithinIdsObservable"]
      132 GETTABLEKS                       R12 R12 K14 ["changedSignal"]
      134 MOVE                             R14 R7
      135 NAMECALL                         R12 R12 K15 ["Connect"]
      137 CALL                             R12 2 1
      138 GETUPVAL                         R13 1
      139 GETTABLEKS                       R13 R13 K14 ["changedSignal"]
      141 MOVE                             R15 R7
      142 NAMECALL                         R13 R13 K15 ["Connect"]
      144 CALL                             R13 2 -1
      145 SETLIST                          R8 R9 -1 [1]
      147 MOVE                             R10 R8
      148 GETUPVAL                         R11 0
      149 GETTABLEKS                       R11 R11 K19 ["pinsUpdatedSignal"]
      151 MOVE                             R13 R7
      152 NAMECALL                         R11 R11 K15 ["Connect"]
      154 CALL                             R11 2 -1
      155 FASTCALL                         TABLE_INSERT ; [+2]
      156 GETIMPORT                        R9 K5 [table.insert]
      158 CALL                             R9 -1 0
      159 NEWCLOSURE                       R9 P3
      160 CAPTURE                          VAL R8
      161 CLOSEUPVALS                      R5
      162 RETURN                           R9 1

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["useContext"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["AnalyticsContext"]
        6 CALL                             R3 1 1
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K0 ["useContext"]
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K2 ["Context"]
       13 CALL                             R4 1 1
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K3 ["useState"]
       17 NEWTABLE                         R6 0 0
       19 CALL                             R5 1 2
       20 GETUPVAL                         R10 3
       21 GETTABLEKS                       R10 R10 K4 ["explorerRowHeight"]
       23 DIV                              R9 R1 R10
       24 FASTCALL1                        MATH_CEIL R9 ; [+2]
       25 GETIMPORT                        R8 K7 [math.ceil]
       27 CALL                             R8 1 1
       28 GETTABLEKS                       R10 R4 K9 ["extraNodes"]
       30 MULK                             R9 R10 K8 [2]
       31 ADD                              R7 R8 R9
       32 GETUPVAL                         R8 0
       33 GETTABLEKS                       R8 R8 K10 ["useEffect"]
       35 NEWCLOSURE                       R9 P0
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R2
       38 CAPTURE                          UPVAL U3
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R7
       41 CAPTURE                          UPVAL U4
       42 CAPTURE                          UPVAL U5
       43 CAPTURE                          UPVAL U6
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          UPVAL U8
       46 CAPTURE                          UPVAL U9
       47 CAPTURE                          VAL R6
       48 CAPTURE                          UPVAL U10
       49 CAPTURE                          VAL R3
       50 CAPTURE                          UPVAL U11
       51 CAPTURE                          UPVAL U12
       52 CAPTURE                          UPVAL U13
       53 CAPTURE                          UPVAL U14
       54 CAPTURE                          UPVAL U15
       55 NEWTABLE                         R10 0 7
       57 MOVE                             R11 R7
       58 MOVE                             R12 R2
       59 GETTABLEKS                       R13 R0 K11 ["hoveredObservable"]
       61 GETTABLEKS                       R14 R0 K12 ["focusedRootObservable"]
       63 GETTABLEKS                       R15 R0 K13 ["selectedIdsObservable"]
       65 GETTABLEKS                       R16 R0 K14 ["setViewingInstances"]
       67 GETTABLEKS                       R17 R3 K15 ["logCounter"]
       69 SETLIST                          R10 R11 7 [1]
       71 CALL                             R8 2 0
       72 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["TextService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Explorer"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["Analytics"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K13 ["Util"]
       30 GETTABLEKS                       R5 R5 K14 ["Constants"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R2 K13 ["Util"]
       37 GETTABLEKS                       R6 R6 K15 ["ExplorerNodeChildrenMutable"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R2 K13 ["Util"]
       44 GETTABLEKS                       R7 R7 K16 ["Observable"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K10 [require]
       49 GETTABLEKS                       R8 R2 K11 ["Parent"]
       51 GETTABLEKS                       R8 R8 K17 ["React"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K10 [require]
       56 GETTABLEKS                       R9 R2 K18 ["RpcTypes"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K10 [require]
       61 GETTABLEKS                       R10 R2 K19 ["Types"]
       63 CALL                             R9 1 1
       64 GETIMPORT                        R10 K10 [require]
       66 GETTABLEKS                       R11 R2 K20 ["Components"]
       68 GETTABLEKS                       R11 R11 K21 ["Contexts"]
       70 GETTABLEKS                       R11 R11 K22 ["VirtualizedListContext"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K10 [require]
       75 GETTABLEKS                       R12 R2 K13 ["Util"]
       77 GETTABLEKS                       R12 R12 K23 ["deepEqual"]
       79 CALL                             R11 1 1
       80 GETIMPORT                        R12 K10 [require]
       82 GETTABLEKS                       R13 R2 K13 ["Util"]
       84 GETTABLEKS                       R13 R13 K24 ["diffArray"]
       86 CALL                             R12 1 1
       87 GETIMPORT                        R13 K10 [require]
       89 GETTABLEKS                       R14 R2 K13 ["Util"]
       91 GETTABLEKS                       R14 R14 K25 ["getExplorerNodeDepth"]
       93 CALL                             R13 1 1
       94 GETIMPORT                        R14 K10 [require]
       96 GETTABLEKS                       R15 R2 K26 ["Flags"]
       98 GETTABLEKS                       R15 R15 K27 ["getFFlagDebugExplorerExpensiveSanityChecking"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K10 [require]
      103 GETTABLEKS                       R16 R2 K13 ["Util"]
      105 GETTABLEKS                       R16 R16 K28 ["mapValues"]
      107 CALL                             R15 1 1
      108 GETIMPORT                        R16 K10 [require]
      110 GETTABLEKS                       R17 R2 K13 ["Util"]
      112 GETTABLEKS                       R17 R17 K29 ["profile"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K32 [table.freeze]
      117 DUPTABLE                         R18 K42 [{["datum"], ["uiState"], ["depth"] = 0, ["isSelectedWithin"] = False, ["isStreamingIn"] = False, ["yPixels"] = -1000}]
      118 GETIMPORT                        R19 K32 [table.freeze]
      120 DUPTABLE                         R20 K49 [{["id"], ["name"] = "", ["className"] = "Folder", ["hasChildren"] = False}]
      121 GETTABLEKS                       R21 R4 K50 ["nilId"]
      123 SETTABLEKS                       R21 R20 K43 ["id"]
      125 CALL                             R19 1 1
      126 SETTABLEKS                       R19 R18 K33 ["datum"]
      128 GETIMPORT                        R19 K32 [table.freeze]
      130 DUPTABLE                         R20 K54 [{["isExpanded"] = False, ["textWidth"] = -1}]
      131 CALL                             R19 1 1
      132 SETTABLEKS                       R19 R18 K34 ["uiState"]
      134 CALL                             R17 1 1
      135 DUPTABLE                         R18 K63 [{["eventName"] = "LuaExplorerUpdateObservablesRecursive", ["backends"], ["throttlingPercentage"], ["lastUpdated"] = "2025-06-25", ["description"] = "Tracks times updateObservables() is called recursively"}]
      136 NEWTABLE                         R19 0 1
      138 LOADK                            R20 K64 ["RobloxTelemetryCounter"]
      139 SETLIST                          R19 R20 1 [1]
      141 SETTABLEKS                       R19 R18 K57 ["backends"]
      143 GETIMPORT                        R19 K1 [game]
      145 LOADK                            R21 K65 ["LuaExplorerUpdateObservablesRecursiveThrottlingHundredths"]
      146 LOADN                            R22 10000
      147 NAMECALL                         R19 R19 K66 ["DefineFastInt"]
      149 CALL                             R19 3 1
      150 SETTABLEKS                       R19 R18 K58 ["throttlingPercentage"]
      152 NEWTABLE                         R19 0 0
      154 DUPCLOSURE                       R20 K67 [PROTO_9]
      155 CAPTURE                          VAL R7
      156 CAPTURE                          VAL R3
      157 CAPTURE                          VAL R10
      158 CAPTURE                          VAL R4
      159 CAPTURE                          VAL R5
      160 CAPTURE                          VAL R17
      161 CAPTURE                          VAL R19
      162 CAPTURE                          VAL R1
      163 CAPTURE                          VAL R13
      164 CAPTURE                          VAL R6
      165 CAPTURE                          VAL R15
      166 CAPTURE                          VAL R18
      167 CAPTURE                          VAL R12
      168 CAPTURE                          VAL R0
      169 CAPTURE                          VAL R11
      170 CAPTURE                          VAL R14
      171 MOVE                             R21 R16
      172 MOVE                             R22 R20
      173 CALL                             R21 1 -1
      174 RETURN                           R21 -1
