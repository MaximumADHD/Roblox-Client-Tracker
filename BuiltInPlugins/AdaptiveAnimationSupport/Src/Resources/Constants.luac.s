MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 64 0
        3 LOADK                            R1 K0 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/mirror_to_left@3x.png"]
        4 SETTABLEKS                       R1 R0 K1 ["MIRROR_TO_LEFT"]
        6 LOADK                            R1 K2 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/mirror_to_right@3x.png"]
        7 SETTABLEKS                       R1 R0 K3 ["MIRROR_TO_RIGHT"]
        9 LOADK                            R1 K4 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/symmetry@3x.png"]
       10 SETTABLEKS                       R1 R0 K5 ["SYMMETRY"]
       12 LOADK                            R1 K6 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/reset@3x.png"]
       13 SETTABLEKS                       R1 R0 K7 ["RESET"]
       15 LOADK                            R1 K8 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/magic@3x.png"]
       16 SETTABLEKS                       R1 R0 K9 ["MAGIC"]
       18 LOADK                            R1 K10 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/mapping@3x.png"]
       19 SETTABLEKS                       R1 R0 K11 ["MAPPING"]
       21 LOADK                            R1 K12 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/tpose@3x.png"]
       22 SETTABLEKS                       R1 R0 K13 ["TPOSE"]
       24 LOADK                            R1 K14 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/size@3x.png"]
       25 SETTABLEKS                       R1 R0 K15 ["SIZE"]
       27 LOADK                            R1 K16 ["rbxasset://textures/AdaptiveAnimationSupport/mannequin.png"]
       28 SETTABLEKS                       R1 R0 K17 ["MANNEQUIN"]
       30 LOADK                            R1 K18 ["rbxasset://textures/AdaptiveAnimationSupport/hand.png"]
       31 SETTABLEKS                       R1 R0 K19 ["HAND"]
       33 LOADK                            R1 K20 ["rbxasset://textures/AdaptiveAnimationSupport/hand_r.png"]
       34 SETTABLEKS                       R1 R0 K21 ["HAND_R"]
       36 LOADK                            R1 K22 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/add@3x.png"]
       37 SETTABLEKS                       R1 R0 K23 ["ADD"]
       39 LOADK                            R1 K24 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/drd_empty@3x.png"]
       40 SETTABLEKS                       R1 R0 K25 ["DRD_EMPTY"]
       42 LOADK                            R1 K26 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/drd_half_full@3x.png"]
       43 SETTABLEKS                       R1 R0 K27 ["DRD_HALF_FULL"]
       45 LOADK                            R1 K28 ["rbxasset://studio_svg_textures/Lua/AdaptiveAnimationSupport/Dark/Standard/drd_full@3x.png"]
       46 SETTABLEKS                       R1 R0 K29 ["DRD_FULL"]
       48 LOADK                            R1 K30 ["rbxasset://textures/AdaptiveAnimationSupport/Dark/animation_rig.png"]
       49 SETTABLEKS                       R1 R0 K31 ["EMPTY_IMAGE_DARK"]
       51 LOADK                            R1 K32 ["rbxasset://textures/AdaptiveAnimationSupport/Light/animation_rig.png"]
       52 SETTABLEKS                       R1 R0 K33 ["EMPTY_IMAGE_LIGHT"]
       54 LOADK                            R1 K34 ["https://create.roblox.com/docs/characters/adaptive-animation"]
       55 SETTABLEKS                       R1 R0 K35 ["DOCS_URL"]
       57 LOADK                            R1 K36 ["TposeAdjustment"]
       58 SETTABLEKS                       R1 R0 K37 ["TPOSE_ADJUSTMENT_SUFFIX"]
       60 LOADK                            R1 K38 ["Size"]
       61 SETTABLEKS                       R1 R0 K39 ["SIZE_SUFFIX"]
       63 LOADN                            R1 16
       64 SETTABLEKS                       R1 R0 K40 ["DISPLAY_ORDER_MANNEQUIN"]
       66 LOADN                            R1 21
       67 SETTABLEKS                       R1 R0 K41 ["DISPLAY_ORDER_TOOLBAR"]
       69 LOADK                            R1 K42 [0.1]
       70 SETTABLEKS                       R1 R0 K43 ["RADIUS_SCALE"]
       72 LOADN                            R1 6
       73 SETTABLEKS                       R1 R0 K44 ["RADIUS_REFERENCE_HEIGHT"]
       75 LOADK                            R1 K45 [0.005]
       76 SETTABLEKS                       R1 R0 K46 ["RADIUS_MIN"]
       78 LOADN                            R1 20
       79 SETTABLEKS                       R1 R0 K47 ["RADIUS_MAX"]
       81 LOADK                            R1 K48 [0.2]
       82 SETTABLEKS                       R1 R0 K49 ["BONE_RADIUS_FRACTION"]
       84 LOADK                            R1 K50 [1.025]
       85 SETTABLEKS                       R1 R0 K51 ["SPHERE_STROKE_PCT"]
       87 LOADK                            R1 K42 [0.1]
       88 SETTABLEKS                       R1 R0 K52 ["JOINT_SIZE_MIN"]
       90 LOADN                            R1 20
       91 SETTABLEKS                       R1 R0 K53 ["JOINT_SIZE_MAX"]
       93 LOADK                            R1 K54 [0.3]
       94 SETTABLEKS                       R1 R0 K55 ["JOINT_SIZE_HANDLE_MIN"]
       96 LOADN                            R1 24
       97 SETTABLEKS                       R1 R0 K56 ["CIRCLE_SEGMENTS"]
       99 LOADK                            R1 K48 [0.2]
      100 SETTABLEKS                       R1 R0 K57 ["WIRE_TRANSPARENCY"]
      102 LOADK                            R1 K58 [0.7]
      103 SETTABLEKS                       R1 R0 K59 ["MESH_TRANSPARENCY"]
      105 LOADK                            R1 K60 [0.35]
      106 SETTABLEKS                       R1 R0 K61 ["ADORNMENT_TRANSPARENCY"]
      108 DUPTABLE                         R1 K70 [{"BONE_MAPPED", "BONE_UNMAPPED", "BONE_SELECTED", "BONE_MAPPED_HOVER", "BONE_UNMAPPED_HOVER", "BONE_UNMAPPED_DARK", "BONE_OTHER_MAPPED", "BONE_EDGE"}]
      109 GETIMPORT                        R2 K73 [Color3.fromRGB]
      111 LOADN                            R3 230
      112 LOADN                            R4 104
      113 LOADN                            R5 10
      114 CALL                             R2 3 1
      115 SETTABLEKS                       R2 R1 K62 ["BONE_MAPPED"]
      117 GETIMPORT                        R2 K73 [Color3.fromRGB]
      119 LOADN                            R3 128
      120 LOADN                            R4 137
      121 LOADN                            R5 172
      122 CALL                             R2 3 1
      123 SETTABLEKS                       R2 R1 K63 ["BONE_UNMAPPED"]
      125 GETIMPORT                        R2 K73 [Color3.fromRGB]
      127 LOADN                            R3 51
      128 LOADN                            R4 95
      129 LOADN                            R5 255
      130 CALL                             R2 3 1
      131 SETTABLEKS                       R2 R1 K64 ["BONE_SELECTED"]
      133 GETIMPORT                        R2 K73 [Color3.fromRGB]
      135 LOADN                            R3 239
      136 LOADN                            R4 209
      137 LOADN                            R5 184
      138 CALL                             R2 3 1
      139 SETTABLEKS                       R2 R1 K65 ["BONE_MAPPED_HOVER"]
      141 GETIMPORT                        R2 K73 [Color3.fromRGB]
      143 LOADN                            R3 196
      144 LOADN                            R4 201
      145 LOADN                            R5 217
      146 CALL                             R2 3 1
      147 SETTABLEKS                       R2 R1 K66 ["BONE_UNMAPPED_HOVER"]
      149 GETIMPORT                        R2 K73 [Color3.fromRGB]
      151 LOADN                            R3 100
      152 LOADN                            R4 100
      153 LOADN                            R5 100
      154 CALL                             R2 3 1
      155 SETTABLEKS                       R2 R1 K67 ["BONE_UNMAPPED_DARK"]
      157 GETIMPORT                        R2 K73 [Color3.fromRGB]
      159 LOADN                            R3 153
      160 LOADN                            R4 69
      161 LOADN                            R5 7
      162 CALL                             R2 3 1
      163 SETTABLEKS                       R2 R1 K68 ["BONE_OTHER_MAPPED"]
      165 GETIMPORT                        R2 K73 [Color3.fromRGB]
      167 LOADN                            R3 68
      168 LOADN                            R4 73
      169 LOADN                            R5 100
      170 CALL                             R2 3 1
      171 SETTABLEKS                       R2 R1 K69 ["BONE_EDGE"]
      173 SETTABLEKS                       R1 R0 K74 ["Colors"]
      175 RETURN                           R0 1
