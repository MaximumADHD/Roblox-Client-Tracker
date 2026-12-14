PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["IsMouseDown"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+15]
        5 GETIMPORT                        R0 K3 [CFrame.lookAt]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K4 ["Position"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["Position"]
       13 GETUPVAL                         R4 2
       14 CALL                             R4 0 1
       15 ADD                              R2 R3 R4
       16 CALL                             R0 2 1
       17 GETUPVAL                         R1 3
       18 MOVE                             R2 R0
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R6 0
        1 GETUPVAL                         R7 1
        2 GETTABLEKS                       R7 R7 K1 ["BrushSettings"]
        4 GETTABLE                         R5 R6 R7
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K2 ["BrushSize"]
        8 GETTABLE                         R4 R5 R6
        9 GETTABLEKS                       R4 R4 K3 ["Size"]
       11 DIVK                             R3 R4 K0 [2]
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K4 ["VoxelResolution"]
       15 MUL                              R2 R3 R4
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K5 ["TerrainCacheMultiplier"]
       19 MUL                              R1 R2 R3
       20 GETUPVAL                         R2 3
       21 GETTABLEKS                       R2 R2 K6 ["TerrainCacheMaxRadius"]
       23 FASTCALL2                        MATH_MIN R1 R2 ; [+3]
       25 GETIMPORT                        R0 K9 [math.min]
       27 CALL                             R0 2 1
       28 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Draw"]
        4 JUMPIFNOTEQ                      R0 R1 ; [+11]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 GETTABLEKS                       R3 R3 K1 ["BrushSettings"]
       10 GETTABLE                         R1 R2 R3
       11 GETUPVAL                         R2 4
       12 GETTABLEKS                       R2 R2 K2 ["TemporarySmooth"]
       14 GETTABLE                         R0 R1 R2
       15 JUMPIFNOT                        R0 ; [+26]
       16 GETUPVAL                         R0 0
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K3 ["Paint"]
       20 JUMPIFNOTEQ                      R0 R1 ; [+38]
       22 GETUPVAL                         R0 5
       23 JUMPIFNOT                        R0 ; [+35]
       24 GETUPVAL                         R1 5
       25 GETUPVAL                         R2 6
       26 GETTABLEKS                       R2 R2 K4 ["TargetMaterial"]
       28 GETTABLE                         R0 R1 R2
       29 GETIMPORT                        R1 K8 [Enum.Material.Air]
       31 JUMPIFEQ                         R0 R1 ; [+10]
       33 GETUPVAL                         R1 5
       34 GETUPVAL                         R2 6
       35 GETTABLEKS                       R2 R2 K9 ["SourceMaterial"]
       37 GETTABLE                         R0 R1 R2
       38 GETIMPORT                        R1 K8 [Enum.Material.Air]
       40 JUMPIFNOTEQ                      R0 R1 ; [+18]
       42 GETUPVAL                         R3 2
       43 GETUPVAL                         R4 3
       44 GETTABLEKS                       R4 R4 K1 ["BrushSettings"]
       46 GETTABLE                         R2 R3 R4
       47 GETUPVAL                         R3 4
       48 GETTABLEKS                       R3 R3 K10 ["PlaneLock"]
       50 GETTABLE                         R1 R2 R3
       51 GETUPVAL                         R2 7
       52 GETTABLEKS                       R2 R2 K11 ["Off"]
       54 JUMPIFEQ                         R1 R2 ; [+2]
       56 LOADB                            R0 0 +1
       57 LOADB                            R0 1
       58 RETURN                           R0 1
       59 LOADB                            R0 0
       60 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["BrushSettings"]
        4 GETTABLE                         R2 R3 R4
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["BrushShape"]
        8 GETTABLE                         R1 R2 R3
        9 GETUPVAL                         R4 0
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K0 ["BrushSettings"]
       13 GETTABLE                         R3 R4 R5
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K2 ["BrushSize"]
       17 GETTABLE                         R2 R3 R4
       18 GETTABLEKS                       R4 R2 K3 ["Size"]
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K4 ["VoxelResolution"]
       23 MUL                              R3 R4 R5
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K5 ["Sphere"]
       27 JUMPIFNOTEQ                      R1 R5 ; [+3]
       29 MOVE                             R4 R3
       30 JUMP                             ; [+6]
       31 GETTABLEKS                       R5 R2 K6 ["Height"]
       33 GETUPVAL                         R6 3
       34 GETTABLEKS                       R6 R6 K4 ["VoxelResolution"]
       36 MUL                              R4 R5 R6
       37 GETUPVAL                         R5 5
       38 GETUPVAL                         R8 0
       39 GETUPVAL                         R9 1
       40 GETTABLEKS                       R9 R9 K0 ["BrushSettings"]
       42 GETTABLE                         R7 R8 R9
       43 GETUPVAL                         R8 2
       44 GETTABLEKS                       R8 R8 K7 ["PivotPosition"]
       46 GETTABLE                         R6 R7 R8
       47 GETUPVAL                         R7 6
       48 GETTABLEKS                       R7 R7 K8 ["current"]
       50 MOVE                             R8 R4
       51 CALL                             R5 3 1
       52 GETUPVAL                         R6 7
       53 LOADK                            R8 K9 ["BrushVisual"]
       54 NAMECALL                         R6 R6 K10 ["FindFirstChild"]
       56 CALL                             R6 2 1
       57 JUMPIF                           R6 ; [+1]
       58 RETURN                           R0 0
       59 LOADK                            R9 K11 ["Central"]
       60 LOADB                            R10 1
       61 NAMECALL                         R7 R6 K10 ["FindFirstChild"]
       63 CALL                             R7 3 1
       64 JUMPIFNOT                        R7 ; [+33]
       65 GETUPVAL                         R9 4
       66 GETTABLEKS                       R9 R9 K12 ["Cylinder"]
       68 JUMPIFNOTEQ                      R1 R9 ; [+9]
       70 GETIMPORT                        R9 K15 [CFrame.Angles]
       72 LOADK                            R10 K16 [1.5707963267948966]
       73 LOADN                            R11 0
       74 LOADN                            R12 0
       75 CALL                             R9 3 1
       76 ADD                              R8 R9 R5
       77 JUMP                             ; [+4]
       78 GETIMPORT                        R8 K18 [CFrame.new]
       80 MOVE                             R9 R5
       81 CALL                             R8 1 1
       82 SETTABLEKS                       R8 R7 K13 ["CFrame"]
       84 LOADK                            R11 K19 ["OnTop"]
       85 LOADB                            R12 1
       86 NAMECALL                         R9 R6 K10 ["FindFirstChild"]
       88 CALL                             R9 3 1
       89 SETTABLEKS                       R8 R9 K13 ["CFrame"]
       91 LOADK                            R11 K20 ["Outline"]
       92 LOADB                            R12 1
       93 NAMECALL                         R9 R6 K10 ["FindFirstChild"]
       95 CALL                             R9 3 1
       96 SETTABLEKS                       R8 R9 K13 ["CFrame"]
       98 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R1 1 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["BrushSettings"]
        5 NEWTABLE                         R3 1 0
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K1 ["State"]
       10 SETTABLE                         R0 R3 R4
       11 SETTABLE                         R3 R1 R2
       12 GETUPVAL                         R2 2
       13 MOVE                             R3 R0
       14 CALL                             R2 1 0
       15 GETUPVAL                         R2 3
       16 MOVE                             R3 R0
       17 CALL                             R2 1 0
       18 GETUPVAL                         R2 4
       19 MOVE                             R3 R1
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["join"]
        3 MOVE                             R2 R0
        4 DUPTABLE                         R3 K3 [{"CacheID", "CachePoint"}]
        5 GETUPVAL                         R4 1
        6 SETTABLEKS                       R4 R3 K1 ["CacheID"]
        8 GETUPVAL                         R4 2
        9 SETTABLEKS                       R4 R3 K2 ["CachePoint"]
       11 CALL                             R1 2 -1
       12 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Origin"]
        3 GETTABLEKS                       R1 R1 K1 ["Position"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["UnitRay"]
        8 GETTABLEKS                       R2 R2 K3 ["Direction"]
       10 NOT                              R3 R0
       11 LOADNIL                          R4
       12 GETUPVAL                         R7 1
       13 GETUPVAL                         R8 2
       14 GETTABLEKS                       R8 R8 K4 ["BrushSettings"]
       16 GETTABLE                         R6 R7 R8
       17 GETUPVAL                         R7 3
       18 GETTABLEKS                       R7 R7 K5 ["IgnoreParts"]
       20 GETTABLE                         R5 R6 R7
       21 JUMPIFNOT                        R5 ; [+32]
       22 GETUPVAL                         R5 4
       23 CALL                             R5 0 1
       24 JUMPIFNOT                        R5 ; [+4]
       25 GETUPVAL                         R5 5
       26 CALL                             R5 0 1
       27 MOVE                             R4 R5
       28 JUMP                             ; [+65]
       29 GETIMPORT                        R5 K8 [RaycastParams.new]
       31 CALL                             R5 0 1
       32 MOVE                             R4 R5
       33 NEWTABLE                         R5 0 1
       35 GETUPVAL                         R6 6
       36 SETLIST                          R5 R6 1 [1]
       38 GETUPVAL                         R6 7
       39 LOADK                            R8 K9 ["Baseplate"]
       40 NAMECALL                         R6 R6 K10 ["FindFirstChild"]
       42 CALL                             R6 2 1
       43 JUMPIFNOT                        R6 ; [+7]
       44 FASTCALL2                        TABLE_INSERT R5 R6 ; [+5]
       46 MOVE                             R8 R5
       47 MOVE                             R9 R6
       48 GETIMPORT                        R7 K13 [table.insert]
       50 CALL                             R7 2 0
       51 SETTABLEKS                       R5 R4 K14 ["IncludeInstances"]
       53 JUMP                             ; [+40]
       54 GETIMPORT                        R5 K8 [RaycastParams.new]
       56 CALL                             R5 0 1
       57 MOVE                             R4 R5
       58 NEWTABLE                         R5 0 0
       60 GETUPVAL                         R6 8
       61 GETTABLEKS                       R6 R6 K15 ["LocalPlayer"]
       63 JUMPIFNOT                        R6 ; [+17]
       64 GETUPVAL                         R6 8
       65 GETTABLEKS                       R6 R6 K15 ["LocalPlayer"]
       67 GETTABLEKS                       R6 R6 K16 ["Character"]
       69 JUMPIFNOT                        R6 ; [+11]
       70 GETUPVAL                         R8 8
       71 GETTABLEKS                       R8 R8 K15 ["LocalPlayer"]
       73 GETTABLEKS                       R8 R8 K16 ["Character"]
       75 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       77 MOVE                             R7 R5
       78 GETIMPORT                        R6 K13 [table.insert]
       80 CALL                             R6 2 0
       81 JUMPIF                           R3 ; [+10]
       82 GETUPVAL                         R6 9
       83 CALL                             R6 0 1
       84 JUMPIFNOT                        R6 ; [+7]
       85 GETUPVAL                         R8 6
       86 FASTCALL2                        TABLE_INSERT R5 R8 ; [+4]
       88 MOVE                             R7 R5
       89 GETIMPORT                        R6 K13 [table.insert]
       91 CALL                             R6 2 0
       92 SETTABLEKS                       R5 R4 K17 ["ExcludeInstances"]
       94 GETUPVAL                         R7 1
       95 GETUPVAL                         R8 2
       96 GETTABLEKS                       R8 R8 K4 ["BrushSettings"]
       98 GETTABLE                         R6 R7 R8
       99 GETUPVAL                         R7 3
      100 GETTABLEKS                       R7 R7 K18 ["IgnoreWater"]
      102 GETTABLE                         R5 R6 R7
      103 SETTABLEKS                       R5 R4 K18 ["IgnoreWater"]
      105 LOADB                            R5 1
      106 SETTABLEKS                       R5 R4 K19 ["BruteForceAllSlow"]
      108 GETUPVAL                         R5 7
      109 MOVE                             R7 R1
      110 GETUPVAL                         R9 10
      111 GETTABLEKS                       R9 R9 K20 ["RayLength"]
      113 MUL                              R8 R2 R9
      114 MOVE                             R9 R4
      115 NAMECALL                         R5 R5 K21 ["Raycast"]
      117 CALL                             R5 4 1
      118 GETUPVAL                         R6 11
      119 NAMECALL                         R6 R6 K22 ["IsMouseDown"]
      121 CALL                             R6 1 1
      122 JUMPIFNOT                        R6 ; [+106]
      123 GETUPVAL                         R6 9
      124 CALL                             R6 0 1
      125 JUMPIFNOT                        R6 ; [+103]
      126 JUMPIFNOT                        R5 ; [+3]
      127 GETTABLEKS                       R6 R5 K1 ["Position"]
      129 JUMP                             ; [+3]
      130 GETUPVAL                         R6 12
      131 GETTABLEKS                       R6 R6 K1 ["Position"]
      133 GETUPVAL                         R9 1
      134 GETUPVAL                         R10 2
      135 GETTABLEKS                       R10 R10 K4 ["BrushSettings"]
      137 GETTABLE                         R8 R9 R10
      138 GETUPVAL                         R9 3
      139 GETTABLEKS                       R9 R9 K5 ["IgnoreParts"]
      141 GETTABLE                         R7 R8 R9
      142 JUMPIF                           R7 ; [+3]
      143 GETUPVAL                         R7 13
      144 GETTABLEKS                       R6 R7 K23 ["current"]
      146 GETUPVAL                         R8 14
      147 GETTABLEKS                       R8 R8 K24 ["CachePoint"]
      149 SUB                              R7 R6 R8
      150 GETTABLEKS                       R8 R7 K25 ["magnitude"]
      152 GETUPVAL                         R9 14
      153 GETTABLEKS                       R9 R9 K26 ["CacheID"]
      155 GETUPVAL                         R11 15
      156 CALL                             R11 0 1
      157 GETUPVAL                         R12 10
      158 GETTABLEKS                       R12 R12 K27 ["TerrainCacheUpdateThreshold"]
      160 MUL                              R10 R11 R12
      161 JUMPIFLT                         R10 R8 ; [+2]
      163 JUMPIF                           R9 ; [+18]
      164 GETUPVAL                         R10 7
      165 GETUPVAL                         R13 14
      166 GETTABLEKS                       R13 R13 K26 ["CacheID"]
      168 ORK                              R12 R13 K28 [""]
      169 MOVE                             R13 R6
      170 GETUPVAL                         R14 15
      171 CALL                             R14 0 -1
      172 NAMECALL                         R10 R10 K29 ["CacheCurrentTerrain"]
      174 CALL                             R10 -1 1
      175 MOVE                             R9 R10
      176 GETUPVAL                         R10 16
      177 NEWCLOSURE                       R11 P0
      178 CAPTURE                          UPVAL U17
      179 CAPTURE                          REF R9
      180 CAPTURE                          REF R6
      181 CALL                             R10 1 0
      182 GETUPVAL                         R12 1
      183 GETUPVAL                         R13 2
      184 GETTABLEKS                       R13 R13 K4 ["BrushSettings"]
      186 GETTABLE                         R11 R12 R13
      187 GETUPVAL                         R12 3
      188 GETTABLEKS                       R12 R12 K5 ["IgnoreParts"]
      190 GETTABLE                         R10 R11 R12
      191 JUMPIF                           R10 ; [+24]
      192 GETUPVAL                         R10 7
      193 MOVE                             R12 R9
      194 MOVE                             R13 R1
      195 GETUPVAL                         R15 10
      196 GETTABLEKS                       R15 R15 K20 ["RayLength"]
      198 MUL                              R14 R2 R15
      199 LOADB                            R15 1
      200 NAMECALL                         R10 R10 K30 ["RaycastCachedTerrain"]
      202 CALL                             R10 5 1
      203 JUMPIFNOT                        R5 ; [+9]
      204 JUMPIFNOT                        R10 ; [+8]
      205 GETTABLEKS                       R11 R10 K31 ["Distance"]
      207 GETTABLEKS                       R12 R5 K31 ["Distance"]
      209 JUMPIFNOTLT                      R11 R12 ; [+18]
      211 MOVE                             R5 R10
      212 JUMP                             ; [+15]
      213 JUMPIFNOT                        R10 ; [+14]
      214 MOVE                             R5 R10
      215 JUMP                             ; [+12]
      216 GETUPVAL                         R10 7
      217 MOVE                             R12 R9
      218 MOVE                             R13 R1
      219 GETUPVAL                         R15 10
      220 GETTABLEKS                       R15 R15 K20 ["RayLength"]
      222 MUL                              R14 R2 R15
      223 LOADB                            R15 1
      224 NAMECALL                         R10 R10 K30 ["RaycastCachedTerrain"]
      226 CALL                             R10 5 1
      227 MOVE                             R5 R10
      228 CLOSEUPVALS                      R6
      229 JUMPIFNOT                        R5 ; [+40]
      230 DUPTABLE                         R6 K35 [{"Distance", "Instance", "Material", "Normal", "Position"}]
      231 GETTABLEKS                       R8 R5 K1 ["Position"]
      233 SUB                              R7 R8 R1
      234 GETTABLEKS                       R7 R7 K36 ["Magnitude"]
      236 SETTABLEKS                       R7 R6 K31 ["Distance"]
      238 GETTABLEKS                       R7 R5 K32 ["Instance"]
      240 SETTABLEKS                       R7 R6 K32 ["Instance"]
      242 GETTABLEKS                       R7 R5 K33 ["Material"]
      244 SETTABLEKS                       R7 R6 K33 ["Material"]
      246 GETTABLEKS                       R7 R5 K34 ["Normal"]
      248 SETTABLEKS                       R7 R6 K34 ["Normal"]
      250 GETTABLEKS                       R7 R5 K1 ["Position"]
      252 SETTABLEKS                       R7 R6 K1 ["Position"]
      254 MOVE                             R5 R6
      255 GETUPVAL                         R6 18
      256 GETTABLEKS                       R6 R6 K23 ["current"]
      258 GETUPVAL                         R7 19
      259 GETTABLEKS                       R7 R7 K37 ["Pending"]
      261 JUMPIFNOTEQ                      R6 R7 ; [+74]
      263 GETUPVAL                         R6 18
      264 GETUPVAL                         R7 19
      265 GETTABLEKS                       R7 R7 K38 ["Active"]
      267 SETTABLEKS                       R7 R6 K23 ["current"]
      269 JUMP                             ; [+66]
      270 GETUPVAL                         R6 18
      271 GETTABLEKS                       R6 R6 K23 ["current"]
      273 JUMPIFNOTEQKS                    R6 K38 ["Active"] ; [+7]
      275 DUPTABLE                         R6 K43 [{["Distance"] = -1, ["Instance"] = , ["Material"], ["Normal"] = {0, 1, 0}, ["Position"] = {0, 0, 0}}]
      276 GETIMPORT                        R7 K46 [Enum.Material.Air]
      278 SETTABLEKS                       R7 R6 K33 ["Material"]
      280 RETURN                           R6 1
      281 GETUPVAL                         R6 20
      282 CALL                             R6 0 1
      283 GETUPVAL                         R7 21
      284 MOVE                             R8 R1
      285 MOVE                             R9 R2
      286 LOADK                            R10 K42 [{0, 0, 0}]
      287 LOADK                            R11 K41 [{0, 1, 0}]
      288 CALL                             R7 4 2
      289 JUMPIFNOT                        R7 ; [+16]
      290 JUMPIFNOT                        R8 ; [+15]
      291 LOADN                            R9 0
      292 JUMPIFNOTLE                      R9 R8 ; [+13]
      294 DUPTABLE                         R9 K47 [{"Distance", "Normal", "Position"}]
      295 SUB                              R10 R7 R1
      296 GETTABLEKS                       R10 R10 K36 ["Magnitude"]
      298 SETTABLEKS                       R10 R9 K31 ["Distance"]
      300 SETTABLEKS                       R6 R9 K34 ["Normal"]
      302 SETTABLEKS                       R7 R9 K1 ["Position"]
      304 MOVE                             R5 R9
      305 JUMP                             ; [+16]
      306 GETUPVAL                         R11 10
      307 GETTABLEKS                       R11 R11 K20 ["RayLength"]
      309 MUL                              R10 R2 R11
      310 ADD                              R9 R1 R10
      311 DUPTABLE                         R10 K47 [{"Distance", "Normal", "Position"}]
      312 SUB                              R11 R9 R1
      313 GETTABLEKS                       R11 R11 K36 ["Magnitude"]
      315 SETTABLEKS                       R11 R10 K31 ["Distance"]
      317 SETTABLEKS                       R6 R10 K34 ["Normal"]
      319 SETTABLEKS                       R9 R10 K1 ["Position"]
      321 MOVE                             R5 R10
      322 GETUPVAL                         R9 18
      323 GETTABLEKS                       R9 R9 K23 ["current"]
      325 GETUPVAL                         R10 19
      326 GETTABLEKS                       R10 R10 K37 ["Pending"]
      328 JUMPIFNOTEQ                      R9 R10 ; [+7]
      330 GETUPVAL                         R9 18
      331 GETUPVAL                         R10 19
      332 GETTABLEKS                       R10 R10 K48 ["Inactive"]
      334 SETTABLEKS                       R10 R9 K23 ["current"]
      336 GETUPVAL                         R6 22
      337 GETUPVAL                         R7 1
      338 GETUPVAL                         R9 11
      339 NAMECALL                         R9 R9 K22 ["IsMouseDown"]
      341 CALL                             R9 1 1
      342 JUMPIFNOT                        R9 ; [+2]
      343 GETUPVAL                         R8 23
      344 JUMP                             ; [+10]
      345 GETIMPORT                        R8 K51 [CFrame.lookAt]
      347 GETTABLEKS                       R9 R5 K1 ["Position"]
      349 GETTABLEKS                       R11 R5 K1 ["Position"]
      351 GETUPVAL                         R12 20
      352 CALL                             R12 0 1
      353 ADD                              R10 R11 R12
      354 CALL                             R8 2 1
      355 GETUPVAL                         R9 0
      356 GETUPVAL                         R10 24
      357 CALL                             R6 4 1
      358 JUMPIFNOT                        R6 ; [+1]
      359 MOVE                             R5 R6
      360 GETUPVAL                         R9 1
      361 GETUPVAL                         R10 2
      362 GETTABLEKS                       R10 R10 K4 ["BrushSettings"]
      364 GETTABLE                         R8 R9 R10
      365 GETUPVAL                         R9 3
      366 GETTABLEKS                       R9 R9 K52 ["Snapping"]
      368 GETTABLE                         R7 R8 R9
      369 GETUPVAL                         R8 25
      370 GETIMPORT                        R9 K54 [table.clone]
      372 MOVE                             R10 R5
      373 CALL                             R9 1 -1
      374 CALL                             R8 -1 0
      375 JUMPIFEQKNIL                     R7 ; [+45]
      377 GETUPVAL                         R8 26
      378 GETTABLEKS                       R8 R8 K55 ["Off"]
      380 JUMPIFEQ                         R7 R8 ; [+40]
      382 GETUPVAL                         R8 27
      383 GETTABLEKS                       R9 R5 K1 ["Position"]
      385 CALL                             R8 1 1
      386 GETUPVAL                         R11 1
      387 GETUPVAL                         R12 2
      388 GETTABLEKS                       R12 R12 K4 ["BrushSettings"]
      390 GETTABLE                         R10 R11 R12
      391 GETUPVAL                         R11 3
      392 GETTABLEKS                       R11 R11 K56 ["FixedYPlane"]
      394 GETTABLE                         R9 R10 R11
      395 JUMPIFNOT                        R9 ; [+18]
      396 GETTABLEKS                       R10 R8 K57 ["X"]
      398 GETUPVAL                         R13 1
      399 GETUPVAL                         R14 2
      400 GETTABLEKS                       R14 R14 K4 ["BrushSettings"]
      402 GETTABLE                         R12 R13 R14
      403 GETUPVAL                         R13 3
      404 GETTABLEKS                       R13 R13 K58 ["FixedYPlanePosition"]
      406 GETTABLE                         R11 R12 R13
      407 GETTABLEKS                       R12 R8 K59 ["Z"]
      409 FASTCALL                         VECTOR ; [+2]
      410 GETIMPORT                        R9 K61 [Vector3.new]
      412 CALL                             R9 3 1
      413 MOVE                             R8 R9
      414 SUB                              R9 R8 R1
      415 GETTABLEKS                       R9 R9 K36 ["Magnitude"]
      417 SETTABLEKS                       R9 R5 K31 ["Distance"]
      419 SETTABLEKS                       R8 R5 K1 ["Position"]
      421 GETUPVAL                         R8 13
      422 GETTABLEKS                       R9 R5 K1 ["Position"]
      424 SETTABLEKS                       R9 R8 K23 ["current"]
      426 RETURN                           R5 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["CacheID"]
        2 JUMPIFNOT                        R1 ; [+1]
        3 RETURN                           R0 1
        4 DUPTABLE                         R1 K2 [{"CacheID", "CachePoint"}]
        5 GETUPVAL                         R2 0
        6 LOADK                            R4 K3 [""]
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K4 ["Position"]
       10 GETUPVAL                         R6 2
       11 CALL                             R6 0 -1
       12 NAMECALL                         R2 R2 K5 ["CacheCurrentTerrain"]
       14 CALL                             R2 -1 1
       15 SETTABLEKS                       R2 R1 K0 ["CacheID"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K4 ["Position"]
       20 SETTABLEKS                       R2 R1 K1 ["CachePoint"]
       22 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+12]
        3 GETUPVAL                         R0 1
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 5
       10 GETUPVAL                         R1 6
       11 GETTABLEKS                       R1 R1 K0 ["Pending"]
       13 SETTABLEKS                       R1 R0 K1 ["current"]
       15 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CacheID"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["CacheID"]
        8 NAMECALL                         R0 R0 K1 ["ClearCachedTerrain"]
       10 CALL                             R0 2 0
       11 GETUPVAL                         R0 2
       12 DUPTABLE                         R1 K4 [{["CachePoint"] = {0, 0, 0}}]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 LOADNIL                          R1
       16 SETTABLEKS                       R1 R0 K5 ["current"]
       18 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["isMouseMoveReserved"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+9]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R2 0
        8 NAMECALL                         R2 R2 K1 ["IsMouseDown"]
       10 CALL                             R2 1 -1
       11 CALL                             R1 -1 -1
       12 CALL                             R0 -1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R0 3
       15 JUMPIF                           R0 ; [+3]
       16 GETUPVAL                         R0 4
       17 LOADB                            R1 1
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TerrainRaycast"]
        2 NAMECALL                         R0 R0 K1 ["UnbindFromRenderStep"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 NAMECALL                         R2 R2 K0 ["IsMouseDown"]
        5 CALL                             R2 1 -1
        6 CALL                             R1 -1 -1
        7 CALL                             R0 -1 0
        8 GETUPVAL                         R0 3
        9 LOADK                            R2 K1 ["TerrainRaycast"]
       10 LOADN                            R3 1
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          UPVAL U5
       17 NAMECALL                         R0 R0 K2 ["BindToRenderStep"]
       19 CALL                             R0 4 0
       20 DUPCLOSURE                       R0 K3 [PROTO_12]
       21 CAPTURE                          UPVAL U3
       22 RETURN                           R0 1

PROTO_14:
        0 GETUPVAL                         R3 0
        1 NAMECALL                         R3 R3 K0 ["use"]
        3 CALL                             R3 1 1
        4 NAMECALL                         R4 R3 K1 ["getMouse"]
        6 CALL                             R4 1 1
        7 GETUPVAL                         R5 1
        8 DUPTABLE                         R6 K7 [{["Distance"], ["Normal"] = {0, 1, 0}, ["Position"] = {0, 0, 0}}]
        9 GETTABLEKS                       R7 R4 K8 ["Origin"]
       11 GETTABLEKS                       R7 R7 K5 ["Position"]
       13 GETTABLEKS                       R7 R7 K9 ["Magnitude"]
       15 SETTABLEKS                       R7 R6 K2 ["Distance"]
       17 CALL                             R5 1 2
       18 GETUPVAL                         R7 1
       19 DUPTABLE                         R8 K7 [{["Distance"], ["Normal"] = {0, 1, 0}, ["Position"] = {0, 0, 0}}]
       20 GETTABLEKS                       R9 R4 K8 ["Origin"]
       22 GETTABLEKS                       R9 R9 K5 ["Position"]
       24 GETTABLEKS                       R9 R9 K9 ["Magnitude"]
       26 SETTABLEKS                       R9 R8 K2 ["Distance"]
       28 CALL                             R7 1 2
       29 GETUPVAL                         R9 1
       30 GETIMPORT                        R10 K12 [CFrame.lookAt]
       32 GETTABLEKS                       R11 R5 K5 ["Position"]
       34 GETTABLEKS                       R13 R5 K5 ["Position"]
       36 LOADK                            R14 K4 [{0, 1, 0}]
       37 ADD                              R12 R13 R14
       38 CALL                             R10 2 -1
       39 CALL                             R9 -1 2
       40 GETUPVAL                         R11 2
       41 NEWCLOSURE                       R12 P0
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R5
       44 CAPTURE                          UPVAL U3
       45 CAPTURE                          VAL R10
       46 NEWTABLE                         R13 0 2
       48 MOVE                             R14 R0
       49 MOVE                             R15 R5
       50 SETLIST                          R13 R14 2 [1]
       52 CALL                             R11 2 0
       53 GETUPVAL                         R11 1
       54 DUPTABLE                         R12 K16 [{["CacheID"] = , ["CachePoint"] = {0, 0, 0}}]
       55 CALL                             R11 1 2
       56 GETUPVAL                         R13 1
       57 NAMECALL                         R14 R3 K17 ["isMouseMoveReserved"]
       59 CALL                             R14 1 -1
       60 CALL                             R13 -1 2
       61 GETUPVAL                         R15 4
       62 LOADNIL                          R16
       63 CALL                             R15 1 1
       64 GETUPVAL                         R16 4
       65 LOADK                            R17 K6 [{0, 0, 0}]
       66 CALL                             R16 1 1
       67 GETUPVAL                         R17 5
       68 CALL                             R17 0 1
       69 GETUPVAL                         R18 6
       70 MOVE                             R19 R17
       71 CALL                             R18 1 1
       72 GETUPVAL                         R20 7
       73 GETTABLEKS                       R20 R20 K18 ["MaterialSettings"]
       75 GETTABLE                         R19 R1 R20
       76 GETUPVAL                         R20 8
       77 NEWCLOSURE                       R21 P1
       78 CAPTURE                          VAL R1
       79 CAPTURE                          UPVAL U7
       80 CAPTURE                          UPVAL U9
       81 CAPTURE                          UPVAL U10
       82 NEWTABLE                         R22 0 1
       84 GETUPVAL                         R25 7
       85 GETTABLEKS                       R25 R25 K19 ["BrushSettings"]
       87 GETTABLE                         R24 R1 R25
       88 GETUPVAL                         R25 9
       89 GETTABLEKS                       R25 R25 K20 ["BrushSize"]
       91 GETTABLE                         R23 R24 R25
       92 SETLIST                          R22 R23 1 [1]
       94 CALL                             R20 2 1
       95 GETUPVAL                         R21 8
       96 NEWCLOSURE                       R22 P2
       97 CAPTURE                          VAL R0
       98 CAPTURE                          UPVAL U11
       99 CAPTURE                          VAL R1
      100 CAPTURE                          UPVAL U7
      101 CAPTURE                          UPVAL U9
      102 CAPTURE                          VAL R19
      103 CAPTURE                          UPVAL U12
      104 CAPTURE                          UPVAL U13
      105 NEWTABLE                         R23 0 4
      107 GETUPVAL                         R26 7
      108 GETTABLEKS                       R26 R26 K19 ["BrushSettings"]
      110 GETTABLE                         R25 R1 R26
      111 GETUPVAL                         R26 9
      112 GETTABLEKS                       R26 R26 K21 ["TemporarySmooth"]
      114 GETTABLE                         R24 R25 R26
      115 GETUPVAL                         R27 7
      116 GETTABLEKS                       R27 R27 K19 ["BrushSettings"]
      118 GETTABLE                         R26 R1 R27
      119 GETUPVAL                         R27 9
      120 GETTABLEKS                       R27 R27 K22 ["PlaneLock"]
      122 GETTABLE                         R25 R26 R27
      123 JUMPIFNOT                        R19 ; [+5]
      124 GETUPVAL                         R27 12
      125 GETTABLEKS                       R27 R27 K23 ["TargetMaterial"]
      127 GETTABLE                         R26 R19 R27
      128 JUMP                             ; [+1]
      129 LOADB                            R26 1
      130 MOVE                             R27 R0
      131 SETLIST                          R23 R24 4 [1]
      133 CALL                             R21 2 1
      134 GETUPVAL                         R22 8
      135 NEWCLOSURE                       R23 P3
      136 CAPTURE                          VAL R1
      137 CAPTURE                          UPVAL U7
      138 CAPTURE                          UPVAL U9
      139 CAPTURE                          UPVAL U10
      140 CAPTURE                          UPVAL U14
      141 CAPTURE                          UPVAL U15
      142 CAPTURE                          VAL R16
      143 CAPTURE                          UPVAL U16
      144 NEWTABLE                         R24 0 1
      146 MOVE                             R25 R1
      147 SETLIST                          R24 R25 1 [1]
      149 CALL                             R22 2 1
      150 GETUPVAL                         R23 8
      151 NEWCLOSURE                       R24 P4
      152 CAPTURE                          UPVAL U7
      153 CAPTURE                          UPVAL U9
      154 CAPTURE                          VAL R22
      155 CAPTURE                          VAL R6
      156 CAPTURE                          VAL R2
      157 NEWTABLE                         R25 0 2
      159 MOVE                             R26 R2
      160 MOVE                             R27 R22
      161 SETLIST                          R25 R26 2 [1]
      163 CALL                             R23 2 1
      164 GETUPVAL                         R24 8
      165 NEWCLOSURE                       R25 P5
      166 CAPTURE                          VAL R4
      167 CAPTURE                          VAL R1
      168 CAPTURE                          UPVAL U7
      169 CAPTURE                          UPVAL U9
      170 CAPTURE                          UPVAL U17
      171 CAPTURE                          VAL R18
      172 CAPTURE                          VAL R17
      173 CAPTURE                          UPVAL U18
      174 CAPTURE                          UPVAL U19
      175 CAPTURE                          VAL R21
      176 CAPTURE                          UPVAL U10
      177 CAPTURE                          VAL R3
      178 CAPTURE                          VAL R5
      179 CAPTURE                          VAL R16
      180 CAPTURE                          VAL R11
      181 CAPTURE                          VAL R20
      182 CAPTURE                          VAL R12
      183 CAPTURE                          UPVAL U20
      184 CAPTURE                          VAL R15
      185 CAPTURE                          UPVAL U21
      186 CAPTURE                          UPVAL U3
      187 CAPTURE                          UPVAL U22
      188 CAPTURE                          UPVAL U23
      189 CAPTURE                          VAL R9
      190 CAPTURE                          VAL R0
      191 CAPTURE                          VAL R8
      192 CAPTURE                          UPVAL U24
      193 CAPTURE                          UPVAL U25
      194 NEWTABLE                         R26 0 13
      196 NAMECALL                         R28 R3 K24 ["IsMouseDown"]
      198 CALL                             R28 1 1
      199 JUMPIFNOT                        R28 ; [+2]
      200 MOVE                             R27 R9
      201 JUMP                             ; [+1]
      202 LOADB                            R27 1
      203 MOVE                             R28 R11
      204 MOVE                             R29 R20
      205 MOVE                             R30 R21
      206 MOVE                             R31 R18
      207 GETUPVAL                         R34 7
      208 GETTABLEKS                       R34 R34 K19 ["BrushSettings"]
      210 GETTABLE                         R33 R1 R34
      211 GETUPVAL                         R34 9
      212 GETTABLEKS                       R34 R34 K25 ["IgnoreParts"]
      214 GETTABLE                         R32 R33 R34
      215 GETUPVAL                         R35 7
      216 GETTABLEKS                       R35 R35 K19 ["BrushSettings"]
      218 GETTABLE                         R34 R1 R35
      219 GETUPVAL                         R35 9
      220 GETTABLEKS                       R35 R35 K26 ["IgnoreWater"]
      222 GETTABLE                         R33 R34 R35
      223 GETUPVAL                         R36 7
      224 GETTABLEKS                       R36 R36 K19 ["BrushSettings"]
      226 GETTABLE                         R35 R1 R36
      227 GETUPVAL                         R36 9
      228 GETTABLEKS                       R36 R36 K27 ["Snapping"]
      230 GETTABLE                         R34 R35 R36
      231 GETUPVAL                         R37 7
      232 GETTABLEKS                       R37 R37 K19 ["BrushSettings"]
      234 GETTABLE                         R36 R1 R37
      235 GETUPVAL                         R37 9
      236 GETTABLEKS                       R37 R37 K28 ["FixedYPlane"]
      238 GETTABLE                         R35 R36 R37
      239 GETUPVAL                         R38 7
      240 GETTABLEKS                       R38 R38 K19 ["BrushSettings"]
      242 GETTABLE                         R37 R1 R38
      243 GETUPVAL                         R38 9
      244 GETTABLEKS                       R38 R38 K29 ["FixedYPlanePosition"]
      246 GETTABLE                         R36 R37 R38
      247 GETUPVAL                         R39 7
      248 GETTABLEKS                       R39 R39 K19 ["BrushSettings"]
      250 GETTABLE                         R38 R1 R39
      251 GETUPVAL                         R39 9
      252 GETTABLEKS                       R39 R39 K30 ["PlaneTransform"]
      254 GETTABLE                         R37 R38 R39
      255 GETUPVAL                         R40 7
      256 GETTABLEKS                       R40 R40 K19 ["BrushSettings"]
      258 GETTABLE                         R39 R1 R40
      259 GETUPVAL                         R40 9
      260 GETTABLEKS                       R40 R40 K22 ["PlaneLock"]
      262 GETTABLE                         R38 R39 R40
      263 MOVE                             R39 R0
      264 SETLIST                          R26 R27 13 [1]
      266 CALL                             R24 2 1
      267 GETUPVAL                         R25 26
      268 GETTABLEKS                       R26 R4 K31 ["Button1Down"]
      270 NEWCLOSURE                       R27 P6
      271 CAPTURE                          VAL R21
      272 CAPTURE                          VAL R12
      273 CAPTURE                          UPVAL U18
      274 CAPTURE                          VAL R5
      275 CAPTURE                          VAL R20
      276 CAPTURE                          VAL R15
      277 CAPTURE                          UPVAL U21
      278 NEWTABLE                         R28 0 1
      280 MOVE                             R29 R5
      281 SETLIST                          R28 R29 1 [1]
      283 CALL                             R25 3 0
      284 GETUPVAL                         R25 26
      285 GETTABLEKS                       R26 R4 K32 ["Button1Up"]
      287 NEWCLOSURE                       R27 P7
      288 CAPTURE                          VAL R11
      289 CAPTURE                          UPVAL U18
      290 CAPTURE                          VAL R12
      291 CAPTURE                          VAL R15
      292 NEWTABLE                         R28 0 1
      294 MOVE                             R29 R11
      295 SETLIST                          R28 R29 1 [1]
      297 CALL                             R25 3 0
      298 GETUPVAL                         R25 26
      299 GETTABLEKS                       R26 R3 K33 ["MouseMoveAction"]
      301 NEWCLOSURE                       R27 P8
      302 CAPTURE                          VAL R13
      303 CAPTURE                          VAL R14
      304 NEWTABLE                         R28 0 1
      306 MOVE                             R29 R13
      307 SETLIST                          R28 R29 1 [1]
      309 CALL                             R25 3 0
      310 GETUPVAL                         R25 2
      311 NEWCLOSURE                       R26 P9
      312 CAPTURE                          VAL R23
      313 CAPTURE                          VAL R24
      314 CAPTURE                          VAL R3
      315 CAPTURE                          UPVAL U27
      316 CAPTURE                          VAL R13
      317 CAPTURE                          VAL R14
      318 NEWTABLE                         R27 0 4
      320 MOVE                             R28 R24
      321 MOVE                             R29 R23
      322 MOVE                             R30 R13
      323 MOVE                             R31 R3
      324 SETLIST                          R27 R28 4 [1]
      326 CALL                             R25 2 0
      327 MOVE                             R25 R5
      328 MOVE                             R26 R7
      329 GETTABLEKS                       R27 R16 K34 ["current"]
      331 RETURN                           R25 3

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["useCallback"]
       23 GETTABLEKS                       R4 R2 K10 ["useEffect"]
       25 GETTABLEKS                       R5 R2 K11 ["useRef"]
       27 GETTABLEKS                       R6 R2 K12 ["useState"]
       29 GETIMPORT                        R7 K5 [require]
       31 GETTABLEKS                       R8 R0 K13 ["Src"]
       33 GETTABLEKS                       R8 R8 K14 ["Controllers"]
       35 GETTABLEKS                       R8 R8 K15 ["ShortcutController"]
       37 CALL                             R7 1 1
       38 GETIMPORT                        R8 K5 [require]
       40 GETTABLEKS                       R9 R0 K13 ["Src"]
       42 GETTABLEKS                       R9 R9 K16 ["Hooks"]
       44 GETTABLEKS                       R9 R9 K17 ["useEventConnection"]
       46 CALL                             R8 1 1
       47 GETIMPORT                        R9 K5 [require]
       49 GETTABLEKS                       R10 R0 K13 ["Src"]
       51 GETTABLEKS                       R10 R10 K16 ["Hooks"]
       53 GETTABLEKS                       R10 R10 K18 ["useIgnorePartsRaycastParams"]
       55 CALL                             R9 1 1
       56 GETIMPORT                        R10 K5 [require]
       58 GETTABLEKS                       R11 R0 K13 ["Src"]
       60 GETTABLEKS                       R11 R11 K16 ["Hooks"]
       62 GETTABLEKS                       R11 R11 K19 ["useTerrain"]
       64 CALL                             R10 1 1
       65 GETIMPORT                        R11 K5 [require]
       67 GETTABLEKS                       R12 R0 K13 ["Src"]
       69 GETTABLEKS                       R12 R12 K20 ["Resources"]
       71 GETTABLEKS                       R12 R12 K21 ["Constants"]
       73 CALL                             R11 1 1
       74 GETIMPORT                        R12 K5 [require]
       76 GETTABLEKS                       R13 R0 K13 ["Src"]
       78 GETTABLEKS                       R13 R13 K22 ["Util"]
       80 GETTABLEKS                       R13 R13 K23 ["ApplyPlaneLock"]
       82 CALL                             R12 1 1
       83 GETIMPORT                        R13 K5 [require]
       85 GETTABLEKS                       R14 R0 K13 ["Src"]
       87 GETTABLEKS                       R14 R14 K22 ["Util"]
       89 GETTABLEKS                       R14 R14 K24 ["ConvertForPivot"]
       91 CALL                             R13 1 1
       92 GETIMPORT                        R14 K5 [require]
       94 GETTABLEKS                       R15 R0 K13 ["Src"]
       96 GETTABLEKS                       R15 R15 K22 ["Util"]
       98 GETTABLEKS                       R15 R15 K25 ["getCameraLookPlane"]
      100 CALL                             R14 1 1
      101 GETIMPORT                        R15 K5 [require]
      103 GETTABLEKS                       R16 R0 K13 ["Src"]
      105 GETTABLEKS                       R16 R16 K22 ["Util"]
      107 GETTABLEKS                       R16 R16 K26 ["getPlaneIntersection"]
      109 CALL                             R15 1 1
      110 GETIMPORT                        R16 K5 [require]
      112 GETTABLEKS                       R17 R0 K13 ["Src"]
      114 GETTABLEKS                       R17 R17 K22 ["Util"]
      116 GETTABLEKS                       R17 R17 K27 ["getSnappedToVoxel"]
      118 CALL                             R16 1 1
      119 GETIMPORT                        R17 K29 [game]
      121 LOADK                            R19 K30 ["CoreGui"]
      122 NAMECALL                         R17 R17 K31 ["GetService"]
      124 CALL                             R17 2 1
      125 GETIMPORT                        R18 K29 [game]
      127 LOADK                            R20 K32 ["Players"]
      128 NAMECALL                         R18 R18 K31 ["GetService"]
      130 CALL                             R18 2 1
      131 GETIMPORT                        R19 K29 [game]
      133 LOADK                            R21 K33 ["RunService"]
      134 NAMECALL                         R19 R19 K31 ["GetService"]
      136 CALL                             R19 2 1
      137 GETIMPORT                        R20 K29 [game]
      139 LOADK                            R22 K34 ["Workspace"]
      140 NAMECALL                         R20 R20 K31 ["GetService"]
      142 CALL                             R20 2 1
      143 GETIMPORT                        R21 K5 [require]
      145 GETTABLEKS                       R22 R0 K13 ["Src"]
      147 GETTABLEKS                       R22 R22 K35 ["Types"]
      149 CALL                             R21 1 1
      150 GETTABLEKS                       R22 R21 K36 ["BrushSettings"]
      152 GETTABLEKS                       R23 R21 K37 ["BrushShape"]
      154 GETTABLEKS                       R24 R21 K38 ["Category"]
      156 GETTABLEKS                       R25 R21 K39 ["MaterialSettings"]
      158 GETTABLEKS                       R26 R21 K40 ["PlaneLock"]
      160 GETTABLEKS                       R27 R21 K41 ["RaycastType"]
      162 GETTABLEKS                       R28 R21 K42 ["Snapping"]
      164 GETTABLEKS                       R29 R21 K43 ["Tool"]
      166 GETIMPORT                        R30 K5 [require]
      168 GETTABLEKS                       R31 R0 K13 ["Src"]
      170 GETTABLEKS                       R31 R31 K44 ["Flags"]
      172 GETTABLEKS                       R31 R31 K45 ["getFFlagTerrainEditorIgnorePartsUnderTerrain"]
      174 CALL                             R30 1 1
      175 DUPCLOSURE                       R31 K46 [PROTO_14]
      176 CAPTURE                          VAL R7
      177 CAPTURE                          VAL R6
      178 CAPTURE                          VAL R4
      179 CAPTURE                          VAL R14
      180 CAPTURE                          VAL R5
      181 CAPTURE                          VAL R10
      182 CAPTURE                          VAL R9
      183 CAPTURE                          VAL R24
      184 CAPTURE                          VAL R3
      185 CAPTURE                          VAL R22
      186 CAPTURE                          VAL R11
      187 CAPTURE                          VAL R29
      188 CAPTURE                          VAL R25
      189 CAPTURE                          VAL R26
      190 CAPTURE                          VAL R23
      191 CAPTURE                          VAL R13
      192 CAPTURE                          VAL R17
      193 CAPTURE                          VAL R30
      194 CAPTURE                          VAL R20
      195 CAPTURE                          VAL R18
      196 CAPTURE                          VAL R1
      197 CAPTURE                          VAL R27
      198 CAPTURE                          VAL R15
      199 CAPTURE                          VAL R12
      200 CAPTURE                          VAL R28
      201 CAPTURE                          VAL R16
      202 CAPTURE                          VAL R8
      203 CAPTURE                          VAL R19
      204 RETURN                           R31 1
