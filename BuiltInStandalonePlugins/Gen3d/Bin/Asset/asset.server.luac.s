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
       21 JUMPIFNOT                        R0 ; [+4]
       22 GETUPVAL                         R0 3
       23 GETTABLEKS                       R0 R0 K2 ["destroy"]
       25 CALL                             R0 0 0
       26 GETUPVAL                         R0 4
       27 JUMPIFNOT                        R0 ; [+4]
       28 GETUPVAL                         R0 4
       29 GETTABLEKS                       R0 R0 K2 ["destroy"]
       31 CALL                             R0 0 0
       32 GETUPVAL                         R0 5
       33 JUMPIFNOT                        R0 ; [+4]
       34 GETUPVAL                         R0 5
       35 GETTABLEKS                       R0 R0 K2 ["destroy"]
       37 CALL                             R0 0 0
       38 GETUPVAL                         R0 6
       39 JUMPIFNOT                        R0 ; [+4]
       40 GETUPVAL                         R0 6
       41 GETTABLEKS                       R0 R0 K2 ["destroy"]
       43 CALL                             R0 0 0
       44 GETUPVAL                         R0 7
       45 GETTABLEKS                       R0 R0 K2 ["destroy"]
       47 CALL                             R0 0 0
       48 GETUPVAL                         R0 8
       49 GETTABLEKS                       R0 R0 K2 ["destroy"]
       51 CALL                             R0 0 0
       52 RETURN                           R0 0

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
       38 GETTABLEKS                       R3 R2 K16 ["getFFlagEnableTextureGenStudio"]
       40 CALL                             R3 0 1
       41 JUMPIF                           R3 ; [+1]
       42 RETURN                           R0 0
       43 GETIMPORT                        R3 K18 [game]
       45 LOADK                            R5 K19 ["RunService"]
       46 NAMECALL                         R3 R3 K20 ["GetService"]
       48 CALL                             R3 2 1
       49 NAMECALL                         R4 R3 K21 ["IsEdit"]
       51 CALL                             R4 1 1
       52 JUMPIF                           R4 ; [+1]
       53 RETURN                           R0 0
       54 GETIMPORT                        R4 K18 [game]
       56 LOADK                            R6 K22 ["CoreGui"]
       57 NAMECALL                         R4 R4 K20 ["GetService"]
       59 CALL                             R4 2 1
       60 NAMECALL                         R4 R4 K23 ["GetChildren"]
       62 CALL                             R4 1 3
       63 FORGPREP                         R4
       64 GETTABLEKS                       R9 R8 K24 ["Name"]
       66 JUMPIFNOTEQKS                    R9 K4 ["Gen3d"] ; [+4]
       68 NAMECALL                         R9 R8 K25 ["Destroy"]
       70 CALL                             R9 1 0
       71 FORGLOOP                         R4 2 ; [-8]
       73 GETIMPORT                        R4 K18 [game]
       75 LOADK                            R6 K26 ["HttpService"]
       76 NAMECALL                         R4 R4 K20 ["GetService"]
       78 CALL                             R4 2 1
       79 GETIMPORT                        R5 K7 [require]
       81 GETTABLEKS                       R6 R0 K13 ["Bin"]
       83 GETTABLEKS                       R6 R6 K14 ["Common"]
       85 GETTABLEKS                       R6 R6 K27 ["StudioNetworking"]
       87 CALL                             R5 1 1
       88 GETIMPORT                        R6 K7 [require]
       90 GETTABLEKS                       R7 R0 K11 ["Src"]
       92 GETTABLEKS                       R7 R7 K28 ["Host"]
       94 GETTABLEKS                       R7 R7 K29 ["createSelectionHost"]
       96 CALL                             R6 1 1
       97 GETIMPORT                        R7 K7 [require]
       99 GETTABLEKS                       R8 R0 K11 ["Src"]
      101 GETTABLEKS                       R8 R8 K28 ["Host"]
      103 GETTABLEKS                       R8 R8 K30 ["buildTextureGenServices"]
      105 CALL                             R7 1 1
      106 GETIMPORT                        R8 K7 [require]
      108 GETTABLEKS                       R9 R0 K11 ["Src"]
      110 GETTABLEKS                       R9 R9 K28 ["Host"]
      112 GETTABLEKS                       R9 R9 K31 ["createGenerationHost"]
      114 CALL                             R8 1 1
      115 GETIMPORT                        R9 K7 [require]
      117 GETTABLEKS                       R10 R0 K11 ["Src"]
      119 GETTABLEKS                       R10 R10 K28 ["Host"]
      121 GETTABLEKS                       R10 R10 K32 ["createSceneGenHost"]
      123 CALL                             R9 1 1
      124 GETIMPORT                        R10 K7 [require]
      126 GETTABLEKS                       R11 R0 K11 ["Src"]
      128 GETTABLEKS                       R11 R11 K28 ["Host"]
      130 GETTABLEKS                       R11 R11 K33 ["createMeshGenHost"]
      132 CALL                             R10 1 1
      133 GETIMPORT                        R11 K7 [require]
      135 GETTABLEKS                       R12 R0 K11 ["Src"]
      137 GETTABLEKS                       R12 R12 K28 ["Host"]
      139 GETTABLEKS                       R12 R12 K34 ["createBoxSessionsHost"]
      141 CALL                             R11 1 1
      142 GETIMPORT                        R12 K7 [require]
      144 GETTABLEKS                       R13 R0 K11 ["Src"]
      146 GETTABLEKS                       R13 R13 K35 ["Util"]
      148 GETTABLEKS                       R13 R13 K36 ["MeshGenViewModel"]
      150 CALL                             R12 1 1
      151 GETIMPORT                        R13 K7 [require]
      153 GETTABLEKS                       R14 R0 K8 ["Packages"]
      155 GETTABLEKS                       R14 R14 K37 ["Gen3dCore"]
      157 CALL                             R13 1 1
      158 GETIMPORT                        R14 K7 [require]
      160 GETTABLEKS                       R15 R0 K11 ["Src"]
      162 GETTABLEKS                       R15 R15 K28 ["Host"]
      164 GETTABLEKS                       R15 R15 K38 ["Services"]
      166 GETTABLEKS                       R15 R15 K39 ["createMeshGenerationServices"]
      168 CALL                             R14 1 1
      169 GETIMPORT                        R15 K7 [require]
      171 GETTABLEKS                       R16 R0 K11 ["Src"]
      173 GETTABLEKS                       R16 R16 K28 ["Host"]
      175 GETTABLEKS                       R16 R16 K38 ["Services"]
      177 GETTABLEKS                       R16 R16 K40 ["createLayoutGenServices"]
      179 CALL                             R15 1 1
      180 GETIMPORT                        R16 K7 [require]
      182 GETTABLEKS                       R17 R0 K8 ["Packages"]
      184 GETTABLEKS                       R17 R17 K41 ["LoadingSkeleton3D"]
      186 CALL                             R16 1 1
      187 LOADB                            R19 0
      188 NAMECALL                         R17 R4 K42 ["GenerateGUID"]
      190 CALL                             R17 2 1
      191 GETIMPORT                        R18 K7 [require]
      193 GETTABLEKS                       R19 R0 K8 ["Packages"]
      195 GETTABLEKS                       R19 R19 K43 ["React"]
      197 CALL                             R18 1 1
      198 GETIMPORT                        R19 K7 [require]
      200 GETTABLEKS                       R20 R0 K8 ["Packages"]
      202 GETTABLEKS                       R20 R20 K44 ["ReactRoblox"]
      204 CALL                             R19 1 1
      205 GETIMPORT                        R20 K7 [require]
      207 GETTABLEKS                       R21 R0 K11 ["Src"]
      209 GETTABLEKS                       R21 R21 K45 ["CoreGuiRoot"]
      211 CALL                             R20 1 1
      212 GETTABLEKS                       R21 R2 K46 ["getFFlagDebugLogAssistantUI"]
      214 CALL                             R21 0 1
      215 JUMPIFNOT                        R21 ; [+8]
      216 GETIMPORT                        R21 K48 [print]
      218 LOADK                            R22 K49 ["[Gen3d][asset.legacy] Edit DM entry running editSessionId=%*"]
      219 MOVE                             R24 R17
      220 NAMECALL                         R22 R22 K50 ["format"]
      222 CALL                             R22 2 1
      223 CALL                             R21 1 0
      224 GETTABLEKS                       R21 R5 K51 ["create"]
      226 DUPTABLE                         R22 K57 [{[1], ["isGuest"] = False, ["isHost"] = True, ["useSuspendOverride"] = True}]
      227 GETIMPORT                        R23 K1 [plugin]
      229 SETTABLEKS                       R23 R22 K0 ["plugin"]
      231 CALL                             R21 1 1
      232 MOVE                             R22 R7
      233 GETIMPORT                        R23 K1 [plugin]
      235 CALL                             R22 1 2
      236 MOVE                             R24 R6
      237 MOVE                             R25 R21
      238 GETTABLEKS                       R26 R23 K58 ["registerInstance"]
      240 MOVE                             R27 R17
      241 CALL                             R24 3 1
      242 GETTABLEKS                       R25 R16 K59 ["destroyAll"]
      244 CALL                             R25 0 0
      245 MOVE                             R25 R8
      246 MOVE                             R26 R21
      247 MOVE                             R27 R22
      248 MOVE                             R28 R23
      249 MOVE                             R29 R24
      250 GETIMPORT                        R30 K1 [plugin]
      252 CALL                             R25 5 1
      253 GETTABLEKS                       R27 R2 K60 ["getFFlagGen3dSceneGenSurface"]
      255 CALL                             R27 0 1
      256 JUMPIFNOT                        R27 ; [+11]
      257 MOVE                             R26 R9
      258 MOVE                             R27 R21
      259 GETIMPORT                        R28 K1 [plugin]
      261 MOVE                             R29 R17
      262 MOVE                             R30 R15
      263 GETIMPORT                        R31 K1 [plugin]
      265 CALL                             R30 1 -1
      266 CALL                             R26 -1 1
      267 JUMP                             ; [+1]
      268 LOADNIL                          R26
      269 GETTABLEKS                       R28 R2 K61 ["getFFlagGen3dMeshGen"]
      271 CALL                             R28 0 1
      272 JUMPIFNOT                        R28 ; [+30]
      273 MOVE                             R27 R11
      274 DUPTABLE                         R28 K65 [{"channel", "plugin", "editSessionId", "spawn"}]
      275 GETTABLEKS                       R29 R12 K66 ["BoxSessions"]
      277 SETTABLEKS                       R29 R28 K62 ["channel"]
      279 GETIMPORT                        R29 K1 [plugin]
      281 SETTABLEKS                       R29 R28 K0 ["plugin"]
      283 SETTABLEKS                       R17 R28 K63 ["editSessionId"]
      285 DUPTABLE                         R29 K73 [{["name"] = "Gen3dMeshBox", ["size"], ["placement"] = "TerrainAndParts", ["tag"]}]
      286 GETTABLEKS                       R30 R13 K74 ["MeshGenConstants"]
      288 GETTABLEKS                       R30 R30 K75 ["VIEWPORT_BOUNDING_BOX_SIZE"]
      290 SETTABLEKS                       R30 R29 K69 ["size"]
      292 NEWTABLE                         R30 0 1
      294 LOADK                            R31 K76 ["RBXGen3dMeshBox"]
      295 SETLIST                          R30 R31 1 [1]
      297 SETTABLEKS                       R30 R29 K72 ["tag"]
      299 SETTABLEKS                       R29 R28 K64 ["spawn"]
      301 CALL                             R27 1 1
      302 JUMP                             ; [+1]
      303 LOADNIL                          R27
      304 GETTABLEKS                       R29 R2 K61 ["getFFlagGen3dMeshGen"]
      306 CALL                             R29 0 1
      307 JUMPIFNOT                        R29 ; [+7]
      308 MOVE                             R28 R10
      309 MOVE                             R29 R21
      310 MOVE                             R30 R14
      311 CALL                             R30 0 1
      312 MOVE                             R31 R27
      313 CALL                             R28 3 1
      314 JUMP                             ; [+1]
      315 LOADNIL                          R28
      316 GETIMPORT                        R29 K79 [Instance.new]
      318 LOADK                            R30 K80 ["Folder"]
      319 CALL                             R29 1 1
      320 LOADK                            R30 K4 ["Gen3d"]
      321 SETTABLEKS                       R30 R29 K24 ["Name"]
      323 GETIMPORT                        R30 K18 [game]
      325 LOADK                            R32 K22 ["CoreGui"]
      326 NAMECALL                         R30 R30 K20 ["GetService"]
      328 CALL                             R30 2 1
      329 SETTABLEKS                       R30 R29 K81 ["Parent"]
      331 GETIMPORT                        R30 K79 [Instance.new]
      333 LOADK                            R31 K82 ["ScreenGui"]
      334 CALL                             R30 1 1
      335 LOADK                            R31 K83 ["Gen3dGui"]
      336 SETTABLEKS                       R31 R30 K24 ["Name"]
      338 GETIMPORT                        R31 K87 [Enum.ZIndexBehavior.Sibling]
      340 SETTABLEKS                       R31 R30 K85 ["ZIndexBehavior"]
      342 LOADN                            R31 1000
      343 SETTABLEKS                       R31 R30 K88 ["DisplayOrder"]
      345 SETTABLEKS                       R29 R30 K81 ["Parent"]
      347 GETTABLEKS                       R31 R19 K89 ["createRoot"]
      349 MOVE                             R32 R30
      350 CALL                             R31 1 1
      351 GETTABLEKS                       R34 R18 K90 ["createElement"]
      353 MOVE                             R35 R20
      354 DUPTABLE                         R36 K94 [{"Plugin", "EditSessionId", "Boxes"}]
      355 GETIMPORT                        R37 K1 [plugin]
      357 SETTABLEKS                       R37 R36 K91 ["Plugin"]
      359 SETTABLEKS                       R17 R36 K92 ["EditSessionId"]
      361 GETTABLEKS                       R38 R2 K61 ["getFFlagGen3dMeshGen"]
      363 CALL                             R38 0 1
      364 JUMPIFNOT                        R38 ; [+4]
      365 DUPTABLE                         R37 K96 [{"MeshGen"}]
      366 SETTABLEKS                       R27 R37 K95 ["MeshGen"]
      368 JUMP                             ; [+1]
      369 LOADNIL                          R37
      370 SETTABLEKS                       R37 R36 K93 ["Boxes"]
      372 CALL                             R34 2 -1
      373 NAMECALL                         R32 R31 K97 ["render"]
      375 CALL                             R32 -1 0
      376 GETTABLEKS                       R32 R2 K46 ["getFFlagDebugLogAssistantUI"]
      378 CALL                             R32 0 1
      379 JUMPIFNOT                        R32 ; [+4]
      380 GETIMPORT                        R32 K48 [print]
      382 LOADK                            R33 K98 ["[Gen3d][asset.legacy] CoreGuiRoot mounted into CoreGui.Gen3d.Gen3dGui"]
      383 CALL                             R32 1 0
      384 GETIMPORT                        R32 K1 [plugin]
      386 GETTABLEKS                       R32 R32 K99 ["Unloading"]
      388 NEWCLOSURE                       R34 P0
      389 CAPTURE                          REF R31
      390 CAPTURE                          REF R29
      391 CAPTURE                          VAL R25
      392 CAPTURE                          VAL R26
      393 CAPTURE                          VAL R28
      394 CAPTURE                          VAL R27
      395 CAPTURE                          VAL R23
      396 CAPTURE                          VAL R24
      397 CAPTURE                          VAL R5
      398 NAMECALL                         R32 R32 K100 ["Connect"]
      400 CALL                             R32 2 0
      401 CLOSEUPVALS                      R29
      402 RETURN                           R0 0
