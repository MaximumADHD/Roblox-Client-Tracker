PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 JUMPIFNOT                        R3 ; [+2]
        3 GETUPVAL                         R2 2
        4 JUMP                             ; [+1]
        5 LOADN                            R2 0
        6 SUB                              R0 R1 R2
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R3 R1 K0 ["handle"]
        5 GETTABLEKS                       R3 R3 K1 ["instance"]
        7 LOADNIL                          R4
        8 CALL                             R2 2 0
        9 GETTABLEKS                       R2 R1 K0 ["handle"]
       11 GETTABLEKS                       R2 R2 K2 ["destroy"]
       13 CALL                             R2 0 0
       14 GETUPVAL                         R2 0
       15 LOADNIL                          R3
       16 SETTABLE                         R3 R2 R0
       17 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R3 2
        5 JUMPIFNOT                        R3 ; [+2]
        6 GETUPVAL                         R2 3
        7 JUMP                             ; [+1]
        8 LOADN                            R2 0
        9 SUB                              R0 R1 R2
       10 GETUPVAL                         R1 4
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 FORGPREP                         R1
       14 GETTABLEKS                       R6 R5 K0 ["props"]
       16 GETTABLEKS                       R6 R6 K1 ["maxWidth"]
       18 JUMPIFEQ                         R6 R0 ; [+13]
       20 GETTABLEKS                       R6 R5 K0 ["props"]
       22 SETTABLEKS                       R0 R6 K1 ["maxWidth"]
       24 GETTABLEKS                       R6 R5 K2 ["handle"]
       26 GETTABLEKS                       R6 R6 K3 ["update"]
       28 GETTABLEKS                       R7 R5 K0 ["props"]
       30 GETUPVAL                         R8 0
       31 CALL                             R6 2 0
       32 FORGLOOP                         R1 2 ; [-19]
       34 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 LOADN                            R3 2
        2 GETUPVAL                         R4 1
        3 MUL                              R2 R3 R4
        4 SUB                              R0 R1 R2
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["Y"]
        8 FASTCALL2                        MATH_MIN R2 R0 ; [+4]
       10 MOVE                             R3 R0
       11 GETIMPORT                        R1 K3 [math.min]
       13 CALL                             R1 2 1
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K0 ["Y"]
       17 JUMPIFLT                         R0 R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 GETUPVAL                         R3 3
       22 JUMPIFEQ                         R2 R3 ; [+16]
       24 SETUPVAL                         R2 3
       25 GETUPVAL                         R3 4
       26 GETIMPORT                        R4 K6 [UDim.new]
       28 LOADN                            R5 0
       29 GETUPVAL                         R7 3
       30 JUMPIFNOT                        R7 ; [+2]
       31 GETUPVAL                         R6 5
       32 JUMP                             ; [+1]
       33 LOADN                            R6 0
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K7 ["PaddingRight"]
       37 GETUPVAL                         R3 6
       38 CALL                             R3 0 0
       39 GETUPVAL                         R4 2
       40 GETTABLEKS                       R4 R4 K8 ["X"]
       42 LOADN                            R6 2
       43 GETUPVAL                         R7 1
       44 MUL                              R5 R6 R7
       45 ADD                              R3 R4 R5
       46 LOADN                            R6 2
       47 GETUPVAL                         R7 1
       48 MUL                              R5 R6 R7
       49 ADD                              R4 R1 R5
       50 GETUPVAL                         R5 7
       51 GETIMPORT                        R6 K11 [UDim2.fromOffset]
       53 MOVE                             R7 R3
       54 MOVE                             R8 R4
       55 CALL                             R6 2 1
       56 SETTABLEKS                       R6 R5 K12 ["Size"]
       58 GETUPVAL                         R5 8
       59 GETIMPORT                        R6 K11 [UDim2.fromOffset]
       61 GETUPVAL                         R7 9
       62 MOVE                             R8 R1
       63 CALL                             R6 2 1
       64 SETTABLEKS                       R6 R5 K12 ["Size"]
       66 GETUPVAL                         R5 8
       67 GETUPVAL                         R7 3
       68 JUMPIFNOT                        R7 ; [+2]
       69 GETUPVAL                         R6 10
       70 JUMP                             ; [+1]
       71 LOADN                            R6 0
       72 SETTABLEKS                       R6 R5 K13 ["ScrollBarThickness"]
       74 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsoluteSize"]
        3 GETUPVAL                         R1 1
        4 JUMPIFEQ                         R0 R1 ; [+4]
        6 SETUPVAL                         R0 1
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 0
        9 RETURN                           R0 0

PROTO_5:
        0 SETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R1 K0 ["Color"]
        3 GETTABLEKS                       R2 R2 K1 ["OverMedia"]
        5 GETTABLEKS                       R2 R2 K2 ["OverMedia_300"]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R4 R2 K3 ["Color3"]
       10 SETTABLEKS                       R4 R3 K4 ["BackgroundColor3"]
       12 GETUPVAL                         R3 2
       13 GETIMPORT                        R4 K7 [UDim.new]
       15 LOADN                            R5 0
       16 GETTABLEKS                       R6 R1 K8 ["Radius"]
       18 GETTABLEKS                       R6 R6 K9 ["Small"]
       20 CALL                             R4 2 1
       21 SETTABLEKS                       R4 R3 K10 ["CornerRadius"]
       23 NEWTABLE                         R3 0 0
       25 GETTABLEKS                       R4 R0 K11 ["entries"]
       27 LOADNIL                          R5
       28 LOADNIL                          R6
       29 FORGPREP                         R4
       30 GETTABLEKS                       R9 R8 K12 ["key"]
       32 LOADB                            R10 1
       33 SETTABLE                         R10 R3 R9
       34 FORGLOOP                         R4 2 ; [-5]
       36 GETUPVAL                         R4 3
       37 LOADNIL                          R5
       38 LOADNIL                          R6
       39 FORGPREP                         R4
       40 GETTABLE                         R9 R3 R7
       41 JUMPIF                           R9 ; [+17]
       42 GETUPVAL                         R10 3
       43 GETTABLE                         R9 R10 R7
       44 GETUPVAL                         R10 4
       45 GETTABLEKS                       R11 R9 K13 ["handle"]
       47 GETTABLEKS                       R11 R11 K14 ["instance"]
       49 LOADNIL                          R12
       50 CALL                             R10 2 0
       51 GETTABLEKS                       R10 R9 K13 ["handle"]
       53 GETTABLEKS                       R10 R10 K15 ["destroy"]
       55 CALL                             R10 0 0
       56 GETUPVAL                         R10 3
       57 LOADNIL                          R11
       58 SETTABLE                         R11 R10 R7
       59 FORGLOOP                         R4 1 ; [-20]
       61 GETUPVAL                         R5 5
       62 GETUPVAL                         R7 6
       63 JUMPIFNOT                        R7 ; [+2]
       64 GETUPVAL                         R6 7
       65 JUMP                             ; [+1]
       66 LOADN                            R6 0
       67 SUB                              R4 R5 R6
       68 GETTABLEKS                       R5 R0 K11 ["entries"]
       70 LOADNIL                          R6
       71 LOADNIL                          R7
       72 FORGPREP                         R5
       73 DUPTABLE                         R10 K21 [{"name", "order", "variant", "maxWidth", "forceHovered"}]
       74 GETTABLEKS                       R11 R9 K16 ["name"]
       76 SETTABLEKS                       R11 R10 K16 ["name"]
       78 GETTABLEKS                       R11 R9 K17 ["order"]
       80 SETTABLEKS                       R11 R10 K17 ["order"]
       82 GETTABLEKS                       R11 R9 K18 ["variant"]
       84 SETTABLEKS                       R11 R10 K18 ["variant"]
       86 SETTABLEKS                       R4 R10 K19 ["maxWidth"]
       88 GETTABLEKS                       R12 R0 K22 ["forceHoveredInstance"]
       90 GETTABLEKS                       R13 R9 K14 ["instance"]
       92 JUMPIFEQ                         R12 R13 ; [+2]
       94 LOADB                            R11 0 +1
       95 LOADB                            R11 1
       96 SETTABLEKS                       R11 R10 K20 ["forceHovered"]
       98 GETUPVAL                         R12 3
       99 GETTABLEKS                       R13 R9 K12 ["key"]
      101 GETTABLE                         R11 R12 R13
      102 JUMPIF                           R11 ; [+30]
      103 GETUPVAL                         R12 8
      104 GETTABLEKS                       R12 R12 K23 ["create"]
      106 CALL                             R12 0 1
      107 GETTABLEKS                       R13 R12 K14 ["instance"]
      109 GETUPVAL                         R14 9
      110 SETTABLEKS                       R14 R13 K24 ["Parent"]
      112 DUPTABLE                         R13 K26 [{"handle", "instance", "props"}]
      113 SETTABLEKS                       R12 R13 K13 ["handle"]
      115 GETTABLEKS                       R14 R9 K14 ["instance"]
      117 SETTABLEKS                       R14 R13 K14 ["instance"]
      119 SETTABLEKS                       R10 R13 K25 ["props"]
      121 MOVE                             R11 R13
      122 GETUPVAL                         R13 3
      123 GETTABLEKS                       R14 R9 K12 ["key"]
      125 SETTABLE                         R11 R13 R14
      126 GETUPVAL                         R13 4
      127 GETTABLEKS                       R14 R12 K14 ["instance"]
      129 GETTABLEKS                       R15 R9 K14 ["instance"]
      131 CALL                             R13 2 0
      132 JUMP                             ; [+20]
      133 SETTABLEKS                       R10 R11 K25 ["props"]
      135 GETTABLEKS                       R12 R11 K14 ["instance"]
      137 GETTABLEKS                       R13 R9 K14 ["instance"]
      139 JUMPIFEQ                         R12 R13 ; [+13]
      141 GETTABLEKS                       R12 R9 K14 ["instance"]
      143 SETTABLEKS                       R12 R11 K14 ["instance"]
      145 GETUPVAL                         R12 4
      146 GETTABLEKS                       R13 R11 K13 ["handle"]
      148 GETTABLEKS                       R13 R13 K14 ["instance"]
      150 GETTABLEKS                       R14 R9 K14 ["instance"]
      152 CALL                             R12 2 0
      153 GETTABLEKS                       R12 R11 K13 ["handle"]
      155 GETTABLEKS                       R12 R12 K27 ["update"]
      157 MOVE                             R13 R10
      158 MOVE                             R14 R1
      159 CALL                             R12 2 0
      160 FORGLOOP                         R5 2 ; [-88]
      162 GETUPVAL                         R5 10
      163 CALL                             R5 0 0
      164 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADN                            R2 0
        4 GETUPVAL                         R4 1
        5 GETTABLEKS                       R4 R4 K0 ["AbsoluteCanvasSize"]
        7 GETTABLEKS                       R4 R4 K1 ["Y"]
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K2 ["AbsoluteWindowSize"]
       12 GETTABLEKS                       R5 R5 K1 ["Y"]
       14 SUB                              R3 R4 R5
       15 FASTCALL2                        MATH_MAX R2 R3 ; [+3]
       17 GETIMPORT                        R1 K5 [math.max]
       19 CALL                             R1 2 1
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K6 ["CanvasPosition"]
       23 GETTABLEKS                       R4 R4 K1 ["Y"]
       25 ADD                              R3 R4 R0
       26 LOADN                            R4 0
       27 FASTCALL3                        MATH_CLAMP R3 R4 R1
       29 MOVE                             R5 R1
       30 GETIMPORT                        R2 K8 [math.clamp]
       32 CALL                             R2 3 1
       33 GETUPVAL                         R3 1
       34 GETIMPORT                        R4 K11 [Vector2.new]
       36 GETUPVAL                         R5 1
       37 GETTABLEKS                       R5 R5 K6 ["CanvasPosition"]
       39 GETTABLEKS                       R5 R5 K12 ["X"]
       41 MOVE                             R6 R2
       42 CALL                             R4 2 1
       43 SETTABLEKS                       R4 R3 K6 ["CanvasPosition"]
       45 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MUL                              R1 R0 R2
        2 GETUPVAL                         R2 1
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 LOADN                            R3 0
        6 GETUPVAL                         R5 2
        7 GETTABLEKS                       R5 R5 K0 ["AbsoluteCanvasSize"]
        9 GETTABLEKS                       R5 R5 K1 ["Y"]
       11 GETUPVAL                         R6 2
       12 GETTABLEKS                       R6 R6 K2 ["AbsoluteWindowSize"]
       14 GETTABLEKS                       R6 R6 K1 ["Y"]
       16 SUB                              R4 R5 R6
       17 FASTCALL2                        MATH_MAX R3 R4 ; [+3]
       19 GETIMPORT                        R2 K5 [math.max]
       21 CALL                             R2 2 1
       22 GETUPVAL                         R5 2
       23 GETTABLEKS                       R5 R5 K6 ["CanvasPosition"]
       25 GETTABLEKS                       R5 R5 K1 ["Y"]
       27 ADD                              R4 R5 R1
       28 LOADN                            R5 0
       29 FASTCALL3                        MATH_CLAMP R4 R5 R2
       31 MOVE                             R6 R2
       32 GETIMPORT                        R3 K8 [math.clamp]
       34 CALL                             R3 3 1
       35 GETUPVAL                         R4 2
       36 GETIMPORT                        R5 K11 [Vector2.new]
       38 GETUPVAL                         R6 2
       39 GETTABLEKS                       R6 R6 K6 ["CanvasPosition"]
       41 GETTABLEKS                       R6 R6 K12 ["X"]
       43 MOVE                             R7 R3
       44 CALL                             R5 2 1
       45 SETTABLEKS                       R5 R4 K6 ["CanvasPosition"]
       47 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 GETUPVAL                         R6 1
        9 GETTABLE                         R5 R6 R3
       10 GETUPVAL                         R6 2
       11 GETTABLEKS                       R7 R5 K1 ["handle"]
       13 GETTABLEKS                       R7 R7 K2 ["instance"]
       15 LOADNIL                          R8
       16 CALL                             R6 2 0
       17 GETTABLEKS                       R6 R5 K1 ["handle"]
       19 GETTABLEKS                       R6 R6 K3 ["destroy"]
       21 CALL                             R6 0 0
       22 GETUPVAL                         R6 1
       23 LOADNIL                          R7
       24 SETTABLE                         R7 R6 R3
       25 FORGLOOP                         R0 1 ; [-18]
       27 GETUPVAL                         R0 3
       28 NAMECALL                         R0 R0 K4 ["Destroy"]
       30 CALL                             R0 1 0
       31 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["Frame"]
        3 CALL                             R3 1 1
        4 LOADB                            R4 0
        5 SETTABLEKS                       R4 R3 K4 ["AutoLocalize"]
        7 SETTABLEKS                       R1 R3 K5 ["BackgroundTransparency"]
        9 LOADN                            R4 0
       10 SETTABLEKS                       R4 R3 K6 ["BorderSizePixel"]
       12 LOADB                            R4 1
       13 SETTABLEKS                       R4 R3 K7 ["ClipsDescendants"]
       15 GETIMPORT                        R4 K2 [Instance.new]
       17 LOADK                            R5 K8 ["UICorner"]
       18 CALL                             R4 1 1
       19 SETTABLEKS                       R3 R4 K9 ["Parent"]
       21 GETIMPORT                        R5 K2 [Instance.new]
       23 LOADK                            R6 K10 ["UIPadding"]
       24 CALL                             R5 1 1
       25 GETIMPORT                        R6 K12 [UDim.new]
       27 LOADN                            R7 0
       28 GETUPVAL                         R8 0
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R5 K13 ["PaddingTop"]
       32 GETIMPORT                        R6 K12 [UDim.new]
       34 LOADN                            R7 0
       35 GETUPVAL                         R8 0
       36 CALL                             R6 2 1
       37 SETTABLEKS                       R6 R5 K14 ["PaddingBottom"]
       39 GETIMPORT                        R6 K12 [UDim.new]
       41 LOADN                            R7 0
       42 GETUPVAL                         R8 0
       43 CALL                             R6 2 1
       44 SETTABLEKS                       R6 R5 K15 ["PaddingLeft"]
       46 GETIMPORT                        R6 K12 [UDim.new]
       48 LOADN                            R7 0
       49 GETUPVAL                         R8 0
       50 CALL                             R6 2 1
       51 SETTABLEKS                       R6 R5 K16 ["PaddingRight"]
       53 SETTABLEKS                       R3 R5 K9 ["Parent"]
       55 GETIMPORT                        R6 K2 [Instance.new]
       57 LOADK                            R7 K17 ["ScrollingFrame"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K19 [UDim2.new]
       61 CALL                             R7 0 1
       62 SETTABLEKS                       R7 R6 K20 ["CanvasSize"]
       64 GETIMPORT                        R7 K22 [UDim2.fromScale]
       66 LOADN                            R8 1
       67 LOADN                            R9 0
       68 CALL                             R7 2 1
       69 SETTABLEKS                       R7 R6 K23 ["Position"]
       71 GETIMPORT                        R7 K25 [Vector2.new]
       73 LOADN                            R8 1
       74 LOADN                            R9 0
       75 CALL                             R7 2 1
       76 SETTABLEKS                       R7 R6 K26 ["AnchorPoint"]
       78 GETIMPORT                        R7 K30 [Enum.AutomaticSize.XY]
       80 SETTABLEKS                       R7 R6 K31 ["AutomaticCanvasSize"]
       82 GETIMPORT                        R7 K34 [Enum.ScrollingDirection.Y]
       84 SETTABLEKS                       R7 R6 K32 ["ScrollingDirection"]
       86 LOADB                            R7 1
       87 SETTABLEKS                       R7 R6 K7 ["ClipsDescendants"]
       89 LOADB                            R7 1
       90 SETTABLEKS                       R7 R6 K35 ["Active"]
       92 LOADN                            R7 1
       93 SETTABLEKS                       R7 R6 K5 ["BackgroundTransparency"]
       95 LOADN                            R7 0
       96 SETTABLEKS                       R7 R6 K6 ["BorderSizePixel"]
       98 SETTABLEKS                       R3 R6 K9 ["Parent"]
      100 GETIMPORT                        R7 K2 [Instance.new]
      102 LOADK                            R8 K3 ["Frame"]
      103 CALL                             R7 1 1
      104 GETIMPORT                        R8 K30 [Enum.AutomaticSize.XY]
      106 SETTABLEKS                       R8 R7 K28 ["AutomaticSize"]
      108 GETIMPORT                        R8 K37 [UDim2.fromOffset]
      110 LOADN                            R9 0
      111 LOADN                            R10 0
      112 CALL                             R8 2 1
      113 SETTABLEKS                       R8 R7 K38 ["Size"]
      115 GETIMPORT                        R8 K22 [UDim2.fromScale]
      117 LOADN                            R9 1
      118 LOADN                            R10 0
      119 CALL                             R8 2 1
      120 SETTABLEKS                       R8 R7 K23 ["Position"]
      122 GETIMPORT                        R8 K25 [Vector2.new]
      124 LOADN                            R9 1
      125 LOADN                            R10 0
      126 CALL                             R8 2 1
      127 SETTABLEKS                       R8 R7 K26 ["AnchorPoint"]
      129 LOADN                            R8 1
      130 SETTABLEKS                       R8 R7 K5 ["BackgroundTransparency"]
      132 LOADN                            R8 0
      133 SETTABLEKS                       R8 R7 K6 ["BorderSizePixel"]
      135 SETTABLEKS                       R6 R7 K9 ["Parent"]
      137 GETIMPORT                        R8 K2 [Instance.new]
      139 LOADK                            R9 K39 ["UIListLayout"]
      140 CALL                             R8 1 1
      141 GETIMPORT                        R9 K42 [Enum.SortOrder.LayoutOrder]
      143 SETTABLEKS                       R9 R8 K40 ["SortOrder"]
      145 GETIMPORT                        R9 K45 [Enum.HorizontalAlignment.Left]
      147 SETTABLEKS                       R9 R8 K43 ["HorizontalAlignment"]
      149 GETIMPORT                        R9 K48 [Enum.VerticalAlignment.Top]
      151 SETTABLEKS                       R9 R8 K46 ["VerticalAlignment"]
      153 GETIMPORT                        R9 K51 [Enum.ItemLineAlignment.Stretch]
      155 SETTABLEKS                       R9 R8 K49 ["ItemLineAlignment"]
      157 SETTABLEKS                       R7 R8 K9 ["Parent"]
      159 GETIMPORT                        R9 K2 [Instance.new]
      161 LOADK                            R10 K10 ["UIPadding"]
      162 CALL                             R9 1 1
      163 SETTABLEKS                       R7 R9 K9 ["Parent"]
      165 GETIMPORT                        R10 K2 [Instance.new]
      167 LOADK                            R11 K52 ["UISizeConstraint"]
      168 CALL                             R10 1 1
      169 GETIMPORT                        R11 K25 [Vector2.new]
      171 GETUPVAL                         R12 1
      172 LOADK                            R13 K53 [Infinity]
      173 CALL                             R11 2 1
      174 SETTABLEKS                       R11 R10 K54 ["MaxSize"]
      176 SETTABLEKS                       R7 R10 K9 ["Parent"]
      178 NEWTABLE                         R11 0 0
      180 LOADNIL                          R12
      181 GETIMPORT                        R13 K56 [Vector2.zero]
      183 LOADB                            R14 0
      184 NEWCLOSURE                       R15 P0
      185 CAPTURE                          UPVAL U1
      186 CAPTURE                          REF R14
      187 CAPTURE                          UPVAL U2
      188 NEWCLOSURE                       R16 P1
      189 CAPTURE                          VAL R11
      190 CAPTURE                          VAL R2
      191 NEWCLOSURE                       R17 P2
      192 CAPTURE                          REF R12
      193 CAPTURE                          UPVAL U1
      194 CAPTURE                          REF R14
      195 CAPTURE                          UPVAL U2
      196 CAPTURE                          VAL R11
      197 NEWCLOSURE                       R18 P3
      198 CAPTURE                          VAL R0
      199 CAPTURE                          UPVAL U0
      200 CAPTURE                          REF R13
      201 CAPTURE                          REF R14
      202 CAPTURE                          VAL R9
      203 CAPTURE                          UPVAL U2
      204 CAPTURE                          VAL R17
      205 CAPTURE                          VAL R3
      206 CAPTURE                          VAL R6
      207 CAPTURE                          UPVAL U1
      208 CAPTURE                          UPVAL U3
      209 LOADK                            R21 K57 ["AbsoluteSize"]
      210 NAMECALL                         R19 R7 K58 ["GetPropertyChangedSignal"]
      212 CALL                             R19 2 1
      213 NEWCLOSURE                       R21 P4
      214 CAPTURE                          VAL R7
      215 CAPTURE                          REF R13
      216 CAPTURE                          VAL R18
      217 NAMECALL                         R19 R19 K59 ["Connect"]
      219 CALL                             R19 2 1
      220 NEWCLOSURE                       R20 P5
      221 CAPTURE                          REF R12
      222 CAPTURE                          VAL R3
      223 CAPTURE                          VAL R4
      224 CAPTURE                          VAL R11
      225 CAPTURE                          VAL R2
      226 CAPTURE                          UPVAL U1
      227 CAPTURE                          REF R14
      228 CAPTURE                          UPVAL U2
      229 CAPTURE                          UPVAL U4
      230 CAPTURE                          VAL R7
      231 CAPTURE                          VAL R18
      232 NEWCLOSURE                       R21 P6
      233 CAPTURE                          REF R14
      234 CAPTURE                          VAL R6
      235 NEWCLOSURE                       R22 P7
      236 CAPTURE                          UPVAL U5
      237 CAPTURE                          REF R14
      238 CAPTURE                          VAL R6
      239 NEWCLOSURE                       R23 P8
      240 CAPTURE                          REF R14
      241 NEWCLOSURE                       R24 P9
      242 CAPTURE                          VAL R19
      243 CAPTURE                          VAL R11
      244 CAPTURE                          VAL R2
      245 CAPTURE                          VAL R3
      246 DUPTABLE                         R25 K66 [{"instance", "update", "scrollBy", "scrollByRows", "canScroll", "destroy"}]
      247 SETTABLEKS                       R3 R25 K60 ["instance"]
      249 SETTABLEKS                       R20 R25 K61 ["update"]
      251 SETTABLEKS                       R21 R25 K62 ["scrollBy"]
      253 SETTABLEKS                       R22 R25 K63 ["scrollByRows"]
      255 SETTABLEKS                       R23 R25 K64 ["canScroll"]
      257 SETTABLEKS                       R24 R25 K65 ["destroy"]
      259 CLOSEUPVALS                      R12
      260 RETURN                           R25 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AudioViewportVisualizations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Components"]
       27 GETTABLEKS                       R4 R4 K11 ["NameStatusBadge"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R1 K12 ["Utility"]
       32 GETTABLEKS                       R4 R4 K13 ["getTokens"]
       34 GETTABLEKS                       R5 R1 K14 ["Enums"]
       36 GETTABLEKS                       R5 R5 K15 ["ColorMode"]
       38 GETTABLEKS                       R5 R5 K16 ["Dark"]
       40 GETTABLEKS                       R6 R1 K14 ["Enums"]
       42 GETTABLEKS                       R6 R6 K17 ["Device"]
       44 GETTABLEKS                       R6 R6 K18 ["Desktop"]
       46 CALL                             R4 2 1
       47 LOADN                            R6 160
       48 GETTABLEKS                       R7 R4 K19 ["Config"]
       50 GETTABLEKS                       R7 R7 K20 ["UI"]
       52 GETTABLEKS                       R7 R7 K21 ["Scale"]
       54 MUL                              R5 R6 R7
       55 GETTABLEKS                       R6 R4 K22 ["Size"]
       57 GETTABLEKS                       R6 R6 K23 ["Size_100"]
       59 GETTABLEKS                       R7 R4 K22 ["Size"]
       61 GETTABLEKS                       R7 R7 K24 ["Size_50"]
       63 GETTABLEKS                       R8 R4 K22 ["Size"]
       65 GETTABLEKS                       R8 R8 K23 ["Size_100"]
       67 LOADN                            R11 2
       68 MUL                              R10 R11 R6
       69 SUB                              R9 R5 R10
       70 GETTABLEKS                       R10 R4 K22 ["Size"]
       72 GETTABLEKS                       R10 R10 K25 ["Size_400"]
       74 DUPCLOSURE                       R11 K26 [PROTO_10]
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R9
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R3
       80 CAPTURE                          VAL R10
       81 DUPTABLE                         R12 K28 [{"create"}]
       82 SETTABLEKS                       R11 R12 K27 ["create"]
       84 RETURN                           R12 1
