PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["unmount"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+6]
       10 GETUPVAL                         R0 1
       11 NAMECALL                         R0 R0 K1 ["Destroy"]
       13 CALL                             R0 1 0
       14 LOADNIL                          R0
       15 SETUPVAL                         R0 1
       16 GETUPVAL                         R0 2
       17 GETTABLEKS                       R0 R0 K2 ["destroy"]
       19 CALL                             R0 0 0
       20 GETUPVAL                         R0 3
       21 GETTABLEKS                       R0 R0 K2 ["destroy"]
       23 CALL                             R0 0 0
       24 GETUPVAL                         R0 4
       25 JUMPIFNOT                        R0 ; [+4]
       26 GETUPVAL                         R0 4
       27 GETTABLEKS                       R0 R0 K2 ["destroy"]
       29 CALL                             R0 0 0
       30 GETUPVAL                         R0 5
       31 JUMPIFNOT                        R0 ; [+4]
       32 GETUPVAL                         R0 5
       33 GETTABLEKS                       R0 R0 K2 ["destroy"]
       35 CALL                             R0 0 0
       36 GETUPVAL                         R0 6
       37 JUMPIFNOT                        R0 ; [+4]
       38 GETUPVAL                         R0 6
       39 GETTABLEKS                       R0 R0 K2 ["destroy"]
       41 CALL                             R0 0 0
       42 GETUPVAL                         R0 7
       43 JUMPIFNOT                        R0 ; [+4]
       44 GETUPVAL                         R0 7
       45 GETTABLEKS                       R0 R0 K2 ["destroy"]
       47 CALL                             R0 0 0
       48 GETUPVAL                         R0 8
       49 GETTABLEKS                       R0 R0 K2 ["destroy"]
       51 CALL                             R0 0 0
       52 GETUPVAL                         R0 9
       53 GETTABLEKS                       R0 R0 K2 ["destroy"]
       55 CALL                             R0 0 0
       56 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [plugin]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R0 K3 [script]
        7 LOADK                            R2 K4 ["Gen3d"]
        8 NAMECALL                         R0 R0 K5 ["FindFirstAncestor"]
       10 CALL                             R0 2 1
       11 GETIMPORT                        R1 K7 [require]
       13 GETTABLEKS                       R2 R0 K8 ["Packages"]
       15 GETTABLEKS                       R2 R2 K9 ["TestLoader"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K10 ["launch"]
       20 LOADK                            R3 K4 ["Gen3d"]
       21 GETTABLEKS                       R4 R0 K11 ["Src"]
       23 CALL                             R2 2 0
       24 GETTABLEKS                       R2 R1 K12 ["isCli"]
       26 CALL                             R2 0 1
       27 JUMPIFNOT                        R2 ; [+1]
       28 RETURN                           R0 0
       29 GETIMPORT                        R2 K7 [require]
       31 GETTABLEKS                       R3 R0 K13 ["Bin"]
       33 GETTABLEKS                       R3 R3 K14 ["Common"]
       35 GETTABLEKS                       R3 R3 K15 ["defineLuaFlags"]
       37 CALL                             R2 1 1
       38 GETIMPORT                        R3 K17 [game]
       40 LOADK                            R5 K18 ["RunService"]
       41 NAMECALL                         R3 R3 K19 ["GetService"]
       43 CALL                             R3 2 1
       44 NAMECALL                         R4 R3 K20 ["IsEdit"]
       46 CALL                             R4 1 1
       47 JUMPIF                           R4 ; [+1]
       48 RETURN                           R0 0
       49 GETIMPORT                        R4 K17 [game]
       51 LOADK                            R6 K21 ["CoreGui"]
       52 NAMECALL                         R4 R4 K19 ["GetService"]
       54 CALL                             R4 2 1
       55 NAMECALL                         R4 R4 K22 ["GetChildren"]
       57 CALL                             R4 1 3
       58 FORGPREP                         R4
       59 GETTABLEKS                       R9 R8 K23 ["Name"]
       61 JUMPIFNOTEQKS                    R9 K4 ["Gen3d"] ; [+4]
       63 NAMECALL                         R9 R8 K24 ["Destroy"]
       65 CALL                             R9 1 0
       66 FORGLOOP                         R4 2 ; [-8]
       68 GETIMPORT                        R4 K17 [game]
       70 LOADK                            R6 K25 ["HttpService"]
       71 NAMECALL                         R4 R4 K19 ["GetService"]
       73 CALL                             R4 2 1
       74 GETIMPORT                        R5 K7 [require]
       76 GETTABLEKS                       R6 R0 K13 ["Bin"]
       78 GETTABLEKS                       R6 R6 K14 ["Common"]
       80 GETTABLEKS                       R6 R6 K26 ["StudioNetworking"]
       82 CALL                             R5 1 1
       83 GETIMPORT                        R6 K7 [require]
       85 GETTABLEKS                       R7 R0 K11 ["Src"]
       87 GETTABLEKS                       R7 R7 K27 ["Host"]
       89 GETTABLEKS                       R7 R7 K28 ["createSelectionHost"]
       91 CALL                             R6 1 1
       92 GETIMPORT                        R7 K7 [require]
       94 GETTABLEKS                       R8 R0 K11 ["Src"]
       96 GETTABLEKS                       R8 R8 K27 ["Host"]
       98 GETTABLEKS                       R8 R8 K29 ["buildTextureGenServices"]
      100 CALL                             R7 1 1
      101 GETIMPORT                        R8 K7 [require]
      103 GETTABLEKS                       R9 R0 K11 ["Src"]
      105 GETTABLEKS                       R9 R9 K27 ["Host"]
      107 GETTABLEKS                       R9 R9 K30 ["createGenerationHost"]
      109 CALL                             R8 1 1
      110 GETIMPORT                        R9 K7 [require]
      112 GETTABLEKS                       R10 R0 K11 ["Src"]
      114 GETTABLEKS                       R10 R10 K27 ["Host"]
      116 GETTABLEKS                       R10 R10 K31 ["createSceneGenHost"]
      118 CALL                             R9 1 1
      119 GETIMPORT                        R10 K7 [require]
      121 GETTABLEKS                       R11 R0 K11 ["Src"]
      123 GETTABLEKS                       R11 R11 K27 ["Host"]
      125 GETTABLEKS                       R11 R11 K32 ["createMeshGenHost"]
      127 CALL                             R10 1 1
      128 GETIMPORT                        R11 K7 [require]
      130 GETTABLEKS                       R12 R0 K11 ["Src"]
      132 GETTABLEKS                       R12 R12 K27 ["Host"]
      134 GETTABLEKS                       R12 R12 K33 ["createBoxSessionsHost"]
      136 CALL                             R11 1 1
      137 GETIMPORT                        R12 K7 [require]
      139 GETTABLEKS                       R13 R0 K11 ["Src"]
      141 GETTABLEKS                       R13 R13 K27 ["Host"]
      143 GETTABLEKS                       R13 R13 K34 ["createModelBoxes"]
      145 CALL                             R12 1 1
      146 GETIMPORT                        R13 K7 [require]
      148 GETTABLEKS                       R14 R0 K11 ["Src"]
      150 GETTABLEKS                       R14 R14 K27 ["Host"]
      152 GETTABLEKS                       R14 R14 K35 ["createPartBoxes"]
      154 CALL                             R13 1 1
      155 GETIMPORT                        R14 K7 [require]
      157 GETTABLEKS                       R15 R0 K11 ["Src"]
      159 GETTABLEKS                       R15 R15 K36 ["Util"]
      161 GETTABLEKS                       R15 R15 K37 ["CrossDMViewModel"]
      163 CALL                             R14 1 1
      164 GETIMPORT                        R15 K7 [require]
      166 GETTABLEKS                       R16 R0 K11 ["Src"]
      168 GETTABLEKS                       R16 R16 K36 ["Util"]
      170 GETTABLEKS                       R16 R16 K38 ["MeshGenViewModel"]
      172 CALL                             R15 1 1
      173 GETIMPORT                        R16 K7 [require]
      175 GETTABLEKS                       R17 R0 K8 ["Packages"]
      177 GETTABLEKS                       R17 R17 K39 ["Gen3dCore"]
      179 CALL                             R16 1 1
      180 GETIMPORT                        R17 K7 [require]
      182 GETTABLEKS                       R18 R0 K11 ["Src"]
      184 GETTABLEKS                       R18 R18 K27 ["Host"]
      186 GETTABLEKS                       R18 R18 K40 ["Services"]
      188 GETTABLEKS                       R18 R18 K41 ["createMeshGenerationServices"]
      190 CALL                             R17 1 1
      191 GETIMPORT                        R18 K7 [require]
      193 GETTABLEKS                       R19 R0 K11 ["Src"]
      195 GETTABLEKS                       R19 R19 K27 ["Host"]
      197 GETTABLEKS                       R19 R19 K40 ["Services"]
      199 GETTABLEKS                       R19 R19 K42 ["createLayoutGenServices"]
      201 CALL                             R18 1 1
      202 GETIMPORT                        R19 K7 [require]
      204 GETTABLEKS                       R20 R0 K8 ["Packages"]
      206 GETTABLEKS                       R20 R20 K43 ["LoadingSkeleton3D"]
      208 CALL                             R19 1 1
      209 LOADB                            R22 0
      210 NAMECALL                         R20 R4 K44 ["GenerateGUID"]
      212 CALL                             R20 2 1
      213 GETIMPORT                        R21 K7 [require]
      215 GETTABLEKS                       R22 R0 K8 ["Packages"]
      217 GETTABLEKS                       R22 R22 K45 ["React"]
      219 CALL                             R21 1 1
      220 GETIMPORT                        R22 K7 [require]
      222 GETTABLEKS                       R23 R0 K8 ["Packages"]
      224 GETTABLEKS                       R23 R23 K46 ["ReactRoblox"]
      226 CALL                             R22 1 1
      227 GETIMPORT                        R23 K7 [require]
      229 GETTABLEKS                       R24 R0 K11 ["Src"]
      231 GETTABLEKS                       R24 R24 K47 ["CoreGuiRoot"]
      233 CALL                             R23 1 1
      234 GETTABLEKS                       R24 R2 K48 ["getFFlagDebugLogAssistantUI"]
      236 CALL                             R24 0 1
      237 JUMPIFNOT                        R24 ; [+8]
      238 GETIMPORT                        R24 K50 [print]
      240 LOADK                            R25 K51 ["[Gen3d][asset.legacy] Edit DM entry running editSessionId=%*"]
      241 MOVE                             R27 R20
      242 NAMECALL                         R25 R25 K52 ["format"]
      244 CALL                             R25 2 1
      245 CALL                             R24 1 0
      246 GETTABLEKS                       R24 R5 K53 ["create"]
      248 DUPTABLE                         R25 K59 [{[1], ["isGuest"] = False, ["isHost"] = True, ["useSuspendOverride"] = True}]
      249 GETIMPORT                        R26 K1 [plugin]
      251 SETTABLEKS                       R26 R25 K0 ["plugin"]
      253 CALL                             R24 1 1
      254 MOVE                             R25 R7
      255 GETIMPORT                        R26 K1 [plugin]
      257 CALL                             R25 1 2
      258 MOVE                             R27 R6
      259 MOVE                             R28 R24
      260 GETTABLEKS                       R29 R26 K60 ["registerInstance"]
      262 MOVE                             R30 R20
      263 CALL                             R27 3 1
      264 GETTABLEKS                       R28 R19 K61 ["destroyAll"]
      266 CALL                             R28 0 0
      267 GETTABLEKS                       R29 R2 K62 ["getFFlagGen3dMeshGen"]
      269 CALL                             R29 0 1
      270 JUMPIFNOT                        R29 ; [+22]
      271 MOVE                             R28 R11
      272 DUPTABLE                         R29 K66 [{"channel", "plugin", "editSessionId", "boxKind"}]
      273 GETTABLEKS                       R30 R14 K67 ["BoxSessions"]
      275 SETTABLEKS                       R30 R29 K63 ["channel"]
      277 GETIMPORT                        R30 K1 [plugin]
      279 SETTABLEKS                       R30 R29 K0 ["plugin"]
      281 SETTABLEKS                       R20 R29 K64 ["editSessionId"]
      283 GETTABLEKS                       R30 R12 K53 ["create"]
      285 LOADK                            R31 K68 ["RBXGen3dTextureSession"]
      286 GETTABLEKS                       R32 R26 K60 ["registerInstance"]
      288 CALL                             R30 2 1
      289 SETTABLEKS                       R30 R29 K65 ["boxKind"]
      291 CALL                             R28 1 1
      292 JUMP                             ; [+1]
      293 LOADNIL                          R28
      294 MOVE                             R29 R8
      295 MOVE                             R30 R24
      296 MOVE                             R31 R25
      297 MOVE                             R32 R26
      298 MOVE                             R33 R27
      299 GETIMPORT                        R34 K1 [plugin]
      301 LOADNIL                          R35
      302 MOVE                             R36 R28
      303 CALL                             R29 7 1
      304 MOVE                             R30 R9
      305 MOVE                             R31 R24
      306 GETIMPORT                        R32 K1 [plugin]
      308 MOVE                             R33 R20
      309 MOVE                             R34 R18
      310 GETIMPORT                        R35 K1 [plugin]
      312 CALL                             R34 1 -1
      313 CALL                             R30 -1 1
      314 GETTABLEKS                       R32 R2 K62 ["getFFlagGen3dMeshGen"]
      316 CALL                             R32 0 1
      317 JUMPIFNOT                        R32 ; [+34]
      318 MOVE                             R31 R11
      319 DUPTABLE                         R32 K66 [{"channel", "plugin", "editSessionId", "boxKind"}]
      320 GETTABLEKS                       R33 R15 K67 ["BoxSessions"]
      322 SETTABLEKS                       R33 R32 K63 ["channel"]
      324 GETIMPORT                        R33 K1 [plugin]
      326 SETTABLEKS                       R33 R32 K0 ["plugin"]
      328 SETTABLEKS                       R20 R32 K64 ["editSessionId"]
      330 MOVE                             R33 R13
      331 GETIMPORT                        R34 K1 [plugin]
      333 DUPTABLE                         R35 K75 [{["name"] = "Gen3dMeshBox", ["size"], ["placement"] = "TerrainAndParts", ["tag"]}]
      334 GETTABLEKS                       R36 R16 K76 ["MeshGenConstants"]
      336 GETTABLEKS                       R36 R36 K77 ["VIEWPORT_BOUNDING_BOX_SIZE"]
      338 SETTABLEKS                       R36 R35 K71 ["size"]
      340 NEWTABLE                         R36 0 1
      342 LOADK                            R37 K78 ["RBXGen3dMeshBox"]
      343 SETLIST                          R36 R37 1 [1]
      345 SETTABLEKS                       R36 R35 K74 ["tag"]
      347 CALL                             R33 2 1
      348 SETTABLEKS                       R33 R32 K65 ["boxKind"]
      350 CALL                             R31 1 1
      351 JUMP                             ; [+1]
      352 LOADNIL                          R31
      353 GETTABLEKS                       R33 R2 K62 ["getFFlagGen3dMeshGen"]
      355 CALL                             R33 0 1
      356 JUMPIFNOT                        R33 ; [+7]
      357 MOVE                             R32 R10
      358 MOVE                             R33 R24
      359 MOVE                             R34 R17
      360 CALL                             R34 0 1
      361 MOVE                             R35 R31
      362 CALL                             R32 3 1
      363 JUMP                             ; [+1]
      364 LOADNIL                          R32
      365 GETIMPORT                        R33 K81 [Instance.new]
      367 LOADK                            R34 K82 ["Folder"]
      368 CALL                             R33 1 1
      369 LOADK                            R34 K4 ["Gen3d"]
      370 SETTABLEKS                       R34 R33 K23 ["Name"]
      372 GETIMPORT                        R34 K17 [game]
      374 LOADK                            R36 K21 ["CoreGui"]
      375 NAMECALL                         R34 R34 K19 ["GetService"]
      377 CALL                             R34 2 1
      378 SETTABLEKS                       R34 R33 K83 ["Parent"]
      380 GETIMPORT                        R34 K81 [Instance.new]
      382 LOADK                            R35 K84 ["ScreenGui"]
      383 CALL                             R34 1 1
      384 LOADK                            R35 K85 ["Gen3dGui"]
      385 SETTABLEKS                       R35 R34 K23 ["Name"]
      387 GETIMPORT                        R35 K89 [Enum.ZIndexBehavior.Sibling]
      389 SETTABLEKS                       R35 R34 K87 ["ZIndexBehavior"]
      391 LOADN                            R35 1000
      392 SETTABLEKS                       R35 R34 K90 ["DisplayOrder"]
      394 SETTABLEKS                       R33 R34 K83 ["Parent"]
      396 GETTABLEKS                       R35 R22 K91 ["createRoot"]
      398 MOVE                             R36 R34
      399 CALL                             R35 1 1
      400 GETTABLEKS                       R38 R21 K92 ["createElement"]
      402 MOVE                             R39 R23
      403 DUPTABLE                         R40 K96 [{"Plugin", "EditSessionId", "Boxes"}]
      404 GETIMPORT                        R41 K1 [plugin]
      406 SETTABLEKS                       R41 R40 K93 ["Plugin"]
      408 SETTABLEKS                       R20 R40 K94 ["EditSessionId"]
      410 GETTABLEKS                       R42 R2 K62 ["getFFlagGen3dMeshGen"]
      412 CALL                             R42 0 1
      413 JUMPIFNOT                        R42 ; [+6]
      414 DUPTABLE                         R41 K99 [{"MeshGen", "TextureGen"}]
      415 SETTABLEKS                       R31 R41 K97 ["MeshGen"]
      417 SETTABLEKS                       R28 R41 K98 ["TextureGen"]
      419 JUMP                             ; [+1]
      420 LOADNIL                          R41
      421 SETTABLEKS                       R41 R40 K95 ["Boxes"]
      423 CALL                             R38 2 -1
      424 NAMECALL                         R36 R35 K100 ["render"]
      426 CALL                             R36 -1 0
      427 GETTABLEKS                       R36 R2 K48 ["getFFlagDebugLogAssistantUI"]
      429 CALL                             R36 0 1
      430 JUMPIFNOT                        R36 ; [+4]
      431 GETIMPORT                        R36 K50 [print]
      433 LOADK                            R37 K101 ["[Gen3d][asset.legacy] CoreGuiRoot mounted into CoreGui.Gen3d.Gen3dGui"]
      434 CALL                             R36 1 0
      435 GETIMPORT                        R36 K1 [plugin]
      437 GETTABLEKS                       R36 R36 K102 ["Unloading"]
      439 NEWCLOSURE                       R38 P0
      440 CAPTURE                          REF R35
      441 CAPTURE                          REF R33
      442 CAPTURE                          VAL R29
      443 CAPTURE                          VAL R30
      444 CAPTURE                          VAL R32
      445 CAPTURE                          VAL R31
      446 CAPTURE                          VAL R28
      447 CAPTURE                          VAL R26
      448 CAPTURE                          VAL R27
      449 CAPTURE                          VAL R5
      450 NAMECALL                         R36 R36 K103 ["Connect"]
      452 CALL                             R36 2 0
      453 CLOSEUPVALS                      R33
      454 RETURN                           R0 0
