PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["drawing"]
        5 GETTABLEKS                       R1 R1 K1 ["strokes"]
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 FORGPREP                         R1
       10 NEWTABLE                         R6 0 0
       12 GETTABLEKS                       R7 R5 K2 ["points"]
       14 LOADNIL                          R8
       15 LOADNIL                          R9
       16 FORGPREP                         R7
       17 MOVE                             R13 R6
       18 GETIMPORT                        R14 K5 [Vector2.new]
       20 GETTABLEKS                       R15 R11 K6 ["x"]
       22 GETTABLEKS                       R16 R11 K7 ["y"]
       24 CALL                             R14 2 -1
       25 FASTCALL                         TABLE_INSERT ; [+2]
       26 GETIMPORT                        R12 K10 [table.insert]
       28 CALL                             R12 -1 0
       29 FORGLOOP                         R7 2 ; [-13]
       31 DUPTABLE                         R9 K14 [{"id", "points", "color", "width"}]
       32 GETTABLEKS                       R10 R5 K11 ["id"]
       34 SETTABLEKS                       R10 R9 K11 ["id"]
       36 SETTABLEKS                       R6 R9 K2 ["points"]
       38 GETIMPORT                        R10 K16 [Color3.new]
       40 GETTABLEKS                       R12 R5 K12 ["color"]
       42 GETTABLEN                        R11 R12 1
       43 GETTABLEKS                       R13 R5 K12 ["color"]
       45 GETTABLEN                        R12 R13 2
       46 GETTABLEKS                       R14 R5 K12 ["color"]
       48 GETTABLEN                        R13 R14 3
       49 CALL                             R10 3 1
       50 SETTABLEKS                       R10 R9 K12 ["color"]
       52 GETTABLEKS                       R10 R5 K13 ["width"]
       54 SETTABLEKS                       R10 R9 K13 ["width"]
       56 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       58 MOVE                             R8 R0
       59 GETIMPORT                        R7 K10 [table.insert]
       61 CALL                             R7 2 0
       62 FORGLOOP                         R1 2 ; [-53]
       64 GETUPVAL                         R1 1
       65 GETTABLEKS                       R1 R1 K17 ["create"]
       67 MOVE                             R2 R0
       68 CALL                             R1 1 -1
       69 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["readView"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["view"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R2 R2 K1 ["Y"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useMemo"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 NEWTABLE                         R3 0 1
        8 GETTABLEKS                       R4 R0 K1 ["drawing"]
       10 SETLIST                          R3 R4 1 [1]
       12 CALL                             R1 2 1
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K0 ["useMemo"]
       16 NEWCLOSURE                       R3 P1
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R0
       19 NEWTABLE                         R4 0 1
       21 GETTABLEKS                       R5 R0 K2 ["view"]
       23 SETLIST                          R4 R5 1 [1]
       25 CALL                             R2 2 1
       26 GETUPVAL                         R3 3
       27 MOVE                             R4 R2
       28 CALL                             R3 1 1
       29 GETUPVAL                         R4 0
       30 GETTABLEKS                       R4 R4 K3 ["useState"]
       32 LOADN                            R5 0
       33 CALL                             R4 1 2
       34 GETUPVAL                         R6 0
       35 GETTABLEKS                       R6 R6 K4 ["useCallback"]
       37 NEWCLOSURE                       R7 P2
       38 CAPTURE                          VAL R5
       39 NEWTABLE                         R8 0 0
       41 CALL                             R6 2 1
       42 GETTABLEKS                       R8 R2 K5 ["viewportSize"]
       44 GETTABLEKS                       R8 R8 K6 ["X"]
       46 GETTABLEKS                       R9 R2 K5 ["viewportSize"]
       48 GETTABLEKS                       R9 R9 K7 ["Y"]
       50 DIV                              R7 R8 R9
       51 GETUPVAL                         R8 4
       52 GETUPVAL                         R9 5
       53 GETTABLEKS                       R9 R9 K8 ["View"]
       55 DUPTABLE                         R10 K15 [{["tag"] = "size-full clip", ["Visible"], ["onAbsoluteSizeChanged"], ["testId"] = "AnnotationsSavedDrawing"}]
       56 SETTABLEKS                       R3 R10 K11 ["Visible"]
       58 SETTABLEKS                       R6 R10 K12 ["onAbsoluteSizeChanged"]
       60 DUPTABLE                         R11 K17 [{"SavedViewport"}]
       61 GETUPVAL                         R12 4
       62 GETUPVAL                         R13 5
       63 GETTABLEKS                       R13 R13 K8 ["View"]
       65 DUPTABLE                         R14 K21 [{["tag"] = "anchor-top-center", ["Position"], ["Size"]}]
       66 GETIMPORT                        R15 K24 [UDim2.fromScale]
       68 LOADK                            R16 K25 [0.5]
       69 LOADN                            R17 0
       70 CALL                             R15 2 1
       71 SETTABLEKS                       R15 R14 K19 ["Position"]
       73 GETIMPORT                        R15 K27 [UDim2.new]
       75 LOADN                            R16 0
       76 MUL                              R17 R4 R7
       77 LOADN                            R18 1
       78 LOADN                            R19 0
       79 CALL                             R15 4 1
       80 SETTABLEKS                       R15 R14 K20 ["Size"]
       82 DUPTABLE                         R15 K29 [{"Canvas"}]
       83 GETUPVAL                         R16 4
       84 GETUPVAL                         R17 6
       85 DUPTABLE                         R18 K32 [{"session", "onReady"}]
       86 SETTABLEKS                       R1 R18 K30 ["session"]
       88 GETUPVAL                         R19 7
       89 SETTABLEKS                       R19 R18 K31 ["onReady"]
       91 CALL                             R16 2 1
       92 SETTABLEKS                       R16 R15 K28 ["Canvas"]
       94 CALL                             R12 3 1
       95 SETTABLEKS                       R12 R11 K16 ["SavedViewport"]
       97 CALL                             R8 3 -1
       98 RETURN                           R8 -1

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
       23 GETTABLEKS                       R4 R0 K9 ["Adapters"]
       25 GETTABLEKS                       R4 R4 K10 ["Persistence"]
       27 GETTABLEKS                       R4 R4 K11 ["CommonTypes"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K12 ["Tools"]
       34 GETTABLEKS                       R5 R5 K13 ["Draw"]
       36 GETTABLEKS                       R5 R5 K14 ["UI"]
       38 GETTABLEKS                       R5 R5 K15 ["DrawingCanvas"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K12 ["Tools"]
       45 GETTABLEKS                       R6 R6 K13 ["Draw"]
       47 GETTABLEKS                       R6 R6 K16 ["DrawingSession"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K9 ["Adapters"]
       54 GETTABLEKS                       R7 R7 K10 ["Persistence"]
       56 GETTABLEKS                       R7 R7 K17 ["Serialization"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K12 ["Tools"]
       63 GETTABLEKS                       R8 R8 K13 ["Draw"]
       65 GETTABLEKS                       R8 R8 K18 ["Types"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K19 ["Viewport"]
       72 GETTABLEKS                       R9 R9 K20 ["useCameraMatchesView"]
       74 CALL                             R8 1 1
       75 GETTABLEKS                       R9 R2 K21 ["createElement"]
       77 DUPCLOSURE                       R10 K22 [PROTO_0]
       78 DUPCLOSURE                       R11 K23 [PROTO_4]
       79 CAPTURE                          VAL R2
       80 CAPTURE                          VAL R5
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R1
       85 CAPTURE                          VAL R4
       86 CAPTURE                          VAL R10
       87 RETURN                           R11 1
