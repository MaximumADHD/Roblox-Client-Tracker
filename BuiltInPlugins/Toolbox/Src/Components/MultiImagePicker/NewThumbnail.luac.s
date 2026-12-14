PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["mouseEnter"]
        4 NEWCLOSURE                       R1 P1
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R1 R0 K1 ["mouseLeave"]
        8 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["PointingHand"]
        6 NAMECALL                         R3 R3 K3 ["__pushCursor"]
        8 CALL                             R3 2 0
        9 RETURN                           R0 0
       10 GETTABLEKS                       R3 R2 K1 ["Mouse"]
       12 NAMECALL                         R3 R3 K4 ["__resetCursor"]
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Theme"]
        4 GETTABLEKS                       R3 R2 K2 ["NewThumbnail"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 LOADK                            R5 K4 ["ImageButton"]
       10 NEWTABLE                         R6 16 0
       12 LOADN                            R7 0
       13 SETTABLEKS                       R7 R6 K5 ["BorderSizePixel"]
       15 GETTABLEKS                       R7 R3 K6 ["Background"]
       17 SETTABLEKS                       R7 R6 K7 ["BackgroundColor3"]
       19 GETIMPORT                        R7 K10 [UDim2.fromScale]
       21 LOADN                            R8 1
       22 LOADN                            R9 1
       23 CALL                             R7 2 1
       24 SETTABLEKS                       R7 R6 K11 ["Size"]
       26 GETTABLEKS                       R7 R3 K12 ["Border"]
       28 SETTABLEKS                       R7 R6 K13 ["ImageColor3"]
       30 GETTABLEKS                       R8 R1 K15 ["LayoutOrder"]
       32 ORK                              R7 R8 K14 [1]
       33 SETTABLEKS                       R7 R6 K15 ["LayoutOrder"]
       35 GETTABLEKS                       R7 R2 K16 ["DottedBorder"]
       37 GETTABLEKS                       R7 R7 K17 ["Image"]
       39 SETTABLEKS                       R7 R6 K17 ["Image"]
       41 GETIMPORT                        R7 K21 [Enum.ResamplerMode.Pixelated]
       43 SETTABLEKS                       R7 R6 K22 ["ResampleMode"]
       45 GETIMPORT                        R7 K25 [Enum.ScaleType.Slice]
       47 SETTABLEKS                       R7 R6 K23 ["ScaleType"]
       49 GETTABLEKS                       R7 R2 K16 ["DottedBorder"]
       51 GETTABLEKS                       R7 R7 K26 ["SliceCenter"]
       53 SETTABLEKS                       R7 R6 K26 ["SliceCenter"]
       55 GETUPVAL                         R7 0
       56 GETTABLEKS                       R7 R7 K27 ["Event"]
       58 GETTABLEKS                       R7 R7 K28 ["MouseEnter"]
       60 GETTABLEKS                       R8 R0 K29 ["mouseEnter"]
       62 SETTABLE                         R8 R6 R7
       63 GETUPVAL                         R7 0
       64 GETTABLEKS                       R7 R7 K27 ["Event"]
       66 GETTABLEKS                       R7 R7 K30 ["MouseLeave"]
       68 GETTABLEKS                       R8 R0 K31 ["mouseLeave"]
       70 SETTABLE                         R8 R6 R7
       71 GETUPVAL                         R7 0
       72 GETTABLEKS                       R7 R7 K27 ["Event"]
       74 GETTABLEKS                       R7 R7 K32 ["Activated"]
       76 GETTABLEKS                       R8 R1 K33 ["OnClick"]
       78 SETTABLE                         R8 R6 R7
       79 DUPTABLE                         R7 K35 [{"Plus"}]
       80 GETUPVAL                         R8 0
       81 GETTABLEKS                       R8 R8 K3 ["createElement"]
       83 LOADK                            R9 K36 ["ImageLabel"]
       84 DUPTABLE                         R10 K46 [{["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["ImageTransparency"] = 0.4, ["Size"], ["ImageRectSize"], ["ImageRectOffset"], ["Position"], ["AnchorPoint"], ["ZIndex"] = 2}]
       85 GETTABLEKS                       R11 R3 K34 ["Plus"]
       87 GETTABLEKS                       R11 R11 K17 ["Image"]
       89 SETTABLEKS                       R11 R10 K17 ["Image"]
       91 GETTABLEKS                       R11 R3 K47 ["PlusColor"]
       93 SETTABLEKS                       R11 R10 K13 ["ImageColor3"]
       95 GETIMPORT                        R11 K49 [UDim2.fromOffset]
       97 LOADN                            R12 24
       98 LOADN                            R13 24
       99 CALL                             R11 2 1
      100 SETTABLEKS                       R11 R10 K11 ["Size"]
      102 GETTABLEKS                       R11 R3 K34 ["Plus"]
      104 GETTABLEKS                       R11 R11 K50 ["RectSize"]
      106 SETTABLEKS                       R11 R10 K40 ["ImageRectSize"]
      108 GETTABLEKS                       R11 R3 K34 ["Plus"]
      110 GETTABLEKS                       R11 R11 K51 ["RectOffset"]
      112 SETTABLEKS                       R11 R10 K41 ["ImageRectOffset"]
      114 GETIMPORT                        R11 K10 [UDim2.fromScale]
      116 LOADK                            R12 K52 [0.5]
      117 LOADK                            R13 K52 [0.5]
      118 CALL                             R11 2 1
      119 SETTABLEKS                       R11 R10 K42 ["Position"]
      121 GETIMPORT                        R11 K55 [Vector2.new]
      123 LOADK                            R12 K52 [0.5]
      124 LOADK                            R13 K52 [0.5]
      125 CALL                             R11 2 1
      126 SETTABLEKS                       R11 R10 K43 ["AnchorPoint"]
      128 CALL                             R8 2 1
      129 SETTABLEKS                       R8 R7 K34 ["Plus"]
      131 CALL                             R4 3 -1
      132 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       21 GETTABLEKS                       R5 R4 K10 ["withContext"]
       23 GETTABLEKS                       R6 R3 K11 ["PureComponent"]
       25 LOADK                            R8 K12 ["NewThumbnail"]
       26 NAMECALL                         R6 R6 K13 ["extend"]
       28 CALL                             R6 2 1
       29 DUPCLOSURE                       R7 K14 [PROTO_2]
       30 SETTABLEKS                       R7 R6 K15 ["init"]
       32 DUPCLOSURE                       R7 K16 [PROTO_3]
       33 SETTABLEKS                       R7 R6 K17 ["mouseHoverChanged"]
       35 DUPCLOSURE                       R7 K18 [PROTO_4]
       36 CAPTURE                          VAL R3
       37 SETTABLEKS                       R7 R6 K19 ["render"]
       39 MOVE                             R7 R5
       40 DUPTABLE                         R8 K21 [{"Mouse"}]
       41 GETTABLEKS                       R9 R4 K20 ["Mouse"]
       43 SETTABLEKS                       R9 R8 K20 ["Mouse"]
       45 CALL                             R7 1 1
       46 MOVE                             R8 R6
       47 CALL                             R7 1 1
       48 MOVE                             R6 R7
       49 RETURN                           R6 1
