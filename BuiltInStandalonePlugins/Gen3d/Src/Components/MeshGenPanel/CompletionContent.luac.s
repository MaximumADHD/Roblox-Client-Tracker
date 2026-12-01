PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["createNextOrder"]
        7 CALL                             R2 0 1
        8 GETTABLEKS                       R3 R0 K1 ["generation"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["isInProgress"]
       13 MOVE                             R5 R3
       14 CALL                             R4 1 1
       15 JUMPIFNOT                        R3 ; [+6]
       16 GETUPVAL                         R7 2
       17 GETTABLEKS                       R8 R3 K4 ["status"]
       19 GETTABLE                         R6 R7 R8
       20 ORK                              R5 R6 K3 [""]
       21 JUMP                             ; [+1]
       22 LOADK                            R5 K3 [""]
       23 JUMPIFNOT                        R3 ; [+15]
       24 GETTABLEKS                       R6 R3 K5 ["errorMessage"]
       26 JUMPIF                           R6 ; [+13]
       27 GETUPVAL                         R7 3
       28 GETTABLEKS                       R8 R3 K4 ["status"]
       30 GETTABLE                         R6 R7 R8
       31 JUMPIF                           R6 ; [+8]
       32 GETUPVAL                         R7 2
       33 GETTABLEKS                       R8 R3 K4 ["status"]
       35 GETTABLE                         R6 R7 R8
       36 JUMPIF                           R6 ; [+3]
       37 LOADK                            R6 K3 [""]
       38 JUMP                             ; [+1]
       39 LOADK                            R6 K3 [""]
       40 JUMPIFNOT                        R3 ; [+11]
       41 LOADK                            R7 K6 ["%* · %* triangles"]
       42 GETTABLEKS                       R9 R0 K7 ["modelName"]
       44 GETUPVAL                         R10 4
       45 GETTABLEKS                       R11 R3 K8 ["maxTriangles"]
       47 CALL                             R10 1 1
       48 NAMECALL                         R7 R7 K9 ["format"]
       50 CALL                             R7 3 1
       51 JUMP                             ; [+2]
       52 GETTABLEKS                       R7 R0 K7 ["modelName"]
       54 GETUPVAL                         R8 5
       55 GETTABLEKS                       R8 R8 K10 ["createElement"]
       57 GETUPVAL                         R9 6
       58 GETTABLEKS                       R9 R9 K11 ["View"]
       60 DUPTABLE                         R10 K15 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
       61 GETTABLEKS                       R11 R0 K14 ["LayoutOrder"]
       63 SETTABLEKS                       R11 R10 K14 ["LayoutOrder"]
       65 DUPTABLE                         R11 K18 [{"Status", "Columns"}]
       66 GETUPVAL                         R12 5
       67 GETTABLEKS                       R12 R12 K10 ["createElement"]
       69 GETUPVAL                         R13 6
       70 GETTABLEKS                       R13 R13 K11 ["View"]
       72 DUPTABLE                         R14 K20 [{["tag"] = "row align-y-center gap-small auto-xy", ["LayoutOrder"]}]
       73 MOVE                             R15 R1
       74 CALL                             R15 0 1
       75 SETTABLEKS                       R15 R14 K14 ["LayoutOrder"]
       77 DUPTABLE                         R15 K23 [{"Spinner", "Text"}]
       78 JUMPIFNOT                        R4 ; [+22]
       79 GETUPVAL                         R16 5
       80 GETTABLEKS                       R16 R16 K10 ["createElement"]
       82 GETUPVAL                         R17 6
       83 GETTABLEKS                       R17 R17 K24 ["Loading"]
       85 DUPTABLE                         R18 K26 [{"size", "LayoutOrder"}]
       86 GETUPVAL                         R19 6
       87 GETTABLEKS                       R19 R19 K27 ["Enums"]
       89 GETTABLEKS                       R19 R19 K28 ["IconSize"]
       91 GETTABLEKS                       R19 R19 K29 ["Small"]
       93 SETTABLEKS                       R19 R18 K25 ["size"]
       95 MOVE                             R19 R1
       96 CALL                             R19 0 1
       97 SETTABLEKS                       R19 R18 K14 ["LayoutOrder"]
       99 CALL                             R16 2 1
      100 JUMP                             ; [+1]
      101 LOADNIL                          R16
      102 SETTABLEKS                       R16 R15 K21 ["Spinner"]
      104 GETUPVAL                         R16 5
      105 GETTABLEKS                       R16 R16 K10 ["createElement"]
      107 GETUPVAL                         R17 6
      108 GETTABLEKS                       R17 R17 K22 ["Text"]
      110 DUPTABLE                         R18 K31 [{["Text"], ["tag"] = "auto-xy text-body-small content-emphasis", ["LayoutOrder"]}]
      111 SETTABLEKS                       R5 R18 K22 ["Text"]
      113 MOVE                             R19 R1
      114 CALL                             R19 0 1
      115 SETTABLEKS                       R19 R18 K14 ["LayoutOrder"]
      117 CALL                             R16 2 1
      118 SETTABLEKS                       R16 R15 K22 ["Text"]
      120 CALL                             R12 3 1
      121 SETTABLEKS                       R12 R11 K16 ["Status"]
      123 GETUPVAL                         R12 5
      124 GETTABLEKS                       R12 R12 K10 ["createElement"]
      126 GETUPVAL                         R13 6
      127 GETTABLEKS                       R13 R13 K11 ["View"]
      129 DUPTABLE                         R14 K33 [{["tag"] = "row gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      130 MOVE                             R15 R1
      131 CALL                             R15 0 1
      132 SETTABLEKS                       R15 R14 K14 ["LayoutOrder"]
      134 DUPTABLE                         R15 K36 [{"Inputs", "Output"}]
      135 GETUPVAL                         R16 5
      136 GETTABLEKS                       R16 R16 K10 ["createElement"]
      138 GETUPVAL                         R17 6
      139 GETTABLEKS                       R17 R17 K11 ["View"]
      141 DUPTABLE                         R18 K38 [{["tag"] = "col fill gap-small auto-y", ["LayoutOrder"]}]
      142 MOVE                             R19 R1
      143 CALL                             R19 0 1
      144 SETTABLEKS                       R19 R18 K14 ["LayoutOrder"]
      146 DUPTABLE                         R19 K43 [{"Title", "Image", "Prompt", "Details"}]
      147 GETUPVAL                         R20 5
      148 GETTABLEKS                       R20 R20 K10 ["createElement"]
      150 GETUPVAL                         R21 6
      151 GETTABLEKS                       R21 R21 K22 ["Text"]
      153 DUPTABLE                         R22 K45 [{["Text"] = "Inputs", ["tag"] = "auto-xy text-title-small content-emphasis", ["LayoutOrder"]}]
      154 MOVE                             R23 R1
      155 CALL                             R23 0 1
      156 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      158 CALL                             R20 2 1
      159 SETTABLEKS                       R20 R19 K39 ["Title"]
      161 GETUPVAL                         R20 5
      162 GETTABLEKS                       R20 R20 K10 ["createElement"]
      164 GETUPVAL                         R21 6
      165 GETTABLEKS                       R21 R21 K11 ["View"]
      167 DUPTABLE                         R22 K47 [{["tag"] = "size-2000-2000 radius-medium bg-surface-200", ["LayoutOrder"]}]
      168 MOVE                             R23 R1
      169 CALL                             R23 0 1
      170 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      172 DUPTABLE                         R23 K48 [{"Image"}]
      173 GETUPVAL                         R24 5
      174 GETTABLEKS                       R24 R24 K10 ["createElement"]
      176 GETUPVAL                         R25 6
      177 GETTABLEKS                       R25 R25 K40 ["Image"]
      179 DUPTABLE                         R26 K51 [{["Image"], ["ScaleType"], ["tag"] = "size-full radius-medium"}]
      180 JUMPIFNOT                        R3 ; [+3]
      181 GETTABLEKS                       R27 R3 K52 ["referenceImage"]
      183 JUMP                             ; [+1]
      184 LOADNIL                          R27
      185 SETTABLEKS                       R27 R26 K40 ["Image"]
      187 GETIMPORT                        R27 K55 [Enum.ScaleType.Fit]
      189 SETTABLEKS                       R27 R26 K49 ["ScaleType"]
      191 CALL                             R24 2 1
      192 SETTABLEKS                       R24 R23 K40 ["Image"]
      194 CALL                             R20 3 1
      195 SETTABLEKS                       R20 R19 K40 ["Image"]
      197 GETUPVAL                         R20 5
      198 GETTABLEKS                       R20 R20 K10 ["createElement"]
      200 GETUPVAL                         R21 6
      201 GETTABLEKS                       R21 R21 K22 ["Text"]
      203 DUPTABLE                         R22 K57 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis", ["LayoutOrder"]}]
      204 GETTABLEKS                       R23 R0 K58 ["prompt"]
      206 SETTABLEKS                       R23 R22 K22 ["Text"]
      208 MOVE                             R23 R1
      209 CALL                             R23 0 1
      210 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      212 CALL                             R20 2 1
      213 SETTABLEKS                       R20 R19 K41 ["Prompt"]
      215 GETUPVAL                         R20 5
      216 GETTABLEKS                       R20 R20 K10 ["createElement"]
      218 GETUPVAL                         R21 6
      219 GETTABLEKS                       R21 R21 K22 ["Text"]
      221 DUPTABLE                         R22 K60 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"]}]
      222 SETTABLEKS                       R7 R22 K22 ["Text"]
      224 MOVE                             R23 R1
      225 CALL                             R23 0 1
      226 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      228 CALL                             R20 2 1
      229 SETTABLEKS                       R20 R19 K42 ["Details"]
      231 CALL                             R16 3 1
      232 SETTABLEKS                       R16 R15 K34 ["Inputs"]
      234 GETUPVAL                         R16 5
      235 GETTABLEKS                       R16 R16 K10 ["createElement"]
      237 GETUPVAL                         R17 6
      238 GETTABLEKS                       R17 R17 K11 ["View"]
      240 DUPTABLE                         R18 K38 [{["tag"] = "col fill gap-small auto-y", ["LayoutOrder"]}]
      241 MOVE                             R19 R1
      242 CALL                             R19 0 1
      243 SETTABLEKS                       R19 R18 K14 ["LayoutOrder"]
      245 DUPTABLE                         R19 K63 [{"Header", "Preview"}]
      246 GETUPVAL                         R20 5
      247 GETTABLEKS                       R20 R20 K10 ["createElement"]
      249 GETUPVAL                         R21 6
      250 GETTABLEKS                       R21 R21 K11 ["View"]
      252 DUPTABLE                         R22 K65 [{["tag"] = "row align-y-center size-full-0 auto-y", ["LayoutOrder"]}]
      253 MOVE                             R23 R1
      254 CALL                             R23 0 1
      255 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      257 DUPTABLE                         R23 K67 [{"Title", "Spacer", "Status"}]
      258 GETUPVAL                         R24 5
      259 GETTABLEKS                       R24 R24 K10 ["createElement"]
      261 GETUPVAL                         R25 6
      262 GETTABLEKS                       R25 R25 K22 ["Text"]
      264 DUPTABLE                         R26 K68 [{["Text"] = "Output", ["tag"] = "auto-xy text-title-small content-emphasis", ["LayoutOrder"]}]
      265 MOVE                             R27 R1
      266 CALL                             R27 0 1
      267 SETTABLEKS                       R27 R26 K14 ["LayoutOrder"]
      269 CALL                             R24 2 1
      270 SETTABLEKS                       R24 R23 K39 ["Title"]
      272 GETUPVAL                         R24 5
      273 GETTABLEKS                       R24 R24 K10 ["createElement"]
      275 GETUPVAL                         R25 6
      276 GETTABLEKS                       R25 R25 K11 ["View"]
      278 DUPTABLE                         R26 K70 [{["tag"] = "fill", ["LayoutOrder"]}]
      279 MOVE                             R27 R1
      280 CALL                             R27 0 1
      281 SETTABLEKS                       R27 R26 K14 ["LayoutOrder"]
      283 CALL                             R24 2 1
      284 SETTABLEKS                       R24 R23 K66 ["Spacer"]
      286 GETUPVAL                         R24 5
      287 GETTABLEKS                       R24 R24 K10 ["createElement"]
      289 GETUPVAL                         R25 6
      290 GETTABLEKS                       R25 R25 K22 ["Text"]
      292 DUPTABLE                         R26 K72 [{["Text"], ["tag"] = "auto-xy text-body-small content-muted", ["LayoutOrder"]}]
      293 SETTABLEKS                       R5 R26 K22 ["Text"]
      295 MOVE                             R27 R1
      296 CALL                             R27 0 1
      297 SETTABLEKS                       R27 R26 K14 ["LayoutOrder"]
      299 CALL                             R24 2 1
      300 SETTABLEKS                       R24 R23 K16 ["Status"]
      302 CALL                             R20 3 1
      303 SETTABLEKS                       R20 R19 K61 ["Header"]
      305 GETUPVAL                         R20 5
      306 GETTABLEKS                       R20 R20 K10 ["createElement"]
      308 GETUPVAL                         R21 6
      309 GETTABLEKS                       R21 R21 K11 ["View"]
      311 DUPTABLE                         R22 K47 [{["tag"] = "size-2000-2000 radius-medium bg-surface-200", ["LayoutOrder"]}]
      312 MOVE                             R23 R1
      313 CALL                             R23 0 1
      314 SETTABLEKS                       R23 R22 K14 ["LayoutOrder"]
      316 DUPTABLE                         R23 K74 [{"Skeleton", "Text"}]
      317 JUMPIFNOT                        R4 ; [+22]
      318 GETUPVAL                         R24 5
      319 GETTABLEKS                       R24 R24 K10 ["createElement"]
      321 GETUPVAL                         R25 6
      322 GETTABLEKS                       R25 R25 K73 ["Skeleton"]
      324 DUPTABLE                         R26 K78 [{["tag"] = "size-full", ["radius"], ["ZIndex"]}]
      325 GETUPVAL                         R27 6
      326 GETTABLEKS                       R27 R27 K27 ["Enums"]
      328 GETTABLEKS                       R27 R27 K79 ["Radius"]
      330 GETTABLEKS                       R27 R27 K80 ["Medium"]
      332 SETTABLEKS                       R27 R26 K76 ["radius"]
      334 MOVE                             R27 R2
      335 CALL                             R27 0 1
      336 SETTABLEKS                       R27 R26 K77 ["ZIndex"]
      338 CALL                             R24 2 1
      339 JUMP                             ; [+1]
      340 LOADNIL                          R24
      341 SETTABLEKS                       R24 R23 K73 ["Skeleton"]
      343 GETUPVAL                         R24 5
      344 GETTABLEKS                       R24 R24 K10 ["createElement"]
      346 GETUPVAL                         R25 6
      347 GETTABLEKS                       R25 R25 K22 ["Text"]
      349 DUPTABLE                         R26 K82 [{["Text"], ["tag"] = "size-full-full text-body-small text-wrap content-default", ["ZIndex"]}]
      350 SETTABLEKS                       R6 R26 K22 ["Text"]
      352 MOVE                             R27 R2
      353 CALL                             R27 0 1
      354 SETTABLEKS                       R27 R26 K77 ["ZIndex"]
      356 CALL                             R24 2 1
      357 SETTABLEKS                       R24 R23 K22 ["Text"]
      359 CALL                             R20 3 1
      360 SETTABLEKS                       R20 R19 K62 ["Preview"]
      362 CALL                             R16 3 1
      363 SETTABLEKS                       R16 R15 K35 ["Output"]
      365 CALL                             R12 3 1
      366 SETTABLEKS                       R12 R11 K17 ["Columns"]
      368 CALL                             R8 3 -1
      369 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Gen3dCore"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["ReactUtils"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Util"]
       41 GETTABLEKS                       R6 R6 K13 ["MeshGenViewModel"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Src"]
       48 GETTABLEKS                       R7 R7 K12 ["Util"]
       50 GETTABLEKS                       R7 R7 K14 ["formatCount"]
       52 CALL                             R6 1 1
       53 GETTABLEKS                       R7 R2 K15 ["Gen3dTypes"]
       55 GETTABLEKS                       R7 R7 K16 ["Enums"]
       57 GETTABLEKS                       R7 R7 K17 ["PreviewState"]
       59 NEWTABLE                         R8 8 0
       61 GETTABLEKS                       R9 R7 K18 ["Generating"]
       63 LOADK                            R10 K19 ["Generating..."]
       64 SETTABLE                         R10 R8 R9
       65 GETTABLEKS                       R9 R7 K20 ["GenerationFailed"]
       67 LOADK                            R10 K21 ["Generation failed"]
       68 SETTABLE                         R10 R8 R9
       69 GETTABLEKS                       R9 R7 K22 ["Materializing"]
       71 LOADK                            R10 K23 ["Placing..."]
       72 SETTABLE                         R10 R8 R9
       73 GETTABLEKS                       R9 R7 K24 ["Materialized"]
       75 LOADK                            R10 K25 ["Placed"]
       76 SETTABLE                         R10 R8 R9
       77 GETTABLEKS                       R9 R7 K26 ["MaterializeFailed"]
       79 LOADK                            R10 K27 ["Placing failed"]
       80 SETTABLE                         R10 R8 R9
       81 NEWTABLE                         R9 4 0
       83 GETTABLEKS                       R10 R7 K18 ["Generating"]
       85 LOADK                            R11 K28 ["Generating mesh..."]
       86 SETTABLE                         R11 R9 R10
       87 GETTABLEKS                       R10 R7 K22 ["Materializing"]
       89 LOADK                            R11 K29 ["Placing mesh in the workspace..."]
       90 SETTABLE                         R11 R9 R10
       91 GETTABLEKS                       R10 R7 K24 ["Materialized"]
       93 LOADK                            R11 K30 ["Mesh placed in the workspace"]
       94 SETTABLE                         R11 R9 R10
       95 DUPCLOSURE                       R10 K31 [PROTO_0]
       96 CAPTURE                          VAL R4
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R6
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R1
      103 GETTABLEKS                       R11 R3 K32 ["memo"]
      105 MOVE                             R12 R10
      106 CALL                             R11 1 -1
      107 RETURN                           R11 -1
