PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onCatalogChanged"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+13]
        3 JUMPIFNOTEQKS                    R0 K0 ["recentlyUsed"] ; [+12]
        5 GETUPVAL                         R3 1
        6 JUMPIFNOTEQKNIL                  R3 ; [+2]
        8 LOADB                            R2 0 +1
        9 LOADB                            R2 1
       10 FASTCALL1                        ASSERT R2 ; [+2]
       11 GETIMPORT                        R1 K2 [assert]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 1
       15 CALL                             R1 0 0
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K3 ["onSortTypeChanged"]
       19 MOVE                             R2 R0
       20 CALL                             R1 1 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["record"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K1 ["onSlotSelected"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnUndo"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["Connect"]
        6 CALL                             R0 2 1
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K2 ["OnRedo"]
       10 GETUPVAL                         R3 1
       11 NAMECALL                         R1 R1 K1 ["Connect"]
       13 CALL                             R1 2 1
       14 NEWCLOSURE                       R2 P0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R1
       17 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["SetWaypoint"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 DUPTABLE                         R9 K2 [{"name", "slotIndex"}]
        7 GETTABLEKS                       R10 R6 K3 ["displayName"]
        9 SETTABLEKS                       R10 R9 K0 ["name"]
       11 GETTABLEKS                       R10 R6 K1 ["slotIndex"]
       13 SETTABLEKS                       R10 R9 K1 ["slotIndex"]
       15 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       17 MOVE                             R8 R1
       18 GETIMPORT                        R7 K6 [table.insert]
       20 CALL                             R7 2 0
       21 FORGLOOP                         R2 2 ; [-16]
       23 GETUPVAL                         R3 1
       24 GETTABLEKS                       R3 R3 K7 ["TerrainSlotMutations"]
       26 GETTABLEKS                       R3 R3 K8 ["createSlot"]
       28 DUPTABLE                         R4 K13 [{"entries", "historyService", "onCatalogChanged", "terrain"}]
       29 SETTABLEKS                       R1 R4 K9 ["entries"]
       31 DUPTABLE                         R5 K15 [{"setWaypoint"}]
       32 DUPCLOSURE                       R6 K16 [PROTO_5]
       33 CAPTURE                          UPVAL U2
       34 SETTABLEKS                       R6 R5 K14 ["setWaypoint"]
       36 SETTABLEKS                       R5 R4 K10 ["historyService"]
       38 GETUPVAL                         R5 3
       39 GETTABLEKS                       R5 R5 K11 ["onCatalogChanged"]
       41 SETTABLEKS                       R5 R4 K11 ["onCatalogChanged"]
       43 GETIMPORT                        R5 K18 [workspace]
       45 GETTABLEKS                       R5 R5 K19 ["Terrain"]
       47 SETTABLEKS                       R5 R4 K12 ["terrain"]
       49 MOVE                             R5 R0
       50 FASTPCALL                        pcall 3 ; [+2]
       51 GETIMPORT                        R2 K21 [pcall]
       53 CALL                             R2 3 2
       54 JUMPIF                           R2 ; [+3]
       55 LOADNIL                          R4
       56 LOADK                            R5 K22 ["mutationFailed"]
       57 RETURN                           R4 2
       58 JUMPIFNOTEQKNIL                  R3 ; [+4]
       60 LOADNIL                          R4
       61 LOADK                            R5 K23 ["catalogFull"]
       62 RETURN                           R4 2
       63 GETUPVAL                         R4 4
       64 GETTABLEKS                       R4 R4 K24 ["record"]
       66 MOVE                             R5 R3
       67 CALL                             R4 1 0
       68 GETUPVAL                         R4 3
       69 GETTABLEKS                       R4 R4 K25 ["onSlotCreated"]
       71 MOVE                             R5 R3
       72 CALL                             R4 1 0
       73 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["initialCatalog"]
        3 GETTABLEKS                       R3 R0 K1 ["refreshKey"]
        5 GETTABLEKS                       R4 R0 K2 ["hostService"]
        7 GETTABLEKS                       R5 R0 K3 ["onCatalogRead"]
        9 GETTABLEKS                       R6 R0 K4 ["onCatalogReadFailed"]
       11 CALL                             R1 5 1
       12 LOADNIL                          R2
       13 LOADNIL                          R3
       14 GETUPVAL                         R4 1
       15 CALL                             R4 0 1
       16 JUMPIFNOT                        R4 ; [+9]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K5 ["useRecentTerrainMaterialSlots"]
       20 GETTABLEKS                       R5 R0 K6 ["sortType"]
       22 CALL                             R4 1 2
       23 MOVE                             R2 R4
       24 MOVE                             R3 R5
       25 JUMP                             ; [+5]
       26 GETUPVAL                         R4 3
       27 GETTABLEKS                       R4 R4 K7 ["read"]
       29 CALL                             R4 0 1
       30 MOVE                             R2 R4
       31 GETUPVAL                         R4 4
       32 NEWCLOSURE                       R5 P0
       33 CAPTURE                          VAL R0
       34 CALL                             R4 1 1
       35 GETUPVAL                         R5 4
       36 NEWCLOSURE                       R6 P1
       37 CAPTURE                          UPVAL U1
       38 CAPTURE                          REF R3
       39 CAPTURE                          VAL R0
       40 CALL                             R5 1 1
       41 GETUPVAL                         R6 4
       42 NEWCLOSURE                       R7 P2
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          VAL R0
       45 CALL                             R6 1 1
       46 GETUPVAL                         R7 5
       47 GETTABLEKS                       R7 R7 K8 ["useEffect"]
       49 NEWCLOSURE                       R8 P3
       50 CAPTURE                          UPVAL U6
       51 CAPTURE                          VAL R4
       52 NEWTABLE                         R9 0 1
       54 MOVE                             R10 R4
       55 SETLIST                          R9 R10 1 [1]
       57 CALL                             R7 2 0
       58 GETUPVAL                         R7 4
       59 NEWCLOSURE                       R8 P4
       60 CAPTURE                          VAL R1
       61 CAPTURE                          UPVAL U2
       62 CAPTURE                          UPVAL U6
       63 CAPTURE                          VAL R0
       64 CAPTURE                          UPVAL U3
       65 CALL                             R7 1 1
       66 GETUPVAL                         R8 5
       67 GETTABLEKS                       R8 R8 K9 ["createElement"]
       69 GETUPVAL                         R9 7
       70 DUPTABLE                         R10 K24 [{"catalog", "onCreateSlot", "onEditSlot", "onInvalidSourceChanged", "onQuickAddOpened", "onQuickAddResult", "onSlotSelected", "onSearchNoResults", "onSearchUsed", "onSortTypeChanged", "onViewTypeChanged", "recentlyUsedSlots", "request", "sortType", "viewType"}]
       71 SETTABLEKS                       R1 R10 K10 ["catalog"]
       73 SETTABLEKS                       R7 R10 K11 ["onCreateSlot"]
       75 GETTABLEKS                       R11 R0 K12 ["onEditSlot"]
       77 SETTABLEKS                       R11 R10 K12 ["onEditSlot"]
       79 GETTABLEKS                       R11 R0 K13 ["onInvalidSourceChanged"]
       81 SETTABLEKS                       R11 R10 K13 ["onInvalidSourceChanged"]
       83 GETTABLEKS                       R11 R0 K14 ["onQuickAddOpened"]
       85 SETTABLEKS                       R11 R10 K14 ["onQuickAddOpened"]
       87 GETTABLEKS                       R11 R0 K15 ["onQuickAddResult"]
       89 SETTABLEKS                       R11 R10 K15 ["onQuickAddResult"]
       91 SETTABLEKS                       R6 R10 K16 ["onSlotSelected"]
       93 GETTABLEKS                       R11 R0 K17 ["onSearchNoResults"]
       95 SETTABLEKS                       R11 R10 K17 ["onSearchNoResults"]
       97 GETTABLEKS                       R11 R0 K18 ["onSearchUsed"]
       99 SETTABLEKS                       R11 R10 K18 ["onSearchUsed"]
      101 SETTABLEKS                       R5 R10 K19 ["onSortTypeChanged"]
      103 GETTABLEKS                       R11 R0 K20 ["onViewTypeChanged"]
      105 SETTABLEKS                       R11 R10 K20 ["onViewTypeChanged"]
      107 SETTABLEKS                       R2 R10 K21 ["recentlyUsedSlots"]
      109 GETTABLEKS                       R11 R0 K22 ["request"]
      111 SETTABLEKS                       R11 R10 K22 ["request"]
      113 GETTABLEKS                       R11 R0 K6 ["sortType"]
      115 SETTABLEKS                       R11 R10 K6 ["sortType"]
      117 GETTABLEKS                       R11 R0 K23 ["viewType"]
      119 SETTABLEKS                       R11 R10 K23 ["viewType"]
      121 CALL                             R8 2 -1
      122 CLOSEUPVALS                      R3
      123 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialPicker"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["TerrainPalette"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Components"]
       34 GETTABLEKS                       R5 R5 K12 ["TerrainMaterialPickerView"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Hooks"]
       43 GETTABLEKS                       R6 R6 K14 ["useTerrainMaterialCatalog"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Types"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K10 ["Src"]
       57 GETTABLEKS                       R8 R8 K16 ["Flags"]
       59 GETTABLEKS                       R8 R8 K17 ["getFFlagTerrainPaletteViewSort"]
       61 CALL                             R7 1 1
       62 GETTABLEKS                       R8 R3 K18 ["RecentTerrainMaterialSlots"]
       64 GETTABLEKS                       R9 R2 K19 ["useEventCallback"]
       66 GETIMPORT                        R10 K21 [game]
       68 LOADK                            R12 K22 ["ChangeHistoryService"]
       69 NAMECALL                         R10 R10 K23 ["GetService"]
       71 CALL                             R10 2 1
       72 DUPCLOSURE                       R11 K24 [PROTO_7]
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R3
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R10
       80 CAPTURE                          VAL R4
       81 RETURN                           R11 1
