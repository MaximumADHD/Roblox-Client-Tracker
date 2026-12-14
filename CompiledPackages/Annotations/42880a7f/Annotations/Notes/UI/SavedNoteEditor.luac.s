PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["all"]
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R8 R0 K1 ["contexts"]
       10 GETTABLEKS                       R9 R6 K2 ["kind"]
       12 GETTABLE                         R7 R8 R9
       13 JUMPIFEQKNIL                     R7 ; [+10]
       15 MOVE                             R9 R1
       16 GETTABLEKS                       R10 R6 K3 ["describe"]
       18 MOVE                             R11 R7
       19 CALL                             R10 1 -1
       20 FASTCALL                         TABLE_INSERT ; [+2]
       21 GETIMPORT                        R8 K6 [table.insert]
       23 CALL                             R8 -1 0
       24 FORGLOOP                         R2 2 ; [-17]
       26 GETIMPORT                        R2 K8 [table.concat]
       28 MOVE                             R3 R1
       29 LOADK                            R4 K9 [" · "]
       30 CALL                             R2 2 -1
       31 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["prompt"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["onEdit"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["id"]
        9 GETUPVAL                         R2 3
       10 CALL                             R0 2 1
       11 GETUPVAL                         R1 4
       12 MOVE                             R2 R0
       13 CALL                             R1 1 0
       14 JUMPIFNOTEQKNIL                  R0 ; [+5]
       16 GETUPVAL                         R1 1
       17 GETTABLEKS                       R1 R1 K2 ["onClose"]
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["onResolvedChanged"]
        4 GETUPVAL                         R2 2
        5 GETTABLEKS                       R2 R2 K1 ["id"]
        7 GETUPVAL                         R4 3
        8 NOT                              R3 R4
        9 CALL                             R1 2 -1
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onDelete"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["id"]
        6 CALL                             R0 1 1
        7 GETUPVAL                         R1 2
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 JUMPIFNOTEQKNIL                  R0 ; [+5]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K2 ["onClose"]
       15 CALL                             R1 0 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["note"]
        2 GETTABLEKS                       R1 R1 K1 ["metadata"]
        4 GETTABLEKS                       R3 R1 K2 ["status"]
        6 JUMPIFEQKS                       R3 K3 ["done"] ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 NOT                              R3 R2
       11 JUMPIFNOT                        R3 ; [+3]
       12 GETTABLEKS                       R4 R0 K4 ["isReadOnly"]
       14 NOT                              R3 R4
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K5 ["useState"]
       18 GETTABLEKS                       R5 R1 K6 ["prompt"]
       20 CALL                             R4 1 2
       21 GETUPVAL                         R6 0
       22 GETTABLEKS                       R6 R6 K5 ["useState"]
       24 LOADNIL                          R7
       25 CALL                             R6 1 2
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K7 ["useEffect"]
       29 NEWCLOSURE                       R9 P0
       30 CAPTURE                          VAL R5
       31 CAPTURE                          VAL R1
       32 NEWTABLE                         R10 0 1
       34 GETTABLEKS                       R11 R1 K6 ["prompt"]
       36 SETLIST                          R10 R11 1 [1]
       38 CALL                             R8 2 0
       39 MOVE                             R8 R3
       40 JUMPIFNOT                        R8 ; [+14]
       41 LOADB                            R8 0
       42 GETTABLEKS                       R9 R1 K6 ["prompt"]
       44 JUMPIFEQ                         R4 R9 ; [+10]
       46 GETIMPORT                        R9 K10 [string.find]
       48 MOVE                             R10 R4
       49 LOADK                            R11 K11 ["%S"]
       50 CALL                             R9 2 1
       51 JUMPIFNOTEQKNIL                  R9 ; [+2]
       53 LOADB                            R8 0 +1
       54 LOADB                            R8 1
       55 GETUPVAL                         R9 1
       56 GETTABLEKS                       R9 R9 K12 ["useEventCallback"]
       58 NEWCLOSURE                       R10 P1
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R0
       61 CAPTURE                          VAL R1
       62 CAPTURE                          VAL R4
       63 CAPTURE                          VAL R7
       64 CALL                             R9 1 1
       65 GETUPVAL                         R10 1
       66 GETTABLEKS                       R10 R10 K12 ["useEventCallback"]
       68 NEWCLOSURE                       R11 P2
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R1
       72 CAPTURE                          VAL R2
       73 CALL                             R10 1 1
       74 GETUPVAL                         R11 1
       75 GETTABLEKS                       R11 R11 K12 ["useEventCallback"]
       77 NEWCLOSURE                       R12 P3
       78 CAPTURE                          VAL R0
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R7
       81 CALL                             R11 1 1
       82 GETUPVAL                         R12 2
       83 GETTABLEKS                       R13 R0 K13 ["onClose"]
       85 JUMPIFNOT                        R3 ; [+2]
       86 MOVE                             R14 R9
       87 JUMP                             ; [+1]
       88 LOADNIL                          R14
       89 MOVE                             R15 R3
       90 CALL                             R12 3 1
       91 GETUPVAL                         R13 1
       92 GETTABLEKS                       R13 R13 K14 ["createNextOrder"]
       94 CALL                             R13 0 1
       95 GETUPVAL                         R14 1
       96 GETTABLEKS                       R14 R14 K14 ["createNextOrder"]
       98 CALL                             R14 0 1
       99 GETUPVAL                         R15 3
      100 GETUPVAL                         R16 4
      101 GETTABLEKS                       R16 R16 K15 ["View"]
      103 DUPTABLE                         R17 K21 [{["tag"] = "col gap-small padding-medium auto-y", ["Size"], ["testId"] = "AnnotationsSavedNoteEditor"}]
      104 GETIMPORT                        R18 K24 [UDim2.fromOffset]
      106 LOADN                            R19 300
      107 LOADN                            R20 0
      108 CALL                             R18 2 1
      109 SETTABLEKS                       R18 R17 K18 ["Size"]
      111 DUPTABLE                         R18 K29 [{"Context", "Text", "Error", "Actions"}]
      112 GETUPVAL                         R19 3
      113 GETUPVAL                         R20 4
      114 GETTABLEKS                       R20 R20 K26 ["Text"]
      116 DUPTABLE                         R21 K33 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"], ["testId"] = "AnnotationsSavedNoteContext"}]
      117 GETUPVAL                         R22 5
      118 GETTABLEKS                       R23 R0 K0 ["note"]
      120 CALL                             R22 1 1
      121 SETTABLEKS                       R22 R21 K26 ["Text"]
      123 MOVE                             R22 R13
      124 CALL                             R22 0 1
      125 SETTABLEKS                       R22 R21 K31 ["LayoutOrder"]
      127 CALL                             R19 2 1
      128 SETTABLEKS                       R19 R18 K25 ["Context"]
      130 JUMPIFNOT                        R3 ; [+33]
      131 GETUPVAL                         R19 3
      132 GETUPVAL                         R20 4
      133 GETTABLEKS                       R20 R20 K34 ["TextArea"]
      135 DUPTABLE                         R21 K43 [{["label"] = "", ["text"], ["onChanged"], ["textBoxRef"], ["width"], ["size"], ["LayoutOrder"], ["testId"] = "AnnotationsSavedNoteInput"}]
      136 SETTABLEKS                       R4 R21 K37 ["text"]
      138 SETTABLEKS                       R5 R21 K38 ["onChanged"]
      140 SETTABLEKS                       R12 R21 K39 ["textBoxRef"]
      142 GETIMPORT                        R22 K46 [UDim.new]
      144 LOADN                            R23 1
      145 LOADN                            R24 0
      146 CALL                             R22 2 1
      147 SETTABLEKS                       R22 R21 K40 ["width"]
      149 GETUPVAL                         R22 4
      150 GETTABLEKS                       R22 R22 K47 ["Enums"]
      152 GETTABLEKS                       R22 R22 K48 ["InputSize"]
      154 GETTABLEKS                       R22 R22 K49 ["Medium"]
      156 SETTABLEKS                       R22 R21 K41 ["size"]
      158 MOVE                             R22 R13
      159 CALL                             R22 0 1
      160 SETTABLEKS                       R22 R21 K31 ["LayoutOrder"]
      162 CALL                             R19 2 1
      163 JUMP                             ; [+14]
      164 GETUPVAL                         R19 3
      165 GETUPVAL                         R20 4
      166 GETTABLEKS                       R20 R20 K26 ["Text"]
      168 DUPTABLE                         R21 K52 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis padding-y-small", ["LayoutOrder"], ["testId"] = "AnnotationsSavedNoteText"}]
      169 GETTABLEKS                       R22 R1 K6 ["prompt"]
      171 SETTABLEKS                       R22 R21 K26 ["Text"]
      173 MOVE                             R22 R13
      174 CALL                             R22 0 1
      175 SETTABLEKS                       R22 R21 K31 ["LayoutOrder"]
      177 CALL                             R19 2 1
      178 SETTABLEKS                       R19 R18 K26 ["Text"]
      180 JUMPIFEQKNIL                     R6 ; [+14]
      182 GETUPVAL                         R19 3
      183 GETUPVAL                         R20 4
      184 GETTABLEKS                       R20 R20 K26 ["Text"]
      186 DUPTABLE                         R21 K55 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-system-alert", ["LayoutOrder"], ["testId"] = "AnnotationsSavedNoteError"}]
      187 SETTABLEKS                       R6 R21 K26 ["Text"]
      189 MOVE                             R22 R13
      190 CALL                             R22 0 1
      191 SETTABLEKS                       R22 R21 K31 ["LayoutOrder"]
      193 CALL                             R19 2 1
      194 JUMP                             ; [+1]
      195 LOADNIL                          R19
      196 SETTABLEKS                       R19 R18 K27 ["Error"]
      198 GETUPVAL                         R19 3
      199 GETUPVAL                         R20 4
      200 GETTABLEKS                       R20 R20 K15 ["View"]
      202 DUPTABLE                         R21 K57 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      203 MOVE                             R22 R13
      204 CALL                             R22 0 1
      205 SETTABLEKS                       R22 R21 K31 ["LayoutOrder"]
      207 DUPTABLE                         R22 K62 [{"Resolve", "Delete", "Space", "Save"}]
      208 GETTABLEKS                       R24 R0 K4 ["isReadOnly"]
      210 JUMPIFNOT                        R24 ; [+2]
      211 LOADNIL                          R23
      212 JUMP                             ; [+12]
      213 GETUPVAL                         R23 3
      214 GETUPVAL                         R24 6
      215 DUPTABLE                         R25 K66 [{["isResolved"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsResolveNote"}]
      216 SETTABLEKS                       R2 R25 K63 ["isResolved"]
      218 SETTABLEKS                       R10 R25 K64 ["onActivated"]
      220 MOVE                             R26 R14
      221 CALL                             R26 0 1
      222 SETTABLEKS                       R26 R25 K31 ["LayoutOrder"]
      224 CALL                             R23 2 1
      225 SETTABLEKS                       R23 R22 K58 ["Resolve"]
      227 GETTABLEKS                       R24 R0 K4 ["isReadOnly"]
      229 JUMPIFNOT                        R24 ; [+2]
      230 LOADNIL                          R23
      231 JUMP                             ; [+66]
      232 GETUPVAL                         R23 3
      233 GETUPVAL                         R24 4
      234 GETTABLEKS                       R24 R24 K67 ["Tooltip"]
      236 DUPTABLE                         R25 K74 [{["title"] = "Delete note", ["side"], ["align"], ["hasArrow"] = False, ["LayoutOrder"]}]
      237 GETUPVAL                         R26 4
      238 GETTABLEKS                       R26 R26 K47 ["Enums"]
      240 GETTABLEKS                       R26 R26 K75 ["PopoverSide"]
      242 GETTABLEKS                       R26 R26 K76 ["Bottom"]
      244 SETTABLEKS                       R26 R25 K70 ["side"]
      246 GETUPVAL                         R26 4
      247 GETTABLEKS                       R26 R26 K47 ["Enums"]
      249 GETTABLEKS                       R26 R26 K77 ["PopoverAlign"]
      251 GETTABLEKS                       R26 R26 K78 ["Center"]
      253 SETTABLEKS                       R26 R25 K71 ["align"]
      255 MOVE                             R26 R14
      256 CALL                             R26 0 1
      257 SETTABLEKS                       R26 R25 K31 ["LayoutOrder"]
      259 DUPTABLE                         R26 K80 [{"Button"}]
      260 GETUPVAL                         R27 3
      261 GETUPVAL                         R28 4
      262 GETTABLEKS                       R28 R28 K81 ["IconButton"]
      264 DUPTABLE                         R29 K85 [{["icon"], ["size"], ["variant"], ["onActivated"], ["testId"] = "AnnotationsDeleteNote"}]
      265 GETUPVAL                         R30 4
      266 GETTABLEKS                       R30 R30 K47 ["Enums"]
      268 GETTABLEKS                       R30 R30 K86 ["IconName"]
      270 GETTABLEKS                       R30 R30 K87 ["TrashCan"]
      272 SETTABLEKS                       R30 R29 K82 ["icon"]
      274 GETUPVAL                         R30 4
      275 GETTABLEKS                       R30 R30 K47 ["Enums"]
      277 GETTABLEKS                       R30 R30 K48 ["InputSize"]
      279 GETTABLEKS                       R30 R30 K88 ["Small"]
      281 SETTABLEKS                       R30 R29 K41 ["size"]
      283 GETUPVAL                         R30 4
      284 GETTABLEKS                       R30 R30 K47 ["Enums"]
      286 GETTABLEKS                       R30 R30 K89 ["ButtonVariant"]
      288 GETTABLEKS                       R30 R30 K90 ["Utility"]
      290 SETTABLEKS                       R30 R29 K83 ["variant"]
      292 SETTABLEKS                       R11 R29 K64 ["onActivated"]
      294 CALL                             R27 2 1
      295 SETTABLEKS                       R27 R26 K79 ["Button"]
      297 CALL                             R23 3 1
      298 SETTABLEKS                       R23 R22 K59 ["Delete"]
      300 GETUPVAL                         R23 3
      301 GETUPVAL                         R24 4
      302 GETTABLEKS                       R24 R24 K15 ["View"]
      304 DUPTABLE                         R25 K92 [{["tag"] = "grow size-0-0", ["LayoutOrder"]}]
      305 MOVE                             R26 R14
      306 CALL                             R26 0 1
      307 SETTABLEKS                       R26 R25 K31 ["LayoutOrder"]
      309 CALL                             R23 2 1
      310 SETTABLEKS                       R23 R22 K60 ["Space"]
      312 JUMPIFNOT                        R2 ; [+11]
      313 GETUPVAL                         R23 3
      314 GETUPVAL                         R24 4
      315 GETTABLEKS                       R24 R24 K26 ["Text"]
      317 DUPTABLE                         R25 K96 [{["Text"] = "Resolved", ["tag"] = "auto-xy text-body-small content-muted", ["LayoutOrder"], ["testId"] = "AnnotationsResolvedLabel"}]
      318 MOVE                             R26 R14
      319 CALL                             R26 0 1
      320 SETTABLEKS                       R26 R25 K31 ["LayoutOrder"]
      322 CALL                             R23 2 1
      323 JUMP                             ; [+38]
      324 GETTABLEKS                       R24 R0 K4 ["isReadOnly"]
      326 JUMPIFNOT                        R24 ; [+2]
      327 LOADNIL                          R23
      328 JUMP                             ; [+33]
      329 GETUPVAL                         R23 3
      330 GETUPVAL                         R24 4
      331 GETTABLEKS                       R24 R24 K79 ["Button"]
      333 DUPTABLE                         R25 K99 [{["text"] = "Save", ["size"], ["variant"], ["isDisabled"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsSaveNoteEdit"}]
      334 GETUPVAL                         R26 4
      335 GETTABLEKS                       R26 R26 K47 ["Enums"]
      337 GETTABLEKS                       R26 R26 K48 ["InputSize"]
      339 GETTABLEKS                       R26 R26 K88 ["Small"]
      341 SETTABLEKS                       R26 R25 K41 ["size"]
      343 GETUPVAL                         R26 4
      344 GETTABLEKS                       R26 R26 K47 ["Enums"]
      346 GETTABLEKS                       R26 R26 K89 ["ButtonVariant"]
      348 GETTABLEKS                       R26 R26 K100 ["Emphasis"]
      350 SETTABLEKS                       R26 R25 K83 ["variant"]
      352 NOT                              R26 R8
      353 SETTABLEKS                       R26 R25 K97 ["isDisabled"]
      355 SETTABLEKS                       R9 R25 K64 ["onActivated"]
      357 MOVE                             R26 R14
      358 CALL                             R26 0 1
      359 SETTABLEKS                       R26 R25 K31 ["LayoutOrder"]
      361 CALL                             R23 2 1
      362 SETTABLEKS                       R23 R22 K61 ["Save"]
      364 CALL                             R19 3 1
      365 SETTABLEKS                       R19 R18 K28 ["Actions"]
      367 CALL                             R15 3 -1
      368 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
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
       30 GETTABLEKS                       R5 R0 K10 ["Adapters"]
       32 GETTABLEKS                       R5 R5 K11 ["Persistence"]
       34 GETTABLEKS                       R5 R5 K12 ["Types"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K13 ["Notes"]
       41 GETTABLEKS                       R6 R6 K14 ["UI"]
       43 GETTABLEKS                       R6 R6 K15 ["ResolveButton"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K16 ["Tools"]
       50 GETTABLEKS                       R7 R7 K17 ["ToolPersistence"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K13 ["Notes"]
       57 GETTABLEKS                       R8 R8 K18 ["useNoteInput"]
       59 CALL                             R7 1 1
       60 GETTABLEKS                       R8 R2 K19 ["createElement"]
       62 DUPCLOSURE                       R9 K20 [PROTO_0]
       63 CAPTURE                          VAL R6
       64 DUPCLOSURE                       R10 K21 [PROTO_5]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R9
       71 CAPTURE                          VAL R5
       72 RETURN                           R10 1
