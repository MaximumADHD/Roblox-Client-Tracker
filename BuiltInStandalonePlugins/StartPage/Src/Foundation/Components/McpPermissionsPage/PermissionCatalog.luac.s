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
       12 CALL                             R2 2 1
       13 MOVE                             R3 R0
       14 LOADK                            R4 K4 ["inventory"]
       15 NEWTABLE                         R5 0 1
       17 LOADK                            R6 K5 ["user.inventory-item:read"]
       18 SETLIST                          R5 R6 1 [1]
       20 CALL                             R3 2 1
       21 MOVE                             R4 R0
       22 LOADK                            R5 K6 ["saves"]
       23 NEWTABLE                         R6 0 1
       25 LOADK                            R7 K7 ["creator-store-save:read"]
       26 SETLIST                          R6 R7 1 [1]
       28 NEWTABLE                         R7 0 1
       30 LOADK                            R8 K8 ["creator-store-save:write"]
       31 SETLIST                          R7 R8 1 [1]
       33 CALL                             R4 3 1
       34 MOVE                             R5 R0
       35 LOADK                            R6 K9 ["billing"]
       36 NEWTABLE                         R7 0 1
       38 LOADK                            R8 K10 ["ad.billing:read"]
       39 SETLIST                          R7 R8 1 [1]
       41 CALL                             R5 2 1
       42 SETLIST                          R1 R2 4 [1]
       44 NEWTABLE                         R2 0 1
       46 MOVE                             R3 R0
       47 LOADK                            R4 K11 ["ucreate"]
       48 LOADNIL                          R5
       49 NEWTABLE                         R6 0 1
       51 LOADK                            R7 K12 ["universe:create"]
       52 SETLIST                          R6 R7 1 [1]
       54 DUPTABLE                         R7 K15 [{["isNew"] = True}]
       55 CALL                             R3 4 1
       56 SETLIST                          R2 R3 1 [1]
       58 NEWTABLE                         R3 0 2
       60 MOVE                             R4 R0
       61 LOADK                            R5 K16 ["gmembers"]
       62 NEWTABLE                         R6 0 1
       64 LOADK                            R7 K17 ["group:read"]
       65 SETLIST                          R6 R7 1 [1]
       67 NEWTABLE                         R7 0 1
       69 LOADK                            R8 K18 ["group:write"]
       70 SETLIST                          R7 R8 1 [1]
       72 CALL                             R4 3 1
       73 MOVE                             R5 R0
       74 LOADK                            R6 K19 ["gforums"]
       75 NEWTABLE                         R7 0 1
       77 LOADK                            R8 K20 ["group-forum:read"]
       78 SETLIST                          R7 R8 1 [1]
       80 CALL                             R5 2 1
       81 SETLIST                          R3 R4 2 [1]
       83 NEWTABLE                         R4 0 2
       85 MOVE                             R5 R0
       86 LOADK                            R6 K21 ["assets"]
       87 NEWTABLE                         R7 0 1
       89 LOADK                            R8 K22 ["asset:read"]
       90 SETLIST                          R7 R8 1 [1]
       92 NEWTABLE                         R8 0 1
       94 LOADK                            R9 K23 ["asset:write"]
       95 SETLIST                          R8 R9 1 [1]
       97 CALL                             R5 3 1
       98 MOVE                             R6 R0
       99 LOADK                            R7 K24 ["assetperms"]
      100 LOADNIL                          R8
      101 NEWTABLE                         R9 0 1
      103 LOADK                            R10 K25 ["asset-permissions:write"]
      104 SETLIST                          R9 R10 1 [1]
      106 CALL                             R6 3 1
      107 SETLIST                          R4 R5 2 [1]
      109 NEWTABLE                         R5 0 2
      111 MOVE                             R6 R0
      112 LOADK                            R7 K26 ["listings"]
      113 NEWTABLE                         R8 0 1
      115 LOADK                            R9 K27 ["creator-store-product:read"]
      116 SETLIST                          R8 R9 1 [1]
      118 NEWTABLE                         R9 0 1
      120 LOADK                            R10 K28 ["creator-store-product:write"]
      121 SETLIST                          R9 R10 1 [1]
      123 CALL                             R6 3 1
      124 MOVE                             R7 R0
      125 LOADK                            R8 K29 ["ads"]
      126 NEWTABLE                         R9 0 1
      128 LOADK                            R10 K30 ["ad.campaign:read"]
      129 SETLIST                          R9 R10 1 [1]
      131 NEWTABLE                         R10 0 1
      133 LOADK                            R11 K31 ["ad.campaign:write"]
      134 SETLIST                          R10 R11 1 [1]
      136 CALL                             R7 3 1
      137 SETLIST                          R5 R6 2 [1]
      139 NEWTABLE                         R6 0 4
      141 LOADK                            R7 K32 ["Experience"]
      142 LOADK                            R8 K33 ["Data"]
      143 LOADK                            R9 K34 ["Monetization"]
      144 LOADK                            R10 K35 ["Players"]
      145 SETLIST                          R6 R7 4 [1]
      147 DUPCLOSURE                       R7 K36 [PROTO_1]
      148 CAPTURE                          VAL R0
      149 NEWTABLE                         R8 0 21
      151 NEWTABLE                         R10 0 1
      153 LOADK                            R11 K37 ["universe:read"]
      154 SETLIST                          R10 R11 1 [1]
      156 NEWTABLE                         R11 0 1
      158 LOADK                            R12 K38 ["universe:write"]
      159 SETLIST                          R11 R12 1 [1]
      161 MOVE                             R12 R0
      162 LOADK                            R13 K39 ["config"]
      163 MOVE                             R14 R10
      164 MOVE                             R15 R11
      165 DUPTABLE                         R16 K41 [{["section"] = "Experience"}]
      166 CALL                             R12 4 1
      167 MOVE                             R9 R12
      168 NEWTABLE                         R11 0 1
      170 LOADK                            R12 K42 ["universe.place:read"]
      171 SETLIST                          R11 R12 1 [1]
      173 NEWTABLE                         R12 0 1
      175 LOADK                            R13 K43 ["universe.place:write"]
      176 SETLIST                          R12 R13 1 [1]
      178 MOVE                             R13 R0
      179 LOADK                            R14 K44 ["places"]
      180 MOVE                             R15 R11
      181 MOVE                             R16 R12
      182 DUPTABLE                         R17 K41 [{["section"] = "Experience"}]
      183 CALL                             R13 4 1
      184 MOVE                             R10 R13
      185 NEWTABLE                         R12 0 1
      187 LOADK                            R13 K45 ["universe.place.instance:read"]
      188 SETLIST                          R12 R13 1 [1]
      190 NEWTABLE                         R13 0 1
      192 LOADK                            R14 K46 ["universe.place.instance:write"]
      193 SETLIST                          R13 R14 1 [1]
      195 MOVE                             R14 R0
      196 LOADK                            R15 K47 ["instances"]
      197 MOVE                             R16 R12
      198 MOVE                             R17 R13
      199 DUPTABLE                         R18 K41 [{["section"] = "Experience"}]
      200 CALL                             R14 4 1
      201 MOVE                             R11 R14
      202 NEWTABLE                         R13 0 1
      204 LOADK                            R14 K48 ["universe-places:write"]
      205 SETLIST                          R13 R14 1 [1]
      207 MOVE                             R14 R0
      208 LOADK                            R15 K49 ["publish"]
      209 LOADNIL                          R16
      210 MOVE                             R17 R13
      211 DUPTABLE                         R18 K41 [{["section"] = "Experience"}]
      212 CALL                             R14 4 1
      213 MOVE                             R12 R14
      214 NEWTABLE                         R14 0 1
      216 LOADK                            R15 K50 ["universe.thumbnail:read"]
      217 SETLIST                          R14 R15 1 [1]
      219 NEWTABLE                         R15 0 1
      221 LOADK                            R16 K51 ["universe.thumbnail:write"]
      222 SETLIST                          R15 R16 1 [1]
      224 MOVE                             R16 R0
      225 LOADK                            R17 K52 ["thumbs"]
      226 MOVE                             R18 R14
      227 MOVE                             R19 R15
      228 DUPTABLE                         R20 K41 [{["section"] = "Experience"}]
      229 CALL                             R16 4 1
      230 MOVE                             R13 R16
      231 NEWTABLE                         R15 0 1
      233 LOADK                            R16 K53 ["universe.analytics:read"]
      234 SETLIST                          R15 R16 1 [1]
      236 MOVE                             R16 R0
      237 LOADK                            R17 K54 ["analytics"]
      238 MOVE                             R18 R15
      239 LOADNIL                          R19
      240 DUPTABLE                         R20 K41 [{["section"] = "Experience"}]
      241 CALL                             R16 4 1
      242 MOVE                             R14 R16
      243 NEWTABLE                         R16 0 1
      245 LOADK                            R17 K55 ["universe.event:read"]
      246 SETLIST                          R16 R17 1 [1]
      248 NEWTABLE                         R17 0 1
      250 LOADK                            R18 K56 ["universe.event:write"]
      251 SETLIST                          R17 R18 1 [1]
      253 MOVE                             R18 R0
      254 LOADK                            R19 K57 ["events"]
      255 MOVE                             R20 R16
      256 MOVE                             R21 R17
      257 DUPTABLE                         R22 K41 [{["section"] = "Experience"}]
      258 CALL                             R18 4 1
      259 MOVE                             R15 R18
      260 NEWTABLE                         R17 0 3
      262 LOADK                            R18 K58 ["universe-datastores.objects:read"]
      263 LOADK                            R19 K59 ["universe-datastores.objects:list"]
      264 LOADK                            R20 K60 ["universe-datastores.versions:list"]
      265 SETLIST                          R17 R18 3 [1]
      267 NEWTABLE                         R18 0 2
      269 LOADK                            R19 K61 ["universe-datastores.objects:update"]
      270 LOADK                            R20 K62 ["universe-datastores.objects:delete"]
      271 SETLIST                          R18 R19 2 [1]
      273 MOVE                             R19 R0
      274 LOADK                            R20 K63 ["data"]
      275 MOVE                             R21 R17
      276 MOVE                             R22 R18
      277 DUPTABLE                         R23 K64 [{["section"] = "Data"}]
      278 CALL                             R19 4 1
      279 MOVE                             R16 R19
      280 NEWTABLE                         R18 0 1
      282 LOADK                            R19 K65 ["universe.ordered-data-store.scope.entry:read"]
      283 SETLIST                          R18 R19 1 [1]
      285 NEWTABLE                         R19 0 1
      287 LOADK                            R20 K66 ["universe.ordered-data-store.scope.entry:write"]
      288 SETLIST                          R19 R20 1 [1]
      290 MOVE                             R20 R0
      291 LOADK                            R21 K67 ["ordered"]
      292 MOVE                             R22 R18
      293 MOVE                             R23 R19
      294 DUPTABLE                         R24 K64 [{["section"] = "Data"}]
      295 CALL                             R20 4 1
      296 MOVE                             R17 R20
      297 NEWTABLE                         R19 0 1
      299 LOADK                            R20 K68 ["memory-store.sorted-map:read"]
      300 SETLIST                          R19 R20 1 [1]
      302 NEWTABLE                         R20 0 1
      304 LOADK                            R21 K69 ["memory-store.sorted-map:write"]
      305 SETLIST                          R20 R21 1 [1]
      307 MOVE                             R21 R0
      308 LOADK                            R22 K70 ["sortedmap"]
      309 MOVE                             R23 R19
      310 MOVE                             R24 R20
      311 DUPTABLE                         R25 K64 [{["section"] = "Data"}]
      312 CALL                             R21 4 1
      313 MOVE                             R18 R21
      314 NEWTABLE                         R20 0 1
      316 LOADK                            R21 K71 ["memory-store.queue:dequeue"]
      317 SETLIST                          R20 R21 1 [1]
      319 NEWTABLE                         R21 0 2
      321 LOADK                            R22 K72 ["memory-store.queue:add"]
      322 LOADK                            R23 K73 ["memory-store.queue:discard"]
      323 SETLIST                          R21 R22 2 [1]
      325 MOVE                             R22 R0
      326 LOADK                            R23 K74 ["queues"]
      327 MOVE                             R24 R20
      328 MOVE                             R25 R21
      329 DUPTABLE                         R26 K64 [{["section"] = "Data"}]
      330 CALL                             R22 4 1
      331 MOVE                             R19 R22
      332 NEWTABLE                         R21 0 1
      334 LOADK                            R22 K75 ["memory-store:get"]
      335 SETLIST                          R21 R22 1 [1]
      337 NEWTABLE                         R22 0 1
      339 LOADK                            R23 K76 ["memory-store:flush"]
      340 SETLIST                          R22 R23 1 [1]
      342 MOVE                             R23 R0
      343 LOADK                            R24 K77 ["memstore"]
      344 MOVE                             R25 R21
      345 MOVE                             R26 R22
      346 DUPTABLE                         R27 K64 [{["section"] = "Data"}]
      347 CALL                             R23 4 1
      348 MOVE                             R20 R23
      349 NEWTABLE                         R22 0 1
      351 LOADK                            R23 K78 ["developer-product:read"]
      352 SETLIST                          R22 R23 1 [1]
      354 NEWTABLE                         R23 0 1
      356 LOADK                            R24 K79 ["developer-product:write"]
      357 SETLIST                          R23 R24 1 [1]
      359 MOVE                             R24 R0
      360 LOADK                            R25 K80 ["devprod"]
      361 MOVE                             R26 R22
      362 MOVE                             R27 R23
      363 DUPTABLE                         R28 K81 [{["section"] = "Monetization"}]
      364 CALL                             R24 4 1
      365 MOVE                             R21 R24
      366 NEWTABLE                         R23 0 1
      368 LOADK                            R24 K82 ["game-pass:read"]
      369 SETLIST                          R23 R24 1 [1]
      371 NEWTABLE                         R24 0 1
      373 LOADK                            R25 K83 ["game-pass:write"]
      374 SETLIST                          R24 R25 1 [1]
      376 MOVE                             R25 R0
      377 LOADK                            R26 K84 ["passes"]
      378 MOVE                             R27 R23
      379 MOVE                             R28 R24
      380 DUPTABLE                         R29 K81 [{["section"] = "Monetization"}]
      381 CALL                             R25 4 1
      382 MOVE                             R22 R25
      383 NEWTABLE                         R24 0 1
      385 LOADK                            R25 K85 ["universe.subscription-product.subscription:read"]
      386 SETLIST                          R24 R25 1 [1]
      388 MOVE                             R25 R0
      389 LOADK                            R26 K86 ["subs"]
      390 MOVE                             R27 R24
      391 LOADNIL                          R28
      392 DUPTABLE                         R29 K81 [{["section"] = "Monetization"}]
      393 CALL                             R25 4 1
      394 MOVE                             R23 R25
      395 NEWTABLE                         R25 0 1
      397 LOADK                            R26 K87 ["universe.user-restriction:read"]
      398 SETLIST                          R25 R26 1 [1]
      400 NEWTABLE                         R26 0 1
      402 LOADK                            R27 K88 ["universe.user-restriction:write"]
      403 SETLIST                          R26 R27 1 [1]
      405 MOVE                             R27 R0
      406 LOADK                            R28 K89 ["bans"]
      407 MOVE                             R29 R25
      408 MOVE                             R30 R26
      409 DUPTABLE                         R31 K90 [{["section"] = "Players"}]
      410 CALL                             R27 4 1
      411 MOVE                             R24 R27
      412 SETLIST                          R8 R9 16 [1]
      414 NEWTABLE                         R10 0 1
      416 LOADK                            R11 K91 ["user.user-notification:write"]
      417 SETLIST                          R10 R11 1 [1]
      419 MOVE                             R11 R0
      420 LOADK                            R12 K92 ["notify"]
      421 LOADNIL                          R13
      422 MOVE                             R14 R10
      423 DUPTABLE                         R15 K90 [{["section"] = "Players"}]
      424 CALL                             R11 4 1
      425 MOVE                             R9 R11
      426 NEWTABLE                         R11 0 1
      428 LOADK                            R12 K93 ["universe-messaging-service:publish"]
      429 SETLIST                          R11 R12 1 [1]
      431 MOVE                             R12 R0
      432 LOADK                            R13 K94 ["messaging"]
      433 LOADNIL                          R14
      434 MOVE                             R15 R11
      435 DUPTABLE                         R16 K90 [{["section"] = "Players"}]
      436 CALL                             R12 4 1
      437 MOVE                             R10 R12
      438 NEWTABLE                         R12 0 1
      440 LOADK                            R13 K95 ["universe.secret:read"]
      441 SETLIST                          R12 R13 1 [1]
      443 NEWTABLE                         R13 0 1
      445 LOADK                            R14 K96 ["universe.secret:write"]
      446 SETLIST                          R13 R14 1 [1]
      448 MOVE                             R14 R0
      449 LOADK                            R15 K97 ["secrets"]
      450 MOVE                             R16 R12
      451 MOVE                             R17 R13
      452 DUPTABLE                         R18 K90 [{["section"] = "Players"}]
      453 CALL                             R14 4 1
      454 MOVE                             R11 R14
      455 NEWTABLE                         R13 0 1
      457 LOADK                            R14 K98 ["universe.place.luau-execution-session:read"]
      458 SETLIST                          R13 R14 1 [1]
      460 NEWTABLE                         R14 0 1
      462 LOADK                            R15 K99 ["universe.place.luau-execution-session:write"]
      463 SETLIST                          R14 R15 1 [1]
      465 MOVE                             R15 R0
      466 LOADK                            R16 K100 ["luau"]
      467 MOVE                             R17 R13
      468 MOVE                             R18 R14
      469 DUPTABLE                         R19 K90 [{["section"] = "Players"}]
      470 CALL                             R15 4 1
      471 MOVE                             R12 R15
      472 NEWTABLE                         R25 0 1
      474 LOADK                            R26 K101 ["Network"]
      475 SETLIST                          R25 R26 1 [1]
      477 MOVE                             R26 R0
      478 LOADK                            R27 K102 ["network"]
      479 LOADNIL                          R28
      480 MOVE                             R29 R25
      481 DUPTABLE                         R30 K90 [{["section"] = "Players"}]
      482 CALL                             R26 4 1
      483 MOVE                             R13 R26
      484 SETLIST                          R8 R9 5 [17]
      486 DUPCLOSURE                       R9 K103 [PROTO_2]
      487 MOVE                             R10 R9
      488 MOVE                             R11 R1
      489 MOVE                             R12 R2
      490 MOVE                             R13 R3
      491 CALL                             R10 3 1
      492 MOVE                             R11 R9
      493 MOVE                             R12 R4
      494 MOVE                             R13 R5
      495 CALL                             R11 2 1
      496 NEWTABLE                         R12 0 3
      498 LOADK                            R13 K104 ["readonly"]
      499 LOADK                            R14 K105 ["balanced"]
      500 LOADK                            R15 K106 ["permissive"]
      501 SETLIST                          R12 R13 3 [1]
      503 DUPCLOSURE                       R13 K107 [PROTO_3]
      504 DUPTABLE                         R14 K120 [{["NETWORK_CAPABILITY"] = "Network", ["ACCOUNT_YOU"], ["ACCOUNT_EXPERIENCES"], ["ACCOUNT_GROUPS"], ["ACCOUNT"], ["ASSETS_UPLOADS"], ["ASSETS_STORE"], ["ASSETS"], ["UNIVERSE"], ["UNIVERSE_SECTIONS"], ["LEVELS"], ["allScopes"]}]
      505 SETTABLEKS                       R1 R14 K109 ["ACCOUNT_YOU"]
      507 SETTABLEKS                       R2 R14 K110 ["ACCOUNT_EXPERIENCES"]
      509 SETTABLEKS                       R3 R14 K111 ["ACCOUNT_GROUPS"]
      511 SETTABLEKS                       R10 R14 K112 ["ACCOUNT"]
      513 SETTABLEKS                       R4 R14 K113 ["ASSETS_UPLOADS"]
      515 SETTABLEKS                       R5 R14 K114 ["ASSETS_STORE"]
      517 SETTABLEKS                       R11 R14 K115 ["ASSETS"]
      519 SETTABLEKS                       R8 R14 K116 ["UNIVERSE"]
      521 SETTABLEKS                       R6 R14 K117 ["UNIVERSE_SECTIONS"]
      523 SETTABLEKS                       R12 R14 K118 ["LEVELS"]
      525 SETTABLEKS                       R13 R14 K119 ["allScopes"]
      527 RETURN                           R14 1
