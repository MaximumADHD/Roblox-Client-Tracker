PROTO_0:
        0 GETTABLEKS                       R3 R1 K0 ["DragStartLocation"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["Missing required property 'DragStartLocation'."]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R3 R1 K4 ["DragEndLocation"]
       10 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       12 LOADK                            R4 K5 ["Missing required property 'DragEndLocation'."]
       13 GETIMPORT                        R2 K3 [assert]
       15 CALL                             R2 2 0
       16 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["DragStartLocation"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["DragEndLocation"]
        8 JUMPIFNOT                        R1 ; [+1]
        9 JUMPIF                           R2 ; [+2]
       10 LOADNIL                          R3
       11 RETURN                           R3 1
       12 GETUPVAL                         R3 0
       13 NAMECALL                         R3 R3 K3 ["GetGuiInset"]
       15 CALL                             R3 1 1
       16 GETIMPORT                        R4 K6 [Rect.new]
       18 SUB                              R5 R1 R3
       19 SUB                              R6 R2 R3
       20 CALL                             R4 2 1
       21 GETUPVAL                         R5 1
       22 GETTABLEKS                       R5 R5 K7 ["createElement"]
       24 LOADK                            R6 K8 ["ScreenGui"]
       25 DUPTABLE                         R7 K11 [{["ClipToDeviceSafeArea"] = False}]
       26 NEWTABLE                         R8 0 1
       28 GETUPVAL                         R9 1
       29 GETTABLEKS                       R9 R9 K7 ["createElement"]
       31 LOADK                            R10 K12 ["Frame"]
       32 DUPTABLE                         R11 K19 [{["Position"], ["Size"], ["BackgroundColor3"], ["BackgroundTransparency"], ["BorderSizePixel"] = 0}]
       33 GETIMPORT                        R12 K22 [UDim2.fromOffset]
       35 GETTABLEKS                       R13 R4 K23 ["Min"]
       37 GETTABLEKS                       R13 R13 K24 ["X"]
       39 GETTABLEKS                       R14 R4 K23 ["Min"]
       41 GETTABLEKS                       R14 R14 K25 ["Y"]
       43 CALL                             R12 2 1
       44 SETTABLEKS                       R12 R11 K13 ["Position"]
       46 GETIMPORT                        R12 K22 [UDim2.fromOffset]
       48 GETTABLEKS                       R13 R4 K26 ["Width"]
       50 GETTABLEKS                       R14 R4 K27 ["Height"]
       52 CALL                             R12 2 1
       53 SETTABLEKS                       R12 R11 K14 ["Size"]
       55 GETTABLEKS                       R12 R0 K0 ["props"]
       57 GETTABLEKS                       R12 R12 K15 ["BackgroundColor3"]
       59 SETTABLEKS                       R12 R11 K15 ["BackgroundColor3"]
       61 GETTABLEKS                       R12 R0 K0 ["props"]
       63 GETTABLEKS                       R12 R12 K16 ["BackgroundTransparency"]
       65 SETTABLEKS                       R12 R11 K16 ["BackgroundTransparency"]
       67 DUPTABLE                         R12 K32 [{"Left", "Top", "Right", "Bottom"}]
       68 GETUPVAL                         R13 1
       69 GETTABLEKS                       R13 R13 K7 ["createElement"]
       71 LOADK                            R14 K12 ["Frame"]
       72 DUPTABLE                         R15 K33 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
       73 GETIMPORT                        R16 K34 [UDim2.new]
       75 LOADN                            R17 0
       76 LOADN                            R18 1
       77 LOADN                            R19 1
       78 LOADN                            R20 0
       79 CALL                             R16 4 1
       80 SETTABLEKS                       R16 R15 K14 ["Size"]
       82 GETTABLEKS                       R16 R0 K0 ["props"]
       84 GETTABLEKS                       R16 R16 K35 ["BorderColor3"]
       86 SETTABLEKS                       R16 R15 K15 ["BackgroundColor3"]
       88 CALL                             R13 2 1
       89 SETTABLEKS                       R13 R12 K28 ["Left"]
       91 GETUPVAL                         R13 1
       92 GETTABLEKS                       R13 R13 K7 ["createElement"]
       94 LOADK                            R14 K12 ["Frame"]
       95 DUPTABLE                         R15 K33 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
       96 GETIMPORT                        R16 K34 [UDim2.new]
       98 LOADN                            R17 1
       99 LOADN                            R18 0
      100 LOADN                            R19 0
      101 LOADN                            R20 1
      102 CALL                             R16 4 1
      103 SETTABLEKS                       R16 R15 K14 ["Size"]
      105 GETTABLEKS                       R16 R0 K0 ["props"]
      107 GETTABLEKS                       R16 R16 K35 ["BorderColor3"]
      109 SETTABLEKS                       R16 R15 K15 ["BackgroundColor3"]
      111 CALL                             R13 2 1
      112 SETTABLEKS                       R13 R12 K29 ["Top"]
      114 GETUPVAL                         R13 1
      115 GETTABLEKS                       R13 R13 K7 ["createElement"]
      117 LOADK                            R14 K12 ["Frame"]
      118 DUPTABLE                         R15 K37 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      119 GETIMPORT                        R16 K39 [Vector2.new]
      121 LOADN                            R17 1
      122 LOADN                            R18 0
      123 CALL                             R16 2 1
      124 SETTABLEKS                       R16 R15 K36 ["AnchorPoint"]
      126 GETIMPORT                        R16 K41 [UDim2.fromScale]
      128 LOADN                            R17 1
      129 LOADN                            R18 0
      130 CALL                             R16 2 1
      131 SETTABLEKS                       R16 R15 K13 ["Position"]
      133 GETIMPORT                        R16 K34 [UDim2.new]
      135 LOADN                            R17 0
      136 LOADN                            R18 1
      137 LOADN                            R19 1
      138 LOADN                            R20 0
      139 CALL                             R16 4 1
      140 SETTABLEKS                       R16 R15 K14 ["Size"]
      142 GETTABLEKS                       R16 R0 K0 ["props"]
      144 GETTABLEKS                       R16 R16 K35 ["BorderColor3"]
      146 SETTABLEKS                       R16 R15 K15 ["BackgroundColor3"]
      148 CALL                             R13 2 1
      149 SETTABLEKS                       R13 R12 K30 ["Right"]
      151 GETUPVAL                         R13 1
      152 GETTABLEKS                       R13 R13 K7 ["createElement"]
      154 LOADK                            R14 K12 ["Frame"]
      155 DUPTABLE                         R15 K37 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      156 GETIMPORT                        R16 K39 [Vector2.new]
      158 LOADN                            R17 0
      159 LOADN                            R18 1
      160 CALL                             R16 2 1
      161 SETTABLEKS                       R16 R15 K36 ["AnchorPoint"]
      163 GETIMPORT                        R16 K41 [UDim2.fromScale]
      165 LOADN                            R17 0
      166 LOADN                            R18 1
      167 CALL                             R16 2 1
      168 SETTABLEKS                       R16 R15 K13 ["Position"]
      170 GETIMPORT                        R16 K34 [UDim2.new]
      172 LOADN                            R17 1
      173 LOADN                            R18 0
      174 LOADN                            R19 0
      175 LOADN                            R20 1
      176 CALL                             R16 4 1
      177 SETTABLEKS                       R16 R15 K14 ["Size"]
      179 GETTABLEKS                       R16 R0 K0 ["props"]
      181 GETTABLEKS                       R16 R16 K35 ["BorderColor3"]
      183 SETTABLEKS                       R16 R15 K15 ["BackgroundColor3"]
      185 CALL                             R13 2 1
      186 SETTABLEKS                       R13 R12 K31 ["Bottom"]
      188 CALL                             R9 3 -1
      189 SETLIST                          R8 R9 -1 [1]
      191 CALL                             R5 3 -1
      192 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETIMPORT                        R2 K8 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Parent"]
       17 GETTABLEKS                       R3 R3 K9 ["Roact"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K8 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Utility"]
       24 GETTABLEKS                       R4 R4 K11 ["Colors"]
       26 CALL                             R3 1 1
       27 GETTABLEKS                       R4 R2 K12 ["PureComponent"]
       29 LOADK                            R6 K13 ["DragSelectionView"]
       30 NAMECALL                         R4 R4 K14 ["extend"]
       32 CALL                             R4 2 1
       33 DUPTABLE                         R5 K19 [{["BackgroundColor3"], ["BackgroundTransparency"] = 1, ["BorderColor3"]}]
       34 GETTABLEKS                       R6 R3 K20 ["BLACK"]
       36 SETTABLEKS                       R6 R5 K15 ["BackgroundColor3"]
       38 GETTABLEKS                       R6 R3 K21 ["GRAY"]
       40 SETTABLEKS                       R6 R5 K18 ["BorderColor3"]
       42 SETTABLEKS                       R5 R4 K22 ["defaultProps"]
       44 DUPCLOSURE                       R5 K23 [PROTO_0]
       45 SETTABLEKS                       R5 R4 K24 ["init"]
       47 DUPCLOSURE                       R5 K25 [PROTO_1]
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R2
       50 SETTABLEKS                       R5 R4 K26 ["render"]
       52 RETURN                           R4 1
