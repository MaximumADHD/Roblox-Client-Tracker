PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["anchor"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["view"]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onOpen"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["note"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 GETTABLEKS                       R2 R0 K3 ["point"]
        4 GETTABLEKS                       R2 R2 K4 ["X"]
        6 GETTABLEKS                       R3 R0 K3 ["point"]
        8 GETTABLEKS                       R3 R3 K5 ["Y"]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["visible"]
        2 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["note"]
        2 GETTABLEKS                       R1 R1 K1 ["metadata"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K2 ["useMemo"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 NEWTABLE                         R4 0 1
       12 MOVE                             R5 R1
       13 SETLIST                          R4 R5 1 [1]
       15 CALL                             R2 2 1
       16 GETUPVAL                         R3 2
       17 MOVE                             R4 R2
       18 GETTABLEKS                       R5 R0 K3 ["toolbarRef"]
       20 CALL                             R3 2 4
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K4 ["useCallback"]
       24 NEWCLOSURE                       R8 P1
       25 CAPTURE                          VAL R0
       26 NEWTABLE                         R9 0 2
       28 GETTABLEKS                       R10 R0 K5 ["onOpen"]
       30 GETTABLEKS                       R11 R0 K0 ["note"]
       32 SETLIST                          R9 R10 2 [1]
       34 CALL                             R7 2 1
       35 GETUPVAL                         R8 3
       36 GETUPVAL                         R9 4
       37 GETTABLEKS                       R9 R9 K6 ["View"]
       39 DUPTABLE                         R10 K12 [{["tag"] = "size-full", ["ref"], ["ZIndex"] = 2}]
       40 SETTABLEKS                       R4 R10 K9 ["ref"]
       42 DUPTABLE                         R11 K14 [{"Marker"}]
       43 GETUPVAL                         R12 3
       44 GETUPVAL                         R13 4
       45 GETTABLEKS                       R13 R13 K6 ["View"]
       47 DUPTABLE                         R14 K19 [{["tag"] = "anchor-bottom-left", ["Position"], ["Size"], ["Visible"]}]
       48 DUPCLOSURE                       R17 K20 [PROTO_2]
       49 NAMECALL                         R15 R3 K21 ["map"]
       51 CALL                             R15 2 1
       52 SETTABLEKS                       R15 R14 K16 ["Position"]
       54 GETIMPORT                        R15 K24 [UDim2.fromOffset]
       56 MOVE                             R16 R6
       57 MOVE                             R17 R6
       58 CALL                             R15 2 1
       59 SETTABLEKS                       R15 R14 K17 ["Size"]
       61 DUPCLOSURE                       R17 K25 [PROTO_3]
       62 NAMECALL                         R15 R3 K21 ["map"]
       64 CALL                             R15 2 1
       65 SETTABLEKS                       R15 R14 K18 ["Visible"]
       67 DUPTABLE                         R15 K27 [{"Popover"}]
       68 GETUPVAL                         R16 3
       69 GETUPVAL                         R17 4
       70 GETTABLEKS                       R17 R17 K26 ["Popover"]
       72 GETTABLEKS                       R17 R17 K28 ["Root"]
       74 DUPTABLE                         R18 K30 [{"isOpen"}]
       75 GETTABLEKS                       R19 R0 K29 ["isOpen"]
       77 SETTABLEKS                       R19 R18 K29 ["isOpen"]
       79 DUPTABLE                         R19 K33 [{"Anchor", "Content"}]
       80 GETUPVAL                         R20 3
       81 GETUPVAL                         R21 4
       82 GETTABLEKS                       R21 R21 K26 ["Popover"]
       84 GETTABLEKS                       R21 R21 K31 ["Anchor"]
       86 LOADNIL                          R22
       87 DUPTABLE                         R23 K35 [{"Pin"}]
       88 GETUPVAL                         R24 3
       89 GETUPVAL                         R25 5
       90 DUPTABLE                         R26 K43 [{["testId"] = "AnnotationsSavedMarker", ["text"], ["isResolved"], ["hideTooltip"], ["isFocused"], ["onActivated"]}]
       91 GETTABLEKS                       R27 R1 K44 ["prompt"]
       93 SETTABLEKS                       R27 R26 K38 ["text"]
       95 GETTABLEKS                       R28 R1 K45 ["status"]
       97 JUMPIFEQKS                       R28 K46 ["done"] ; [+2]
       99 LOADB                            R27 0 +1
      100 LOADB                            R27 1
      101 SETTABLEKS                       R27 R26 K39 ["isResolved"]
      103 GETTABLEKS                       R27 R0 K29 ["isOpen"]
      105 SETTABLEKS                       R27 R26 K40 ["hideTooltip"]
      107 GETTABLEKS                       R27 R0 K29 ["isOpen"]
      109 SETTABLEKS                       R27 R26 K41 ["isFocused"]
      111 SETTABLEKS                       R7 R26 K42 ["onActivated"]
      113 CALL                             R24 2 1
      114 SETTABLEKS                       R24 R23 K34 ["Pin"]
      116 CALL                             R20 3 1
      117 SETTABLEKS                       R20 R19 K31 ["Anchor"]
      119 GETUPVAL                         R20 3
      120 GETUPVAL                         R21 4
      121 GETTABLEKS                       R21 R21 K26 ["Popover"]
      123 GETTABLEKS                       R21 R21 K32 ["Content"]
      125 DUPTABLE                         R22 K54 [{["side"], ["align"], ["hasArrow"] = False, ["isFocusable"] = True, ["onPressedOutside"]}]
      126 GETUPVAL                         R23 4
      127 GETTABLEKS                       R23 R23 K55 ["Enums"]
      129 GETTABLEKS                       R23 R23 K56 ["PopoverSide"]
      131 GETTABLEKS                       R23 R23 K57 ["Right"]
      133 SETTABLEKS                       R23 R22 K47 ["side"]
      135 GETUPVAL                         R23 4
      136 GETTABLEKS                       R23 R23 K55 ["Enums"]
      138 GETTABLEKS                       R23 R23 K58 ["PopoverAlign"]
      140 GETTABLEKS                       R23 R23 K59 ["Start"]
      142 SETTABLEKS                       R23 R22 K48 ["align"]
      144 GETTABLEKS                       R23 R0 K60 ["onClose"]
      146 SETTABLEKS                       R23 R22 K53 ["onPressedOutside"]
      148 DUPTABLE                         R23 K62 [{"Editor"}]
      149 GETUPVAL                         R24 3
      150 GETUPVAL                         R25 6
      151 DUPTABLE                         R26 K67 [{"note", "isReadOnly", "onEdit", "onResolvedChanged", "onDelete", "onClose"}]
      152 GETTABLEKS                       R27 R0 K0 ["note"]
      154 SETTABLEKS                       R27 R26 K0 ["note"]
      156 GETTABLEKS                       R27 R0 K63 ["isReadOnly"]
      158 SETTABLEKS                       R27 R26 K63 ["isReadOnly"]
      160 GETTABLEKS                       R27 R0 K64 ["onEdit"]
      162 SETTABLEKS                       R27 R26 K64 ["onEdit"]
      164 GETTABLEKS                       R27 R0 K65 ["onResolvedChanged"]
      166 SETTABLEKS                       R27 R26 K65 ["onResolvedChanged"]
      168 GETTABLEKS                       R27 R0 K66 ["onDelete"]
      170 SETTABLEKS                       R27 R26 K66 ["onDelete"]
      172 GETTABLEKS                       R27 R0 K60 ["onClose"]
      174 SETTABLEKS                       R27 R26 K60 ["onClose"]
      176 CALL                             R24 2 1
      177 SETTABLEKS                       R24 R23 K61 ["Editor"]
      179 CALL                             R20 3 1
      180 SETTABLEKS                       R20 R19 K32 ["Content"]
      182 CALL                             R16 3 1
      183 SETTABLEKS                       R16 R15 K26 ["Popover"]
      185 CALL                             R12 3 1
      186 SETTABLEKS                       R12 R11 K13 ["Marker"]
      188 CALL                             R8 3 -1
      189 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Notes"]
       25 GETTABLEKS                       R4 R4 K10 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["NoteMarker"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K12 ["Adapters"]
       34 GETTABLEKS                       R5 R5 K13 ["Persistence"]
       36 GETTABLEKS                       R5 R5 K14 ["Types"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Notes"]
       43 GETTABLEKS                       R6 R6 K10 ["UI"]
       45 GETTABLEKS                       R6 R6 K15 ["SavedNoteEditor"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K16 ["Viewport"]
       52 GETTABLEKS                       R7 R7 K17 ["resolveSavedAnchor"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K16 ["Viewport"]
       59 GETTABLEKS                       R8 R8 K18 ["useProjectedAnchor"]
       61 CALL                             R7 1 1
       62 GETTABLEKS                       R8 R2 K19 ["createElement"]
       64 DUPCLOSURE                       R9 K20 [PROTO_4]
       65 CAPTURE                          VAL R2
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R1
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R5
       72 RETURN                           R9 1
