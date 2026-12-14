PROTO_0:
        0 DUPTABLE                         R4 K2 [{"key", "source"}]
        1 MOVE                             R5 R3
        2 JUMPIF                           R5 ; [+5]
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K3 ["toString"]
        6 MOVE                             R6 R0
        7 CALL                             R5 1 1
        8 SETTABLEKS                       R5 R4 K0 ["key"]
       10 DUPTABLE                         R5 K9 [{["type"] = "studioAction", ["uri"], ["expectation"], ["shouldShow"]}]
       11 SETTABLEKS                       R0 R5 K6 ["uri"]
       13 SETTABLEKS                       R1 R5 K7 ["expectation"]
       15 SETTABLEKS                       R2 R5 K8 ["shouldShow"]
       17 SETTABLEKS                       R5 R4 K1 ["source"]
       19 RETURN                           R4 1

PROTO_1:
        0 DUPTABLE                         R2 K2 [{"key", "source"}]
        1 SETTABLEKS                       R0 R2 K0 ["key"]
        3 DUPTABLE                         R3 K6 [{["type"] = "submenu", ["submenuCategories"]}]
        4 SETTABLEKS                       R1 R3 K5 ["submenuCategories"]
        6 SETTABLEKS                       R3 R2 K1 ["source"]
        8 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["fromAction"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_3:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+9]
        5 LOADK                            R3 K2 ["BasePart"]
        6 NAMECALL                         R1 R0 K1 ["IsA"]
        8 CALL                             R1 2 1
        9 JUMPIF                           R1 ; [+4]
       10 LOADK                            R3 K3 ["Attachment"]
       11 NAMECALL                         R1 R0 K1 ["IsA"]
       13 CALL                             R1 2 1
       14 RETURN                           R1 1

PROTO_4:
        0 LOADK                            R3 K0 ["PluginDebugService"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_5:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["UnifyModelPackagePublish3"]
        3 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        5 CALL                             R0 2 0
        6 GETUPVAL                         R0 0
        7 LOADK                            R1 K4 ["PackageTools"]
        8 LOADK                            R2 K5 ["DEPRECATED_ConvertToPackage"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["PackageTools"]
        2 LOADK                            R2 K1 ["ConvertToPackage"]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ExplorerPlugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["SharedFeatures"]
       13 GETTABLEKS                       R2 R2 K8 ["ContextMenu"]
       15 GETTABLEKS                       R2 R2 K9 ["ContextMenuTypes"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Packages"]
       22 GETTABLEKS                       R3 R3 K11 ["Explorer"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K10 ["Packages"]
       29 GETTABLEKS                       R4 R4 K12 ["Framework"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Src"]
       36 GETTABLEKS                       R5 R5 K13 ["Util"]
       38 GETTABLEKS                       R5 R5 K14 ["cleanHoles"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K6 ["Src"]
       45 GETTABLEKS                       R6 R6 K15 ["Flags"]
       47 GETTABLEKS                       R6 R6 K16 ["getFFlagDevAssetExport"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Flags"]
       56 GETTABLEKS                       R7 R7 K17 ["getFFlagEnableReimport"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K6 ["Src"]
       63 GETTABLEKS                       R8 R8 K15 ["Flags"]
       65 GETTABLEKS                       R8 R8 K18 ["getFFlagLuaExplorerHierarchySync"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K6 ["Src"]
       72 GETTABLEKS                       R9 R9 K15 ["Flags"]
       74 GETTABLEKS                       R9 R9 K19 ["getFFlagLuaExplorerPackages"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K5 [require]
       79 GETTABLEKS                       R10 R0 K6 ["Src"]
       81 GETTABLEKS                       R10 R10 K15 ["Flags"]
       83 GETTABLEKS                       R10 R10 K20 ["getFFlagPackageCondensedContextMenu"]
       85 CALL                             R9 1 1
       86 GETIMPORT                        R10 K5 [require]
       88 GETTABLEKS                       R11 R0 K6 ["Src"]
       90 GETTABLEKS                       R11 R11 K15 ["Flags"]
       92 GETTABLEKS                       R11 R11 K21 ["getFFlagReimportFileWatcher"]
       94 CALL                             R10 1 1
       95 GETIMPORT                        R11 K23 [game]
       97 LOADK                            R13 K24 ["CopyUniqueIdAction"]
       98 NAMECALL                         R11 R11 K25 ["GetEngineFeature"]
      100 CALL                             R11 2 1
      101 GETIMPORT                        R12 K23 [game]
      103 LOADK                            R14 K26 ["CopyAsJsonAction"]
      104 NAMECALL                         R12 R12 K25 ["GetEngineFeature"]
      106 CALL                             R12 2 1
      107 GETIMPORT                        R13 K23 [game]
      109 LOADK                            R15 K27 ["UnifiedSyncActions"]
      110 NAMECALL                         R13 R13 K25 ["GetEngineFeature"]
      112 CALL                             R13 2 1
      113 GETIMPORT                        R14 K23 [game]
      115 LOADK                            R16 K28 ["RevertInstanceOverridesAction"]
      116 NAMECALL                         R14 R14 K25 ["GetEngineFeature"]
      118 CALL                             R14 2 1
      119 GETIMPORT                        R15 K23 [game]
      121 LOADK                            R17 K29 ["StudioTextDocumentUploadAsset"]
      122 NAMECALL                         R15 R15 K25 ["GetEngineFeature"]
      124 CALL                             R15 2 1
      125 GETTABLEKS                       R16 R3 K13 ["Util"]
      127 GETTABLEKS                       R16 R16 K30 ["StudioUri"]
      129 DUPCLOSURE                       R17 K31 [PROTO_0]
      130 CAPTURE                          VAL R16
      131 DUPCLOSURE                       R18 K32 [PROTO_1]
      132 DUPCLOSURE                       R19 K33 [PROTO_2]
      133 CAPTURE                          VAL R16
      134 NEWTABLE                         R20 0 0
      136 DUPCLOSURE                       R21 K34 [PROTO_3]
      137 DUPCLOSURE                       R22 K35 [PROTO_4]
      138 MOVE                             R23 R7
      139 CALL                             R23 0 1
      140 JUMPIFNOT                        R23 ; [+35]
      141 NEWTABLE                         R25 0 3
      143 MOVE                             R26 R17
      144 GETTABLEKS                       R27 R16 K36 ["fromAction"]
      146 LOADK                            R28 K37 ["ScriptTools"]
      147 LOADK                            R29 K38 ["Open"]
      148 CALL                             R27 2 1
      149 LOADK                            R28 K39 ["NonServices"]
      150 CALL                             R26 2 1
      151 MOVE                             R27 R17
      152 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      154 LOADK                            R29 K40 ["FileSync"]
      155 LOADK                            R30 K41 ["OpenInExternalEditor"]
      156 CALL                             R28 2 1
      157 LOADK                            R29 K39 ["NonServices"]
      158 CALL                             R27 2 1
      159 MOVE                             R28 R17
      160 GETTABLEKS                       R29 R16 K36 ["fromAction"]
      162 LOADK                            R30 K37 ["ScriptTools"]
      163 LOADK                            R31 K42 ["OpenScriptHistory"]
      164 CALL                             R29 2 1
      165 LOADK                            R30 K39 ["NonServices"]
      166 CALL                             R28 2 1
      167 SETLIST                          R25 R26 3 [1]
      169 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      171 MOVE                             R24 R20
      172 GETIMPORT                        R23 K45 [table.insert]
      174 CALL                             R23 2 0
      175 JUMP                             ; [+26]
      176 NEWTABLE                         R25 0 2
      178 MOVE                             R26 R17
      179 GETTABLEKS                       R27 R16 K36 ["fromAction"]
      181 LOADK                            R28 K37 ["ScriptTools"]
      182 LOADK                            R29 K38 ["Open"]
      183 CALL                             R27 2 1
      184 LOADK                            R28 K39 ["NonServices"]
      185 CALL                             R26 2 1
      186 MOVE                             R27 R17
      187 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      189 LOADK                            R29 K37 ["ScriptTools"]
      190 LOADK                            R30 K42 ["OpenScriptHistory"]
      191 CALL                             R28 2 1
      192 LOADK                            R29 K39 ["NonServices"]
      193 CALL                             R27 2 1
      194 SETLIST                          R25 R26 2 [1]
      196 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      198 MOVE                             R24 R20
      199 GETIMPORT                        R23 K45 [table.insert]
      201 CALL                             R23 2 0
      202 MOVE                             R24 R20
      203 MOVE                             R25 R4
      204 NEWTABLE                         R26 0 8
      206 MOVE                             R27 R17
      207 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      209 LOADK                            R29 K46 ["Common"]
      210 LOADK                            R30 K47 ["Cut"]
      211 CALL                             R28 2 1
      212 LOADK                            R29 K39 ["NonServices"]
      213 CALL                             R27 2 1
      214 MOVE                             R28 R17
      215 GETTABLEKS                       R29 R16 K36 ["fromAction"]
      217 LOADK                            R30 K46 ["Common"]
      218 LOADK                            R31 K48 ["Copy"]
      219 CALL                             R29 2 1
      220 LOADK                            R30 K39 ["NonServices"]
      221 CALL                             R28 2 1
      222 NEWTABLE                         R30 0 1
      224 MOVE                             R31 R4
      225 NEWTABLE                         R32 0 3
      227 MOVE                             R33 R17
      228 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      230 LOADK                            R35 K49 ["BuilderTools"]
      231 LOADK                            R36 K50 ["CopyPath"]
      232 CALL                             R34 2 1
      233 LOADK                            R35 K51 ["All"]
      234 CALL                             R33 2 1
      235 JUMPIFNOT                        R11 ; [+9]
      236 MOVE                             R34 R17
      237 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      239 LOADK                            R36 K49 ["BuilderTools"]
      240 LOADK                            R37 K52 ["CopyUniqueId"]
      241 CALL                             R35 2 1
      242 LOADK                            R36 K51 ["All"]
      243 CALL                             R34 2 1
      244 JUMP                             ; [+1]
      245 LOADNIL                          R34
      246 JUMPIFNOT                        R12 ; [+9]
      247 MOVE                             R35 R17
      248 GETTABLEKS                       R36 R16 K36 ["fromAction"]
      250 LOADK                            R37 K49 ["BuilderTools"]
      251 LOADK                            R38 K53 ["CopyAsJson"]
      252 CALL                             R36 2 1
      253 LOADK                            R37 K51 ["All"]
      254 CALL                             R35 2 1
      255 JUMP                             ; [+1]
      256 LOADNIL                          R35
      257 SETLIST                          R32 R33 3 [1]
      259 CALL                             R31 1 -1
      260 SETLIST                          R30 R31 -1 [1]
      262 DUPTABLE                         R29 K57 [{["key"] = "CopyAs", ["source"]}]
      263 DUPTABLE                         R31 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      264 SETTABLEKS                       R30 R31 K60 ["submenuCategories"]
      266 SETTABLEKS                       R31 R29 K56 ["source"]
      268 MOVE                             R30 R17
      269 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      271 LOADK                            R32 K46 ["Common"]
      272 LOADK                            R33 K62 ["PasteInto"]
      273 CALL                             R31 2 1
      274 LOADK                            R32 K51 ["All"]
      275 CALL                             R30 2 1
      276 MOVE                             R31 R17
      277 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      279 LOADK                            R33 K49 ["BuilderTools"]
      280 LOADK                            R34 K63 ["PasteIntoAtOriginalLocation"]
      281 CALL                             R32 2 1
      282 LOADK                            R33 K51 ["All"]
      283 CALL                             R31 2 1
      284 MOVE                             R32 R17
      285 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      287 LOADK                            R34 K46 ["Common"]
      288 LOADK                            R35 K64 ["Duplicate"]
      289 CALL                             R33 2 1
      290 LOADK                            R34 K39 ["NonServices"]
      291 CALL                             R32 2 1
      292 MOVE                             R33 R17
      293 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      295 LOADK                            R35 K46 ["Common"]
      296 LOADK                            R36 K65 ["Delete"]
      297 CALL                             R34 2 1
      298 LOADK                            R35 K39 ["NonServices"]
      299 CALL                             R33 2 1
      300 MOVE                             R34 R17
      301 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      303 LOADK                            R36 K11 ["Explorer"]
      304 LOADK                            R37 K66 ["Rename"]
      305 CALL                             R35 2 1
      306 LOADK                            R36 K51 ["All"]
      307 LOADNIL                          R37
      308 GETTABLEKS                       R38 R2 K67 ["Data"]
      310 GETTABLEKS                       R38 R38 K8 ["ContextMenu"]
      312 GETTABLEKS                       R38 R38 K68 ["coreItems"]
      314 GETTABLEKS                       R38 R38 K69 ["rename"]
      316 CALL                             R34 4 1
      317 SETLIST                          R26 R27 8 [1]
      319 CALL                             R25 1 -1
      320 FASTCALL                         TABLE_INSERT ; [+2]
      321 GETIMPORT                        R23 K45 [table.insert]
      323 CALL                             R23 -1 0
      324 NEWTABLE                         R25 0 4
      326 MOVE                             R26 R17
      327 GETTABLEKS                       R27 R16 K36 ["fromAction"]
      329 LOADK                            R28 K49 ["BuilderTools"]
      330 LOADK                            R29 K70 ["GroupAsModel"]
      331 CALL                             R27 2 1
      332 LOADK                            R28 K39 ["NonServices"]
      333 CALL                             R26 2 1
      334 MOVE                             R27 R17
      335 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      337 LOADK                            R29 K49 ["BuilderTools"]
      338 LOADK                            R30 K71 ["GroupAsFolder"]
      339 CALL                             R28 2 1
      340 LOADK                            R29 K39 ["NonServices"]
      341 CALL                             R27 2 1
      342 MOVE                             R28 R17
      343 GETTABLEKS                       R29 R16 K36 ["fromAction"]
      345 LOADK                            R30 K49 ["BuilderTools"]
      346 LOADK                            R31 K72 ["Ungroup"]
      347 CALL                             R29 2 1
      348 LOADK                            R30 K39 ["NonServices"]
      349 CALL                             R28 2 1
      350 NEWTABLE                         R30 0 1
      352 NEWTABLE                         R31 0 4
      354 MOVE                             R32 R17
      355 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      357 LOADK                            R34 K49 ["BuilderTools"]
      358 LOADK                            R35 K73 ["UnionSelection"]
      359 CALL                             R33 2 1
      360 LOADK                            R34 K39 ["NonServices"]
      361 CALL                             R32 2 1
      362 MOVE                             R33 R17
      363 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      365 LOADK                            R35 K49 ["BuilderTools"]
      366 LOADK                            R36 K74 ["IntersectSelection"]
      367 CALL                             R34 2 1
      368 LOADK                            R35 K39 ["NonServices"]
      369 CALL                             R33 2 1
      370 MOVE                             R34 R17
      371 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      373 LOADK                            R36 K49 ["BuilderTools"]
      374 LOADK                            R37 K75 ["NegateSelection"]
      375 CALL                             R35 2 1
      376 LOADK                            R36 K39 ["NonServices"]
      377 CALL                             R34 2 1
      378 MOVE                             R35 R17
      379 GETTABLEKS                       R36 R16 K36 ["fromAction"]
      381 LOADK                            R37 K49 ["BuilderTools"]
      382 LOADK                            R38 K76 ["SeparateSelection"]
      383 CALL                             R36 2 1
      384 LOADK                            R37 K39 ["NonServices"]
      385 CALL                             R35 2 1
      386 SETLIST                          R31 R32 4 [1]
      388 SETLIST                          R30 R31 1 [1]
      390 DUPTABLE                         R29 K78 [{["key"] = "solidModeling", ["source"]}]
      391 DUPTABLE                         R31 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      392 SETTABLEKS                       R30 R31 K60 ["submenuCategories"]
      394 SETTABLEKS                       R31 R29 K56 ["source"]
      396 SETLIST                          R25 R26 4 [1]
      398 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      400 MOVE                             R24 R20
      401 GETIMPORT                        R23 K45 [table.insert]
      403 CALL                             R23 2 0
      404 MOVE                             R24 R20
      405 MOVE                             R25 R4
      406 NEWTABLE                         R26 0 5
      408 NEWTABLE                         R28 0 1
      410 NEWTABLE                         R29 0 3
      412 MOVE                             R30 R17
      413 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      415 LOADK                            R32 K49 ["BuilderTools"]
      416 LOADK                            R33 K79 ["InsertPartIntoSelection"]
      417 CALL                             R31 2 1
      418 LOADK                            R32 K51 ["All"]
      419 CALL                             R30 2 1
      420 MOVE                             R31 R17
      421 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      423 LOADK                            R33 K49 ["BuilderTools"]
      424 LOADK                            R34 K80 ["InsertObject"]
      425 CALL                             R32 2 1
      426 LOADK                            R33 K51 ["All"]
      427 CALL                             R31 2 1
      428 MOVE                             R32 R17
      429 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      431 LOADK                            R34 K49 ["BuilderTools"]
      432 LOADK                            R35 K81 ["InsertFromFile"]
      433 CALL                             R33 2 1
      434 LOADK                            R34 K51 ["All"]
      435 CALL                             R32 2 1
      436 SETLIST                          R29 R30 3 [1]
      438 SETLIST                          R28 R29 1 [1]
      440 DUPTABLE                         R27 K82 [{["key"] = "insert", ["source"]}]
      441 DUPTABLE                         R29 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      442 SETTABLEKS                       R28 R29 K60 ["submenuCategories"]
      444 SETTABLEKS                       R29 R27 K56 ["source"]
      446 MOVE                             R29 R4
      447 NEWTABLE                         R30 0 1
      449 NEWTABLE                         R31 0 4
      451 MOVE                             R32 R17
      452 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      454 LOADK                            R34 K46 ["Common"]
      455 LOADK                            R35 K83 ["SelectParents"]
      456 CALL                             R33 2 1
      457 LOADK                            R34 K39 ["NonServices"]
      458 LOADNIL                          R35
      459 CALL                             R32 3 1
      460 MOVE                             R33 R17
      461 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      463 LOADK                            R35 K46 ["Common"]
      464 LOADK                            R36 K84 ["SelectChildren"]
      465 CALL                             R34 2 1
      466 LOADK                            R35 K51 ["All"]
      467 LOADNIL                          R36
      468 CALL                             R33 3 1
      469 MOVE                             R34 R17
      470 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      472 LOADK                            R36 K11 ["Explorer"]
      473 LOADK                            R37 K85 ["ExpandAll"]
      474 CALL                             R35 2 1
      475 LOADK                            R36 K51 ["All"]
      476 LOADNIL                          R37
      477 GETTABLEKS                       R38 R2 K67 ["Data"]
      479 GETTABLEKS                       R38 R38 K8 ["ContextMenu"]
      481 GETTABLEKS                       R38 R38 K68 ["coreItems"]
      483 GETTABLEKS                       R38 R38 K86 ["expandAll"]
      485 CALL                             R34 4 1
      486 MOVE                             R35 R17
      487 GETTABLEKS                       R36 R16 K36 ["fromAction"]
      489 LOADK                            R37 K11 ["Explorer"]
      490 LOADK                            R38 K87 ["CollapseAll"]
      491 CALL                             R36 2 1
      492 LOADK                            R37 K51 ["All"]
      493 LOADNIL                          R38
      494 GETTABLEKS                       R39 R2 K67 ["Data"]
      496 GETTABLEKS                       R39 R39 K8 ["ContextMenu"]
      498 GETTABLEKS                       R39 R39 K68 ["coreItems"]
      500 GETTABLEKS                       R39 R39 K88 ["collapseAll"]
      502 CALL                             R35 4 1
      503 SETLIST                          R31 R32 4 [1]
      505 SETLIST                          R30 R31 1 [1]
      507 CALL                             R29 1 1
      508 DUPTABLE                         R28 K90 [{["key"] = "hierarchy", ["source"]}]
      509 DUPTABLE                         R30 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      510 SETTABLEKS                       R29 R30 K60 ["submenuCategories"]
      512 SETTABLEKS                       R30 R28 K56 ["source"]
      514 MOVE                             R29 R17
      515 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      517 LOADK                            R31 K49 ["BuilderTools"]
      518 LOADK                            R32 K91 ["ZoomExtents"]
      519 CALL                             R30 2 1
      520 LOADK                            R31 K39 ["NonServices"]
      521 MOVE                             R32 R21
      522 CALL                             R29 3 1
      523 MOVE                             R30 R17
      524 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      526 LOADK                            R32 K49 ["BuilderTools"]
      527 LOADK                            R33 K92 ["ShowOrientationIndicator"]
      528 CALL                             R31 2 1
      529 LOADK                            R32 K39 ["NonServices"]
      530 CALL                             R30 2 1
      531 MOVE                             R31 R17
      532 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      534 LOADK                            R33 K37 ["ScriptTools"]
      535 LOADK                            R34 K93 ["ToggleScripts"]
      536 CALL                             R32 2 1
      537 LOADK                            R33 K39 ["NonServices"]
      538 CALL                             R31 2 1
      539 SETLIST                          R26 R27 5 [1]
      541 CALL                             R25 1 -1
      542 FASTCALL                         TABLE_INSERT ; [+2]
      543 GETIMPORT                        R23 K45 [table.insert]
      545 CALL                             R23 -1 0
      546 NEWTABLE                         R25 0 4
      548 MOVE                             R26 R17
      549 GETTABLEKS                       R27 R16 K36 ["fromAction"]
      551 LOADK                            R28 K94 ["PluginDebugging"]
      552 LOADK                            R29 K95 ["SaveAndReloadDebuggablePlugin"]
      553 CALL                             R27 2 1
      554 LOADK                            R28 K51 ["All"]
      555 CALL                             R26 2 1
      556 MOVE                             R27 R17
      557 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      559 LOADK                            R29 K94 ["PluginDebugging"]
      560 LOADK                            R30 K96 ["ReloadDebuggablePlugin"]
      561 CALL                             R28 2 1
      562 LOADK                            R29 K51 ["All"]
      563 CALL                             R27 2 1
      564 MOVE                             R28 R17
      565 GETTABLEKS                       R29 R16 K36 ["fromAction"]
      567 LOADK                            R30 K94 ["PluginDebugging"]
      568 LOADK                            R31 K97 ["SaveAndReloadAllDebuggablePlugins"]
      569 CALL                             R29 2 1
      570 LOADK                            R30 K51 ["All"]
      571 MOVE                             R31 R22
      572 CALL                             R28 3 1
      573 MOVE                             R29 R17
      574 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      576 LOADK                            R31 K94 ["PluginDebugging"]
      577 LOADK                            R32 K98 ["SaveBuildAndReloadDebuggablePlugin"]
      578 CALL                             R30 2 1
      579 LOADK                            R31 K51 ["All"]
      580 CALL                             R29 2 1
      581 SETLIST                          R25 R26 4 [1]
      583 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      585 MOVE                             R24 R20
      586 GETIMPORT                        R23 K45 [table.insert]
      588 CALL                             R23 2 0
      589 MOVE                             R23 R7
      590 CALL                             R23 0 1
      591 JUMPIFNOT                        R23 ; [+154]
      592 JUMPIFNOT                        R13 ; [+65]
      593 NEWTABLE                         R25 0 1
      595 NEWTABLE                         R27 0 1
      597 NEWTABLE                         R28 0 5
      599 MOVE                             R29 R17
      600 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      602 LOADK                            R31 K40 ["FileSync"]
      603 LOADK                            R32 K99 ["StopScriptSync"]
      604 CALL                             R30 2 1
      605 LOADK                            R31 K51 ["All"]
      606 CALL                             R29 2 1
      607 MOVE                             R30 R17
      608 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      610 LOADK                            R32 K40 ["FileSync"]
      611 LOADK                            R33 K100 ["StartSync"]
      612 CALL                             R31 2 1
      613 LOADK                            R32 K51 ["All"]
      614 CALL                             R30 2 1
      615 MOVE                             R31 R17
      616 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      618 LOADK                            R33 K40 ["FileSync"]
      619 LOADK                            R34 K101 ["ResumeScriptSync"]
      620 CALL                             R32 2 1
      621 LOADK                            R33 K51 ["All"]
      622 CALL                             R31 2 1
      623 MOVE                             R32 R17
      624 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      626 LOADK                            R34 K40 ["FileSync"]
      627 LOADK                            R35 K102 ["ShowInFolder"]
      628 CALL                             R33 2 1
      629 LOADK                            R34 K51 ["All"]
      630 CALL                             R32 2 1
      631 MOVE                             R33 R17
      632 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      634 LOADK                            R35 K40 ["FileSync"]
      635 LOADK                            R36 K103 ["SelectSyncingRoot"]
      636 CALL                             R34 2 1
      637 LOADK                            R35 K51 ["All"]
      638 CALL                             R33 2 1
      639 SETLIST                          R28 R29 5 [1]
      641 SETLIST                          R27 R28 1 [1]
      643 DUPTABLE                         R26 K105 [{["key"] = "scriptSync", ["source"]}]
      644 DUPTABLE                         R28 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      645 SETTABLEKS                       R27 R28 K60 ["submenuCategories"]
      647 SETTABLEKS                       R28 R26 K56 ["source"]
      649 SETLIST                          R25 R26 1 [1]
      651 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      653 MOVE                             R24 R20
      654 GETIMPORT                        R23 K45 [table.insert]
      656 CALL                             R23 2 0
      657 JUMP                             ; [+88]
      658 NEWTABLE                         R25 0 1
      660 NEWTABLE                         R27 0 1
      662 NEWTABLE                         R28 0 8
      664 MOVE                             R29 R17
      665 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      667 LOADK                            R31 K40 ["FileSync"]
      668 LOADK                            R32 K99 ["StopScriptSync"]
      669 CALL                             R30 2 1
      670 LOADK                            R31 K51 ["All"]
      671 CALL                             R29 2 1
      672 MOVE                             R30 R17
      673 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      675 LOADK                            R32 K40 ["FileSync"]
      676 LOADK                            R33 K106 ["StartSyncToNewFile"]
      677 CALL                             R31 2 1
      678 LOADK                            R32 K39 ["NonServices"]
      679 CALL                             R30 2 1
      680 MOVE                             R31 R17
      681 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      683 LOADK                            R33 K40 ["FileSync"]
      684 LOADK                            R34 K107 ["StartSyncToExistingFile"]
      685 CALL                             R32 2 1
      686 LOADK                            R33 K39 ["NonServices"]
      687 CALL                             R31 2 1
      688 MOVE                             R32 R17
      689 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      691 LOADK                            R34 K40 ["FileSync"]
      692 LOADK                            R35 K108 ["StartSyncSelectedInstancesTo"]
      693 CALL                             R33 2 1
      694 LOADK                            R34 K51 ["All"]
      695 CALL                             R32 2 1
      696 MOVE                             R33 R17
      697 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      699 LOADK                            R35 K40 ["FileSync"]
      700 LOADK                            R36 K109 ["StartSyncToDirectory"]
      701 CALL                             R34 2 1
      702 LOADK                            R35 K51 ["All"]
      703 CALL                             R33 2 1
      704 MOVE                             R34 R17
      705 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      707 LOADK                            R36 K40 ["FileSync"]
      708 LOADK                            R37 K101 ["ResumeScriptSync"]
      709 CALL                             R35 2 1
      710 LOADK                            R36 K51 ["All"]
      711 CALL                             R34 2 1
      712 MOVE                             R35 R17
      713 GETTABLEKS                       R36 R16 K36 ["fromAction"]
      715 LOADK                            R37 K40 ["FileSync"]
      716 LOADK                            R38 K102 ["ShowInFolder"]
      717 CALL                             R36 2 1
      718 LOADK                            R37 K51 ["All"]
      719 CALL                             R35 2 1
      720 MOVE                             R36 R17
      721 GETTABLEKS                       R37 R16 K36 ["fromAction"]
      723 LOADK                            R38 K40 ["FileSync"]
      724 LOADK                            R39 K103 ["SelectSyncingRoot"]
      725 CALL                             R37 2 1
      726 LOADK                            R38 K51 ["All"]
      727 CALL                             R36 2 1
      728 SETLIST                          R28 R29 8 [1]
      730 SETLIST                          R27 R28 1 [1]
      732 DUPTABLE                         R26 K105 [{["key"] = "scriptSync", ["source"]}]
      733 DUPTABLE                         R28 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      734 SETTABLEKS                       R27 R28 K60 ["submenuCategories"]
      736 SETTABLEKS                       R28 R26 K56 ["source"]
      738 SETLIST                          R25 R26 1 [1]
      740 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      742 MOVE                             R24 R20
      743 GETIMPORT                        R23 K45 [table.insert]
      745 CALL                             R23 2 0
      746 MOVE                             R23 R8
      747 CALL                             R23 0 1
      748 JUMPIFNOT                        R23 ; [+194]
      749 MOVE                             R23 R9
      750 CALL                             R23 0 1
      751 JUMPIFNOT                        R23 ; [+98]
      752 NEWTABLE                         R25 0 1
      754 NEWTABLE                         R27 0 4
      756 NEWTABLE                         R28 0 2
      758 MOVE                             R29 R17
      759 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      761 LOADK                            R31 K110 ["PackageTools"]
      762 LOADK                            R32 K111 ["PublishPackage"]
      763 CALL                             R30 2 1
      764 LOADK                            R31 K39 ["NonServices"]
      765 CALL                             R29 2 1
      766 MOVE                             R30 R17
      767 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      769 LOADK                            R32 K110 ["PackageTools"]
      770 LOADK                            R33 K112 ["GetLatestPackage"]
      771 CALL                             R31 2 1
      772 LOADK                            R32 K39 ["NonServices"]
      773 CALL                             R30 2 1
      774 SETLIST                          R28 R29 2 [1]
      776 NEWTABLE                         R29 0 2
      778 MOVE                             R30 R17
      779 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      781 LOADK                            R32 K110 ["PackageTools"]
      782 LOADK                            R33 K113 ["ShowPackagesDiff"]
      783 CALL                             R31 2 1
      784 LOADK                            R32 K39 ["NonServices"]
      785 CALL                             R30 2 1
      786 MOVE                             R31 R17
      787 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      789 LOADK                            R33 K110 ["PackageTools"]
      790 LOADK                            R34 K114 ["PackageDetails"]
      791 CALL                             R32 2 1
      792 LOADK                            R33 K39 ["NonServices"]
      793 CALL                             R31 2 1
      794 SETLIST                          R29 R30 2 [1]
      796 NEWTABLE                         R30 0 1
      798 MOVE                             R31 R17
      799 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      801 LOADK                            R33 K110 ["PackageTools"]
      802 LOADK                            R34 K115 ["MassUpdate"]
      803 CALL                             R32 2 1
      804 LOADK                            R33 K39 ["NonServices"]
      805 CALL                             R31 2 1
      806 SETLIST                          R30 R31 1 [1]
      808 MOVE                             R31 R4
      809 NEWTABLE                         R32 0 2
      811 MOVE                             R33 R17
      812 GETTABLEKS                       R34 R16 K36 ["fromAction"]
      814 LOADK                            R35 K110 ["PackageTools"]
      815 LOADK                            R36 K116 ["UndoPackageChanges"]
      816 CALL                             R34 2 1
      817 LOADK                            R35 K39 ["NonServices"]
      818 CALL                             R33 2 1
      819 JUMPIFNOT                        R14 ; [+9]
      820 MOVE                             R34 R17
      821 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      823 LOADK                            R36 K110 ["PackageTools"]
      824 LOADK                            R37 K117 ["RevertInstanceOverrides"]
      825 CALL                             R35 2 1
      826 LOADK                            R36 K39 ["NonServices"]
      827 CALL                             R34 2 1
      828 JUMP                             ; [+1]
      829 LOADNIL                          R34
      830 SETLIST                          R32 R33 2 [1]
      832 CALL                             R31 1 -1
      833 SETLIST                          R27 R28 -1 [1]
      835 DUPTABLE                         R26 K119 [{["key"] = "package", ["source"]}]
      836 DUPTABLE                         R28 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      837 SETTABLEKS                       R27 R28 K60 ["submenuCategories"]
      839 SETTABLEKS                       R28 R26 K56 ["source"]
      841 SETLIST                          R25 R26 1 [1]
      843 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      845 MOVE                             R24 R20
      846 GETIMPORT                        R23 K45 [table.insert]
      848 CALL                             R23 2 0
      849 JUMP                             ; [+149]
      850 MOVE                             R24 R20
      851 MOVE                             R25 R4
      852 NEWTABLE                         R26 0 5
      854 MOVE                             R27 R17
      855 GETTABLEKS                       R28 R16 K36 ["fromAction"]
      857 LOADK                            R29 K110 ["PackageTools"]
      858 LOADK                            R30 K111 ["PublishPackage"]
      859 CALL                             R28 2 1
      860 LOADK                            R29 K39 ["NonServices"]
      861 CALL                             R27 2 1
      862 MOVE                             R28 R17
      863 GETTABLEKS                       R29 R16 K36 ["fromAction"]
      865 LOADK                            R30 K110 ["PackageTools"]
      866 LOADK                            R31 K116 ["UndoPackageChanges"]
      867 CALL                             R29 2 1
      868 LOADK                            R30 K39 ["NonServices"]
      869 CALL                             R28 2 1
      870 JUMPIFNOT                        R14 ; [+9]
      871 MOVE                             R29 R17
      872 GETTABLEKS                       R30 R16 K36 ["fromAction"]
      874 LOADK                            R31 K110 ["PackageTools"]
      875 LOADK                            R32 K117 ["RevertInstanceOverrides"]
      876 CALL                             R30 2 1
      877 LOADK                            R31 K39 ["NonServices"]
      878 CALL                             R29 2 1
      879 JUMP                             ; [+1]
      880 LOADNIL                          R29
      881 MOVE                             R30 R17
      882 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      884 LOADK                            R32 K110 ["PackageTools"]
      885 LOADK                            R33 K112 ["GetLatestPackage"]
      886 CALL                             R31 2 1
      887 LOADK                            R32 K39 ["NonServices"]
      888 CALL                             R30 2 1
      889 NEWTABLE                         R32 0 1
      891 NEWTABLE                         R33 0 4
      893 MOVE                             R34 R17
      894 GETTABLEKS                       R35 R16 K36 ["fromAction"]
      896 LOADK                            R36 K110 ["PackageTools"]
      897 LOADK                            R37 K120 ["DiffPackageAgainstLatest"]
      898 CALL                             R35 2 1
      899 LOADK                            R36 K39 ["NonServices"]
      900 CALL                             R34 2 1
      901 MOVE                             R35 R17
      902 GETTABLEKS                       R36 R16 K36 ["fromAction"]
      904 LOADK                            R37 K110 ["PackageTools"]
      905 LOADK                            R38 K115 ["MassUpdate"]
      906 CALL                             R36 2 1
      907 LOADK                            R37 K39 ["NonServices"]
      908 CALL                             R35 2 1
      909 MOVE                             R36 R17
      910 GETTABLEKS                       R37 R16 K36 ["fromAction"]
      912 LOADK                            R38 K110 ["PackageTools"]
      913 LOADK                            R39 K113 ["ShowPackagesDiff"]
      914 CALL                             R37 2 1
      915 LOADK                            R38 K39 ["NonServices"]
      916 CALL                             R36 2 1
      917 MOVE                             R37 R17
      918 GETTABLEKS                       R38 R16 K36 ["fromAction"]
      920 LOADK                            R39 K110 ["PackageTools"]
      921 LOADK                            R40 K114 ["PackageDetails"]
      922 CALL                             R38 2 1
      923 LOADK                            R39 K39 ["NonServices"]
      924 CALL                             R37 2 1
      925 SETLIST                          R33 R34 4 [1]
      927 SETLIST                          R32 R33 1 [1]
      929 DUPTABLE                         R31 K122 [{["key"] = "morePackageOptions", ["source"]}]
      930 DUPTABLE                         R33 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      931 SETTABLEKS                       R32 R33 K60 ["submenuCategories"]
      933 SETTABLEKS                       R33 R31 K56 ["source"]
      935 SETLIST                          R26 R27 5 [1]
      937 CALL                             R25 1 -1
      938 FASTCALL                         TABLE_INSERT ; [+2]
      939 GETIMPORT                        R23 K45 [table.insert]
      941 CALL                             R23 -1 0
      942 JUMP                             ; [+56]
      943 NEWTABLE                         R25 0 2
      945 MOVE                             R26 R17
      946 GETTABLEKS                       R27 R16 K36 ["fromAction"]
      948 LOADK                            R28 K110 ["PackageTools"]
      949 LOADK                            R29 K111 ["PublishPackage"]
      950 CALL                             R27 2 1
      951 LOADK                            R28 K39 ["NonServices"]
      952 CALL                             R26 2 1
      953 NEWTABLE                         R28 0 1
      955 NEWTABLE                         R29 0 3
      957 MOVE                             R30 R17
      958 GETTABLEKS                       R31 R16 K36 ["fromAction"]
      960 LOADK                            R32 K110 ["PackageTools"]
      961 LOADK                            R33 K115 ["MassUpdate"]
      962 CALL                             R31 2 1
      963 LOADK                            R32 K39 ["NonServices"]
      964 CALL                             R30 2 1
      965 MOVE                             R31 R17
      966 GETTABLEKS                       R32 R16 K36 ["fromAction"]
      968 LOADK                            R33 K110 ["PackageTools"]
      969 LOADK                            R34 K113 ["ShowPackagesDiff"]
      970 CALL                             R32 2 1
      971 LOADK                            R33 K39 ["NonServices"]
      972 CALL                             R31 2 1
      973 MOVE                             R32 R17
      974 GETTABLEKS                       R33 R16 K36 ["fromAction"]
      976 LOADK                            R34 K110 ["PackageTools"]
      977 LOADK                            R35 K114 ["PackageDetails"]
      978 CALL                             R33 2 1
      979 LOADK                            R34 K39 ["NonServices"]
      980 CALL                             R32 2 1
      981 SETLIST                          R29 R30 3 [1]
      983 SETLIST                          R28 R29 1 [1]
      985 DUPTABLE                         R27 K122 [{["key"] = "morePackageOptions", ["source"]}]
      986 DUPTABLE                         R29 K61 [{["type"] = "submenu", ["submenuCategories"]}]
      987 SETTABLEKS                       R28 R29 K60 ["submenuCategories"]
      989 SETTABLEKS                       R29 R27 K56 ["source"]
      991 SETLIST                          R25 R26 2 [1]
      993 FASTCALL2                        TABLE_INSERT R20 R25 ; [+4]
      995 MOVE                             R24 R20
      996 GETIMPORT                        R23 K45 [table.insert]
      998 CALL                             R23 2 0
      999 DUPCLOSURE                       R24 K123 [PROTO_5]
     1000 CAPTURE                          VAL R19
     1001 DUPCLOSURE                       R25 K124 [PROTO_6]
     1002 CAPTURE                          VAL R19
     1003 FASTPCALL                        xpcall 2 ; [+2]
     1004 GETIMPORT                        R23 K126 [xpcall]
     1006 CALL                             R23 2 2
     1007 MOVE                             R25 R6
     1008 CALL                             R25 0 1
     1009 JUMPIFNOT                        R25 ; [+101]
     1010 GETIMPORT                        R25 K5 [require]
     1012 GETTABLEKS                       R26 R0 K10 ["Packages"]
     1014 GETTABLEKS                       R26 R26 K127 ["SharedPluginConstants"]
     1016 CALL                             R25 1 1
     1017 GETTABLEKS                       R26 R25 K128 ["REIMPORT"]
     1019 GETTABLEKS                       R26 R26 K129 ["ACTION_ID"]
     1021 GETTABLEKS                       R27 R25 K128 ["REIMPORT"]
     1023 GETTABLEKS                       R27 R27 K130 ["ACTION_EVENTS"]
     1025 NEWTABLE                         R30 0 1
     1027 NEWTABLE                         R32 0 1
     1029 MOVE                             R33 R4
     1030 NEWTABLE                         R34 0 5
     1032 MOVE                             R35 R17
     1033 GETTABLEKS                       R37 R27 K128 ["REIMPORT"]
     1035 GETTABLEKS                       R38 R16 K36 ["fromAction"]
     1037 MOVE                             R39 R26
     1038 MOVE                             R40 R37
     1039 CALL                             R38 2 1
     1040 MOVE                             R36 R38
     1041 LOADK                            R37 K39 ["NonServices"]
     1042 CALL                             R35 2 1
     1043 MOVE                             R36 R17
     1044 GETTABLEKS                       R38 R27 K131 ["REIMPORT_RELATIVE_TO_THIS"]
     1046 GETTABLEKS                       R39 R16 K36 ["fromAction"]
     1048 MOVE                             R40 R26
     1049 MOVE                             R41 R38
     1050 CALL                             R39 2 1
     1051 MOVE                             R37 R39
     1052 LOADK                            R38 K39 ["NonServices"]
     1053 CALL                             R36 2 1
     1054 MOVE                             R37 R17
     1055 GETTABLEKS                       R39 R27 K132 ["CONFIGURE"]
     1057 GETTABLEKS                       R40 R16 K36 ["fromAction"]
     1059 MOVE                             R41 R26
     1060 MOVE                             R42 R39
     1061 CALL                             R40 2 1
     1062 MOVE                             R38 R40
     1063 LOADK                            R39 K39 ["NonServices"]
     1064 CALL                             R37 2 1
     1065 MOVE                             R38 R17
     1066 GETTABLEKS                       R40 R27 K133 ["CLEAR_REIMPORT_CONFIG"]
     1068 GETTABLEKS                       R41 R16 K36 ["fromAction"]
     1070 MOVE                             R42 R26
     1071 MOVE                             R43 R40
     1072 CALL                             R41 2 1
     1073 MOVE                             R39 R41
     1074 LOADK                            R40 K39 ["NonServices"]
     1075 CALL                             R38 2 1
     1076 MOVE                             R40 R10
     1077 CALL                             R40 0 1
     1078 JUMPIFNOT                        R40 ; [+12]
     1079 MOVE                             R39 R17
     1080 GETTABLEKS                       R41 R27 K134 ["WATCH_INSTANCE_FILE"]
     1082 GETTABLEKS                       R42 R16 K36 ["fromAction"]
     1084 MOVE                             R43 R26
     1085 MOVE                             R44 R41
     1086 CALL                             R42 2 1
     1087 MOVE                             R40 R42
     1088 LOADK                            R41 K39 ["NonServices"]
     1089 CALL                             R39 2 1
     1090 JUMP                             ; [+1]
     1091 LOADNIL                          R39
     1092 SETLIST                          R34 R35 5 [1]
     1094 CALL                             R33 1 -1
     1095 SETLIST                          R32 R33 -1 [1]
     1097 DUPTABLE                         R31 K136 [{["key"] = "Reimport", ["source"]}]
     1098 DUPTABLE                         R33 K61 [{["type"] = "submenu", ["submenuCategories"]}]
     1099 SETTABLEKS                       R32 R33 K60 ["submenuCategories"]
     1101 SETTABLEKS                       R33 R31 K56 ["source"]
     1103 SETLIST                          R30 R31 1 [1]
     1105 FASTCALL2                        TABLE_INSERT R20 R30 ; [+4]
     1107 MOVE                             R29 R20
     1108 GETIMPORT                        R28 K45 [table.insert]
     1110 CALL                             R28 2 0
     1111 JUMPIFNOT                        R15 ; [+34]
     1112 GETIMPORT                        R25 K5 [require]
     1114 GETTABLEKS                       R26 R0 K10 ["Packages"]
     1116 GETTABLEKS                       R26 R26 K127 ["SharedPluginConstants"]
     1118 CALL                             R25 1 1
     1119 GETTABLEKS                       R26 R25 K137 ["TEXT_DOCUMENT_ASSET_EDITOR"]
     1121 NEWTABLE                         R29 0 1
     1123 MOVE                             R30 R17
     1124 GETTABLEKS                       R32 R26 K129 ["ACTION_ID"]
     1126 GETTABLEKS                       R33 R26 K130 ["ACTION_EVENTS"]
     1128 GETTABLEKS                       R33 R33 K138 ["UPLOAD_TO_ASSET"]
     1130 GETTABLEKS                       R34 R16 K36 ["fromAction"]
     1132 MOVE                             R35 R32
     1133 MOVE                             R36 R33
     1134 CALL                             R34 2 1
     1135 MOVE                             R31 R34
     1136 LOADK                            R32 K39 ["NonServices"]
     1137 CALL                             R30 2 1
     1138 SETLIST                          R29 R30 1 [1]
     1140 FASTCALL2                        TABLE_INSERT R20 R29 ; [+4]
     1142 MOVE                             R28 R20
     1143 GETIMPORT                        R27 K45 [table.insert]
     1145 CALL                             R27 2 0
     1146 MOVE                             R25 R5
     1147 CALL                             R25 0 1
     1148 JUMPIF                           R25 ; [+86]
     1149 MOVE                             R26 R20
     1150 MOVE                             R27 R4
     1151 NEWTABLE                         R28 0 4
     1153 MOVE                             R29 R17
     1154 GETTABLEKS                       R30 R16 K36 ["fromAction"]
     1156 LOADK                            R31 K139 ["LocalizationTools"]
     1157 LOADK                            R32 K140 ["SaveCsv"]
     1158 CALL                             R30 2 1
     1159 LOADK                            R31 K39 ["NonServices"]
     1160 CALL                             R29 2 1
     1161 MOVE                             R30 R17
     1162 GETTABLEKS                       R31 R16 K36 ["fromAction"]
     1164 LOADK                            R32 K139 ["LocalizationTools"]
     1165 LOADK                            R33 K141 ["LoadCsv"]
     1166 CALL                             R31 2 1
     1167 LOADK                            R32 K39 ["NonServices"]
     1168 CALL                             R30 2 1
     1169 MOVE                             R31 R17
     1170 MOVE                             R32 R24
     1171 LOADK                            R33 K39 ["NonServices"]
     1172 CALL                             R31 2 1
     1173 NEWTABLE                         R33 0 1
     1175 NEWTABLE                         R34 0 5
     1177 MOVE                             R35 R17
     1178 GETTABLEKS                       R36 R16 K36 ["fromAction"]
     1180 LOADK                            R37 K142 ["Export"]
     1181 LOADK                            R38 K143 ["PublishSelectionToRoblox"]
     1182 CALL                             R36 2 1
     1183 LOADK                            R37 K39 ["NonServices"]
     1184 CALL                             R35 2 1
     1185 MOVE                             R36 R17
     1186 GETTABLEKS                       R37 R16 K36 ["fromAction"]
     1188 LOADK                            R38 K142 ["Export"]
     1189 LOADK                            R39 K144 ["SaveSelectionToFile"]
     1190 CALL                             R37 2 1
     1191 LOADK                            R38 K51 ["All"]
     1192 CALL                             R36 2 1
     1193 MOVE                             R37 R17
     1194 GETTABLEKS                       R38 R16 K36 ["fromAction"]
     1196 LOADK                            R39 K145 ["PluginManagement"]
     1197 LOADK                            R40 K146 ["SaveAsLocalPlugin"]
     1198 CALL                             R38 2 1
     1199 LOADK                            R39 K51 ["All"]
     1200 CALL                             R37 2 1
     1201 MOVE                             R38 R17
     1202 GETTABLEKS                       R39 R16 K36 ["fromAction"]
     1204 LOADK                            R40 K145 ["PluginManagement"]
     1205 LOADK                            R41 K147 ["PublishToRoblox"]
     1206 CALL                             R39 2 1
     1207 LOADK                            R40 K51 ["All"]
     1208 CALL                             R38 2 1
     1209 MOVE                             R39 R17
     1210 GETTABLEKS                       R40 R16 K36 ["fromAction"]
     1212 LOADK                            R41 K142 ["Export"]
     1213 LOADK                            R42 K148 ["ExportSelection"]
     1214 CALL                             R40 2 1
     1215 LOADK                            R41 K51 ["All"]
     1216 CALL                             R39 2 1
     1217 SETLIST                          R34 R35 5 [1]
     1219 SETLIST                          R33 R34 1 [1]
     1221 DUPTABLE                         R32 K150 [{["key"] = "saveAndExport", ["source"]}]
     1222 DUPTABLE                         R34 K61 [{["type"] = "submenu", ["submenuCategories"]}]
     1223 SETTABLEKS                       R33 R34 K60 ["submenuCategories"]
     1225 SETTABLEKS                       R34 R32 K56 ["source"]
     1227 SETLIST                          R28 R29 4 [1]
     1229 CALL                             R27 1 -1
     1230 FASTCALL                         TABLE_INSERT ; [+2]
     1231 GETIMPORT                        R25 K45 [table.insert]
     1233 CALL                             R25 -1 0
     1234 JUMP                             ; [+93]
     1235 MOVE                             R26 R20
     1236 MOVE                             R27 R4
     1237 NEWTABLE                         R28 0 4
     1239 MOVE                             R29 R17
     1240 GETTABLEKS                       R30 R16 K36 ["fromAction"]
     1242 LOADK                            R31 K139 ["LocalizationTools"]
     1243 LOADK                            R32 K140 ["SaveCsv"]
     1244 CALL                             R30 2 1
     1245 LOADK                            R31 K39 ["NonServices"]
     1246 CALL                             R29 2 1
     1247 MOVE                             R30 R17
     1248 GETTABLEKS                       R31 R16 K36 ["fromAction"]
     1250 LOADK                            R32 K139 ["LocalizationTools"]
     1251 LOADK                            R33 K141 ["LoadCsv"]
     1252 CALL                             R31 2 1
     1253 LOADK                            R32 K39 ["NonServices"]
     1254 CALL                             R30 2 1
     1255 MOVE                             R31 R17
     1256 MOVE                             R32 R24
     1257 LOADK                            R33 K39 ["NonServices"]
     1258 CALL                             R31 2 1
     1259 NEWTABLE                         R33 0 1
     1261 NEWTABLE                         R34 0 6
     1263 MOVE                             R35 R17
     1264 GETTABLEKS                       R36 R16 K36 ["fromAction"]
     1266 LOADK                            R37 K142 ["Export"]
     1267 LOADK                            R38 K143 ["PublishSelectionToRoblox"]
     1268 CALL                             R36 2 1
     1269 LOADK                            R37 K39 ["NonServices"]
     1270 CALL                             R35 2 1
     1271 MOVE                             R36 R17
     1272 GETTABLEKS                       R37 R16 K36 ["fromAction"]
     1274 LOADK                            R38 K142 ["Export"]
     1275 LOADK                            R39 K144 ["SaveSelectionToFile"]
     1276 CALL                             R37 2 1
     1277 LOADK                            R38 K51 ["All"]
     1278 CALL                             R36 2 1
     1279 MOVE                             R37 R17
     1280 GETTABLEKS                       R38 R16 K36 ["fromAction"]
     1282 LOADK                            R39 K145 ["PluginManagement"]
     1283 LOADK                            R40 K146 ["SaveAsLocalPlugin"]
     1284 CALL                             R38 2 1
     1285 LOADK                            R39 K51 ["All"]
     1286 CALL                             R37 2 1
     1287 MOVE                             R38 R17
     1288 GETTABLEKS                       R39 R16 K36 ["fromAction"]
     1290 LOADK                            R40 K145 ["PluginManagement"]
     1291 LOADK                            R41 K147 ["PublishToRoblox"]
     1292 CALL                             R39 2 1
     1293 LOADK                            R40 K51 ["All"]
     1294 CALL                             R38 2 1
     1295 MOVE                             R39 R17
     1296 GETTABLEKS                       R40 R16 K36 ["fromAction"]
     1298 LOADK                            R41 K142 ["Export"]
     1299 LOADK                            R42 K148 ["ExportSelection"]
     1300 CALL                             R40 2 1
     1301 LOADK                            R41 K51 ["All"]
     1302 CALL                             R39 2 1
     1303 MOVE                             R40 R17
     1304 GETTABLEKS                       R41 R16 K36 ["fromAction"]
     1306 LOADK                            R42 K142 ["Export"]
     1307 LOADK                            R43 K151 ["ExportAsGltf"]
     1308 CALL                             R41 2 1
     1309 LOADK                            R42 K51 ["All"]
     1310 CALL                             R40 2 1
     1311 SETLIST                          R34 R35 6 [1]
     1313 SETLIST                          R33 R34 1 [1]
     1315 DUPTABLE                         R32 K150 [{["key"] = "saveAndExport", ["source"]}]
     1316 DUPTABLE                         R34 K61 [{["type"] = "submenu", ["submenuCategories"]}]
     1317 SETTABLEKS                       R33 R34 K60 ["submenuCategories"]
     1319 SETTABLEKS                       R34 R32 K56 ["source"]
     1321 SETLIST                          R28 R29 4 [1]
     1323 CALL                             R27 1 -1
     1324 FASTCALL                         TABLE_INSERT ; [+2]
     1325 GETIMPORT                        R25 K45 [table.insert]
     1327 CALL                             R25 -1 0
     1328 NEWTABLE                         R27 0 2
     1330 MOVE                             R28 R17
     1331 GETTABLEKS                       R29 R16 K36 ["fromAction"]
     1333 LOADK                            R30 K152 ["InsertService"]
     1334 LOADK                            R31 K153 ["ShowServices"]
     1335 CALL                             R29 2 1
     1336 LOADK                            R30 K154 ["ServicesAndBlank"]
     1337 CALL                             R28 2 1
     1338 MOVE                             R29 R17
     1339 GETTABLEKS                       R30 R16 K36 ["fromAction"]
     1341 LOADK                            R31 K152 ["InsertService"]
     1342 LOADK                            R32 K155 ["HideService"]
     1343 CALL                             R30 2 1
     1344 LOADK                            R31 K156 ["Services"]
     1345 CALL                             R29 2 1
     1346 SETLIST                          R27 R28 2 [1]
     1348 FASTCALL2                        TABLE_INSERT R20 R27 ; [+4]
     1350 MOVE                             R26 R20
     1351 GETIMPORT                        R25 K45 [table.insert]
     1353 CALL                             R25 2 0
     1354 NEWTABLE                         R27 0 1
     1356 MOVE                             R28 R17
     1357 GETTABLEKS                       R29 R16 K36 ["fromAction"]
     1359 LOADK                            R30 K46 ["Common"]
     1360 LOADK                            R31 K157 ["Help"]
     1361 CALL                             R29 2 1
     1362 LOADK                            R30 K51 ["All"]
     1363 CALL                             R28 2 1
     1364 SETLIST                          R27 R28 1 [1]
     1366 FASTCALL2                        TABLE_INSERT R20 R27 ; [+4]
     1368 MOVE                             R26 R20
     1369 GETIMPORT                        R25 K45 [table.insert]
     1371 CALL                             R25 2 0
     1372 RETURN                           R20 1
