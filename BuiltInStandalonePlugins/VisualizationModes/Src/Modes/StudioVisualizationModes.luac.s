PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 JUMPIFNOT                        R1 ; [+6]
        5 GETTABLEKS                       R4 R0 K0 ["SettingsInstance"]
        7 JUMPIFNOT                        R4 ; [+3]
        8 GETTABLEKS                       R3 R0 K0 ["SettingsInstance"]
       10 JUMP                             ; [+3]
       11 GETIMPORT                        R3 K2 [settings]
       13 CALL                             R3 0 1
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K3 ["Localization"]
       17 NAMECALL                         R4 R4 K4 ["use"]
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R6 R3 K5 ["Studio"]
       23 LOADK                            R7 K6 ["Show Animation Skeleton"]
       24 LOADB                            R8 0
       25 CALL                             R5 3 1
       26 MOVE                             R6 R2
       27 JUMPIFNOT                        R6 ; [+5]
       28 GETUPVAL                         R6 4
       29 LOADK                            R7 K7 ["AudioViewportVisualizations"]
       30 LOADK                            R8 K8 ["Toggle"]
       31 LOADB                            R9 0
       32 CALL                             R6 3 1
       33 GETUPVAL                         R7 5
       34 CALL                             R7 0 1
       35 JUMPIFNOT                        R7 ; [+5]
       36 GETUPVAL                         R7 4
       37 LOADK                            R8 K9 ["DeviceEmulation"]
       38 LOADK                            R9 K8 ["Toggle"]
       39 LOADB                            R10 0
       40 CALL                             R7 3 1
       41 GETUPVAL                         R8 6
       42 GETTABLEKS                       R8 R8 K10 ["createNextOrder"]
       44 CALL                             R8 0 1
       45 GETUPVAL                         R9 7
       46 GETTABLEKS                       R9 R9 K11 ["createElement"]
       48 GETUPVAL                         R10 7
       49 GETTABLEKS                       R10 R10 K12 ["Fragment"]
       51 NEWTABLE                         R11 0 0
       53 DUPTABLE                         R12 K23 [{"DeviceSimulation", "GUI", "Lighting", "Animation", "Audio", "Pathfinding", "PhysicsConstraints", "PhysicsLabels", "PhysicsSimulation", "View"}]
       54 GETUPVAL                         R14 5
       55 CALL                             R14 0 1
       56 JUMPIFNOT                        R14 ; [+87]
       57 GETUPVAL                         R13 7
       58 GETTABLEKS                       R13 R13 K11 ["createElement"]
       60 LOADK                            R14 K24 ["VisualizationModeCategory"]
       61 DUPTABLE                         R15 K26 [{"Title"}]
       62 LOADK                            R18 K27 ["VisualizationModeCategories"]
       63 LOADK                            R19 K13 ["DeviceSimulation"]
       64 NAMECALL                         R16 R4 K28 ["getText"]
       66 CALL                             R16 3 1
       67 SETTABLEKS                       R16 R15 K25 ["Title"]
       69 DUPTABLE                         R16 K31 [{"EnableSimulation", "ShowSimulationBar"}]
       70 GETUPVAL                         R17 7
       71 GETTABLEKS                       R17 R17 K11 ["createElement"]
       73 GETUPVAL                         R18 8
       74 DUPTABLE                         R19 K37 [{["Title"], ["ToolTip"], ["SortOrder"], ["FeatureId"] = "DeviceEmulation", ["ActionId"] = "Toggle", ["Actions"]}]
       75 LOADK                            R22 K38 ["StudioModes"]
       76 LOADK                            R23 K29 ["EnableSimulation"]
       77 NAMECALL                         R20 R4 K28 ["getText"]
       79 CALL                             R20 3 1
       80 SETTABLEKS                       R20 R19 K25 ["Title"]
       82 GETUPVAL                         R21 9
       83 CALL                             R21 0 1
       84 JUMPIFNOT                        R21 ; [+6]
       85 LOADK                            R22 K38 ["StudioModes"]
       86 LOADK                            R23 K39 ["DeviceSimulationTooltip"]
       87 NAMECALL                         R20 R4 K28 ["getText"]
       89 CALL                             R20 3 1
       90 JUMP                             ; [+5]
       91 LOADK                            R22 K38 ["StudioModes"]
       92 LOADK                            R23 K40 ["DeviceEmulationToolTip"]
       93 NAMECALL                         R20 R4 K28 ["getText"]
       95 CALL                             R20 3 1
       96 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
       98 MOVE                             R20 R8
       99 CALL                             R20 0 1
      100 SETTABLEKS                       R20 R19 K33 ["SortOrder"]
      102 GETTABLEKS                       R20 R0 K36 ["Actions"]
      104 SETTABLEKS                       R20 R19 K36 ["Actions"]
      106 CALL                             R17 2 1
      107 SETTABLEKS                       R17 R16 K29 ["EnableSimulation"]
      109 JUMPIFNOT                        R7 ; [+29]
      110 GETUPVAL                         R17 7
      111 GETTABLEKS                       R17 R17 K11 ["createElement"]
      113 GETUPVAL                         R18 8
      114 DUPTABLE                         R19 K42 [{["Title"], ["ToolTip"], ["SortOrder"], ["FeatureId"] = "DeviceEmulation", ["ActionId"] = "ShowToolbar", ["Actions"]}]
      115 LOADK                            R22 K38 ["StudioModes"]
      116 LOADK                            R23 K30 ["ShowSimulationBar"]
      117 NAMECALL                         R20 R4 K28 ["getText"]
      119 CALL                             R20 3 1
      120 SETTABLEKS                       R20 R19 K25 ["Title"]
      122 LOADK                            R22 K38 ["StudioModes"]
      123 LOADK                            R23 K43 ["ShowSimulationBarTooltip"]
      124 NAMECALL                         R20 R4 K28 ["getText"]
      126 CALL                             R20 3 1
      127 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      129 MOVE                             R20 R8
      130 CALL                             R20 0 1
      131 SETTABLEKS                       R20 R19 K33 ["SortOrder"]
      133 GETTABLEKS                       R20 R0 K36 ["Actions"]
      135 SETTABLEKS                       R20 R19 K36 ["Actions"]
      137 CALL                             R17 2 1
      138 JUMP                             ; [+1]
      139 LOADNIL                          R17
      140 SETTABLEKS                       R17 R16 K30 ["ShowSimulationBar"]
      142 CALL                             R13 3 1
      143 JUMP                             ; [+1]
      144 LOADNIL                          R13
      145 SETTABLEKS                       R13 R12 K13 ["DeviceSimulation"]
      147 GETUPVAL                         R13 7
      148 GETTABLEKS                       R13 R13 K11 ["createElement"]
      150 LOADK                            R14 K24 ["VisualizationModeCategory"]
      151 DUPTABLE                         R15 K26 [{"Title"}]
      152 LOADK                            R18 K27 ["VisualizationModeCategories"]
      153 LOADK                            R19 K14 ["GUI"]
      154 NAMECALL                         R16 R4 K28 ["getText"]
      156 CALL                             R16 3 1
      157 SETTABLEKS                       R16 R15 K25 ["Title"]
      159 DUPTABLE                         R16 K46 [{"DeviceEmulation", "GUIOverlay", "AutoPlayAnimatedImages"}]
      160 GETUPVAL                         R18 5
      161 CALL                             R18 0 1
      162 JUMPIFNOT                        R18 ; [+2]
      163 LOADNIL                          R17
      164 JUMP                             ; [+42]
      165 GETUPVAL                         R17 7
      166 GETTABLEKS                       R17 R17 K11 ["createElement"]
      168 GETUPVAL                         R18 8
      169 DUPTABLE                         R19 K47 [{["Title"], ["ToolTip"], ["FeatureId"] = "DeviceEmulation", ["ActionId"] = "Toggle", ["Actions"]}]
      170 GETUPVAL                         R21 9
      171 CALL                             R21 0 1
      172 JUMPIFNOT                        R21 ; [+6]
      173 LOADK                            R22 K38 ["StudioModes"]
      174 LOADK                            R23 K13 ["DeviceSimulation"]
      175 NAMECALL                         R20 R4 K28 ["getText"]
      177 CALL                             R20 3 1
      178 JUMP                             ; [+5]
      179 LOADK                            R22 K38 ["StudioModes"]
      180 LOADK                            R23 K9 ["DeviceEmulation"]
      181 NAMECALL                         R20 R4 K28 ["getText"]
      183 CALL                             R20 3 1
      184 SETTABLEKS                       R20 R19 K25 ["Title"]
      186 GETUPVAL                         R21 9
      187 CALL                             R21 0 1
      188 JUMPIFNOT                        R21 ; [+6]
      189 LOADK                            R22 K38 ["StudioModes"]
      190 LOADK                            R23 K39 ["DeviceSimulationTooltip"]
      191 NAMECALL                         R20 R4 K28 ["getText"]
      193 CALL                             R20 3 1
      194 JUMP                             ; [+5]
      195 LOADK                            R22 K38 ["StudioModes"]
      196 LOADK                            R23 K40 ["DeviceEmulationToolTip"]
      197 NAMECALL                         R20 R4 K28 ["getText"]
      199 CALL                             R20 3 1
      200 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      202 GETTABLEKS                       R20 R0 K36 ["Actions"]
      204 SETTABLEKS                       R20 R19 K36 ["Actions"]
      206 CALL                             R17 2 1
      207 SETTABLEKS                       R17 R16 K9 ["DeviceEmulation"]
      209 GETUPVAL                         R17 7
      210 GETTABLEKS                       R17 R17 K11 ["createElement"]
      212 GETUPVAL                         R18 10
      213 DUPTABLE                         R19 K51 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "ShowDevelopmentGui"}]
      214 LOADK                            R22 K38 ["StudioModes"]
      215 LOADK                            R23 K44 ["GUIOverlay"]
      216 NAMECALL                         R20 R4 K28 ["getText"]
      218 CALL                             R20 3 1
      219 SETTABLEKS                       R20 R19 K25 ["Title"]
      221 LOADK                            R22 K38 ["StudioModes"]
      222 LOADK                            R23 K52 ["GUIOverlayToolTip"]
      223 NAMECALL                         R20 R4 K28 ["getText"]
      225 CALL                             R20 3 1
      226 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      228 GETIMPORT                        R20 K54 [game]
      230 LOADK                            R22 K55 ["StarterGui"]
      231 NAMECALL                         R20 R20 K56 ["GetService"]
      233 CALL                             R20 2 1
      234 SETTABLEKS                       R20 R19 K48 ["Setting"]
      236 CALL                             R17 2 1
      237 SETTABLEKS                       R17 R16 K44 ["GUIOverlay"]
      239 GETUPVAL                         R17 11
      240 CALL                             R17 0 1
      241 JUMPIFNOT                        R17 ; [+24]
      242 GETUPVAL                         R17 7
      243 GETTABLEKS                       R17 R17 K11 ["createElement"]
      245 GETUPVAL                         R18 10
      246 DUPTABLE                         R19 K57 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AutoPlayAnimatedImages"}]
      247 LOADK                            R22 K38 ["StudioModes"]
      248 LOADK                            R23 K45 ["AutoPlayAnimatedImages"]
      249 NAMECALL                         R20 R4 K28 ["getText"]
      251 CALL                             R20 3 1
      252 SETTABLEKS                       R20 R19 K25 ["Title"]
      254 LOADK                            R22 K38 ["StudioModes"]
      255 LOADK                            R23 K58 ["AutoPlayAnimatedImagesToolTip"]
      256 NAMECALL                         R20 R4 K28 ["getText"]
      258 CALL                             R20 3 1
      259 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      261 GETTABLEKS                       R20 R3 K5 ["Studio"]
      263 SETTABLEKS                       R20 R19 K48 ["Setting"]
      265 CALL                             R17 2 1
      266 SETTABLEKS                       R17 R16 K45 ["AutoPlayAnimatedImages"]
      268 CALL                             R13 3 1
      269 SETTABLEKS                       R13 R12 K14 ["GUI"]
      271 GETUPVAL                         R13 7
      272 GETTABLEKS                       R13 R13 K11 ["createElement"]
      274 LOADK                            R14 K24 ["VisualizationModeCategory"]
      275 DUPTABLE                         R15 K26 [{"Title"}]
      276 LOADK                            R18 K27 ["VisualizationModeCategories"]
      277 LOADK                            R19 K15 ["Lighting"]
      278 NAMECALL                         R16 R4 K28 ["getText"]
      280 CALL                             R16 3 1
      281 SETTABLEKS                       R16 R15 K25 ["Title"]
      283 DUPTABLE                         R16 K61 [{"Lights", "AmbientOcclusion"}]
      284 GETUPVAL                         R17 7
      285 GETTABLEKS                       R17 R17 K11 ["createElement"]
      287 GETUPVAL                         R18 10
      288 DUPTABLE                         R19 K63 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "Show Light Guides"}]
      289 LOADK                            R22 K38 ["StudioModes"]
      290 LOADK                            R23 K59 ["Lights"]
      291 NAMECALL                         R20 R4 K28 ["getText"]
      293 CALL                             R20 3 1
      294 SETTABLEKS                       R20 R19 K25 ["Title"]
      296 LOADK                            R22 K38 ["StudioModes"]
      297 LOADK                            R23 K64 ["LightsToolTip"]
      298 NAMECALL                         R20 R4 K28 ["getText"]
      300 CALL                             R20 3 1
      301 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      303 GETTABLEKS                       R20 R3 K5 ["Studio"]
      305 SETTABLEKS                       R20 R19 K48 ["Setting"]
      307 CALL                             R17 2 1
      308 SETTABLEKS                       R17 R16 K59 ["Lights"]
      310 GETUPVAL                         R17 12
      311 CALL                             R17 0 1
      312 JUMPIFNOT                        R17 ; [+24]
      313 GETUPVAL                         R17 7
      314 GETTABLEKS                       R17 R17 K11 ["createElement"]
      316 GETUPVAL                         R18 8
      317 DUPTABLE                         R19 K66 [{["Title"], ["ToolTip"], ["FeatureId"] = "AmbientOcclusionVisualization", ["ActionId"] = "Toggle", ["Actions"]}]
      318 LOADK                            R22 K38 ["StudioModes"]
      319 LOADK                            R23 K60 ["AmbientOcclusion"]
      320 NAMECALL                         R20 R4 K28 ["getText"]
      322 CALL                             R20 3 1
      323 SETTABLEKS                       R20 R19 K25 ["Title"]
      325 LOADK                            R22 K38 ["StudioModes"]
      326 LOADK                            R23 K67 ["AmbientOcclusionToolTip"]
      327 NAMECALL                         R20 R4 K28 ["getText"]
      329 CALL                             R20 3 1
      330 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      332 GETTABLEKS                       R20 R0 K36 ["Actions"]
      334 SETTABLEKS                       R20 R19 K36 ["Actions"]
      336 CALL                             R17 2 1
      337 SETTABLEKS                       R17 R16 K60 ["AmbientOcclusion"]
      339 CALL                             R13 3 1
      340 SETTABLEKS                       R13 R12 K15 ["Lighting"]
      342 GETUPVAL                         R13 7
      343 GETTABLEKS                       R13 R13 K11 ["createElement"]
      345 LOADK                            R14 K24 ["VisualizationModeCategory"]
      346 DUPTABLE                         R15 K26 [{"Title"}]
      347 LOADK                            R18 K27 ["VisualizationModeCategories"]
      348 LOADK                            R19 K16 ["Animation"]
      349 NAMECALL                         R16 R4 K28 ["getText"]
      351 CALL                             R16 3 1
      352 SETTABLEKS                       R16 R15 K25 ["Title"]
      354 DUPTABLE                         R16 K73 [{"ShowAnimationSkeleton", "ShowAnimationSkeletonAxes", "ShowAnimationSkeletonAttachments", "ShowAnimationSkeletonText", "ShowAnimationSkeletonRotations"}]
      355 GETUPVAL                         R17 7
      356 GETTABLEKS                       R17 R17 K11 ["createElement"]
      358 GETUPVAL                         R18 10
      359 DUPTABLE                         R19 K75 [{["Title"], ["ToolTip"], ["SortOrder"] = 1, ["Setting"], ["Property"] = "Show Animation Skeleton"}]
      360 LOADK                            R22 K38 ["StudioModes"]
      361 LOADK                            R23 K68 ["ShowAnimationSkeleton"]
      362 NAMECALL                         R20 R4 K28 ["getText"]
      364 CALL                             R20 3 1
      365 SETTABLEKS                       R20 R19 K25 ["Title"]
      367 LOADK                            R22 K38 ["StudioModes"]
      368 LOADK                            R23 K76 ["ShowAnimationSkeletonToolTip"]
      369 NAMECALL                         R20 R4 K28 ["getText"]
      371 CALL                             R20 3 1
      372 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      374 GETTABLEKS                       R20 R3 K5 ["Studio"]
      376 SETTABLEKS                       R20 R19 K48 ["Setting"]
      378 CALL                             R17 2 1
      379 SETTABLEKS                       R17 R16 K68 ["ShowAnimationSkeleton"]
      381 MOVE                             R17 R5
      382 JUMPIFNOT                        R17 ; [+24]
      383 GETUPVAL                         R17 7
      384 GETTABLEKS                       R17 R17 K11 ["createElement"]
      386 GETUPVAL                         R18 10
      387 DUPTABLE                         R19 K79 [{["Title"], ["ToolTip"], ["SortOrder"] = 2, ["Setting"], ["Property"] = "Show Animation Skeleton Axes"}]
      388 LOADK                            R22 K38 ["StudioModes"]
      389 LOADK                            R23 K69 ["ShowAnimationSkeletonAxes"]
      390 NAMECALL                         R20 R4 K28 ["getText"]
      392 CALL                             R20 3 1
      393 SETTABLEKS                       R20 R19 K25 ["Title"]
      395 LOADK                            R22 K38 ["StudioModes"]
      396 LOADK                            R23 K80 ["ShowAnimationSkeletonAxesToolTip"]
      397 NAMECALL                         R20 R4 K28 ["getText"]
      399 CALL                             R20 3 1
      400 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      402 GETTABLEKS                       R20 R3 K5 ["Studio"]
      404 SETTABLEKS                       R20 R19 K48 ["Setting"]
      406 CALL                             R17 2 1
      407 SETTABLEKS                       R17 R16 K69 ["ShowAnimationSkeletonAxes"]
      409 MOVE                             R17 R5
      410 JUMPIFNOT                        R17 ; [+24]
      411 GETUPVAL                         R17 7
      412 GETTABLEKS                       R17 R17 K11 ["createElement"]
      414 GETUPVAL                         R18 10
      415 DUPTABLE                         R19 K83 [{["Title"], ["ToolTip"], ["SortOrder"] = 3, ["Setting"], ["Property"] = "Show Animation Skeleton Attachments"}]
      416 LOADK                            R22 K38 ["StudioModes"]
      417 LOADK                            R23 K70 ["ShowAnimationSkeletonAttachments"]
      418 NAMECALL                         R20 R4 K28 ["getText"]
      420 CALL                             R20 3 1
      421 SETTABLEKS                       R20 R19 K25 ["Title"]
      423 LOADK                            R22 K38 ["StudioModes"]
      424 LOADK                            R23 K84 ["ShowAnimationSkeletonAttachmentsToolTip"]
      425 NAMECALL                         R20 R4 K28 ["getText"]
      427 CALL                             R20 3 1
      428 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      430 GETTABLEKS                       R20 R3 K5 ["Studio"]
      432 SETTABLEKS                       R20 R19 K48 ["Setting"]
      434 CALL                             R17 2 1
      435 SETTABLEKS                       R17 R16 K70 ["ShowAnimationSkeletonAttachments"]
      437 MOVE                             R17 R5
      438 JUMPIFNOT                        R17 ; [+24]
      439 GETUPVAL                         R17 7
      440 GETTABLEKS                       R17 R17 K11 ["createElement"]
      442 GETUPVAL                         R18 10
      443 DUPTABLE                         R19 K87 [{["Title"], ["ToolTip"], ["SortOrder"] = 4, ["Setting"], ["Property"] = "Show Animation Skeleton Text"}]
      444 LOADK                            R22 K38 ["StudioModes"]
      445 LOADK                            R23 K71 ["ShowAnimationSkeletonText"]
      446 NAMECALL                         R20 R4 K28 ["getText"]
      448 CALL                             R20 3 1
      449 SETTABLEKS                       R20 R19 K25 ["Title"]
      451 LOADK                            R22 K38 ["StudioModes"]
      452 LOADK                            R23 K88 ["ShowAnimationSkeletonTextToolTip"]
      453 NAMECALL                         R20 R4 K28 ["getText"]
      455 CALL                             R20 3 1
      456 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      458 GETTABLEKS                       R20 R3 K5 ["Studio"]
      460 SETTABLEKS                       R20 R19 K48 ["Setting"]
      462 CALL                             R17 2 1
      463 SETTABLEKS                       R17 R16 K71 ["ShowAnimationSkeletonText"]
      465 MOVE                             R17 R5
      466 JUMPIFNOT                        R17 ; [+24]
      467 GETUPVAL                         R17 7
      468 GETTABLEKS                       R17 R17 K11 ["createElement"]
      470 GETUPVAL                         R18 10
      471 DUPTABLE                         R19 K91 [{["Title"], ["ToolTip"], ["SortOrder"] = 5, ["Setting"], ["Property"] = "Show Animation Skeleton Rotations"}]
      472 LOADK                            R22 K38 ["StudioModes"]
      473 LOADK                            R23 K72 ["ShowAnimationSkeletonRotations"]
      474 NAMECALL                         R20 R4 K28 ["getText"]
      476 CALL                             R20 3 1
      477 SETTABLEKS                       R20 R19 K25 ["Title"]
      479 LOADK                            R22 K38 ["StudioModes"]
      480 LOADK                            R23 K92 ["ShowAnimationSkeletonRotationsToolTip"]
      481 NAMECALL                         R20 R4 K28 ["getText"]
      483 CALL                             R20 3 1
      484 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      486 GETTABLEKS                       R20 R3 K5 ["Studio"]
      488 SETTABLEKS                       R20 R19 K48 ["Setting"]
      490 CALL                             R17 2 1
      491 SETTABLEKS                       R17 R16 K72 ["ShowAnimationSkeletonRotations"]
      493 CALL                             R13 3 1
      494 SETTABLEKS                       R13 R12 K16 ["Animation"]
      496 MOVE                             R13 R2
      497 JUMPIFNOT                        R13 ; [+68]
      498 GETUPVAL                         R13 7
      499 GETTABLEKS                       R13 R13 K11 ["createElement"]
      501 LOADK                            R14 K24 ["VisualizationModeCategory"]
      502 DUPTABLE                         R15 K26 [{"Title"}]
      503 LOADK                            R18 K27 ["VisualizationModeCategories"]
      504 LOADK                            R19 K17 ["Audio"]
      505 NAMECALL                         R16 R4 K28 ["getText"]
      507 CALL                             R16 3 1
      508 SETTABLEKS                       R16 R15 K25 ["Title"]
      510 DUPTABLE                         R16 K95 [{"ShowSources", "ShowInactiveSources"}]
      511 GETUPVAL                         R17 7
      512 GETTABLEKS                       R17 R17 K11 ["createElement"]
      514 GETUPVAL                         R18 8
      515 DUPTABLE                         R19 K96 [{["Title"], ["ToolTip"], ["SortOrder"] = 1, ["FeatureId"] = "AudioViewportVisualizations", ["ActionId"] = "Toggle", ["Actions"]}]
      516 LOADK                            R22 K38 ["StudioModes"]
      517 LOADK                            R23 K97 ["ShowAudioSources"]
      518 NAMECALL                         R20 R4 K28 ["getText"]
      520 CALL                             R20 3 1
      521 SETTABLEKS                       R20 R19 K25 ["Title"]
      523 LOADK                            R22 K38 ["StudioModes"]
      524 LOADK                            R23 K98 ["ShowAudioSourcesToolTip"]
      525 NAMECALL                         R20 R4 K28 ["getText"]
      527 CALL                             R20 3 1
      528 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      530 GETTABLEKS                       R20 R0 K36 ["Actions"]
      532 SETTABLEKS                       R20 R19 K36 ["Actions"]
      534 CALL                             R17 2 1
      535 SETTABLEKS                       R17 R16 K93 ["ShowSources"]
      537 MOVE                             R17 R6
      538 JUMPIFNOT                        R17 ; [+24]
      539 GETUPVAL                         R17 7
      540 GETTABLEKS                       R17 R17 K11 ["createElement"]
      542 GETUPVAL                         R18 8
      543 DUPTABLE                         R19 K100 [{["Title"], ["ToolTip"], ["SortOrder"] = 2, ["FeatureId"] = "AudioViewportVisualizations", ["ActionId"] = "ToggleShowInactiveSources", ["Actions"]}]
      544 LOADK                            R22 K38 ["StudioModes"]
      545 LOADK                            R23 K101 ["ShowAudioInactiveSources"]
      546 NAMECALL                         R20 R4 K28 ["getText"]
      548 CALL                             R20 3 1
      549 SETTABLEKS                       R20 R19 K25 ["Title"]
      551 LOADK                            R22 K38 ["StudioModes"]
      552 LOADK                            R23 K102 ["ShowAudioInactiveSourcesToolTip"]
      553 NAMECALL                         R20 R4 K28 ["getText"]
      555 CALL                             R20 3 1
      556 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      558 GETTABLEKS                       R20 R0 K36 ["Actions"]
      560 SETTABLEKS                       R20 R19 K36 ["Actions"]
      562 CALL                             R17 2 1
      563 SETTABLEKS                       R17 R16 K94 ["ShowInactiveSources"]
      565 CALL                             R13 3 1
      566 SETTABLEKS                       R13 R12 K17 ["Audio"]
      568 GETUPVAL                         R13 7
      569 GETTABLEKS                       R13 R13 K11 ["createElement"]
      571 LOADK                            R14 K24 ["VisualizationModeCategory"]
      572 DUPTABLE                         R15 K26 [{"Title"}]
      573 LOADK                            R18 K27 ["VisualizationModeCategories"]
      574 LOADK                            R19 K18 ["Pathfinding"]
      575 NAMECALL                         R16 R4 K28 ["getText"]
      577 CALL                             R16 3 1
      578 SETTABLEKS                       R16 R15 K25 ["Title"]
      580 DUPTABLE                         R16 K106 [{"PathfindingMesh", "PathfindingModifiers", "PathfindingLinks"}]
      581 GETUPVAL                         R17 7
      582 GETTABLEKS                       R17 R17 K11 ["createElement"]
      584 GETUPVAL                         R18 10
      585 DUPTABLE                         R19 K108 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "Show Navigation Mesh"}]
      586 LOADK                            R22 K38 ["StudioModes"]
      587 LOADK                            R23 K103 ["PathfindingMesh"]
      588 NAMECALL                         R20 R4 K28 ["getText"]
      590 CALL                             R20 3 1
      591 SETTABLEKS                       R20 R19 K25 ["Title"]
      593 LOADK                            R22 K38 ["StudioModes"]
      594 LOADK                            R23 K109 ["PathfindingMeshToolTip"]
      595 NAMECALL                         R20 R4 K28 ["getText"]
      597 CALL                             R20 3 1
      598 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      600 GETTABLEKS                       R20 R3 K5 ["Studio"]
      602 SETTABLEKS                       R20 R19 K48 ["Setting"]
      604 CALL                             R17 2 1
      605 SETTABLEKS                       R17 R16 K103 ["PathfindingMesh"]
      607 GETUPVAL                         R17 7
      608 GETTABLEKS                       R17 R17 K11 ["createElement"]
      610 GETUPVAL                         R18 10
      611 DUPTABLE                         R19 K111 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "Show Navigation Labels"}]
      612 LOADK                            R22 K38 ["StudioModes"]
      613 LOADK                            R23 K104 ["PathfindingModifiers"]
      614 NAMECALL                         R20 R4 K28 ["getText"]
      616 CALL                             R20 3 1
      617 SETTABLEKS                       R20 R19 K25 ["Title"]
      619 LOADK                            R22 K38 ["StudioModes"]
      620 LOADK                            R23 K112 ["PathfindingModifiersToolTip"]
      621 NAMECALL                         R20 R4 K28 ["getText"]
      623 CALL                             R20 3 1
      624 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      626 GETTABLEKS                       R20 R3 K5 ["Studio"]
      628 SETTABLEKS                       R20 R19 K48 ["Setting"]
      630 CALL                             R17 2 1
      631 SETTABLEKS                       R17 R16 K104 ["PathfindingModifiers"]
      633 GETUPVAL                         R17 7
      634 GETTABLEKS                       R17 R17 K11 ["createElement"]
      636 GETUPVAL                         R18 10
      637 DUPTABLE                         R19 K114 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "Show Pathfinding Links"}]
      638 LOADK                            R22 K38 ["StudioModes"]
      639 LOADK                            R23 K105 ["PathfindingLinks"]
      640 NAMECALL                         R20 R4 K28 ["getText"]
      642 CALL                             R20 3 1
      643 SETTABLEKS                       R20 R19 K25 ["Title"]
      645 LOADK                            R22 K38 ["StudioModes"]
      646 LOADK                            R23 K115 ["PathfindingLinksToolTip"]
      647 NAMECALL                         R20 R4 K28 ["getText"]
      649 CALL                             R20 3 1
      650 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      652 GETTABLEKS                       R20 R3 K5 ["Studio"]
      654 SETTABLEKS                       R20 R19 K48 ["Setting"]
      656 CALL                             R17 2 1
      657 SETTABLEKS                       R17 R16 K105 ["PathfindingLinks"]
      659 CALL                             R13 3 1
      660 SETTABLEKS                       R13 R12 K18 ["Pathfinding"]
      662 GETUPVAL                         R13 7
      663 GETTABLEKS                       R13 R13 K11 ["createElement"]
      665 LOADK                            R14 K24 ["VisualizationModeCategory"]
      666 DUPTABLE                         R15 K26 [{"Title"}]
      667 LOADK                            R18 K27 ["VisualizationModeCategories"]
      668 LOADK                            R19 K19 ["PhysicsConstraints"]
      669 NAMECALL                         R16 R4 K28 ["getText"]
      671 CALL                             R16 3 1
      672 SETTABLEKS                       R16 R15 K25 ["Title"]
      674 DUPTABLE                         R16 K118 [{"Constraints", "Welds"}]
      675 GETUPVAL                         R17 7
      676 GETTABLEKS                       R17 R17 K11 ["createElement"]
      678 GETUPVAL                         R18 8
      679 DUPTABLE                         R19 K120 [{["Title"], ["ToolTip"], ["FeatureId"] = "Constraints", ["ActionId"] = "ShowDetails", ["Actions"]}]
      680 LOADK                            R22 K38 ["StudioModes"]
      681 LOADK                            R23 K116 ["Constraints"]
      682 NAMECALL                         R20 R4 K28 ["getText"]
      684 CALL                             R20 3 1
      685 SETTABLEKS                       R20 R19 K25 ["Title"]
      687 LOADK                            R22 K38 ["StudioModes"]
      688 LOADK                            R23 K121 ["ConstraintsToolTip"]
      689 NAMECALL                         R20 R4 K28 ["getText"]
      691 CALL                             R20 3 1
      692 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      694 GETTABLEKS                       R20 R0 K36 ["Actions"]
      696 SETTABLEKS                       R20 R19 K36 ["Actions"]
      698 CALL                             R17 2 1
      699 SETTABLEKS                       R17 R16 K116 ["Constraints"]
      701 GETUPVAL                         R17 7
      702 GETTABLEKS                       R17 R17 K11 ["createElement"]
      704 GETUPVAL                         R18 8
      705 DUPTABLE                         R19 K123 [{["Title"], ["ToolTip"], ["FeatureId"] = "Constraints", ["ActionId"] = "ShowWelds", ["Actions"]}]
      706 LOADK                            R22 K38 ["StudioModes"]
      707 LOADK                            R23 K117 ["Welds"]
      708 NAMECALL                         R20 R4 K28 ["getText"]
      710 CALL                             R20 3 1
      711 SETTABLEKS                       R20 R19 K25 ["Title"]
      713 LOADK                            R22 K38 ["StudioModes"]
      714 LOADK                            R23 K124 ["WeldsToolTip"]
      715 NAMECALL                         R20 R4 K28 ["getText"]
      717 CALL                             R20 3 1
      718 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      720 GETTABLEKS                       R20 R0 K36 ["Actions"]
      722 SETTABLEKS                       R20 R19 K36 ["Actions"]
      724 CALL                             R17 2 1
      725 SETTABLEKS                       R17 R16 K117 ["Welds"]
      727 CALL                             R13 3 1
      728 SETTABLEKS                       R13 R12 K19 ["PhysicsConstraints"]
      730 GETUPVAL                         R13 7
      731 GETTABLEKS                       R13 R13 K11 ["createElement"]
      733 LOADK                            R14 K24 ["VisualizationModeCategory"]
      734 DUPTABLE                         R15 K26 [{"Title"}]
      735 LOADK                            R18 K27 ["VisualizationModeCategories"]
      736 LOADK                            R19 K20 ["PhysicsLabels"]
      737 NAMECALL                         R16 R4 K28 ["getText"]
      739 CALL                             R16 3 1
      740 SETTABLEKS                       R16 R15 K25 ["Title"]
      742 DUPTABLE                         R16 K130 [{"AnchoredParts", "AwakeParts", "Assemblies", "Mechanisms", "NetworkOwner"}]
      743 GETUPVAL                         R17 7
      744 GETTABLEKS                       R17 R17 K11 ["createElement"]
      746 GETUPVAL                         R18 10
      747 DUPTABLE                         R19 K132 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreAnchorsShown"}]
      748 LOADK                            R22 K38 ["StudioModes"]
      749 LOADK                            R23 K125 ["AnchoredParts"]
      750 NAMECALL                         R20 R4 K28 ["getText"]
      752 CALL                             R20 3 1
      753 SETTABLEKS                       R20 R19 K25 ["Title"]
      755 LOADK                            R22 K38 ["StudioModes"]
      756 LOADK                            R23 K133 ["AnchoredPartsToolTip"]
      757 NAMECALL                         R20 R4 K28 ["getText"]
      759 CALL                             R20 3 1
      760 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      762 GETTABLEKS                       R20 R3 K134 ["Physics"]
      764 SETTABLEKS                       R20 R19 K48 ["Setting"]
      766 CALL                             R17 2 1
      767 SETTABLEKS                       R17 R16 K125 ["AnchoredParts"]
      769 GETUPVAL                         R17 7
      770 GETTABLEKS                       R17 R17 K11 ["createElement"]
      772 GETUPVAL                         R18 10
      773 DUPTABLE                         R19 K136 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreAwakePartsHighlighted"}]
      774 LOADK                            R22 K38 ["StudioModes"]
      775 LOADK                            R23 K126 ["AwakeParts"]
      776 NAMECALL                         R20 R4 K28 ["getText"]
      778 CALL                             R20 3 1
      779 SETTABLEKS                       R20 R19 K25 ["Title"]
      781 LOADK                            R22 K38 ["StudioModes"]
      782 LOADK                            R23 K137 ["AwakePartsToolTip"]
      783 NAMECALL                         R20 R4 K28 ["getText"]
      785 CALL                             R20 3 1
      786 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      788 GETTABLEKS                       R20 R3 K134 ["Physics"]
      790 SETTABLEKS                       R20 R19 K48 ["Setting"]
      792 CALL                             R17 2 1
      793 SETTABLEKS                       R17 R16 K126 ["AwakeParts"]
      795 GETUPVAL                         R17 7
      796 GETTABLEKS                       R17 R17 K11 ["createElement"]
      798 GETUPVAL                         R18 10
      799 DUPTABLE                         R19 K139 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreAssembliesShown"}]
      800 LOADK                            R22 K38 ["StudioModes"]
      801 LOADK                            R23 K140 ["ShowAssemblies"]
      802 NAMECALL                         R20 R4 K28 ["getText"]
      804 CALL                             R20 3 1
      805 SETTABLEKS                       R20 R19 K25 ["Title"]
      807 LOADK                            R22 K38 ["StudioModes"]
      808 LOADK                            R23 K141 ["ShowAssembliesToolTip"]
      809 NAMECALL                         R20 R4 K28 ["getText"]
      811 CALL                             R20 3 1
      812 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      814 GETTABLEKS                       R20 R3 K134 ["Physics"]
      816 SETTABLEKS                       R20 R19 K48 ["Setting"]
      818 CALL                             R17 2 1
      819 SETTABLEKS                       R17 R16 K127 ["Assemblies"]
      821 GETUPVAL                         R17 7
      822 GETTABLEKS                       R17 R17 K11 ["createElement"]
      824 GETUPVAL                         R18 10
      825 DUPTABLE                         R19 K143 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreMechanismsShown"}]
      826 LOADK                            R22 K38 ["StudioModes"]
      827 LOADK                            R23 K128 ["Mechanisms"]
      828 NAMECALL                         R20 R4 K28 ["getText"]
      830 CALL                             R20 3 1
      831 SETTABLEKS                       R20 R19 K25 ["Title"]
      833 LOADK                            R22 K38 ["StudioModes"]
      834 LOADK                            R23 K144 ["MechanismsToolTip"]
      835 NAMECALL                         R20 R4 K28 ["getText"]
      837 CALL                             R20 3 1
      838 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      840 GETTABLEKS                       R20 R3 K134 ["Physics"]
      842 SETTABLEKS                       R20 R19 K48 ["Setting"]
      844 CALL                             R17 2 1
      845 SETTABLEKS                       R17 R16 K128 ["Mechanisms"]
      847 GETUPVAL                         R17 7
      848 GETTABLEKS                       R17 R17 K11 ["createElement"]
      850 GETUPVAL                         R18 10
      851 DUPTABLE                         R19 K146 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreOwnersShown"}]
      852 LOADK                            R22 K38 ["StudioModes"]
      853 LOADK                            R23 K129 ["NetworkOwner"]
      854 NAMECALL                         R20 R4 K28 ["getText"]
      856 CALL                             R20 3 1
      857 SETTABLEKS                       R20 R19 K25 ["Title"]
      859 LOADK                            R22 K38 ["StudioModes"]
      860 LOADK                            R23 K147 ["NetworkOwnerToolTip"]
      861 NAMECALL                         R20 R4 K28 ["getText"]
      863 CALL                             R20 3 1
      864 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      866 GETTABLEKS                       R20 R3 K134 ["Physics"]
      868 SETTABLEKS                       R20 R19 K48 ["Setting"]
      870 CALL                             R17 2 1
      871 SETTABLEKS                       R17 R16 K129 ["NetworkOwner"]
      873 CALL                             R13 3 1
      874 SETTABLEKS                       R13 R12 K20 ["PhysicsLabels"]
      876 GETUPVAL                         R13 7
      877 GETTABLEKS                       R13 R13 K11 ["createElement"]
      879 LOADK                            R14 K24 ["VisualizationModeCategory"]
      880 DUPTABLE                         R15 K26 [{"Title"}]
      881 LOADK                            R18 K27 ["VisualizationModeCategories"]
      882 LOADK                            R19 K21 ["PhysicsSimulation"]
      883 NAMECALL                         R16 R4 K28 ["getText"]
      885 CALL                             R16 3 1
      886 SETTABLEKS                       R16 R15 K25 ["Title"]
      888 DUPTABLE                         R16 K152 [{"CollisionFidelity", "ContactPoints", "Shapecasts", "WindDirection"}]
      889 GETUPVAL                         R18 13
      890 CALL                             R18 0 1
      891 JUMPIF                           R18 ; [+25]
      892 GETUPVAL                         R17 7
      893 GETTABLEKS                       R17 R17 K11 ["createElement"]
      895 GETUPVAL                         R18 10
      896 DUPTABLE                         R19 K154 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "ShowDecompositionGeometry"}]
      897 LOADK                            R22 K38 ["StudioModes"]
      898 LOADK                            R23 K148 ["CollisionFidelity"]
      899 NAMECALL                         R20 R4 K28 ["getText"]
      901 CALL                             R20 3 1
      902 SETTABLEKS                       R20 R19 K25 ["Title"]
      904 LOADK                            R22 K38 ["StudioModes"]
      905 LOADK                            R23 K155 ["CollisionFidelityToolTip"]
      906 NAMECALL                         R20 R4 K28 ["getText"]
      908 CALL                             R20 3 1
      909 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      911 GETTABLEKS                       R20 R3 K134 ["Physics"]
      913 SETTABLEKS                       R20 R19 K48 ["Setting"]
      915 CALL                             R17 2 1
      916 JUMP                             ; [+1]
      917 LOADNIL                          R17
      918 SETTABLEKS                       R17 R16 K148 ["CollisionFidelity"]
      920 GETUPVAL                         R17 7
      921 GETTABLEKS                       R17 R17 K11 ["createElement"]
      923 GETUPVAL                         R18 10
      924 DUPTABLE                         R19 K157 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "AreContactPointsShown"}]
      925 LOADK                            R22 K38 ["StudioModes"]
      926 LOADK                            R23 K149 ["ContactPoints"]
      927 NAMECALL                         R20 R4 K28 ["getText"]
      929 CALL                             R20 3 1
      930 SETTABLEKS                       R20 R19 K25 ["Title"]
      932 LOADK                            R22 K38 ["StudioModes"]
      933 LOADK                            R23 K158 ["ContactPointsToolTip"]
      934 NAMECALL                         R20 R4 K28 ["getText"]
      936 CALL                             R20 3 1
      937 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      939 GETTABLEKS                       R20 R3 K134 ["Physics"]
      941 SETTABLEKS                       R20 R19 K48 ["Setting"]
      943 CALL                             R17 2 1
      944 SETTABLEKS                       R17 R16 K149 ["ContactPoints"]
      946 GETUPVAL                         R17 14
      947 CALL                             R17 0 1
      948 JUMPIFNOT                        R17 ; [+24]
      949 GETUPVAL                         R17 7
      950 GETTABLEKS                       R17 R17 K11 ["createElement"]
      952 GETUPVAL                         R18 10
      953 DUPTABLE                         R19 K160 [{["Title"], ["ToolTip"], ["Setting"], ["Property"] = "DrawShapecast"}]
      954 LOADK                            R22 K38 ["StudioModes"]
      955 LOADK                            R23 K150 ["Shapecasts"]
      956 NAMECALL                         R20 R4 K28 ["getText"]
      958 CALL                             R20 3 1
      959 SETTABLEKS                       R20 R19 K25 ["Title"]
      961 LOADK                            R22 K38 ["StudioModes"]
      962 LOADK                            R23 K161 ["ShapecastsToolTip"]
      963 NAMECALL                         R20 R4 K28 ["getText"]
      965 CALL                             R20 3 1
      966 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      968 GETTABLEKS                       R20 R3 K134 ["Physics"]
      970 SETTABLEKS                       R20 R19 K48 ["Setting"]
      972 CALL                             R17 2 1
      973 SETTABLEKS                       R17 R16 K150 ["Shapecasts"]
      975 GETUPVAL                         R17 7
      976 GETTABLEKS                       R17 R17 K11 ["createElement"]
      978 GETUPVAL                         R18 8
      979 DUPTABLE                         R19 K163 [{["Title"], ["ToolTip"], ["FeatureId"] = "WindControl", ["ActionId"] = "Toggle", ["Actions"]}]
      980 LOADK                            R22 K38 ["StudioModes"]
      981 LOADK                            R23 K151 ["WindDirection"]
      982 NAMECALL                         R20 R4 K28 ["getText"]
      984 CALL                             R20 3 1
      985 SETTABLEKS                       R20 R19 K25 ["Title"]
      987 LOADK                            R22 K38 ["StudioModes"]
      988 LOADK                            R23 K164 ["WindDirectionToolTip"]
      989 NAMECALL                         R20 R4 K28 ["getText"]
      991 CALL                             R20 3 1
      992 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
      994 GETTABLEKS                       R20 R0 K36 ["Actions"]
      996 SETTABLEKS                       R20 R19 K36 ["Actions"]
      998 CALL                             R17 2 1
      999 SETTABLEKS                       R17 R16 K151 ["WindDirection"]
     1001 CALL                             R13 3 1
     1002 SETTABLEKS                       R13 R12 K21 ["PhysicsSimulation"]
     1004 GETUPVAL                         R13 7
     1005 GETTABLEKS                       R13 R13 K11 ["createElement"]
     1007 LOADK                            R14 K24 ["VisualizationModeCategory"]
     1008 DUPTABLE                         R15 K26 [{"Title"}]
     1009 LOADK                            R18 K27 ["VisualizationModeCategories"]
     1010 LOADK                            R19 K22 ["View"]
     1011 NAMECALL                         R16 R4 K28 ["getText"]
     1013 CALL                             R16 3 1
     1014 SETTABLEKS                       R16 R15 K25 ["Title"]
     1016 DUPTABLE                         R16 K169 [{"ViewSelector", "Grid", "GridMaterial", "CollaboratorHighlights"}]
     1017 GETUPVAL                         R17 7
     1018 GETTABLEKS                       R17 R17 K11 ["createElement"]
     1020 GETUPVAL                         R18 8
     1021 DUPTABLE                         R19 K170 [{["Title"], ["ToolTip"], ["FeatureId"] = "ViewSelector", ["ActionId"] = "Toggle", ["Actions"]}]
     1022 LOADK                            R22 K38 ["StudioModes"]
     1023 LOADK                            R23 K165 ["ViewSelector"]
     1024 NAMECALL                         R20 R4 K28 ["getText"]
     1026 CALL                             R20 3 1
     1027 SETTABLEKS                       R20 R19 K25 ["Title"]
     1029 LOADK                            R22 K38 ["StudioModes"]
     1030 LOADK                            R23 K171 ["ViewSelectorToolTip"]
     1031 NAMECALL                         R20 R4 K28 ["getText"]
     1033 CALL                             R20 3 1
     1034 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
     1036 GETTABLEKS                       R20 R0 K36 ["Actions"]
     1038 SETTABLEKS                       R20 R19 K36 ["Actions"]
     1040 CALL                             R17 2 1
     1041 SETTABLEKS                       R17 R16 K165 ["ViewSelector"]
     1043 GETUPVAL                         R17 7
     1044 GETTABLEKS                       R17 R17 K11 ["createElement"]
     1046 GETUPVAL                         R18 8
     1047 DUPTABLE                         R19 K173 [{["Title"], ["ToolTip"], ["FeatureId"] = "3DGrid", ["ActionId"] = "Toggle", ["Actions"]}]
     1048 LOADK                            R22 K38 ["StudioModes"]
     1049 LOADK                            R23 K166 ["Grid"]
     1050 NAMECALL                         R20 R4 K28 ["getText"]
     1052 CALL                             R20 3 1
     1053 SETTABLEKS                       R20 R19 K25 ["Title"]
     1055 LOADK                            R22 K38 ["StudioModes"]
     1056 LOADK                            R23 K174 ["GridToolTip"]
     1057 NAMECALL                         R20 R4 K28 ["getText"]
     1059 CALL                             R20 3 1
     1060 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
     1062 GETTABLEKS                       R20 R0 K36 ["Actions"]
     1064 SETTABLEKS                       R20 R19 K36 ["Actions"]
     1066 CALL                             R17 2 1
     1067 SETTABLEKS                       R17 R16 K166 ["Grid"]
     1069 GETUPVAL                         R17 7
     1070 GETTABLEKS                       R17 R17 K11 ["createElement"]
     1072 GETUPVAL                         R18 8
     1073 DUPTABLE                         R19 K175 [{["Title"], ["ToolTip"], ["FeatureId"] = "GridMaterial", ["ActionId"] = "Toggle", ["Actions"]}]
     1074 LOADK                            R22 K38 ["StudioModes"]
     1075 LOADK                            R23 K167 ["GridMaterial"]
     1076 NAMECALL                         R20 R4 K28 ["getText"]
     1078 CALL                             R20 3 1
     1079 SETTABLEKS                       R20 R19 K25 ["Title"]
     1081 LOADK                            R22 K38 ["StudioModes"]
     1082 LOADK                            R23 K176 ["GridMaterialToolTip"]
     1083 NAMECALL                         R20 R4 K28 ["getText"]
     1085 CALL                             R20 3 1
     1086 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
     1088 GETTABLEKS                       R20 R0 K36 ["Actions"]
     1090 SETTABLEKS                       R20 R19 K36 ["Actions"]
     1092 CALL                             R17 2 1
     1093 SETTABLEKS                       R17 R16 K167 ["GridMaterial"]
     1095 GETUPVAL                         R17 7
     1096 GETTABLEKS                       R17 R17 K11 ["createElement"]
     1098 GETUPVAL                         R18 15
     1099 DUPTABLE                         R19 K178 [{"Title", "ToolTip", "UseState"}]
     1100 LOADK                            R22 K38 ["StudioModes"]
     1101 LOADK                            R23 K168 ["CollaboratorHighlights"]
     1102 NAMECALL                         R20 R4 K28 ["getText"]
     1104 CALL                             R20 3 1
     1105 SETTABLEKS                       R20 R19 K25 ["Title"]
     1107 LOADK                            R22 K38 ["StudioModes"]
     1108 LOADK                            R23 K179 ["CollaboratorHighlightsToolTip"]
     1109 NAMECALL                         R20 R4 K28 ["getText"]
     1111 CALL                             R20 3 1
     1112 SETTABLEKS                       R20 R19 K32 ["ToolTip"]
     1114 GETUPVAL                         R20 16
     1115 SETTABLEKS                       R20 R19 K177 ["UseState"]
     1117 CALL                             R17 2 1
     1118 SETTABLEKS                       R17 R16 K168 ["CollaboratorHighlights"]
     1120 CALL                             R13 3 1
     1121 SETTABLEKS                       R13 R12 K22 ["View"]
     1123 CALL                             R9 3 -1
     1124 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["VisualizationModes"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Modes"]
       34 GETTABLEKS                       R5 R5 K12 ["SettingVisualizationMode"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Modes"]
       43 GETTABLEKS                       R6 R6 K13 ["ToggleActionVisualizationMode"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K14 ["Hooks"]
       52 GETTABLEKS                       R7 R7 K15 ["useCollaborationHighlights"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K10 ["Src"]
       59 GETTABLEKS                       R8 R8 K14 ["Hooks"]
       61 GETTABLEKS                       R8 R8 K16 ["useInstanceSetting"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K10 ["Src"]
       68 GETTABLEKS                       R9 R9 K14 ["Hooks"]
       70 GETTABLEKS                       R9 R9 K17 ["useToggleAction"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K10 ["Src"]
       77 GETTABLEKS                       R10 R10 K11 ["Modes"]
       79 GETTABLEKS                       R10 R10 K18 ["VisualizationMode"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K10 ["Src"]
       86 GETTABLEKS                       R11 R11 K19 ["Flags"]
       88 GETTABLEKS                       R11 R11 K20 ["getEngineFeatureStudioAutoPlayAnimatedImagesSetting"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K5 [require]
       93 GETTABLEKS                       R12 R0 K10 ["Src"]
       95 GETTABLEKS                       R12 R12 K19 ["Flags"]
       97 GETTABLEKS                       R12 R12 K21 ["getEngineFeatureStudioVisualizationModesAmbientOcclusion"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K5 [require]
      102 GETTABLEKS                       R13 R0 K10 ["Src"]
      104 GETTABLEKS                       R13 R13 K19 ["Flags"]
      106 GETTABLEKS                       R13 R13 K22 ["getFFlagStudioVisualizationModesTestSupport"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K10 ["Src"]
      113 GETTABLEKS                       R14 R14 K19 ["Flags"]
      115 GETTABLEKS                       R14 R14 K23 ["getFFlagStudioVisualizationModesShowAudio"]
      117 CALL                             R13 1 1
      118 GETIMPORT                        R14 K5 [require]
      120 GETTABLEKS                       R15 R0 K10 ["Src"]
      122 GETTABLEKS                       R15 R15 K19 ["Flags"]
      124 GETTABLEKS                       R15 R15 K24 ["getFFlagUseAdornBasedCDDebugVis"]
      126 CALL                             R14 1 1
      127 GETIMPORT                        R15 K5 [require]
      129 GETTABLEKS                       R16 R0 K10 ["Src"]
      131 GETTABLEKS                       R16 R16 K19 ["Flags"]
      133 GETTABLEKS                       R16 R16 K25 ["getFFlagUseNewShapecasts"]
      135 CALL                             R15 1 1
      136 GETIMPORT                        R16 K5 [require]
      138 GETTABLEKS                       R17 R0 K10 ["Src"]
      140 GETTABLEKS                       R17 R17 K19 ["Flags"]
      142 GETTABLEKS                       R17 R17 K26 ["getEngineFeatureDeviceSimulatorToolbarHide"]
      144 CALL                             R16 1 1
      145 GETIMPORT                        R17 K5 [require]
      147 GETTABLEKS                       R18 R0 K10 ["Src"]
      149 GETTABLEKS                       R18 R18 K19 ["Flags"]
      151 GETTABLEKS                       R18 R18 K27 ["getRenameEmulatorToSimulatorEngineFeature"]
      153 CALL                             R17 1 1
      154 GETTABLEKS                       R18 R1 K28 ["ContextServices"]
      156 DUPCLOSURE                       R19 K29 [PROTO_0]
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R18
      160 CAPTURE                          VAL R7
      161 CAPTURE                          VAL R8
      162 CAPTURE                          VAL R16
      163 CAPTURE                          VAL R3
      164 CAPTURE                          VAL R2
      165 CAPTURE                          VAL R5
      166 CAPTURE                          VAL R17
      167 CAPTURE                          VAL R4
      168 CAPTURE                          VAL R10
      169 CAPTURE                          VAL R11
      170 CAPTURE                          VAL R14
      171 CAPTURE                          VAL R15
      172 CAPTURE                          VAL R9
      173 CAPTURE                          VAL R6
      174 RETURN                           R19 1
