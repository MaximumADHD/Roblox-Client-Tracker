PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+7]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["createElement"]
        6 GETUPVAL                         R2 2
        7 MOVE                             R3 R0
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K1 ["useContext"]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K2 ["Contexts"]
       16 GETTABLEKS                       R2 R2 K3 ["Localization"]
       18 GETTABLEKS                       R2 R2 K4 ["Context"]
       20 CALL                             R1 1 1
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K0 ["createElement"]
       24 GETUPVAL                         R3 4
       25 DUPTABLE                         R4 K15 [{"isDisabled", "isOpen", "onPressedOutside", "onSortTypeChanged", "onToggle", "onViewTypeChanged", "overlayGui", "sortType", "viewType", "labels"}]
       26 GETTABLEKS                       R5 R0 K5 ["isDisabled"]
       28 SETTABLEKS                       R5 R4 K5 ["isDisabled"]
       30 GETTABLEKS                       R5 R0 K6 ["isOpen"]
       32 SETTABLEKS                       R5 R4 K6 ["isOpen"]
       34 GETTABLEKS                       R5 R0 K7 ["onPressedOutside"]
       36 SETTABLEKS                       R5 R4 K7 ["onPressedOutside"]
       38 GETTABLEKS                       R5 R0 K8 ["onSortTypeChanged"]
       40 SETTABLEKS                       R5 R4 K8 ["onSortTypeChanged"]
       42 GETTABLEKS                       R5 R0 K9 ["onToggle"]
       44 SETTABLEKS                       R5 R4 K9 ["onToggle"]
       46 GETTABLEKS                       R5 R0 K10 ["onViewTypeChanged"]
       48 SETTABLEKS                       R5 R4 K10 ["onViewTypeChanged"]
       50 GETTABLEKS                       R5 R0 K11 ["overlayGui"]
       52 SETTABLEKS                       R5 R4 K11 ["overlayGui"]
       54 GETTABLEKS                       R5 R0 K12 ["sortType"]
       56 SETTABLEKS                       R5 R4 K12 ["sortType"]
       58 GETTABLEKS                       R5 R0 K13 ["viewType"]
       60 SETTABLEKS                       R5 R4 K13 ["viewType"]
       62 DUPTABLE                         R5 K24 [{"view", "sort", "grid", "list", "name", "recentlyUsed", "slotNumber", "tooltip"}]
       63 LOADK                            R8 K25 ["Plugin"]
       64 LOADK                            R9 K26 ["ViewGroup"]
       65 NAMECALL                         R6 R1 K27 ["getText"]
       67 CALL                             R6 3 1
       68 SETTABLEKS                       R6 R5 K16 ["view"]
       70 LOADK                            R8 K25 ["Plugin"]
       71 LOADK                            R9 K28 ["SortGroup"]
       72 NAMECALL                         R6 R1 K27 ["getText"]
       74 CALL                             R6 3 1
       75 SETTABLEKS                       R6 R5 K17 ["sort"]
       77 LOADK                            R8 K25 ["Plugin"]
       78 LOADK                            R9 K29 ["GridViewLabel"]
       79 NAMECALL                         R6 R1 K27 ["getText"]
       81 CALL                             R6 3 1
       82 SETTABLEKS                       R6 R5 K18 ["grid"]
       84 LOADK                            R8 K25 ["Plugin"]
       85 LOADK                            R9 K30 ["ListViewLabel"]
       86 NAMECALL                         R6 R1 K27 ["getText"]
       88 CALL                             R6 3 1
       89 SETTABLEKS                       R6 R5 K19 ["list"]
       91 LOADK                            R8 K25 ["Plugin"]
       92 LOADK                            R9 K31 ["NameLabel"]
       93 NAMECALL                         R6 R1 K27 ["getText"]
       95 CALL                             R6 3 1
       96 SETTABLEKS                       R6 R5 K20 ["name"]
       98 LOADK                            R8 K25 ["Plugin"]
       99 LOADK                            R9 K32 ["RecentlyUsedLabel"]
      100 NAMECALL                         R6 R1 K27 ["getText"]
      102 CALL                             R6 3 1
      103 SETTABLEKS                       R6 R5 K21 ["recentlyUsed"]
      105 LOADK                            R8 K25 ["Plugin"]
      106 LOADK                            R9 K33 ["SlotNumberLabel"]
      107 NAMECALL                         R6 R1 K27 ["getText"]
      109 CALL                             R6 3 1
      110 SETTABLEKS                       R6 R5 K22 ["slotNumber"]
      112 LOADK                            R8 K25 ["Plugin"]
      113 LOADK                            R9 K34 ["ViewSortTooltip"]
      114 NAMECALL                         R6 R1 K27 ["getText"]
      116 CALL                             R6 3 1
      117 SETTABLEKS                       R6 R5 K23 ["tooltip"]
      119 SETTABLEKS                       R5 R4 K14 ["labels"]
      121 CALL                             R2 2 -1
      122 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["MaterialPicker"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["TerrainPalette"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETIMPORT                        R6 K1 [script]
       39 GETTABLEKS                       R6 R6 K11 ["Legacy"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Flags"]
       48 GETTABLEKS                       R7 R7 K14 ["getFFlagTerrainPaletteViewSort"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R4 K15 ["Components"]
       53 GETTABLEKS                       R7 R7 K16 ["ViewSortMenu"]
       55 DUPCLOSURE                       R8 K17 [PROTO_0]
       56 CAPTURE                          VAL R6
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R7
       61 RETURN                           R8 1
