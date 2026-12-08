PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 RETURN                           R0 0

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 RETURN                           R0 0

PROTO_5:
        0 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K1 ["Dictionary"]
        7 GETTABLEKS                       R3 R3 K2 ["join"]
        9 MOVE                             R4 R0
       10 DUPTABLE                         R5 K6 [{["Text"] = "Hello world from Footer", ["Size"]}]
       11 GETIMPORT                        R6 K9 [UDim2.fromScale]
       13 LOADN                            R7 1
       14 LOADN                            R8 0
       15 CALL                             R6 2 1
       16 SETTABLEKS                       R6 R5 K5 ["Size"]
       18 CALL                             R3 2 -1
       19 CALL                             R1 -1 -1
       20 RETURN                           R1 -1

PROTO_7:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Model"]
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K2 [Instance.new]
        6 LOADK                            R2 K4 ["Part"]
        7 CALL                             R1 1 1
        8 SETTABLEKS                       R0 R1 K5 ["Parent"]
       10 DUPTABLE                         R2 K17 [{["AssetData"], ["AssetInstance"], ["ActionText"] = "Insert", ["OnClickAction"], ["OnClickCreator"], ["OnClickContext"], ["Favorites"], ["Voting"], ["OnVoteUp"], ["OnVoteDown"]}]
       11 DUPTABLE                         R3 K21 [{"Asset", "Creator", "Thumbnail"}]
       12 DUPTABLE                         R4 K37 [{["TypeId"] = 10, ["Updated"] = "6/14/2016 6:43:37 PM", ["Id"] = 1234, ["AssetGenres"], ["Description"] = "Cause heck, why not? \r\n\r\nA pine tree is cool, right? And here is some very long text that I have added specificially to test wrapping.", ["Name"] = "Pine Tree with a very long name", ["IsEndorsed"] = True, ["Created"] = "10/21/2014 8:59:44 PM"}]
       13 NEWTABLE                         R5 0 0
       15 SETTABLEKS                       R5 R4 K28 ["AssetGenres"]
       17 SETTABLEKS                       R4 R3 K18 ["Asset"]
       19 DUPTABLE                         R4 K42 [{["Name"] = "Someone", ["Type"] = 1, ["Id"] = 5678}]
       20 SETTABLEKS                       R4 R3 K19 ["Creator"]
       22 DUPTABLE                         R4 K50 [{["EndpointType"] = "Avatar", ["Url"] = "rbxasset://textures/face.png", ["Final"] = True, ["UserId"] = 0}]
       23 SETTABLEKS                       R4 R3 K20 ["Thumbnail"]
       25 SETTABLEKS                       R3 R2 K6 ["AssetData"]
       27 SETTABLEKS                       R0 R2 K7 ["AssetInstance"]
       29 DUPCLOSURE                       R3 K51 [PROTO_0]
       30 SETTABLEKS                       R3 R2 K10 ["OnClickAction"]
       32 DUPCLOSURE                       R3 K52 [PROTO_1]
       33 SETTABLEKS                       R3 R2 K11 ["OnClickCreator"]
       35 DUPCLOSURE                       R3 K53 [PROTO_2]
       36 SETTABLEKS                       R3 R2 K12 ["OnClickContext"]
       38 DUPTABLE                         R3 K59 [{["Count"] = 10500, ["IsFavorited"] = False, ["OnClick"]}]
       39 DUPCLOSURE                       R4 K60 [PROTO_3]
       40 SETTABLEKS                       R4 R3 K58 ["OnClick"]
       42 SETTABLEKS                       R3 R2 K13 ["Favorites"]
       44 DUPTABLE                         R3 K65 [{["UpVotes"] = 5, ["DownVotes"] = 4}]
       45 SETTABLEKS                       R3 R2 K14 ["Voting"]
       47 DUPCLOSURE                       R3 K66 [PROTO_4]
       48 SETTABLEKS                       R3 R2 K15 ["OnVoteUp"]
       50 DUPCLOSURE                       R3 K67 [PROTO_5]
       51 SETTABLEKS                       R3 R2 K16 ["OnVoteDown"]
       53 DUPTABLE                         R3 K79 [{"Basic", "BasicNoDescription", "BasicVideo", "BasicWithISODates", "BasicWithRawDates", "BasicWithDescriptionLinks", "NoVoting", "Scrolling", "FontFamily", "Narrow", "Footer"}]
       54 GETUPVAL                         R4 0
       55 GETTABLEKS                       R4 R4 K80 ["createElement"]
       57 GETUPVAL                         R5 1
       58 DUPTABLE                         R6 K82 [{"Size"}]
       59 GETIMPORT                        R7 K85 [UDim2.fromOffset]
       61 LOADN                            R8 368
       62 LOADN                            R9 700
       63 CALL                             R7 2 1
       64 SETTABLEKS                       R7 R6 K81 ["Size"]
       66 DUPTABLE                         R7 K87 [{"AssetPreview"}]
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K80 ["createElement"]
       70 GETUPVAL                         R9 2
       71 GETUPVAL                         R10 3
       72 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
       74 GETTABLEKS                       R10 R10 K89 ["join"]
       76 MOVE                             R11 R2
       77 DUPTABLE                         R12 K82 [{"Size"}]
       78 GETIMPORT                        R13 K90 [UDim2.new]
       80 LOADN                            R14 0
       81 LOADN                            R15 368
       82 LOADN                            R16 1
       83 LOADN                            R17 0
       84 CALL                             R13 4 1
       85 SETTABLEKS                       R13 R12 K81 ["Size"]
       87 CALL                             R10 2 -1
       88 CALL                             R8 -1 1
       89 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
       91 CALL                             R4 3 1
       92 SETTABLEKS                       R4 R3 K68 ["Basic"]
       94 GETUPVAL                         R4 0
       95 GETTABLEKS                       R4 R4 K80 ["createElement"]
       97 GETUPVAL                         R5 1
       98 DUPTABLE                         R6 K82 [{"Size"}]
       99 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      101 LOADN                            R8 368
      102 LOADN                            R9 700
      103 CALL                             R7 2 1
      104 SETTABLEKS                       R7 R6 K81 ["Size"]
      106 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      107 GETUPVAL                         R8 0
      108 GETTABLEKS                       R8 R8 K80 ["createElement"]
      110 GETUPVAL                         R9 2
      111 GETUPVAL                         R10 3
      112 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      114 GETTABLEKS                       R10 R10 K89 ["join"]
      116 MOVE                             R11 R2
      117 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      118 GETIMPORT                        R13 K90 [UDim2.new]
      120 LOADN                            R14 0
      121 LOADN                            R15 368
      122 LOADN                            R16 1
      123 LOADN                            R17 0
      124 CALL                             R13 4 1
      125 SETTABLEKS                       R13 R12 K81 ["Size"]
      127 GETUPVAL                         R13 3
      128 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      130 GETTABLEKS                       R13 R13 K89 ["join"]
      132 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      134 DUPTABLE                         R15 K92 [{"Asset"}]
      135 GETUPVAL                         R16 3
      136 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      138 GETTABLEKS                       R16 R16 K89 ["join"]
      140 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      142 GETTABLEKS                       R17 R17 K18 ["Asset"]
      144 DUPTABLE                         R18 K93 [{"Description"}]
      145 GETUPVAL                         R19 3
      146 GETTABLEKS                       R19 R19 K94 ["None"]
      148 SETTABLEKS                       R19 R18 K29 ["Description"]
      150 CALL                             R16 2 1
      151 SETTABLEKS                       R16 R15 K18 ["Asset"]
      153 CALL                             R13 2 1
      154 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      156 CALL                             R10 2 -1
      157 CALL                             R8 -1 1
      158 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      160 CALL                             R4 3 1
      161 SETTABLEKS                       R4 R3 K69 ["BasicNoDescription"]
      163 GETUPVAL                         R4 0
      164 GETTABLEKS                       R4 R4 K80 ["createElement"]
      166 GETUPVAL                         R5 1
      167 DUPTABLE                         R6 K82 [{"Size"}]
      168 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      170 LOADN                            R8 368
      171 LOADN                            R9 700
      172 CALL                             R7 2 1
      173 SETTABLEKS                       R7 R6 K81 ["Size"]
      175 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      176 GETUPVAL                         R8 0
      177 GETTABLEKS                       R8 R8 K80 ["createElement"]
      179 GETUPVAL                         R9 2
      180 GETUPVAL                         R10 3
      181 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      183 GETTABLEKS                       R10 R10 K89 ["join"]
      185 MOVE                             R11 R2
      186 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      187 GETIMPORT                        R13 K90 [UDim2.new]
      189 LOADN                            R14 0
      190 LOADN                            R15 368
      191 LOADN                            R16 1
      192 LOADN                            R17 0
      193 CALL                             R13 4 1
      194 SETTABLEKS                       R13 R12 K81 ["Size"]
      196 GETUPVAL                         R13 3
      197 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      199 GETTABLEKS                       R13 R13 K89 ["join"]
      201 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      203 DUPTABLE                         R15 K92 [{"Asset"}]
      204 GETUPVAL                         R16 3
      205 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      207 GETTABLEKS                       R16 R16 K89 ["join"]
      209 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      211 GETTABLEKS                       R17 R17 K18 ["Asset"]
      213 DUPTABLE                         R18 K96 [{["Id"] = 5608250999, ["TypeId"]}]
      214 GETIMPORT                        R19 K100 [Enum.AssetType.Video]
      216 GETTABLEKS                       R19 R19 K101 ["Value"]
      218 SETTABLEKS                       R19 R18 K22 ["TypeId"]
      220 CALL                             R16 2 1
      221 SETTABLEKS                       R16 R15 K18 ["Asset"]
      223 CALL                             R13 2 1
      224 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      226 CALL                             R10 2 -1
      227 CALL                             R8 -1 1
      228 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      230 CALL                             R4 3 1
      231 SETTABLEKS                       R4 R3 K70 ["BasicVideo"]
      233 GETUPVAL                         R4 0
      234 GETTABLEKS                       R4 R4 K80 ["createElement"]
      236 GETUPVAL                         R5 1
      237 DUPTABLE                         R6 K82 [{"Size"}]
      238 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      240 LOADN                            R8 368
      241 LOADN                            R9 700
      242 CALL                             R7 2 1
      243 SETTABLEKS                       R7 R6 K81 ["Size"]
      245 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      246 GETUPVAL                         R8 0
      247 GETTABLEKS                       R8 R8 K80 ["createElement"]
      249 GETUPVAL                         R9 2
      250 GETUPVAL                         R10 3
      251 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      253 GETTABLEKS                       R10 R10 K89 ["join"]
      255 MOVE                             R11 R2
      256 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      257 GETIMPORT                        R13 K90 [UDim2.new]
      259 LOADN                            R14 0
      260 LOADN                            R15 368
      261 LOADN                            R16 1
      262 LOADN                            R17 0
      263 CALL                             R13 4 1
      264 SETTABLEKS                       R13 R12 K81 ["Size"]
      266 GETUPVAL                         R13 3
      267 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      269 GETTABLEKS                       R13 R13 K89 ["join"]
      271 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      273 DUPTABLE                         R15 K92 [{"Asset"}]
      274 GETUPVAL                         R16 3
      275 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      277 GETTABLEKS                       R16 R16 K89 ["join"]
      279 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      281 GETTABLEKS                       R17 R17 K18 ["Asset"]
      283 DUPTABLE                         R18 K104 [{["Created"] = "2014-10-21T08:59:44Z", ["Updated"] = "2016-06-14T18:43:37Z"}]
      284 CALL                             R16 2 1
      285 SETTABLEKS                       R16 R15 K18 ["Asset"]
      287 CALL                             R13 2 1
      288 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      290 CALL                             R10 2 -1
      291 CALL                             R8 -1 1
      292 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      294 CALL                             R4 3 1
      295 SETTABLEKS                       R4 R3 K71 ["BasicWithISODates"]
      297 GETUPVAL                         R4 0
      298 GETTABLEKS                       R4 R4 K80 ["createElement"]
      300 GETUPVAL                         R5 1
      301 DUPTABLE                         R6 K82 [{"Size"}]
      302 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      304 LOADN                            R8 368
      305 LOADN                            R9 700
      306 CALL                             R7 2 1
      307 SETTABLEKS                       R7 R6 K81 ["Size"]
      309 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      310 GETUPVAL                         R8 0
      311 GETTABLEKS                       R8 R8 K80 ["createElement"]
      313 GETUPVAL                         R9 2
      314 GETUPVAL                         R10 3
      315 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      317 GETTABLEKS                       R10 R10 K89 ["join"]
      319 MOVE                             R11 R2
      320 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      321 GETIMPORT                        R13 K90 [UDim2.new]
      323 LOADN                            R14 0
      324 LOADN                            R15 368
      325 LOADN                            R16 1
      326 LOADN                            R17 0
      327 CALL                             R13 4 1
      328 SETTABLEKS                       R13 R12 K81 ["Size"]
      330 GETUPVAL                         R13 3
      331 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      333 GETTABLEKS                       R13 R13 K89 ["join"]
      335 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      337 DUPTABLE                         R15 K92 [{"Asset"}]
      338 GETUPVAL                         R16 3
      339 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      341 GETTABLEKS                       R16 R16 K89 ["join"]
      343 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      345 GETTABLEKS                       R17 R17 K18 ["Asset"]
      347 DUPTABLE                         R18 K108 [{["CreatedRaw"] = "/Date(1413925184257)/", ["UpdatedRaw"] = "/Date(1413925184257)/"}]
      348 CALL                             R16 2 1
      349 SETTABLEKS                       R16 R15 K18 ["Asset"]
      351 CALL                             R13 2 1
      352 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      354 CALL                             R10 2 -1
      355 CALL                             R8 -1 1
      356 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      358 CALL                             R4 3 1
      359 SETTABLEKS                       R4 R3 K72 ["BasicWithRawDates"]
      361 GETUPVAL                         R4 0
      362 GETTABLEKS                       R4 R4 K80 ["createElement"]
      364 GETUPVAL                         R5 1
      365 DUPTABLE                         R6 K82 [{"Size"}]
      366 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      368 LOADN                            R8 368
      369 LOADN                            R9 700
      370 CALL                             R7 2 1
      371 SETTABLEKS                       R7 R6 K81 ["Size"]
      373 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      374 GETUPVAL                         R8 0
      375 GETTABLEKS                       R8 R8 K80 ["createElement"]
      377 GETUPVAL                         R9 2
      378 GETUPVAL                         R10 3
      379 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      381 GETTABLEKS                       R10 R10 K89 ["join"]
      383 MOVE                             R11 R2
      384 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      385 GETIMPORT                        R13 K90 [UDim2.new]
      387 LOADN                            R14 0
      388 LOADN                            R15 368
      389 LOADN                            R16 1
      390 LOADN                            R17 0
      391 CALL                             R13 4 1
      392 SETTABLEKS                       R13 R12 K81 ["Size"]
      394 GETUPVAL                         R13 3
      395 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      397 GETTABLEKS                       R13 R13 K89 ["join"]
      399 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      401 DUPTABLE                         R15 K92 [{"Asset"}]
      402 GETUPVAL                         R16 3
      403 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      405 GETTABLEKS                       R16 R16 K89 ["join"]
      407 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      409 GETTABLEKS                       R17 R17 K18 ["Asset"]
      411 DUPTABLE                         R18 K110 [{["Description"] = "See the web marketplace at https://create.roblox.com/marketplace"}]
      412 CALL                             R16 2 1
      413 SETTABLEKS                       R16 R15 K18 ["Asset"]
      415 CALL                             R13 2 1
      416 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      418 CALL                             R10 2 -1
      419 CALL                             R8 -1 1
      420 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      422 CALL                             R4 3 1
      423 SETTABLEKS                       R4 R3 K73 ["BasicWithDescriptionLinks"]
      425 GETUPVAL                         R4 0
      426 GETTABLEKS                       R4 R4 K80 ["createElement"]
      428 GETUPVAL                         R5 1
      429 DUPTABLE                         R6 K82 [{"Size"}]
      430 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      432 LOADN                            R8 368
      433 LOADN                            R9 700
      434 CALL                             R7 2 1
      435 SETTABLEKS                       R7 R6 K81 ["Size"]
      437 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      438 GETUPVAL                         R8 0
      439 GETTABLEKS                       R8 R8 K80 ["createElement"]
      441 GETUPVAL                         R9 2
      442 GETUPVAL                         R10 3
      443 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      445 GETTABLEKS                       R10 R10 K89 ["join"]
      447 MOVE                             R11 R2
      448 DUPTABLE                         R12 K111 [{"Size", "Voting"}]
      449 GETIMPORT                        R13 K90 [UDim2.new]
      451 LOADN                            R14 0
      452 LOADN                            R15 368
      453 LOADN                            R16 1
      454 LOADN                            R17 0
      455 CALL                             R13 4 1
      456 SETTABLEKS                       R13 R12 K81 ["Size"]
      458 GETUPVAL                         R13 3
      459 GETTABLEKS                       R13 R13 K94 ["None"]
      461 SETTABLEKS                       R13 R12 K14 ["Voting"]
      463 CALL                             R10 2 -1
      464 CALL                             R8 -1 1
      465 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      467 CALL                             R4 3 1
      468 SETTABLEKS                       R4 R3 K74 ["NoVoting"]
      470 GETUPVAL                         R4 0
      471 GETTABLEKS                       R4 R4 K80 ["createElement"]
      473 GETUPVAL                         R5 1
      474 DUPTABLE                         R6 K82 [{"Size"}]
      475 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      477 LOADN                            R8 368
      478 LOADN                            R9 500
      479 CALL                             R7 2 1
      480 SETTABLEKS                       R7 R6 K81 ["Size"]
      482 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      483 GETUPVAL                         R8 0
      484 GETTABLEKS                       R8 R8 K80 ["createElement"]
      486 GETUPVAL                         R9 2
      487 GETUPVAL                         R10 3
      488 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      490 GETTABLEKS                       R10 R10 K89 ["join"]
      492 MOVE                             R11 R2
      493 DUPTABLE                         R12 K82 [{"Size"}]
      494 GETIMPORT                        R13 K90 [UDim2.new]
      496 LOADN                            R14 0
      497 LOADN                            R15 368
      498 LOADN                            R16 1
      499 LOADN                            R17 0
      500 CALL                             R13 4 1
      501 SETTABLEKS                       R13 R12 K81 ["Size"]
      503 CALL                             R10 2 -1
      504 CALL                             R8 -1 1
      505 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      507 CALL                             R4 3 1
      508 SETTABLEKS                       R4 R3 K75 ["Scrolling"]
      510 GETUPVAL                         R4 0
      511 GETTABLEKS                       R4 R4 K80 ["createElement"]
      513 GETUPVAL                         R5 1
      514 DUPTABLE                         R6 K82 [{"Size"}]
      515 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      517 LOADN                            R8 368
      518 LOADN                            R9 700
      519 CALL                             R7 2 1
      520 SETTABLEKS                       R7 R6 K81 ["Size"]
      522 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      523 GETUPVAL                         R8 0
      524 GETTABLEKS                       R8 R8 K80 ["createElement"]
      526 GETUPVAL                         R9 2
      527 GETUPVAL                         R10 3
      528 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      530 GETTABLEKS                       R10 R10 K89 ["join"]
      532 MOVE                             R11 R2
      533 DUPTABLE                         R12 K91 [{"Size", "AssetData"}]
      534 GETIMPORT                        R13 K90 [UDim2.new]
      536 LOADN                            R14 0
      537 LOADN                            R15 368
      538 LOADN                            R16 1
      539 LOADN                            R17 0
      540 CALL                             R13 4 1
      541 SETTABLEKS                       R13 R12 K81 ["Size"]
      543 GETUPVAL                         R13 3
      544 GETTABLEKS                       R13 R13 K88 ["Dictionary"]
      546 GETTABLEKS                       R13 R13 K89 ["join"]
      548 GETTABLEKS                       R14 R2 K6 ["AssetData"]
      550 DUPTABLE                         R15 K92 [{"Asset"}]
      551 GETUPVAL                         R16 3
      552 GETTABLEKS                       R16 R16 K88 ["Dictionary"]
      554 GETTABLEKS                       R16 R16 K89 ["join"]
      556 GETTABLEKS                       R17 R2 K6 ["AssetData"]
      558 GETTABLEKS                       R17 R17 K18 ["Asset"]
      560 DUPTABLE                         R18 K113 [{["Id"] = 8836875837, ["TypeId"]}]
      561 GETIMPORT                        R19 K114 [Enum.AssetType.FontFamily]
      563 GETTABLEKS                       R19 R19 K101 ["Value"]
      565 SETTABLEKS                       R19 R18 K22 ["TypeId"]
      567 CALL                             R16 2 1
      568 SETTABLEKS                       R16 R15 K18 ["Asset"]
      570 CALL                             R13 2 1
      571 SETTABLEKS                       R13 R12 K6 ["AssetData"]
      573 CALL                             R10 2 -1
      574 CALL                             R8 -1 1
      575 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      577 CALL                             R4 3 1
      578 SETTABLEKS                       R4 R3 K76 ["FontFamily"]
      580 GETUPVAL                         R4 0
      581 GETTABLEKS                       R4 R4 K80 ["createElement"]
      583 GETUPVAL                         R5 1
      584 DUPTABLE                         R6 K82 [{"Size"}]
      585 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      587 LOADN                            R8 207
      588 LOADN                            R9 750
      589 CALL                             R7 2 1
      590 SETTABLEKS                       R7 R6 K81 ["Size"]
      592 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      593 GETUPVAL                         R8 0
      594 GETTABLEKS                       R8 R8 K80 ["createElement"]
      596 GETUPVAL                         R9 2
      597 GETUPVAL                         R10 3
      598 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      600 GETTABLEKS                       R10 R10 K89 ["join"]
      602 MOVE                             R11 R2
      603 DUPTABLE                         R12 K82 [{"Size"}]
      604 GETIMPORT                        R13 K90 [UDim2.new]
      606 LOADN                            R14 0
      607 LOADN                            R15 207
      608 LOADN                            R16 1
      609 LOADN                            R17 0
      610 CALL                             R13 4 1
      611 SETTABLEKS                       R13 R12 K81 ["Size"]
      613 CALL                             R10 2 -1
      614 CALL                             R8 -1 1
      615 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      617 CALL                             R4 3 1
      618 SETTABLEKS                       R4 R3 K77 ["Narrow"]
      620 GETUPVAL                         R4 0
      621 GETTABLEKS                       R4 R4 K80 ["createElement"]
      623 GETUPVAL                         R5 1
      624 DUPTABLE                         R6 K82 [{"Size"}]
      625 GETIMPORT                        R7 K85 [UDim2.fromOffset]
      627 LOADN                            R8 207
      628 LOADN                            R9 750
      629 CALL                             R7 2 1
      630 SETTABLEKS                       R7 R6 K81 ["Size"]
      632 DUPTABLE                         R7 K87 [{"AssetPreview"}]
      633 GETUPVAL                         R8 0
      634 GETTABLEKS                       R8 R8 K80 ["createElement"]
      636 GETUPVAL                         R9 2
      637 GETUPVAL                         R10 3
      638 GETTABLEKS                       R10 R10 K88 ["Dictionary"]
      640 GETTABLEKS                       R10 R10 K89 ["join"]
      642 MOVE                             R11 R2
      643 DUPTABLE                         R12 K116 [{"Size", "RenderFooter"}]
      644 GETIMPORT                        R13 K90 [UDim2.new]
      646 LOADN                            R14 0
      647 LOADN                            R15 207
      648 LOADN                            R16 1
      649 LOADN                            R17 0
      650 CALL                             R13 4 1
      651 SETTABLEKS                       R13 R12 K81 ["Size"]
      653 DUPCLOSURE                       R13 K117 [PROTO_6]
      654 CAPTURE                          UPVAL U0
      655 CAPTURE                          UPVAL U4
      656 CAPTURE                          UPVAL U3
      657 SETTABLEKS                       R13 R12 K115 ["RenderFooter"]
      659 CALL                             R10 2 -1
      660 CALL                             R8 -1 1
      661 SETTABLEKS                       R8 R7 K86 ["AssetPreview"]
      663 CALL                             R4 3 1
      664 SETTABLEKS                       R4 R3 K78 ["Footer"]
      666 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K4 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K6 [require]
       18 GETIMPORT                        R3 K1 [script]
       20 GETTABLEKS                       R3 R3 K4 ["Parent"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K6 [require]
       25 GETTABLEKS                       R4 R0 K4 ["Parent"]
       27 GETTABLEKS                       R4 R4 K8 ["Cryo"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K6 [require]
       32 GETTABLEKS                       R5 R0 K2 ["UI"]
       34 GETTABLEKS                       R5 R5 K9 ["Components"]
       36 GETTABLEKS                       R5 R5 K10 ["Pane"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K6 [require]
       41 GETTABLEKS                       R6 R0 K2 ["UI"]
       43 GETTABLEKS                       R6 R6 K9 ["Components"]
       45 GETTABLEKS                       R6 R6 K11 ["TextLabel"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K12 [PROTO_7]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R4
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R5
       54 RETURN                           R6 1
