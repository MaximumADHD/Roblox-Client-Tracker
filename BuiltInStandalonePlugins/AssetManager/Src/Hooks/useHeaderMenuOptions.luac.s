PROTO_0:
        0 DUPTABLE                         R1 K1 [{"items"}]
        1 SETTABLEKS                       R0 R1 K0 ["items"]
        3 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R2
        2 GETUPVAL                         R3 1
        3 NAMECALL                         R0 R0 K0 ["setBrowserLayout"]
        5 CALL                             R0 3 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["ViewType"]
        3 GETTABLEKS                       R2 R2 K1 ["Grid"]
        5 JUMPIFEQ                         R0 R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 JUMPIFNOT                        R1 ; [+7]
       10 GETUPVAL                         R2 1
       11 LOADK                            R4 K2 ["HeaderBar"]
       12 LOADK                            R5 K3 ["ViewTypeSelectGrid"]
       13 NAMECALL                         R2 R2 K4 ["getText"]
       15 CALL                             R2 3 1
       16 JUMP                             ; [+6]
       17 GETUPVAL                         R2 1
       18 LOADK                            R4 K2 ["HeaderBar"]
       19 LOADK                            R5 K5 ["ViewTypeSelectList"]
       20 NAMECALL                         R2 R2 K4 ["getText"]
       22 CALL                             R2 3 1
       23 JUMPIFNOT                        R1 ; [+8]
       24 GETUPVAL                         R3 2
       25 GETTABLEKS                       R3 R3 K6 ["Enums"]
       27 GETTABLEKS                       R3 R3 K7 ["IconName"]
       29 GETTABLEKS                       R3 R3 K1 ["Grid"]
       31 JUMP                             ; [+7]
       32 GETUPVAL                         R3 2
       33 GETTABLEKS                       R3 R3 K6 ["Enums"]
       35 GETTABLEKS                       R3 R3 K7 ["IconName"]
       37 GETTABLEKS                       R3 R3 K8 ["ListBulleted"]
       39 DUPTABLE                         R4 K14 [{"id", "icon", "isChecked", "text", "onActivated"}]
       40 GETUPVAL                         R5 3
       41 CALL                             R5 0 1
       42 SETTABLEKS                       R5 R4 K9 ["id"]
       44 SETTABLEKS                       R3 R4 K10 ["icon"]
       46 GETUPVAL                         R6 4
       47 GETTABLEKS                       R6 R6 K0 ["ViewType"]
       49 JUMPIFEQ                         R6 R0 ; [+2]
       51 LOADB                            R5 0 +1
       52 LOADB                            R5 1
       53 SETTABLEKS                       R5 R4 K11 ["isChecked"]
       55 SETTABLEKS                       R2 R4 K12 ["text"]
       57 NEWCLOSURE                       R5 P0
       58 CAPTURE                          UPVAL U5
       59 CAPTURE                          VAL R0
       60 SETTABLEKS                       R5 R4 K13 ["onActivated"]
       62 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ViewType"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["ViewType"]
        6 GETTABLEKS                       R1 R1 K1 ["Grid"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+7]
       10 GETUPVAL                         R0 2
       11 GETUPVAL                         R2 3
       12 NAMECALL                         R0 R0 K2 ["setBrowserLayout"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R0 2
       17 LOADNIL                          R2
       18 LOADNIL                          R3
       19 GETUPVAL                         R4 4
       20 NAMECALL                         R0 R0 K2 ["setBrowserLayout"]
       22 CALL                             R0 4 0
       23 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R3 K4 [{"id", "isChecked", "text", "onActivated"}]
        1 GETUPVAL                         R4 0
        2 CALL                             R4 0 1
        3 SETTABLEKS                       R4 R3 K0 ["id"]
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K5 ["ViewType"]
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K5 ["ViewType"]
       11 GETTABLEKS                       R6 R6 K6 ["Grid"]
       13 JUMPIFNOTEQ                      R5 R6 ; [+9]
       15 GETUPVAL                         R5 1
       16 GETTABLEKS                       R5 R5 K7 ["GridSize"]
       18 JUMPIFEQ                         R5 R1 ; [+2]
       20 LOADB                            R4 0 +1
       21 LOADB                            R4 1
       22 JUMP                             ; [+7]
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K8 ["ListRowHeight"]
       26 JUMPIFEQ                         R5 R2 ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 SETTABLEKS                       R4 R3 K1 ["isChecked"]
       32 GETUPVAL                         R4 3
       33 LOADK                            R6 K9 ["CompactOptions"]
       34 LOADK                            R7 K10 ["ViewSize%*"]
       35 MOVE                             R9 R0
       36 NAMECALL                         R7 R7 K11 ["format"]
       38 CALL                             R7 2 1
       39 NAMECALL                         R4 R4 K12 ["getText"]
       41 CALL                             R4 3 1
       42 SETTABLEKS                       R4 R3 K2 ["text"]
       44 NEWCLOSURE                       R4 P0
       45 CAPTURE                          UPVAL U1
       46 CAPTURE                          UPVAL U2
       47 CAPTURE                          UPVAL U4
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R2
       50 SETTABLEKS                       R4 R3 K3 ["onActivated"]
       52 RETURN                           R3 1

PROTO_5:
        0 GETTABLEKS                       R4 R0 K0 ["LayoutController"]
        2 GETTABLEKS                       R5 R0 K1 ["Localization"]
        4 NEWCLOSURE                       R6 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R5
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R3
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R4
       11 NEWCLOSURE                       R7 P1
       12 CAPTURE                          VAL R3
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R5
       16 CAPTURE                          VAL R4
       17 NEWTABLE                         R8 0 2
       19 NEWTABLE                         R10 0 2
       21 MOVE                             R11 R6
       22 GETUPVAL                         R12 0
       23 GETTABLEKS                       R12 R12 K2 ["ViewType"]
       25 GETTABLEKS                       R12 R12 K3 ["List"]
       27 CALL                             R11 1 1
       28 MOVE                             R12 R6
       29 GETUPVAL                         R13 0
       30 GETTABLEKS                       R13 R13 K2 ["ViewType"]
       32 GETTABLEKS                       R13 R13 K4 ["Grid"]
       34 CALL                             R12 1 1
       35 SETLIST                          R10 R11 2 [1]
       37 DUPTABLE                         R9 K6 [{"items"}]
       38 SETTABLEKS                       R10 R9 K5 ["items"]
       40 NEWTABLE                         R11 0 3
       42 MOVE                             R12 R7
       43 LOADK                            R13 K7 ["Small"]
       44 GETUPVAL                         R14 2
       45 GETTABLEKS                       R14 R14 K8 ["GridCellSizeSmall"]
       47 GETUPVAL                         R15 2
       48 GETTABLEKS                       R15 R15 K9 ["ListRowHeightSmall"]
       50 CALL                             R12 3 1
       51 MOVE                             R13 R7
       52 LOADK                            R14 K10 ["Medium"]
       53 GETUPVAL                         R15 2
       54 GETTABLEKS                       R15 R15 K11 ["GridCellSizeMedium"]
       56 GETUPVAL                         R16 2
       57 GETTABLEKS                       R16 R16 K12 ["ListRowHeightMedium"]
       59 CALL                             R13 3 1
       60 MOVE                             R14 R7
       61 LOADK                            R15 K13 ["Large"]
       62 GETUPVAL                         R16 2
       63 GETTABLEKS                       R16 R16 K14 ["GridCellSizeLarge"]
       65 GETUPVAL                         R17 2
       66 GETTABLEKS                       R17 R17 K15 ["ListRowHeightLarge"]
       68 CALL                             R14 3 1
       69 SETLIST                          R11 R12 3 [1]
       71 DUPTABLE                         R10 K6 [{"items"}]
       72 SETTABLEKS                       R11 R10 K5 ["items"]
       74 SETLIST                          R8 R9 2 [1]
       76 NEWTABLE                         R10 0 2
       78 DUPTABLE                         R11 K18 [{"id", "text", "items"}]
       79 MOVE                             R12 R3
       80 CALL                             R12 0 1
       81 SETTABLEKS                       R12 R11 K16 ["id"]
       83 LOADK                            R14 K19 ["HeaderBar"]
       84 LOADK                            R15 K20 ["ViewTypeSelectTooltip"]
       85 NAMECALL                         R12 R5 K21 ["getText"]
       87 CALL                             R12 3 1
       88 SETTABLEKS                       R12 R11 K17 ["text"]
       90 SETTABLEKS                       R8 R11 K5 ["items"]
       92 GETTABLEKS                       R13 R1 K2 ["ViewType"]
       94 GETUPVAL                         R14 0
       95 GETTABLEKS                       R14 R14 K2 ["ViewType"]
       97 GETTABLEKS                       R14 R14 K4 ["Grid"]
       99 JUMPIFNOTEQ                      R13 R14 ; [+16]
      101 DUPTABLE                         R12 K18 [{"id", "text", "items"}]
      102 MOVE                             R13 R3
      103 CALL                             R13 0 1
      104 SETTABLEKS                       R13 R12 K16 ["id"]
      106 LOADK                            R15 K19 ["HeaderBar"]
      107 LOADK                            R16 K22 ["SortTooltip"]
      108 NAMECALL                         R13 R5 K21 ["getText"]
      110 CALL                             R13 3 1
      111 SETTABLEKS                       R13 R12 K17 ["text"]
      113 SETTABLEKS                       R2 R12 K5 ["items"]
      115 JUMP                             ; [+1]
      116 LOADNIL                          R12
      117 SETLIST                          R10 R11 2 [1]
      119 DUPTABLE                         R9 K6 [{"items"}]
      120 SETTABLEKS                       R10 R9 K5 ["items"]
      122 RETURN                           R9 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 0
        2 ADDK                             R1 R1 K0 [1]
        3 SETUPVAL                         R1 0
        4 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["refreshAll"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["context"]
        2 GETTABLEKS                       R2 R1 K1 ["ItemsController"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 NEWTABLE                         R4 0 0
        8 LOADN                            R5 1
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          REF R5
       11 GETTABLEKS                       R7 R0 K3 ["isCompact"]
       13 JUMPIFNOT                        R7 ; [+33]
       14 GETTABLEKS                       R7 R0 K4 ["isSearch"]
       16 JUMPIF                           R7 ; [+30]
       17 NEWTABLE                         R8 0 1
       19 DUPTABLE                         R9 K8 [{"id", "text", "onActivated"}]
       20 MOVE                             R10 R5
       21 ADDK                             R5 R5 K9 [1]
       22 SETTABLEKS                       R10 R9 K5 ["id"]
       24 LOADK                            R12 K10 ["Tooltip"]
       25 LOADK                            R13 K11 ["Refresh"]
       26 NAMECALL                         R10 R3 K12 ["getText"]
       28 CALL                             R10 3 1
       29 SETTABLEKS                       R10 R9 K6 ["text"]
       31 NEWCLOSURE                       R10 P1
       32 CAPTURE                          VAL R2
       33 SETTABLEKS                       R10 R9 K7 ["onActivated"]
       35 SETLIST                          R8 R9 1 [1]
       37 DUPTABLE                         R7 K14 [{"items"}]
       38 SETTABLEKS                       R8 R7 K13 ["items"]
       40 FASTCALL2                        TABLE_INSERT R4 R7 ; [+5]
       42 MOVE                             R9 R4
       43 MOVE                             R10 R7
       44 GETIMPORT                        R8 K17 [table.insert]
       46 CALL                             R8 2 0
       47 GETTABLEKS                       R7 R0 K3 ["isCompact"]
       49 JUMPIFNOT                        R7 ; [+14]
       50 GETUPVAL                         R9 0
       51 MOVE                             R10 R1
       52 GETTABLEKS                       R11 R0 K18 ["layoutInfo"]
       54 GETTABLEKS                       R12 R0 K19 ["sortOptions"]
       56 MOVE                             R13 R6
       57 CALL                             R9 4 1
       58 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       60 MOVE                             R8 R4
       61 GETIMPORT                        R7 K17 [table.insert]
       63 CALL                             R7 2 0
       64 GETTABLEKS                       R7 R0 K4 ["isSearch"]
       66 JUMPIFNOT                        R7 ; [+3]
       67 GETTABLEKS                       R7 R0 K20 ["isOmnisearchEnabled"]
       69 JUMPIFNOT                        R7 ; [+10]
       70 MOVE                             R8 R4
       71 GETUPVAL                         R9 1
       72 GETTABLEKS                       R10 R0 K21 ["filterTypes"]
       74 MOVE                             R11 R6
       75 CALL                             R9 2 -1
       76 FASTCALL                         TABLE_INSERT ; [+2]
       77 GETIMPORT                        R7 K17 [table.insert]
       79 CALL                             R7 -1 0
       80 CLOSEUPVALS                      R5
       81 RETURN                           R4 1

PROTO_9:
        0 DUPTABLE                         R0 K3 [{"LayoutController", "ItemsController", "Localization"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K4 ["use"]
        4 CALL                             R1 0 1
        5 SETTABLEKS                       R1 R0 K0 ["LayoutController"]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K4 ["use"]
       10 CALL                             R1 0 1
       11 SETTABLEKS                       R1 R0 K1 ["ItemsController"]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K4 ["use"]
       16 CALL                             R1 0 1
       17 SETTABLEKS                       R1 R0 K2 ["Localization"]
       19 GETUPVAL                         R1 3
       20 DUPTABLE                         R2 K12 [{"context", "layoutInfo", "sortOptions", "filterTypes", "isCompact", "isSearch", "isOmnisearchEnabled"}]
       21 SETTABLEKS                       R0 R2 K5 ["context"]
       23 GETUPVAL                         R3 4
       24 SETTABLEKS                       R3 R2 K6 ["layoutInfo"]
       26 GETUPVAL                         R3 5
       27 SETTABLEKS                       R3 R2 K7 ["sortOptions"]
       29 GETUPVAL                         R3 6
       30 SETTABLEKS                       R3 R2 K8 ["filterTypes"]
       32 GETUPVAL                         R3 7
       33 SETTABLEKS                       R3 R2 K9 ["isCompact"]
       35 GETUPVAL                         R3 8
       36 SETTABLEKS                       R3 R2 K10 ["isSearch"]
       38 GETUPVAL                         R3 9
       39 SETTABLEKS                       R3 R2 K11 ["isOmnisearchEnabled"]
       41 CALL                             R1 1 1
       42 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 2
        4 GETUPVAL                         R3 2
        5 CALL                             R3 0 1
        6 GETUPVAL                         R4 3
        7 CALL                             R4 0 1
        8 GETUPVAL                         R5 4
        9 CALL                             R5 0 1
       10 GETUPVAL                         R7 5
       11 GETUPVAL                         R8 6
       12 GETTABLEKS                       R8 R8 K0 ["IxpVariable"]
       14 GETTABLEKS                       R8 R8 K1 ["Omnisearch"]
       16 CALL                             R7 1 1
       17 GETUPVAL                         R8 6
       18 GETTABLEKS                       R8 R8 K2 ["IxpValue"]
       20 GETTABLEKS                       R8 R8 K3 ["Experiment"]
       22 JUMPIFEQ                         R7 R8 ; [+2]
       24 LOADB                            R6 0 +1
       25 LOADB                            R6 1
       26 GETTABLEKS                       R7 R5 K4 ["IsSearchRequested"]
       28 GETUPVAL                         R8 7
       29 GETTABLEKS                       R8 R8 K5 ["useMemo"]
       31 NEWCLOSURE                       R9 P0
       32 CAPTURE                          UPVAL U8
       33 CAPTURE                          UPVAL U9
       34 CAPTURE                          UPVAL U10
       35 CAPTURE                          UPVAL U11
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R4
       40 CAPTURE                          VAL R7
       41 CAPTURE                          VAL R6
       42 NEWTABLE                         R10 0 6
       44 MOVE                             R11 R1
       45 MOVE                             R12 R3
       46 MOVE                             R13 R0
       47 MOVE                             R14 R4
       48 MOVE                             R15 R7
       49 MOVE                             R16 R6
       50 SETLIST                          R10 R11 6 [1]
       52 CALL                             R8 2 -1
       53 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Src"]
       39 GETTABLEKS                       R6 R6 K12 ["Resources"]
       41 GETTABLEKS                       R6 R6 K13 ["StyleConstants"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K11 ["Src"]
       48 GETTABLEKS                       R7 R7 K14 ["Types"]
       50 CALL                             R6 1 1
       51 GETTABLEKS                       R7 R3 K15 ["ContextServices"]
       53 GETTABLEKS                       R8 R7 K16 ["Localization"]
       55 GETIMPORT                        R9 K5 [require]
       57 GETTABLEKS                       R10 R0 K11 ["Src"]
       59 GETTABLEKS                       R10 R10 K17 ["Controllers"]
       61 GETTABLEKS                       R10 R10 K18 ["ItemsController"]
       63 CALL                             R9 1 1
       64 GETIMPORT                        R10 K5 [require]
       66 GETTABLEKS                       R11 R0 K11 ["Src"]
       68 GETTABLEKS                       R11 R11 K17 ["Controllers"]
       70 GETTABLEKS                       R11 R11 K19 ["LayoutController"]
       72 CALL                             R10 1 1
       73 GETIMPORT                        R11 K5 [require]
       75 GETTABLEKS                       R12 R0 K11 ["Src"]
       77 GETTABLEKS                       R12 R12 K20 ["Util"]
       79 GETTABLEKS                       R12 R12 K21 ["createFilterMenuItems"]
       81 CALL                             R11 1 1
       82 GETIMPORT                        R12 K5 [require]
       84 GETTABLEKS                       R13 R0 K11 ["Src"]
       86 GETTABLEKS                       R13 R13 K22 ["Hooks"]
       88 GETTABLEKS                       R13 R13 K23 ["useFilterTypeTable"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K5 [require]
       93 GETTABLEKS                       R14 R0 K11 ["Src"]
       95 GETTABLEKS                       R14 R14 K22 ["Hooks"]
       97 GETTABLEKS                       R14 R14 K24 ["useGridSortOptions"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K5 [require]
      102 GETTABLEKS                       R15 R0 K11 ["Src"]
      104 GETTABLEKS                       R15 R15 K22 ["Hooks"]
      106 GETTABLEKS                       R15 R15 K25 ["useIsCompact"]
      108 CALL                             R14 1 1
      109 GETIMPORT                        R15 K5 [require]
      111 GETTABLEKS                       R16 R0 K11 ["Src"]
      113 GETTABLEKS                       R16 R16 K22 ["Hooks"]
      115 GETTABLEKS                       R16 R16 K26 ["useIxpValue"]
      117 CALL                             R15 1 1
      118 GETIMPORT                        R16 K5 [require]
      120 GETTABLEKS                       R17 R0 K11 ["Src"]
      122 GETTABLEKS                       R17 R17 K22 ["Hooks"]
      124 GETTABLEKS                       R17 R17 K27 ["useLayoutInfo"]
      126 CALL                             R16 1 1
      127 GETIMPORT                        R17 K5 [require]
      129 GETTABLEKS                       R18 R0 K11 ["Src"]
      131 GETTABLEKS                       R18 R18 K22 ["Hooks"]
      133 GETTABLEKS                       R18 R18 K28 ["useSearchInfo"]
      135 CALL                             R17 1 1
      136 DUPCLOSURE                       R18 K29 [PROTO_0]
      137 DUPCLOSURE                       R19 K30 [PROTO_5]
      138 CAPTURE                          VAL R6
      139 CAPTURE                          VAL R2
      140 CAPTURE                          VAL R5
      141 DUPCLOSURE                       R20 K31 [PROTO_8]
      142 CAPTURE                          VAL R19
      143 CAPTURE                          VAL R11
      144 DUPCLOSURE                       R21 K32 [PROTO_10]
      145 CAPTURE                          VAL R12
      146 CAPTURE                          VAL R16
      147 CAPTURE                          VAL R13
      148 CAPTURE                          VAL R14
      149 CAPTURE                          VAL R17
      150 CAPTURE                          VAL R15
      151 CAPTURE                          VAL R6
      152 CAPTURE                          VAL R4
      153 CAPTURE                          VAL R10
      154 CAPTURE                          VAL R9
      155 CAPTURE                          VAL R8
      156 CAPTURE                          VAL R20
      157 RETURN                           R21 1
