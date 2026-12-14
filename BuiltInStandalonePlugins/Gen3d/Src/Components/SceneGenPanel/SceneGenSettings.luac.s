PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K2 ["View"]
       10 DUPTABLE                         R4 K7 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y", ["LayoutOrder"], ["testId"]}]
       11 GETTABLEKS                       R5 R0 K5 ["LayoutOrder"]
       13 SETTABLEKS                       R5 R4 K5 ["LayoutOrder"]
       15 LOADK                            R5 K8 ["%*Row"]
       16 GETTABLEKS                       R7 R0 K9 ["name"]
       18 NAMECALL                         R5 R5 K10 ["format"]
       20 CALL                             R5 2 1
       21 SETTABLEKS                       R5 R4 K6 ["testId"]
       23 DUPTABLE                         R5 K13 [{"Label", "Value"}]
       24 GETUPVAL                         R6 1
       25 GETTABLEKS                       R6 R6 K1 ["createElement"]
       27 GETUPVAL                         R7 2
       28 GETTABLEKS                       R7 R7 K14 ["Text"]
       30 DUPTABLE                         R8 K16 [{["Text"], ["tag"] = "size-2200-0 auto-y text-body-small text-wrap text-align-x-left", ["LayoutOrder"], ["testId"]}]
       31 GETTABLEKS                       R9 R0 K17 ["labelText"]
       33 SETTABLEKS                       R9 R8 K14 ["Text"]
       35 MOVE                             R9 R1
       36 CALL                             R9 0 1
       37 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       39 LOADK                            R9 K18 ["%*Label"]
       40 GETTABLEKS                       R11 R0 K9 ["name"]
       42 NAMECALL                         R9 R9 K10 ["format"]
       44 CALL                             R9 2 1
       45 SETTABLEKS                       R9 R8 K6 ["testId"]
       47 CALL                             R6 2 1
       48 SETTABLEKS                       R6 R5 K11 ["Label"]
       50 GETUPVAL                         R6 1
       51 GETTABLEKS                       R6 R6 K1 ["createElement"]
       53 GETUPVAL                         R7 2
       54 GETTABLEKS                       R7 R7 K2 ["View"]
       56 DUPTABLE                         R8 K20 [{["tag"] = "fill auto-y clip", ["LayoutOrder"], ["testId"]}]
       57 MOVE                             R9 R1
       58 CALL                             R9 0 1
       59 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       61 LOADK                            R9 K21 ["%*Value"]
       62 GETTABLEKS                       R11 R0 K9 ["name"]
       64 NAMECALL                         R9 R9 K10 ["format"]
       66 CALL                             R9 2 1
       67 SETTABLEKS                       R9 R8 K6 ["testId"]
       69 DUPTABLE                         R9 K23 [{"Control"}]
       70 GETTABLEKS                       R10 R0 K24 ["control"]
       72 SETTABLEKS                       R10 R9 K22 ["Control"]
       74 CALL                             R6 3 1
       75 SETTABLEKS                       R6 R5 K12 ["Value"]
       77 CALL                             R2 3 -1
       78 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setBoundsAxis"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["BoundsFields"]
        6 GETTABLEKS                       R3 R3 K2 ["Size"]
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 CALL                             R2 3 0
       11 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setBoundsAxis"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["BoundsFields"]
        6 GETTABLEKS                       R3 R3 K2 ["Position"]
        8 MOVE                             R4 R0
        9 MOVE                             R5 R1
       10 CALL                             R2 3 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["SceneGen"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["GenerateLayout"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setQuality"]
        3 FASTCALL1                        TOSTRING R0 ; [+3]
        4 MOVE                             R3 R0
        5 GETIMPORT                        R2 K2 [tostring]
        7 CALL                             R2 1 1
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setUseMeshGen"]
        3 JUMPIFEQKS                       R0 K1 ["meshes"] ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["viewModel"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useContext"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K2 ["Context"]
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["createNextOrder"]
       12 CALL                             R3 0 1
       13 GETTABLEKS                       R4 R1 K4 ["bounds"]
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K5 ["useCallback"]
       18 NEWCLOSURE                       R6 P0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          UPVAL U3
       21 NEWTABLE                         R7 0 1
       23 GETTABLEKS                       R8 R1 K6 ["setBoundsAxis"]
       25 SETLIST                          R7 R8 1 [1]
       27 CALL                             R5 2 1
       28 GETUPVAL                         R6 0
       29 GETTABLEKS                       R6 R6 K5 ["useCallback"]
       31 NEWCLOSURE                       R7 P1
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U3
       34 NEWTABLE                         R8 0 1
       36 GETTABLEKS                       R9 R1 K6 ["setBoundsAxis"]
       38 SETLIST                          R8 R9 1 [1]
       40 CALL                             R6 2 1
       41 NEWCLOSURE                       R7 P2
       42 CAPTURE                          VAL R2
       43 NEWCLOSURE                       R8 P3
       44 CAPTURE                          VAL R2
       45 DUPTABLE                         R9 K14 [{["segments"], ["value"], ["onActivated"], ["size"], ["fillBehavior"], ["testId"] = "SceneGenQuality"}]
       46 NEWTABLE                         R10 0 0
       48 SETTABLEKS                       R10 R9 K7 ["segments"]
       50 GETTABLEKS                       R10 R1 K15 ["quality"]
       52 SETTABLEKS                       R10 R9 K8 ["value"]
       54 NEWCLOSURE                       R10 P4
       55 CAPTURE                          VAL R1
       56 SETTABLEKS                       R10 R9 K9 ["onActivated"]
       58 GETUPVAL                         R10 4
       59 GETTABLEKS                       R10 R10 K16 ["Enums"]
       61 GETTABLEKS                       R10 R10 K17 ["InputSize"]
       63 GETTABLEKS                       R10 R10 K18 ["Small"]
       65 SETTABLEKS                       R10 R9 K10 ["size"]
       67 GETUPVAL                         R10 4
       68 GETTABLEKS                       R10 R10 K16 ["Enums"]
       70 GETTABLEKS                       R10 R10 K19 ["FillBehavior"]
       72 GETTABLEKS                       R10 R10 K20 ["Fill"]
       74 SETTABLEKS                       R10 R9 K11 ["fillBehavior"]
       76 GETUPVAL                         R10 5
       77 LOADNIL                          R11
       78 LOADNIL                          R12
       79 FORGPREP                         R10
       80 GETTABLEKS                       R16 R9 K7 ["segments"]
       82 DUPTABLE                         R17 K23 [{"id", "text"}]
       83 GETTABLEKS                       R18 R14 K21 ["id"]
       85 SETTABLEKS                       R18 R17 K21 ["id"]
       87 GETTABLEKS                       R19 R14 K24 ["key"]
       89 LOADK                            R22 K25 ["GenerateLayout"]
       90 MOVE                             R23 R19
       91 NAMECALL                         R20 R2 K26 ["getText"]
       93 CALL                             R20 3 1
       94 MOVE                             R18 R20
       95 SETTABLEKS                       R18 R17 K22 ["text"]
       97 FASTCALL2                        TABLE_INSERT R16 R17 ; [+3]
       99 GETIMPORT                        R15 K29 [table.insert]
      101 CALL                             R15 2 0
      102 FORGLOOP                         R10 2 ; [-23]
      104 GETUPVAL                         R10 0
      105 GETTABLEKS                       R10 R10 K30 ["createElement"]
      107 GETUPVAL                         R11 4
      108 GETTABLEKS                       R11 R11 K31 ["View"]
      110 DUPTABLE                         R12 K35 [{["tag"] = "col gap-small size-full-0 auto-y", ["testId"] = "SceneGenSettings"}]
      111 DUPTABLE                         R13 K43 [{"Heading", "Size", "Position", "Models", "Quality", "Error", "Actions"}]
      112 GETUPVAL                         R14 0
      113 GETTABLEKS                       R14 R14 K30 ["createElement"]
      115 GETUPVAL                         R15 4
      116 GETTABLEKS                       R15 R15 K44 ["Text"]
      118 DUPTABLE                         R16 K47 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-align-x-left", ["LayoutOrder"]}]
      119 LOADK                            R19 K48 ["SceneGen"]
      120 LOADK                            R20 K49 ["SettingsHeading"]
      121 NAMECALL                         R17 R2 K26 ["getText"]
      123 CALL                             R17 3 1
      124 SETTABLEKS                       R17 R16 K44 ["Text"]
      126 MOVE                             R17 R3
      127 CALL                             R17 0 1
      128 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      130 CALL                             R14 2 1
      131 SETTABLEKS                       R14 R13 K36 ["Heading"]
      133 GETUPVAL                         R14 0
      134 GETTABLEKS                       R14 R14 K30 ["createElement"]
      136 GETUPVAL                         R15 6
      137 DUPTABLE                         R16 K54 [{["name"] = "SceneGenSize", ["labelText"], ["LayoutOrder"], ["control"]}]
      138 LOADK                            R19 K48 ["SceneGen"]
      139 LOADK                            R20 K55 ["SceneSize"]
      140 NAMECALL                         R17 R2 K26 ["getText"]
      142 CALL                             R17 3 1
      143 SETTABLEKS                       R17 R16 K52 ["labelText"]
      145 MOVE                             R17 R3
      146 CALL                             R17 0 1
      147 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      149 JUMPIFNOT                        R4 ; [+19]
      150 GETUPVAL                         R17 0
      151 GETTABLEKS                       R17 R17 K30 ["createElement"]
      153 GETUPVAL                         R18 7
      154 GETTABLEKS                       R18 R18 K56 ["Components"]
      156 GETTABLEKS                       R18 R18 K57 ["Vector3Input"]
      158 GETTABLEKS                       R18 R18 K58 ["Root"]
      160 DUPTABLE                         R19 K63 [{["value"], ["onChanged"], ["roundToWholeStud"] = True, ["interactable"] = True, ["testId"] = "SceneGenSize"}]
      161 GETTABLEKS                       R20 R4 K10 ["size"]
      163 SETTABLEKS                       R20 R19 K8 ["value"]
      165 SETTABLEKS                       R5 R19 K59 ["onChanged"]
      167 CALL                             R17 2 1
      168 JUMP                             ; [+1]
      169 LOADNIL                          R17
      170 SETTABLEKS                       R17 R16 K53 ["control"]
      172 CALL                             R14 2 1
      173 SETTABLEKS                       R14 R13 K37 ["Size"]
      175 GETUPVAL                         R14 0
      176 GETTABLEKS                       R14 R14 K30 ["createElement"]
      178 GETUPVAL                         R15 6
      179 DUPTABLE                         R16 K65 [{["name"] = "SceneGenPosition", ["labelText"], ["LayoutOrder"], ["control"]}]
      180 LOADK                            R19 K48 ["SceneGen"]
      181 LOADK                            R20 K38 ["Position"]
      182 NAMECALL                         R17 R2 K26 ["getText"]
      184 CALL                             R17 3 1
      185 SETTABLEKS                       R17 R16 K52 ["labelText"]
      187 MOVE                             R17 R3
      188 CALL                             R17 0 1
      189 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      191 JUMPIFNOT                        R4 ; [+19]
      192 GETUPVAL                         R17 0
      193 GETTABLEKS                       R17 R17 K30 ["createElement"]
      195 GETUPVAL                         R18 7
      196 GETTABLEKS                       R18 R18 K56 ["Components"]
      198 GETTABLEKS                       R18 R18 K57 ["Vector3Input"]
      200 GETTABLEKS                       R18 R18 K58 ["Root"]
      202 DUPTABLE                         R19 K66 [{["value"], ["onChanged"], ["roundToWholeStud"] = True, ["interactable"] = True, ["testId"] = "SceneGenPosition"}]
      203 GETTABLEKS                       R20 R4 K67 ["position"]
      205 SETTABLEKS                       R20 R19 K8 ["value"]
      207 SETTABLEKS                       R6 R19 K59 ["onChanged"]
      209 CALL                             R17 2 1
      210 JUMP                             ; [+1]
      211 LOADNIL                          R17
      212 SETTABLEKS                       R17 R16 K53 ["control"]
      214 CALL                             R14 2 1
      215 SETTABLEKS                       R14 R13 K38 ["Position"]
      217 GETUPVAL                         R14 0
      218 GETTABLEKS                       R14 R14 K30 ["createElement"]
      220 GETUPVAL                         R15 6
      221 DUPTABLE                         R16 K69 [{["name"] = "SceneGenModels", ["labelText"], ["LayoutOrder"], ["control"]}]
      222 LOADK                            R19 K25 ["GenerateLayout"]
      223 LOADK                            R20 K39 ["Models"]
      224 NAMECALL                         R17 R2 K26 ["getText"]
      226 CALL                             R17 3 1
      227 SETTABLEKS                       R17 R16 K52 ["labelText"]
      229 MOVE                             R17 R3
      230 CALL                             R17 0 1
      231 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      233 GETUPVAL                         R17 0
      234 GETTABLEKS                       R17 R17 K30 ["createElement"]
      236 GETUPVAL                         R18 4
      237 GETTABLEKS                       R18 R18 K70 ["SegmentedControl"]
      239 DUPTABLE                         R19 K71 [{["testId"] = "SceneGenModels", ["segments"], ["value"], ["onActivated"], ["size"], ["fillBehavior"]}]
      240 NEWTABLE                         R20 0 2
      242 DUPTABLE                         R21 K73 [{["id"] = "procedural", ["text"]}]
      243 LOADK                            R24 K25 ["GenerateLayout"]
      244 LOADK                            R25 K74 ["ProcModels"]
      245 NAMECALL                         R22 R2 K26 ["getText"]
      247 CALL                             R22 3 1
      248 SETTABLEKS                       R22 R21 K22 ["text"]
      250 DUPTABLE                         R22 K76 [{["id"] = "meshes", ["text"]}]
      251 LOADK                            R25 K25 ["GenerateLayout"]
      252 LOADK                            R26 K77 ["ProcModelsAndMeshes"]
      253 NAMECALL                         R23 R2 K26 ["getText"]
      255 CALL                             R23 3 1
      256 SETTABLEKS                       R23 R22 K22 ["text"]
      258 SETLIST                          R20 R21 2 [1]
      260 SETTABLEKS                       R20 R19 K7 ["segments"]
      262 GETTABLEKS                       R21 R1 K78 ["useMeshGen"]
      264 JUMPIFNOT                        R21 ; [+2]
      265 LOADK                            R20 K75 ["meshes"]
      266 JUMP                             ; [+1]
      267 LOADK                            R20 K72 ["procedural"]
      268 SETTABLEKS                       R20 R19 K8 ["value"]
      270 NEWCLOSURE                       R20 P5
      271 CAPTURE                          VAL R1
      272 SETTABLEKS                       R20 R19 K9 ["onActivated"]
      274 GETUPVAL                         R20 4
      275 GETTABLEKS                       R20 R20 K16 ["Enums"]
      277 GETTABLEKS                       R20 R20 K17 ["InputSize"]
      279 GETTABLEKS                       R20 R20 K18 ["Small"]
      281 SETTABLEKS                       R20 R19 K10 ["size"]
      283 GETUPVAL                         R20 4
      284 GETTABLEKS                       R20 R20 K16 ["Enums"]
      286 GETTABLEKS                       R20 R20 K19 ["FillBehavior"]
      288 GETTABLEKS                       R20 R20 K20 ["Fill"]
      290 SETTABLEKS                       R20 R19 K11 ["fillBehavior"]
      292 CALL                             R17 2 1
      293 SETTABLEKS                       R17 R16 K53 ["control"]
      295 CALL                             R14 2 1
      296 SETTABLEKS                       R14 R13 K39 ["Models"]
      298 GETUPVAL                         R15 8
      299 GETTABLEKS                       R15 R15 K79 ["getFFlagAssistantGenerateSceneQuality"]
      301 CALL                             R15 0 1
      302 JUMPIFNOT                        R15 ; [+28]
      303 GETUPVAL                         R14 0
      304 GETTABLEKS                       R14 R14 K30 ["createElement"]
      306 GETUPVAL                         R15 6
      307 DUPTABLE                         R16 K80 [{["name"] = "SceneGenQuality", ["labelText"], ["LayoutOrder"], ["control"]}]
      308 LOADK                            R19 K25 ["GenerateLayout"]
      309 LOADK                            R20 K40 ["Quality"]
      310 NAMECALL                         R17 R2 K26 ["getText"]
      312 CALL                             R17 3 1
      313 SETTABLEKS                       R17 R16 K52 ["labelText"]
      315 MOVE                             R17 R3
      316 CALL                             R17 0 1
      317 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      319 GETUPVAL                         R17 0
      320 GETTABLEKS                       R17 R17 K30 ["createElement"]
      322 GETUPVAL                         R18 4
      323 GETTABLEKS                       R18 R18 K70 ["SegmentedControl"]
      325 MOVE                             R19 R9
      326 CALL                             R17 2 1
      327 SETTABLEKS                       R17 R16 K53 ["control"]
      329 CALL                             R14 2 1
      330 JUMP                             ; [+1]
      331 LOADNIL                          R14
      332 SETTABLEKS                       R14 R13 K40 ["Quality"]
      334 GETTABLEKS                       R15 R1 K81 ["boundsError"]
      336 JUMPIFNOT                        R15 ; [+17]
      337 GETUPVAL                         R14 0
      338 GETTABLEKS                       R14 R14 K30 ["createElement"]
      340 GETUPVAL                         R15 4
      341 GETTABLEKS                       R15 R15 K44 ["Text"]
      343 DUPTABLE                         R16 K84 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert", ["LayoutOrder"], ["testId"] = "SceneGenBoundsError"}]
      344 GETTABLEKS                       R17 R1 K81 ["boundsError"]
      346 SETTABLEKS                       R17 R16 K44 ["Text"]
      348 MOVE                             R17 R3
      349 CALL                             R17 0 1
      350 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      352 CALL                             R14 2 1
      353 JUMP                             ; [+1]
      354 LOADNIL                          R14
      355 SETTABLEKS                       R14 R13 K41 ["Error"]
      357 GETUPVAL                         R14 0
      358 GETTABLEKS                       R14 R14 K30 ["createElement"]
      360 GETUPVAL                         R15 4
      361 GETTABLEKS                       R15 R15 K31 ["View"]
      363 DUPTABLE                         R16 K86 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y", ["LayoutOrder"]}]
      364 MOVE                             R17 R3
      365 CALL                             R17 0 1
      366 SETTABLEKS                       R17 R16 K46 ["LayoutOrder"]
      368 DUPTABLE                         R17 K91 [{"Back", "Spacer", "Cancel", "Generate"}]
      369 GETUPVAL                         R18 0
      370 GETTABLEKS                       R18 R18 K30 ["createElement"]
      372 GETUPVAL                         R19 4
      373 GETTABLEKS                       R19 R19 K92 ["IconButton"]
      375 DUPTABLE                         R20 K96 [{["icon"], ["onActivated"], ["size"], ["variant"], ["LayoutOrder"], ["testId"] = "SceneGenBack"}]
      376 DUPTABLE                         R21 K97 [{"name"}]
      377 GETUPVAL                         R22 4
      378 GETTABLEKS                       R22 R22 K16 ["Enums"]
      380 GETTABLEKS                       R22 R22 K98 ["IconName"]
      382 GETTABLEKS                       R22 R22 K99 ["ChevronLargeLeft"]
      384 SETTABLEKS                       R22 R21 K50 ["name"]
      386 SETTABLEKS                       R21 R20 K93 ["icon"]
      388 GETTABLEKS                       R21 R1 K100 ["back"]
      390 SETTABLEKS                       R21 R20 K9 ["onActivated"]
      392 GETUPVAL                         R21 4
      393 GETTABLEKS                       R21 R21 K16 ["Enums"]
      395 GETTABLEKS                       R21 R21 K17 ["InputSize"]
      397 GETTABLEKS                       R21 R21 K18 ["Small"]
      399 SETTABLEKS                       R21 R20 K10 ["size"]
      401 GETUPVAL                         R21 4
      402 GETTABLEKS                       R21 R21 K16 ["Enums"]
      404 GETTABLEKS                       R21 R21 K101 ["ButtonVariant"]
      406 GETTABLEKS                       R21 R21 K102 ["Utility"]
      408 SETTABLEKS                       R21 R20 K94 ["variant"]
      410 MOVE                             R21 R3
      411 CALL                             R21 0 1
      412 SETTABLEKS                       R21 R20 K46 ["LayoutOrder"]
      414 CALL                             R18 2 1
      415 SETTABLEKS                       R18 R17 K87 ["Back"]
      417 GETUPVAL                         R18 0
      418 GETTABLEKS                       R18 R18 K30 ["createElement"]
      420 GETUPVAL                         R19 4
      421 GETTABLEKS                       R19 R19 K31 ["View"]
      423 DUPTABLE                         R20 K104 [{["tag"] = "fill", ["LayoutOrder"]}]
      424 MOVE                             R21 R3
      425 CALL                             R21 0 1
      426 SETTABLEKS                       R21 R20 K46 ["LayoutOrder"]
      428 CALL                             R18 2 1
      429 SETTABLEKS                       R18 R17 K88 ["Spacer"]
      431 GETUPVAL                         R18 0
      432 GETTABLEKS                       R18 R18 K30 ["createElement"]
      434 GETUPVAL                         R19 4
      435 GETTABLEKS                       R19 R19 K105 ["Button"]
      437 DUPTABLE                         R20 K107 [{["text"], ["onActivated"], ["size"], ["variant"], ["LayoutOrder"], ["testId"] = "SceneGenCancel"}]
      438 LOADK                            R23 K108 ["Common"]
      439 LOADK                            R24 K89 ["Cancel"]
      440 NAMECALL                         R21 R2 K26 ["getText"]
      442 CALL                             R21 3 1
      443 SETTABLEKS                       R21 R20 K22 ["text"]
      445 GETTABLEKS                       R21 R1 K109 ["close"]
      447 SETTABLEKS                       R21 R20 K9 ["onActivated"]
      449 GETUPVAL                         R21 4
      450 GETTABLEKS                       R21 R21 K16 ["Enums"]
      452 GETTABLEKS                       R21 R21 K17 ["InputSize"]
      454 GETTABLEKS                       R21 R21 K110 ["XSmall"]
      456 SETTABLEKS                       R21 R20 K10 ["size"]
      458 GETUPVAL                         R21 4
      459 GETTABLEKS                       R21 R21 K16 ["Enums"]
      461 GETTABLEKS                       R21 R21 K101 ["ButtonVariant"]
      463 GETTABLEKS                       R21 R21 K111 ["Standard"]
      465 SETTABLEKS                       R21 R20 K94 ["variant"]
      467 MOVE                             R21 R3
      468 CALL                             R21 0 1
      469 SETTABLEKS                       R21 R20 K46 ["LayoutOrder"]
      471 CALL                             R18 2 1
      472 SETTABLEKS                       R18 R17 K89 ["Cancel"]
      474 GETUPVAL                         R18 0
      475 GETTABLEKS                       R18 R18 K30 ["createElement"]
      477 GETUPVAL                         R19 4
      478 GETTABLEKS                       R19 R19 K105 ["Button"]
      480 DUPTABLE                         R20 K114 [{["text"], ["onActivated"], ["isDisabled"], ["size"], ["variant"], ["LayoutOrder"], ["testId"] = "SceneGenGenerate"}]
      481 LOADK                            R23 K48 ["SceneGen"]
      482 LOADK                            R24 K90 ["Generate"]
      483 NAMECALL                         R21 R2 K26 ["getText"]
      485 CALL                             R21 3 1
      486 SETTABLEKS                       R21 R20 K22 ["text"]
      488 GETTABLEKS                       R21 R1 K115 ["generate"]
      490 SETTABLEKS                       R21 R20 K9 ["onActivated"]
      492 LOADB                            R21 1
      493 JUMPIFEQKNIL                     R4 ; [+17]
      495 LOADB                            R21 1
      496 GETTABLEKS                       R22 R1 K81 ["boundsError"]
      498 JUMPIFNOTEQKNIL                  R22 ; [+12]
      500 GETTABLEKS                       R21 R1 K116 ["imageLoading"]
      502 JUMPIF                           R21 ; [+8]
      503 GETTABLEKS                       R22 R1 K117 ["activeRunCount"]
      505 GETTABLEKS                       R23 R1 K118 ["maxRuns"]
      507 JUMPIFLE                         R23 R22 ; [+2]
      509 LOADB                            R21 0 +1
      510 LOADB                            R21 1
      511 SETTABLEKS                       R21 R20 K112 ["isDisabled"]
      513 GETUPVAL                         R21 4
      514 GETTABLEKS                       R21 R21 K16 ["Enums"]
      516 GETTABLEKS                       R21 R21 K17 ["InputSize"]
      518 GETTABLEKS                       R21 R21 K110 ["XSmall"]
      520 SETTABLEKS                       R21 R20 K10 ["size"]
      522 GETUPVAL                         R21 4
      523 GETTABLEKS                       R21 R21 K16 ["Enums"]
      525 GETTABLEKS                       R21 R21 K101 ["ButtonVariant"]
      527 GETTABLEKS                       R21 R21 K119 ["Emphasis"]
      529 SETTABLEKS                       R21 R20 K94 ["variant"]
      531 MOVE                             R21 R3
      532 CALL                             R21 0 1
      533 SETTABLEKS                       R21 R20 K46 ["LayoutOrder"]
      535 CALL                             R18 2 1
      536 SETTABLEKS                       R18 R17 K90 ["Generate"]
      538 CALL                             R14 3 1
      539 SETTABLEKS                       R14 R13 K42 ["Actions"]
      541 CALL                             R10 3 -1
      542 RETURN                           R10 -1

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
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R5 R5 K12 ["Contexts"]
       44 GETTABLEKS                       R5 R5 K13 ["Localization"]
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Util"]
       52 GETTABLEKS                       R7 R7 K16 ["SceneGenViewModel"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K17 ["Bin"]
       59 GETTABLEKS                       R8 R8 K18 ["Common"]
       61 GETTABLEKS                       R8 R8 K19 ["defineLuaFlags"]
       63 CALL                             R7 1 1
       64 GETTABLEKS                       R8 R2 K20 ["Constants"]
       66 GETTABLEKS                       R8 R8 K21 ["Enums"]
       68 GETTABLEKS                       R8 R8 K22 ["SceneQuality"]
       70 DUPTABLE                         R9 K27 [{["Procedural"] = "procedural", ["Meshes"] = "meshes"}]
       71 NEWTABLE                         R10 0 4
       73 DUPTABLE                         R11 K31 [{["id"], ["key"] = "QualityMinimal"}]
       74 GETTABLEKS                       R12 R8 K32 ["Minimal"]
       76 SETTABLEKS                       R12 R11 K28 ["id"]
       78 DUPTABLE                         R12 K34 [{["id"], ["key"] = "QualityLow"}]
       79 GETTABLEKS                       R13 R8 K35 ["Low"]
       81 SETTABLEKS                       R13 R12 K28 ["id"]
       83 DUPTABLE                         R13 K37 [{["id"], ["key"] = "QualityMedium"}]
       84 GETTABLEKS                       R14 R8 K38 ["Medium"]
       86 SETTABLEKS                       R14 R13 K28 ["id"]
       88 DUPTABLE                         R14 K40 [{["id"], ["key"] = "QualityHigh"}]
       89 GETTABLEKS                       R15 R8 K41 ["High"]
       91 SETTABLEKS                       R15 R14 K28 ["id"]
       93 SETLIST                          R10 R11 4 [1]
       95 DUPCLOSURE                       R11 K42 [PROTO_0]
       96 CAPTURE                          VAL R4
       97 CAPTURE                          VAL R3
       98 CAPTURE                          VAL R1
       99 DUPCLOSURE                       R12 K43 [PROTO_7]
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R5
      102 CAPTURE                          VAL R4
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R1
      105 CAPTURE                          VAL R10
      106 CAPTURE                          VAL R11
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R7
      109 RETURN                           R12 1
