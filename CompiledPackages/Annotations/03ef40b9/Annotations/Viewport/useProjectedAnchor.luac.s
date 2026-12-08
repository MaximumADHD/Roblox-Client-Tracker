PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETTABLEKS                       R1 R0 K1 ["AbsoluteSize"]
        6 JUMP                             ; [+2]
        7 GETIMPORT                        R1 K4 [Vector2.zero]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 JUMPIFNOT                        R0 ; [+30]
       13 JUMPIFNOT                        R2 ; [+29]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K5 ["Padding"]
       17 GETTABLEKS                       R4 R4 K6 ["Small"]
       19 GETTABLEKS                       R7 R1 K7 ["Y"]
       21 GETTABLEKS                       R9 R2 K8 ["AbsolutePosition"]
       23 GETTABLEKS                       R9 R9 K7 ["Y"]
       25 GETTABLEKS                       R10 R0 K8 ["AbsolutePosition"]
       27 GETTABLEKS                       R10 R10 K7 ["Y"]
       29 SUB                              R8 R9 R10
       30 SUB                              R6 R7 R8
       31 GETUPVAL                         R7 2
       32 GETTABLEKS                       R7 R7 K9 ["Gap"]
       34 GETTABLEKS                       R7 R7 K10 ["Medium"]
       36 ADD                              R5 R6 R7
       37 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
       39 GETIMPORT                        R3 K13 [math.max]
       41 CALL                             R3 2 1
       42 JUMP                             ; [+5]
       43 GETUPVAL                         R3 2
       44 GETTABLEKS                       R3 R3 K5 ["Padding"]
       46 GETTABLEKS                       R3 R3 K6 ["Small"]
       48 GETIMPORT                        R4 K4 [Vector2.zero]
       50 LOADB                            R5 1
       51 GETUPVAL                         R6 3
       52 GETTABLEKS                       R6 R6 K14 ["kind"]
       54 JUMPIFNOTEQKS                    R6 K15 ["world"] ; [+51]
       56 GETUPVAL                         R6 4
       57 GETTABLEKS                       R6 R6 K16 ["CurrentCamera"]
       59 LOADB                            R5 0
       60 JUMPIFNOT                        R6 ; [+124]
       61 GETUPVAL                         R9 5
       62 GETUPVAL                         R10 3
       63 CALL                             R9 1 -1
       64 NAMECALL                         R7 R6 K17 ["WorldToViewportPoint"]
       66 CALL                             R7 -1 2
       67 GETIMPORT                        R9 K19 [Vector2.new]
       69 GETTABLEKS                       R10 R7 K20 ["X"]
       71 GETTABLEKS                       R11 R7 K7 ["Y"]
       73 CALL                             R9 2 1
       74 MOVE                             R4 R9
       75 MOVE                             R9 R8
       76 JUMPIFNOT                        R9 ; [+27]
       77 LOADB                            R9 0
       78 GETTABLEKS                       R10 R4 K20 ["X"]
       80 LOADN                            R11 0
       81 JUMPIFNOTLE                      R11 R10 ; [+22]
       83 LOADB                            R9 0
       84 GETTABLEKS                       R10 R4 K7 ["Y"]
       86 LOADN                            R11 0
       87 JUMPIFNOTLE                      R11 R10 ; [+16]
       89 LOADB                            R9 0
       90 GETTABLEKS                       R10 R4 K20 ["X"]
       92 GETTABLEKS                       R11 R1 K20 ["X"]
       94 JUMPIFNOTLE                      R10 R11 ; [+9]
       96 GETTABLEKS                       R10 R4 K7 ["Y"]
       98 GETTABLEKS                       R11 R1 K7 ["Y"]
      100 JUMPIFLE                         R10 R11 ; [+2]
      102 LOADB                            R9 0 +1
      103 LOADB                            R9 1
      104 MOVE                             R5 R9
      105 JUMP                             ; [+79]
      106 GETUPVAL                         R7 3
      107 GETTABLEKS                       R7 R7 K21 ["viewportSize"]
      109 JUMPIFNOT                        R7 ; [+9]
      110 GETUPVAL                         R8 3
      111 GETTABLEKS                       R8 R8 K22 ["position"]
      113 GETUPVAL                         R9 3
      114 GETTABLEKS                       R9 R9 K21 ["viewportSize"]
      116 DIV                              R7 R8 R9
      117 MUL                              R6 R7 R1
      118 JUMP                             ; [+3]
      119 GETUPVAL                         R6 3
      120 GETTABLEKS                       R6 R6 K22 ["position"]
      122 GETIMPORT                        R7 K19 [Vector2.new]
      124 GETTABLEKS                       R9 R6 K20 ["X"]
      126 GETUPVAL                         R10 2
      127 GETTABLEKS                       R10 R10 K5 ["Padding"]
      129 GETTABLEKS                       R10 R10 K6 ["Small"]
      131 GETUPVAL                         R12 2
      132 GETTABLEKS                       R12 R12 K5 ["Padding"]
      134 GETTABLEKS                       R12 R12 K6 ["Small"]
      136 GETTABLEKS                       R15 R1 K20 ["X"]
      138 GETUPVAL                         R16 6
      139 SUB                              R14 R15 R16
      140 GETUPVAL                         R15 2
      141 GETTABLEKS                       R15 R15 K5 ["Padding"]
      143 GETTABLEKS                       R15 R15 K6 ["Small"]
      145 SUB                              R13 R14 R15
      146 FASTCALL2                        MATH_MAX R12 R13 ; [+3]
      148 GETIMPORT                        R11 K13 [math.max]
      150 CALL                             R11 2 1
      151 FASTCALL                         MATH_CLAMP ; [+2]
      152 GETIMPORT                        R8 K24 [math.clamp]
      154 CALL                             R8 3 1
      155 GETTABLEKS                       R10 R6 K7 ["Y"]
      157 GETUPVAL                         R12 6
      158 GETUPVAL                         R13 2
      159 GETTABLEKS                       R13 R13 K5 ["Padding"]
      161 GETTABLEKS                       R13 R13 K6 ["Small"]
      163 ADD                              R11 R12 R13
      164 GETUPVAL                         R14 6
      165 GETUPVAL                         R15 2
      166 GETTABLEKS                       R15 R15 K5 ["Padding"]
      168 GETTABLEKS                       R15 R15 K6 ["Small"]
      170 ADD                              R13 R14 R15
      171 GETTABLEKS                       R15 R1 K7 ["Y"]
      173 SUB                              R14 R15 R3
      174 FASTCALL2                        MATH_MAX R13 R14 ; [+3]
      176 GETIMPORT                        R12 K13 [math.max]
      178 CALL                             R12 2 1
      179 FASTCALL                         MATH_CLAMP ; [+2]
      180 GETIMPORT                        R9 K24 [math.clamp]
      182 CALL                             R9 3 1
      183 CALL                             R7 2 1
      184 MOVE                             R4 R7
      185 GETUPVAL                         R7 7
      186 GETTABLEKS                       R7 R7 K0 ["current"]
      188 JUMPIFNOT                        R7 ; [+8]
      189 GETUPVAL                         R6 7
      190 GETTABLEKS                       R6 R6 K0 ["current"]
      192 GETTABLEKS                       R6 R6 K1 ["AbsoluteSize"]
      194 GETTABLEKS                       R6 R6 K7 ["Y"]
      196 JUMP                             ; [+1]
      197 LOADN                            R6 0
      198 GETUPVAL                         R7 8
      199 MOVE                             R8 R4
      200 MOVE                             R9 R1
      201 MOVE                             R10 R6
      202 DUPTABLE                         R11 K31 [{["markerSize"], ["gap"], ["inset"], ["maxWidth"] = 360, ["bottomInset"]}]
      203 GETUPVAL                         R12 6
      204 SETTABLEKS                       R12 R11 K25 ["markerSize"]
      206 GETUPVAL                         R12 2
      207 GETTABLEKS                       R12 R12 K9 ["Gap"]
      209 GETTABLEKS                       R12 R12 K10 ["Medium"]
      211 SETTABLEKS                       R12 R11 K26 ["gap"]
      213 GETUPVAL                         R12 2
      214 GETTABLEKS                       R12 R12 K5 ["Padding"]
      216 GETTABLEKS                       R12 R12 K6 ["Small"]
      218 SETTABLEKS                       R12 R11 K27 ["inset"]
      220 SETTABLEKS                       R3 R11 K30 ["bottomInset"]
      222 CALL                             R7 4 1
      223 GETTABLEKS                       R8 R7 K32 ["composer"]
      225 JUMPIF                           R5 ; [+37]
      226 GETIMPORT                        R9 K19 [Vector2.new]
      228 GETTABLEKS                       R12 R1 K20 ["X"]
      230 GETTABLEKS                       R13 R7 K34 ["width"]
      232 SUB                              R11 R12 R13
      233 DIVK                             R10 R11 K33 [2]
      234 GETTABLEKS                       R14 R1 K7 ["Y"]
      236 SUB                              R13 R14 R6
      237 DIVK                             R12 R13 K33 [2]
      238 GETUPVAL                         R13 2
      239 GETTABLEKS                       R13 R13 K5 ["Padding"]
      241 GETTABLEKS                       R13 R13 K6 ["Small"]
      243 GETUPVAL                         R15 2
      244 GETTABLEKS                       R15 R15 K5 ["Padding"]
      246 GETTABLEKS                       R15 R15 K6 ["Small"]
      248 GETTABLEKS                       R18 R1 K7 ["Y"]
      250 SUB                              R17 R18 R6
      251 SUB                              R16 R17 R3
      252 FASTCALL2                        MATH_MAX R15 R16 ; [+3]
      254 GETIMPORT                        R14 K13 [math.max]
      256 CALL                             R14 2 1
      257 FASTCALL                         MATH_CLAMP ; [+2]
      258 GETIMPORT                        R11 K24 [math.clamp]
      260 CALL                             R11 3 1
      261 CALL                             R9 2 1
      262 MOVE                             R8 R9
      263 DUPTABLE                         R9 K38 [{"point", "composer", "width", "visible", "composerVisible"}]
      264 SETTABLEKS                       R4 R9 K35 ["point"]
      266 SETTABLEKS                       R8 R9 K32 ["composer"]
      268 GETTABLEKS                       R10 R7 K34 ["width"]
      270 SETTABLEKS                       R10 R9 K34 ["width"]
      272 SETTABLEKS                       R5 R9 K36 ["visible"]
      274 LOADB                            R10 0
      275 LOADN                            R11 0
      276 JUMPIFNOTLT                      R11 R6 ; [+8]
      278 GETTABLEKS                       R11 R7 K34 ["width"]
      280 LOADN                            R12 0
      281 JUMPIFLT                         R12 R11 ; [+2]
      283 LOADB                            R10 0 +1
      284 LOADB                            R10 1
      285 SETTABLEKS                       R10 R9 K37 ["composerVisible"]
      287 RETURN                           R9 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 NAMECALL                         R1 R1 K0 ["getValue"]
        5 CALL                             R1 1 1
        6 GETTABLEKS                       R2 R0 K1 ["point"]
        8 GETTABLEKS                       R3 R1 K1 ["point"]
       10 JUMPIFNOTEQ                      R2 R3 ; [+25]
       12 GETTABLEKS                       R2 R0 K2 ["composer"]
       14 GETTABLEKS                       R3 R1 K2 ["composer"]
       16 JUMPIFNOTEQ                      R2 R3 ; [+19]
       18 GETTABLEKS                       R2 R0 K3 ["width"]
       20 GETTABLEKS                       R3 R1 K3 ["width"]
       22 JUMPIFNOTEQ                      R2 R3 ; [+13]
       24 GETTABLEKS                       R2 R0 K4 ["visible"]
       26 GETTABLEKS                       R3 R1 K4 ["visible"]
       28 JUMPIFNOTEQ                      R2 R3 ; [+7]
       30 GETTABLEKS                       R2 R0 K5 ["composerVisible"]
       32 GETTABLEKS                       R3 R1 K5 ["composerVisible"]
       34 JUMPIFEQ                         R2 R3 ; [+4]
       36 GETUPVAL                         R2 2
       37 MOVE                             R3 R0
       38 CALL                             R2 1 0
       39 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 2
       11 JUMPIFNOT                        R0 ; [+4]
       12 GETUPVAL                         R0 2
       13 NAMECALL                         R0 R0 K0 ["Disconnect"]
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 MOVE                             R1 R0
        5 CALL                             R1 0 0
        6 GETUPVAL                         R1 3
        7 GETTABLEKS                       R1 R1 K0 ["RenderStepped"]
        9 MOVE                             R3 R0
       10 NAMECALL                         R1 R1 K1 ["Connect"]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R3 4
       14 GETTABLEKS                       R3 R3 K2 ["current"]
       16 JUMPIFNOT                        R3 ; [+12]
       17 GETUPVAL                         R2 4
       18 GETTABLEKS                       R2 R2 K2 ["current"]
       20 LOADK                            R4 K3 ["AbsoluteSize"]
       21 NAMECALL                         R2 R2 K4 ["GetPropertyChangedSignal"]
       23 CALL                             R2 2 1
       24 MOVE                             R4 R0
       25 NAMECALL                         R2 R2 K1 ["Connect"]
       27 CALL                             R2 2 1
       28 JUMP                             ; [+1]
       29 LOADNIL                          R2
       30 GETUPVAL                         R4 5
       31 GETTABLEKS                       R4 R4 K2 ["current"]
       33 JUMPIFNOT                        R4 ; [+12]
       34 GETUPVAL                         R3 5
       35 GETTABLEKS                       R3 R3 K2 ["current"]
       37 LOADK                            R5 K3 ["AbsoluteSize"]
       38 NAMECALL                         R3 R3 K4 ["GetPropertyChangedSignal"]
       40 CALL                             R3 2 1
       41 MOVE                             R5 R0
       42 NAMECALL                         R3 R3 K1 ["Connect"]
       44 CALL                             R3 2 1
       45 JUMP                             ; [+1]
       46 LOADNIL                          R3
       47 NEWCLOSURE                       R4 P1
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R3
       51 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Hooks"]
        3 GETTABLEKS                       R3 R3 K1 ["useTokens"]
        5 CALL                             R3 0 1
        6 GETTABLEKS                       R4 R3 K2 ["Size"]
        8 GETTABLEKS                       R4 R4 K3 ["Size_800"]
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K4 ["useRef"]
       13 LOADNIL                          R6
       14 CALL                             R5 1 1
       15 GETUPVAL                         R6 1
       16 GETTABLEKS                       R6 R6 K4 ["useRef"]
       18 LOADNIL                          R7
       19 CALL                             R6 1 1
       20 OR                               R7 R2 R6
       21 GETUPVAL                         R8 1
       22 GETTABLEKS                       R8 R8 K5 ["useCallback"]
       24 NEWCLOSURE                       R9 P0
       25 CAPTURE                          VAL R5
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R3
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R7
       33 CAPTURE                          UPVAL U4
       34 NEWTABLE                         R10 0 5
       36 MOVE                             R11 R0
       37 MOVE                             R12 R1
       38 MOVE                             R13 R7
       39 MOVE                             R14 R3
       40 MOVE                             R15 R4
       41 SETLIST                          R10 R11 5 [1]
       43 CALL                             R8 2 1
       44 GETUPVAL                         R9 1
       45 GETTABLEKS                       R9 R9 K6 ["useBinding"]
       47 MOVE                             R10 R8
       48 CALL                             R10 0 -1
       49 CALL                             R9 -1 2
       50 GETUPVAL                         R11 1
       51 GETTABLEKS                       R11 R11 K7 ["useEffect"]
       53 NEWCLOSURE                       R12 P1
       54 CAPTURE                          VAL R8
       55 CAPTURE                          VAL R9
       56 CAPTURE                          VAL R10
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R7
       60 NEWTABLE                         R13 0 3
       62 MOVE                             R14 R8
       63 MOVE                             R15 R9
       64 MOVE                             R16 R10
       65 SETLIST                          R13 R14 3 [1]
       67 CALL                             R11 2 0
       68 MOVE                             R11 R9
       69 MOVE                             R12 R5
       70 MOVE                             R13 R7
       71 MOVE                             R14 R4
       72 RETURN                           R11 4

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["Workspace"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["Annotations"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Parent"]
       23 GETTABLEKS                       R4 R4 K12 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K11 ["Parent"]
       30 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R2 K14 ["Viewport"]
       37 GETTABLEKS                       R6 R6 K15 ["Types"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R2 K14 ["Viewport"]
       44 GETTABLEKS                       R7 R7 K16 ["resolveWorldPosition"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K10 [require]
       49 GETTABLEKS                       R8 R2 K14 ["Viewport"]
       51 GETTABLEKS                       R8 R8 K17 ["ComposerPlacement"]
       53 CALL                             R7 1 1
       54 DUPCLOSURE                       R8 K18 [PROTO_4]
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R7
       60 CAPTURE                          VAL R0
       61 RETURN                           R8 1
