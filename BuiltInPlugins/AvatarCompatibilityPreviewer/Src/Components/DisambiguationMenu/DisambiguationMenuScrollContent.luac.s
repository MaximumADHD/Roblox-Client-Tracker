PROTO_0:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 1
        7 SETTABLE                         R2 R0 R1
        8 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setSelections"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 1
        4 NEWTABLE                         R1 0 0
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["ambiguousAssets"]
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 GETUPVAL                         R8 1
       13 GETTABLEKS                       R8 R8 K2 ["selections"]
       15 GETTABLE                         R7 R8 R6
       16 GETTABLEKS                       R8 R6 K3 ["worldModel"]
       18 GETTABLEKS                       R8 R8 K4 ["Name"]
       20 GETUPVAL                         R9 2
       21 GETTABLEKS                       R9 R9 K5 ["createElement"]
       23 GETUPVAL                         R10 3
       24 DUPTABLE                         R11 K11 [{"AmbiguousAsset", "AssignedPalette", "LayoutOrder", "SetAssignedPalette", "AssetTypeSubtitleText"}]
       25 SETTABLEKS                       R6 R11 K6 ["AmbiguousAsset"]
       27 SETTABLEKS                       R7 R11 K7 ["AssignedPalette"]
       29 NAMECALL                         R12 R0 K12 ["getNextOrder"]
       31 CALL                             R12 1 1
       32 SETTABLEKS                       R12 R11 K8 ["LayoutOrder"]
       34 NEWCLOSURE                       R12 P0
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          VAL R6
       37 SETTABLEKS                       R12 R11 K9 ["SetAssignedPalette"]
       39 GETUPVAL                         R12 1
       40 GETTABLEKS                       R12 R12 K13 ["getAssetTypeLabel"]
       42 MOVE                             R13 R6
       43 MOVE                             R14 R7
       44 CALL                             R12 2 1
       45 SETTABLEKS                       R12 R11 K10 ["AssetTypeSubtitleText"]
       47 CALL                             R9 2 1
       48 SETTABLE                         R9 R1 R8
       49 FORGLOOP                         R2 2 ; [-38]
       51 GETUPVAL                         R3 1
       52 GETTABLEKS                       R3 R3 K14 ["loneMeshParts"]
       54 LENGTH                           R2 R3
       55 LOADN                            R3 0
       56 JUMPIFNOTLT                      R3 R2 ; [+21]
       58 GETUPVAL                         R3 1
       59 GETTABLEKS                       R3 R3 K1 ["ambiguousAssets"]
       61 LENGTH                           R2 R3
       62 LOADN                            R3 0
       63 JUMPIFNOTLT                      R3 R2 ; [+14]
       65 GETUPVAL                         R2 2
       66 GETTABLEKS                       R2 R2 K5 ["createElement"]
       68 GETUPVAL                         R3 4
       69 DUPTABLE                         R4 K15 [{"LayoutOrder"}]
       70 NAMECALL                         R5 R0 K12 ["getNextOrder"]
       72 CALL                             R5 1 1
       73 SETTABLEKS                       R5 R4 K8 ["LayoutOrder"]
       75 CALL                             R2 2 1
       76 SETTABLEKS                       R2 R1 K16 ["Separator"]
       78 GETUPVAL                         R2 1
       79 GETTABLEKS                       R2 R2 K14 ["loneMeshParts"]
       81 LOADNIL                          R3
       82 LOADNIL                          R4
       83 FORGPREP                         R2
       84 LOADK                            R8 K17 ["Lone_"]
       85 GETTABLEKS                       R9 R6 K4 ["Name"]
       87 CONCAT                           R7 R8 R9
       88 GETUPVAL                         R8 2
       89 GETTABLEKS                       R8 R8 K5 ["createElement"]
       91 GETUPVAL                         R9 5
       92 DUPTABLE                         R10 K22 [{"key", "Assignment", "LayoutOrder", "MeshPart", "SetAssignment"}]
       93 GETUPVAL                         R11 1
       94 GETTABLEKS                       R11 R11 K23 ["uniqueKey"]
       96 GETTABLEKS                       R12 R6 K4 ["Name"]
       98 CALL                             R11 1 1
       99 SETTABLEKS                       R11 R10 K18 ["key"]
      101 GETUPVAL                         R12 1
      102 GETTABLEKS                       R12 R12 K24 ["loneMeshPartAssignments"]
      104 GETTABLE                         R11 R12 R6
      105 SETTABLEKS                       R11 R10 K19 ["Assignment"]
      107 NAMECALL                         R11 R0 K12 ["getNextOrder"]
      109 CALL                             R11 1 1
      110 SETTABLEKS                       R11 R10 K8 ["LayoutOrder"]
      112 SETTABLEKS                       R6 R10 K20 ["MeshPart"]
      114 GETUPVAL                         R11 1
      115 GETTABLEKS                       R11 R11 K25 ["addLoneMeshPartAssignment"]
      117 SETTABLEKS                       R11 R10 K21 ["SetAssignment"]
      119 CALL                             R8 2 1
      120 SETTABLE                         R8 R1 R7
      121 FORGLOOP                         R2 2 ; [-38]
      123 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 NEWTABLE                         R3 0 7
       12 GETTABLEKS                       R4 R0 K1 ["ambiguousAssets"]
       14 GETTABLEKS                       R5 R0 K2 ["loneMeshParts"]
       16 GETTABLEKS                       R6 R0 K3 ["selections"]
       18 GETTABLEKS                       R7 R0 K4 ["loneMeshPartAssignments"]
       20 GETTABLEKS                       R8 R0 K5 ["addLoneMeshPartAssignment"]
       22 GETTABLEKS                       R9 R0 K6 ["getAssetTypeLabel"]
       24 GETTABLEKS                       R10 R0 K7 ["uniqueKey"]
       26 SETLIST                          R3 R4 7 [1]
       28 CALL                             R1 2 1
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K8 ["createElement"]
       32 GETUPVAL                         R3 5
       33 DUPTABLE                         R4 K15 [{["tag"] = "size-full", ["Size"], ["scroll"], ["sizeConstraint"], ["LayoutOrder"]}]
       34 GETIMPORT                        R5 K18 [UDim2.new]
       36 LOADN                            R6 1
       37 LOADN                            R7 0
       38 LOADN                            R8 0
       39 GETTABLEKS                       R9 R0 K19 ["scrollHeight"]
       41 CALL                             R5 4 1
       42 SETTABLEKS                       R5 R4 K11 ["Size"]
       44 DUPTABLE                         R5 K25 [{"ScrollingDirection", "AutomaticCanvasSize", "CanvasSize", "scrollBarVisibility", "VerticalScrollBarInset"}]
       45 GETIMPORT                        R6 K28 [Enum.ScrollingDirection.Y]
       47 SETTABLEKS                       R6 R5 K20 ["ScrollingDirection"]
       49 GETIMPORT                        R6 K30 [Enum.AutomaticSize.Y]
       51 SETTABLEKS                       R6 R5 K21 ["AutomaticCanvasSize"]
       53 GETIMPORT                        R6 K32 [UDim2.fromScale]
       55 LOADN                            R7 0
       56 LOADN                            R8 1
       57 CALL                             R6 2 1
       58 SETTABLEKS                       R6 R5 K22 ["CanvasSize"]
       60 GETUPVAL                         R6 6
       61 GETTABLEKS                       R6 R6 K33 ["Auto"]
       63 SETTABLEKS                       R6 R5 K23 ["scrollBarVisibility"]
       65 GETIMPORT                        R6 K36 [Enum.ScrollBarInset.Always]
       67 SETTABLEKS                       R6 R5 K24 ["VerticalScrollBarInset"]
       69 SETTABLEKS                       R5 R4 K12 ["scroll"]
       71 DUPTABLE                         R5 K38 [{"MaxSize"}]
       72 GETIMPORT                        R6 K40 [Vector2.new]
       74 GETTABLEKS                       R7 R0 K41 ["dialogWidth"]
       76 GETTABLEKS                       R8 R0 K19 ["scrollHeight"]
       78 CALL                             R6 2 1
       79 SETTABLEKS                       R6 R5 K37 ["MaxSize"]
       81 SETTABLEKS                       R5 R4 K13 ["sizeConstraint"]
       83 GETTABLEKS                       R5 R0 K42 ["layoutOrder"]
       85 SETTABLEKS                       R5 R4 K14 ["LayoutOrder"]
       87 DUPTABLE                         R5 K44 [{"Content"}]
       88 GETUPVAL                         R6 0
       89 GETTABLEKS                       R6 R6 K8 ["createElement"]
       91 GETUPVAL                         R7 7
       92 DUPTABLE                         R8 K46 [{["tag"] = "col size-full-0 auto-y padding-right-large"}]
       93 MOVE                             R9 R1
       94 CALL                             R6 3 1
       95 SETTABLEKS                       R6 R5 K43 ["Content"]
       97 CALL                             R2 3 -1
       98 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K1 [script]
       11 GETTABLEKS                       R2 R2 K6 ["Parent"]
       13 GETTABLEKS                       R2 R2 K7 ["AmbiguousAssetEntry"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K8 ["Packages"]
       20 GETTABLEKS                       R3 R3 K9 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K10 ["LoneMeshPartEntry"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Packages"]
       36 GETTABLEKS                       R5 R5 K11 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K12 ["Src"]
       43 GETTABLEKS                       R6 R6 K13 ["Types"]
       45 CALL                             R5 1 1
       46 GETTABLEKS                       R6 R2 K14 ["Util"]
       48 GETTABLEKS                       R6 R6 K15 ["LayoutOrderIterator"]
       50 GETTABLEKS                       R7 R2 K16 ["UI"]
       52 GETTABLEKS                       R7 R7 K17 ["Separator"]
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K8 ["Packages"]
       58 GETTABLEKS                       R9 R9 K18 ["Foundation"]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R9 R8 K19 ["Enums"]
       63 GETTABLEKS                       R9 R9 K20 ["ScrollBarVisibility"]
       65 GETTABLEKS                       R10 R8 K21 ["View"]
       67 GETTABLEKS                       R11 R8 K22 ["ScrollView"]
       69 DUPCLOSURE                       R12 K23 [PROTO_3]
       70 CAPTURE                          VAL R4
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R3
       75 CAPTURE                          VAL R11
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R10
       78 RETURN                           R12 1
