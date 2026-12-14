PROTO_0:
        0 JUMPIFEQKS                       R0 K0 ["grid"] ; [+3]
        2 JUMPIFNOTEQKS                    R0 K1 ["list"] ; [+7]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K2 ["onViewTypeChanged"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 JUMPIFEQKS                       R0 K3 ["name"] ; [+5]
       12 JUMPIFEQKS                       R0 K4 ["recentlyUsed"] ; [+3]
       14 JUMPIFNOTEQKS                    R0 K5 ["slotNumber"] ; [+6]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K6 ["onSortTypeChanged"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K0 ["Hooks"]
        9 GETTABLEKS                       R2 R2 K2 ["usePreferences"]
       11 CALL                             R2 0 1
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K3 ["useRef"]
       15 LOADNIL                          R4
       16 CALL                             R3 1 1
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K4 ["useEventCallback"]
       20 NEWCLOSURE                       R5 P0
       21 CAPTURE                          VAL R0
       22 CALL                             R4 1 1
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K5 ["createElement"]
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K6 ["Menu"]
       29 DUPTABLE                         R7 K16 [{["anchorRef"], ["isOpen"], ["onActivated"], ["onPressedOutside"], ["align"], ["size"], ["testId"] = "terrain-material-view-sort-menu", ["items"]}]
       30 SETTABLEKS                       R3 R7 K7 ["anchorRef"]
       32 GETTABLEKS                       R8 R0 K8 ["isOpen"]
       34 SETTABLEKS                       R8 R7 K8 ["isOpen"]
       36 SETTABLEKS                       R4 R7 K9 ["onActivated"]
       38 GETTABLEKS                       R8 R0 K10 ["onPressedOutside"]
       40 SETTABLEKS                       R8 R7 K10 ["onPressedOutside"]
       42 GETUPVAL                         R8 0
       43 GETTABLEKS                       R8 R8 K17 ["Enums"]
       45 GETTABLEKS                       R8 R8 K18 ["PopoverAlign"]
       47 GETTABLEKS                       R8 R8 K19 ["End"]
       49 SETTABLEKS                       R8 R7 K11 ["align"]
       51 GETUPVAL                         R8 0
       52 GETTABLEKS                       R8 R8 K17 ["Enums"]
       54 GETTABLEKS                       R8 R8 K20 ["InputSize"]
       56 GETTABLEKS                       R8 R8 K21 ["XSmall"]
       58 SETTABLEKS                       R8 R7 K12 ["size"]
       60 NEWTABLE                         R8 0 2
       62 DUPTABLE                         R9 K23 [{"title", "items"}]
       63 GETTABLEKS                       R10 R0 K24 ["labels"]
       65 GETTABLEKS                       R10 R10 K25 ["view"]
       67 SETTABLEKS                       R10 R9 K22 ["title"]
       69 NEWTABLE                         R10 0 2
       71 DUPTABLE                         R11 K30 [{["id"] = "grid", ["text"], ["isChecked"]}]
       72 GETTABLEKS                       R12 R0 K24 ["labels"]
       74 GETTABLEKS                       R12 R12 K27 ["grid"]
       76 SETTABLEKS                       R12 R11 K28 ["text"]
       78 GETTABLEKS                       R13 R0 K31 ["viewType"]
       80 JUMPIFEQKS                       R13 K27 ["grid"] ; [+2]
       82 LOADB                            R12 0 +1
       83 LOADB                            R12 1
       84 SETTABLEKS                       R12 R11 K29 ["isChecked"]
       86 DUPTABLE                         R12 K33 [{["id"] = "list", ["text"], ["isChecked"]}]
       87 GETTABLEKS                       R13 R0 K24 ["labels"]
       89 GETTABLEKS                       R13 R13 K32 ["list"]
       91 SETTABLEKS                       R13 R12 K28 ["text"]
       93 GETTABLEKS                       R14 R0 K31 ["viewType"]
       95 JUMPIFEQKS                       R14 K32 ["list"] ; [+2]
       97 LOADB                            R13 0 +1
       98 LOADB                            R13 1
       99 SETTABLEKS                       R13 R12 K29 ["isChecked"]
      101 SETLIST                          R10 R11 2 [1]
      103 SETTABLEKS                       R10 R9 K15 ["items"]
      105 DUPTABLE                         R10 K23 [{"title", "items"}]
      106 GETTABLEKS                       R11 R0 K24 ["labels"]
      108 GETTABLEKS                       R11 R11 K34 ["sort"]
      110 SETTABLEKS                       R11 R10 K22 ["title"]
      112 NEWTABLE                         R11 0 3
      114 DUPTABLE                         R12 K36 [{["id"] = "name", ["text"], ["isChecked"]}]
      115 GETTABLEKS                       R13 R0 K24 ["labels"]
      117 GETTABLEKS                       R13 R13 K35 ["name"]
      119 SETTABLEKS                       R13 R12 K28 ["text"]
      121 GETTABLEKS                       R14 R0 K37 ["sortType"]
      123 JUMPIFEQKS                       R14 K35 ["name"] ; [+2]
      125 LOADB                            R13 0 +1
      126 LOADB                            R13 1
      127 SETTABLEKS                       R13 R12 K29 ["isChecked"]
      129 DUPTABLE                         R13 K39 [{["id"] = "recentlyUsed", ["text"], ["isChecked"]}]
      130 GETTABLEKS                       R14 R0 K24 ["labels"]
      132 GETTABLEKS                       R14 R14 K38 ["recentlyUsed"]
      134 SETTABLEKS                       R14 R13 K28 ["text"]
      136 GETTABLEKS                       R15 R0 K37 ["sortType"]
      138 JUMPIFEQKS                       R15 K38 ["recentlyUsed"] ; [+2]
      140 LOADB                            R14 0 +1
      141 LOADB                            R14 1
      142 SETTABLEKS                       R14 R13 K29 ["isChecked"]
      144 DUPTABLE                         R14 K41 [{["id"] = "slotNumber", ["text"], ["isChecked"]}]
      145 GETTABLEKS                       R15 R0 K24 ["labels"]
      147 GETTABLEKS                       R15 R15 K40 ["slotNumber"]
      149 SETTABLEKS                       R15 R14 K28 ["text"]
      151 GETTABLEKS                       R16 R0 K37 ["sortType"]
      153 JUMPIFEQKS                       R16 K40 ["slotNumber"] ; [+2]
      155 LOADB                            R15 0 +1
      156 LOADB                            R15 1
      157 SETTABLEKS                       R15 R14 K29 ["isChecked"]
      159 SETLIST                          R11 R12 3 [1]
      161 SETTABLEKS                       R11 R10 K15 ["items"]
      163 SETLIST                          R8 R9 2 [1]
      165 SETTABLEKS                       R8 R7 K15 ["items"]
      167 CALL                             R5 2 1
      168 GETUPVAL                         R6 1
      169 GETTABLEKS                       R6 R6 K5 ["createElement"]
      171 GETUPVAL                         R7 0
      172 GETTABLEKS                       R7 R7 K42 ["Tooltip"]
      174 DUPTABLE                         R8 K43 [{"title"}]
      175 GETTABLEKS                       R9 R0 K24 ["labels"]
      177 GETTABLEKS                       R9 R9 K44 ["tooltip"]
      179 SETTABLEKS                       R9 R8 K22 ["title"]
      181 DUPTABLE                         R9 K46 [{"Button"}]
      182 GETUPVAL                         R10 1
      183 GETTABLEKS                       R10 R10 K5 ["createElement"]
      185 GETUPVAL                         R11 0
      186 GETTABLEKS                       R11 R11 K47 ["IconButton"]
      188 DUPTABLE                         R12 K52 [{["ref"], ["icon"], ["isDisabled"], ["onActivated"], ["size"], ["testId"] = "terrain-material-view-sort-button"}]
      189 SETTABLEKS                       R3 R12 K48 ["ref"]
      191 GETUPVAL                         R13 0
      192 GETTABLEKS                       R13 R13 K17 ["Enums"]
      194 GETTABLEKS                       R13 R13 K53 ["IconName"]
      196 GETTABLEKS                       R13 R13 K54 ["TwoSlidersVertical"]
      198 SETTABLEKS                       R13 R12 K49 ["icon"]
      200 GETTABLEKS                       R13 R0 K50 ["isDisabled"]
      202 SETTABLEKS                       R13 R12 K50 ["isDisabled"]
      204 GETTABLEKS                       R13 R0 K55 ["onToggle"]
      206 SETTABLEKS                       R13 R12 K9 ["onActivated"]
      208 GETUPVAL                         R13 0
      209 GETTABLEKS                       R13 R13 K17 ["Enums"]
      211 GETTABLEKS                       R13 R13 K20 ["InputSize"]
      213 GETTABLEKS                       R13 R13 K21 ["XSmall"]
      215 SETTABLEKS                       R13 R12 K12 ["size"]
      217 CALL                             R10 2 1
      218 SETTABLEKS                       R10 R9 K45 ["Button"]
      220 CALL                             R6 3 1
      221 GETTABLEKS                       R7 R0 K56 ["overlayGui"]
      223 JUMPIFEQKNIL                     R7 ; [+48]
      225 GETUPVAL                         R7 1
      226 GETTABLEKS                       R7 R7 K5 ["createElement"]
      228 GETUPVAL                         R8 0
      229 GETTABLEKS                       R8 R8 K57 ["FoundationProvider"]
      231 DUPTABLE                         R9 K60 [{"colorMode", "overlayGui", "preferences"}]
      232 GETTABLEKS                       R10 R1 K61 ["Config"]
      234 GETTABLEKS                       R10 R10 K62 ["ColorMode"]
      236 GETTABLEKS                       R10 R10 K63 ["Name"]
      238 SETTABLEKS                       R10 R9 K58 ["colorMode"]
      240 GETTABLEKS                       R10 R0 K56 ["overlayGui"]
      242 SETTABLEKS                       R10 R9 K56 ["overlayGui"]
      244 DUPTABLE                         R10 K68 [{"preferredTextSize", "preferredTransparency", "reducedMotion", "scale"}]
      245 GETTABLEKS                       R11 R2 K64 ["preferredTextSize"]
      247 SETTABLEKS                       R11 R10 K64 ["preferredTextSize"]
      249 GETTABLEKS                       R11 R2 K65 ["preferredTransparency"]
      251 SETTABLEKS                       R11 R10 K65 ["preferredTransparency"]
      253 GETTABLEKS                       R11 R2 K66 ["reducedMotion"]
      255 SETTABLEKS                       R11 R10 K66 ["reducedMotion"]
      257 GETTABLEKS                       R11 R1 K61 ["Config"]
      259 GETTABLEKS                       R11 R11 K69 ["UI"]
      261 GETTABLEKS                       R11 R11 K70 ["Scale"]
      263 SETTABLEKS                       R11 R10 K67 ["scale"]
      265 SETTABLEKS                       R10 R9 K59 ["preferences"]
      267 DUPTABLE                         R10 K71 [{"Menu"}]
      268 SETTABLEKS                       R5 R10 K6 ["Menu"]
      270 CALL                             R7 3 1
      271 MOVE                             R5 R7
      272 GETUPVAL                         R7 1
      273 GETTABLEKS                       R7 R7 K5 ["createElement"]
      275 GETUPVAL                         R8 1
      276 GETTABLEKS                       R8 R8 K72 ["Fragment"]
      278 LOADNIL                          R9
      279 DUPTABLE                         R10 K73 [{"Button", "Menu"}]
      280 SETTABLEKS                       R6 R10 K45 ["Button"]
      282 SETTABLEKS                       R5 R10 K6 ["Menu"]
      284 CALL                             R7 3 -1
      285 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Types"]
       32 CALL                             R4 1 1
       33 DUPCLOSURE                       R5 K11 [PROTO_1]
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R3
       37 RETURN                           R5 1
