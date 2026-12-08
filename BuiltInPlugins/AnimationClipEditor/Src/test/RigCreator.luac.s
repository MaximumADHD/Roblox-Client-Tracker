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
        4 LOADK                            R1 K4 ["Dummy"]
        5 SETTABLEKS                       R1 R0 K5 ["Name"]
        7 GETIMPORT                        R1 K2 [Instance.new]
        9 LOADK                            R2 K6 ["Part"]
       10 CALL                             R1 1 1
       11 LOADK                            R2 K7 ["HumanoidRootPart"]
       12 SETTABLEKS                       R2 R1 K5 ["Name"]
       14 LOADB                            R2 1
       15 SETTABLEKS                       R2 R1 K8 ["Anchored"]
       17 LOADB                            R2 1
       18 SETTABLEKS                       R2 R1 K9 ["CanCollide"]
       20 LOADN                            R2 1
       21 SETTABLEKS                       R2 R1 K10 ["Transparency"]
       23 LOADK                            R2 K11 [{2, 2, 1}]
       24 SETTABLEKS                       R2 R1 K12 ["Size"]
       26 SETTABLEKS                       R0 R1 K13 ["Parent"]
       28 GETIMPORT                        R2 K15 [CFrame.new]
       30 LOADN                            R3 0
       31 LOADK                            R4 K16 [5.2]
       32 LOADK                            R5 K17 [4.5]
       33 CALL                             R2 3 1
       34 SETTABLEKS                       R2 R1 K14 ["CFrame"]
       36 GETIMPORT                        R2 K21 [Enum.SurfaceType.Smooth]
       38 SETTABLEKS                       R2 R1 K22 ["BottomSurface"]
       40 GETIMPORT                        R2 K21 [Enum.SurfaceType.Smooth]
       42 SETTABLEKS                       R2 R1 K23 ["TopSurface"]
       44 SETTABLEKS                       R1 R0 K24 ["PrimaryPart"]
       46 GETIMPORT                        R2 K2 [Instance.new]
       48 LOADK                            R3 K6 ["Part"]
       49 CALL                             R2 1 1
       50 LOADK                            R3 K25 ["Torso"]
       51 SETTABLEKS                       R3 R2 K5 ["Name"]
       53 LOADB                            R3 0
       54 SETTABLEKS                       R3 R2 K8 ["Anchored"]
       56 LOADB                            R3 0
       57 SETTABLEKS                       R3 R2 K9 ["CanCollide"]
       59 LOADK                            R3 K11 [{2, 2, 1}]
       60 SETTABLEKS                       R3 R2 K12 ["Size"]
       62 SETTABLEKS                       R0 R2 K13 ["Parent"]
       64 GETIMPORT                        R3 K15 [CFrame.new]
       66 LOADN                            R4 0
       67 LOADK                            R5 K16 [5.2]
       68 LOADK                            R6 K17 [4.5]
       69 CALL                             R3 3 1
       70 SETTABLEKS                       R3 R2 K14 ["CFrame"]
       72 GETIMPORT                        R3 K21 [Enum.SurfaceType.Smooth]
       74 SETTABLEKS                       R3 R2 K22 ["BottomSurface"]
       76 GETIMPORT                        R3 K21 [Enum.SurfaceType.Smooth]
       78 SETTABLEKS                       R3 R2 K23 ["TopSurface"]
       80 GETIMPORT                        R3 K15 [CFrame.new]
       82 LOADN                            R4 0
       83 LOADN                            R5 0
       84 LOADN                            R6 0
       85 LOADN                            R7 -1
       86 LOADN                            R8 0
       87 LOADN                            R9 0
       88 LOADN                            R10 0
       89 LOADN                            R11 0
       90 LOADN                            R12 1
       91 LOADN                            R13 0
       92 LOADN                            R14 1
       93 LOADN                            R15 0
       94 CALL                             R3 12 1
       95 GETIMPORT                        R4 K2 [Instance.new]
       97 LOADK                            R5 K26 ["Motor6D"]
       98 CALL                             R4 1 1
       99 SETTABLEKS                       R1 R4 K27 ["Part0"]
      101 SETTABLEKS                       R2 R4 K28 ["Part1"]
      103 SETTABLEKS                       R3 R4 K29 ["C0"]
      105 SETTABLEKS                       R3 R4 K30 ["C1"]
      107 SETTABLEKS                       R1 R4 K13 ["Parent"]
      109 LOADK                            R5 K31 ["Root Hip"]
      110 SETTABLEKS                       R5 R4 K5 ["Name"]
      112 LOADK                            R5 K32 [0.1]
      113 SETTABLEKS                       R5 R4 K33 ["MaxVelocity"]
      115 GETIMPORT                        R5 K2 [Instance.new]
      117 LOADK                            R6 K6 ["Part"]
      118 MOVE                             R7 R0
      119 CALL                             R5 2 1
      120 LOADK                            R6 K34 ["Left Leg"]
      121 SETTABLEKS                       R6 R5 K5 ["Name"]
      123 LOADB                            R6 0
      124 SETTABLEKS                       R6 R5 K8 ["Anchored"]
      126 LOADB                            R6 0
      127 SETTABLEKS                       R6 R5 K9 ["CanCollide"]
      129 LOADK                            R6 K35 [{1, 2, 1}]
      130 SETTABLEKS                       R6 R5 K12 ["Size"]
      132 GETIMPORT                        R6 K15 [CFrame.new]
      134 LOADK                            R7 K36 [0.5]
      135 LOADK                            R8 K37 [3.2]
      136 LOADK                            R9 K17 [4.5]
      137 CALL                             R6 3 1
      138 SETTABLEKS                       R6 R5 K14 ["CFrame"]
      140 GETIMPORT                        R6 K21 [Enum.SurfaceType.Smooth]
      142 SETTABLEKS                       R6 R5 K22 ["BottomSurface"]
      144 GETIMPORT                        R6 K21 [Enum.SurfaceType.Smooth]
      146 SETTABLEKS                       R6 R5 K23 ["TopSurface"]
      148 GETIMPORT                        R7 K15 [CFrame.new]
      150 LOADN                            R8 -1
      151 LOADN                            R9 -1
      152 LOADN                            R10 0
      153 CALL                             R7 3 1
      154 GETIMPORT                        R8 K39 [CFrame.fromAxisAngle]
      156 LOADK                            R9 K40 [{0, 1, 0}]
      157 LOADK                            R10 K41 [-1.5707963267948966]
      158 CALL                             R8 2 1
      159 MUL                              R6 R7 R8
      160 GETIMPORT                        R8 K15 [CFrame.new]
      162 LOADK                            R9 K42 [-0.5]
      163 LOADN                            R10 1
      164 LOADN                            R11 0
      165 CALL                             R8 3 1
      166 GETIMPORT                        R9 K39 [CFrame.fromAxisAngle]
      168 LOADK                            R10 K40 [{0, 1, 0}]
      169 LOADK                            R11 K41 [-1.5707963267948966]
      170 CALL                             R9 2 1
      171 MUL                              R7 R8 R9
      172 GETIMPORT                        R8 K2 [Instance.new]
      174 LOADK                            R9 K26 ["Motor6D"]
      175 CALL                             R8 1 1
      176 SETTABLEKS                       R2 R8 K27 ["Part0"]
      178 SETTABLEKS                       R5 R8 K28 ["Part1"]
      180 SETTABLEKS                       R6 R8 K29 ["C0"]
      182 SETTABLEKS                       R7 R8 K30 ["C1"]
      184 SETTABLEKS                       R2 R8 K13 ["Parent"]
      186 LOADK                            R9 K43 ["Left Hip"]
      187 SETTABLEKS                       R9 R8 K5 ["Name"]
      189 LOADK                            R9 K32 [0.1]
      190 SETTABLEKS                       R9 R8 K33 ["MaxVelocity"]
      192 GETIMPORT                        R9 K2 [Instance.new]
      194 LOADK                            R10 K6 ["Part"]
      195 MOVE                             R11 R0
      196 CALL                             R9 2 1
      197 LOADK                            R10 K44 ["Right Leg"]
      198 SETTABLEKS                       R10 R9 K5 ["Name"]
      200 LOADB                            R10 0
      201 SETTABLEKS                       R10 R9 K8 ["Anchored"]
      203 LOADB                            R10 0
      204 SETTABLEKS                       R10 R9 K9 ["CanCollide"]
      206 LOADK                            R10 K35 [{1, 2, 1}]
      207 SETTABLEKS                       R10 R9 K12 ["Size"]
      209 GETIMPORT                        R10 K15 [CFrame.new]
      211 LOADK                            R11 K42 [-0.5]
      212 LOADK                            R12 K37 [3.2]
      213 LOADK                            R13 K17 [4.5]
      214 CALL                             R10 3 1
      215 SETTABLEKS                       R10 R9 K14 ["CFrame"]
      217 GETIMPORT                        R10 K21 [Enum.SurfaceType.Smooth]
      219 SETTABLEKS                       R10 R9 K22 ["BottomSurface"]
      221 GETIMPORT                        R10 K21 [Enum.SurfaceType.Smooth]
      223 SETTABLEKS                       R10 R9 K23 ["TopSurface"]
      225 GETIMPORT                        R11 K15 [CFrame.new]
      227 LOADN                            R12 1
      228 LOADN                            R13 -1
      229 LOADN                            R14 0
      230 CALL                             R11 3 1
      231 GETIMPORT                        R12 K39 [CFrame.fromAxisAngle]
      233 LOADK                            R13 K45 [{0, -1, 0}]
      234 LOADK                            R14 K41 [-1.5707963267948966]
      235 CALL                             R12 2 1
      236 MUL                              R10 R11 R12
      237 GETIMPORT                        R12 K15 [CFrame.new]
      239 LOADK                            R13 K36 [0.5]
      240 LOADN                            R14 1
      241 LOADN                            R15 0
      242 CALL                             R12 3 1
      243 GETIMPORT                        R13 K39 [CFrame.fromAxisAngle]
      245 LOADK                            R14 K40 [{0, 1, 0}]
      246 LOADK                            R15 K46 [1.5707963267948966]
      247 CALL                             R13 2 1
      248 MUL                              R11 R12 R13
      249 GETIMPORT                        R12 K2 [Instance.new]
      251 LOADK                            R13 K26 ["Motor6D"]
      252 CALL                             R12 1 1
      253 SETTABLEKS                       R2 R12 K27 ["Part0"]
      255 SETTABLEKS                       R9 R12 K28 ["Part1"]
      257 SETTABLEKS                       R10 R12 K29 ["C0"]
      259 SETTABLEKS                       R11 R12 K30 ["C1"]
      261 SETTABLEKS                       R2 R12 K13 ["Parent"]
      263 LOADK                            R13 K47 ["Right Hip"]
      264 SETTABLEKS                       R13 R12 K5 ["Name"]
      266 LOADK                            R13 K32 [0.1]
      267 SETTABLEKS                       R13 R12 K33 ["MaxVelocity"]
      269 GETIMPORT                        R13 K2 [Instance.new]
      271 LOADK                            R14 K6 ["Part"]
      272 MOVE                             R15 R0
      273 CALL                             R13 2 1
      274 LOADK                            R14 K48 ["Left Arm"]
      275 SETTABLEKS                       R14 R13 K5 ["Name"]
      277 LOADB                            R14 0
      278 SETTABLEKS                       R14 R13 K8 ["Anchored"]
      280 LOADB                            R14 0
      281 SETTABLEKS                       R14 R13 K9 ["CanCollide"]
      283 LOADK                            R14 K35 [{1, 2, 1}]
      284 SETTABLEKS                       R14 R13 K12 ["Size"]
      286 GETIMPORT                        R14 K15 [CFrame.new]
      288 LOADK                            R15 K49 [1.5]
      289 LOADK                            R16 K16 [5.2]
      290 LOADK                            R17 K17 [4.5]
      291 CALL                             R14 3 1
      292 SETTABLEKS                       R14 R13 K14 ["CFrame"]
      294 GETIMPORT                        R14 K21 [Enum.SurfaceType.Smooth]
      296 SETTABLEKS                       R14 R13 K22 ["BottomSurface"]
      298 GETIMPORT                        R14 K21 [Enum.SurfaceType.Smooth]
      300 SETTABLEKS                       R14 R13 K23 ["TopSurface"]
      302 GETIMPORT                        R15 K15 [CFrame.new]
      304 LOADN                            R16 -1
      305 LOADK                            R17 K36 [0.5]
      306 LOADN                            R18 0
      307 CALL                             R15 3 1
      308 GETIMPORT                        R16 K39 [CFrame.fromAxisAngle]
      310 LOADK                            R17 K40 [{0, 1, 0}]
      311 LOADK                            R18 K41 [-1.5707963267948966]
      312 CALL                             R16 2 1
      313 MUL                              R14 R15 R16
      314 GETIMPORT                        R16 K15 [CFrame.new]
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
      338 SETTABLEKS                       R2 R16 K13 ["Parent"]
      340 LOADK                            R17 K50 ["Left Shoulder"]
      341 SETTABLEKS                       R17 R16 K5 ["Name"]
      343 LOADK                            R17 K32 [0.1]
      344 SETTABLEKS                       R17 R16 K33 ["MaxVelocity"]
      346 GETIMPORT                        R17 K2 [Instance.new]
      348 LOADK                            R18 K6 ["Part"]
      349 MOVE                             R19 R0
      350 CALL                             R17 2 1
      351 LOADK                            R18 K51 ["Right Arm"]
      352 SETTABLEKS                       R18 R17 K5 ["Name"]
      354 LOADB                            R18 0
      355 SETTABLEKS                       R18 R17 K8 ["Anchored"]
      357 LOADB                            R18 0
      358 SETTABLEKS                       R18 R17 K9 ["CanCollide"]
      360 LOADK                            R18 K35 [{1, 2, 1}]
      361 SETTABLEKS                       R18 R17 K12 ["Size"]
      363 GETIMPORT                        R18 K15 [CFrame.new]
      365 LOADK                            R19 K52 [-1.5]
      366 LOADK                            R20 K16 [5.2]
      367 LOADK                            R21 K17 [4.5]
      368 CALL                             R18 3 1
      369 SETTABLEKS                       R18 R17 K14 ["CFrame"]
      371 GETIMPORT                        R18 K21 [Enum.SurfaceType.Smooth]
      373 SETTABLEKS                       R18 R17 K22 ["BottomSurface"]
      375 GETIMPORT                        R18 K21 [Enum.SurfaceType.Smooth]
      377 SETTABLEKS                       R18 R17 K23 ["TopSurface"]
      379 GETIMPORT                        R19 K15 [CFrame.new]
      381 LOADN                            R20 1
      382 LOADK                            R21 K36 [0.5]
      383 LOADN                            R22 0
      384 CALL                             R19 3 1
      385 GETIMPORT                        R20 K39 [CFrame.fromAxisAngle]
      387 LOADK                            R21 K45 [{0, -1, 0}]
      388 LOADK                            R22 K41 [-1.5707963267948966]
      389 CALL                             R20 2 1
      390 MUL                              R18 R19 R20
      391 GETIMPORT                        R20 K15 [CFrame.new]
      393 LOADK                            R21 K42 [-0.5]
      394 LOADK                            R22 K36 [0.5]
      395 LOADN                            R23 0
      396 CALL                             R20 3 1
      397 GETIMPORT                        R21 K39 [CFrame.fromAxisAngle]
      399 LOADK                            R22 K40 [{0, 1, 0}]
      400 LOADK                            R23 K46 [1.5707963267948966]
      401 CALL                             R21 2 1
      402 MUL                              R19 R20 R21
      403 GETIMPORT                        R20 K2 [Instance.new]
      405 LOADK                            R21 K26 ["Motor6D"]
      406 CALL                             R20 1 1
      407 SETTABLEKS                       R2 R20 K27 ["Part0"]
      409 SETTABLEKS                       R17 R20 K28 ["Part1"]
      411 SETTABLEKS                       R18 R20 K29 ["C0"]
      413 SETTABLEKS                       R19 R20 K30 ["C1"]
      415 SETTABLEKS                       R2 R20 K13 ["Parent"]
      417 LOADK                            R21 K53 ["Right Shoulder"]
      418 SETTABLEKS                       R21 R20 K5 ["Name"]
      420 LOADK                            R21 K32 [0.1]
      421 SETTABLEKS                       R21 R20 K33 ["MaxVelocity"]
      423 GETIMPORT                        R21 K2 [Instance.new]
      425 LOADK                            R22 K6 ["Part"]
      426 MOVE                             R23 R0
      427 CALL                             R21 2 1
      428 LOADK                            R22 K54 ["Head"]
      429 SETTABLEKS                       R22 R21 K5 ["Name"]
      431 LOADB                            R22 0
      432 SETTABLEKS                       R22 R21 K8 ["Anchored"]
      434 LOADB                            R22 1
      435 SETTABLEKS                       R22 R21 K9 ["CanCollide"]
      437 LOADK                            R22 K55 [{2, 1, 1}]
      438 SETTABLEKS                       R22 R21 K12 ["Size"]
      440 GETIMPORT                        R22 K15 [CFrame.new]
      442 LOADN                            R23 0
      443 LOADK                            R24 K56 [6.7]
      444 LOADK                            R25 K17 [4.5]
      445 CALL                             R22 3 1
      446 SETTABLEKS                       R22 R21 K14 ["CFrame"]
      448 GETIMPORT                        R22 K21 [Enum.SurfaceType.Smooth]
      450 SETTABLEKS                       R22 R21 K22 ["BottomSurface"]
      452 GETIMPORT                        R22 K21 [Enum.SurfaceType.Smooth]
      454 SETTABLEKS                       R22 R21 K23 ["TopSurface"]
      456 GETIMPORT                        R22 K15 [CFrame.new]
      458 LOADN                            R23 0
      459 LOADN                            R24 1
      460 LOADN                            R25 0
      461 LOADN                            R26 -1
      462 LOADN                            R27 0
      463 LOADN                            R28 0
      464 LOADN                            R29 0
      465 LOADN                            R30 0
      466 LOADN                            R31 1
      467 LOADN                            R32 0
      468 LOADN                            R33 1
      469 LOADN                            R34 0
      470 CALL                             R22 12 1
      471 GETIMPORT                        R23 K15 [CFrame.new]
      473 LOADN                            R24 0
      474 LOADK                            R25 K42 [-0.5]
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
      486 GETIMPORT                        R24 K2 [Instance.new]
      488 LOADK                            R25 K26 ["Motor6D"]
      489 CALL                             R24 1 1
      490 SETTABLEKS                       R2 R24 K27 ["Part0"]
      492 SETTABLEKS                       R21 R24 K28 ["Part1"]
      494 SETTABLEKS                       R22 R24 K29 ["C0"]
      496 SETTABLEKS                       R23 R24 K30 ["C1"]
      498 SETTABLEKS                       R2 R24 K13 ["Parent"]
      500 LOADK                            R25 K57 ["Neck"]
      501 SETTABLEKS                       R25 R24 K5 ["Name"]
      503 LOADK                            R25 K32 [0.1]
      504 SETTABLEKS                       R25 R24 K33 ["MaxVelocity"]
      506 GETIMPORT                        R25 K2 [Instance.new]
      508 LOADK                            R26 K58 ["Decal"]
      509 MOVE                             R27 R21
      510 CALL                             R25 2 1
      511 LOADK                            R26 K59 ["Face"]
      512 SETTABLEKS                       R26 R25 K5 ["Name"]
      514 LOADK                            R26 K60 ["rbxasset://textures/face.png"]
      515 SETTABLEKS                       R26 R25 K61 ["Texture"]
      517 GETIMPORT                        R26 K2 [Instance.new]
      519 LOADK                            R27 K62 ["Humanoid"]
      520 MOVE                             R28 R0
      521 CALL                             R26 2 0
      522 GETIMPORT                        R26 K64 [workspace]
      524 SETTABLEKS                       R26 R0 K13 ["Parent"]
      526 RETURN                           R0 1

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["HumanoidRootPart"] ; [+3]
        2 GETUPVAL                         R1 0
        3 RETURN                           R1 1
        4 GETUPVAL                         R2 1
        5 GETTABLE                         R1 R2 R0
        6 JUMPIF                           R1 ; [+16]
        7 GETIMPORT                        R2 K3 [Instance.new]
        9 LOADK                            R3 K4 ["Part"]
       10 CALL                             R2 1 1
       11 MOVE                             R1 R2
       12 SETTABLEKS                       R0 R1 K5 ["Name"]
       14 GETUPVAL                         R3 2
       15 GETTABLE                         R2 R3 R0
       16 SETTABLEKS                       R2 R1 K6 ["CFrame"]
       18 GETUPVAL                         R2 3
       19 SETTABLEKS                       R2 R1 K7 ["Parent"]
       21 GETUPVAL                         R2 1
       22 SETTABLE                         R1 R2 R0
       23 RETURN                           R1 1

PROTO_3:
        0 DUPTABLE                         R0 K15 [{"Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}]
        1 GETIMPORT                        R1 K18 [CFrame.new]
        3 LOADK                            R2 K19 [1.381]
        4 LOADK                            R3 K20 [5.045]
        5 LOADK                            R4 K21 [-1.267]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["Head"]
        9 GETIMPORT                        R1 K18 [CFrame.new]
       11 LOADK                            R2 K19 [1.381]
       12 LOADK                            R3 K22 [3.906]
       13 LOADK                            R4 K23 [-1.212]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["UpperTorso"]
       17 GETIMPORT                        R1 K18 [CFrame.new]
       19 LOADK                            R2 K19 [1.381]
       20 LOADK                            R3 K24 [3.031]
       21 LOADK                            R4 K25 [-1.219]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["LowerTorso"]
       25 GETIMPORT                        R1 K18 [CFrame.new]
       27 LOADK                            R2 K26 [0.826]
       28 LOADK                            R3 K27 [3.94]
       29 LOADK                            R4 K28 [-1.058]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["LeftUpperArm"]
       33 GETIMPORT                        R1 K18 [CFrame.new]
       35 LOADK                            R2 K29 [0.641]
       36 LOADK                            R3 K30 [3.167]
       37 LOADK                            R4 K31 [-1.143]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["LeftLowerArm"]
       41 GETIMPORT                        R1 K18 [CFrame.new]
       43 LOADK                            R2 K32 [0.577]
       44 LOADK                            R3 K33 [2.508]
       45 LOADK                            R4 K34 [-1.271]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["LeftHand"]
       49 GETIMPORT                        R1 K18 [CFrame.new]
       51 LOADK                            R2 K35 [1.935]
       52 LOADK                            R3 K27 [3.94]
       53 LOADK                            R4 K28 [-1.058]
       54 CALL                             R1 3 1
       55 SETTABLEKS                       R1 R0 K6 ["RightUpperArm"]
       57 GETIMPORT                        R1 K18 [CFrame.new]
       59 LOADK                            R2 K36 [2.12]
       60 LOADK                            R3 K30 [3.167]
       61 LOADK                            R4 K31 [-1.143]
       62 CALL                             R1 3 1
       63 SETTABLEKS                       R1 R0 K7 ["RightLowerArm"]
       65 GETIMPORT                        R1 K18 [CFrame.new]
       67 LOADK                            R2 K37 [2.185]
       68 LOADK                            R3 K33 [2.508]
       69 LOADK                            R4 K34 [-1.271]
       70 CALL                             R1 3 1
       71 SETTABLEKS                       R1 R0 K8 ["RightHand"]
       73 GETIMPORT                        R1 K18 [CFrame.new]
       75 LOADK                            R2 K38 [1.086]
       76 LOADK                            R3 K39 [2.258]
       77 LOADK                            R4 K40 [-1.232]
       78 CALL                             R1 3 1
       79 SETTABLEKS                       R1 R0 K9 ["LeftUpperLeg"]
       81 GETIMPORT                        R1 K18 [CFrame.new]
       83 LOADK                            R2 K41 [1.037]
       84 LOADK                            R3 K42 [0.956]
       85 LOADK                            R4 K43 [-1.144]
       86 CALL                             R1 3 1
       87 SETTABLEKS                       R1 R0 K10 ["LeftLowerLeg"]
       89 GETIMPORT                        R1 K18 [CFrame.new]
       91 LOADK                            R2 K44 [1.032]
       92 LOADK                            R3 K45 [0.197]
       93 LOADK                            R4 K46 [-1.311]
       94 CALL                             R1 3 1
       95 SETTABLEKS                       R1 R0 K11 ["LeftFoot"]
       97 GETIMPORT                        R1 K18 [CFrame.new]
       99 LOADK                            R2 K47 [1.675]
      100 LOADK                            R3 K39 [2.258]
      101 LOADK                            R4 K40 [-1.232]
      102 CALL                             R1 3 1
      103 SETTABLEKS                       R1 R0 K12 ["RightUpperLeg"]
      105 GETIMPORT                        R1 K18 [CFrame.new]
      107 LOADK                            R2 K48 [1.724]
      108 LOADK                            R3 K42 [0.956]
      109 LOADK                            R4 K43 [-1.144]
      110 CALL                             R1 3 1
      111 SETTABLEKS                       R1 R0 K13 ["RightLowerLeg"]
      113 GETIMPORT                        R1 K18 [CFrame.new]
      115 LOADK                            R2 K49 [1.729]
      116 LOADK                            R3 K45 [0.197]
      117 LOADK                            R4 K46 [-1.311]
      118 CALL                             R1 3 1
      119 SETTABLEKS                       R1 R0 K14 ["RightFoot"]
      121 NEWTABLE                         R1 0 0
      123 GETIMPORT                        R2 K51 [Instance.new]
      125 LOADK                            R3 K52 ["Model"]
      126 CALL                             R2 1 1
      127 GETIMPORT                        R3 K51 [Instance.new]
      129 LOADK                            R4 K53 ["Part"]
      130 CALL                             R3 1 1
      131 LOADK                            R4 K54 ["HumanoidRootPart"]
      132 SETTABLEKS                       R4 R3 K55 ["Name"]
      134 SETTABLEKS                       R2 R3 K56 ["Parent"]
      136 NEWCLOSURE                       R4 P0
      137 CAPTURE                          VAL R3
      138 CAPTURE                          VAL R1
      139 CAPTURE                          VAL R0
      140 CAPTURE                          VAL R2
      141 GETIMPORT                        R5 K51 [Instance.new]
      143 LOADK                            R6 K57 ["Humanoid"]
      144 CALL                             R5 1 1
      145 GETIMPORT                        R6 K61 [Enum.HumanoidRigType.R15]
      147 SETTABLEKS                       R6 R5 K62 ["RigType"]
      149 SETTABLEKS                       R2 R5 K56 ["Parent"]
      151 GETIMPORT                        R6 K64 [pairs]
      153 GETUPVAL                         R7 0
      154 GETTABLEKS                       R7 R7 K65 ["R15_PARTS"]
      156 CALL                             R6 1 3
      157 FORGPREP_NEXT                    R6
      158 JUMPIFEQKS                       R9 K54 ["HumanoidRootPart"] ; [+63]
      160 JUMPIFNOTEQKS                    R9 K54 ["HumanoidRootPart"] ; [+3]
      162 MOVE                             R11 R3
      163 JUMP                             ; [+16]
      164 GETTABLE                         R12 R1 R9
      165 JUMPIF                           R12 ; [+13]
      166 GETIMPORT                        R13 K51 [Instance.new]
      168 LOADK                            R14 K53 ["Part"]
      169 CALL                             R13 1 1
      170 MOVE                             R12 R13
      171 SETTABLEKS                       R9 R12 K55 ["Name"]
      173 GETTABLE                         R13 R0 R9
      174 SETTABLEKS                       R13 R12 K16 ["CFrame"]
      176 SETTABLEKS                       R2 R12 K56 ["Parent"]
      178 SETTABLE                         R12 R1 R9
      179 MOVE                             R11 R12
      180 GETIMPORT                        R12 K51 [Instance.new]
      182 LOADK                            R13 K66 ["Motor6D"]
      183 CALL                             R12 1 1
      184 GETUPVAL                         R14 0
      185 GETTABLEKS                       R14 R14 K67 ["PART1_TO_JOINT"]
      187 GETTABLE                         R13 R14 R9
      188 SETTABLEKS                       R13 R12 K55 ["Name"]
      190 SETTABLEKS                       R11 R12 K56 ["Parent"]
      192 SETTABLEKS                       R11 R12 K68 ["Part1"]
      194 GETUPVAL                         R14 0
      195 GETTABLEKS                       R14 R14 K69 ["R15links"]
      197 GETTABLE                         R13 R14 R9
      198 JUMPIFNOTEQKS                    R13 K54 ["HumanoidRootPart"] ; [+3]
      200 MOVE                             R14 R3
      201 JUMP                             ; [+16]
      202 GETTABLE                         R15 R1 R13
      203 JUMPIF                           R15 ; [+13]
      204 GETIMPORT                        R16 K51 [Instance.new]
      206 LOADK                            R17 K53 ["Part"]
      207 CALL                             R16 1 1
      208 MOVE                             R15 R16
      209 SETTABLEKS                       R13 R15 K55 ["Name"]
      211 GETTABLE                         R16 R0 R13
      212 SETTABLEKS                       R16 R15 K16 ["CFrame"]
      214 SETTABLEKS                       R2 R15 K56 ["Parent"]
      216 SETTABLE                         R15 R1 R13
      217 MOVE                             R14 R15
      218 SETTABLEKS                       R14 R12 K70 ["Part0"]
      220 SETTABLEKS                       R2 R11 K56 ["Parent"]
      222 FORGLOOP                         R6 2 ; [-65]
      224 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CreateR6Rig"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K3 [Instance.new]
        6 LOADK                            R2 K4 ["CharacterMesh"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 LOADK                            R2 K5 [27111419]
       10 SETTABLEKS                       R2 R1 K6 ["MeshId"]
       12 LOADN                            R2 2
       13 SETTABLEKS                       R2 R1 K7 ["BodyPart"]
       15 GETIMPORT                        R2 K3 [Instance.new]
       17 LOADK                            R3 K4 ["CharacterMesh"]
       18 MOVE                             R4 R0
       19 CALL                             R2 2 1
       20 LOADK                            R3 K8 [27111864]
       21 SETTABLEKS                       R3 R2 K6 ["MeshId"]
       23 LOADN                            R3 3
       24 SETTABLEKS                       R3 R2 K7 ["BodyPart"]
       26 GETIMPORT                        R3 K3 [Instance.new]
       28 LOADK                            R4 K4 ["CharacterMesh"]
       29 MOVE                             R5 R0
       30 CALL                             R3 2 1
       31 LOADK                            R4 K9 [27111857]
       32 SETTABLEKS                       R4 R3 K6 ["MeshId"]
       34 LOADN                            R4 4
       35 SETTABLEKS                       R4 R3 K7 ["BodyPart"]
       37 GETIMPORT                        R4 K3 [Instance.new]
       39 LOADK                            R5 K4 ["CharacterMesh"]
       40 MOVE                             R6 R0
       41 CALL                             R4 2 1
       42 LOADK                            R5 K10 [27111882]
       43 SETTABLEKS                       R5 R4 K6 ["MeshId"]
       45 LOADN                            R5 5
       46 SETTABLEKS                       R5 R4 K7 ["BodyPart"]
       48 GETIMPORT                        R5 K3 [Instance.new]
       50 LOADK                            R6 K4 ["CharacterMesh"]
       51 MOVE                             R7 R0
       52 CALL                             R5 2 1
       53 LOADK                            R6 K11 [27111894]
       54 SETTABLEKS                       R6 R5 K6 ["MeshId"]
       56 LOADN                            R6 1
       57 SETTABLEKS                       R6 R5 K7 ["BodyPart"]
       59 GETIMPORT                        R6 K3 [Instance.new]
       61 LOADK                            R7 K12 ["SpecialMesh"]
       62 GETTABLEKS                       R8 R0 K13 ["Head"]
       64 CALL                             R6 2 1
       65 LOADN                            R7 0
       66 SETTABLEKS                       R7 R6 K14 ["MeshType"]
       68 LOADK                            R7 K15 [{1.25, 1.25, 1.25}]
       69 SETTABLEKS                       R7 R6 K16 ["Scale"]
       71 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CreateR6Rig"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K3 [Instance.new]
        6 LOADK                            R2 K4 ["CharacterMesh"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 LOADK                            R2 K5 [82907977]
       10 SETTABLEKS                       R2 R1 K6 ["MeshId"]
       12 LOADN                            R2 2
       13 SETTABLEKS                       R2 R1 K7 ["BodyPart"]
       15 GETIMPORT                        R2 K3 [Instance.new]
       17 LOADK                            R3 K4 ["CharacterMesh"]
       18 MOVE                             R4 R0
       19 CALL                             R2 2 1
       20 LOADK                            R3 K8 [82908019]
       21 SETTABLEKS                       R3 R2 K6 ["MeshId"]
       23 LOADN                            R3 3
       24 SETTABLEKS                       R3 R2 K7 ["BodyPart"]
       26 GETIMPORT                        R3 K3 [Instance.new]
       28 LOADK                            R4 K4 ["CharacterMesh"]
       29 MOVE                             R5 R0
       30 CALL                             R3 2 1
       31 LOADK                            R4 K9 [81487640]
       32 SETTABLEKS                       R4 R3 K6 ["MeshId"]
       34 LOADN                            R4 4
       35 SETTABLEKS                       R4 R3 K7 ["BodyPart"]
       37 GETIMPORT                        R4 K3 [Instance.new]
       39 LOADK                            R5 K4 ["CharacterMesh"]
       40 MOVE                             R6 R0
       41 CALL                             R4 2 1
       42 LOADK                            R5 K10 [81487710]
       43 SETTABLEKS                       R5 R4 K6 ["MeshId"]
       45 LOADN                            R5 5
       46 SETTABLEKS                       R5 R4 K7 ["BodyPart"]
       48 GETIMPORT                        R5 K3 [Instance.new]
       50 LOADK                            R6 K4 ["CharacterMesh"]
       51 MOVE                             R7 R0
       52 CALL                             R5 2 1
       53 LOADK                            R6 K11 [82907945]
       54 SETTABLEKS                       R6 R5 K6 ["MeshId"]
       56 LOADN                            R6 1
       57 SETTABLEKS                       R6 R5 K7 ["BodyPart"]
       59 GETIMPORT                        R6 K3 [Instance.new]
       61 LOADK                            R7 K12 ["SpecialMesh"]
       62 GETTABLEKS                       R8 R0 K13 ["Head"]
       64 CALL                             R6 2 1
       65 LOADN                            R7 0
       66 SETTABLEKS                       R7 R6 K14 ["MeshType"]
       68 LOADK                            R7 K15 [{1.25, 1.25, 1.25}]
       69 SETTABLEKS                       R7 R6 K16 ["Scale"]
       71 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CreateR6Rig"]
        3 CALL                             R0 0 1
        4 GETIMPORT                        R1 K3 [Instance.new]
        6 LOADK                            R2 K4 ["CharacterMesh"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 LOADK                            R2 K5 [83001137]
       10 SETTABLEKS                       R2 R1 K6 ["MeshId"]
       12 LOADN                            R2 2
       13 SETTABLEKS                       R2 R1 K7 ["BodyPart"]
       15 GETIMPORT                        R2 K3 [Instance.new]
       17 LOADK                            R3 K4 ["CharacterMesh"]
       18 MOVE                             R4 R0
       19 CALL                             R2 2 1
       20 LOADK                            R3 K8 [83001181]
       21 SETTABLEKS                       R3 R2 K6 ["MeshId"]
       23 LOADN                            R3 3
       24 SETTABLEKS                       R3 R2 K7 ["BodyPart"]
       26 GETIMPORT                        R3 K3 [Instance.new]
       28 LOADK                            R4 K4 ["CharacterMesh"]
       29 MOVE                             R5 R0
       30 CALL                             R3 2 1
       31 LOADK                            R4 K9 [81628361]
       32 SETTABLEKS                       R4 R3 K6 ["MeshId"]
       34 LOADN                            R4 4
       35 SETTABLEKS                       R4 R3 K7 ["BodyPart"]
       37 GETIMPORT                        R4 K3 [Instance.new]
       39 LOADK                            R5 K4 ["CharacterMesh"]
       40 MOVE                             R6 R0
       41 CALL                             R4 2 1
       42 LOADK                            R5 K10 [81628308]
       43 SETTABLEKS                       R5 R4 K6 ["MeshId"]
       45 LOADN                            R5 5
       46 SETTABLEKS                       R5 R4 K7 ["BodyPart"]
       48 GETIMPORT                        R5 K3 [Instance.new]
       50 LOADK                            R6 K4 ["CharacterMesh"]
       51 MOVE                             R7 R0
       52 CALL                             R5 2 1
       53 LOADK                            R6 K11 [82987757]
       54 SETTABLEKS                       R6 R5 K6 ["MeshId"]
       56 LOADN                            R6 1
       57 SETTABLEKS                       R6 R5 K7 ["BodyPart"]
       59 GETIMPORT                        R6 K3 [Instance.new]
       61 LOADK                            R7 K12 ["SpecialMesh"]
       62 GETTABLEKS                       R8 R0 K13 ["Head"]
       64 CALL                             R6 2 1
       65 LOADN                            R7 0
       66 SETTABLEKS                       R7 R6 K14 ["MeshType"]
       68 LOADK                            R7 K15 [{1.25, 1.25, 1.25}]
       69 SETTABLEKS                       R7 R6 K16 ["Scale"]
       71 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["FindFirstChild"]
        4 CALL                             R1 2 1
        5 JUMPIF                           R1 ; [+7]
        6 GETIMPORT                        R2 K2 [error]
        8 LOADK                            R4 K3 ["RigCreator couldn't find Rig with name "]
        9 MOVE                             R5 R0
       10 CONCAT                           R3 R4 R5
       11 CALL                             R2 1 0
       12 RETURN                           R0 0
       13 NAMECALL                         R2 R1 K4 ["Clone"]
       15 CALL                             R2 1 1
       16 LOADK                            R5 K5 ["Humanoid"]
       17 NAMECALL                         R3 R2 K6 ["FindFirstChildOfClass"]
       19 CALL                             R3 2 1
       20 JUMPIFNOT                        R3 ; [+3]
       21 NAMECALL                         R4 R3 K7 ["BuildRigFromAttachments"]
       23 CALL                             R4 1 0
       24 GETIMPORT                        R4 K9 [workspace]
       26 SETTABLEKS                       R4 R2 K10 ["Parent"]
       28 RETURN                           R2 1
       29 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["Model"]
        3 CALL                             R0 1 1
        4 GETIMPORT                        R1 K2 [Instance.new]
        6 LOADK                            R2 K4 ["Part"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 1
        9 LOADK                            R2 K5 ["HumanoidRootPart"]
       10 SETTABLEKS                       R2 R1 K6 ["Name"]
       12 GETIMPORT                        R2 K2 [Instance.new]
       14 LOADK                            R3 K4 ["Part"]
       15 MOVE                             R4 R0
       16 CALL                             R2 2 1
       17 LOADK                            R3 K7 ["UpperTorso"]
       18 SETTABLEKS                       R3 R2 K6 ["Name"]
       20 GETIMPORT                        R3 K2 [Instance.new]
       22 LOADK                            R4 K4 ["Part"]
       23 MOVE                             R5 R0
       24 CALL                             R3 2 1
       25 LOADK                            R4 K8 ["Head"]
       26 SETTABLEKS                       R4 R3 K6 ["Name"]
       28 GETIMPORT                        R4 K2 [Instance.new]
       30 LOADK                            R5 K9 ["FaceControls"]
       31 MOVE                             R6 R3
       32 CALL                             R4 2 1
       33 LOADK                            R5 K9 ["FaceControls"]
       34 SETTABLEKS                       R5 R4 K6 ["Name"]
       36 GETIMPORT                        R5 K2 [Instance.new]
       38 LOADK                            R6 K10 ["Motor6D"]
       39 MOVE                             R7 R2
       40 CALL                             R5 2 1
       41 SETTABLEKS                       R1 R5 K11 ["Part0"]
       43 SETTABLEKS                       R2 R5 K12 ["Part1"]
       45 GETIMPORT                        R6 K2 [Instance.new]
       47 LOADK                            R7 K10 ["Motor6D"]
       48 MOVE                             R8 R3
       49 CALL                             R6 2 1
       50 SETTABLEKS                       R2 R6 K11 ["Part0"]
       52 SETTABLEKS                       R3 R6 K12 ["Part1"]
       54 GETIMPORT                        R7 K2 [Instance.new]
       56 LOADK                            R8 K13 ["Attachment"]
       57 MOVE                             R9 R1
       58 CALL                             R7 2 1
       59 LOADK                            R8 K14 ["RootAttachment"]
       60 SETTABLEKS                       R8 R7 K6 ["Name"]
       62 GETIMPORT                        R8 K2 [Instance.new]
       64 LOADK                            R9 K13 ["Attachment"]
       65 MOVE                             R10 R2
       66 CALL                             R8 2 1
       67 LOADK                            R9 K14 ["RootAttachment"]
       68 SETTABLEKS                       R9 R8 K6 ["Name"]
       70 GETIMPORT                        R9 K2 [Instance.new]
       72 LOADK                            R10 K13 ["Attachment"]
       73 MOVE                             R11 R2
       74 CALL                             R9 2 1
       75 LOADK                            R10 K15 ["NeckAttachment"]
       76 SETTABLEKS                       R10 R9 K6 ["Name"]
       78 GETIMPORT                        R10 K2 [Instance.new]
       80 LOADK                            R11 K13 ["Attachment"]
       81 MOVE                             R12 R3
       82 CALL                             R10 2 1
       83 LOADK                            R11 K15 ["NeckAttachment"]
       84 SETTABLEKS                       R11 R10 K6 ["Name"]
       86 GETIMPORT                        R11 K2 [Instance.new]
       88 LOADK                            R12 K16 ["BallSocketConstraint"]
       89 MOVE                             R13 R0
       90 CALL                             R11 2 1
       91 LOADB                            R12 0
       92 SETTABLEKS                       R12 R11 K17 ["Enabled"]
       94 SETTABLEKS                       R9 R11 K18 ["Attachment0"]
       96 SETTABLEKS                       R10 R11 K19 ["Attachment1"]
       98 GETIMPORT                        R12 K2 [Instance.new]
      100 LOADK                            R13 K20 ["AnimationController"]
      101 MOVE                             R14 R0
      102 CALL                             R12 2 0
      103 GETIMPORT                        R12 K2 [Instance.new]
      105 LOADK                            R13 K21 ["Bone"]
      106 MOVE                             R14 R3
      107 CALL                             R12 2 1
      108 LOADK                            R13 K22 ["Jaw"]
      109 SETTABLEKS                       R13 R12 K6 ["Name"]
      111 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 GETIMPORT                        R1 K1 [game]
        5 LOADK                            R3 K2 ["InsertService"]
        6 NAMECALL                         R1 R1 K3 ["GetService"]
        8 CALL                             R1 2 1
        9 LOADK                            R4 K4 ["rbxasset://models/RigBuilder/AnthroRigs.rbxm"]
       10 NAMECALL                         R2 R1 K5 ["LoadLocalAsset"]
       12 CALL                             R2 2 1
       13 GETIMPORT                        R3 K7 [require]
       15 GETIMPORT                        R4 K9 [script]
       17 GETTABLEKS                       R4 R4 K10 ["Parent"]
       19 GETTABLEKS                       R4 R4 K10 ["Parent"]
       21 GETTABLEKS                       R4 R4 K11 ["Util"]
       23 GETTABLEKS                       R4 R4 K12 ["Constants"]
       25 CALL                             R3 1 1
       26 DUPCLOSURE                       R4 K13 [PROTO_0]
       27 DUPCLOSURE                       R5 K14 [PROTO_1]
       28 SETTABLEKS                       R5 R0 K15 ["CreateR6Rig"]
       30 DUPCLOSURE                       R5 K16 [PROTO_3]
       31 CAPTURE                          VAL R3
       32 SETTABLEKS                       R5 R0 K17 ["CreateR15Rig"]
       34 DUPCLOSURE                       R5 K18 [PROTO_4]
       35 CAPTURE                          VAL R0
       36 SETTABLEKS                       R5 R0 K19 ["CreateR6MeshRig"]
       38 DUPCLOSURE                       R5 K20 [PROTO_5]
       39 CAPTURE                          VAL R0
       40 SETTABLEKS                       R5 R0 K21 ["CreateR6MeshBoyRig"]
       42 DUPCLOSURE                       R5 K22 [PROTO_6]
       43 CAPTURE                          VAL R0
       44 SETTABLEKS                       R5 R0 K23 ["CreateR6MeshGirlRig"]
       46 DUPCLOSURE                       R5 K24 [PROTO_7]
       47 CAPTURE                          VAL R2
       48 SETTABLEKS                       R5 R0 K25 ["BuildAnthroRig"]
       50 DUPCLOSURE                       R5 K26 [PROTO_8]
       51 SETTABLEKS                       R5 R0 K27 ["buildTestRig"]
       53 RETURN                           R0 1
