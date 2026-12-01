PROTO_0:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+4]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R1 2
        7 JUMPIFNOTEQ                      R1 R0 ; [+8]
        9 GETUPVAL                         R2 3
       10 LOADNIL                          R3
       11 CALL                             R2 1 0
       12 GETUPVAL                         R2 4
       13 LOADB                            R3 0
       14 CALL                             R2 1 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R2 3
       17 MOVE                             R3 R0
       18 CALL                             R2 1 0
       19 GETUPVAL                         R2 4
       20 LOADB                            R3 1
       21 CALL                             R2 1 0
       22 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+4]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 JUMP                             ; [+1]
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R3 0
        8 JUMPIFNOT                        R3 ; [+4]
        9 GETUPVAL                         R2 3
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 JUMP                             ; [+1]
       13 GETUPVAL                         R2 4
       14 JUMPIFNOT                        R1 ; [+5]
       15 JUMPIFEQ                         R2 R0 ; [+4]
       17 GETUPVAL                         R3 5
       18 MOVE                             R4 R0
       19 CALL                             R3 1 0
       20 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADB                            R1 0
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["join"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["wrap"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["Plugin"]
        9 NAMECALL                         R2 R2 K3 ["GetUri"]
       11 CALL                             R2 1 -1
       12 CALL                             R1 -1 1
       13 DUPTABLE                         R2 K8 [{["Category"] = "Widgets", ["ItemId"] = "SystemMenu"}]
       14 CALL                             R0 2 -1
       15 RETURN                           R0 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["barWidth"]
        2 GETTABLEKS                       R2 R0 K1 ["menuWidth"]
        4 GETTABLEKS                       R3 R0 K2 ["titleWidth"]
        6 GETTABLEKS                       R4 R0 K3 ["rightPadding"]
        8 GETTABLEKS                       R4 R4 K4 ["X"]
       10 GETTABLEKS                       R4 R4 K5 ["Offset"]
       12 FASTCALL2                        MATH_MAX R2 R4 ; [+5]
       14 MOVE                             R6 R2
       15 MOVE                             R7 R4
       16 GETIMPORT                        R5 K8 [math.max]
       18 CALL                             R5 2 1
       19 SUB                              R8 R1 R2
       20 SUB                              R7 R8 R3
       21 FASTCALL3                        MATH_CLAMP R7 R4 R5
       23 MOVE                             R8 R4
       24 MOVE                             R9 R5
       25 GETIMPORT                        R6 K10 [math.clamp]
       27 CALL                             R6 3 1
       28 GETIMPORT                        R7 K13 [UDim2.fromOffset]
       30 MOVE                             R8 R6
       31 LOADN                            R9 0
       32 CALL                             R7 2 -1
       33 RETURN                           R7 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R3 R0 K0 ["AbsoluteSize"]
        7 GETTABLEKS                       R3 R3 K1 ["X"]
        9 CALL                             R2 1 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+16]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R5 R0 K1 ["AbsolutePosition"]
        7 GETTABLEKS                       R5 R5 K2 ["X"]
        9 GETTABLEKS                       R6 R0 K3 ["AbsoluteSize"]
       11 GETTABLEKS                       R6 R6 K2 ["X"]
       13 ADD                              R4 R5 R6
       14 GETTABLEKS                       R5 R1 K1 ["AbsolutePosition"]
       16 GETTABLEKS                       R5 R5 K2 ["X"]
       18 SUB                              R3 R4 R5
       19 CALL                             R2 1 0
       20 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["Plugin"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R3 R0 K0 ["Plugin"]
        7 CALL                             R2 1 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K1 ["useState"]
       11 LOADNIL                          R4
       12 CALL                             R3 1 2
       13 GETUPVAL                         R5 2
       14 GETTABLEKS                       R5 R5 K1 ["useState"]
       16 LOADB                            R6 0
       17 CALL                             R5 1 2
       18 GETUPVAL                         R7 3
       19 CALL                             R7 0 1
       20 GETUPVAL                         R8 4
       21 CALL                             R8 0 1
       22 GETUPVAL                         R9 2
       23 GETTABLEKS                       R9 R9 K2 ["useRef"]
       25 MOVE                             R10 R3
       26 CALL                             R9 1 1
       27 SETTABLEKS                       R3 R9 K3 ["current"]
       29 GETUPVAL                         R10 2
       30 GETTABLEKS                       R10 R10 K2 ["useRef"]
       32 MOVE                             R11 R5
       33 CALL                             R10 1 1
       34 SETTABLEKS                       R5 R10 K3 ["current"]
       36 GETUPVAL                         R11 2
       37 GETTABLEKS                       R11 R11 K4 ["useCallback"]
       39 NEWCLOSURE                       R12 P0
       40 CAPTURE                          VAL R8
       41 CAPTURE                          VAL R9
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R6
       45 JUMPIFNOT                        R8 ; [+3]
       46 NEWTABLE                         R13 0 0
       48 JUMP                             ; [+5]
       49 NEWTABLE                         R13 0 1
       51 MOVE                             R14 R3
       52 SETLIST                          R13 R14 1 [1]
       54 CALL                             R11 2 1
       55 GETUPVAL                         R12 2
       56 GETTABLEKS                       R12 R12 K4 ["useCallback"]
       58 NEWCLOSURE                       R13 P1
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R10
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R9
       63 CAPTURE                          VAL R3
       64 CAPTURE                          VAL R4
       65 JUMPIFNOT                        R8 ; [+3]
       66 NEWTABLE                         R14 0 0
       68 JUMP                             ; [+6]
       69 NEWTABLE                         R14 0 2
       71 MOVE                             R15 R5
       72 MOVE                             R16 R3
       73 SETLIST                          R14 R15 2 [1]
       75 CALL                             R12 2 1
       76 GETUPVAL                         R13 2
       77 GETTABLEKS                       R13 R13 K4 ["useCallback"]
       79 NEWCLOSURE                       R14 P2
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R6
       82 NEWTABLE                         R15 0 0
       84 CALL                             R13 2 1
       85 GETUPVAL                         R14 2
       86 GETTABLEKS                       R14 R14 K5 ["useMemo"]
       88 NEWCLOSURE                       R15 P3
       89 CAPTURE                          UPVAL U5
       90 CAPTURE                          VAL R0
       91 NEWTABLE                         R16 0 1
       93 GETTABLEKS                       R17 R0 K0 ["Plugin"]
       95 SETLIST                          R16 R17 1 [1]
       97 CALL                             R14 2 1
       98 GETUPVAL                         R15 6
       99 GETTABLEKS                       R16 R0 K0 ["Plugin"]
      101 CALL                             R15 1 4
      102 GETUPVAL                         R19 2
      103 GETTABLEKS                       R19 R19 K2 ["useRef"]
      105 LOADNIL                          R20
      106 CALL                             R19 1 1
      107 GETUPVAL                         R20 7
      108 MOVE                             R21 R19
      109 GETTABLEKS                       R22 R0 K6 ["OnUncoveredRectsChange"]
      111 CALL                             R20 2 0
      112 GETUPVAL                         R20 2
      113 GETTABLEKS                       R20 R20 K7 ["useBinding"]
      115 LOADN                            R21 0
      116 CALL                             R20 1 2
      117 GETUPVAL                         R22 2
      118 GETTABLEKS                       R22 R22 K7 ["useBinding"]
      120 LOADN                            R23 0
      121 CALL                             R22 1 2
      122 GETUPVAL                         R24 2
      123 GETTABLEKS                       R24 R24 K7 ["useBinding"]
      125 LOADN                            R25 0
      126 CALL                             R24 1 2
      127 GETUPVAL                         R26 2
      128 GETTABLEKS                       R26 R26 K8 ["joinBindings"]
      130 DUPTABLE                         R27 K13 [{"barWidth", "menuWidth", "titleWidth", "rightPadding"}]
      131 SETTABLEKS                       R20 R27 K9 ["barWidth"]
      133 SETTABLEKS                       R22 R27 K10 ["menuWidth"]
      135 SETTABLEKS                       R24 R27 K11 ["titleWidth"]
      137 SETTABLEKS                       R16 R27 K12 ["rightPadding"]
      139 CALL                             R26 1 1
      140 DUPCLOSURE                       R28 K14 [PROTO_4]
      141 NAMECALL                         R26 R26 K15 ["map"]
      143 CALL                             R26 2 1
      144 GETUPVAL                         R27 2
      145 GETTABLEKS                       R27 R27 K4 ["useCallback"]
      147 NEWCLOSURE                       R28 P5
      148 CAPTURE                          VAL R18
      149 CAPTURE                          VAL R21
      150 NEWTABLE                         R29 0 2
      152 MOVE                             R30 R18
      153 MOVE                             R31 R21
      154 SETLIST                          R29 R30 2 [1]
      156 CALL                             R27 2 1
      157 GETUPVAL                         R28 2
      158 GETTABLEKS                       R28 R28 K4 ["useCallback"]
      160 NEWCLOSURE                       R29 P6
      161 CAPTURE                          VAL R19
      162 CAPTURE                          VAL R23
      163 NEWTABLE                         R30 0 1
      165 MOVE                             R31 R23
      166 SETLIST                          R30 R31 1 [1]
      168 CALL                             R28 2 1
      169 GETUPVAL                         R29 2
      170 GETTABLEKS                       R29 R29 K4 ["useCallback"]
      172 NEWCLOSURE                       R30 P7
      173 CAPTURE                          VAL R25
      174 NEWTABLE                         R31 0 1
      176 MOVE                             R32 R25
      177 SETLIST                          R31 R32 1 [1]
      179 CALL                             R29 2 1
      180 JUMPIFNOT                        R8 ; [+2]
      181 GETUPVAL                         R30 8
      182 JUMP                             ; [+1]
      183 GETUPVAL                         R30 9
      184 NEWTABLE                         R31 0 0
      186 MOVE                             R32 R1
      187 LOADNIL                          R33
      188 LOADNIL                          R34
      189 FORGPREP                         R32
      190 GETTABLEKS                       R37 R0 K16 ["IsSystemMenuVisible"]
      192 JUMPIF                           R37 ; [+4]
      193 GETTABLEKS                       R37 R36 K17 ["Id"]
      195 JUMPIFNOTEQKS                    R37 K18 ["AppMenu"] ; [+32]
      197 GETTABLEKS                       R37 R36 K17 ["Id"]
      199 GETUPVAL                         R38 2
      200 GETTABLEKS                       R38 R38 K19 ["createElement"]
      202 MOVE                             R39 R30
      203 DUPTABLE                         R40 K27 [{"Definition", "WidgetUri", "LayoutOrder", "IsOpen", "OnToggle", "OnHover", "OnClose"}]
      204 SETTABLEKS                       R36 R40 K20 ["Definition"]
      206 SETTABLEKS                       R14 R40 K21 ["WidgetUri"]
      208 MOVE                             R41 R7
      209 CALL                             R41 0 1
      210 SETTABLEKS                       R41 R40 K22 ["LayoutOrder"]
      212 GETTABLEKS                       R42 R36 K17 ["Id"]
      214 JUMPIFEQ                         R3 R42 ; [+2]
      216 LOADB                            R41 0 +1
      217 LOADB                            R41 1
      218 SETTABLEKS                       R41 R40 K23 ["IsOpen"]
      220 SETTABLEKS                       R11 R40 K24 ["OnToggle"]
      222 SETTABLEKS                       R12 R40 K25 ["OnHover"]
      224 SETTABLEKS                       R13 R40 K26 ["OnClose"]
      226 CALL                             R38 2 1
      227 SETTABLE                         R38 R31 R37
      228 FORGLOOP                         R32 2 ; [-39]
      230 GETUPVAL                         R32 2
      231 GETTABLEKS                       R32 R32 K19 ["createElement"]
      233 GETUPVAL                         R33 10
      234 DUPTABLE                         R34 K32 [{["tag"] = "size-full bg-surface-0", ["ref"], ["onAbsoluteSizeChanged"]}]
      235 SETTABLEKS                       R19 R34 K30 ["ref"]
      237 SETTABLEKS                       R27 R34 K31 ["onAbsoluteSizeChanged"]
      239 DUPTABLE                         R35 K35 [{"MenuBar", "TitleMeasure"}]
      240 GETUPVAL                         R36 2
      241 GETTABLEKS                       R36 R36 K19 ["createElement"]
      243 GETUPVAL                         R37 10
      244 DUPTABLE                         R38 K37 [{["tag"] = "row align-y-center size-full"}]
      245 DUPTABLE                         R39 K42 [{"LeftPadding", "Menus", "WindowTitle", "RightPadding"}]
      246 JUMPIFNOTEQKS                    R17 K43 ["left"] ; [+14]
      248 GETUPVAL                         R40 2
      249 GETTABLEKS                       R40 R40 K19 ["createElement"]
      251 GETUPVAL                         R41 10
      252 DUPTABLE                         R42 K45 [{"LayoutOrder", "Size"}]
      253 MOVE                             R43 R7
      254 CALL                             R43 0 1
      255 SETTABLEKS                       R43 R42 K22 ["LayoutOrder"]
      257 SETTABLEKS                       R15 R42 K44 ["Size"]
      259 CALL                             R40 2 1
      260 JUMP                             ; [+1]
      261 LOADNIL                          R40
      262 SETTABLEKS                       R40 R39 K38 ["LeftPadding"]
      264 GETUPVAL                         R40 2
      265 GETTABLEKS                       R40 R40 K19 ["createElement"]
      267 GETUPVAL                         R41 10
      268 DUPTABLE                         R42 K47 [{"tag", "LayoutOrder", "onAbsolutePositionChanged", "onAbsoluteSizeChanged"}]
      269 NEWTABLE                         R43 2 0
      271 LOADB                            R44 1
      272 SETTABLEKS                       R44 R43 K48 ["row align-y-center gap-xsmall auto-xy padding-right-medium"]
      274 GETUPVAL                         R44 11
      275 CALL                             R44 0 1
      276 SETTABLEKS                       R44 R43 K49 ["padding-left-xsmall"]
      278 SETTABLEKS                       R43 R42 K28 ["tag"]
      280 MOVE                             R43 R7
      281 CALL                             R43 0 1
      282 SETTABLEKS                       R43 R42 K22 ["LayoutOrder"]
      284 SETTABLEKS                       R28 R42 K46 ["onAbsolutePositionChanged"]
      286 SETTABLEKS                       R28 R42 K31 ["onAbsoluteSizeChanged"]
      288 MOVE                             R43 R31
      289 CALL                             R40 3 1
      290 SETTABLEKS                       R40 R39 K39 ["Menus"]
      292 GETUPVAL                         R40 2
      293 GETTABLEKS                       R40 R40 K19 ["createElement"]
      295 GETUPVAL                         R41 10
      296 DUPTABLE                         R42 K51 [{["tag"] = "row align-x-center align-y-center grow size-0-full clip", ["LayoutOrder"]}]
      297 MOVE                             R43 R7
      298 CALL                             R43 0 1
      299 SETTABLEKS                       R43 R42 K22 ["LayoutOrder"]
      301 DUPTABLE                         R43 K53 [{"Title"}]
      302 JUMPIFNOT                        R2 ; [+9]
      303 GETUPVAL                         R44 2
      304 GETTABLEKS                       R44 R44 K19 ["createElement"]
      306 GETUPVAL                         R45 12
      307 DUPTABLE                         R46 K56 [{["Text"], ["tag"] = "size-full text-title-small text-no-wrap text-align-x-center text-truncate-end content-emphasis"}]
      308 SETTABLEKS                       R2 R46 K54 ["Text"]
      310 CALL                             R44 2 1
      311 JUMP                             ; [+1]
      312 LOADNIL                          R44
      313 SETTABLEKS                       R44 R43 K52 ["Title"]
      315 CALL                             R40 3 1
      316 SETTABLEKS                       R40 R39 K40 ["WindowTitle"]
      318 GETUPVAL                         R40 2
      319 GETTABLEKS                       R40 R40 K19 ["createElement"]
      321 GETUPVAL                         R41 10
      322 DUPTABLE                         R42 K45 [{"LayoutOrder", "Size"}]
      323 MOVE                             R43 R7
      324 CALL                             R43 0 1
      325 SETTABLEKS                       R43 R42 K22 ["LayoutOrder"]
      327 SETTABLEKS                       R26 R42 K44 ["Size"]
      329 CALL                             R40 2 1
      330 SETTABLEKS                       R40 R39 K41 ["RightPadding"]
      332 CALL                             R36 3 1
      333 SETTABLEKS                       R36 R35 K33 ["MenuBar"]
      335 JUMPIFNOT                        R2 ; [+14]
      336 GETUPVAL                         R36 2
      337 GETTABLEKS                       R36 R36 K19 ["createElement"]
      339 GETUPVAL                         R37 12
      340 DUPTABLE                         R38 K59 [{["Text"], ["tag"] = "auto-xy text-title-small text-no-wrap", ["textStyle"], ["onAbsoluteSizeChanged"]}]
      341 SETTABLEKS                       R2 R38 K54 ["Text"]
      343 DUPTABLE                         R39 K62 [{["Transparency"] = 1}]
      344 SETTABLEKS                       R39 R38 K58 ["textStyle"]
      346 SETTABLEKS                       R29 R38 K31 ["onAbsoluteSizeChanged"]
      348 CALL                             R36 2 1
      349 JUMP                             ; [+1]
      350 LOADNIL                          R36
      351 SETTABLEKS                       R36 R35 K34 ["TitleMeasure"]
      353 CALL                             R32 3 -1
      354 RETURN                           R32 -1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["Text"]
       23 GETTABLEKS                       R4 R2 K10 ["View"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K6 ["Packages"]
       29 GETTABLEKS                       R6 R6 K11 ["Framework"]
       31 CALL                             R5 1 1
       32 GETTABLEKS                       R6 R5 K12 ["Util"]
       34 GETTABLEKS                       R6 R6 K13 ["counter"]
       36 GETIMPORT                        R7 K5 [require]
       38 GETTABLEKS                       R8 R0 K6 ["Packages"]
       40 GETTABLEKS                       R8 R8 K14 ["StudioFoundation"]
       42 CALL                             R7 1 1
       43 GETTABLEKS                       R8 R7 K12 ["Util"]
       45 GETTABLEKS                       R8 R8 K15 ["StudioUri"]
       47 GETIMPORT                        R9 K5 [require]
       49 GETIMPORT                        R10 K1 [script]
       51 GETTABLEKS                       R10 R10 K16 ["SystemMenuItem"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K5 [require]
       56 GETTABLEKS                       R11 R0 K17 ["Src"]
       58 GETTABLEKS                       R11 R11 K18 ["SharedFlags"]
       60 GETTABLEKS                       R11 R11 K19 ["getFFlagRibbonSystemMenuFixes"]
       62 CALL                             R10 1 1
       63 GETIMPORT                        R11 K5 [require]
       65 GETTABLEKS                       R12 R0 K17 ["Src"]
       67 GETTABLEKS                       R12 R12 K18 ["SharedFlags"]
       69 GETTABLEKS                       R12 R12 K20 ["getFFlagRibbonSystemMenuStableCallbacks"]
       71 CALL                             R11 1 1
       72 GETIMPORT                        R12 K5 [require]
       74 GETTABLEKS                       R13 R0 K17 ["Src"]
       76 GETTABLEKS                       R13 R13 K21 ["Hooks"]
       78 GETTABLEKS                       R13 R13 K22 ["useSystemMenu"]
       80 CALL                             R12 1 1
       81 GETIMPORT                        R13 K5 [require]
       83 GETTABLEKS                       R14 R0 K17 ["Src"]
       85 GETTABLEKS                       R14 R14 K21 ["Hooks"]
       87 GETTABLEKS                       R14 R14 K23 ["WindowChrome"]
       89 GETTABLEKS                       R14 R14 K24 ["useSystemButtonRectPadding"]
       91 CALL                             R13 1 1
       92 GETIMPORT                        R14 K5 [require]
       94 GETTABLEKS                       R15 R0 K17 ["Src"]
       96 GETTABLEKS                       R15 R15 K21 ["Hooks"]
       98 GETTABLEKS                       R15 R15 K23 ["WindowChrome"]
      100 GETTABLEKS                       R15 R15 K25 ["useUncoveredRects"]
      102 CALL                             R14 1 1
      103 GETIMPORT                        R15 K5 [require]
      105 GETTABLEKS                       R16 R0 K17 ["Src"]
      107 GETTABLEKS                       R16 R16 K21 ["Hooks"]
      109 GETTABLEKS                       R16 R16 K26 ["useWindowTitle"]
      111 CALL                             R15 1 1
      112 GETTABLEKS                       R16 R1 K27 ["memo"]
      114 MOVE                             R17 R9
      115 CALL                             R16 1 1
      116 DUPCLOSURE                       R17 K28 [PROTO_8]
      117 CAPTURE                          VAL R12
      118 CAPTURE                          VAL R15
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R11
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R13
      124 CAPTURE                          VAL R14
      125 CAPTURE                          VAL R16
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R4
      128 CAPTURE                          VAL R10
      129 CAPTURE                          VAL R3
      130 RETURN                           R17 1
