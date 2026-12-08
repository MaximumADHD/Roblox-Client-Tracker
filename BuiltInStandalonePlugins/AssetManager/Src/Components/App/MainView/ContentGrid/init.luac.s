PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R2
        2 NAMECALL                         R0 R0 K0 ["setContentGrid"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+7]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["current"]
        8 NAMECALL                         R0 R0 K1 ["setContentGrid"]
       10 CALL                             R0 2 0
       11 NEWCLOSURE                       R0 P0
       12 CAPTURE                          UPVAL U1
       13 RETURN                           R0 1

PROTO_2:
        0 DUPTABLE                         R4 K5 [{"Cell", "ParentScope", "Key", "Size", "Position"}]
        1 SETTABLEKS                       R0 R4 K0 ["Cell"]
        3 GETUPVAL                         R5 0
        4 SETTABLEKS                       R5 R4 K1 ["ParentScope"]
        6 SETTABLEKS                       R1 R4 K2 ["Key"]
        8 SETTABLEKS                       R3 R4 K3 ["Size"]
       10 SETTABLEKS                       R2 R4 K4 ["Position"]
       12 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["requestNextPage"]
        4 CALL                             R2 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["UiZone"]
        4 GETTABLEKS                       R2 R2 K1 ["Browser"]
        6 NAMECALL                         R0 R0 K2 ["handleMouse1Click"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["UiZone"]
        4 GETTABLEKS                       R2 R2 K1 ["Browser"]
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 GETUPVAL                         R5 2
        9 NAMECALL                         R0 R0 K2 ["handleMouse2Click"]
       11 CALL                             R0 5 0
       12 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K0 ["use"]
       11 CALL                             R3 0 1
       12 GETUPVAL                         R4 3
       13 CALL                             R4 0 1
       14 GETUPVAL                         R5 4
       15 CALL                             R5 0 1
       16 GETUPVAL                         R6 5
       17 CALL                             R6 0 1
       18 GETTABLEKS                       R7 R6 K1 ["GridSize"]
       20 GETUPVAL                         R9 6
       21 GETTABLEKS                       R9 R9 K2 ["CellDataHeightWithTwoLineName"]
       23 ADD                              R8 R7 R9
       24 GETUPVAL                         R9 7
       25 CALL                             R9 0 2
       26 LOADB                            R11 0
       27 LOADN                            R12 0
       28 JUMPIFNOTLT                      R12 R10 ; [+6]
       30 LENGTH                           R12 R5
       31 JUMPIFLT                         R10 R12 ; [+2]
       33 LOADB                            R11 0 +1
       34 LOADB                            R11 1
       35 GETUPVAL                         R12 8
       36 GETUPVAL                         R13 9
       37 GETTABLEKS                       R13 R13 K3 ["MenuContext"]
       39 GETTABLEKS                       R13 R13 K4 ["Asset"]
       41 CALL                             R12 1 1
       42 GETUPVAL                         R13 10
       43 LOADNIL                          R14
       44 CALL                             R13 1 1
       45 GETUPVAL                         R14 11
       46 NEWCLOSURE                       R15 P0
       47 CAPTURE                          VAL R13
       48 CAPTURE                          VAL R3
       49 NEWTABLE                         R16 0 1
       51 GETTABLEKS                       R17 R13 K5 ["current"]
       53 SETLIST                          R16 R17 1 [1]
       55 CALL                             R14 2 0
       56 GETUPVAL                         R14 12
       57 CALL                             R14 0 1
       58 GETTABLEKS                       R14 R14 K6 ["Groups"]
       60 DUPTABLE                         R15 K8 [{"View"}]
       61 GETUPVAL                         R16 13
       62 GETTABLEKS                       R16 R16 K9 ["createElement"]
       64 GETUPVAL                         R17 14
       65 DUPTABLE                         R18 K19 [{"Cells", "CellGroups", "CellGroupHeader", "CellSize", "CellPadding", "GetCellProps", "CellComponent", "OnLoadRange", "ref"}]
       66 SETTABLEKS                       R5 R18 K10 ["Cells"]
       68 SETTABLEKS                       R14 R18 K11 ["CellGroups"]
       70 DUPTABLE                         R19 K24 [{["HeaderComponent"], ["Size"], ["Collapsible"] = False}]
       71 GETUPVAL                         R20 15
       72 SETTABLEKS                       R20 R19 K20 ["HeaderComponent"]
       74 GETIMPORT                        R20 K27 [UDim2.new]
       76 LOADN                            R21 1
       77 LOADN                            R22 0
       78 LOADN                            R23 0
       79 GETUPVAL                         R24 6
       80 GETTABLEKS                       R24 R24 K28 ["SectionHeaderHeight"]
       82 CALL                             R20 4 1
       83 SETTABLEKS                       R20 R19 K21 ["Size"]
       85 SETTABLEKS                       R19 R18 K12 ["CellGroupHeader"]
       87 GETIMPORT                        R19 K30 [UDim2.fromOffset]
       89 MOVE                             R20 R7
       90 MOVE                             R21 R8
       91 CALL                             R19 2 1
       92 SETTABLEKS                       R19 R18 K13 ["CellSize"]
       94 JUMPIFNOT                        R11 ; [+2]
       95 MOVE                             R19 R9
       96 JUMP                             ; [+3]
       97 GETUPVAL                         R19 6
       98 GETTABLEKS                       R19 R19 K31 ["GridCellPadding"]
      100 SETTABLEKS                       R19 R18 K14 ["CellPadding"]
      102 NEWCLOSURE                       R19 P1
      103 CAPTURE                          VAL R4
      104 SETTABLEKS                       R19 R18 K15 ["GetCellProps"]
      106 GETUPVAL                         R19 16
      107 SETTABLEKS                       R19 R18 K16 ["CellComponent"]
      109 NEWCLOSURE                       R19 P2
      110 CAPTURE                          VAL R2
      111 SETTABLEKS                       R19 R18 K17 ["OnLoadRange"]
      113 SETTABLEKS                       R13 R18 K18 ["ref"]
      115 CALL                             R16 2 1
      116 SETTABLEKS                       R16 R15 K7 ["View"]
      118 GETUPVAL                         R16 13
      119 GETTABLEKS                       R16 R16 K9 ["createElement"]
      121 GETUPVAL                         R17 17
      122 GETTABLEKS                       R17 R17 K7 ["View"]
      124 DUPTABLE                         R18 K40 [{["LayoutOrder"], ["onActivated"], ["onSecondaryActivated"], ["stateLayer"], ["tag"] = "col align-x-center fill size-full", ["testId"] = "content-grid"}]
      125 GETTABLEKS                       R19 R0 K32 ["LayoutOrder"]
      127 SETTABLEKS                       R19 R18 K32 ["LayoutOrder"]
      129 NEWCLOSURE                       R19 P3
      130 CAPTURE                          VAL R1
      131 CAPTURE                          UPVAL U9
      132 SETTABLEKS                       R19 R18 K33 ["onActivated"]
      134 NEWCLOSURE                       R19 P4
      135 CAPTURE                          VAL R1
      136 CAPTURE                          UPVAL U9
      137 CAPTURE                          VAL R12
      138 SETTABLEKS                       R19 R18 K34 ["onSecondaryActivated"]
      140 DUPTABLE                         R19 K42 [{"affordance"}]
      141 GETUPVAL                         R20 17
      142 GETTABLEKS                       R20 R20 K43 ["Enums"]
      144 GETTABLEKS                       R20 R20 K44 ["StateLayerAffordance"]
      146 GETTABLEKS                       R20 R20 K45 ["None"]
      148 SETTABLEKS                       R20 R19 K41 ["affordance"]
      150 SETTABLEKS                       R19 R18 K35 ["stateLayer"]
      152 MOVE                             R19 R15
      153 CALL                             R16 3 -1
      154 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Resources"]
       34 GETTABLEKS                       R5 R5 K12 ["StyleConstants"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Types"]
       43 CALL                             R5 1 1
       44 GETTABLEKS                       R6 R2 K14 ["UI"]
       46 GETTABLEKS                       R7 R6 K15 ["Grid"]
       48 GETIMPORT                        R8 K5 [require]
       50 GETIMPORT                        R9 K1 [script]
       52 GETTABLEKS                       R9 R9 K16 ["ItemCell"]
       54 CALL                             R8 1 1
       55 GETIMPORT                        R9 K5 [require]
       57 GETTABLEKS                       R10 R0 K10 ["Src"]
       59 GETTABLEKS                       R10 R10 K17 ["Components"]
       61 GETTABLEKS                       R10 R10 K18 ["Shared"]
       63 GETTABLEKS                       R10 R10 K19 ["SearchSectionHeader"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K5 [require]
       68 GETTABLEKS                       R11 R0 K10 ["Src"]
       70 GETTABLEKS                       R11 R11 K20 ["Controllers"]
       72 GETTABLEKS                       R11 R11 K21 ["Input"]
       74 CALL                             R10 1 1
       75 GETIMPORT                        R11 K5 [require]
       77 GETTABLEKS                       R12 R0 K10 ["Src"]
       79 GETTABLEKS                       R12 R12 K20 ["Controllers"]
       81 GETTABLEKS                       R12 R12 K22 ["ItemsController"]
       83 CALL                             R11 1 1
       84 GETIMPORT                        R12 K5 [require]
       86 GETTABLEKS                       R13 R0 K10 ["Src"]
       88 GETTABLEKS                       R13 R13 K20 ["Controllers"]
       90 GETTABLEKS                       R13 R13 K23 ["LayoutController"]
       92 CALL                             R12 1 1
       93 GETTABLEKS                       R13 R3 K24 ["useEffect"]
       95 GETTABLEKS                       R14 R3 K25 ["useRef"]
       97 GETIMPORT                        R15 K5 [require]
       99 GETTABLEKS                       R16 R0 K10 ["Src"]
      101 GETTABLEKS                       R16 R16 K26 ["Hooks"]
      103 GETTABLEKS                       R16 R16 K27 ["useContextMenu"]
      105 CALL                             R15 1 1
      106 GETIMPORT                        R16 K5 [require]
      108 GETTABLEKS                       R17 R0 K10 ["Src"]
      110 GETTABLEKS                       R17 R17 K26 ["Hooks"]
      112 GETTABLEKS                       R17 R17 K28 ["useCurrentScope"]
      114 CALL                             R16 1 1
      115 GETIMPORT                        R17 K5 [require]
      117 GETTABLEKS                       R18 R0 K10 ["Src"]
      119 GETTABLEKS                       R18 R18 K26 ["Hooks"]
      121 GETTABLEKS                       R18 R18 K29 ["useGridCellPadding"]
      123 CALL                             R17 1 1
      124 GETIMPORT                        R18 K5 [require]
      126 GETTABLEKS                       R19 R0 K10 ["Src"]
      128 GETTABLEKS                       R19 R19 K26 ["Hooks"]
      130 GETTABLEKS                       R19 R19 K30 ["useItems"]
      132 CALL                             R18 1 1
      133 GETIMPORT                        R19 K5 [require]
      135 GETTABLEKS                       R20 R0 K10 ["Src"]
      137 GETTABLEKS                       R20 R20 K26 ["Hooks"]
      139 GETTABLEKS                       R20 R20 K31 ["useLayoutInfo"]
      141 CALL                             R19 1 1
      142 GETIMPORT                        R20 K5 [require]
      144 GETTABLEKS                       R21 R0 K10 ["Src"]
      146 GETTABLEKS                       R21 R21 K26 ["Hooks"]
      148 GETTABLEKS                       R21 R21 K32 ["useSearchSections"]
      150 CALL                             R20 1 1
      151 DUPCLOSURE                       R21 K33 [PROTO_6]
      152 CAPTURE                          VAL R10
      153 CAPTURE                          VAL R11
      154 CAPTURE                          VAL R12
      155 CAPTURE                          VAL R16
      156 CAPTURE                          VAL R18
      157 CAPTURE                          VAL R19
      158 CAPTURE                          VAL R4
      159 CAPTURE                          VAL R17
      160 CAPTURE                          VAL R15
      161 CAPTURE                          VAL R5
      162 CAPTURE                          VAL R14
      163 CAPTURE                          VAL R13
      164 CAPTURE                          VAL R20
      165 CAPTURE                          VAL R3
      166 CAPTURE                          VAL R7
      167 CAPTURE                          VAL R9
      168 CAPTURE                          VAL R8
      169 CAPTURE                          VAL R1
      170 RETURN                           R21 1
