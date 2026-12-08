PROTO_0:
        0 JUMPIF                           R0 ; [+4]
        1 GETIMPORT                        R1 K2 [UDim2.new]
        3 CALL                             R1 0 -1
        4 RETURN                           R1 -1
        5 GETIMPORT                        R1 K4 [UDim2.fromOffset]
        7 GETTABLEKS                       R3 R0 K5 ["X"]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K6 ["Min"]
       12 GETTABLEKS                       R4 R4 K5 ["X"]
       14 SUB                              R2 R3 R4
       15 GETTABLEKS                       R4 R0 K7 ["Y"]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K6 ["Min"]
       20 GETTABLEKS                       R5 R5 K7 ["Y"]
       22 SUB                              R3 R4 R5
       23 CALL                             R1 2 -1
       24 RETURN                           R1 -1

PROTO_1:
        0 GETTABLEN                        R1 R0 1
        1 GETTABLEN                        R2 R0 2
        2 JUMPIFNOT                        R1 ; [+1]
        3 JUMPIF                           R2 ; [+4]
        4 GETIMPORT                        R3 K2 [UDim2.new]
        6 CALL                             R3 0 -1
        7 RETURN                           R3 -1
        8 SUB                              R3 R2 R1
        9 GETIMPORT                        R4 K4 [UDim2.fromOffset]
       11 GETTABLEKS                       R5 R3 K5 ["X"]
       13 GETTABLEKS                       R6 R3 K6 ["Y"]
       15 CALL                             R4 2 -1
       16 RETURN                           R4 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["SelectionStart"]
        6 GETTABLEKS                       R4 R1 K3 ["SelectionEnd"]
        8 GETTABLEKS                       R5 R1 K4 ["SourceExtents"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K5 ["createElement"]
       13 GETUPVAL                         R7 1
       14 DUPTABLE                         R8 K8 [{"OnDragMoved", "OnDragEnded"}]
       15 GETTABLEKS                       R9 R1 K6 ["OnDragMoved"]
       17 SETTABLEKS                       R9 R8 K6 ["OnDragMoved"]
       19 GETTABLEKS                       R9 R1 K7 ["OnDragEnded"]
       21 SETTABLEKS                       R9 R8 K7 ["OnDragEnded"]
       23 DUPTABLE                         R9 K10 [{"Extents"}]
       24 GETUPVAL                         R10 0
       25 GETTABLEKS                       R10 R10 K5 ["createElement"]
       27 LOADK                            R11 K11 ["Frame"]
       28 DUPTABLE                         R12 K18 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"], ["ClipsDescendants"] = True}]
       29 GETIMPORT                        R13 K21 [UDim2.fromOffset]
       31 GETTABLEKS                       R14 R5 K22 ["Min"]
       33 GETTABLEKS                       R14 R14 K23 ["X"]
       35 GETTABLEKS                       R15 R5 K22 ["Min"]
       37 GETTABLEKS                       R15 R15 K24 ["Y"]
       39 CALL                             R13 2 1
       40 SETTABLEKS                       R13 R12 K14 ["Position"]
       42 GETIMPORT                        R13 K21 [UDim2.fromOffset]
       44 GETTABLEKS                       R14 R5 K25 ["Width"]
       46 GETTABLEKS                       R15 R5 K26 ["Height"]
       48 CALL                             R13 2 1
       49 SETTABLEKS                       R13 R12 K15 ["Size"]
       51 DUPTABLE                         R13 K28 [{"Box"}]
       52 GETUPVAL                         R14 0
       53 GETTABLEKS                       R14 R14 K5 ["createElement"]
       55 LOADK                            R15 K11 ["Frame"]
       56 DUPTABLE                         R16 K31 [{["BackgroundColor3"], ["BackgroundTransparency"] = 0.8, ["Position"], ["Size"]}]
       57 GETTABLEKS                       R17 R2 K32 ["selectionBox"]
       59 SETTABLEKS                       R17 R16 K29 ["BackgroundColor3"]
       61 MOVE                             R17 R3
       62 JUMPIFNOT                        R17 ; [+5]
       63 NEWCLOSURE                       R19 P0
       64 CAPTURE                          VAL R5
       65 NAMECALL                         R17 R3 K33 ["map"]
       67 CALL                             R17 2 1
       68 SETTABLEKS                       R17 R16 K14 ["Position"]
       70 MOVE                             R17 R3
       71 JUMPIFNOT                        R17 ; [+16]
       72 MOVE                             R17 R4
       73 JUMPIFNOT                        R17 ; [+14]
       74 GETUPVAL                         R17 0
       75 GETTABLEKS                       R17 R17 K34 ["joinBindings"]
       77 NEWTABLE                         R18 0 2
       79 MOVE                             R19 R3
       80 MOVE                             R20 R4
       81 SETLIST                          R18 R19 2 [1]
       83 CALL                             R17 1 1
       84 DUPCLOSURE                       R19 K35 [PROTO_1]
       85 NAMECALL                         R17 R17 K33 ["map"]
       87 CALL                             R17 2 1
       88 SETTABLEKS                       R17 R16 K15 ["Size"]
       90 CALL                             R14 2 1
       91 SETTABLEKS                       R14 R13 K27 ["Box"]
       93 CALL                             R10 3 1
       94 SETTABLEKS                       R10 R9 K9 ["Extents"]
       96 CALL                             R6 3 -1
       97 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["withContext"]
       25 GETTABLEKS                       R5 R2 K11 ["UI"]
       27 GETTABLEKS                       R5 R5 K12 ["DragListener"]
       29 GETTABLEKS                       R6 R1 K13 ["PureComponent"]
       31 LOADK                            R8 K14 ["SelectionBox"]
       32 NAMECALL                         R6 R6 K15 ["extend"]
       34 CALL                             R6 2 1
       35 DUPCLOSURE                       R7 K16 [PROTO_2]
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R5
       38 SETTABLEKS                       R7 R6 K17 ["render"]
       40 MOVE                             R7 R4
       41 DUPTABLE                         R8 K19 [{"Stylizer"}]
       42 GETTABLEKS                       R9 R3 K18 ["Stylizer"]
       44 SETTABLEKS                       R9 R8 K18 ["Stylizer"]
       46 CALL                             R7 1 1
       47 MOVE                             R8 R6
       48 CALL                             R7 1 1
       49 MOVE                             R6 R7
       50 RETURN                           R6 1
