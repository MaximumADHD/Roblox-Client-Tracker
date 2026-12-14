PROTO_0:
        0 DUPTABLE                         R4 K5 [{"key", "read", "write", "isNew", "section"}]
        1 SETTABLEKS                       R0 R4 K0 ["key"]
        3 MOVE                             R5 R1
        4 JUMPIF                           R5 ; [+2]
        5 NEWTABLE                         R5 0 0
        7 SETTABLEKS                       R5 R4 K1 ["read"]
        9 MOVE                             R5 R2
       10 JUMPIF                           R5 ; [+2]
       11 NEWTABLE                         R5 0 0
       13 SETTABLEKS                       R5 R4 K2 ["write"]
       15 JUMPIFNOT                        R3 ; [+3]
       16 GETTABLEKS                       R5 R3 K3 ["isNew"]
       18 JUMP                             ; [+1]
       19 LOADNIL                          R5
       20 SETTABLEKS                       R5 R4 K3 ["isNew"]
       22 JUMPIFNOT                        R3 ; [+3]
       23 GETTABLEKS                       R5 R3 K4 ["section"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R5
       27 SETTABLEKS                       R5 R4 K4 ["section"]
       29 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R0
        2 MOVE                             R6 R1
        3 MOVE                             R7 R2
        4 DUPTABLE                         R8 K1 [{"section"}]
        5 SETTABLEKS                       R3 R8 K0 ["section"]
        7 CALL                             R4 4 1
        8 RETURN                           R4 1

PROTO_2:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 NEWTABLE                         R1 0 0
        5 GETVARARGS                       R4 -1
        6 SETLIST                          R1 R4 -1 [1]
        8 LOADNIL                          R2
        9 LOADNIL                          R3
       10 FORGPREP                         R1
       11 GETIMPORT                        R6 K2 [table.move]
       13 MOVE                             R7 R5
       14 LOADN                            R8 1
       15 LENGTH                           R9 R5
       16 LENGTH                           R11 R0
       17 ADDK                             R10 R11 K3 [1]
       18 MOVE                             R11 R0
       19 CALL                             R6 5 0
       20 FORGLOOP                         R1 2 ; [-10]
       22 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["read"]
        4 CALL                             R1 1 1
        5 GETIMPORT                        R2 K5 [table.move]
        7 GETTABLEKS                       R3 R0 K6 ["write"]
        9 LOADN                            R4 1
       10 GETTABLEKS                       R6 R0 K6 ["write"]
       12 LENGTH                           R5 R6
       13 LENGTH                           R7 R1
       14 ADDK                             R6 R7 K7 [1]
       15 MOVE                             R7 R1
       16 CALL                             R2 5 0
       17 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 NEWTABLE                         R1 0 4
        4 MOVE                             R2 R0
        5 LOADK                            R3 K1 ["profile"]
        6 NEWTABLE                         R4 0 2
        8 LOADK                            R5 K2 ["user.advanced:read"]
        9 LOADK                            R6 K3 ["user.social:read"]
       10 SETLIST                          R4 R5 2 [1]
       12 LOADNIL                          R5
       13 DUPTABLE                         R6 K6 [{["section"] = "You"}]
       14 CALL                             R2 4 1
       15 MOVE                             R3 R0
       16 LOADK                            R4 K7 ["inventory"]
       17 NEWTABLE                         R5 0 1
       19 LOADK                            R6 K8 ["user.inventory-item:read"]
       20 SETLIST                          R5 R6 1 [1]
       22 LOADNIL                          R6
       23 DUPTABLE                         R7 K6 [{["section"] = "You"}]
       24 CALL                             R3 4 1
       25 MOVE                             R4 R0
       26 LOADK                            R5 K9 ["saves"]
       27 NEWTABLE                         R6 0 1
       29 LOADK                            R7 K10 ["creator-store-save:read"]
       30 SETLIST                          R6 R7 1 [1]
       32 NEWTABLE                         R7 0 1
       34 LOADK                            R8 K11 ["creator-store-save:write"]
       35 SETLIST                          R7 R8 1 [1]
       37 DUPTABLE                         R8 K6 [{["section"] = "You"}]
       38 CALL                             R4 4 1
       39 MOVE                             R5 R0
       40 LOADK                            R6 K12 ["billing"]
       41 NEWTABLE                         R7 0 1
       43 LOADK                            R8 K13 ["ad.billing:read"]
       44 SETLIST                          R7 R8 1 [1]
       46 LOADNIL                          R8
       47 DUPTABLE                         R9 K6 [{["section"] = "You"}]
       48 CALL                             R5 4 1
       49 SETLIST                          R1 R2 4 [1]
       51 NEWTABLE                         R2 0 1
       53 MOVE                             R3 R0
       54 LOADK                            R4 K14 ["ucreate"]
       55 LOADNIL                          R5
       56 NEWTABLE                         R6 0 1
       58 LOADK                            R7 K15 ["universe:create"]
       59 SETLIST                          R6 R7 1 [1]
       61 DUPTABLE                         R7 K19 [{["isNew"] = True, ["section"] = "Experiences"}]
       62 CALL                             R3 4 1
       63 SETLIST                          R2 R3 1 [1]
       65 NEWTABLE                         R3 0 2
       67 MOVE                             R4 R0
       68 LOADK                            R5 K20 ["gmembers"]
       69 NEWTABLE                         R6 0 1
       71 LOADK                            R7 K21 ["group:read"]
       72 SETLIST                          R6 R7 1 [1]
       74 NEWTABLE                         R7 0 1
       76 LOADK                            R8 K22 ["group:write"]
       77 SETLIST                          R7 R8 1 [1]
       79 DUPTABLE                         R8 K24 [{["section"] = "Groups"}]
       80 CALL                             R4 4 1
       81 MOVE                             R5 R0
       82 LOADK                            R6 K25 ["gforums"]
       83 NEWTABLE                         R7 0 1
       85 LOADK                            R8 K26 ["group-forum:read"]
       86 SETLIST                          R7 R8 1 [1]
       88 LOADNIL                          R8
       89 DUPTABLE                         R9 K24 [{["section"] = "Groups"}]
       90 CALL                             R5 4 1
       91 SETLIST                          R3 R4 2 [1]
       93 NEWTABLE                         R4 0 2
       95 MOVE                             R5 R0
       96 LOADK                            R6 K27 ["assets"]
       97 NEWTABLE                         R7 0 1
       99 LOADK                            R8 K28 ["asset:read"]
      100 SETLIST                          R7 R8 1 [1]
      102 NEWTABLE                         R8 0 1
      104 LOADK                            R9 K29 ["asset:write"]
      105 SETLIST                          R8 R9 1 [1]
      107 DUPTABLE                         R9 K31 [{["section"] = "Uploads"}]
      108 CALL                             R5 4 1
      109 MOVE                             R6 R0
      110 LOADK                            R7 K32 ["assetperms"]
      111 LOADNIL                          R8
      112 NEWTABLE                         R9 0 1
      114 LOADK                            R10 K33 ["asset-permissions:write"]
      115 SETLIST                          R9 R10 1 [1]
      117 DUPTABLE                         R10 K31 [{["section"] = "Uploads"}]
      118 CALL                             R6 4 1
      119 SETLIST                          R4 R5 2 [1]
      121 NEWTABLE                         R5 0 2
      123 MOVE                             R6 R0
      124 LOADK                            R7 K34 ["listings"]
      125 NEWTABLE                         R8 0 1
      127 LOADK                            R9 K35 ["creator-store-product:read"]
      128 SETLIST                          R8 R9 1 [1]
      130 NEWTABLE                         R9 0 1
      132 LOADK                            R10 K36 ["creator-store-product:write"]
      133 SETLIST                          R9 R10 1 [1]
      135 DUPTABLE                         R10 K38 [{["section"] = "Store"}]
      136 CALL                             R6 4 1
      137 MOVE                             R7 R0
      138 LOADK                            R8 K39 ["ads"]
      139 NEWTABLE                         R9 0 1
      141 LOADK                            R10 K40 ["ad.campaign:read"]
      142 SETLIST                          R9 R10 1 [1]
      144 NEWTABLE                         R10 0 1
      146 LOADK                            R11 K41 ["ad.campaign:write"]
      147 SETLIST                          R10 R11 1 [1]
      149 DUPTABLE                         R11 K38 [{["section"] = "Store"}]
      150 CALL                             R7 4 1
      151 SETLIST                          R5 R6 2 [1]
      153 NEWTABLE                         R6 0 5
      155 LOADK                            R7 K42 ["Experience"]
      156 LOADK                            R8 K43 ["Data"]
      157 LOADK                            R9 K44 ["Monetization"]
      158 LOADK                            R10 K45 ["Players"]
      159 LOADK                            R11 K46 ["Other"]
      160 SETLIST                          R6 R7 5 [1]
      162 NEWTABLE                         R7 16 0
      164 LOADK                            R8 K42 ["Experience"]
      165 SETTABLEKS                       R8 R7 K47 ["look-at-your-game"]
      167 LOADK                            R8 K42 ["Experience"]
      168 SETTABLEKS                       R8 R7 K48 ["edit-your-game"]
      170 LOADK                            R8 K42 ["Experience"]
      171 SETTABLEKS                       R8 R7 K49 ["publish-and-manage-assets"]
      173 LOADK                            R8 K42 ["Experience"]
      174 SETTABLEKS                       R8 R7 K50 ["analytics"]
      176 LOADK                            R8 K43 ["Data"]
      177 SETTABLEKS                       R8 R7 K51 ["save-and-load-data"]
      179 LOADK                            R8 K44 ["Monetization"]
      180 SETTABLEKS                       R8 R7 K52 ["money-and-monetization"]
      182 LOADK                            R8 K45 ["Players"]
      183 SETTABLEKS                       R8 R7 K53 ["players-and-social"]
      185 LOADK                            R8 K45 ["Players"]
      186 SETTABLEKS                       R8 R7 K54 ["player-consequences"]
      188 LOADK                            R8 K45 ["Players"]
      189 SETTABLEKS                       R8 R7 K55 ["connect-to-the-internet"]
      191 LOADK                            R8 K45 ["Players"]
      192 SETTABLEKS                       R8 R7 K56 ["security-and-credentials"]
      194 DUPCLOSURE                       R8 K57 [PROTO_1]
      195 CAPTURE                          VAL R0
      196 NEWTABLE                         R9 0 21
      198 NEWTABLE                         R11 0 1
      200 LOADK                            R12 K58 ["universe:read"]
      201 SETLIST                          R11 R12 1 [1]
      203 NEWTABLE                         R12 0 1
      205 LOADK                            R13 K59 ["universe:write"]
      206 SETLIST                          R12 R13 1 [1]
      208 MOVE                             R13 R0
      209 LOADK                            R14 K60 ["config"]
      210 MOVE                             R15 R11
      211 MOVE                             R16 R12
      212 DUPTABLE                         R17 K61 [{["section"] = "Experience"}]
      213 CALL                             R13 4 1
      214 MOVE                             R10 R13
      215 NEWTABLE                         R12 0 1
      217 LOADK                            R13 K62 ["universe.place:read"]
      218 SETLIST                          R12 R13 1 [1]
      220 NEWTABLE                         R13 0 1
      222 LOADK                            R14 K63 ["universe.place:write"]
      223 SETLIST                          R13 R14 1 [1]
      225 MOVE                             R14 R0
      226 LOADK                            R15 K64 ["places"]
      227 MOVE                             R16 R12
      228 MOVE                             R17 R13
      229 DUPTABLE                         R18 K61 [{["section"] = "Experience"}]
      230 CALL                             R14 4 1
      231 MOVE                             R11 R14
      232 NEWTABLE                         R13 0 1
      234 LOADK                            R14 K65 ["universe.place.instance:read"]
      235 SETLIST                          R13 R14 1 [1]
      237 NEWTABLE                         R14 0 1
      239 LOADK                            R15 K66 ["universe.place.instance:write"]
      240 SETLIST                          R14 R15 1 [1]
      242 MOVE                             R15 R0
      243 LOADK                            R16 K67 ["instances"]
      244 MOVE                             R17 R13
      245 MOVE                             R18 R14
      246 DUPTABLE                         R19 K61 [{["section"] = "Experience"}]
      247 CALL                             R15 4 1
      248 MOVE                             R12 R15
      249 NEWTABLE                         R14 0 1
      251 LOADK                            R15 K68 ["universe-places:write"]
      252 SETLIST                          R14 R15 1 [1]
      254 MOVE                             R15 R0
      255 LOADK                            R16 K69 ["publish"]
      256 LOADNIL                          R17
      257 MOVE                             R18 R14
      258 DUPTABLE                         R19 K61 [{["section"] = "Experience"}]
      259 CALL                             R15 4 1
      260 MOVE                             R13 R15
      261 NEWTABLE                         R15 0 1
      263 LOADK                            R16 K70 ["universe.thumbnail:read"]
      264 SETLIST                          R15 R16 1 [1]
      266 NEWTABLE                         R16 0 1
      268 LOADK                            R17 K71 ["universe.thumbnail:write"]
      269 SETLIST                          R16 R17 1 [1]
      271 MOVE                             R17 R0
      272 LOADK                            R18 K72 ["thumbs"]
      273 MOVE                             R19 R15
      274 MOVE                             R20 R16
      275 DUPTABLE                         R21 K61 [{["section"] = "Experience"}]
      276 CALL                             R17 4 1
      277 MOVE                             R14 R17
      278 NEWTABLE                         R16 0 1
      280 LOADK                            R17 K73 ["universe.analytics:read"]
      281 SETLIST                          R16 R17 1 [1]
      283 MOVE                             R17 R0
      284 LOADK                            R18 K50 ["analytics"]
      285 MOVE                             R19 R16
      286 LOADNIL                          R20
      287 DUPTABLE                         R21 K61 [{["section"] = "Experience"}]
      288 CALL                             R17 4 1
      289 MOVE                             R15 R17
      290 NEWTABLE                         R17 0 1
      292 LOADK                            R18 K74 ["universe.event:read"]
      293 SETLIST                          R17 R18 1 [1]
      295 NEWTABLE                         R18 0 1
      297 LOADK                            R19 K75 ["universe.event:write"]
      298 SETLIST                          R18 R19 1 [1]
      300 MOVE                             R19 R0
      301 LOADK                            R20 K76 ["events"]
      302 MOVE                             R21 R17
      303 MOVE                             R22 R18
      304 DUPTABLE                         R23 K61 [{["section"] = "Experience"}]
      305 CALL                             R19 4 1
      306 MOVE                             R16 R19
      307 NEWTABLE                         R18 0 3
      309 LOADK                            R19 K77 ["universe-datastores.objects:read"]
      310 LOADK                            R20 K78 ["universe-datastores.objects:list"]
      311 LOADK                            R21 K79 ["universe-datastores.versions:list"]
      312 SETLIST                          R18 R19 3 [1]
      314 NEWTABLE                         R19 0 2
      316 LOADK                            R20 K80 ["universe-datastores.objects:update"]
      317 LOADK                            R21 K81 ["universe-datastores.objects:delete"]
      318 SETLIST                          R19 R20 2 [1]
      320 MOVE                             R20 R0
      321 LOADK                            R21 K82 ["data"]
      322 MOVE                             R22 R18
      323 MOVE                             R23 R19
      324 DUPTABLE                         R24 K83 [{["section"] = "Data"}]
      325 CALL                             R20 4 1
      326 MOVE                             R17 R20
      327 NEWTABLE                         R19 0 1
      329 LOADK                            R20 K84 ["universe.ordered-data-store.scope.entry:read"]
      330 SETLIST                          R19 R20 1 [1]
      332 NEWTABLE                         R20 0 1
      334 LOADK                            R21 K85 ["universe.ordered-data-store.scope.entry:write"]
      335 SETLIST                          R20 R21 1 [1]
      337 MOVE                             R21 R0
      338 LOADK                            R22 K86 ["ordered"]
      339 MOVE                             R23 R19
      340 MOVE                             R24 R20
      341 DUPTABLE                         R25 K83 [{["section"] = "Data"}]
      342 CALL                             R21 4 1
      343 MOVE                             R18 R21
      344 NEWTABLE                         R20 0 1
      346 LOADK                            R21 K87 ["memory-store.sorted-map:read"]
      347 SETLIST                          R20 R21 1 [1]
      349 NEWTABLE                         R21 0 1
      351 LOADK                            R22 K88 ["memory-store.sorted-map:write"]
      352 SETLIST                          R21 R22 1 [1]
      354 MOVE                             R22 R0
      355 LOADK                            R23 K89 ["sortedmap"]
      356 MOVE                             R24 R20
      357 MOVE                             R25 R21
      358 DUPTABLE                         R26 K83 [{["section"] = "Data"}]
      359 CALL                             R22 4 1
      360 MOVE                             R19 R22
      361 NEWTABLE                         R21 0 1
      363 LOADK                            R22 K90 ["memory-store.queue:dequeue"]
      364 SETLIST                          R21 R22 1 [1]
      366 NEWTABLE                         R22 0 2
      368 LOADK                            R23 K91 ["memory-store.queue:add"]
      369 LOADK                            R24 K92 ["memory-store.queue:discard"]
      370 SETLIST                          R22 R23 2 [1]
      372 MOVE                             R23 R0
      373 LOADK                            R24 K93 ["queues"]
      374 MOVE                             R25 R21
      375 MOVE                             R26 R22
      376 DUPTABLE                         R27 K83 [{["section"] = "Data"}]
      377 CALL                             R23 4 1
      378 MOVE                             R20 R23
      379 NEWTABLE                         R22 0 1
      381 LOADK                            R23 K94 ["memory-store:get"]
      382 SETLIST                          R22 R23 1 [1]
      384 NEWTABLE                         R23 0 1
      386 LOADK                            R24 K95 ["memory-store:flush"]
      387 SETLIST                          R23 R24 1 [1]
      389 MOVE                             R24 R0
      390 LOADK                            R25 K96 ["memstore"]
      391 MOVE                             R26 R22
      392 MOVE                             R27 R23
      393 DUPTABLE                         R28 K83 [{["section"] = "Data"}]
      394 CALL                             R24 4 1
      395 MOVE                             R21 R24
      396 NEWTABLE                         R23 0 1
      398 LOADK                            R24 K97 ["developer-product:read"]
      399 SETLIST                          R23 R24 1 [1]
      401 NEWTABLE                         R24 0 1
      403 LOADK                            R25 K98 ["developer-product:write"]
      404 SETLIST                          R24 R25 1 [1]
      406 MOVE                             R25 R0
      407 LOADK                            R26 K99 ["devprod"]
      408 MOVE                             R27 R23
      409 MOVE                             R28 R24
      410 DUPTABLE                         R29 K100 [{["section"] = "Monetization"}]
      411 CALL                             R25 4 1
      412 MOVE                             R22 R25
      413 NEWTABLE                         R24 0 1
      415 LOADK                            R25 K101 ["game-pass:read"]
      416 SETLIST                          R24 R25 1 [1]
      418 NEWTABLE                         R25 0 1
      420 LOADK                            R26 K102 ["game-pass:write"]
      421 SETLIST                          R25 R26 1 [1]
      423 MOVE                             R26 R0
      424 LOADK                            R27 K103 ["passes"]
      425 MOVE                             R28 R24
      426 MOVE                             R29 R25
      427 DUPTABLE                         R30 K100 [{["section"] = "Monetization"}]
      428 CALL                             R26 4 1
      429 MOVE                             R23 R26
      430 NEWTABLE                         R25 0 1
      432 LOADK                            R26 K104 ["universe.subscription-product.subscription:read"]
      433 SETLIST                          R25 R26 1 [1]
      435 MOVE                             R26 R0
      436 LOADK                            R27 K105 ["subs"]
      437 MOVE                             R28 R25
      438 LOADNIL                          R29
      439 DUPTABLE                         R30 K100 [{["section"] = "Monetization"}]
      440 CALL                             R26 4 1
      441 MOVE                             R24 R26
      442 NEWTABLE                         R26 0 1
      444 LOADK                            R27 K106 ["universe.user-restriction:read"]
      445 SETLIST                          R26 R27 1 [1]
      447 NEWTABLE                         R27 0 1
      449 LOADK                            R28 K107 ["universe.user-restriction:write"]
      450 SETLIST                          R27 R28 1 [1]
      452 MOVE                             R28 R0
      453 LOADK                            R29 K108 ["bans"]
      454 MOVE                             R30 R26
      455 MOVE                             R31 R27
      456 DUPTABLE                         R32 K109 [{["section"] = "Players"}]
      457 CALL                             R28 4 1
      458 MOVE                             R25 R28
      459 SETLIST                          R9 R10 16 [1]
      461 NEWTABLE                         R11 0 1
      463 LOADK                            R12 K110 ["user.user-notification:write"]
      464 SETLIST                          R11 R12 1 [1]
      466 MOVE                             R12 R0
      467 LOADK                            R13 K111 ["notify"]
      468 LOADNIL                          R14
      469 MOVE                             R15 R11
      470 DUPTABLE                         R16 K109 [{["section"] = "Players"}]
      471 CALL                             R12 4 1
      472 MOVE                             R10 R12
      473 NEWTABLE                         R12 0 1
      475 LOADK                            R13 K112 ["universe-messaging-service:publish"]
      476 SETLIST                          R12 R13 1 [1]
      478 MOVE                             R13 R0
      479 LOADK                            R14 K113 ["messaging"]
      480 LOADNIL                          R15
      481 MOVE                             R16 R12
      482 DUPTABLE                         R17 K109 [{["section"] = "Players"}]
      483 CALL                             R13 4 1
      484 MOVE                             R11 R13
      485 NEWTABLE                         R13 0 1
      487 LOADK                            R14 K114 ["universe.secret:read"]
      488 SETLIST                          R13 R14 1 [1]
      490 NEWTABLE                         R14 0 1
      492 LOADK                            R15 K115 ["universe.secret:write"]
      493 SETLIST                          R14 R15 1 [1]
      495 MOVE                             R15 R0
      496 LOADK                            R16 K116 ["secrets"]
      497 MOVE                             R17 R13
      498 MOVE                             R18 R14
      499 DUPTABLE                         R19 K109 [{["section"] = "Players"}]
      500 CALL                             R15 4 1
      501 MOVE                             R12 R15
      502 NEWTABLE                         R14 0 1
      504 LOADK                            R15 K117 ["universe.place.luau-execution-session:read"]
      505 SETLIST                          R14 R15 1 [1]
      507 NEWTABLE                         R15 0 1
      509 LOADK                            R16 K118 ["universe.place.luau-execution-session:write"]
      510 SETLIST                          R15 R16 1 [1]
      512 MOVE                             R16 R0
      513 LOADK                            R17 K119 ["luau"]
      514 MOVE                             R18 R14
      515 MOVE                             R19 R15
      516 DUPTABLE                         R20 K109 [{["section"] = "Players"}]
      517 CALL                             R16 4 1
      518 MOVE                             R13 R16
      519 NEWTABLE                         R26 0 1
      521 LOADK                            R27 K120 ["Network"]
      522 SETLIST                          R26 R27 1 [1]
      524 MOVE                             R27 R0
      525 LOADK                            R28 K121 ["network"]
      526 LOADNIL                          R29
      527 MOVE                             R30 R26
      528 DUPTABLE                         R31 K109 [{["section"] = "Players"}]
      529 CALL                             R27 4 1
      530 MOVE                             R14 R27
      531 SETLIST                          R9 R10 5 [17]
      533 NEWTABLE                         R10 0 1
      535 MOVE                             R11 R0
      536 LOADK                            R12 K122 ["plugins"]
      537 LOADNIL                          R13
      538 NEWTABLE                         R14 0 1
      540 LOADK                            R15 K123 ["studio.plugin:apis"]
      541 SETLIST                          R14 R15 1 [1]
      543 CALL                             R11 3 1
      544 SETLIST                          R10 R11 1 [1]
      546 DUPCLOSURE                       R11 K124 [PROTO_2]
      547 MOVE                             R12 R11
      548 MOVE                             R13 R1
      549 MOVE                             R14 R2
      550 MOVE                             R15 R3
      551 CALL                             R12 3 1
      552 MOVE                             R13 R11
      553 MOVE                             R14 R4
      554 MOVE                             R15 R5
      555 CALL                             R13 2 1
      556 NEWTABLE                         R14 0 3
      558 LOADK                            R15 K125 ["readonly"]
      559 LOADK                            R16 K126 ["balanced"]
      560 LOADK                            R17 K127 ["permissive"]
      561 SETLIST                          R14 R15 3 [1]
      563 DUPCLOSURE                       R15 K128 [PROTO_3]
      564 DUPTABLE                         R16 K145 [{["NETWORK_CAPABILITY"] = "Network", ["PLUGIN_AUTHORING_FEATURE_PERMISSION"] = "studio.plugin:apis", ["ACCOUNT_YOU"], ["ACCOUNT_EXPERIENCES"], ["ACCOUNT_GROUPS"], ["ACCOUNT"], ["ASSETS_UPLOADS"], ["ASSETS_STORE"], ["ASSETS"], ["UNIVERSE"], ["FEATURE_PERMISSIONS"], ["OTHER_SECTION"] = "Other", ["UNIVERSE_SECTIONS"], ["SECTION_BY_CATEGORY"], ["LEVELS"], ["allScopes"]}]
      565 SETTABLEKS                       R1 R16 K131 ["ACCOUNT_YOU"]
      567 SETTABLEKS                       R2 R16 K132 ["ACCOUNT_EXPERIENCES"]
      569 SETTABLEKS                       R3 R16 K133 ["ACCOUNT_GROUPS"]
      571 SETTABLEKS                       R12 R16 K134 ["ACCOUNT"]
      573 SETTABLEKS                       R4 R16 K135 ["ASSETS_UPLOADS"]
      575 SETTABLEKS                       R5 R16 K136 ["ASSETS_STORE"]
      577 SETTABLEKS                       R13 R16 K137 ["ASSETS"]
      579 SETTABLEKS                       R9 R16 K138 ["UNIVERSE"]
      581 SETTABLEKS                       R10 R16 K139 ["FEATURE_PERMISSIONS"]
      583 SETTABLEKS                       R6 R16 K141 ["UNIVERSE_SECTIONS"]
      585 SETTABLEKS                       R7 R16 K142 ["SECTION_BY_CATEGORY"]
      587 SETTABLEKS                       R14 R16 K143 ["LEVELS"]
      589 SETTABLEKS                       R15 R16 K144 ["allScopes"]
      591 RETURN                           R16 1
