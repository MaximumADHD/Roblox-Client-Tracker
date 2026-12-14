PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["Items"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R9 K3 [{"item", "palette"}]
        8 DUPTABLE                         R10 K6 [{"source", "builtinItem"}]
        9 GETUPVAL                         R11 0
       10 GETTABLEKS                       R11 R11 K7 ["SOURCE_BUILTIN"]
       12 SETTABLEKS                       R11 R10 K4 ["source"]
       14 SETTABLEKS                       R6 R10 K5 ["builtinItem"]
       16 SETTABLEKS                       R10 R9 K1 ["item"]
       18 SETTABLEKS                       R0 R9 K2 ["palette"]
       20 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       22 MOVE                             R8 R1
       23 GETIMPORT                        R7 K10 [table.insert]
       25 CALL                             R7 2 0
       26 FORGLOOP                         R2 2 ; [-20]
       28 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["palette"]
        2 GETTABLEKS                       R2 R2 K1 ["Key"]
        4 GETUPVAL                         R3 0
        5 JUMPIFEQ                         R2 R3 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["filter"]
        3 MOVE                             R3 R0
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R1
        6 CALL                             R2 2 -1
        7 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["append"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["equippableItems"]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["Key"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["filter"]
       12 MOVE                             R5 R2
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          VAL R3
       15 CALL                             R4 2 1
       16 MOVE                             R1 R4
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K1 ["equippableItems"]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K2 ["Key"]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K3 ["filter"]
       26 MOVE                             R6 R3
       27 NEWCLOSURE                       R7 P0
       28 CAPTURE                          VAL R4
       29 CALL                             R5 2 1
       30 MOVE                             R2 R5
       31 GETUPVAL                         R3 4
       32 GETUPVAL                         R4 2
       33 CALL                             R3 1 1
       34 CALL                             R0 3 -1
       35 RETURN                           R0 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["item"]
        2 GETTABLEKS                       R1 R1 K1 ["source"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K2 ["SOURCE_INSTANCE"]
        7 JUMPIFNOTEQ                      R1 R2 ; [+11]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["removeItem"]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R3 R0 K0 ["item"]
       15 GETTABLEKS                       R3 R3 K4 ["instance"]
       17 CALL                             R1 2 -1
       18 RETURN                           R1 -1
       19 GETTABLEKS                       R1 R0 K0 ["item"]
       21 GETTABLEKS                       R1 R1 K1 ["source"]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K5 ["SOURCE_MARKETPLACE"]
       26 JUMPIFNOTEQ                      R1 R2 ; [+11]
       28 GETUPVAL                         R1 3
       29 GETTABLEKS                       R1 R1 K3 ["removeItem"]
       31 GETUPVAL                         R2 2
       32 GETTABLEKS                       R3 R0 K0 ["item"]
       34 GETTABLEKS                       R3 R3 K6 ["marketplaceItem"]
       36 CALL                             R1 2 -1
       37 RETURN                           R1 -1
       38 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["equippableItems"]
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K1 ["Key"]
        6 GETUPVAL                         R5 2
        7 GETTABLEKS                       R5 R5 K2 ["filter"]
        9 MOVE                             R6 R3
       10 NEWCLOSURE                       R7 P0
       11 CAPTURE                          VAL R4
       12 CALL                             R5 2 3
       13 MOVE                             R0 R5
       14 MOVE                             R1 R6
       15 MOVE                             R2 R7
       16 FORGPREP                         R0
       17 GETTABLEKS                       R5 R4 K3 ["item"]
       19 GETTABLEKS                       R5 R5 K4 ["source"]
       21 GETUPVAL                         R6 3
       22 GETTABLEKS                       R6 R6 K5 ["SOURCE_INSTANCE"]
       24 JUMPIFNOTEQ                      R5 R6 ; [+10]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K6 ["removeItem"]
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R7 R4 K3 ["item"]
       32 GETTABLEKS                       R7 R7 K7 ["instance"]
       34 CALL                             R5 2 0
       35 FORGLOOP                         R0 2 ; [-19]
       37 GETUPVAL                         R3 4
       38 GETTABLEKS                       R3 R3 K0 ["equippableItems"]
       40 GETUPVAL                         R4 1
       41 GETTABLEKS                       R4 R4 K1 ["Key"]
       43 GETUPVAL                         R5 2
       44 GETTABLEKS                       R5 R5 K2 ["filter"]
       46 MOVE                             R6 R3
       47 NEWCLOSURE                       R7 P0
       48 CAPTURE                          VAL R4
       49 CALL                             R5 2 3
       50 MOVE                             R0 R5
       51 MOVE                             R1 R6
       52 MOVE                             R2 R7
       53 FORGPREP                         R0
       54 GETTABLEKS                       R5 R4 K3 ["item"]
       56 GETTABLEKS                       R5 R5 K4 ["source"]
       58 GETUPVAL                         R6 3
       59 GETTABLEKS                       R6 R6 K8 ["SOURCE_MARKETPLACE"]
       61 JUMPIFNOTEQ                      R5 R6 ; [+10]
       63 GETUPVAL                         R5 4
       64 GETTABLEKS                       R5 R5 K6 ["removeItem"]
       66 GETUPVAL                         R6 1
       67 GETTABLEKS                       R7 R4 K3 ["item"]
       69 GETTABLEKS                       R7 R7 K9 ["marketplaceItem"]
       71 CALL                             R5 2 0
       72 FORGLOOP                         R0 2 ; [-19]
       74 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_7:
        0 LOADNIL                          R2
        1 LOADB                            R3 1
        2 GETTABLEKS                       R4 R1 K0 ["item"]
        4 GETTABLEKS                       R4 R4 K1 ["source"]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K2 ["SOURCE_INSTANCE"]
        9 JUMPIFEQ                         R4 R5 ; [+12]
       11 GETTABLEKS                       R4 R1 K0 ["item"]
       13 GETTABLEKS                       R4 R4 K1 ["source"]
       15 GETUPVAL                         R5 0
       16 GETTABLEKS                       R5 R5 K3 ["SOURCE_MARKETPLACE"]
       18 JUMPIFEQ                         R4 R5 ; [+2]
       20 LOADB                            R3 0 +1
       21 LOADB                            R3 1
       22 MOVE                             R2 R3
       23 GETUPVAL                         R3 1
       24 GETTABLEKS                       R3 R3 K4 ["createElement"]
       26 GETUPVAL                         R4 2
       27 DUPTABLE                         R5 K12 [{"key", "ItemData", "IsUserProvided", "LayoutOrder", "Size", "Delete", "DeleteAll"}]
       28 LOADK                            R6 K13 ["item_%*_%*"]
       29 GETTABLEKS                       R8 R1 K0 ["item"]
       31 GETTABLEKS                       R8 R8 K1 ["source"]
       33 MOVE                             R9 R0
       34 NAMECALL                         R6 R6 K14 ["format"]
       36 CALL                             R6 3 1
       37 SETTABLEKS                       R6 R5 K5 ["key"]
       39 SETTABLEKS                       R1 R5 K6 ["ItemData"]
       41 SETTABLEKS                       R2 R5 K7 ["IsUserProvided"]
       43 JUMPIFNOT                        R2 ; [+2]
       44 MOVE                             R6 R0
       45 JUMP                             ; [+3]
       46 GETUPVAL                         R8 3
       47 LENGTH                           R7 R8
       48 ADD                              R6 R7 R0
       49 SETTABLEKS                       R6 R5 K8 ["LayoutOrder"]
       51 GETUPVAL                         R6 4
       52 GETTABLEKS                       R6 R6 K15 ["CellSize"]
       54 SETTABLEKS                       R6 R5 K9 ["Size"]
       56 GETTABLEKS                       R7 R1 K0 ["item"]
       58 GETTABLEKS                       R7 R7 K1 ["source"]
       60 GETUPVAL                         R8 0
       61 GETTABLEKS                       R8 R8 K16 ["SOURCE_BUILTIN"]
       63 JUMPIFEQ                         R7 R8 ; [+5]
       65 NEWCLOSURE                       R6 P0
       66 CAPTURE                          UPVAL U5
       67 CAPTURE                          VAL R1
       68 JUMP                             ; [+1]
       69 LOADNIL                          R6
       70 SETTABLEKS                       R6 R5 K10 ["Delete"]
       72 GETTABLEKS                       R7 R1 K0 ["item"]
       74 GETTABLEKS                       R7 R7 K1 ["source"]
       76 GETUPVAL                         R8 0
       77 GETTABLEKS                       R8 R8 K16 ["SOURCE_BUILTIN"]
       79 JUMPIFEQ                         R7 R8 ; [+3]
       81 GETUPVAL                         R6 6
       82 JUMP                             ; [+1]
       83 LOADNIL                          R6
       84 SETTABLEKS                       R6 R5 K11 ["DeleteAll"]
       86 CALL                             R3 2 -1
       87 RETURN                           R3 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Catalog"]
        2 NAMECALL                         R1 R1 K1 ["use"]
        4 CALL                             R1 2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["useContext"]
        8 GETUPVAL                         R3 2
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K2 ["useContext"]
       13 GETUPVAL                         R4 3
       14 CALL                             R3 1 1
       15 GETUPVAL                         R4 4
       16 GETTABLEKS                       R4 R4 K3 ["new"]
       18 CALL                             R4 0 1
       19 GETTABLEKS                       R5 R0 K4 ["Palette"]
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       24 NEWCLOSURE                       R7 P0
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          VAL R2
       27 CAPTURE                          VAL R5
       28 CAPTURE                          VAL R3
       29 CAPTURE                          UPVAL U6
       30 NEWTABLE                         R8 0 3
       32 MOVE                             R9 R5
       33 GETTABLEKS                       R10 R2 K6 ["equippableItems"]
       35 GETTABLEKS                       R11 R3 K6 ["equippableItems"]
       37 SETLIST                          R8 R9 3 [1]
       39 CALL                             R6 2 1
       40 GETUPVAL                         R7 1
       41 GETTABLEKS                       R7 R7 K7 ["useCallback"]
       43 NEWCLOSURE                       R8 P1
       44 CAPTURE                          UPVAL U7
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R3
       48 NEWTABLE                         R9 0 3
       50 MOVE                             R10 R2
       51 MOVE                             R11 R3
       52 MOVE                             R12 R5
       53 SETLIST                          R9 R10 3 [1]
       55 CALL                             R7 2 1
       56 GETUPVAL                         R8 1
       57 GETTABLEKS                       R8 R8 K7 ["useCallback"]
       59 NEWCLOSURE                       R9 P2
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R5
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          UPVAL U7
       64 CAPTURE                          VAL R3
       65 NEWTABLE                         R10 0 3
       67 MOVE                             R11 R2
       68 MOVE                             R12 R3
       69 MOVE                             R13 R5
       70 SETLIST                          R10 R11 3 [1]
       72 CALL                             R8 2 1
       73 GETUPVAL                         R9 5
       74 GETTABLEKS                       R9 R9 K8 ["collectArray"]
       76 MOVE                             R10 R6
       77 NEWCLOSURE                       R11 P3
       78 CAPTURE                          UPVAL U7
       79 CAPTURE                          UPVAL U1
       80 CAPTURE                          UPVAL U8
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R1
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R8
       85 CALL                             R9 2 1
       86 GETTABLEKS                       R11 R0 K4 ["Palette"]
       88 GETTABLEKS                       R11 R11 K10 ["PreviewAspectRatio"]
       90 ORK                              R10 R11 K9 [1]
       91 GETUPVAL                         R11 1
       92 GETTABLEKS                       R11 R11 K11 ["createElement"]
       94 GETUPVAL                         R12 9
       95 DUPTABLE                         R13 K13 [{"Layout"}]
       96 GETIMPORT                        R14 K17 [Enum.FillDirection.Vertical]
       98 SETTABLEKS                       R14 R13 K12 ["Layout"]
      100 DUPTABLE                         R14 K20 [{"ScrollingFrame", "AddItemButton"}]
      101 GETUPVAL                         R15 1
      102 GETTABLEKS                       R15 R15 K11 ["createElement"]
      104 GETUPVAL                         R16 10
      105 DUPTABLE                         R17 K25 [{"AutomaticCanvasSize", "LayoutOrder", "Size", "Style"}]
      106 GETIMPORT                        R18 K28 [Enum.AutomaticSize.Y]
      108 SETTABLEKS                       R18 R17 K21 ["AutomaticCanvasSize"]
      110 NAMECALL                         R18 R4 K29 ["getNextOrder"]
      112 CALL                             R18 1 1
      113 SETTABLEKS                       R18 R17 K22 ["LayoutOrder"]
      115 GETIMPORT                        R18 K31 [UDim2.new]
      117 GETIMPORT                        R19 K33 [UDim.new]
      119 LOADN                            R20 1
      120 LOADN                            R21 0
      121 CALL                             R19 2 1
      122 GETTABLEKS                       R20 R1 K34 ["ScrollingFrameHeight"]
      124 CALL                             R18 2 1
      125 SETTABLEKS                       R18 R17 K23 ["Size"]
      127 GETTABLEKS                       R18 R1 K18 ["ScrollingFrame"]
      129 SETTABLEKS                       R18 R17 K24 ["Style"]
      131 DUPTABLE                         R18 K36 [{"UIGridLayout"}]
      132 GETUPVAL                         R19 1
      133 GETTABLEKS                       R19 R19 K11 ["createElement"]
      135 LOADK                            R20 K35 ["UIGridLayout"]
      136 DUPTABLE                         R21 K41 [{"CellPadding", "CellSize", "HorizontalAlignment", "SortOrder"}]
      137 GETIMPORT                        R22 K43 [UDim2.fromOffset]
      139 LOADN                            R23 5
      140 LOADN                            R24 5
      141 CALL                             R22 2 1
      142 SETTABLEKS                       R22 R21 K37 ["CellPadding"]
      144 GETIMPORT                        R22 K31 [UDim2.new]
      146 GETTABLEKS                       R23 R1 K38 ["CellSize"]
      148 GETTABLEKS                       R23 R23 K44 ["X"]
      150 GETIMPORT                        R24 K33 [UDim.new]
      152 GETTABLEKS                       R26 R1 K38 ["CellSize"]
      154 GETTABLEKS                       R26 R26 K27 ["Y"]
      156 GETTABLEKS                       R26 R26 K45 ["Scale"]
      158 DIV                              R25 R26 R10
      159 GETTABLEKS                       R27 R1 K38 ["CellSize"]
      161 GETTABLEKS                       R27 R27 K27 ["Y"]
      163 GETTABLEKS                       R27 R27 K46 ["Offset"]
      165 DIV                              R26 R27 R10
      166 CALL                             R24 2 -1
      167 CALL                             R22 -1 1
      168 SETTABLEKS                       R22 R21 K38 ["CellSize"]
      170 GETIMPORT                        R22 K48 [Enum.HorizontalAlignment.Center]
      172 SETTABLEKS                       R22 R21 K39 ["HorizontalAlignment"]
      174 GETIMPORT                        R22 K49 [Enum.SortOrder.LayoutOrder]
      176 SETTABLEKS                       R22 R21 K40 ["SortOrder"]
      178 DUPTABLE                         R22 K51 [{"UIAspectRatioConstraint"}]
      179 GETUPVAL                         R23 1
      180 GETTABLEKS                       R23 R23 K11 ["createElement"]
      182 LOADK                            R24 K50 ["UIAspectRatioConstraint"]
      183 DUPTABLE                         R25 K53 [{"AspectRatio"}]
      184 SETTABLEKS                       R10 R25 K52 ["AspectRatio"]
      186 CALL                             R23 2 1
      187 SETTABLEKS                       R23 R22 K50 ["UIAspectRatioConstraint"]
      189 CALL                             R19 3 1
      190 SETTABLEKS                       R19 R18 K35 ["UIGridLayout"]
      192 MOVE                             R19 R9
      193 CALL                             R15 4 1
      194 SETTABLEKS                       R15 R14 K18 ["ScrollingFrame"]
      196 GETUPVAL                         R15 1
      197 GETTABLEKS                       R15 R15 K11 ["createElement"]
      199 GETUPVAL                         R16 11
      200 DUPTABLE                         R17 K54 [{"LayoutOrder", "Palette"}]
      201 NAMECALL                         R18 R4 K29 ["getNextOrder"]
      203 CALL                             R18 1 1
      204 SETTABLEKS                       R18 R17 K22 ["LayoutOrder"]
      206 SETTABLEKS                       R5 R17 K4 ["Palette"]
      208 CALL                             R15 2 1
      209 SETTABLEKS                       R15 R14 K19 ["AddItemButton"]
      211 CALL                             R11 3 -1
      212 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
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
       30 GETIMPORT                        R5 K1 [script]
       32 GETTABLEKS                       R5 R5 K10 ["AddItemSplitButton"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETIMPORT                        R6 K1 [script]
       39 GETTABLEKS                       R6 R6 K11 ["CatalogItemButton"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K13 ["Util"]
       48 GETTABLEKS                       R7 R7 K14 ["UserCatalogContext"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K12 ["Src"]
       55 GETTABLEKS                       R8 R8 K15 ["Components"]
       57 GETTABLEKS                       R8 R8 K16 ["MarketplaceCatalogContext"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K12 ["Src"]
       64 GETTABLEKS                       R9 R9 K13 ["Util"]
       66 GETTABLEKS                       R9 R9 K17 ["Constants"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K12 ["Src"]
       73 GETTABLEKS                       R10 R10 K18 ["Resources"]
       75 GETTABLEKS                       R10 R10 K19 ["Theme"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K5 [require]
       80 GETTABLEKS                       R11 R0 K12 ["Src"]
       82 GETTABLEKS                       R11 R11 K20 ["Types"]
       84 CALL                             R10 1 1
       85 GETTABLEKS                       R11 R2 K21 ["UI"]
       87 GETTABLEKS                       R12 R11 K22 ["Pane"]
       89 GETTABLEKS                       R13 R11 K23 ["ScrollingFrame"]
       91 GETTABLEKS                       R14 R2 K13 ["Util"]
       93 GETTABLEKS                       R14 R14 K24 ["LayoutOrderIterator"]
       95 GETTABLEKS                       R15 R2 K25 ["ContextServices"]
       97 GETTABLEKS                       R15 R15 K26 ["Stylizer"]
       99 DUPCLOSURE                       R16 K27 [PROTO_0]
      100 CAPTURE                          VAL R8
      101 DUPCLOSURE                       R17 K28 [PROTO_2]
      102 CAPTURE                          VAL R1
      103 DUPCLOSURE                       R18 K29 [PROTO_8]
      104 CAPTURE                          VAL R15
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R6
      107 CAPTURE                          VAL R7
      108 CAPTURE                          VAL R14
      109 CAPTURE                          VAL R1
      110 CAPTURE                          VAL R16
      111 CAPTURE                          VAL R8
      112 CAPTURE                          VAL R5
      113 CAPTURE                          VAL R12
      114 CAPTURE                          VAL R13
      115 CAPTURE                          VAL R4
      116 RETURN                           R18 1
