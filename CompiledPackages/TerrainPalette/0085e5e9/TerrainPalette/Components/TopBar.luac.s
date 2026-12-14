PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["X"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onViewTypeChanged"]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["viewType"]
        6 JUMPIFNOTEQKS                    R2 K2 ["grid"] ; [+3]
        8 LOADK                            R1 K3 ["list"]
        9 JUMP                             ; [+1]
       10 LOADK                            R1 K2 ["grid"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["disable"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["onViewTypeChanged"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["disable"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["onSortTypeChanged"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 CALL                             R2 0 1
        9 GETUPVAL                         R3 3
       10 GETTABLEKS                       R3 R3 K2 ["useToggleState"]
       12 CALL                             R3 0 1
       13 GETUPVAL                         R4 0
       14 GETTABLEKS                       R4 R4 K3 ["useState"]
       16 LOADN                            R5 0
       17 CALL                             R4 1 2
       18 GETUPVAL                         R6 4
       19 NEWCLOSURE                       R7 P0
       20 CAPTURE                          VAL R5
       21 CALL                             R6 1 1
       22 GETUPVAL                         R7 4
       23 NEWCLOSURE                       R8 P1
       24 CAPTURE                          VAL R0
       25 CALL                             R7 1 1
       26 GETUPVAL                         R8 4
       27 NEWCLOSURE                       R9 P2
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R0
       30 CALL                             R8 1 1
       31 GETUPVAL                         R9 4
       32 NEWCLOSURE                       R10 P3
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R0
       35 CALL                             R9 1 1
       36 LOADN                            R12 160
       37 LOADN                            R14 2
       38 GETTABLEKS                       R15 R2 K4 ["Size"]
       40 GETTABLEKS                       R15 R15 K5 ["Size_600"]
       42 MUL                              R13 R14 R15
       43 ADD                              R11 R12 R13
       44 LOADN                            R13 2
       45 GETTABLEKS                       R14 R2 K6 ["Gap"]
       47 GETTABLEKS                       R14 R14 K7 ["Small"]
       49 MUL                              R12 R13 R14
       50 ADD                              R10 R11 R12
       51 LOADB                            R11 0
       52 LOADN                            R12 0
       53 JUMPIFNOTLT                      R12 R4 ; [+5]
       55 JUMPIFLT                         R4 R10 ; [+2]
       57 LOADB                            R11 0 +1
       58 LOADB                            R11 1
       59 GETUPVAL                         R12 5
       60 CALL                             R12 0 1
       61 GETUPVAL                         R13 0
       62 GETTABLEKS                       R13 R13 K8 ["createElement"]
       64 GETUPVAL                         R14 6
       65 DUPTABLE                         R15 K13 [{["tag"] = "row align-y-center gap-small size-full-600", ["LayoutOrder"], ["onAbsoluteSizeChanged"]}]
       66 GETTABLEKS                       R16 R0 K14 ["layoutOrder"]
       68 SETTABLEKS                       R16 R15 K11 ["LayoutOrder"]
       70 SETTABLEKS                       R6 R15 K12 ["onAbsoluteSizeChanged"]
       72 DUPTABLE                         R16 K19 [{"AddMaterial", "Search", "ViewSort", "ViewToggle"}]
       73 JUMPIFNOT                        R11 ; [+2]
       74 LOADNIL                          R17
       75 JUMP                             ; [+39]
       76 GETUPVAL                         R17 0
       77 GETTABLEKS                       R17 R17 K8 ["createElement"]
       79 GETUPVAL                         R18 7
       80 DUPTABLE                         R19 K23 [{["LayoutOrder"], ["title"], ["testId"] = "AddMaterialTooltip"}]
       81 MOVE                             R20 R12
       82 CALL                             R20 0 1
       83 SETTABLEKS                       R20 R19 K11 ["LayoutOrder"]
       85 LOADK                            R22 K24 ["Plugin"]
       86 LOADK                            R23 K25 ["AddIconTooltip"]
       87 NAMECALL                         R20 R1 K26 ["getText"]
       89 CALL                             R20 3 1
       90 SETTABLEKS                       R20 R19 K20 ["title"]
       92 GETUPVAL                         R20 0
       93 GETTABLEKS                       R20 R20 K8 ["createElement"]
       95 GETUPVAL                         R21 8
       96 DUPTABLE                         R22 K31 [{["icon"], ["onActivated"], ["size"], ["testId"] = "AddMaterialButton"}]
       97 GETUPVAL                         R23 9
       98 GETTABLEKS                       R23 R23 K32 ["Icon"]
      100 GETTABLEKS                       R23 R23 K33 ["PlusSmall"]
      102 SETTABLEKS                       R23 R22 K27 ["icon"]
      104 GETTABLEKS                       R23 R0 K34 ["onAddMaterial"]
      106 SETTABLEKS                       R23 R22 K28 ["onActivated"]
      108 GETUPVAL                         R23 10
      109 GETTABLEKS                       R23 R23 K35 ["XSmall"]
      111 SETTABLEKS                       R23 R22 K29 ["size"]
      113 CALL                             R20 2 -1
      114 CALL                             R17 -1 1
      115 SETTABLEKS                       R17 R16 K15 ["AddMaterial"]
      117 GETUPVAL                         R17 0
      118 GETTABLEKS                       R17 R17 K8 ["createElement"]
      120 GETUPVAL                         R18 6
      121 DUPTABLE                         R19 K38 [{["tag"] = "grow size-0-full", ["LayoutOrder"], ["sizeConstraint"]}]
      122 MOVE                             R20 R12
      123 CALL                             R20 0 1
      124 SETTABLEKS                       R20 R19 K11 ["LayoutOrder"]
      126 DUPTABLE                         R20 K40 [{"MinSize"}]
      127 GETIMPORT                        R21 K43 [Vector2.new]
      129 GETUPVAL                         R23 11
      130 CALL                             R23 0 1
      131 JUMPIFNOT                        R23 ; [+3]
      132 JUMPIFNOT                        R11 ; [+2]
      133 LOADN                            R22 0
      134 JUMP                             ; [+1]
      135 LOADN                            R22 160
      136 LOADN                            R23 0
      137 CALL                             R21 2 1
      138 SETTABLEKS                       R21 R20 K39 ["MinSize"]
      140 SETTABLEKS                       R20 R19 K37 ["sizeConstraint"]
      142 DUPTABLE                         R20 K45 [{"Input"}]
      143 GETUPVAL                         R21 0
      144 GETTABLEKS                       R21 R21 K8 ["createElement"]
      146 GETUPVAL                         R22 12
      147 DUPTABLE                         R23 K52 [{["onChanged"], ["placeholder"], ["shape"], ["size"], ["text"], ["testId"] = "TopBarSearchInput", ["width"]}]
      148 GETTABLEKS                       R24 R0 K53 ["onSearchChanged"]
      150 SETTABLEKS                       R24 R23 K46 ["onChanged"]
      152 LOADK                            R26 K24 ["Plugin"]
      153 LOADK                            R27 K54 ["SearchPlaceholder"]
      154 NAMECALL                         R24 R1 K26 ["getText"]
      156 CALL                             R24 3 1
      157 SETTABLEKS                       R24 R23 K47 ["placeholder"]
      159 GETUPVAL                         R24 13
      160 GETTABLEKS                       R24 R24 K55 ["Rounded"]
      162 SETTABLEKS                       R24 R23 K48 ["shape"]
      164 GETUPVAL                         R24 10
      165 GETTABLEKS                       R24 R24 K35 ["XSmall"]
      167 SETTABLEKS                       R24 R23 K29 ["size"]
      169 GETTABLEKS                       R24 R0 K56 ["searchText"]
      171 SETTABLEKS                       R24 R23 K49 ["text"]
      173 GETIMPORT                        R24 K58 [UDim.new]
      175 LOADN                            R25 1
      176 LOADN                            R26 0
      177 CALL                             R24 2 1
      178 SETTABLEKS                       R24 R23 K51 ["width"]
      180 CALL                             R21 2 1
      181 SETTABLEKS                       R21 R20 K44 ["Input"]
      183 CALL                             R17 3 1
      184 SETTABLEKS                       R17 R16 K16 ["Search"]
      186 GETUPVAL                         R18 11
      187 CALL                             R18 0 1
      188 JUMPIFNOT                        R18 ; [+104]
      189 GETUPVAL                         R17 0
      190 GETTABLEKS                       R17 R17 K8 ["createElement"]
      192 GETUPVAL                         R18 6
      193 DUPTABLE                         R19 K60 [{["LayoutOrder"], ["tag"] = "auto-xy"}]
      194 MOVE                             R20 R12
      195 CALL                             R20 0 1
      196 SETTABLEKS                       R20 R19 K11 ["LayoutOrder"]
      198 DUPTABLE                         R20 K62 [{"Menu"}]
      199 GETUPVAL                         R21 0
      200 GETTABLEKS                       R21 R21 K8 ["createElement"]
      202 GETUPVAL                         R22 14
      203 DUPTABLE                         R23 K71 [{"isOpen", "onPressedOutside", "onToggle", "onSortTypeChanged", "onViewTypeChanged", "sortType", "viewType", "labels"}]
      204 GETTABLEKS                       R24 R3 K72 ["enabled"]
      206 SETTABLEKS                       R24 R23 K63 ["isOpen"]
      208 GETTABLEKS                       R24 R3 K73 ["disable"]
      210 SETTABLEKS                       R24 R23 K64 ["onPressedOutside"]
      212 GETTABLEKS                       R24 R3 K74 ["toggle"]
      214 SETTABLEKS                       R24 R23 K65 ["onToggle"]
      216 SETTABLEKS                       R9 R23 K66 ["onSortTypeChanged"]
      218 SETTABLEKS                       R8 R23 K67 ["onViewTypeChanged"]
      220 GETTABLEKS                       R24 R0 K68 ["sortType"]
      222 SETTABLEKS                       R24 R23 K68 ["sortType"]
      224 GETTABLEKS                       R24 R0 K69 ["viewType"]
      226 SETTABLEKS                       R24 R23 K69 ["viewType"]
      228 DUPTABLE                         R24 K83 [{"view", "sort", "grid", "list", "name", "recentlyUsed", "slotNumber", "tooltip"}]
      229 LOADK                            R27 K24 ["Plugin"]
      230 LOADK                            R28 K84 ["ViewLabel"]
      231 NAMECALL                         R25 R1 K26 ["getText"]
      233 CALL                             R25 3 1
      234 SETTABLEKS                       R25 R24 K75 ["view"]
      236 LOADK                            R27 K24 ["Plugin"]
      237 LOADK                            R28 K85 ["SortLabel"]
      238 NAMECALL                         R25 R1 K26 ["getText"]
      240 CALL                             R25 3 1
      241 SETTABLEKS                       R25 R24 K76 ["sort"]
      243 LOADK                            R27 K24 ["Plugin"]
      244 LOADK                            R28 K86 ["GridIconTooltip"]
      245 NAMECALL                         R25 R1 K26 ["getText"]
      247 CALL                             R25 3 1
      248 SETTABLEKS                       R25 R24 K77 ["grid"]
      250 LOADK                            R27 K24 ["Plugin"]
      251 LOADK                            R28 K87 ["ListIconTooltip"]
      252 NAMECALL                         R25 R1 K26 ["getText"]
      254 CALL                             R25 3 1
      255 SETTABLEKS                       R25 R24 K78 ["list"]
      257 LOADK                            R27 K88 ["Common"]
      258 LOADK                            R28 K89 ["Action"]
      259 LOADK                            R29 K90 ["Name"]
      260 NAMECALL                         R25 R1 K91 ["getProjectText"]
      262 CALL                             R25 4 1
      263 SETTABLEKS                       R25 R24 K79 ["name"]
      265 LOADK                            R27 K24 ["Plugin"]
      266 LOADK                            R28 K92 ["RecentlyUsedLabel"]
      267 NAMECALL                         R25 R1 K26 ["getText"]
      269 CALL                             R25 3 1
      270 SETTABLEKS                       R25 R24 K80 ["recentlyUsed"]
      272 LOADK                            R27 K24 ["Plugin"]
      273 LOADK                            R28 K93 ["SlotNumberLabel"]
      274 NAMECALL                         R25 R1 K26 ["getText"]
      276 CALL                             R25 3 1
      277 SETTABLEKS                       R25 R24 K81 ["slotNumber"]
      279 LOADK                            R27 K24 ["Plugin"]
      280 LOADK                            R28 K94 ["ViewAndSortTooltip"]
      281 NAMECALL                         R25 R1 K26 ["getText"]
      283 CALL                             R25 3 1
      284 SETTABLEKS                       R25 R24 K82 ["tooltip"]
      286 SETTABLEKS                       R24 R23 K70 ["labels"]
      288 CALL                             R21 2 1
      289 SETTABLEKS                       R21 R20 K61 ["Menu"]
      291 CALL                             R17 3 1
      292 JUMP                             ; [+1]
      293 LOADNIL                          R17
      294 SETTABLEKS                       R17 R16 K17 ["ViewSort"]
      296 GETUPVAL                         R18 11
      297 CALL                             R18 0 1
      298 JUMPIF                           R18 ; [+49]
      299 JUMPIF                           R11 ; [+48]
      300 GETUPVAL                         R17 0
      301 GETTABLEKS                       R17 R17 K8 ["createElement"]
      303 GETUPVAL                         R18 7
      304 DUPTABLE                         R19 K96 [{["LayoutOrder"], ["title"], ["testId"] = "ViewToggleTooltip"}]
      305 MOVE                             R20 R12
      306 CALL                             R20 0 1
      307 SETTABLEKS                       R20 R19 K11 ["LayoutOrder"]
      309 LOADK                            R22 K24 ["Plugin"]
      310 LOADK                            R23 K97 ["MaterialGridToggleTooltip"]
      311 NAMECALL                         R20 R1 K26 ["getText"]
      313 CALL                             R20 3 1
      314 SETTABLEKS                       R20 R19 K20 ["title"]
      316 GETUPVAL                         R20 0
      317 GETTABLEKS                       R20 R20 K8 ["createElement"]
      319 GETUPVAL                         R21 8
      320 DUPTABLE                         R22 K98 [{["icon"], ["onActivated"], ["size"], ["testId"] = "ViewToggle"}]
      321 GETTABLEKS                       R24 R0 K69 ["viewType"]
      323 JUMPIFNOTEQKS                    R24 K77 ["grid"] ; [+7]
      325 GETUPVAL                         R23 9
      326 GETTABLEKS                       R23 R23 K32 ["Icon"]
      328 GETTABLEKS                       R23 R23 K99 ["FourBarsHorizontalLeftAligned"]
      330 JUMP                             ; [+5]
      331 GETUPVAL                         R23 9
      332 GETTABLEKS                       R23 R23 K32 ["Icon"]
      334 GETTABLEKS                       R23 R23 K100 ["Grid"]
      336 SETTABLEKS                       R23 R22 K27 ["icon"]
      338 SETTABLEKS                       R7 R22 K28 ["onActivated"]
      340 GETUPVAL                         R23 10
      341 GETTABLEKS                       R23 R23 K35 ["XSmall"]
      343 SETTABLEKS                       R23 R22 K29 ["size"]
      345 CALL                             R20 2 -1
      346 CALL                             R17 -1 1
      347 JUMP                             ; [+1]
      348 LOADNIL                          R17
      349 SETTABLEKS                       R17 R16 K18 ["ViewToggle"]
      351 CALL                             R13 3 -1
      352 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["BuilderIcons"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Parent"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Types"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K13 ["Components"]
       51 GETTABLEKS                       R8 R8 K14 ["ViewSortMenu"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K15 ["Flags"]
       58 GETTABLEKS                       R9 R9 K16 ["getFFlagTerrainPaletteViewSort"]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R9 R2 K17 ["IconButton"]
       63 GETTABLEKS                       R10 R2 K18 ["Enums"]
       65 GETTABLEKS                       R10 R10 K19 ["InputSize"]
       67 GETTABLEKS                       R11 R5 K20 ["Contexts"]
       69 GETTABLEKS                       R11 R11 K21 ["Localization"]
       71 GETTABLEKS                       R12 R2 K22 ["SearchInput"]
       73 GETTABLEKS                       R13 R2 K18 ["Enums"]
       75 GETTABLEKS                       R13 R13 K23 ["SearchInputShape"]
       77 GETTABLEKS                       R14 R2 K24 ["Tooltip"]
       79 GETTABLEKS                       R15 R2 K25 ["View"]
       81 GETTABLEKS                       R16 R4 K26 ["createNextOrder"]
       83 GETTABLEKS                       R17 R4 K27 ["useEventCallback"]
       85 GETTABLEKS                       R18 R2 K28 ["Hooks"]
       87 GETTABLEKS                       R18 R18 K29 ["useTokens"]
       89 DUPCLOSURE                       R19 K30 [PROTO_4]
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R11
       92 CAPTURE                          VAL R18
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R17
       95 CAPTURE                          VAL R16
       96 CAPTURE                          VAL R15
       97 CAPTURE                          VAL R14
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R1
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R8
      102 CAPTURE                          VAL R12
      103 CAPTURE                          VAL R13
      104 CAPTURE                          VAL R7
      105 RETURN                           R19 1
