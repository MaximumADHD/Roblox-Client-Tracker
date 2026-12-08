PROTO_0:
        0 GETIMPORT                        R4 K2 [Instance.new]
        2 LOADK                            R5 K3 ["Motor6D"]
        3 CALL                             R4 1 1
        4 SETTABLEKS                       R0 R4 K4 ["Part0"]
        6 SETTABLEKS                       R1 R4 K5 ["Part1"]
        8 SETTABLEKS                       R2 R4 K6 ["C0"]
       10 SETTABLEKS                       R3 R4 K7 ["C1"]
       12 SETTABLEKS                       R0 R4 K8 ["Parent"]
       14 RETURN                           R4 1

PROTO_1:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Model"]
        3 CALL                             R0 1 1
        4 LOADK                            R1 K4 ["R6"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 GETIMPORT                        R1 K2 [Instance.new]
        9 LOADK                            R2 K6 ["Part"]
       10 CALL                             R1 1 1
       11 LOADK                            R2 K7 ["HumanoidRootPart"]
       12 SETTABLEKS                       R2 R1 K5 ["Name"]
       14 LOADB                            R2 1
       15 SETTABLEKS                       R2 R1 K8 ["CanCollide"]
       17 LOADN                            R2 1
       18 SETTABLEKS                       R2 R1 K9 ["Transparency"]
       20 LOADK                            R2 K10 [{2, 2, 1}]
       21 SETTABLEKS                       R2 R1 K11 ["Size"]
       23 GETIMPORT                        R2 K13 [CFrame.new]
       25 LOADN                            R3 0
       26 LOADK                            R4 K14 [5.2]
       27 LOADK                            R5 K15 [4.5]
       28 CALL                             R2 3 1
       29 SETTABLEKS                       R2 R1 K12 ["CFrame"]
       31 GETIMPORT                        R2 K19 [Enum.SurfaceType.Smooth]
       33 SETTABLEKS                       R2 R1 K20 ["BottomSurface"]
       35 GETIMPORT                        R2 K19 [Enum.SurfaceType.Smooth]
       37 SETTABLEKS                       R2 R1 K21 ["TopSurface"]
       39 SETTABLEKS                       R0 R1 K22 ["Parent"]
       41 SETTABLEKS                       R1 R0 K23 ["PrimaryPart"]
       43 GETIMPORT                        R2 K2 [Instance.new]
       45 LOADK                            R3 K6 ["Part"]
       46 CALL                             R2 1 1
       47 LOADK                            R3 K24 ["Torso"]
       48 SETTABLEKS                       R3 R2 K5 ["Name"]
       50 LOADB                            R3 0
       51 SETTABLEKS                       R3 R2 K25 ["Anchored"]
       53 LOADB                            R3 0
       54 SETTABLEKS                       R3 R2 K8 ["CanCollide"]
       56 LOADK                            R3 K10 [{2, 2, 1}]
       57 SETTABLEKS                       R3 R2 K11 ["Size"]
       59 GETIMPORT                        R3 K13 [CFrame.new]
       61 LOADN                            R4 0
       62 LOADK                            R5 K14 [5.2]
       63 LOADK                            R6 K15 [4.5]
       64 CALL                             R3 3 1
       65 SETTABLEKS                       R3 R2 K12 ["CFrame"]
       67 GETIMPORT                        R3 K19 [Enum.SurfaceType.Smooth]
       69 SETTABLEKS                       R3 R2 K20 ["BottomSurface"]
       71 GETIMPORT                        R3 K19 [Enum.SurfaceType.Smooth]
       73 SETTABLEKS                       R3 R2 K21 ["TopSurface"]
       75 SETTABLEKS                       R0 R2 K22 ["Parent"]
       77 GETIMPORT                        R3 K13 [CFrame.new]
       79 LOADN                            R4 0
       80 LOADN                            R5 0
       81 LOADN                            R6 0
       82 LOADN                            R7 -1
       83 LOADN                            R8 0
       84 LOADN                            R9 0
       85 LOADN                            R10 0
       86 LOADN                            R11 0
       87 LOADN                            R12 1
       88 LOADN                            R13 0
       89 LOADN                            R14 1
       90 LOADN                            R15 0
       91 CALL                             R3 12 1
       92 GETIMPORT                        R4 K2 [Instance.new]
       94 LOADK                            R5 K26 ["Motor6D"]
       95 CALL                             R4 1 1
       96 SETTABLEKS                       R1 R4 K27 ["Part0"]
       98 SETTABLEKS                       R2 R4 K28 ["Part1"]
      100 SETTABLEKS                       R3 R4 K29 ["C0"]
      102 SETTABLEKS                       R3 R4 K30 ["C1"]
      104 SETTABLEKS                       R1 R4 K22 ["Parent"]
      106 LOADK                            R5 K31 ["Root Hip"]
      107 SETTABLEKS                       R5 R4 K5 ["Name"]
      109 LOADK                            R5 K32 [0.1]
      110 SETTABLEKS                       R5 R4 K33 ["MaxVelocity"]
      112 GETIMPORT                        R5 K2 [Instance.new]
      114 LOADK                            R6 K6 ["Part"]
      115 CALL                             R5 1 1
      116 LOADK                            R6 K34 ["Left Leg"]
      117 SETTABLEKS                       R6 R5 K5 ["Name"]
      119 LOADB                            R6 0
      120 SETTABLEKS                       R6 R5 K25 ["Anchored"]
      122 LOADB                            R6 0
      123 SETTABLEKS                       R6 R5 K8 ["CanCollide"]
      125 LOADK                            R6 K35 [{1, 2, 1}]
      126 SETTABLEKS                       R6 R5 K11 ["Size"]
      128 GETIMPORT                        R6 K13 [CFrame.new]
      130 LOADK                            R7 K36 [0.5]
      131 LOADK                            R8 K37 [3.2]
      132 LOADK                            R9 K15 [4.5]
      133 CALL                             R6 3 1
      134 SETTABLEKS                       R6 R5 K12 ["CFrame"]
      136 GETIMPORT                        R6 K19 [Enum.SurfaceType.Smooth]
      138 SETTABLEKS                       R6 R5 K20 ["BottomSurface"]
      140 GETIMPORT                        R6 K19 [Enum.SurfaceType.Smooth]
      142 SETTABLEKS                       R6 R5 K21 ["TopSurface"]
      144 SETTABLEKS                       R0 R5 K22 ["Parent"]
      146 GETIMPORT                        R7 K13 [CFrame.new]
      148 LOADN                            R8 -1
      149 LOADN                            R9 -1
      150 LOADN                            R10 0
      151 CALL                             R7 3 1
      152 GETIMPORT                        R8 K39 [CFrame.fromAxisAngle]
      154 LOADK                            R9 K40 [{0, 1, 0}]
      155 LOADK                            R10 K41 [-1.5707963267948966]
      156 CALL                             R8 2 1
      157 MUL                              R6 R7 R8
      158 GETIMPORT                        R8 K13 [CFrame.new]
      160 LOADK                            R9 K42 [-0.5]
      161 LOADN                            R10 1
      162 LOADN                            R11 0
      163 CALL                             R8 3 1
      164 GETIMPORT                        R9 K39 [CFrame.fromAxisAngle]
      166 LOADK                            R10 K40 [{0, 1, 0}]
      167 LOADK                            R11 K41 [-1.5707963267948966]
      168 CALL                             R9 2 1
      169 MUL                              R7 R8 R9
      170 GETIMPORT                        R8 K2 [Instance.new]
      172 LOADK                            R9 K26 ["Motor6D"]
      173 CALL                             R8 1 1
      174 SETTABLEKS                       R2 R8 K27 ["Part0"]
      176 SETTABLEKS                       R5 R8 K28 ["Part1"]
      178 SETTABLEKS                       R6 R8 K29 ["C0"]
      180 SETTABLEKS                       R7 R8 K30 ["C1"]
      182 SETTABLEKS                       R2 R8 K22 ["Parent"]
      184 LOADK                            R9 K43 ["Left Hip"]
      185 SETTABLEKS                       R9 R8 K5 ["Name"]
      187 LOADK                            R9 K32 [0.1]
      188 SETTABLEKS                       R9 R8 K33 ["MaxVelocity"]
      190 GETIMPORT                        R9 K2 [Instance.new]
      192 LOADK                            R10 K6 ["Part"]
      193 CALL                             R9 1 1
      194 LOADK                            R10 K44 ["Right Leg"]
      195 SETTABLEKS                       R10 R9 K5 ["Name"]
      197 LOADB                            R10 0
      198 SETTABLEKS                       R10 R9 K25 ["Anchored"]
      200 LOADB                            R10 0
      201 SETTABLEKS                       R10 R9 K8 ["CanCollide"]
      203 LOADK                            R10 K35 [{1, 2, 1}]
      204 SETTABLEKS                       R10 R9 K11 ["Size"]
      206 GETIMPORT                        R10 K13 [CFrame.new]
      208 LOADK                            R11 K42 [-0.5]
      209 LOADK                            R12 K37 [3.2]
      210 LOADK                            R13 K15 [4.5]
      211 CALL                             R10 3 1
      212 SETTABLEKS                       R10 R9 K12 ["CFrame"]
      214 GETIMPORT                        R10 K19 [Enum.SurfaceType.Smooth]
      216 SETTABLEKS                       R10 R9 K20 ["BottomSurface"]
      218 GETIMPORT                        R10 K19 [Enum.SurfaceType.Smooth]
      220 SETTABLEKS                       R10 R9 K21 ["TopSurface"]
      222 SETTABLEKS                       R0 R9 K22 ["Parent"]
      224 GETIMPORT                        R11 K13 [CFrame.new]
      226 LOADN                            R12 1
      227 LOADN                            R13 -1
      228 LOADN                            R14 0
      229 CALL                             R11 3 1
      230 GETIMPORT                        R12 K39 [CFrame.fromAxisAngle]
      232 LOADK                            R13 K45 [{0, -1, 0}]
      233 LOADK                            R14 K41 [-1.5707963267948966]
      234 CALL                             R12 2 1
      235 MUL                              R10 R11 R12
      236 GETIMPORT                        R12 K13 [CFrame.new]
      238 LOADK                            R13 K36 [0.5]
      239 LOADN                            R14 1
      240 LOADN                            R15 0
      241 CALL                             R12 3 1
      242 GETIMPORT                        R13 K39 [CFrame.fromAxisAngle]
      244 LOADK                            R14 K40 [{0, 1, 0}]
      245 LOADK                            R15 K46 [1.5707963267948966]
      246 CALL                             R13 2 1
      247 MUL                              R11 R12 R13
      248 GETIMPORT                        R12 K2 [Instance.new]
      250 LOADK                            R13 K26 ["Motor6D"]
      251 CALL                             R12 1 1
      252 SETTABLEKS                       R2 R12 K27 ["Part0"]
      254 SETTABLEKS                       R9 R12 K28 ["Part1"]
      256 SETTABLEKS                       R10 R12 K29 ["C0"]
      258 SETTABLEKS                       R11 R12 K30 ["C1"]
      260 SETTABLEKS                       R2 R12 K22 ["Parent"]
      262 LOADK                            R13 K47 ["Right Hip"]
      263 SETTABLEKS                       R13 R12 K5 ["Name"]
      265 LOADK                            R13 K32 [0.1]
      266 SETTABLEKS                       R13 R12 K33 ["MaxVelocity"]
      268 GETIMPORT                        R13 K2 [Instance.new]
      270 LOADK                            R14 K6 ["Part"]
      271 CALL                             R13 1 1
      272 LOADK                            R14 K48 ["Left Arm"]
      273 SETTABLEKS                       R14 R13 K5 ["Name"]
      275 LOADB                            R14 0
      276 SETTABLEKS                       R14 R13 K25 ["Anchored"]
      278 LOADB                            R14 0
      279 SETTABLEKS                       R14 R13 K8 ["CanCollide"]
      281 LOADK                            R14 K35 [{1, 2, 1}]
      282 SETTABLEKS                       R14 R13 K11 ["Size"]
      284 GETIMPORT                        R14 K13 [CFrame.new]
      286 LOADK                            R15 K49 [1.5]
      287 LOADK                            R16 K14 [5.2]
      288 LOADK                            R17 K15 [4.5]
      289 CALL                             R14 3 1
      290 SETTABLEKS                       R14 R13 K12 ["CFrame"]
      292 GETIMPORT                        R14 K19 [Enum.SurfaceType.Smooth]
      294 SETTABLEKS                       R14 R13 K20 ["BottomSurface"]
      296 GETIMPORT                        R14 K19 [Enum.SurfaceType.Smooth]
      298 SETTABLEKS                       R14 R13 K21 ["TopSurface"]
      300 SETTABLEKS                       R0 R13 K22 ["Parent"]
      302 GETIMPORT                        R15 K13 [CFrame.new]
      304 LOADN                            R16 -1
      305 LOADK                            R17 K36 [0.5]
      306 LOADN                            R18 0
      307 CALL                             R15 3 1
      308 GETIMPORT                        R16 K39 [CFrame.fromAxisAngle]
      310 LOADK                            R17 K40 [{0, 1, 0}]
      311 LOADK                            R18 K41 [-1.5707963267948966]
      312 CALL                             R16 2 1
      313 MUL                              R14 R15 R16
      314 GETIMPORT                        R16 K13 [CFrame.new]
      316 LOADK                            R17 K36 [0.5]
      317 LOADK                            R18 K36 [0.5]
      318 LOADN                            R19 0
      319 CALL                             R16 3 1
      320 GETIMPORT                        R17 K39 [CFrame.fromAxisAngle]
      322 LOADK                            R18 K40 [{0, 1, 0}]
      323 LOADK                            R19 K41 [-1.5707963267948966]
      324 CALL                             R17 2 1
      325 MUL                              R15 R16 R17
      326 GETIMPORT                        R16 K2 [Instance.new]
      328 LOADK                            R17 K26 ["Motor6D"]
      329 CALL                             R16 1 1
      330 SETTABLEKS                       R2 R16 K27 ["Part0"]
      332 SETTABLEKS                       R13 R16 K28 ["Part1"]
      334 SETTABLEKS                       R14 R16 K29 ["C0"]
      336 SETTABLEKS                       R15 R16 K30 ["C1"]
      338 SETTABLEKS                       R2 R16 K22 ["Parent"]
      340 LOADK                            R17 K50 ["Left Shoulder"]
      341 SETTABLEKS                       R17 R16 K5 ["Name"]
      343 LOADK                            R17 K32 [0.1]
      344 SETTABLEKS                       R17 R16 K33 ["MaxVelocity"]
      346 GETIMPORT                        R17 K2 [Instance.new]
      348 LOADK                            R18 K6 ["Part"]
      349 CALL                             R17 1 1
      350 LOADK                            R18 K51 ["Right Arm"]
      351 SETTABLEKS                       R18 R17 K5 ["Name"]
      353 LOADB                            R18 0
      354 SETTABLEKS                       R18 R17 K25 ["Anchored"]
      356 LOADB                            R18 0
      357 SETTABLEKS                       R18 R17 K8 ["CanCollide"]
      359 LOADK                            R18 K35 [{1, 2, 1}]
      360 SETTABLEKS                       R18 R17 K11 ["Size"]
      362 GETIMPORT                        R18 K13 [CFrame.new]
      364 LOADK                            R19 K52 [-1.5]
      365 LOADK                            R20 K14 [5.2]
      366 LOADK                            R21 K15 [4.5]
      367 CALL                             R18 3 1
      368 SETTABLEKS                       R18 R17 K12 ["CFrame"]
      370 GETIMPORT                        R18 K19 [Enum.SurfaceType.Smooth]
      372 SETTABLEKS                       R18 R17 K20 ["BottomSurface"]
      374 GETIMPORT                        R18 K19 [Enum.SurfaceType.Smooth]
      376 SETTABLEKS                       R18 R17 K21 ["TopSurface"]
      378 SETTABLEKS                       R0 R17 K22 ["Parent"]
      380 GETIMPORT                        R19 K13 [CFrame.new]
      382 LOADN                            R20 1
      383 LOADK                            R21 K36 [0.5]
      384 LOADN                            R22 0
      385 CALL                             R19 3 1
      386 GETIMPORT                        R20 K39 [CFrame.fromAxisAngle]
      388 LOADK                            R21 K45 [{0, -1, 0}]
      389 LOADK                            R22 K41 [-1.5707963267948966]
      390 CALL                             R20 2 1
      391 MUL                              R18 R19 R20
      392 GETIMPORT                        R20 K13 [CFrame.new]
      394 LOADK                            R21 K42 [-0.5]
      395 LOADK                            R22 K36 [0.5]
      396 LOADN                            R23 0
      397 CALL                             R20 3 1
      398 GETIMPORT                        R21 K39 [CFrame.fromAxisAngle]
      400 LOADK                            R22 K40 [{0, 1, 0}]
      401 LOADK                            R23 K46 [1.5707963267948966]
      402 CALL                             R21 2 1
      403 MUL                              R19 R20 R21
      404 GETIMPORT                        R20 K2 [Instance.new]
      406 LOADK                            R21 K26 ["Motor6D"]
      407 CALL                             R20 1 1
      408 SETTABLEKS                       R2 R20 K27 ["Part0"]
      410 SETTABLEKS                       R17 R20 K28 ["Part1"]
      412 SETTABLEKS                       R18 R20 K29 ["C0"]
      414 SETTABLEKS                       R19 R20 K30 ["C1"]
      416 SETTABLEKS                       R2 R20 K22 ["Parent"]
      418 LOADK                            R21 K53 ["Right Shoulder"]
      419 SETTABLEKS                       R21 R20 K5 ["Name"]
      421 LOADK                            R21 K32 [0.1]
      422 SETTABLEKS                       R21 R20 K33 ["MaxVelocity"]
      424 GETIMPORT                        R21 K2 [Instance.new]
      426 LOADK                            R22 K6 ["Part"]
      427 CALL                             R21 1 1
      428 LOADK                            R22 K54 ["Head"]
      429 SETTABLEKS                       R22 R21 K5 ["Name"]
      431 LOADB                            R22 0
      432 SETTABLEKS                       R22 R21 K25 ["Anchored"]
      434 LOADB                            R22 1
      435 SETTABLEKS                       R22 R21 K8 ["CanCollide"]
      437 LOADK                            R22 K55 [{2, 1, 1}]
      438 SETTABLEKS                       R22 R21 K11 ["Size"]
      440 GETIMPORT                        R22 K13 [CFrame.new]
      442 LOADN                            R23 0
      443 LOADK                            R24 K56 [6.7]
      444 LOADK                            R25 K15 [4.5]
      445 CALL                             R22 3 1
      446 SETTABLEKS                       R22 R21 K12 ["CFrame"]
      448 GETIMPORT                        R22 K19 [Enum.SurfaceType.Smooth]
      450 SETTABLEKS                       R22 R21 K20 ["BottomSurface"]
      452 GETIMPORT                        R22 K19 [Enum.SurfaceType.Smooth]
      454 SETTABLEKS                       R22 R21 K21 ["TopSurface"]
      456 SETTABLEKS                       R0 R21 K22 ["Parent"]
      458 GETIMPORT                        R22 K2 [Instance.new]
      460 LOADK                            R23 K57 ["SpecialMesh"]
      461 CALL                             R22 1 1
      462 GETIMPORT                        R23 K59 [Enum.MeshType.Head]
      464 SETTABLEKS                       R23 R22 K58 ["MeshType"]
      466 LOADK                            R23 K60 [{1.25, 1.25, 1.25}]
      467 SETTABLEKS                       R23 R22 K61 ["Scale"]
      469 SETTABLEKS                       R21 R22 K22 ["Parent"]
      471 GETIMPORT                        R23 K13 [CFrame.new]
      473 LOADN                            R24 0
      474 LOADN                            R25 1
      475 LOADN                            R26 0
      476 LOADN                            R27 -1
      477 LOADN                            R28 0
      478 LOADN                            R29 0
      479 LOADN                            R30 0
      480 LOADN                            R31 0
      481 LOADN                            R32 1
      482 LOADN                            R33 0
      483 LOADN                            R34 1
      484 LOADN                            R35 0
      485 CALL                             R23 12 1
      486 GETIMPORT                        R24 K13 [CFrame.new]
      488 LOADN                            R25 0
      489 LOADK                            R26 K42 [-0.5]
      490 LOADN                            R27 0
      491 LOADN                            R28 -1
      492 LOADN                            R29 0
      493 LOADN                            R30 0
      494 LOADN                            R31 0
      495 LOADN                            R32 0
      496 LOADN                            R33 1
      497 LOADN                            R34 0
      498 LOADN                            R35 1
      499 LOADN                            R36 0
      500 CALL                             R24 12 1
      501 GETIMPORT                        R25 K2 [Instance.new]
      503 LOADK                            R26 K26 ["Motor6D"]
      504 CALL                             R25 1 1
      505 SETTABLEKS                       R2 R25 K27 ["Part0"]
      507 SETTABLEKS                       R21 R25 K28 ["Part1"]
      509 SETTABLEKS                       R23 R25 K29 ["C0"]
      511 SETTABLEKS                       R24 R25 K30 ["C1"]
      513 SETTABLEKS                       R2 R25 K22 ["Parent"]
      515 LOADK                            R26 K62 ["Neck"]
      516 SETTABLEKS                       R26 R25 K5 ["Name"]
      518 LOADK                            R26 K32 [0.1]
      519 SETTABLEKS                       R26 R25 K33 ["MaxVelocity"]
      521 GETIMPORT                        R26 K2 [Instance.new]
      523 LOADK                            R27 K63 ["Decal"]
      524 CALL                             R26 1 1
      525 LOADK                            R27 K64 ["face"]
      526 SETTABLEKS                       R27 R26 K5 ["Name"]
      528 LOADK                            R27 K65 ["rbxasset://textures/face.png"]
      529 SETTABLEKS                       R27 R26 K66 ["Texture"]
      531 SETTABLEKS                       R21 R26 K22 ["Parent"]
      533 GETIMPORT                        R27 K2 [Instance.new]
      535 LOADK                            R28 K67 ["Humanoid"]
      536 CALL                             R27 1 1
      537 SETTABLEKS                       R0 R27 K22 ["Parent"]
      539 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 1 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 SETTABLEKS                       R2 R0 K2 ["Create"]
        7 RETURN                           R0 1
