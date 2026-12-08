PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["ItemsController"]
        2 NAMECALL                         R4 R4 K1 ["getFilters"]
        4 CALL                             R4 1 1
        5 DUPTABLE                         R5 K5 [{"LayoutOrder", "Text", "Items"}]
        6 SETTABLEKS                       R1 R5 K2 ["LayoutOrder"]
        8 SETTABLEKS                       R2 R5 K3 ["Text"]
       10 MOVE                             R6 R3
       11 MOVE                             R7 R4
       12 MOVE                             R8 R0
       13 CALL                             R6 2 1
       14 SETTABLEKS                       R6 R5 K4 ["Items"]
       16 RETURN                           R5 1

PROTO_1:
        0 GETTABLE                         R3 R0 R1
        1 JUMPIFNOTEQKNIL                  R3 ; [+3]
        3 LOADB                            R4 0
        4 RETURN                           R4 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+6]
        7 JUMPIFEQKB                       R3 TRUE ; [+2]
        9 LOADB                            R4 0 +1
       10 LOADB                            R4 1
       11 RETURN                           R4 1
       12 GETTABLE                         R5 R3 R2
       13 JUMPIFEQKB                       R5 TRUE ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Input"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["UiZone"]
        6 GETTABLEKS                       R2 R2 K2 ["Filters"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K3 ["AssetInfoField"]
       11 GETTABLEKS                       R3 R3 K4 ["AssetType"]
       13 GETUPVAL                         R4 2
       14 NAMECALL                         R0 R0 K5 ["handleMouse1Click"]
       16 CALL                             R0 4 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 NAMECALL                         R0 R0 K1 ["togglePackagesFilter"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R3 R0 K0 ["Text"]
        2 GETTABLEKS                       R4 R1 K0 ["Text"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_5:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["asSortedList"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["AssetType"]
        8 CALL                             R3 1 1
        9 MOVE                             R4 R3
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 GETUPVAL                         R9 0
       14 GETTABLEKS                       R9 R9 K1 ["AssetType"]
       16 GETTABLEKS                       R9 R9 K2 ["Place"]
       18 JUMPIFEQ                         R8 R9 ; [+67]
       20 GETUPVAL                         R9 0
       21 GETTABLEKS                       R9 R9 K1 ["AssetType"]
       23 GETTABLEKS                       R9 R9 K3 ["TextDocument"]
       25 JUMPIFNOTEQ                      R8 R9 ; [+4]
       27 GETUPVAL                         R9 1
       28 CALL                             R9 0 1
       29 JUMPIFNOT                        R9 ; [+56]
       30 GETUPVAL                         R9 0
       31 GETTABLEKS                       R9 R9 K1 ["AssetType"]
       33 GETTABLEKS                       R9 R9 K4 ["AnimatedImage"]
       35 JUMPIFNOTEQ                      R8 R9 ; [+4]
       37 GETUPVAL                         R9 2
       38 CALL                             R9 0 1
       39 JUMPIFNOT                        R9 ; [+46]
       40 DUPTABLE                         R11 K8 [{"Text", "OnClick", "Enabled"}]
       41 GETTABLEKS                       R12 R1 K9 ["Localization"]
       43 LOADK                            R14 K1 ["AssetType"]
       44 MOVE                             R15 R8
       45 NAMECALL                         R12 R12 K10 ["getText"]
       47 CALL                             R12 3 1
       48 SETTABLEKS                       R12 R11 K5 ["Text"]
       50 NEWCLOSURE                       R12 P0
       51 CAPTURE                          VAL R1
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          VAL R8
       54 SETTABLEKS                       R12 R11 K6 ["OnClick"]
       56 GETUPVAL                         R13 0
       57 GETTABLEKS                       R13 R13 K11 ["AssetInfoField"]
       59 GETTABLEKS                       R13 R13 K1 ["AssetType"]
       61 GETTABLE                         R14 R0 R13
       62 JUMPIFNOTEQKNIL                  R14 ; [+3]
       64 LOADB                            R12 0
       65 JUMP                             ; [+12]
       66 JUMPIFNOTEQKNIL                  R8 ; [+6]
       68 JUMPIFEQKB                       R14 TRUE ; [+2]
       70 LOADB                            R12 0 +1
       71 LOADB                            R12 1
       72 JUMP                             ; [+5]
       73 GETTABLE                         R15 R14 R8
       74 JUMPIFEQKB                       R15 TRUE ; [+2]
       76 LOADB                            R12 0 +1
       77 LOADB                            R12 1
       78 SETTABLEKS                       R12 R11 K7 ["Enabled"]
       80 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       82 MOVE                             R10 R2
       83 GETIMPORT                        R9 K14 [table.insert]
       85 CALL                             R9 2 0
       86 FORGLOOP                         R4 2 ; [-74]
       88 DUPTABLE                         R4 K8 [{"Text", "OnClick", "Enabled"}]
       89 GETTABLEKS                       R5 R1 K9 ["Localization"]
       91 LOADK                            R7 K15 ["AssetProperty"]
       92 LOADK                            R8 K16 ["Package"]
       93 NAMECALL                         R5 R5 K10 ["getText"]
       95 CALL                             R5 3 1
       96 SETTABLEKS                       R5 R4 K5 ["Text"]
       98 NEWCLOSURE                       R5 P1
       99 CAPTURE                          VAL R1
      100 SETTABLEKS                       R5 R4 K6 ["OnClick"]
      102 GETUPVAL                         R6 0
      103 GETTABLEKS                       R6 R6 K11 ["AssetInfoField"]
      105 GETTABLEKS                       R6 R6 K17 ["IsPackage"]
      107 GETTABLE                         R7 R0 R6
      108 JUMPIFNOTEQKNIL                  R7 ; [+3]
      110 LOADB                            R5 0
      111 JUMP                             ; [+4]
      112 JUMPIFEQKB                       R7 TRUE ; [+2]
      114 LOADB                            R5 0 +1
      115 LOADB                            R5 1
      116 SETTABLEKS                       R5 R4 K7 ["Enabled"]
      118 FASTCALL2                        TABLE_INSERT R2 R4 ; [+5]
      120 MOVE                             R6 R2
      121 MOVE                             R7 R4
      122 GETIMPORT                        R5 K14 [table.insert]
      124 CALL                             R5 2 0
      125 GETIMPORT                        R5 K19 [table.sort]
      127 MOVE                             R6 R2
      128 DUPCLOSURE                       R7 K20 [PROTO_4]
      129 CALL                             R5 2 0
      130 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
        6 GETTABLEKS                       R2 R2 K2 ["Source"]
        8 GETUPVAL                         R3 2
        9 NAMECALL                         R0 R0 K3 ["toggleFilter"]
       11 CALL                             R0 3 0
       12 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["asSortedList"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["AssetSource"]
        8 CALL                             R3 1 1
        9 MOVE                             R4 R3
       10 LOADNIL                          R5
       11 LOADNIL                          R6
       12 FORGPREP                         R4
       13 GETUPVAL                         R9 0
       14 GETTABLEKS                       R9 R9 K1 ["AssetSource"]
       16 GETTABLEKS                       R9 R9 K2 ["Unknown"]
       18 JUMPIFEQ                         R8 R9 ; [+47]
       20 DUPTABLE                         R11 K6 [{"Text", "OnClick", "Enabled"}]
       21 GETTABLEKS                       R12 R1 K7 ["Localization"]
       23 LOADK                            R14 K1 ["AssetSource"]
       24 MOVE                             R15 R8
       25 NAMECALL                         R12 R12 K8 ["getText"]
       27 CALL                             R12 3 1
       28 SETTABLEKS                       R12 R11 K3 ["Text"]
       30 NEWCLOSURE                       R12 P0
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          VAL R8
       34 SETTABLEKS                       R12 R11 K4 ["OnClick"]
       36 GETUPVAL                         R13 0
       37 GETTABLEKS                       R13 R13 K9 ["AssetInfoField"]
       39 GETTABLEKS                       R13 R13 K10 ["Source"]
       41 GETTABLE                         R14 R0 R13
       42 JUMPIFNOTEQKNIL                  R14 ; [+3]
       44 LOADB                            R12 0
       45 JUMP                             ; [+12]
       46 JUMPIFNOTEQKNIL                  R8 ; [+6]
       48 JUMPIFEQKB                       R14 TRUE ; [+2]
       50 LOADB                            R12 0 +1
       51 LOADB                            R12 1
       52 JUMP                             ; [+5]
       53 GETTABLE                         R15 R14 R8
       54 JUMPIFEQKB                       R15 TRUE ; [+2]
       56 LOADB                            R12 0 +1
       57 LOADB                            R12 1
       58 SETTABLEKS                       R12 R11 K5 ["Enabled"]
       60 FASTCALL2                        TABLE_INSERT R2 R11 ; [+4]
       62 MOVE                             R10 R2
       63 GETIMPORT                        R9 K13 [table.insert]
       65 CALL                             R9 2 0
       66 FORGLOOP                         R4 2 ; [-54]
       68 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Utils"]
        3 GETTABLEKS                       R3 R3 K1 ["naturalCompare"]
        5 MOVE                             R4 R0
        6 MOVE                             R5 R1
        7 CALL                             R3 2 1
        8 LOADN                            R4 0
        9 JUMPIFLT                         R3 R4 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
        6 GETTABLEKS                       R2 R2 K2 ["Creator"]
        8 GETUPVAL                         R3 2
        9 NAMECALL                         R0 R0 K3 ["toggleFilter"]
       11 CALL                             R0 3 0
       12 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R1 K0 ["ItemsController"]
        6 NAMECALL                         R4 R4 K1 ["getCreators"]
        8 CALL                             R4 1 3
        9 FORGPREP                         R4
       10 LOADB                            R9 1
       11 SETTABLE                         R9 R3 R8
       12 FORGLOOP                         R4 2 ; [-3]
       14 GETTABLEKS                       R4 R1 K2 ["IsOmnisearchEnabled"]
       16 JUMPIFNOT                        R4 ; [+21]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K3 ["AssetInfoField"]
       20 GETTABLEKS                       R5 R5 K4 ["Creator"]
       22 GETTABLE                         R4 R0 R5
       23 JUMPIFNOT                        R4 ; [+14]
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K3 ["AssetInfoField"]
       27 GETTABLEKS                       R7 R7 K4 ["Creator"]
       29 GETTABLE                         R4 R0 R7
       30 LOADNIL                          R5
       31 LOADNIL                          R6
       32 FORGPREP                         R4
       33 JUMPIFNOT                        R8 ; [+2]
       34 LOADB                            R9 1
       35 SETTABLE                         R9 R3 R7
       36 FORGLOOP                         R4 2 ; [-4]
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R4 R4 K5 ["keys"]
       41 MOVE                             R5 R3
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K8 [table.sort]
       45 MOVE                             R6 R4
       46 DUPCLOSURE                       R7 K9 [PROTO_8]
       47 CAPTURE                          UPVAL U2
       48 CALL                             R5 2 0
       49 MOVE                             R5 R4
       50 LOADNIL                          R6
       51 LOADNIL                          R7
       52 FORGPREP                         R5
       53 DUPTABLE                         R12 K13 [{"Text", "OnClick", "Enabled"}]
       54 SETTABLEKS                       R9 R12 K10 ["Text"]
       56 NEWCLOSURE                       R13 P1
       57 CAPTURE                          VAL R1
       58 CAPTURE                          UPVAL U0
       59 CAPTURE                          VAL R9
       60 SETTABLEKS                       R13 R12 K11 ["OnClick"]
       62 GETUPVAL                         R14 0
       63 GETTABLEKS                       R14 R14 K3 ["AssetInfoField"]
       65 GETTABLEKS                       R14 R14 K4 ["Creator"]
       67 GETTABLE                         R15 R0 R14
       68 JUMPIFNOTEQKNIL                  R15 ; [+3]
       70 LOADB                            R13 0
       71 JUMP                             ; [+12]
       72 JUMPIFNOTEQKNIL                  R9 ; [+6]
       74 JUMPIFEQKB                       R15 TRUE ; [+2]
       76 LOADB                            R13 0 +1
       77 LOADB                            R13 1
       78 JUMP                             ; [+5]
       79 GETTABLE                         R16 R15 R9
       80 JUMPIFEQKB                       R16 TRUE ; [+2]
       82 LOADB                            R13 0 +1
       83 LOADB                            R13 1
       84 SETTABLEKS                       R13 R12 K12 ["Enabled"]
       86 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       88 MOVE                             R11 R2
       89 GETIMPORT                        R10 K15 [table.insert]
       91 CALL                             R10 2 0
       92 FORGLOOP                         R5 2 ; [-40]
       94 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 NAMECALL                         R0 R0 K1 ["toggleArchivedFilter"]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
        6 GETTABLEKS                       R2 R2 K2 ["ModerationStatus"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["ModerationStatus"]
       11 GETTABLEKS                       R3 R3 K3 ["Rejected"]
       13 NAMECALL                         R0 R0 K4 ["toggleFilter"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
        6 GETTABLEKS                       R2 R2 K2 ["DraftStatus"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["DraftStatus"]
       11 GETTABLEKS                       R3 R3 K3 ["Draft"]
       13 NAMECALL                         R0 R0 K4 ["toggleFilter"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ItemsController"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["AssetInfoField"]
        6 GETTABLEKS                       R2 R2 K2 ["DraftStatus"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K2 ["DraftStatus"]
       11 GETTABLEKS                       R3 R3 K3 ["Published"]
       13 NAMECALL                         R0 R0 K4 ["toggleFilter"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_15:
        0 NEWTABLE                         R2 0 0
        2 DUPTABLE                         R3 K3 [{"Text", "OnClick", "Enabled"}]
        3 GETTABLEKS                       R4 R1 K4 ["Localization"]
        5 LOADK                            R6 K5 ["AssetProperty"]
        6 LOADK                            R7 K6 ["Archived"]
        7 NAMECALL                         R4 R4 K7 ["getText"]
        9 CALL                             R4 3 1
       10 SETTABLEKS                       R4 R3 K0 ["Text"]
       12 NEWCLOSURE                       R4 P0
       13 CAPTURE                          VAL R1
       14 SETTABLEKS                       R4 R3 K1 ["OnClick"]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K8 ["AssetInfoField"]
       19 GETTABLEKS                       R5 R5 K6 ["Archived"]
       21 GETTABLE                         R6 R0 R5
       22 JUMPIFNOTEQKNIL                  R6 ; [+3]
       24 LOADB                            R4 0
       25 JUMP                             ; [+4]
       26 JUMPIFEQKB                       R6 TRUE ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 SETTABLEKS                       R4 R3 K2 ["Enabled"]
       32 FASTCALL2                        TABLE_INSERT R2 R3 ; [+5]
       34 MOVE                             R5 R2
       35 MOVE                             R6 R3
       36 GETIMPORT                        R4 K11 [table.insert]
       38 CALL                             R4 2 0
       39 DUPTABLE                         R4 K3 [{"Text", "OnClick", "Enabled"}]
       40 GETTABLEKS                       R5 R1 K4 ["Localization"]
       42 LOADK                            R7 K12 ["AssetStatus"]
       43 LOADK                            R8 K13 ["Violation"]
       44 NAMECALL                         R5 R5 K7 ["getText"]
       46 CALL                             R5 3 1
       47 SETTABLEKS                       R5 R4 K0 ["Text"]
       49 NEWCLOSURE                       R5 P1
       50 CAPTURE                          VAL R1
       51 CAPTURE                          UPVAL U0
       52 SETTABLEKS                       R5 R4 K1 ["OnClick"]
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K8 ["AssetInfoField"]
       57 GETTABLEKS                       R6 R6 K14 ["ModerationStatus"]
       59 GETUPVAL                         R7 0
       60 GETTABLEKS                       R7 R7 K14 ["ModerationStatus"]
       62 GETTABLEKS                       R7 R7 K15 ["Rejected"]
       64 GETTABLE                         R8 R0 R6
       65 JUMPIFNOTEQKNIL                  R8 ; [+3]
       67 LOADB                            R5 0
       68 JUMP                             ; [+12]
       69 JUMPIFNOTEQKNIL                  R7 ; [+6]
       71 JUMPIFEQKB                       R8 TRUE ; [+2]
       73 LOADB                            R5 0 +1
       74 LOADB                            R5 1
       75 JUMP                             ; [+5]
       76 GETTABLE                         R9 R8 R7
       77 JUMPIFEQKB                       R9 TRUE ; [+2]
       79 LOADB                            R5 0 +1
       80 LOADB                            R5 1
       81 SETTABLEKS                       R5 R4 K2 ["Enabled"]
       83 FASTCALL2                        TABLE_INSERT R2 R4 ; [+5]
       85 MOVE                             R6 R2
       86 MOVE                             R7 R4
       87 GETIMPORT                        R5 K11 [table.insert]
       89 CALL                             R5 2 0
       90 GETUPVAL                         R6 0
       91 GETTABLEKS                       R6 R6 K8 ["AssetInfoField"]
       93 GETTABLEKS                       R6 R6 K16 ["DraftStatus"]
       95 GETUPVAL                         R7 0
       96 GETTABLEKS                       R7 R7 K16 ["DraftStatus"]
       98 GETTABLEKS                       R7 R7 K17 ["Draft"]
      100 GETTABLE                         R8 R0 R6
      101 JUMPIFNOTEQKNIL                  R8 ; [+3]
      103 LOADB                            R5 0
      104 JUMP                             ; [+12]
      105 JUMPIFNOTEQKNIL                  R7 ; [+6]
      107 JUMPIFEQKB                       R8 TRUE ; [+2]
      109 LOADB                            R5 0 +1
      110 LOADB                            R5 1
      111 JUMP                             ; [+5]
      112 GETTABLE                         R9 R8 R7
      113 JUMPIFEQKB                       R9 TRUE ; [+2]
      115 LOADB                            R5 0 +1
      116 LOADB                            R5 1
      117 GETUPVAL                         R6 1
      118 CALL                             R6 0 1
      119 JUMPIFNOT                        R6 ; [+31]
      120 JUMPIF                           R5 ; [+6]
      121 GETTABLEKS                       R6 R1 K18 ["ItemsController"]
      123 NAMECALL                         R6 R6 K19 ["currentScopeHasDraftAssets"]
      125 CALL                             R6 1 1
      126 JUMPIFNOT                        R6 ; [+24]
      127 DUPTABLE                         R6 K3 [{"Text", "OnClick", "Enabled"}]
      128 GETTABLEKS                       R7 R1 K4 ["Localization"]
      130 LOADK                            R9 K12 ["AssetStatus"]
      131 LOADK                            R10 K17 ["Draft"]
      132 NAMECALL                         R7 R7 K7 ["getText"]
      134 CALL                             R7 3 1
      135 SETTABLEKS                       R7 R6 K0 ["Text"]
      137 NEWCLOSURE                       R7 P2
      138 CAPTURE                          VAL R1
      139 CAPTURE                          UPVAL U0
      140 SETTABLEKS                       R7 R6 K1 ["OnClick"]
      142 SETTABLEKS                       R5 R6 K2 ["Enabled"]
      144 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
      146 MOVE                             R8 R2
      147 MOVE                             R9 R6
      148 GETIMPORT                        R7 K11 [table.insert]
      150 CALL                             R7 2 0
      151 GETUPVAL                         R7 0
      152 GETTABLEKS                       R7 R7 K8 ["AssetInfoField"]
      154 GETTABLEKS                       R7 R7 K16 ["DraftStatus"]
      156 GETUPVAL                         R8 0
      157 GETTABLEKS                       R8 R8 K16 ["DraftStatus"]
      159 GETTABLEKS                       R8 R8 K20 ["Published"]
      161 GETTABLE                         R9 R0 R7
      162 JUMPIFNOTEQKNIL                  R9 ; [+3]
      164 LOADB                            R6 0
      165 JUMP                             ; [+12]
      166 JUMPIFNOTEQKNIL                  R8 ; [+6]
      168 JUMPIFEQKB                       R9 TRUE ; [+2]
      170 LOADB                            R6 0 +1
      171 LOADB                            R6 1
      172 JUMP                             ; [+5]
      173 GETTABLE                         R10 R9 R8
      174 JUMPIFEQKB                       R10 TRUE ; [+2]
      176 LOADB                            R6 0 +1
      177 LOADB                            R6 1
      178 GETUPVAL                         R7 1
      179 CALL                             R7 0 1
      180 JUMPIFNOT                        R7 ; [+31]
      181 JUMPIF                           R6 ; [+6]
      182 GETTABLEKS                       R7 R1 K18 ["ItemsController"]
      184 NAMECALL                         R7 R7 K19 ["currentScopeHasDraftAssets"]
      186 CALL                             R7 1 1
      187 JUMPIFNOT                        R7 ; [+24]
      188 DUPTABLE                         R7 K3 [{"Text", "OnClick", "Enabled"}]
      189 GETTABLEKS                       R8 R1 K4 ["Localization"]
      191 LOADK                            R10 K12 ["AssetStatus"]
      192 LOADK                            R11 K20 ["Published"]
      193 NAMECALL                         R8 R8 K7 ["getText"]
      195 CALL                             R8 3 1
      196 SETTABLEKS                       R8 R7 K0 ["Text"]
      198 NEWCLOSURE                       R8 P3
      199 CAPTURE                          VAL R1
      200 CAPTURE                          UPVAL U0
      201 SETTABLEKS                       R8 R7 K1 ["OnClick"]
      203 SETTABLEKS                       R6 R7 K2 ["Enabled"]
      205 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
      207 MOVE                             R9 R2
      208 MOVE                             R10 R7
      209 GETIMPORT                        R8 K11 [table.insert]
      211 CALL                             R8 2 0
      212 RETURN                           R2 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 0
        2 ADDK                             R1 R1 K0 [1]
        3 SETUPVAL                         R1 0
        4 RETURN                           R0 1

PROTO_17:
        0 LOADN                            R1 1
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 GETTABLEKS                       R3 R0 K0 ["Localization"]
        5 GETTABLEKS                       R4 R0 K1 ["PluginController"]
        7 NAMECALL                         R4 R4 K2 ["getCurrentScope"]
        9 CALL                             R4 1 1
       10 GETTABLEKS                       R6 R4 K3 ["Type"]
       12 GETUPVAL                         R7 0
       13 GETTABLEKS                       R7 R7 K4 ["ScopeType"]
       15 GETTABLEKS                       R7 R7 K5 ["ProjectPlaces"]
       17 JUMPIFEQ                         R6 R7 ; [+2]
       19 LOADB                            R5 0 +1
       20 LOADB                            R5 1
       21 NEWTABLE                         R6 0 0
       23 JUMPIF                           R5 ; [+30]
       24 LOADK                            R9 K6 ["ItemProperty"]
       25 LOADK                            R10 K7 ["ItemType"]
       26 NAMECALL                         R7 R3 K8 ["getText"]
       28 CALL                             R7 3 1
       29 MOVE                             R11 R1
       30 ADDK                             R1 R1 K9 [1]
       31 GETUPVAL                         R12 1
       32 GETTABLEKS                       R13 R0 K10 ["ItemsController"]
       34 NAMECALL                         R13 R13 K11 ["getFilters"]
       36 CALL                             R13 1 1
       37 DUPTABLE                         R10 K15 [{"LayoutOrder", "Text", "Items"}]
       38 SETTABLEKS                       R11 R10 K12 ["LayoutOrder"]
       40 SETTABLEKS                       R7 R10 K13 ["Text"]
       42 MOVE                             R14 R12
       43 MOVE                             R15 R13
       44 MOVE                             R16 R0
       45 CALL                             R14 2 1
       46 SETTABLEKS                       R14 R10 K14 ["Items"]
       48 FASTCALL2                        TABLE_INSERT R6 R10 ; [+4]
       50 MOVE                             R9 R6
       51 GETIMPORT                        R8 K18 [table.insert]
       53 CALL                             R8 2 0
       54 LOADK                            R9 K19 ["AssetProperty"]
       55 LOADK                            R10 K20 ["Source"]
       56 NAMECALL                         R7 R3 K8 ["getText"]
       58 CALL                             R7 3 1
       59 MOVE                             R11 R1
       60 ADDK                             R1 R1 K9 [1]
       61 GETUPVAL                         R12 2
       62 GETTABLEKS                       R13 R0 K10 ["ItemsController"]
       64 NAMECALL                         R13 R13 K11 ["getFilters"]
       66 CALL                             R13 1 1
       67 DUPTABLE                         R10 K15 [{"LayoutOrder", "Text", "Items"}]
       68 SETTABLEKS                       R11 R10 K12 ["LayoutOrder"]
       70 SETTABLEKS                       R7 R10 K13 ["Text"]
       72 MOVE                             R14 R12
       73 MOVE                             R15 R13
       74 MOVE                             R16 R0
       75 CALL                             R14 2 1
       76 SETTABLEKS                       R14 R10 K14 ["Items"]
       78 FASTCALL2                        TABLE_INSERT R6 R10 ; [+4]
       80 MOVE                             R9 R6
       81 GETIMPORT                        R8 K18 [table.insert]
       83 CALL                             R8 2 0
       84 JUMPIF                           R5 ; [+30]
       85 LOADK                            R10 K19 ["AssetProperty"]
       86 LOADK                            R11 K21 ["Status"]
       87 NAMECALL                         R8 R3 K8 ["getText"]
       89 CALL                             R8 3 1
       90 MOVE                             R12 R1
       91 ADDK                             R1 R1 K9 [1]
       92 GETUPVAL                         R13 3
       93 GETTABLEKS                       R14 R0 K10 ["ItemsController"]
       95 NAMECALL                         R14 R14 K11 ["getFilters"]
       97 CALL                             R14 1 1
       98 DUPTABLE                         R11 K15 [{"LayoutOrder", "Text", "Items"}]
       99 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
      101 SETTABLEKS                       R8 R11 K13 ["Text"]
      103 MOVE                             R15 R13
      104 MOVE                             R16 R14
      105 MOVE                             R17 R0
      106 CALL                             R15 2 1
      107 SETTABLEKS                       R15 R11 K14 ["Items"]
      109 FASTCALL2                        TABLE_INSERT R6 R11 ; [+4]
      111 MOVE                             R10 R6
      112 GETIMPORT                        R9 K18 [table.insert]
      114 CALL                             R9 2 0
      115 LOADK                            R10 K19 ["AssetProperty"]
      116 LOADK                            R11 K22 ["Creator"]
      117 NAMECALL                         R8 R3 K8 ["getText"]
      119 CALL                             R8 3 1
      120 MOVE                             R12 R1
      121 ADDK                             R1 R1 K9 [1]
      122 GETUPVAL                         R13 4
      123 GETTABLEKS                       R14 R0 K10 ["ItemsController"]
      125 NAMECALL                         R14 R14 K11 ["getFilters"]
      127 CALL                             R14 1 1
      128 DUPTABLE                         R11 K15 [{"LayoutOrder", "Text", "Items"}]
      129 SETTABLEKS                       R12 R11 K12 ["LayoutOrder"]
      131 SETTABLEKS                       R8 R11 K13 ["Text"]
      133 MOVE                             R15 R13
      134 MOVE                             R16 R14
      135 MOVE                             R17 R0
      136 CALL                             R15 2 1
      137 SETTABLEKS                       R15 R11 K14 ["Items"]
      139 FASTCALL2                        TABLE_INSERT R6 R11 ; [+4]
      141 MOVE                             R10 R6
      142 GETIMPORT                        R9 K18 [table.insert]
      144 CALL                             R9 2 0
      145 CLOSEUPVALS                      R1
      146 RETURN                           R6 1

PROTO_18:
        0 GETUPVAL                         R0 1
        1 NAMECALL                         R0 R0 K0 ["currentScopeHasDraftAssets"]
        3 CALL                             R0 1 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 2
        6 GETUPVAL                         R1 3
        7 GETUPVAL                         R2 4
        8 CALL                             R1 1 1
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["currentScopeHasDraftAssets"]
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 JUMPIFEQ                         R0 R1 ; [+11]
        7 GETUPVAL                         R0 0
        8 NAMECALL                         R0 R0 K0 ["currentScopeHasDraftAssets"]
       10 CALL                             R0 1 1
       11 SETUPVAL                         R0 1
       12 GETUPVAL                         R0 2
       13 GETUPVAL                         R1 3
       14 GETUPVAL                         R2 4
       15 CALL                             R1 1 1
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_21:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 NAMECALL                         R1 R1 K0 ["currentScopeHasDraftAssets"]
        5 CALL                             R1 1 1
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          REF R1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 MOVE                             R4 R0
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K1 ["OnSortFilterChanged"]
       16 MOVE                             R7 R2
       17 NAMECALL                         R5 R5 K2 ["Connect"]
       19 CALL                             R5 2 -1
       20 FASTCALL                         TABLE_INSERT ; [+2]
       21 GETIMPORT                        R3 K5 [table.insert]
       23 CALL                             R3 -1 0
       24 MOVE                             R4 R0
       25 GETUPVAL                         R5 4
       26 GETTABLEKS                       R5 R5 K6 ["OnIsSearchInitiatedChanged"]
       28 MOVE                             R7 R2
       29 NAMECALL                         R5 R5 K2 ["Connect"]
       31 CALL                             R5 2 -1
       32 FASTCALL                         TABLE_INSERT ; [+2]
       33 GETIMPORT                        R3 K5 [table.insert]
       35 CALL                             R3 -1 0
       36 MOVE                             R4 R0
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K7 ["OnCreatorsChanged"]
       40 MOVE                             R7 R2
       41 NAMECALL                         R5 R5 K2 ["Connect"]
       43 CALL                             R5 2 -1
       44 FASTCALL                         TABLE_INSERT ; [+2]
       45 GETIMPORT                        R3 K5 [table.insert]
       47 CALL                             R3 -1 0
       48 MOVE                             R4 R0
       49 GETUPVAL                         R5 5
       50 GETTABLEKS                       R5 R5 K8 ["OnCurrentScopeChanged"]
       52 MOVE                             R7 R2
       53 NAMECALL                         R5 R5 K2 ["Connect"]
       55 CALL                             R5 2 -1
       56 FASTCALL                         TABLE_INSERT ; [+2]
       57 GETIMPORT                        R3 K5 [table.insert]
       59 CALL                             R3 -1 0
       60 GETUPVAL                         R3 6
       61 CALL                             R3 0 1
       62 JUMPIFNOT                        R3 ; [+17]
       63 MOVE                             R4 R0
       64 GETUPVAL                         R5 0
       65 GETTABLEKS                       R5 R5 K9 ["OnItemsChanged"]
       67 NEWCLOSURE                       R7 P1
       68 CAPTURE                          UPVAL U0
       69 CAPTURE                          REF R1
       70 CAPTURE                          UPVAL U1
       71 CAPTURE                          UPVAL U2
       72 CAPTURE                          UPVAL U3
       73 NAMECALL                         R5 R5 K2 ["Connect"]
       75 CALL                             R5 2 -1
       76 FASTCALL                         TABLE_INSERT ; [+2]
       77 GETIMPORT                        R3 K5 [table.insert]
       79 CALL                             R3 -1 0
       80 NEWCLOSURE                       R3 P2
       81 CAPTURE                          UPVAL U7
       82 CAPTURE                          VAL R0
       83 CLOSEUPVALS                      R1
       84 RETURN                           R3 1

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["use"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["use"]
        7 CALL                             R1 0 1
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K0 ["use"]
       11 CALL                             R2 0 1
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K0 ["use"]
       15 CALL                             R3 0 1
       16 GETUPVAL                         R4 4
       17 GETTABLEKS                       R4 R4 K0 ["use"]
       19 CALL                             R4 0 1
       20 GETUPVAL                         R6 5
       21 GETUPVAL                         R7 6
       22 GETTABLEKS                       R7 R7 K1 ["IxpVariable"]
       24 GETTABLEKS                       R7 R7 K2 ["Omnisearch"]
       26 CALL                             R6 1 1
       27 GETUPVAL                         R7 6
       28 GETTABLEKS                       R7 R7 K3 ["IxpValue"]
       30 GETTABLEKS                       R7 R7 K4 ["Experiment"]
       32 JUMPIFEQ                         R6 R7 ; [+2]
       34 LOADB                            R5 0 +1
       35 LOADB                            R5 1
       36 DUPTABLE                         R6 K11 [{"Input", "Localization", "PluginController", "ItemsController", "SearchController", "IsOmnisearchEnabled"}]
       37 SETTABLEKS                       R0 R6 K5 ["Input"]
       39 SETTABLEKS                       R1 R6 K6 ["Localization"]
       41 SETTABLEKS                       R2 R6 K7 ["PluginController"]
       43 SETTABLEKS                       R3 R6 K8 ["ItemsController"]
       45 SETTABLEKS                       R4 R6 K9 ["SearchController"]
       47 SETTABLEKS                       R5 R6 K10 ["IsOmnisearchEnabled"]
       49 GETUPVAL                         R7 7
       50 GETUPVAL                         R8 8
       51 MOVE                             R9 R6
       52 CALL                             R8 1 1
       53 CALL                             R7 1 2
       54 GETUPVAL                         R9 9
       55 NEWCLOSURE                       R10 P0
       56 CAPTURE                          VAL R3
       57 CAPTURE                          VAL R8
       58 CAPTURE                          UPVAL U8
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R2
       62 CAPTURE                          UPVAL U10
       63 CAPTURE                          UPVAL U11
       64 NEWTABLE                         R11 0 0
       66 CALL                             R9 2 0
       67 RETURN                           R7 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K10 ["React"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K11 ["useState"]
       30 GETTABLEKS                       R5 R3 K12 ["useEffect"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K6 ["Packages"]
       36 GETTABLEKS                       R7 R7 K13 ["Dash"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R0 K6 ["Packages"]
       43 GETTABLEKS                       R8 R8 K14 ["Framework"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R7 K15 ["ContextServices"]
       48 GETTABLEKS                       R9 R8 K16 ["Localization"]
       50 GETIMPORT                        R10 K5 [require]
       52 GETTABLEKS                       R11 R0 K8 ["Src"]
       54 GETTABLEKS                       R11 R11 K17 ["Controllers"]
       56 GETTABLEKS                       R11 R11 K18 ["Input"]
       58 CALL                             R10 1 1
       59 GETIMPORT                        R11 K5 [require]
       61 GETTABLEKS                       R12 R0 K8 ["Src"]
       63 GETTABLEKS                       R12 R12 K17 ["Controllers"]
       65 GETTABLEKS                       R12 R12 K19 ["ItemsController"]
       67 CALL                             R11 1 1
       68 GETIMPORT                        R12 K5 [require]
       70 GETTABLEKS                       R13 R0 K8 ["Src"]
       72 GETTABLEKS                       R13 R13 K17 ["Controllers"]
       74 GETTABLEKS                       R13 R13 K20 ["SearchController"]
       76 CALL                             R12 1 1
       77 GETIMPORT                        R13 K5 [require]
       79 GETTABLEKS                       R14 R0 K8 ["Src"]
       81 GETTABLEKS                       R14 R14 K17 ["Controllers"]
       83 GETTABLEKS                       R14 R14 K21 ["PluginController"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K5 [require]
       88 GETTABLEKS                       R15 R0 K8 ["Src"]
       90 GETTABLEKS                       R15 R15 K22 ["Hooks"]
       92 GETTABLEKS                       R15 R15 K23 ["useIxpValue"]
       94 CALL                             R14 1 1
       95 GETIMPORT                        R15 K5 [require]
       97 GETTABLEKS                       R16 R0 K8 ["Src"]
       99 GETTABLEKS                       R16 R16 K24 ["Util"]
      101 GETTABLEKS                       R16 R16 K25 ["cleanConnections"]
      103 CALL                             R15 1 1
      104 GETIMPORT                        R16 K5 [require]
      106 GETTABLEKS                       R17 R0 K8 ["Src"]
      108 GETTABLEKS                       R17 R17 K26 ["Flags"]
      110 GETTABLEKS                       R17 R17 K27 ["getFFlagAmrEnableTextDocuments"]
      112 CALL                             R16 1 1
      113 GETIMPORT                        R17 K5 [require]
      115 GETTABLEKS                       R18 R0 K8 ["Src"]
      117 GETTABLEKS                       R18 R18 K26 ["Flags"]
      119 GETTABLEKS                       R18 R18 K28 ["getFFlagAmrEnableAnimatedImage"]
      121 CALL                             R17 1 1
      122 GETIMPORT                        R18 K5 [require]
      124 GETTABLEKS                       R19 R0 K8 ["Src"]
      126 GETTABLEKS                       R19 R19 K26 ["Flags"]
      128 GETTABLEKS                       R19 R19 K29 ["getFFlagAmrEnableDraftStatus"]
      130 CALL                             R18 1 1
      131 DUPCLOSURE                       R19 K30 [PROTO_0]
      132 DUPCLOSURE                       R20 K31 [PROTO_1]
      133 DUPCLOSURE                       R21 K32 [PROTO_5]
      134 CAPTURE                          VAL R2
      135 CAPTURE                          VAL R16
      136 CAPTURE                          VAL R17
      137 DUPCLOSURE                       R22 K33 [PROTO_7]
      138 CAPTURE                          VAL R2
      139 DUPCLOSURE                       R23 K34 [PROTO_10]
      140 CAPTURE                          VAL R2
      141 CAPTURE                          VAL R6
      142 CAPTURE                          VAL R1
      143 DUPCLOSURE                       R24 K35 [PROTO_15]
      144 CAPTURE                          VAL R2
      145 CAPTURE                          VAL R18
      146 DUPCLOSURE                       R25 K36 [PROTO_17]
      147 CAPTURE                          VAL R2
      148 CAPTURE                          VAL R21
      149 CAPTURE                          VAL R22
      150 CAPTURE                          VAL R24
      151 CAPTURE                          VAL R23
      152 DUPCLOSURE                       R26 K37 [PROTO_22]
      153 CAPTURE                          VAL R10
      154 CAPTURE                          VAL R9
      155 CAPTURE                          VAL R13
      156 CAPTURE                          VAL R11
      157 CAPTURE                          VAL R12
      158 CAPTURE                          VAL R14
      159 CAPTURE                          VAL R2
      160 CAPTURE                          VAL R4
      161 CAPTURE                          VAL R25
      162 CAPTURE                          VAL R5
      163 CAPTURE                          VAL R18
      164 CAPTURE                          VAL R15
      165 RETURN                           R26 1
