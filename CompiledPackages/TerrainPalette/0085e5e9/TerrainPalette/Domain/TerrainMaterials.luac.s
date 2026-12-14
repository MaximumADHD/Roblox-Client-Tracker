PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["materials"]
        6 RETURN                           R0 1
        7 NEWTABLE                         R0 0 0
        9 GETUPVAL                         R1 2
       10 LOADNIL                          R2
       11 LOADNIL                          R3
       12 FORGPREP                         R1
       13 GETIMPORT                        R6 K4 [Enum.Material.Water]
       15 JUMPIFEQ                         R5 R6 ; [+8]
       17 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       19 MOVE                             R7 R0
       20 MOVE                             R8 R5
       21 GETIMPORT                        R6 K7 [table.insert]
       23 CALL                             R6 2 0
       24 FORGLOOP                         R1 2 ; [-12]
       26 RETURN                           R0 1

PROTO_1:
        0 JUMPIFNOTEQKN                    R0 K0 [1] ; [+6]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 LOADB                            R1 0
        8 LOADN                            R2 0
        9 JUMPIFNOTLE                      R2 R0 ; [+7]
       11 GETUPVAL                         R3 1
       12 LENGTH                           R2 R3
       13 JUMPIFLT                         R0 R2 ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIF                           R1 ; [+6]
        3 GETIMPORT                        R1 K2 [Color3.fromRGB]
        5 LOADN                            R2 163
        6 LOADN                            R3 162
        7 LOADN                            R4 165
        8 CALL                             R1 3 1
        9 RETURN                           R1 1

PROTO_3:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 DUPTABLE                         R8 K6 [{[1], ["material"], ["variant"] = , ["name"], ["color"]}]
        7 SUBK                             R9 R4 K7 [1]
        8 SETTABLEKS                       R9 R8 K0 ["slotIndex"]
       10 SETTABLEKS                       R5 R8 K1 ["material"]
       12 GETTABLEKS                       R9 R5 K8 ["Name"]
       14 SETTABLEKS                       R9 R8 K4 ["name"]
       16 GETUPVAL                         R9 1
       17 GETTABLEKS                       R9 R9 K9 ["getColor"]
       19 MOVE                             R10 R5
       20 CALL                             R9 1 1
       21 SETTABLEKS                       R9 R8 K5 ["color"]
       23 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       25 MOVE                             R7 R0
       26 GETIMPORT                        R6 K12 [table.insert]
       28 CALL                             R6 2 0
       29 FORGLOOP                         R1 2 ; [-24]
       31 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["materialEntries"]
        6 RETURN                           R0 1
        7 NEWTABLE                         R0 0 0
        9 GETUPVAL                         R1 2
       10 CALL                             R1 0 3
       11 FORGPREP                         R1
       12 GETTABLEKS                       R6 R5 K1 ["material"]
       14 GETIMPORT                        R7 K5 [Enum.Material.Water]
       16 JUMPIFEQ                         R6 R7 ; [+8]
       18 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       20 MOVE                             R7 R0
       21 MOVE                             R8 R5
       22 GETIMPORT                        R6 K8 [table.insert]
       24 CALL                             R6 2 0
       25 FORGLOOP                         R1 2 ; [-14]
       27 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Domain"]
       11 GETTABLEKS                       R2 R2 K7 ["TerrainMaterialTypes"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 GETTABLEKS                       R3 R3 K9 ["getFFlagTerrainPaletteRemoveWaterMaterial"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Flags"]
       25 GETTABLEKS                       R4 R4 K10 ["getFFlagTerrainPaletteSolidMaterialSlot1"]
       27 CALL                             R3 1 1
       28 NEWTABLE                         R4 0 23
       30 GETIMPORT                        R5 K14 [Enum.Material.Air]
       32 GETIMPORT                        R6 K16 [Enum.Material.Water]
       34 GETIMPORT                        R7 K18 [Enum.Material.Asphalt]
       36 GETIMPORT                        R8 K20 [Enum.Material.Basalt]
       38 GETIMPORT                        R9 K22 [Enum.Material.Brick]
       40 GETIMPORT                        R10 K24 [Enum.Material.Cobblestone]
       42 GETIMPORT                        R11 K26 [Enum.Material.Concrete]
       44 GETIMPORT                        R12 K28 [Enum.Material.CrackedLava]
       46 GETIMPORT                        R13 K30 [Enum.Material.Glacier]
       48 GETIMPORT                        R14 K32 [Enum.Material.Grass]
       50 GETIMPORT                        R15 K34 [Enum.Material.Ground]
       52 GETIMPORT                        R16 K36 [Enum.Material.Ice]
       54 GETIMPORT                        R17 K38 [Enum.Material.LeafyGrass]
       56 GETIMPORT                        R18 K40 [Enum.Material.Limestone]
       58 GETIMPORT                        R19 K42 [Enum.Material.Mud]
       60 GETIMPORT                        R20 K44 [Enum.Material.Pavement]
       62 SETLIST                          R4 R5 16 [1]
       64 GETIMPORT                        R5 K46 [Enum.Material.Rock]
       66 GETIMPORT                        R6 K48 [Enum.Material.Salt]
       68 GETIMPORT                        R7 K50 [Enum.Material.Sand]
       70 GETIMPORT                        R8 K52 [Enum.Material.Sandstone]
       72 GETIMPORT                        R9 K54 [Enum.Material.Slate]
       74 GETIMPORT                        R10 K56 [Enum.Material.Snow]
       76 GETIMPORT                        R11 K58 [Enum.Material.WoodPlanks]
       78 SETLIST                          R4 R5 7 [17]
       80 NEWTABLE                         R5 32 0
       82 GETIMPORT                        R6 K18 [Enum.Material.Asphalt]
       84 GETIMPORT                        R7 K61 [Color3.fromRGB]
       86 LOADN                            R8 55
       87 LOADN                            R9 56
       88 LOADN                            R10 56
       89 CALL                             R7 3 1
       90 SETTABLE                         R7 R5 R6
       91 GETIMPORT                        R6 K20 [Enum.Material.Basalt]
       93 GETIMPORT                        R7 K61 [Color3.fromRGB]
       95 LOADN                            R8 43
       96 LOADN                            R9 44
       97 LOADN                            R10 35
       98 CALL                             R7 3 1
       99 SETTABLE                         R7 R5 R6
      100 GETIMPORT                        R6 K22 [Enum.Material.Brick]
      102 GETIMPORT                        R7 K61 [Color3.fromRGB]
      104 LOADN                            R8 121
      105 LOADN                            R9 86
      106 LOADN                            R10 70
      107 CALL                             R7 3 1
      108 SETTABLE                         R7 R5 R6
      109 GETIMPORT                        R6 K24 [Enum.Material.Cobblestone]
      111 GETIMPORT                        R7 K61 [Color3.fromRGB]
      113 LOADN                            R8 101
      114 LOADN                            R9 92
      115 LOADN                            R10 63
      116 CALL                             R7 3 1
      117 SETTABLE                         R7 R5 R6
      118 GETIMPORT                        R6 K26 [Enum.Material.Concrete]
      120 GETIMPORT                        R7 K61 [Color3.fromRGB]
      122 LOADN                            R8 107
      123 LOADN                            R9 103
      124 LOADN                            R10 98
      125 CALL                             R7 3 1
      126 SETTABLE                         R7 R5 R6
      127 GETIMPORT                        R6 K28 [Enum.Material.CrackedLava]
      129 GETIMPORT                        R7 K61 [Color3.fromRGB]
      131 LOADN                            R8 67
      132 LOADN                            R9 39
      133 LOADN                            R10 41
      134 CALL                             R7 3 1
      135 SETTABLE                         R7 R5 R6
      136 GETIMPORT                        R6 K30 [Enum.Material.Glacier]
      138 GETIMPORT                        R7 K61 [Color3.fromRGB]
      140 LOADN                            R8 175
      141 LOADN                            R9 217
      142 LOADN                            R10 228
      143 CALL                             R7 3 1
      144 SETTABLE                         R7 R5 R6
      145 GETIMPORT                        R6 K32 [Enum.Material.Grass]
      147 GETIMPORT                        R7 K61 [Color3.fromRGB]
      149 LOADN                            R8 71
      150 LOADN                            R9 77
      151 LOADN                            R10 37
      152 CALL                             R7 3 1
      153 SETTABLE                         R7 R5 R6
      154 GETIMPORT                        R6 K34 [Enum.Material.Ground]
      156 GETIMPORT                        R7 K61 [Color3.fromRGB]
      158 LOADN                            R8 74
      159 LOADN                            R9 67
      160 LOADN                            R10 46
      161 CALL                             R7 3 1
      162 SETTABLE                         R7 R5 R6
      163 GETIMPORT                        R6 K36 [Enum.Material.Ice]
      165 GETIMPORT                        R7 K61 [Color3.fromRGB]
      167 LOADN                            R8 195
      168 LOADN                            R9 224
      169 LOADN                            R10 239
      170 CALL                             R7 3 1
      171 SETTABLE                         R7 R5 R6
      172 GETIMPORT                        R6 K38 [Enum.Material.LeafyGrass]
      174 GETIMPORT                        R7 K61 [Color3.fromRGB]
      176 LOADN                            R8 74
      177 LOADN                            R9 72
      178 LOADN                            R10 35
      179 CALL                             R7 3 1
      180 SETTABLE                         R7 R5 R6
      181 GETIMPORT                        R6 K40 [Enum.Material.Limestone]
      183 GETIMPORT                        R7 K61 [Color3.fromRGB]
      185 LOADN                            R8 217
      186 LOADN                            R9 185
      187 LOADN                            R10 142
      188 CALL                             R7 3 1
      189 SETTABLE                         R7 R5 R6
      190 GETIMPORT                        R6 K42 [Enum.Material.Mud]
      192 GETIMPORT                        R7 K61 [Color3.fromRGB]
      194 LOADN                            R8 83
      195 LOADN                            R9 73
      196 LOADN                            R10 57
      197 CALL                             R7 3 1
      198 SETTABLE                         R7 R5 R6
      199 GETIMPORT                        R6 K44 [Enum.Material.Pavement]
      201 GETIMPORT                        R7 K61 [Color3.fromRGB]
      203 LOADN                            R8 86
      204 LOADN                            R9 86
      205 LOADN                            R10 88
      206 CALL                             R7 3 1
      207 SETTABLE                         R7 R5 R6
      208 GETIMPORT                        R6 K46 [Enum.Material.Rock]
      210 GETIMPORT                        R7 K61 [Color3.fromRGB]
      212 LOADN                            R8 62
      213 LOADN                            R9 59
      214 LOADN                            R10 58
      215 CALL                             R7 3 1
      216 SETTABLE                         R7 R5 R6
      217 GETIMPORT                        R6 K48 [Enum.Material.Salt]
      219 GETIMPORT                        R7 K61 [Color3.fromRGB]
      221 LOADN                            R8 180
      222 LOADN                            R9 180
      223 LOADN                            R10 179
      224 CALL                             R7 3 1
      225 SETTABLE                         R7 R5 R6
      226 GETIMPORT                        R6 K50 [Enum.Material.Sand]
      228 GETIMPORT                        R7 K61 [Color3.fromRGB]
      230 LOADN                            R8 122
      231 LOADN                            R9 111
      232 LOADN                            R10 84
      233 CALL                             R7 3 1
      234 SETTABLE                         R7 R5 R6
      235 GETIMPORT                        R6 K52 [Enum.Material.Sandstone]
      237 GETIMPORT                        R7 K61 [Color3.fromRGB]
      239 LOADN                            R8 118
      240 LOADN                            R9 77
      241 LOADN                            R10 61
      242 CALL                             R7 3 1
      243 SETTABLE                         R7 R5 R6
      244 GETIMPORT                        R6 K54 [Enum.Material.Slate]
      246 GETIMPORT                        R7 K61 [Color3.fromRGB]
      248 LOADN                            R8 118
      249 LOADN                            R9 126
      250 LOADN                            R10 142
      251 CALL                             R7 3 1
      252 SETTABLE                         R7 R5 R6
      253 GETIMPORT                        R6 K56 [Enum.Material.Snow]
      255 GETIMPORT                        R7 K61 [Color3.fromRGB]
      257 LOADN                            R8 179
      258 LOADN                            R9 185
      259 LOADN                            R10 195
      260 CALL                             R7 3 1
      261 SETTABLE                         R7 R5 R6
      262 GETIMPORT                        R6 K16 [Enum.Material.Water]
      264 GETIMPORT                        R7 K61 [Color3.fromRGB]
      266 LOADN                            R8 74
      267 LOADN                            R9 99
      268 LOADN                            R10 135
      269 CALL                             R7 3 1
      270 SETTABLE                         R7 R5 R6
      271 GETIMPORT                        R6 K58 [Enum.Material.WoodPlanks]
      273 GETIMPORT                        R7 K61 [Color3.fromRGB]
      275 LOADN                            R8 126
      276 LOADN                            R9 99
      277 LOADN                            R10 68
      278 CALL                             R7 3 1
      279 SETTABLE                         R7 R5 R6
      280 NEWTABLE                         R6 8 0
      282 SETTABLEKS                       R4 R6 K62 ["materials"]
      284 DUPCLOSURE                       R7 K63 [PROTO_0]
      285 CAPTURE                          VAL R2
      286 CAPTURE                          VAL R6
      287 CAPTURE                          VAL R4
      288 SETTABLEKS                       R7 R6 K64 ["getMaterials"]
      290 DUPCLOSURE                       R7 K65 [PROTO_1]
      291 CAPTURE                          VAL R3
      292 CAPTURE                          VAL R4
      293 SETTABLEKS                       R7 R6 K66 ["isDefaultSlotIndex"]
      295 DUPCLOSURE                       R7 K67 [PROTO_2]
      296 CAPTURE                          VAL R5
      297 SETTABLEKS                       R7 R6 K68 ["getColor"]
      299 DUPCLOSURE                       R7 K69 [PROTO_3]
      300 CAPTURE                          VAL R4
      301 CAPTURE                          VAL R6
      302 MOVE                             R8 R7
      303 CALL                             R8 0 1
      304 SETTABLEKS                       R8 R6 K70 ["materialEntries"]
      306 DUPCLOSURE                       R8 K71 [PROTO_4]
      307 CAPTURE                          VAL R2
      308 CAPTURE                          VAL R6
      309 CAPTURE                          VAL R7
      310 SETTABLEKS                       R8 R6 K72 ["getMaterialEntries"]
      312 RETURN                           R6 1
