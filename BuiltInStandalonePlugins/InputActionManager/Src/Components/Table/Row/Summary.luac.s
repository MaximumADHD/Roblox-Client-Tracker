PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+11]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R2 0
        4 GETIMPORT                        R3 K2 [TweenInfo.new]
        6 LOADN                            R4 1
        7 CALL                             R3 1 1
        8 DUPTABLE                         R4 K5 [{["BackgroundTransparency"] = 1}]
        9 NAMECALL                         R0 R0 K6 ["Create"]
       11 CALL                             R0 4 -1
       12 RETURN                           R0 -1
       13 LOADNIL                          R0
       14 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+26]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+24]
        4 GETUPVAL                         R0 0
        5 LOADK                            R1 K0 [0.5]
        6 SETTABLEKS                       R1 R0 K1 ["BackgroundTransparency"]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K2 ["PlaybackState"]
       11 GETIMPORT                        R1 K5 [Enum.PlaybackState.Playing]
       13 JUMPIFNOTEQ                      R0 R1 ; [+5]
       15 GETUPVAL                         R0 1
       16 NAMECALL                         R0 R0 K6 ["Cancel"]
       18 CALL                             R0 1 0
       19 GETUPVAL                         R0 2
       20 GETTABLEKS                       R0 R0 K7 ["stateString"]
       22 JUMPIFEQKS                       R0 K8 ["true"] ; [+5]
       24 GETUPVAL                         R0 1
       25 NAMECALL                         R0 R0 K9 ["Play"]
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEN                        R1 R2 1
        3 GETTABLEKS                       R1 R1 K0 ["keyCode"]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R0 4 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["createElement"]
        9 GETUPVAL                         R3 2
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K2 ["nodeProps"]
       13 CALL                             R2 2 1
       14 SETTABLEKS                       R2 R0 K3 ["Node"]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K1 ["createElement"]
       19 GETUPVAL                         R3 4
       20 DUPTABLE                         R4 K8 [{["LayoutOrder"], ["orientation"], ["tag"] = "auto-y"}]
       21 MOVE                             R5 R1
       22 CALL                             R5 0 1
       23 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       25 GETUPVAL                         R5 5
       26 GETTABLEKS                       R5 R5 K9 ["Vertical"]
       28 SETTABLEKS                       R5 R4 K5 ["orientation"]
       30 CALL                             R2 2 1
       31 SETTABLEKS                       R2 R0 K10 ["Divider"]
       33 GETUPVAL                         R2 3
       34 GETTABLEKS                       R2 R2 K11 ["stateString"]
       36 JUMPIFNOT                        R2 ; [+72]
       37 GETUPVAL                         R2 1
       38 GETTABLEKS                       R2 R2 K1 ["createElement"]
       40 GETUPVAL                         R4 6
       41 JUMPIFEQKNIL                     R4 ; [+3]
       43 LOADK                            R3 K12 ["CanvasGroup"]
       44 JUMP                             ; [+1]
       45 LOADK                            R3 K13 ["Frame"]
       46 NEWTABLE                         R4 4 0
       48 GETUPVAL                         R6 6
       49 JUMPIFNOT                        R6 ; [+2]
       50 LOADK                            R5 K14 [0.5]
       51 JUMP                             ; [+1]
       52 LOADNIL                          R5
       53 SETTABLEKS                       R5 R4 K15 ["GroupTransparency"]
       55 MOVE                             R5 R1
       56 CALL                             R5 0 1
       57 SETTABLEKS                       R5 R4 K4 ["LayoutOrder"]
       59 GETUPVAL                         R5 7
       60 SETTABLEKS                       R5 R4 K16 ["ref"]
       62 GETUPVAL                         R5 1
       63 GETTABLEKS                       R5 R5 K17 ["Tag"]
       65 LOADK                            R6 K18 ["columns-input col align-y-center size-0-full"]
       66 SETTABLE                         R6 R4 R5
       67 DUPTABLE                         R5 K20 [{"Label", "Divider"}]
       68 GETUPVAL                         R6 1
       69 GETTABLEKS                       R6 R6 K1 ["createElement"]
       71 GETUPVAL                         R7 8
       72 DUPTABLE                         R8 K26 [{["LayoutOrder"], ["tag"] = "size-full-full auto-x padding-medium text-body-medium text-align-x-left", ["testId"] = "summary-text-State", ["Text"], ["TextTruncate"]}]
       73 MOVE                             R9 R1
       74 CALL                             R9 0 1
       75 SETTABLEKS                       R9 R8 K4 ["LayoutOrder"]
       77 GETUPVAL                         R9 3
       78 GETTABLEKS                       R9 R9 K11 ["stateString"]
       80 SETTABLEKS                       R9 R8 K24 ["Text"]
       82 GETIMPORT                        R9 K29 [Enum.TextTruncate.AtEnd]
       84 SETTABLEKS                       R9 R8 K25 ["TextTruncate"]
       86 CALL                             R6 2 1
       87 SETTABLEKS                       R6 R5 K19 ["Label"]
       89 GETUPVAL                         R6 1
       90 GETTABLEKS                       R6 R6 K1 ["createElement"]
       92 GETUPVAL                         R7 4
       93 DUPTABLE                         R8 K31 [{["LayoutOrder"], ["orientation"], ["tag"] = "auto-x"}]
       94 MOVE                             R9 R1
       95 CALL                             R9 0 1
       96 SETTABLEKS                       R9 R8 K4 ["LayoutOrder"]
       98 GETUPVAL                         R9 5
       99 GETTABLEKS                       R9 R9 K32 ["Horizontal"]
      101 SETTABLEKS                       R9 R8 K5 ["orientation"]
      103 CALL                             R6 2 1
      104 SETTABLEKS                       R6 R5 K10 ["Divider"]
      106 CALL                             R2 3 1
      107 SETTABLEKS                       R2 R0 K33 ["State"]
      109 GETUPVAL                         R2 9
      110 CALL                             R2 0 3
      111 FORGPREP                         R2
      112 GETUPVAL                         R8 10
      113 GETTABLEKS                       R8 R8 K34 ["schemas"]
      115 GETTABLE                         R7 R8 R6
      116 JUMPIFEQKB                       R7 FALSE ; [+257]
      118 GETUPVAL                         R7 3
      119 GETTABLEKS                       R7 R7 K35 ["previousBindings"]
      121 JUMPIFNOT                        R7 ; [+20]
      122 GETUPVAL                         R8 3
      123 GETTABLEKS                       R8 R8 K35 ["previousBindings"]
      125 GETTABLE                         R7 R8 R6
      126 JUMPIF                           R7 ; [+15]
      127 GETUPVAL                         R7 1
      128 GETTABLEKS                       R7 R7 K1 ["createElement"]
      130 GETUPVAL                         R8 11
      131 DUPTABLE                         R9 K37 [{"disabled", "LayoutOrder"}]
      132 GETUPVAL                         R10 6
      133 SETTABLEKS                       R10 R9 K36 ["disabled"]
      135 MOVE                             R10 R1
      136 CALL                             R10 0 1
      137 SETTABLEKS                       R10 R9 K4 ["LayoutOrder"]
      139 CALL                             R7 2 1
      140 SETTABLE                         R7 R0 R6
      141 JUMP                             ; [+232]
      142 NEWTABLE                         R7 0 0
      144 GETUPVAL                         R9 3
      145 GETTABLEKS                       R9 R9 K38 ["bindings"]
      147 GETTABLE                         R8 R9 R6
      148 JUMPIF                           R8 ; [+2]
      149 NEWTABLE                         R8 0 0
      151 MOVE                             R9 R8
      152 LOADNIL                          R10
      153 LOADNIL                          R11
      154 FORGPREP                         R9
      155 GETUPVAL                         R14 12
      156 MOVE                             R15 R13
      157 GETUPVAL                         R16 3
      158 GETTABLEKS                       R16 R16 K2 ["nodeProps"]
      160 GETTABLEKS                       R16 R16 K39 ["action"]
      162 GETTABLEKS                       R16 R16 K40 ["type"]
      164 CALL                             R14 2 1
      165 JUMPIFNOT                        R14 ; [+7]
      166 FASTCALL2                        TABLE_INSERT R7 R14 ; [+5]
      168 MOVE                             R16 R7
      169 MOVE                             R17 R14
      170 GETIMPORT                        R15 K43 [table.insert]
      172 CALL                             R15 2 0
      173 FORGLOOP                         R9 2 ; [-19]
      175 LENGTH                           R10 R7
      176 LOADN                            R11 0
      177 JUMPIFNOTLT                      R11 R10 ; [+7]
      179 GETIMPORT                        R9 K45 [table.concat]
      181 MOVE                             R10 R7
      182 LOADK                            R11 K46 [", "]
      183 CALL                             R9 2 1
      184 JUMP                             ; [+1]
      185 LOADK                            R9 K47 ["None"]
      186 LOADNIL                          R10
      187 LOADNIL                          R11
      188 LOADNIL                          R12
      189 GETUPVAL                         R13 13
      190 CALL                             R13 0 1
      191 JUMPIFNOT                        R13 ; [+41]
      192 LENGTH                           R13 R8
      193 JUMPIFNOTEQKN                    R13 K48 [1] ; [+39]
      195 GETUPVAL                         R13 14
      196 LOADK                            R14 K49 ["keyCode"]
      197 MOVE                             R15 R6
      198 GETUPVAL                         R16 3
      199 GETTABLEKS                       R16 R16 K2 ["nodeProps"]
      201 GETTABLEKS                       R16 R16 K39 ["action"]
      203 GETTABLEKS                       R16 R16 K40 ["type"]
      205 GETTABLEN                        R17 R8 1
      206 CALL                             R13 4 1
      207 MOVE                             R12 R13
      208 GETTABLEN                        R13 R8 1
      209 GETTABLEKS                       R13 R13 K50 ["uiButton"]
      211 JUMPIFNOTEQKS                    R12 K51 ["Instance"] ; [+9]
      213 JUMPIFNOT                        R13 ; [+7]
      214 GETUPVAL                         R14 15
      215 GETTABLEKS                       R16 R13 K40 ["type"]
      217 NAMECALL                         R14 R14 K52 ["GetClassIcon"]
      219 CALL                             R14 2 1
      220 MOVE                             R11 R14
      221 NEWCLOSURE                       R15 P0
      222 CAPTURE                          UPVAL U16
      223 CAPTURE                          VAL R8
      224 DUPCLOSURE                       R16 K53 [PROTO_3]
      225 FASTPCALL                        xpcall 2 ; [+2]
      226 GETIMPORT                        R14 K55 [xpcall]
      228 CALL                             R14 2 2
      229 JUMPIFNOT                        R14 ; [+2]
      230 MOVE                             R10 R15
      231 JUMP                             ; [+1]
      232 LOADNIL                          R10
      233 GETUPVAL                         R13 1
      234 GETTABLEKS                       R13 R13 K1 ["createElement"]
      236 GETUPVAL                         R14 17
      237 DUPTABLE                         R15 K56 [{["GroupTransparency"], ["LayoutOrder"], ["tag"] = "columns-input col align-y-center size-0-full", ["testId"]}]
      238 GETUPVAL                         R17 6
      239 JUMPIFNOT                        R17 ; [+2]
      240 LOADK                            R16 K14 [0.5]
      241 JUMP                             ; [+1]
      242 LOADNIL                          R16
      243 SETTABLEKS                       R16 R15 K15 ["GroupTransparency"]
      245 MOVE                             R16 R1
      246 CALL                             R16 0 1
      247 SETTABLEKS                       R16 R15 K4 ["LayoutOrder"]
      249 LOADK                            R16 K57 ["summary-%*"]
      250 MOVE                             R18 R6
      251 NAMECALL                         R16 R16 K58 ["format"]
      253 CALL                             R16 2 1
      254 SETTABLEKS                       R16 R15 K22 ["testId"]
      256 DUPTABLE                         R16 K20 [{"Label", "Divider"}]
      257 LENGTH                           R18 R8
      258 JUMPIFNOTEQKN                    R18 K48 [1] ; [+71]
      260 GETTABLEN                        R18 R8 1
      261 GETTABLEKS                       R18 R18 K59 ["displayImage"]
      263 JUMPIFNOTEQKS                    R18 K60 [""] ; [+3]
      265 JUMPIF                           R11 ; [+1]
      266 JUMPIFNOT                        R10 ; [+63]
      267 GETUPVAL                         R17 1
      268 GETTABLEKS                       R17 R17 K1 ["createElement"]
      270 GETUPVAL                         R18 17
      271 DUPTABLE                         R19 K62 [{["tag"] = "row gap-small align-y-center size-full-full auto-x padding-medium"}]
      272 DUPTABLE                         R20 K64 [{"Icon", "Text"}]
      273 GETUPVAL                         R21 1
      274 GETTABLEKS                       R21 R21 K1 ["createElement"]
      276 GETUPVAL                         R22 18
      277 DUPTABLE                         R23 K69 [{"buttonIcon", "cellType", "currentIcon", "displayImage", "layoutOrder", "testId"}]
      278 SETTABLEKS                       R11 R23 K65 ["buttonIcon"]
      280 SETTABLEKS                       R12 R23 K66 ["cellType"]
      282 SETTABLEKS                       R10 R23 K67 ["currentIcon"]
      284 GETTABLEN                        R24 R8 1
      285 GETTABLEKS                       R24 R24 K59 ["displayImage"]
      287 SETTABLEKS                       R24 R23 K59 ["displayImage"]
      289 MOVE                             R24 R1
      290 CALL                             R24 0 1
      291 SETTABLEKS                       R24 R23 K68 ["layoutOrder"]
      293 LOADK                            R24 K70 ["summary-icon-%*"]
      294 MOVE                             R26 R6
      295 NAMECALL                         R24 R24 K58 ["format"]
      297 CALL                             R24 2 1
      298 SETTABLEKS                       R24 R23 K22 ["testId"]
      300 CALL                             R21 2 1
      301 SETTABLEKS                       R21 R20 K63 ["Icon"]
      303 GETUPVAL                         R21 1
      304 GETTABLEKS                       R21 R21 K1 ["createElement"]
      306 GETUPVAL                         R22 8
      307 DUPTABLE                         R23 K72 [{["LayoutOrder"], ["tag"] = "grow size-0-full auto-x text-body-medium text-align-x-left", ["Text"], ["TextTruncate"], ["testId"]}]
      308 MOVE                             R24 R1
      309 CALL                             R24 0 1
      310 SETTABLEKS                       R24 R23 K4 ["LayoutOrder"]
      312 SETTABLEKS                       R9 R23 K24 ["Text"]
      314 GETIMPORT                        R24 K29 [Enum.TextTruncate.AtEnd]
      316 SETTABLEKS                       R24 R23 K25 ["TextTruncate"]
      318 LOADK                            R24 K73 ["summary-text-%*"]
      319 MOVE                             R26 R6
      320 NAMECALL                         R24 R24 K58 ["format"]
      322 CALL                             R24 2 1
      323 SETTABLEKS                       R24 R23 K22 ["testId"]
      325 CALL                             R21 2 1
      326 SETTABLEKS                       R21 R20 K24 ["Text"]
      328 CALL                             R17 3 1
      329 JUMP                             ; [+23]
      330 GETUPVAL                         R17 1
      331 GETTABLEKS                       R17 R17 K1 ["createElement"]
      333 GETUPVAL                         R18 8
      334 DUPTABLE                         R19 K74 [{["LayoutOrder"], ["tag"] = "size-full-full auto-x padding-medium text-body-medium text-align-x-left", ["testId"], ["Text"], ["TextTruncate"]}]
      335 MOVE                             R20 R1
      336 CALL                             R20 0 1
      337 SETTABLEKS                       R20 R19 K4 ["LayoutOrder"]
      339 LOADK                            R20 K73 ["summary-text-%*"]
      340 MOVE                             R22 R6
      341 NAMECALL                         R20 R20 K58 ["format"]
      343 CALL                             R20 2 1
      344 SETTABLEKS                       R20 R19 K22 ["testId"]
      346 SETTABLEKS                       R9 R19 K24 ["Text"]
      348 GETIMPORT                        R20 K29 [Enum.TextTruncate.AtEnd]
      350 SETTABLEKS                       R20 R19 K25 ["TextTruncate"]
      352 CALL                             R17 2 1
      353 SETTABLEKS                       R17 R16 K19 ["Label"]
      355 GETUPVAL                         R17 1
      356 GETTABLEKS                       R17 R17 K1 ["createElement"]
      358 GETUPVAL                         R18 4
      359 DUPTABLE                         R19 K31 [{["LayoutOrder"], ["orientation"], ["tag"] = "auto-x"}]
      360 MOVE                             R20 R1
      361 CALL                             R20 0 1
      362 SETTABLEKS                       R20 R19 K4 ["LayoutOrder"]
      364 GETUPVAL                         R20 5
      365 GETTABLEKS                       R20 R20 K32 ["Horizontal"]
      367 SETTABLEKS                       R20 R19 K5 ["orientation"]
      369 CALL                             R17 2 1
      370 SETTABLEKS                       R17 R16 K10 ["Divider"]
      372 CALL                             R13 3 1
      373 SETTABLE                         R13 R0 R6
      374 FORGLOOP                         R2 2 ; [-263]
      376 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["nodeProps"]
        9 GETTABLEKS                       R2 R2 K3 ["disabled"]
       11 GETTABLEKS                       R5 R0 K2 ["nodeProps"]
       13 GETTABLEKS                       R5 R5 K4 ["action"]
       15 JUMPIFNOTEQKNIL                  R5 ; [+2]
       17 LOADB                            R4 0 +1
       18 LOADB                            R4 1
       19 FASTCALL2K                       ASSERT R4 K5 ; [+4]
       21 LOADK                            R5 K5 ["Action is required"]
       22 GETIMPORT                        R3 K7 [assert]
       24 CALL                             R3 2 0
       25 GETUPVAL                         R3 0
       26 GETTABLEKS                       R3 R3 K8 ["useState"]
       28 LOADNIL                          R4
       29 CALL                             R3 1 2
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K9 ["useMemo"]
       33 NEWCLOSURE                       R6 P0
       34 CAPTURE                          VAL R3
       35 CAPTURE                          UPVAL U2
       36 NEWTABLE                         R7 0 1
       38 MOVE                             R8 R3
       39 SETLIST                          R7 R8 1 [1]
       41 CALL                             R5 2 1
       42 GETUPVAL                         R6 0
       43 GETTABLEKS                       R6 R6 K10 ["useEffect"]
       45 NEWCLOSURE                       R7 P1
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R0
       49 NEWTABLE                         R8 0 3
       51 GETTABLEKS                       R9 R0 K11 ["stateString"]
       53 MOVE                             R10 R3
       54 MOVE                             R11 R5
       55 SETLIST                          R8 R9 3 [1]
       57 CALL                             R6 2 0
       58 GETUPVAL                         R6 0
       59 GETTABLEKS                       R6 R6 K9 ["useMemo"]
       61 NEWCLOSURE                       R7 P2
       62 CAPTURE                          UPVAL U3
       63 CAPTURE                          UPVAL U0
       64 CAPTURE                          UPVAL U4
       65 CAPTURE                          VAL R0
       66 CAPTURE                          UPVAL U5
       67 CAPTURE                          UPVAL U6
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R4
       70 CAPTURE                          UPVAL U7
       71 CAPTURE                          UPVAL U8
       72 CAPTURE                          VAL R1
       73 CAPTURE                          UPVAL U9
       74 CAPTURE                          UPVAL U10
       75 CAPTURE                          UPVAL U11
       76 CAPTURE                          UPVAL U12
       77 CAPTURE                          UPVAL U13
       78 CAPTURE                          UPVAL U14
       79 CAPTURE                          UPVAL U15
       80 CAPTURE                          UPVAL U16
       81 NEWTABLE                         R8 0 6
       83 GETTABLEKS                       R9 R0 K12 ["bindings"]
       85 GETTABLEKS                       R10 R0 K2 ["nodeProps"]
       87 GETTABLEKS                       R10 R10 K4 ["action"]
       89 MOVE                             R11 R2
       90 GETTABLEKS                       R12 R0 K2 ["nodeProps"]
       92 GETTABLEKS                       R12 R12 K13 ["expanded"]
       94 GETTABLEKS                       R13 R0 K11 ["stateString"]
       96 GETTABLEKS                       R14 R1 K14 ["schemas"]
       98 SETLIST                          R8 R9 6 [1]
      100 CALL                             R6 2 1
      101 GETUPVAL                         R7 0
      102 GETTABLEKS                       R7 R7 K15 ["createElement"]
      104 GETUPVAL                         R8 15
      105 DUPTABLE                         R9 K19 [{["tag"] = "tree-row row align-y-center auto-x", ["LayoutOrder"]}]
      106 GETTABLEKS                       R10 R0 K18 ["LayoutOrder"]
      108 SETTABLEKS                       R10 R9 K18 ["LayoutOrder"]
      110 MOVE                             R10 R6
      111 CALL                             R7 3 -1
      112 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["TweenService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["InputActionManager"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Packages"]
       23 GETTABLEKS                       R4 R4 K12 ["React"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K10 [require]
       28 GETTABLEKS                       R5 R2 K11 ["Packages"]
       30 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K10 [require]
       35 GETTABLEKS                       R6 R2 K11 ["Packages"]
       37 GETTABLEKS                       R6 R6 K14 ["Foundation"]
       39 CALL                             R5 1 1
       40 GETTABLEKS                       R6 R5 K15 ["Divider"]
       42 GETTABLEKS                       R7 R5 K16 ["Enums"]
       44 GETTABLEKS                       R7 R7 K17 ["Orientation"]
       46 GETTABLEKS                       R8 R5 K18 ["Text"]
       48 GETTABLEKS                       R9 R5 K19 ["View"]
       50 GETTABLEKS                       R10 R5 K20 ["Utility"]
       52 GETTABLEKS                       R10 R10 K21 ["getBuilderIconForKeycode"]
       54 GETIMPORT                        R11 K10 [require]
       56 GETTABLEKS                       R12 R2 K22 ["Src"]
       58 GETTABLEKS                       R12 R12 K23 ["Components"]
       60 GETTABLEKS                       R12 R12 K24 ["Tree"]
       62 GETTABLEKS                       R12 R12 K25 ["Node"]
       64 CALL                             R11 1 1
       65 GETIMPORT                        R12 K10 [require]
       67 GETTABLEKS                       R13 R2 K22 ["Src"]
       69 GETTABLEKS                       R13 R13 K23 ["Components"]
       71 GETTABLEKS                       R13 R13 K26 ["Table"]
       73 GETTABLEKS                       R13 R13 K27 ["EmptyCell"]
       75 CALL                             R12 1 1
       76 GETIMPORT                        R13 K10 [require]
       78 GETTABLEKS                       R14 R2 K22 ["Src"]
       80 GETTABLEKS                       R14 R14 K23 ["Components"]
       82 GETTABLEKS                       R14 R14 K26 ["Table"]
       84 GETTABLEKS                       R14 R14 K28 ["Cell"]
       86 GETTABLEKS                       R14 R14 K29 ["CellIcon"]
       88 CALL                             R13 1 1
       89 GETIMPORT                        R14 K10 [require]
       91 GETTABLEKS                       R15 R2 K22 ["Src"]
       93 GETTABLEKS                       R15 R15 K30 ["Types"]
       95 CALL                             R14 1 1
       96 GETIMPORT                        R15 K10 [require]
       98 GETTABLEKS                       R16 R2 K22 ["Src"]
      100 GETTABLEKS                       R16 R16 K31 ["Contexts"]
      102 GETTABLEKS                       R16 R16 K32 ["FilterConfiguration"]
      104 CALL                             R15 1 1
      105 GETIMPORT                        R16 K10 [require]
      107 GETTABLEKS                       R17 R2 K22 ["Src"]
      109 GETTABLEKS                       R17 R17 K33 ["Util"]
      111 GETTABLEKS                       R17 R17 K34 ["Binding"]
      113 GETTABLEKS                       R17 R17 K35 ["getStringForBinding"]
      115 CALL                             R16 1 1
      116 GETIMPORT                        R17 K10 [require]
      118 GETTABLEKS                       R18 R2 K22 ["Src"]
      120 GETTABLEKS                       R18 R18 K33 ["Util"]
      122 GETTABLEKS                       R18 R18 K28 ["Cell"]
      124 GETTABLEKS                       R18 R18 K36 ["getCellType"]
      126 CALL                             R17 1 1
      127 GETIMPORT                        R18 K10 [require]
      129 GETTABLEKS                       R19 R2 K22 ["Src"]
      131 GETTABLEKS                       R19 R19 K33 ["Util"]
      133 GETTABLEKS                       R19 R19 K37 ["getSchemas"]
      135 CALL                             R18 1 1
      136 GETIMPORT                        R19 K10 [require]
      138 GETTABLEKS                       R20 R2 K22 ["Src"]
      140 GETTABLEKS                       R20 R20 K38 ["Flags"]
      142 GETTABLEKS                       R20 R20 K39 ["getFFlagIAMSummaryRowIcons"]
      144 CALL                             R19 1 1
      145 DUPCLOSURE                       R20 K40 [PROTO_5]
      146 CAPTURE                          VAL R3
      147 CAPTURE                          VAL R15
      148 CAPTURE                          VAL R1
      149 CAPTURE                          VAL R4
      150 CAPTURE                          VAL R11
      151 CAPTURE                          VAL R6
      152 CAPTURE                          VAL R7
      153 CAPTURE                          VAL R8
      154 CAPTURE                          VAL R18
      155 CAPTURE                          VAL R12
      156 CAPTURE                          VAL R16
      157 CAPTURE                          VAL R19
      158 CAPTURE                          VAL R17
      159 CAPTURE                          VAL R0
      160 CAPTURE                          VAL R10
      161 CAPTURE                          VAL R9
      162 CAPTURE                          VAL R13
      163 RETURN                           R20 1
