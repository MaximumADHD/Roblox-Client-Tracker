PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["entries"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R4 R0 K1 ["terrain"]
        5 CALL                             R3 1 1
        6 JUMPIFNOT                        R3 ; [+29]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["scanAll"]
       10 GETTABLEKS                       R4 R0 K1 ["terrain"]
       12 GETTABLEKS                       R5 R0 K3 ["slotApi"]
       14 JUMPIF                           R5 ; [+1]
       15 GETUPVAL                         R5 2
       16 CALL                             R3 2 1
       17 GETIMPORT                        R4 K6 [table.clone]
       19 GETTABLEKS                       R5 R0 K0 ["entries"]
       21 CALL                             R4 1 1
       22 MOVE                             R2 R4
       23 MOVE                             R4 R3
       24 LOADNIL                          R5
       25 LOADNIL                          R6
       26 FORGPREP                         R4
       27 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       29 MOVE                             R10 R2
       30 MOVE                             R11 R8
       31 GETIMPORT                        R9 K8 [table.insert]
       33 CALL                             R9 2 0
       34 FORGLOOP                         R4 2 ; [-8]
       36 GETUPVAL                         R3 3
       37 GETTABLEKS                       R3 R3 K9 ["findFreeTerrainMaterialIndex"]
       39 MOVE                             R4 R2
       40 CALL                             R3 1 1
       41 JUMPIFNOTEQKNIL                  R3 ; [+3]
       43 LOADNIL                          R4
       44 RETURN                           R4 1
       45 GETUPVAL                         R4 1
       46 GETTABLEKS                       R4 R4 K10 ["set"]
       48 GETTABLEKS                       R5 R0 K1 ["terrain"]
       50 GETTABLEKS                       R6 R0 K3 ["slotApi"]
       52 JUMPIF                           R6 ; [+1]
       53 GETUPVAL                         R6 2
       54 MOVE                             R7 R3
       55 GETTABLEKS                       R8 R1 K11 ["material"]
       57 GETTABLEKS                       R10 R1 K13 ["variantName"]
       59 ORK                              R9 R10 K12 [""]
       60 GETTABLEKS                       R10 R1 K14 ["color"]
       62 CALL                             R4 6 0
       63 GETUPVAL                         R4 4
       64 GETTABLEKS                       R4 R4 K10 ["set"]
       66 GETTABLEKS                       R5 R0 K1 ["terrain"]
       68 MOVE                             R6 R3
       69 GETUPVAL                         R7 3
       70 GETTABLEKS                       R7 R7 K15 ["getNextGeneratedName"]
       72 MOVE                             R8 R2
       73 GETTABLEKS                       R9 R1 K16 ["name"]
       75 CALL                             R7 2 -1
       76 CALL                             R4 -1 0
       77 GETTABLEKS                       R4 R0 K17 ["historyService"]
       79 GETTABLEKS                       R4 R4 K18 ["setWaypoint"]
       81 LOADK                            R5 K19 ["TerrainPaletteSlotAdded"]
       82 CALL                             R4 1 0
       83 GETTABLEKS                       R4 R0 K20 ["onCatalogChanged"]
       85 JUMPIFEQKNIL                     R4 ; [+4]
       87 GETTABLEKS                       R4 R0 K20 ["onCatalogChanged"]
       89 CALL                             R4 0 0
       90 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Domain"]
       11 GETTABLEKS                       R2 R2 K7 ["SlotCollection"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Libraries"]
       18 GETTABLEKS                       R3 R3 K9 ["SlotNames"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Domain"]
       25 GETTABLEKS                       R4 R4 K10 ["TerrainSlotTypes"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K8 ["Libraries"]
       32 GETTABLEKS                       R5 R5 K11 ["TerrainSlotApi"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K8 ["Libraries"]
       39 GETTABLEKS                       R6 R6 K12 ["TerrainSlots"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K13 ["Flags"]
       46 GETTABLEKS                       R7 R7 K14 ["getFFlagTerrainPaletteRemoveWaterMaterial"]
       48 CALL                             R6 1 1
       49 NEWTABLE                         R7 1 0
       51 DUPCLOSURE                       R8 K15 [PROTO_0]
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R5
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R2
       57 SETTABLEKS                       R8 R7 K16 ["createSlot"]
       59 RETURN                           R7 1
