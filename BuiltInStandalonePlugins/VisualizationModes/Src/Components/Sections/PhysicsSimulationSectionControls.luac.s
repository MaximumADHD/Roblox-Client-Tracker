PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["searchText"]
        2 JUMPIFNOTEQKS                    R4 K1 [""] ; [+3]
        4 DUPTABLE                         R4 K6 [{["collisionFidelitySubSearch"] = , ["hasSubMatch"] = False}]
        5 RETURN                           R4 1
        6 GETTABLEKS                       R4 R0 K7 ["includeEntry"]
        8 MOVE                             R5 R1
        9 CALL                             R4 1 1
       10 JUMPIFNOT                        R2 ; [+5]
       11 GETTABLEKS                       R5 R0 K7 ["includeEntry"]
       13 MOVE                             R6 R2
       14 CALL                             R5 1 1
       15 JUMP                             ; [+1]
       16 LOADB                            R5 0
       17 OR                               R6 R4 R5
       18 NEWTABLE                         R7 0 7
       20 LOADK                            R8 K8 ["DrawOriginalParts"]
       21 LOADK                            R9 K9 ["MatchPartTransparency"]
       22 LOADK                            R10 K10 ["OverlayTransparency"]
       23 LOADK                            R11 K11 ["ShowCollidableParts"]
       24 LOADK                            R12 K12 ["ShowQueryableParts"]
       25 LOADK                            R13 K13 ["ShowTouchableParts"]
       26 LOADK                            R14 K14 ["ShowCollisionGroup"]
       27 SETLIST                          R7 R8 7 [1]
       29 DUPTABLE                         R8 K15 [{"DrawOriginalParts", "MatchPartTransparency", "OverlayTransparency", "ShowCollidableParts", "ShowQueryableParts", "ShowTouchableParts", "ShowCollisionGroup"}]
       30 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       31 LOADK                            R12 K8 ["DrawOriginalParts"]
       32 NAMECALL                         R9 R3 K17 ["getText"]
       34 CALL                             R9 3 1
       35 SETTABLEKS                       R9 R8 K8 ["DrawOriginalParts"]
       37 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       38 LOADK                            R12 K9 ["MatchPartTransparency"]
       39 NAMECALL                         R9 R3 K17 ["getText"]
       41 CALL                             R9 3 1
       42 SETTABLEKS                       R9 R8 K9 ["MatchPartTransparency"]
       44 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       45 LOADK                            R12 K10 ["OverlayTransparency"]
       46 NAMECALL                         R9 R3 K17 ["getText"]
       48 CALL                             R9 3 1
       49 SETTABLEKS                       R9 R8 K10 ["OverlayTransparency"]
       51 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       52 LOADK                            R12 K11 ["ShowCollidableParts"]
       53 NAMECALL                         R9 R3 K17 ["getText"]
       55 CALL                             R9 3 1
       56 SETTABLEKS                       R9 R8 K11 ["ShowCollidableParts"]
       58 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       59 LOADK                            R12 K12 ["ShowQueryableParts"]
       60 NAMECALL                         R9 R3 K17 ["getText"]
       62 CALL                             R9 3 1
       63 SETTABLEKS                       R9 R8 K12 ["ShowQueryableParts"]
       65 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       66 LOADK                            R12 K13 ["ShowTouchableParts"]
       67 NAMECALL                         R9 R3 K17 ["getText"]
       69 CALL                             R9 3 1
       70 SETTABLEKS                       R9 R8 K13 ["ShowTouchableParts"]
       72 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       73 LOADK                            R12 K14 ["ShowCollisionGroup"]
       74 NAMECALL                         R9 R3 K17 ["getText"]
       76 CALL                             R9 3 1
       77 SETTABLEKS                       R9 R8 K14 ["ShowCollisionGroup"]
       79 GETUPVAL                         R9 0
       80 CALL                             R9 0 1
       81 JUMPIFNOT                        R9 ; [+15]
       82 LOADN                            R11 2
       83 LOADK                            R12 K18 ["ColorVisualizationMode"]
       84 FASTCALL3                        TABLE_INSERT R7 R11 R12
       86 MOVE                             R10 R7
       87 GETIMPORT                        R9 K21 [table.insert]
       89 CALL                             R9 3 0
       90 LOADK                            R11 K16 ["PhysicsSimulationSection"]
       91 LOADK                            R12 K18 ["ColorVisualizationMode"]
       92 NAMECALL                         R9 R3 K17 ["getText"]
       94 CALL                             R9 3 1
       95 SETTABLEKS                       R9 R8 K18 ["ColorVisualizationMode"]
       97 LOADB                            R9 0
       98 NEWTABLE                         R10 0 0
      100 MOVE                             R11 R7
      101 LOADNIL                          R12
      102 LOADNIL                          R13
      103 FORGPREP                         R11
      104 GETTABLEKS                       R16 R0 K22 ["incrementEntryCount"]
      106 CALL                             R16 0 0
      107 GETTABLEKS                       R16 R0 K7 ["includeEntry"]
      109 GETTABLE                         R17 R8 R15
      110 CALL                             R16 1 2
      111 JUMPIFNOT                        R6 ; [+1]
      112 LOADB                            R16 1
      113 JUMPIFEQKNIL                     R17 ; [+2]
      115 LOADB                            R9 1
      116 JUMPIF                           R16 ; [+3]
      117 GETTABLEKS                       R18 R0 K23 ["incrementFilteredCount"]
      119 CALL                             R18 0 0
      120 DUPTABLE                         R18 K26 [{"visible", "matchIndexes"}]
      121 SETTABLEKS                       R16 R18 K24 ["visible"]
      123 SETTABLEKS                       R17 R18 K25 ["matchIndexes"]
      125 SETTABLE                         R18 R10 R15
      126 FORGLOOP                         R11 2 ; [-23]
      128 DUPTABLE                         R11 K27 [{"collisionFidelitySubSearch", "hasSubMatch"}]
      129 DUPTABLE                         R12 K30 [{"anySubOptionMatched", "subOptionVisibility"}]
      130 SETTABLEKS                       R9 R12 K28 ["anySubOptionMatched"]
      132 SETTABLEKS                       R10 R12 K29 ["subOptionVisibility"]
      134 SETTABLEKS                       R12 R11 K2 ["collisionFidelitySubSearch"]
      136 SETTABLEKS                       R9 R11 K4 ["hasSubMatch"]
      138 RETURN                           R11 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 JUMPIFEQKNIL                     R1 ; [+6]
        2 JUMPIFEQKN                       R1 K0 [2] ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 JUMP                             ; [+14]
        7 GETUPVAL                         R4 0
        8 GETTABLEN                        R3 R4 2
        9 JUMPIFNOTEQ                      R0 R3 ; [+3]
       11 LOADB                            R2 1
       12 JUMP                             ; [+8]
       13 GETUPVAL                         R4 0
       14 GETTABLEN                        R3 R4 1
       15 JUMPIFNOTEQ                      R0 R3 ; [+3]
       17 LOADB                            R2 0
       18 JUMP                             ; [+2]
       19 GETUPVAL                         R3 1
       20 NOT                              R2 R3
       21 GETUPVAL                         R3 2
       22 MOVE                             R4 R2
       23 CALL                             R3 1 0
       24 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["Focus"]
        9 NAMECALL                         R2 R2 K1 ["use"]
       11 CALL                             R2 1 1
       12 NAMECALL                         R2 R2 K3 ["get"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K4 ["useContext"]
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K5 ["Context"]
       21 CALL                             R3 1 1
       22 GETTABLEKS                       R3 R3 K6 ["overlayFocused"]
       24 GETIMPORT                        R4 K8 [settings]
       26 CALL                             R4 0 1
       27 GETTABLEKS                       R4 R4 K9 ["Physics"]
       29 GETUPVAL                         R5 3
       30 MOVE                             R6 R4
       31 LOADK                            R7 K10 ["ShowDecompositionGeometry"]
       32 LOADB                            R8 0
       33 CALL                             R5 3 2
       34 GETUPVAL                         R7 3
       35 MOVE                             R8 R4
       36 LOADK                            R9 K11 ["CollisionGeomDrawOriginalParts"]
       37 LOADB                            R10 0
       38 CALL                             R7 3 2
       39 GETUPVAL                         R9 3
       40 MOVE                             R10 R4
       41 GETUPVAL                         R12 4
       42 CALL                             R12 0 1
       43 JUMPIFNOT                        R12 ; [+2]
       44 LOADK                            R11 K12 ["CollisionGeomColorByMemory"]
       45 JUMP                             ; [+1]
       46 LOADNIL                          R11
       47 LOADB                            R12 0
       48 CALL                             R9 3 2
       49 GETUPVAL                         R11 3
       50 MOVE                             R12 R4
       51 LOADK                            R13 K13 ["CollisionGeomMatchPartTransparency"]
       52 LOADB                            R14 1
       53 CALL                             R11 3 2
       54 GETUPVAL                         R13 3
       55 MOVE                             R14 R4
       56 LOADK                            R15 K14 ["CollisionGeomOverlayTransparency"]
       57 LOADN                            R16 0
       58 CALL                             R13 3 2
       59 GETUPVAL                         R15 3
       60 MOVE                             R16 R4
       61 LOADK                            R17 K15 ["CollisionGeomShowCollidableParts"]
       62 LOADB                            R18 0
       63 CALL                             R15 3 2
       64 GETUPVAL                         R17 3
       65 MOVE                             R18 R4
       66 LOADK                            R19 K16 ["CollisionGeomShowQueryableParts"]
       67 LOADB                            R20 0
       68 CALL                             R17 3 2
       69 GETUPVAL                         R19 3
       70 MOVE                             R20 R4
       71 LOADK                            R21 K17 ["CollisionGeomShowTouchableParts"]
       72 LOADB                            R22 0
       73 CALL                             R19 3 2
       74 GETUPVAL                         R21 3
       75 MOVE                             R22 R4
       76 LOADK                            R23 K18 ["CollisionGeomShowCollisionGroup"]
       77 LOADK                            R24 K19 [""]
       78 CALL                             R21 3 2
       79 GETUPVAL                         R23 5
       80 LOADK                            R24 K20 ["CollisionFidelity_Expanded"]
       81 LOADB                            R25 0
       82 CALL                             R23 2 2
       83 MOVE                             R25 R23
       84 JUMPIF                           R25 ; [+6]
       85 GETTABLEKS                       R26 R0 K21 ["ForceExpand"]
       87 JUMPIFEQKB                       R26 TRUE ; [+2]
       89 LOADB                            R25 0 +1
       90 LOADB                            R25 1
       91 GETTABLEKS                       R27 R0 K21 ["ForceExpand"]
       93 JUMPIFEQKB                       R27 TRUE ; [+2]
       95 LOADB                            R26 0 +1
       96 LOADB                            R26 1
       97 GETUPVAL                         R27 1
       98 GETTABLEKS                       R27 R27 K22 ["useCallback"]
      100 NEWCLOSURE                       R28 P0
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R5
      103 NEWTABLE                         R29 0 1
      105 MOVE                             R30 R5
      106 SETLIST                          R29 R30 1 [1]
      108 CALL                             R27 2 1
      109 GETUPVAL                         R28 1
      110 GETTABLEKS                       R28 R28 K22 ["useCallback"]
      112 NEWCLOSURE                       R29 P1
      113 CAPTURE                          VAL R24
      114 CAPTURE                          VAL R23
      115 NEWTABLE                         R30 0 1
      117 MOVE                             R31 R23
      118 SETLIST                          R30 R31 1 [1]
      120 CALL                             R28 2 1
      121 GETUPVAL                         R29 1
      122 GETTABLEKS                       R29 R29 K22 ["useCallback"]
      124 NEWCLOSURE                       R30 P2
      125 CAPTURE                          VAL R8
      126 CAPTURE                          VAL R7
      127 NEWTABLE                         R31 0 1
      129 MOVE                             R32 R7
      130 SETLIST                          R31 R32 1 [1]
      132 CALL                             R29 2 1
      133 NEWTABLE                         R30 0 2
      135 LOADK                            R33 K23 ["PhysicsSimulationSection"]
      136 LOADK                            R34 K24 ["Default"]
      137 NAMECALL                         R31 R1 K25 ["getText"]
      139 CALL                             R31 3 1
      140 LOADK                            R34 K23 ["PhysicsSimulationSection"]
      141 LOADK                            R35 K26 ["ColorByMemory"]
      142 NAMECALL                         R32 R1 K25 ["getText"]
      144 CALL                             R32 3 -1
      145 SETLIST                          R30 R31 -1 [1]
      147 NEWTABLE                         R31 0 3
      149 MOVE                             R32 R30
      150 MOVE                             R33 R9
      151 MOVE                             R34 R10
      152 SETLIST                          R31 R32 3 [1]
      154 GETUPVAL                         R32 1
      155 GETTABLEKS                       R32 R32 K22 ["useCallback"]
      157 NEWCLOSURE                       R33 P3
      158 CAPTURE                          VAL R30
      159 CAPTURE                          VAL R9
      160 CAPTURE                          VAL R10
      161 MOVE                             R34 R31
      162 CALL                             R32 2 1
      163 GETUPVAL                         R33 1
      164 GETTABLEKS                       R33 R33 K22 ["useCallback"]
      166 NEWCLOSURE                       R34 P4
      167 CAPTURE                          VAL R12
      168 CAPTURE                          VAL R11
      169 NEWTABLE                         R35 0 1
      171 MOVE                             R36 R11
      172 SETLIST                          R35 R36 1 [1]
      174 CALL                             R33 2 1
      175 GETUPVAL                         R34 1
      176 GETTABLEKS                       R34 R34 K22 ["useCallback"]
      178 NEWCLOSURE                       R35 P5
      179 CAPTURE                          VAL R16
      180 CAPTURE                          VAL R15
      181 NEWTABLE                         R36 0 1
      183 MOVE                             R37 R15
      184 SETLIST                          R36 R37 1 [1]
      186 CALL                             R34 2 1
      187 GETUPVAL                         R35 1
      188 GETTABLEKS                       R35 R35 K22 ["useCallback"]
      190 NEWCLOSURE                       R36 P6
      191 CAPTURE                          VAL R18
      192 CAPTURE                          VAL R17
      193 NEWTABLE                         R37 0 1
      195 MOVE                             R38 R17
      196 SETLIST                          R37 R38 1 [1]
      198 CALL                             R35 2 1
      199 GETUPVAL                         R36 1
      200 GETTABLEKS                       R36 R36 K22 ["useCallback"]
      202 NEWCLOSURE                       R37 P7
      203 CAPTURE                          VAL R20
      204 CAPTURE                          VAL R19
      205 NEWTABLE                         R38 0 1
      207 MOVE                             R39 R19
      208 SETLIST                          R38 R39 1 [1]
      210 CALL                             R36 2 1
      211 GETUPVAL                         R37 1
      212 GETTABLEKS                       R37 R37 K27 ["createElement"]
      214 GETUPVAL                         R38 6
      215 NEWTABLE                         R39 2 0
      217 GETUPVAL                         R40 1
      218 GETTABLEKS                       R40 R40 K28 ["Tag"]
      220 LOADK                            R41 K29 ["X-Fill X-Column X-Top X-FitY"]
      221 SETTABLE                         R41 R39 R40
      222 GETTABLEKS                       R40 R0 K30 ["LayoutOrder"]
      224 SETTABLEKS                       R40 R39 K30 ["LayoutOrder"]
      226 DUPTABLE                         R40 K33 [{"CollisionFidelityEntry", "SubControls"}]
      227 GETUPVAL                         R41 1
      228 GETTABLEKS                       R41 R41 K27 ["createElement"]
      230 LOADK                            R42 K34 ["ImageButton"]
      231 NEWTABLE                         R43 4 0
      233 LOADN                            R44 1
      234 SETTABLEKS                       R44 R43 K30 ["LayoutOrder"]
      236 GETUPVAL                         R44 1
      237 GETTABLEKS                       R44 R44 K28 ["Tag"]
      239 LOADK                            R45 K35 ["VisualizationModes-Entry VisualizationModes-Active"]
      240 SETTABLE                         R45 R43 R44
      241 GETUPVAL                         R44 1
      242 GETTABLEKS                       R44 R44 K36 ["Event"]
      244 GETTABLEKS                       R44 R44 K37 ["Activated"]
      246 SETTABLE                         R27 R43 R44
      247 DUPTABLE                         R44 K41 [{"ToolTip", "VisualizationModesEntryBacking", "Contents"}]
      248 GETUPVAL                         R45 1
      249 GETTABLEKS                       R45 R45 K27 ["createElement"]
      251 GETUPVAL                         R46 7
      252 DUPTABLE                         R47 K44 [{"Text", "Enabled"}]
      253 LOADK                            R50 K45 ["StudioModes"]
      254 LOADK                            R51 K46 ["CollisionFidelityToolTip"]
      255 NAMECALL                         R48 R1 K25 ["getText"]
      257 CALL                             R48 3 1
      258 SETTABLEKS                       R48 R47 K42 ["Text"]
      260 NOT                              R48 R3
      261 SETTABLEKS                       R48 R47 K43 ["Enabled"]
      263 CALL                             R45 2 1
      264 SETTABLEKS                       R45 R44 K38 ["ToolTip"]
      266 GETUPVAL                         R45 1
      267 GETTABLEKS                       R45 R45 K27 ["createElement"]
      269 LOADK                            R46 K47 ["Frame"]
      270 NEWTABLE                         R47 1 0
      272 GETUPVAL                         R48 1
      273 GETTABLEKS                       R48 R48 K28 ["Tag"]
      275 JUMPIFNOT                        R3 ; [+2]
      276 LOADK                            R49 K48 ["VisualizationModesEntryBacking-Disabled"]
      277 JUMP                             ; [+1]
      278 LOADK                            R49 K49 ["VisualizationModesEntryBacking-Enabled"]
      279 SETTABLE                         R49 R47 R48
      280 CALL                             R45 2 1
      281 SETTABLEKS                       R45 R44 K39 ["VisualizationModesEntryBacking"]
      283 GETUPVAL                         R45 1
      284 GETTABLEKS                       R45 R45 K27 ["createElement"]
      286 LOADK                            R46 K47 ["Frame"]
      287 DUPTABLE                         R47 K55 [{["Size"], ["AnchorPoint"], ["Position"], ["BackgroundTransparency"] = 1}]
      288 GETIMPORT                        R48 K58 [UDim2.new]
      290 LOADN                            R49 1
      291 LOADN                            R50 0
      292 LOADN                            R51 0
      293 LOADN                            R52 26
      294 CALL                             R48 4 1
      295 SETTABLEKS                       R48 R47 K50 ["Size"]
      297 GETIMPORT                        R48 K60 [Vector2.new]
      299 LOADK                            R49 K61 [0.5]
      300 LOADK                            R50 K61 [0.5]
      301 CALL                             R48 2 1
      302 SETTABLEKS                       R48 R47 K51 ["AnchorPoint"]
      304 GETIMPORT                        R48 K63 [UDim2.fromScale]
      306 LOADK                            R49 K61 [0.5]
      307 LOADK                            R50 K61 [0.5]
      308 CALL                             R48 2 1
      309 SETTABLEKS                       R48 R47 K52 ["Position"]
      311 DUPTABLE                         R48 K67 [{"Layout", "LeftContent", "ExpandButton"}]
      312 GETUPVAL                         R49 1
      313 GETTABLEKS                       R49 R49 K27 ["createElement"]
      315 LOADK                            R50 K68 ["UIListLayout"]
      316 DUPTABLE                         R51 K72 [{"FillDirection", "VerticalAlignment", "SortOrder"}]
      317 GETIMPORT                        R52 K75 [Enum.FillDirection.Horizontal]
      319 SETTABLEKS                       R52 R51 K69 ["FillDirection"]
      321 GETIMPORT                        R52 K77 [Enum.VerticalAlignment.Center]
      323 SETTABLEKS                       R52 R51 K70 ["VerticalAlignment"]
      325 GETIMPORT                        R52 K78 [Enum.SortOrder.LayoutOrder]
      327 SETTABLEKS                       R52 R51 K71 ["SortOrder"]
      329 CALL                             R49 2 1
      330 SETTABLEKS                       R49 R48 K64 ["Layout"]
      332 GETUPVAL                         R49 1
      333 GETTABLEKS                       R49 R49 K27 ["createElement"]
      335 GETUPVAL                         R50 6
      336 NEWTABLE                         R51 4 0
      338 GETUPVAL                         R52 1
      339 GETTABLEKS                       R52 R52 K28 ["Tag"]
      341 LOADK                            R53 K79 ["X-RowS X-Left X-Middle X-PadS"]
      342 SETTABLE                         R53 R51 R52
      343 GETIMPORT                        R52 K58 [UDim2.new]
      345 LOADN                            R53 1
      346 LOADN                            R54 -28
      347 LOADN                            R55 1
      348 LOADN                            R56 0
      349 CALL                             R52 4 1
      350 SETTABLEKS                       R52 R51 K50 ["Size"]
      352 LOADN                            R52 1
      353 SETTABLEKS                       R52 R51 K30 ["LayoutOrder"]
      355 DUPTABLE                         R52 K82 [{"LeftSpacer", "MainEntry"}]
      356 GETUPVAL                         R53 1
      357 GETTABLEKS                       R53 R53 K27 ["createElement"]
      359 LOADK                            R54 K47 ["Frame"]
      360 DUPTABLE                         R55 K83 [{["Size"], ["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1}]
      361 GETIMPORT                        R56 K85 [UDim2.fromOffset]
      363 LOADN                            R57 7
      364 LOADN                            R58 12
      365 CALL                             R56 2 1
      366 SETTABLEKS                       R56 R55 K50 ["Size"]
      368 CALL                             R53 2 1
      369 SETTABLEKS                       R53 R52 K80 ["LeftSpacer"]
      371 GETUPVAL                         R53 1
      372 GETTABLEKS                       R53 R53 K27 ["createElement"]
      374 LOADK                            R54 K47 ["Frame"]
      375 NEWTABLE                         R55 2 0
      377 LOADN                            R56 2
      378 SETTABLEKS                       R56 R55 K30 ["LayoutOrder"]
      380 GETUPVAL                         R56 1
      381 GETTABLEKS                       R56 R56 K28 ["Tag"]
      383 LOADK                            R57 K86 ["VisualizationModes-EntryButton"]
      384 SETTABLE                         R57 R55 R56
      385 DUPTABLE                         R56 K87 [{"Contents"}]
      386 GETUPVAL                         R57 1
      387 GETTABLEKS                       R57 R57 K27 ["createElement"]
      389 GETUPVAL                         R58 6
      390 NEWTABLE                         R59 1 0
      392 GETUPVAL                         R60 1
      393 GETTABLEKS                       R60 R60 K28 ["Tag"]
      395 LOADK                            R61 K88 ["X-RowS X-Left X-Middle"]
      396 SETTABLE                         R61 R59 R60
      397 DUPTABLE                         R60 K91 [{"Checkbox", "VisualizationModeEntryTitle"}]
      398 GETUPVAL                         R61 1
      399 GETTABLEKS                       R61 R61 K27 ["createElement"]
      401 GETUPVAL                         R62 8
      402 DUPTABLE                         R63 K94 [{["Checked"], ["OnClick"], ["LayoutOrder"] = 1}]
      403 SETTABLEKS                       R5 R63 K92 ["Checked"]
      405 SETTABLEKS                       R27 R63 K93 ["OnClick"]
      407 CALL                             R61 2 1
      408 SETTABLEKS                       R61 R60 K89 ["Checkbox"]
      410 GETUPVAL                         R61 1
      411 GETTABLEKS                       R61 R61 K27 ["createElement"]
      413 GETUPVAL                         R62 9
      414 DUPTABLE                         R63 K97 [{["LayoutOrder"] = 2, ["Text"], ["MatchIndexes"]}]
      415 LOADK                            R66 K45 ["StudioModes"]
      416 LOADK                            R67 K98 ["CollisionFidelity"]
      417 NAMECALL                         R64 R1 K25 ["getText"]
      419 CALL                             R64 3 1
      420 SETTABLEKS                       R64 R63 K42 ["Text"]
      422 GETTABLEKS                       R64 R0 K96 ["MatchIndexes"]
      424 SETTABLEKS                       R64 R63 K96 ["MatchIndexes"]
      426 CALL                             R61 2 1
      427 SETTABLEKS                       R61 R60 K90 ["VisualizationModeEntryTitle"]
      429 CALL                             R57 3 1
      430 SETTABLEKS                       R57 R56 K40 ["Contents"]
      432 CALL                             R53 3 1
      433 SETTABLEKS                       R53 R52 K81 ["MainEntry"]
      435 CALL                             R49 3 1
      436 SETTABLEKS                       R49 R48 K65 ["LeftContent"]
      438 GETUPVAL                         R49 1
      439 GETTABLEKS                       R49 R49 K27 ["createElement"]
      441 LOADK                            R50 K34 ["ImageButton"]
      442 NEWTABLE                         R51 4 0
      444 GETIMPORT                        R52 K85 [UDim2.fromOffset]
      446 LOADN                            R53 28
      447 LOADN                            R54 26
      448 CALL                             R52 2 1
      449 SETTABLEKS                       R52 R51 K50 ["Size"]
      451 LOADN                            R52 1
      452 SETTABLEKS                       R52 R51 K53 ["BackgroundTransparency"]
      454 LOADN                            R52 2
      455 SETTABLEKS                       R52 R51 K30 ["LayoutOrder"]
      457 GETUPVAL                         R52 1
      458 GETTABLEKS                       R52 R52 K36 ["Event"]
      460 GETTABLEKS                       R52 R52 K37 ["Activated"]
      462 SETTABLE                         R28 R51 R52
      463 DUPTABLE                         R52 K100 [{"ArrowImage"}]
      464 GETUPVAL                         R53 1
      465 GETTABLEKS                       R53 R53 K27 ["createElement"]
      467 LOADK                            R54 K101 ["ImageLabel"]
      468 NEWTABLE                         R55 1 0
      470 GETUPVAL                         R56 1
      471 GETTABLEKS                       R56 R56 K28 ["Tag"]
      473 GETUPVAL                         R57 10
      474 GETTABLEKS                       R57 R57 K102 ["Styling"]
      476 GETTABLEKS                       R57 R57 K103 ["joinTags"]
      478 LOADK                            R58 K104 ["VisualizationModes-ExpandIcon"]
      479 JUMPIFNOT                        R23 ; [+2]
      480 LOADK                            R59 K105 ["VisualizationModes-ExpandIcon-Expanded"]
      481 JUMP                             ; [+1]
      482 LOADK                            R59 K106 ["VisualizationModes-ExpandIcon-Collapsed"]
      483 CALL                             R57 2 1
      484 SETTABLE                         R57 R55 R56
      485 CALL                             R53 2 1
      486 SETTABLEKS                       R53 R52 K99 ["ArrowImage"]
      488 CALL                             R49 3 1
      489 SETTABLEKS                       R49 R48 K66 ["ExpandButton"]
      491 CALL                             R45 3 1
      492 SETTABLEKS                       R45 R44 K40 ["Contents"]
      494 CALL                             R41 3 1
      495 SETTABLEKS                       R41 R40 K31 ["CollisionFidelityEntry"]
      497 JUMPIFNOT                        R25 ; [+457]
      498 GETUPVAL                         R41 1
      499 GETTABLEKS                       R41 R41 K27 ["createElement"]
      501 GETUPVAL                         R42 6
      502 NEWTABLE                         R43 2 0
      504 GETUPVAL                         R44 1
      505 GETTABLEKS                       R44 R44 K28 ["Tag"]
      507 LOADK                            R45 K29 ["X-Fill X-Column X-Top X-FitY"]
      508 SETTABLE                         R45 R43 R44
      509 LOADN                            R44 2
      510 SETTABLEKS                       R44 R43 K30 ["LayoutOrder"]
      512 DUPTABLE                         R44 K115 [{"DrawOriginalParts", "MatchPartTransparency", "OverlayTransparency", "ShowCollidableParts", "ShowQueryableParts", "ShowTouchableParts", "ShowCollisionGroup", "ColorVisualizationMode"}]
      513 GETUPVAL                         R45 1
      514 GETTABLEKS                       R45 R45 K27 ["createElement"]
      516 GETUPVAL                         R46 11
      517 DUPTABLE                         R47 K119 [{["LayoutOrder"] = 1, ["Text"], ["ToolTipText"], ["Checked"], ["OnToggle"], ["Visible"], ["MatchIndexes"]}]
      518 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      519 LOADK                            R51 K107 ["DrawOriginalParts"]
      520 NAMECALL                         R48 R1 K25 ["getText"]
      522 CALL                             R48 3 1
      523 SETTABLEKS                       R48 R47 K42 ["Text"]
      525 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      526 LOADK                            R51 K120 ["DrawOriginalPartsToolTip"]
      527 NAMECALL                         R48 R1 K25 ["getText"]
      529 CALL                             R48 3 1
      530 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      532 SETTABLEKS                       R7 R47 K92 ["Checked"]
      534 SETTABLEKS                       R29 R47 K117 ["OnToggle"]
      536 JUMPIFNOT                        R26 ; [+10]
      537 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      539 JUMPIFNOT                        R49 ; [+7]
      540 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      542 GETTABLEKS                       R48 R48 K107 ["DrawOriginalParts"]
      544 GETTABLEKS                       R48 R48 K122 ["visible"]
      546 JUMP                             ; [+1]
      547 LOADNIL                          R48
      548 SETTABLEKS                       R48 R47 K118 ["Visible"]
      550 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      552 JUMPIFNOT                        R49 ; [+7]
      553 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      555 GETTABLEKS                       R48 R48 K107 ["DrawOriginalParts"]
      557 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      559 JUMP                             ; [+1]
      560 LOADNIL                          R48
      561 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      563 CALL                             R45 2 1
      564 SETTABLEKS                       R45 R44 K107 ["DrawOriginalParts"]
      566 GETUPVAL                         R45 1
      567 GETTABLEKS                       R45 R45 K27 ["createElement"]
      569 GETUPVAL                         R46 11
      570 DUPTABLE                         R47 K124 [{["LayoutOrder"] = 2, ["Text"], ["ToolTipText"], ["Checked"], ["OnToggle"], ["Visible"], ["MatchIndexes"]}]
      571 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      572 LOADK                            R51 K108 ["MatchPartTransparency"]
      573 NAMECALL                         R48 R1 K25 ["getText"]
      575 CALL                             R48 3 1
      576 SETTABLEKS                       R48 R47 K42 ["Text"]
      578 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      579 LOADK                            R51 K125 ["MatchPartTransparencyToolTip"]
      580 NAMECALL                         R48 R1 K25 ["getText"]
      582 CALL                             R48 3 1
      583 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      585 SETTABLEKS                       R11 R47 K92 ["Checked"]
      587 SETTABLEKS                       R33 R47 K117 ["OnToggle"]
      589 JUMPIFNOT                        R26 ; [+10]
      590 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      592 JUMPIFNOT                        R49 ; [+7]
      593 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      595 GETTABLEKS                       R48 R48 K108 ["MatchPartTransparency"]
      597 GETTABLEKS                       R48 R48 K122 ["visible"]
      599 JUMP                             ; [+1]
      600 LOADNIL                          R48
      601 SETTABLEKS                       R48 R47 K118 ["Visible"]
      603 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      605 JUMPIFNOT                        R49 ; [+7]
      606 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      608 GETTABLEKS                       R48 R48 K108 ["MatchPartTransparency"]
      610 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      612 JUMP                             ; [+1]
      613 LOADNIL                          R48
      614 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      616 CALL                             R45 2 1
      617 SETTABLEKS                       R45 R44 K108 ["MatchPartTransparency"]
      619 JUMPIF                           R11 ; [+52]
      620 GETUPVAL                         R45 1
      621 GETTABLEKS                       R45 R45 K27 ["createElement"]
      623 GETUPVAL                         R46 12
      624 DUPTABLE                         R47 K134 [{["LayoutOrder"] = 3, ["Text"], ["ToolTipText"], ["Min"] = 0, ["Max"] = 1, ["SnapIncrement"] = 0.01, ["Value"], ["OnValueChanged"], ["Visible"], ["MatchIndexes"]}]
      625 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      626 LOADK                            R51 K109 ["OverlayTransparency"]
      627 NAMECALL                         R48 R1 K25 ["getText"]
      629 CALL                             R48 3 1
      630 SETTABLEKS                       R48 R47 K42 ["Text"]
      632 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      633 LOADK                            R51 K135 ["OverlayTransparencyToolTip"]
      634 NAMECALL                         R48 R1 K25 ["getText"]
      636 CALL                             R48 3 1
      637 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      639 SETTABLEKS                       R13 R47 K132 ["Value"]
      641 SETTABLEKS                       R14 R47 K133 ["OnValueChanged"]
      643 JUMPIFNOT                        R26 ; [+10]
      644 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      646 JUMPIFNOT                        R49 ; [+7]
      647 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      649 GETTABLEKS                       R48 R48 K109 ["OverlayTransparency"]
      651 GETTABLEKS                       R48 R48 K122 ["visible"]
      653 JUMP                             ; [+1]
      654 LOADNIL                          R48
      655 SETTABLEKS                       R48 R47 K118 ["Visible"]
      657 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      659 JUMPIFNOT                        R49 ; [+7]
      660 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      662 GETTABLEKS                       R48 R48 K109 ["OverlayTransparency"]
      664 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      666 JUMP                             ; [+1]
      667 LOADNIL                          R48
      668 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      670 CALL                             R45 2 1
      671 JUMP                             ; [+1]
      672 LOADNIL                          R45
      673 SETTABLEKS                       R45 R44 K109 ["OverlayTransparency"]
      675 GETUPVAL                         R45 1
      676 GETTABLEKS                       R45 R45 K27 ["createElement"]
      678 GETUPVAL                         R46 11
      679 DUPTABLE                         R47 K137 [{["LayoutOrder"] = 4, ["Text"], ["ToolTipText"], ["Checked"], ["OnToggle"], ["Visible"], ["MatchIndexes"]}]
      680 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      681 LOADK                            R51 K110 ["ShowCollidableParts"]
      682 NAMECALL                         R48 R1 K25 ["getText"]
      684 CALL                             R48 3 1
      685 SETTABLEKS                       R48 R47 K42 ["Text"]
      687 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      688 LOADK                            R51 K138 ["ShowCollidablePartsToolTip"]
      689 NAMECALL                         R48 R1 K25 ["getText"]
      691 CALL                             R48 3 1
      692 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      694 SETTABLEKS                       R15 R47 K92 ["Checked"]
      696 SETTABLEKS                       R34 R47 K117 ["OnToggle"]
      698 JUMPIFNOT                        R26 ; [+10]
      699 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      701 JUMPIFNOT                        R49 ; [+7]
      702 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      704 GETTABLEKS                       R48 R48 K110 ["ShowCollidableParts"]
      706 GETTABLEKS                       R48 R48 K122 ["visible"]
      708 JUMP                             ; [+1]
      709 LOADNIL                          R48
      710 SETTABLEKS                       R48 R47 K118 ["Visible"]
      712 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      714 JUMPIFNOT                        R49 ; [+7]
      715 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      717 GETTABLEKS                       R48 R48 K110 ["ShowCollidableParts"]
      719 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      721 JUMP                             ; [+1]
      722 LOADNIL                          R48
      723 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      725 CALL                             R45 2 1
      726 SETTABLEKS                       R45 R44 K110 ["ShowCollidableParts"]
      728 GETUPVAL                         R45 1
      729 GETTABLEKS                       R45 R45 K27 ["createElement"]
      731 GETUPVAL                         R46 11
      732 DUPTABLE                         R47 K140 [{["LayoutOrder"] = 5, ["Text"], ["ToolTipText"], ["Checked"], ["OnToggle"], ["Visible"], ["MatchIndexes"]}]
      733 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      734 LOADK                            R51 K111 ["ShowQueryableParts"]
      735 NAMECALL                         R48 R1 K25 ["getText"]
      737 CALL                             R48 3 1
      738 SETTABLEKS                       R48 R47 K42 ["Text"]
      740 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      741 LOADK                            R51 K141 ["ShowQueryablePartsToolTip"]
      742 NAMECALL                         R48 R1 K25 ["getText"]
      744 CALL                             R48 3 1
      745 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      747 SETTABLEKS                       R17 R47 K92 ["Checked"]
      749 SETTABLEKS                       R35 R47 K117 ["OnToggle"]
      751 JUMPIFNOT                        R26 ; [+10]
      752 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      754 JUMPIFNOT                        R49 ; [+7]
      755 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      757 GETTABLEKS                       R48 R48 K111 ["ShowQueryableParts"]
      759 GETTABLEKS                       R48 R48 K122 ["visible"]
      761 JUMP                             ; [+1]
      762 LOADNIL                          R48
      763 SETTABLEKS                       R48 R47 K118 ["Visible"]
      765 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      767 JUMPIFNOT                        R49 ; [+7]
      768 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      770 GETTABLEKS                       R48 R48 K111 ["ShowQueryableParts"]
      772 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      774 JUMP                             ; [+1]
      775 LOADNIL                          R48
      776 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      778 CALL                             R45 2 1
      779 SETTABLEKS                       R45 R44 K111 ["ShowQueryableParts"]
      781 GETUPVAL                         R45 1
      782 GETTABLEKS                       R45 R45 K27 ["createElement"]
      784 GETUPVAL                         R46 11
      785 DUPTABLE                         R47 K143 [{["LayoutOrder"] = 6, ["Text"], ["ToolTipText"], ["Checked"], ["OnToggle"], ["Visible"], ["MatchIndexes"]}]
      786 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      787 LOADK                            R51 K112 ["ShowTouchableParts"]
      788 NAMECALL                         R48 R1 K25 ["getText"]
      790 CALL                             R48 3 1
      791 SETTABLEKS                       R48 R47 K42 ["Text"]
      793 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      794 LOADK                            R51 K144 ["ShowTouchablePartsToolTip"]
      795 NAMECALL                         R48 R1 K25 ["getText"]
      797 CALL                             R48 3 1
      798 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      800 SETTABLEKS                       R19 R47 K92 ["Checked"]
      802 SETTABLEKS                       R36 R47 K117 ["OnToggle"]
      804 JUMPIFNOT                        R26 ; [+10]
      805 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      807 JUMPIFNOT                        R49 ; [+7]
      808 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      810 GETTABLEKS                       R48 R48 K112 ["ShowTouchableParts"]
      812 GETTABLEKS                       R48 R48 K122 ["visible"]
      814 JUMP                             ; [+1]
      815 LOADNIL                          R48
      816 SETTABLEKS                       R48 R47 K118 ["Visible"]
      818 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      820 JUMPIFNOT                        R49 ; [+7]
      821 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      823 GETTABLEKS                       R48 R48 K112 ["ShowTouchableParts"]
      825 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      827 JUMP                             ; [+1]
      828 LOADNIL                          R48
      829 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      831 CALL                             R45 2 1
      832 SETTABLEKS                       R45 R44 K112 ["ShowTouchableParts"]
      834 GETUPVAL                         R45 1
      835 GETTABLEKS                       R45 R45 K27 ["createElement"]
      837 GETUPVAL                         R46 13
      838 DUPTABLE                         R47 K149 [{["LayoutOrder"] = 7, ["Text"], ["ToolTipText"], ["InputText"], ["PlaceholderText"] = "", ["OnTextChanged"], ["Visible"], ["MatchIndexes"]}]
      839 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      840 LOADK                            R51 K113 ["ShowCollisionGroup"]
      841 NAMECALL                         R48 R1 K25 ["getText"]
      843 CALL                             R48 3 1
      844 SETTABLEKS                       R48 R47 K42 ["Text"]
      846 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      847 LOADK                            R51 K150 ["ShowCollisionGroupToolTip"]
      848 NAMECALL                         R48 R1 K25 ["getText"]
      850 CALL                             R48 3 1
      851 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      853 SETTABLEKS                       R21 R47 K146 ["InputText"]
      855 SETTABLEKS                       R22 R47 K148 ["OnTextChanged"]
      857 JUMPIFNOT                        R26 ; [+10]
      858 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      860 JUMPIFNOT                        R49 ; [+7]
      861 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      863 GETTABLEKS                       R48 R48 K113 ["ShowCollisionGroup"]
      865 GETTABLEKS                       R48 R48 K122 ["visible"]
      867 JUMP                             ; [+1]
      868 LOADNIL                          R48
      869 SETTABLEKS                       R48 R47 K118 ["Visible"]
      871 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      873 JUMPIFNOT                        R49 ; [+7]
      874 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      876 GETTABLEKS                       R48 R48 K113 ["ShowCollisionGroup"]
      878 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      880 JUMP                             ; [+1]
      881 LOADNIL                          R48
      882 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      884 CALL                             R45 2 1
      885 SETTABLEKS                       R45 R44 K113 ["ShowCollisionGroup"]
      887 GETUPVAL                         R46 4
      888 CALL                             R46 0 1
      889 JUMPIFNOT                        R46 ; [+60]
      890 GETUPVAL                         R45 1
      891 GETTABLEKS                       R45 R45 K27 ["createElement"]
      893 GETUPVAL                         R46 14
      894 DUPTABLE                         R47 K157 [{["LayoutOrder"] = 8, ["Name"] = "ColorVisualizationModeDropdown", ["Text"], ["ToolTipText"], ["Items"], ["SelectedIndex"], ["OnItemActivated"], ["Focus"], ["Visible"], ["MatchIndexes"]}]
      895 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      896 LOADK                            R51 K114 ["ColorVisualizationMode"]
      897 NAMECALL                         R48 R1 K25 ["getText"]
      899 CALL                             R48 3 1
      900 SETTABLEKS                       R48 R47 K42 ["Text"]
      902 LOADK                            R50 K23 ["PhysicsSimulationSection"]
      903 LOADK                            R51 K158 ["ColorByMemoryToolTip"]
      904 NAMECALL                         R48 R1 K25 ["getText"]
      906 CALL                             R48 3 1
      907 SETTABLEKS                       R48 R47 K116 ["ToolTipText"]
      909 SETTABLEKS                       R30 R47 K154 ["Items"]
      911 JUMPIFNOT                        R9 ; [+2]
      912 LOADN                            R48 2
      913 JUMP                             ; [+1]
      914 LOADN                            R48 1
      915 SETTABLEKS                       R48 R47 K155 ["SelectedIndex"]
      917 SETTABLEKS                       R32 R47 K156 ["OnItemActivated"]
      919 SETTABLEKS                       R2 R47 K2 ["Focus"]
      921 JUMPIFNOT                        R26 ; [+10]
      922 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      924 JUMPIFNOT                        R49 ; [+7]
      925 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      927 GETTABLEKS                       R48 R48 K114 ["ColorVisualizationMode"]
      929 GETTABLEKS                       R48 R48 K122 ["visible"]
      931 JUMP                             ; [+1]
      932 LOADNIL                          R48
      933 SETTABLEKS                       R48 R47 K118 ["Visible"]
      935 GETTABLEKS                       R49 R0 K121 ["SubOptionVisibility"]
      937 JUMPIFNOT                        R49 ; [+7]
      938 GETTABLEKS                       R48 R0 K121 ["SubOptionVisibility"]
      940 GETTABLEKS                       R48 R48 K114 ["ColorVisualizationMode"]
      942 GETTABLEKS                       R48 R48 K123 ["matchIndexes"]
      944 JUMP                             ; [+1]
      945 LOADNIL                          R48
      946 SETTABLEKS                       R48 R47 K96 ["MatchIndexes"]
      948 CALL                             R45 2 1
      949 JUMP                             ; [+1]
      950 LOADNIL                          R45
      951 SETTABLEKS                       R45 R44 K114 ["ColorVisualizationMode"]
      953 CALL                             R41 3 1
      954 JUMP                             ; [+1]
      955 LOADNIL                          R41
      956 SETTABLEKS                       R41 R40 K32 ["SubControls"]
      958 CALL                             R37 3 -1
      959 RETURN                           R37 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["VisualizationModes"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["SubEntries"]
       15 GETTABLEKS                       R2 R2 K9 ["CheckboxSubEntry"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K6 ["Src"]
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K8 ["SubEntries"]
       26 GETTABLEKS                       R3 R3 K10 ["DropdownSubEntry"]
       28 CALL                             R2 1 1
       29 GETIMPORT                        R3 K5 [require]
       31 GETTABLEKS                       R4 R0 K11 ["Packages"]
       33 GETTABLEKS                       R4 R4 K12 ["Framework"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K5 [require]
       38 GETTABLEKS                       R5 R0 K6 ["Src"]
       40 GETTABLEKS                       R5 R5 K7 ["Components"]
       42 GETTABLEKS                       R5 R5 K13 ["HighlightTextLabel"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K5 [require]
       47 GETTABLEKS                       R6 R0 K6 ["Src"]
       49 GETTABLEKS                       R6 R6 K14 ["Contexts"]
       51 GETTABLEKS                       R6 R6 K15 ["OverlayMenuFocusedContext"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K11 ["Packages"]
       58 GETTABLEKS                       R7 R7 K16 ["React"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K6 ["Src"]
       65 GETTABLEKS                       R8 R8 K7 ["Components"]
       67 GETTABLEKS                       R8 R8 K8 ["SubEntries"]
       69 GETTABLEKS                       R8 R8 K17 ["SliderSubEntry"]
       71 CALL                             R7 1 1
       72 GETIMPORT                        R8 K5 [require]
       74 GETTABLEKS                       R9 R0 K6 ["Src"]
       76 GETTABLEKS                       R9 R9 K7 ["Components"]
       78 GETTABLEKS                       R9 R9 K8 ["SubEntries"]
       80 GETTABLEKS                       R9 R9 K18 ["TextInputSubEntry"]
       82 CALL                             R8 1 1
       83 GETIMPORT                        R9 K5 [require]
       85 GETTABLEKS                       R10 R0 K6 ["Src"]
       87 GETTABLEKS                       R10 R10 K19 ["Types"]
       89 CALL                             R9 1 1
       90 GETIMPORT                        R10 K5 [require]
       92 GETTABLEKS                       R11 R0 K6 ["Src"]
       94 GETTABLEKS                       R11 R11 K20 ["Flags"]
       96 GETTABLEKS                       R11 R11 K21 ["getFFlagStudioVisualizationModesMemoryHeatmapEnabled"]
       98 CALL                             R10 1 1
       99 GETIMPORT                        R11 K5 [require]
      101 GETTABLEKS                       R12 R0 K6 ["Src"]
      103 GETTABLEKS                       R12 R12 K22 ["Hooks"]
      105 GETTABLEKS                       R12 R12 K23 ["useFuzzySearch"]
      107 CALL                             R11 1 1
      108 GETIMPORT                        R12 K5 [require]
      110 GETTABLEKS                       R13 R0 K6 ["Src"]
      112 GETTABLEKS                       R13 R13 K22 ["Hooks"]
      114 GETTABLEKS                       R13 R13 K24 ["useInstanceSetting"]
      116 CALL                             R12 1 1
      117 GETIMPORT                        R13 K5 [require]
      119 GETTABLEKS                       R14 R0 K6 ["Src"]
      121 GETTABLEKS                       R14 R14 K22 ["Hooks"]
      123 GETTABLEKS                       R14 R14 K25 ["usePluginSetting"]
      125 CALL                             R13 1 1
      126 GETTABLEKS                       R14 R3 K26 ["UI"]
      128 GETTABLEKS                       R15 R3 K27 ["ContextServices"]
      130 GETTABLEKS                       R16 R14 K28 ["Checkbox"]
      132 GETTABLEKS                       R17 R14 K29 ["Pane"]
      134 GETTABLEKS                       R18 R14 K30 ["Tooltip"]
      136 DUPCLOSURE                       R19 K31 [PROTO_0]
      137 CAPTURE                          VAL R10
      138 DUPCLOSURE                       R20 K32 [PROTO_9]
      139 CAPTURE                          VAL R15
      140 CAPTURE                          VAL R6
      141 CAPTURE                          VAL R5
      142 CAPTURE                          VAL R12
      143 CAPTURE                          VAL R10
      144 CAPTURE                          VAL R13
      145 CAPTURE                          VAL R17
      146 CAPTURE                          VAL R18
      147 CAPTURE                          VAL R16
      148 CAPTURE                          VAL R4
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R1
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R8
      153 CAPTURE                          VAL R2
      154 DUPTABLE                         R21 K35 [{"Component", "computeCollisionFidelityFuzzySearch"}]
      155 SETTABLEKS                       R20 R21 K33 ["Component"]
      157 SETTABLEKS                       R19 R21 K34 ["computeCollisionFidelityFuzzySearch"]
      159 RETURN                           R21 1
