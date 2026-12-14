PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["NextGenDraggersEnabledFeature"]
        3 NAMECALL                         R0 R0 K3 ["GetEngineFeature"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 GETUPVAL                         R0 1
        3 RETURN                           R0 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [game]
        2 LOADK                            R4 K3 ["NewCameraControls_ViewSelectorControlTransparency"]
        3 LOADN                            R5 60
        4 NAMECALL                         R2 R2 K4 ["DefineFastInt"]
        6 CALL                             R2 3 1
        7 LOADN                            R3 0
        8 LOADN                            R4 100
        9 FASTCALL                         MATH_CLAMP ; [+2]
       10 GETIMPORT                        R1 K7 [math.clamp]
       12 CALL                             R1 3 1
       13 DIVK                             R0 R1 K0 [100]
       14 RETURN                           R0 1

PROTO_3:
        0 MULK                             R2 R0 K0 [0.9166666666666666]
        1 FASTCALL1                        MATH_ROUND R2 ; [+2]
        2 GETIMPORT                        R1 K3 [math.round]
        4 CALL                             R1 1 1
        5 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Theme"]
        3 GETIMPORT                        R2 K4 [Enum.StudioStyleGuideColor.MainBackground]
        5 NAMECALL                         R0 R0 K5 ["GetColor"]
        7 CALL                             R0 2 1
        8 NAMECALL                         R1 R0 K6 ["ToHSV"]
       10 CALL                             R1 1 3
       11 LOADK                            R5 K7 [0.5]
       12 JUMPIFNOTLT                      R3 R5 ; [+5]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K8 ["Dark"]
       17 JUMP                             ; [+3]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K9 ["Light"]
       21 MOVE                             R5 R4
       22 LOADNIL                          R6
       23 LOADNIL                          R7
       24 FORGPREP                         R5
       25 GETUPVAL                         R10 2
       26 SETTABLE                         R9 R10 R8
       27 FORGLOOP                         R5 2 ; [-3]
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R8 R4 K10 ["Shift"]
       32 GETUPVAL                         R10 3
       33 GETTABLEKS                       R10 R10 K12 ["ControlTransparency"]
       35 SUBRK                            R9 K11 [1] R10
       36 NAMECALL                         R6 R0 K13 ["Lerp"]
       38 CALL                             R6 3 1
       39 SETTABLEKS                       R6 R5 K14 ["Control"]
       41 GETUPVAL                         R5 2
       42 GETTABLEKS                       R8 R4 K10 ["Shift"]
       44 GETUPVAL                         R10 3
       45 GETTABLEKS                       R10 R10 K15 ["HoveredControlTransparency"]
       47 SUBRK                            R9 K11 [1] R10
       48 NAMECALL                         R6 R0 K13 ["Lerp"]
       50 CALL                             R6 3 1
       51 SETTABLEKS                       R6 R5 K16 ["HoveredControl"]
       53 GETUPVAL                         R5 2
       54 GETTABLEKS                       R8 R4 K10 ["Shift"]
       56 GETUPVAL                         R10 3
       57 GETTABLEKS                       R10 R10 K17 ["SelectedControlTransparency"]
       59 SUBRK                            R9 K11 [1] R10
       60 NAMECALL                         R6 R0 K13 ["Lerp"]
       62 CALL                             R6 3 1
       63 SETTABLEKS                       R6 R5 K18 ["SelectedControl"]
       65 GETUPVAL                         R5 2
       66 GETTABLEKS                       R6 R4 K19 ["ContentDefault"]
       68 SETTABLEKS                       R6 R5 K20 ["ControlContentDefault"]
       70 GETUPVAL                         R5 2
       71 GETTABLEKS                       R6 R4 K21 ["ContentEmphasis"]
       73 SETTABLEKS                       R6 R5 K22 ["ControlContentEmphasis"]
       75 GETUPVAL                         R5 4
       76 LOADN                            R6 1
       77 JUMPIFNOTLT                      R5 R6 ; [+35]
       79 GETUPVAL                         R5 2
       80 GETUPVAL                         R6 5
       81 GETTABLEKS                       R6 R6 K23 ["Surface"]
       83 SETTABLEKS                       R6 R5 K14 ["Control"]
       85 GETUPVAL                         R5 2
       86 GETUPVAL                         R6 5
       87 GETTABLEKS                       R6 R6 K24 ["Hovered"]
       89 SETTABLEKS                       R6 R5 K16 ["HoveredControl"]
       91 GETUPVAL                         R5 2
       92 GETUPVAL                         R6 5
       93 GETTABLEKS                       R6 R6 K24 ["Hovered"]
       95 SETTABLEKS                       R6 R5 K18 ["SelectedControl"]
       97 GETUPVAL                         R5 2
       98 GETUPVAL                         R6 4
       99 SETTABLEKS                       R6 R5 K25 ["ControlSurfaceTransparency"]
      101 GETUPVAL                         R5 2
      102 GETUPVAL                         R6 5
      103 GETTABLEKS                       R6 R6 K19 ["ContentDefault"]
      105 SETTABLEKS                       R6 R5 K20 ["ControlContentDefault"]
      107 GETUPVAL                         R5 2
      108 GETUPVAL                         R6 5
      109 GETTABLEKS                       R6 R6 K21 ["ContentEmphasis"]
      111 SETTABLEKS                       R6 R5 K22 ["ControlContentEmphasis"]
      113 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 FASTCALL2                        TABLE_INSERT R2 R0 ; [+4]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R1 K2 [table.insert]
        6 CALL                             R1 2 0
        7 MOVE                             R1 R0
        8 CALL                             R1 0 0
        9 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 MOVE                             R5 R4
        7 CALL                             R5 0 0
        8 FORGLOOP                         R0 2 ; [-3]
       10 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["FormatByKey"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 NEWCLOSURE                       R7 P0
        5 CAPTURE                          VAL R5
        6 CAPTURE                          VAL R0
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R6 K1 [pcall]
       10 CALL                             R6 1 2
       11 JUMPIFNOT                        R6 ; [+3]
       12 JUMPIFEQKS                       R7 K2 [""] ; [+2]
       14 RETURN                           R7 1
       15 FORGLOOP                         R1 2 ; [-12]
       17 RETURN                           R0 1

PROTO_9:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["UICorner"]
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R1 R2 K4 ["CornerRadius"]
        6 SETTABLEKS                       R0 R2 K5 ["Parent"]
        8 RETURN                           R0 0

PROTO_10:
        0 GETIMPORT                        R5 K2 [Instance.new]
        2 LOADK                            R6 K3 ["UIPadding"]
        3 CALL                             R5 1 1
        4 GETIMPORT                        R6 K5 [UDim.new]
        6 LOADN                            R7 0
        7 MOVE                             R8 R1
        8 CALL                             R6 2 1
        9 SETTABLEKS                       R6 R5 K6 ["PaddingTop"]
       11 GETIMPORT                        R6 K5 [UDim.new]
       13 LOADN                            R7 0
       14 MOVE                             R8 R2
       15 CALL                             R6 2 1
       16 SETTABLEKS                       R6 R5 K7 ["PaddingBottom"]
       18 GETIMPORT                        R6 K5 [UDim.new]
       20 LOADN                            R7 0
       21 MOVE                             R8 R3
       22 CALL                             R6 2 1
       23 SETTABLEKS                       R6 R5 K8 ["PaddingLeft"]
       25 GETIMPORT                        R6 K5 [UDim.new]
       27 LOADN                            R7 0
       28 MOVE                             R8 R4
       29 CALL                             R6 2 1
       30 SETTABLEKS                       R6 R5 K9 ["PaddingRight"]
       32 SETTABLEKS                       R0 R5 K10 ["Parent"]
       34 RETURN                           R0 0

PROTO_11:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["UIListLayout"]
        3 CALL                             R2 1 1
        4 GETIMPORT                        R3 K7 [Enum.FillDirection.Horizontal]
        6 SETTABLEKS                       R3 R2 K5 ["FillDirection"]
        8 GETIMPORT                        R3 K10 [Enum.SortOrder.LayoutOrder]
       10 SETTABLEKS                       R3 R2 K8 ["SortOrder"]
       12 GETIMPORT                        R3 K13 [Enum.VerticalAlignment.Center]
       14 SETTABLEKS                       R3 R2 K11 ["VerticalAlignment"]
       16 GETIMPORT                        R3 K15 [UDim.new]
       18 LOADN                            R4 0
       19 MOVE                             R5 R1
       20 CALL                             R3 2 1
       21 SETTABLEKS                       R3 R2 K16 ["Padding"]
       23 SETTABLEKS                       R0 R2 K17 ["Parent"]
       25 RETURN                           R0 0

PROTO_12:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["TextLabel"]
        3 CALL                             R3 1 1
        4 LOADK                            R4 K4 ["Icon"]
        5 SETTABLEKS                       R4 R3 K5 ["Name"]
        7 LOADN                            R4 1
        8 SETTABLEKS                       R4 R3 K6 ["BackgroundTransparency"]
       10 GETIMPORT                        R4 K9 [UDim2.fromOffset]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K10 ["IconSize"]
       15 GETUPVAL                         R6 0
       16 GETTABLEKS                       R6 R6 K10 ["IconSize"]
       18 CALL                             R4 2 1
       19 SETTABLEKS                       R4 R3 K11 ["Size"]
       21 GETUPVAL                         R4 1
       22 SETTABLEKS                       R4 R3 K12 ["FontFace"]
       24 GETUPVAL                         R4 0
       25 GETTABLEKS                       R4 R4 K10 ["IconSize"]
       27 SETTABLEKS                       R4 R3 K13 ["TextSize"]
       29 GETUPVAL                         R4 2
       30 GETTABLEKS                       R4 R4 K14 ["ContentEmphasis"]
       32 SETTABLEKS                       R4 R3 K15 ["TextColor3"]
       34 SETTABLEKS                       R1 R3 K16 ["Text"]
       36 SETTABLEKS                       R2 R3 K17 ["ZIndex"]
       38 SETTABLEKS                       R0 R3 K18 ["Parent"]
       40 RETURN                           R3 1

PROTO_13:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["TextLabel"]
        3 CALL                             R3 1 1
        4 LOADK                            R4 K4 ["Label"]
        5 SETTABLEKS                       R4 R3 K5 ["Name"]
        7 LOADN                            R4 1
        8 SETTABLEKS                       R4 R3 K6 ["BackgroundTransparency"]
       10 GETIMPORT                        R4 K10 [Enum.AutomaticSize.X]
       12 SETTABLEKS                       R4 R3 K8 ["AutomaticSize"]
       14 GETIMPORT                        R4 K13 [UDim2.fromScale]
       16 LOADN                            R5 0
       17 LOADN                            R6 1
       18 CALL                             R4 2 1
       19 SETTABLEKS                       R4 R3 K14 ["Size"]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K15 ["TitleFont"]
       24 SETTABLEKS                       R4 R3 K16 ["FontFace"]
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K17 ["TextSize"]
       29 SETTABLEKS                       R4 R3 K17 ["TextSize"]
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K18 ["ContentEmphasis"]
       34 SETTABLEKS                       R4 R3 K19 ["TextColor3"]
       36 SETTABLEKS                       R1 R3 K20 ["Text"]
       38 SETTABLEKS                       R2 R3 K21 ["ZIndex"]
       40 SETTABLEKS                       R0 R3 K22 ["Parent"]
       42 RETURN                           R3 1

PROTO_14:
        0 GETIMPORT                        R2 K2 [Instance.new]
        2 LOADK                            R3 K3 ["TextButton"]
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R0 R2 K4 ["Name"]
        6 LOADK                            R3 K5 [""]
        7 SETTABLEKS                       R3 R2 K6 ["Text"]
        9 LOADB                            R3 0
       10 SETTABLEKS                       R3 R2 K7 ["AutoButtonColor"]
       12 LOADN                            R3 0
       13 SETTABLEKS                       R3 R2 K8 ["BorderSizePixel"]
       15 LOADN                            R3 1
       16 SETTABLEKS                       R3 R2 K9 ["BackgroundTransparency"]
       18 SETTABLEKS                       R1 R2 K10 ["ZIndex"]
       20 RETURN                           R2 1

PROTO_15:
        0 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+12]
       10 GETUPVAL                         R0 1
       11 NAMECALL                         R0 R0 K1 ["Destroy"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 2
       15 NAMECALL                         R0 R0 K1 ["Destroy"]
       17 CALL                             R0 1 0
       18 LOADNIL                          R0
       19 SETUPVAL                         R0 1
       20 LOADNIL                          R0
       21 SETUPVAL                         R0 2
       22 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsolutePosition"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["AbsoluteSize"]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K0 ["AbsolutePosition"]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["AbsoluteSize"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K1 ["AbsoluteSize"]
       15 GETUPVAL                         R5 3
       16 GETTABLEKS                       R5 R5 K1 ["AbsoluteSize"]
       18 GETUPVAL                         R7 4
       19 GETTABLEKS                       R7 R7 K2 ["Size_200"]
       21 GETUPVAL                         R8 4
       22 GETTABLEKS                       R8 R8 K3 ["TooltipArrowSize"]
       24 ADD                              R6 R7 R8
       25 GETUPVAL                         R7 4
       26 GETTABLEKS                       R7 R7 K2 ["Size_200"]
       28 GETUPVAL                         R8 4
       29 GETTABLEKS                       R8 R8 K2 ["Size_200"]
       31 GETUPVAL                         R9 5
       32 JUMPIFNOTEQKS                    R9 K4 ["Beside"] ; [+85]
       34 GETTABLEKS                       R11 R2 K5 ["X"]
       36 GETTABLEKS                       R12 R3 K5 ["X"]
       38 ADD                              R10 R11 R12
       39 ADD                              R9 R10 R8
       40 GETTABLEKS                       R12 R2 K5 ["X"]
       42 SUB                              R11 R12 R8
       43 GETTABLEKS                       R12 R4 K5 ["X"]
       45 SUB                              R10 R11 R12
       46 GETTABLEKS                       R13 R5 K5 ["X"]
       48 SUB                              R12 R13 R7
       49 SUB                              R11 R12 R9
       50 SUB                              R12 R10 R7
       51 LOADB                            R13 1
       52 GETTABLEKS                       R14 R4 K5 ["X"]
       54 JUMPIFLE                         R14 R11 ; [+12]
       56 LOADB                            R13 0
       57 LOADN                            R14 0
       58 JUMPIFNOTLT                      R12 R14 ; [+8]
       60 GETTABLEKS                       R15 R4 K5 ["X"]
       62 SUB                              R14 R11 R15
       63 JUMPIFLE                         R12 R14 ; [+2]
       65 LOADB                            R13 0 +1
       66 LOADB                            R13 1
       67 GETTABLEKS                       R15 R0 K6 ["Y"]
       69 GETTABLEKS                       R17 R1 K6 ["Y"]
       71 DIVK                             R16 R17 K7 [2]
       72 ADD                              R14 R15 R16
       73 JUMPIFNOT                        R13 ; [+2]
       74 MOVE                             R15 R9
       75 JUMP                             ; [+1]
       76 MOVE                             R15 R10
       77 SUB                              R17 R14 R6
       78 GETTABLEKS                       R22 R5 K6 ["Y"]
       80 GETTABLEKS                       R23 R4 K6 ["Y"]
       82 SUB                              R21 R22 R23
       83 SUB                              R20 R21 R7
       84 FASTCALL2                        MATH_MAX R20 R7 ; [+4]
       86 MOVE                             R21 R7
       87 GETIMPORT                        R19 K10 [math.max]
       89 CALL                             R19 2 1
       90 FASTCALL3                        MATH_CLAMP R17 R7 R19
       92 MOVE                             R18 R7
       93 GETIMPORT                        R16 K12 [math.clamp]
       95 CALL                             R16 3 1
       96 GETUPVAL                         R17 2
       97 GETIMPORT                        R18 K15 [UDim2.fromOffset]
       99 MOVE                             R19 R15
      100 MOVE                             R20 R16
      101 CALL                             R18 2 1
      102 SETTABLEKS                       R18 R17 K16 ["Position"]
      104 GETUPVAL                         R17 6
      105 GETIMPORT                        R18 K15 [UDim2.fromOffset]
      107 JUMPIFNOT                        R13 ; [+2]
      108 MOVE                             R19 R15
      109 JUMP                             ; [+3]
      110 GETTABLEKS                       R20 R4 K5 ["X"]
      112 ADD                              R19 R15 R20
      113 MOVE                             R20 R14
      114 CALL                             R18 2 1
      115 SETTABLEKS                       R18 R17 K16 ["Position"]
      117 RETURN                           R0 0
      118 GETTABLEKS                       R10 R0 K5 ["X"]
      120 GETTABLEKS                       R12 R1 K5 ["X"]
      122 DIVK                             R11 R12 K7 [2]
      123 ADD                              R9 R10 R11
      124 SUB                              R11 R9 R6
      125 GETTABLEKS                       R16 R5 K5 ["X"]
      127 GETTABLEKS                       R17 R4 K5 ["X"]
      129 SUB                              R15 R16 R17
      130 SUB                              R14 R15 R7
      131 FASTCALL2                        MATH_MAX R14 R7 ; [+4]
      133 MOVE                             R15 R7
      134 GETIMPORT                        R13 K10 [math.max]
      136 CALL                             R13 2 1
      137 FASTCALL3                        MATH_CLAMP R11 R7 R13
      139 MOVE                             R12 R7
      140 GETIMPORT                        R10 K12 [math.clamp]
      142 CALL                             R10 3 1
      143 GETUPVAL                         R12 5
      144 JUMPIFNOTEQKS                    R12 K17 ["Top"] ; [+8]
      146 GETTABLEKS                       R13 R2 K6 ["Y"]
      148 SUB                              R12 R13 R8
      149 GETTABLEKS                       R13 R4 K6 ["Y"]
      151 SUB                              R11 R12 R13
      152 JUMP                             ; [+6]
      153 GETTABLEKS                       R13 R2 K6 ["Y"]
      155 GETTABLEKS                       R14 R3 K6 ["Y"]
      157 ADD                              R12 R13 R14
      158 ADD                              R11 R12 R8
      159 GETUPVAL                         R12 2
      160 GETIMPORT                        R13 K15 [UDim2.fromOffset]
      162 MOVE                             R14 R10
      163 MOVE                             R15 R11
      164 CALL                             R13 2 1
      165 SETTABLEKS                       R13 R12 K16 ["Position"]
      167 GETUPVAL                         R12 6
      168 GETIMPORT                        R13 K15 [UDim2.fromOffset]
      170 MOVE                             R14 R9
      171 GETUPVAL                         R16 5
      172 JUMPIFNOTEQKS                    R16 K17 ["Top"] ; [+5]
      174 GETTABLEKS                       R16 R4 K6 ["Y"]
      176 ADD                              R15 R11 R16
      177 JUMP                             ; [+1]
      178 MOVE                             R15 R11
      179 CALL                             R13 2 1
      180 SETTABLEKS                       R13 R12 K16 ["Position"]
      182 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 CALL                             R0 0 0
        7 GETUPVAL                         R0 3
        8 SETUPVAL                         R0 2
        9 GETUPVAL                         R2 4
       10 FASTCALL1                        TYPEOF R2 ; [+2]
       11 GETIMPORT                        R1 K1 [typeof]
       13 CALL                             R1 1 1
       14 JUMPIFNOTEQKS                    R1 K2 ["function"] ; [+4]
       16 GETUPVAL                         R0 4
       17 CALL                             R0 0 1
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R0 4
       20 GETIMPORT                        R1 K5 [Instance.new]
       22 LOADK                            R2 K6 ["Frame"]
       23 CALL                             R1 1 1
       24 SETUPVAL                         R1 5
       25 GETUPVAL                         R1 5
       26 LOADK                            R2 K7 ["Tooltip"]
       27 SETTABLEKS                       R2 R1 K8 ["Name"]
       29 GETUPVAL                         R1 5
       30 GETUPVAL                         R2 6
       31 GETTABLEKS                       R2 R2 K9 ["InverseSurface"]
       33 SETTABLEKS                       R2 R1 K10 ["BackgroundColor3"]
       35 GETUPVAL                         R1 5
       36 LOADN                            R2 0
       37 SETTABLEKS                       R2 R1 K11 ["BorderSizePixel"]
       39 GETUPVAL                         R1 5
       40 GETIMPORT                        R2 K15 [Enum.AutomaticSize.XY]
       42 SETTABLEKS                       R2 R1 K13 ["AutomaticSize"]
       44 GETUPVAL                         R1 5
       45 LOADN                            R2 101
       46 SETTABLEKS                       R2 R1 K16 ["ZIndex"]
       48 GETUPVAL                         R1 5
       49 GETUPVAL                         R2 7
       50 GETTABLEKS                       R2 R2 K17 ["RadiusSmall"]
       52 GETIMPORT                        R3 K5 [Instance.new]
       54 LOADK                            R4 K18 ["UICorner"]
       55 CALL                             R3 1 1
       56 SETTABLEKS                       R2 R3 K19 ["CornerRadius"]
       58 SETTABLEKS                       R1 R3 K20 ["Parent"]
       60 GETUPVAL                         R1 8
       61 GETUPVAL                         R2 5
       62 GETUPVAL                         R3 7
       63 GETTABLEKS                       R3 R3 K21 ["Size_150"]
       65 GETUPVAL                         R4 7
       66 GETTABLEKS                       R4 R4 K22 ["Size_200"]
       68 GETUPVAL                         R5 7
       69 GETTABLEKS                       R5 R5 K22 ["Size_200"]
       71 GETUPVAL                         R6 7
       72 GETTABLEKS                       R6 R6 K22 ["Size_200"]
       74 CALL                             R1 5 0
       75 GETIMPORT                        R1 K5 [Instance.new]
       77 LOADK                            R2 K23 ["UIListLayout"]
       78 CALL                             R1 1 1
       79 GETIMPORT                        R2 K26 [Enum.SortOrder.LayoutOrder]
       81 SETTABLEKS                       R2 R1 K24 ["SortOrder"]
       83 GETIMPORT                        R2 K28 [UDim.new]
       85 LOADN                            R3 0
       86 GETUPVAL                         R4 7
       87 GETTABLEKS                       R4 R4 K29 ["Size_100"]
       89 CALL                             R2 2 1
       90 SETTABLEKS                       R2 R1 K30 ["Padding"]
       92 GETUPVAL                         R2 5
       93 SETTABLEKS                       R2 R1 K20 ["Parent"]
       95 GETUPVAL                         R2 9
       96 GETUPVAL                         R3 5
       97 GETUPVAL                         R4 10
       98 GETTABLEKS                       R5 R0 K31 ["title"]
      100 CALL                             R4 1 1
      101 LOADN                            R5 102
      102 CALL                             R2 3 1
      103 GETIMPORT                        R3 K15 [Enum.AutomaticSize.XY]
      105 SETTABLEKS                       R3 R2 K13 ["AutomaticSize"]
      107 GETIMPORT                        R3 K33 [UDim2.new]
      109 CALL                             R3 0 1
      110 SETTABLEKS                       R3 R2 K34 ["Size"]
      112 GETUPVAL                         R3 6
      113 GETTABLEKS                       R3 R3 K35 ["InverseContentEmphasis"]
      115 SETTABLEKS                       R3 R2 K36 ["TextColor3"]
      117 GETUPVAL                         R3 7
      118 GETTABLEKS                       R3 R3 K37 ["LineHeight"]
      120 SETTABLEKS                       R3 R2 K37 ["LineHeight"]
      122 LOADN                            R3 1
      123 SETTABLEKS                       R3 R2 K25 ["LayoutOrder"]
      125 GETUPVAL                         R3 9
      126 GETUPVAL                         R4 5
      127 GETUPVAL                         R5 10
      128 GETTABLEKS                       R6 R0 K38 ["body"]
      130 CALL                             R5 1 1
      131 LOADN                            R6 102
      132 CALL                             R3 3 1
      133 GETIMPORT                        R4 K15 [Enum.AutomaticSize.XY]
      135 SETTABLEKS                       R4 R3 K13 ["AutomaticSize"]
      137 GETIMPORT                        R4 K33 [UDim2.new]
      139 CALL                             R4 0 1
      140 SETTABLEKS                       R4 R3 K34 ["Size"]
      142 GETUPVAL                         R4 7
      143 GETTABLEKS                       R4 R4 K39 ["BodyFont"]
      145 SETTABLEKS                       R4 R3 K40 ["FontFace"]
      147 GETUPVAL                         R4 6
      148 GETTABLEKS                       R4 R4 K41 ["InverseContentDefault"]
      150 SETTABLEKS                       R4 R3 K36 ["TextColor3"]
      152 LOADB                            R4 1
      153 SETTABLEKS                       R4 R3 K42 ["TextWrapped"]
      155 GETIMPORT                        R4 K45 [Enum.TextXAlignment.Left]
      157 SETTABLEKS                       R4 R3 K43 ["TextXAlignment"]
      159 GETUPVAL                         R4 7
      160 GETTABLEKS                       R4 R4 K37 ["LineHeight"]
      162 SETTABLEKS                       R4 R3 K37 ["LineHeight"]
      164 LOADN                            R4 2
      165 SETTABLEKS                       R4 R3 K25 ["LayoutOrder"]
      167 GETIMPORT                        R4 K5 [Instance.new]
      169 LOADK                            R5 K46 ["UISizeConstraint"]
      170 CALL                             R4 1 1
      171 GETIMPORT                        R5 K48 [Vector2.new]
      173 GETUPVAL                         R7 7
      174 GETTABLEKS                       R7 R7 K49 ["TooltipMaxWidth"]
      176 LOADN                            R9 2
      177 GETUPVAL                         R10 7
      178 GETTABLEKS                       R10 R10 K22 ["Size_200"]
      180 MUL                              R8 R9 R10
      181 SUB                              R6 R7 R8
      182 LOADK                            R7 K50 [Infinity]
      183 CALL                             R5 2 1
      184 SETTABLEKS                       R5 R4 K51 ["MaxSize"]
      186 SETTABLEKS                       R3 R4 K20 ["Parent"]
      188 GETIMPORT                        R5 K5 [Instance.new]
      190 LOADK                            R6 K6 ["Frame"]
      191 CALL                             R5 1 1
      192 SETUPVAL                         R5 11
      193 GETUPVAL                         R5 11
      194 LOADK                            R6 K52 ["TooltipArrow"]
      195 SETTABLEKS                       R6 R5 K8 ["Name"]
      197 GETUPVAL                         R5 11
      198 GETUPVAL                         R6 6
      199 GETTABLEKS                       R6 R6 K9 ["InverseSurface"]
      201 SETTABLEKS                       R6 R5 K10 ["BackgroundColor3"]
      203 GETUPVAL                         R5 11
      204 LOADN                            R6 0
      205 SETTABLEKS                       R6 R5 K11 ["BorderSizePixel"]
      207 GETUPVAL                         R5 11
      208 GETIMPORT                        R6 K48 [Vector2.new]
      210 LOADK                            R7 K53 [0.5]
      211 LOADK                            R8 K53 [0.5]
      212 CALL                             R6 2 1
      213 SETTABLEKS                       R6 R5 K54 ["AnchorPoint"]
      215 GETUPVAL                         R5 11
      216 GETIMPORT                        R6 K56 [UDim2.fromOffset]
      218 GETUPVAL                         R7 7
      219 GETTABLEKS                       R7 R7 K57 ["TooltipArrowSize"]
      221 GETUPVAL                         R8 7
      222 GETTABLEKS                       R8 R8 K57 ["TooltipArrowSize"]
      224 CALL                             R6 2 1
      225 SETTABLEKS                       R6 R5 K34 ["Size"]
      227 GETUPVAL                         R5 11
      228 LOADN                            R6 45
      229 SETTABLEKS                       R6 R5 K58 ["Rotation"]
      231 GETUPVAL                         R5 11
      232 LOADN                            R6 100
      233 SETTABLEKS                       R6 R5 K16 ["ZIndex"]
      235 GETUPVAL                         R5 5
      236 GETUPVAL                         R6 12
      237 SETTABLEKS                       R6 R5 K20 ["Parent"]
      239 GETUPVAL                         R5 11
      240 GETUPVAL                         R6 12
      241 SETTABLEKS                       R6 R5 K20 ["Parent"]
      243 GETUPVAL                         R5 5
      244 LOADK                            R7 K59 ["AbsoluteSize"]
      245 NAMECALL                         R5 R5 K60 ["GetPropertyChangedSignal"]
      247 CALL                             R5 2 1
      248 GETUPVAL                         R7 14
      249 NAMECALL                         R5 R5 K61 ["Connect"]
      251 CALL                             R5 2 1
      252 SETUPVAL                         R5 13
      253 GETUPVAL                         R5 14
      254 CALL                             R5 0 0
      255 RETURN                           R0 0

PROTO_19:
        0 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 JUMPIFNOTEQ                      R0 R1 ; [+5]
        4 GETUPVAL                         R0 0
        5 CALL                             R0 0 0
        6 DUPCLOSURE                       R0 K0 [PROTO_19]
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_21:
        0 JUMPIFNOT                        R3 ; [+3]
        1 GETTABLEKS                       R4 R3 K0 ["edgeOf"]
        3 JUMPIF                           R4 ; [+1]
        4 MOVE                             R4 R0
        5 JUMPIFNOT                        R3 ; [+3]
        6 GETTABLEKS                       R5 R3 K1 ["inMenu"]
        8 JUMPIF                           R5 ; [+1]
        9 LOADB                            R5 0
       10 LOADNIL                          R6
       11 LOADNIL                          R7
       12 LOADNIL                          R8
       13 NEWCLOSURE                       R9 P0
       14 CAPTURE                          REF R8
       15 CAPTURE                          REF R6
       16 CAPTURE                          REF R7
       17 NEWCLOSURE                       R10 P1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          VAL R4
       20 CAPTURE                          REF R6
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          VAL R2
       24 CAPTURE                          REF R7
       25 NEWCLOSURE                       R11 P2
       26 CAPTURE                          UPVAL U2
       27 CAPTURE                          VAL R5
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          VAL R9
       30 CAPTURE                          VAL R1
       31 CAPTURE                          REF R6
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          UPVAL U7
       37 CAPTURE                          REF R7
       38 CAPTURE                          UPVAL U0
       39 CAPTURE                          REF R8
       40 CAPTURE                          VAL R10
       41 GETTABLEKS                       R12 R0 K2 ["MouseEnter"]
       43 MOVE                             R14 R11
       44 NAMECALL                         R12 R12 K3 ["Connect"]
       46 CALL                             R12 2 0
       47 GETTABLEKS                       R12 R0 K4 ["MouseLeave"]
       49 NEWCLOSURE                       R14 P3
       50 CAPTURE                          UPVAL U3
       51 CAPTURE                          VAL R9
       52 NAMECALL                         R12 R12 K3 ["Connect"]
       54 CALL                             R12 2 0
       55 CLOSEUPVALS                      R6
       56 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Normal"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["Name"]
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R4 3
        8 NAMECALL                         R2 R2 K2 ["FormatByKey"]
       10 CALL                             R2 2 1
       11 SETTABLE                         R2 R0 R1
       12 GETUPVAL                         R0 0
       13 GETTABLEKS                       R0 R0 K3 ["Hover"]
       15 GETUPVAL                         R1 1
       16 GETTABLEKS                       R1 R1 K1 ["Name"]
       18 GETUPVAL                         R2 2
       19 GETUPVAL                         R4 4
       20 NAMECALL                         R2 R2 K2 ["FormatByKey"]
       22 CALL                             R2 2 1
       23 SETTABLE                         R2 R0 R1
       24 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 1
        1 LOADK                            R2 K0 ["ViewSelectorScreenGui"]
        2 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        4 CALL                             R0 2 1
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 0
        7 JUMPIFNOT                        R0 ; [+9]
        8 GETUPVAL                         R0 0
        9 NAMECALL                         R0 R0 K2 ["Destroy"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 2
       13 LOADK                            R2 K3 ["ViewSelectorAfterCamera"]
       14 NAMECALL                         R0 R0 K4 ["UnbindFromRenderStep"]
       16 CALL                             R0 2 0
       17 GETUPVAL                         R0 3
       18 JUMPIFNOT                        R0 ; [+13]
       19 GETIMPORT                        R0 K6 [script]
       21 GETTABLEKS                       R0 R0 K7 ["Parent"]
       23 GETTABLEKS                       R0 R0 K8 ["Assets"]
       25 GETTABLEKS                       R0 R0 K0 ["ViewSelectorScreenGui"]
       27 NAMECALL                         R0 R0 K9 ["Clone"]
       29 CALL                             R0 1 1
       30 SETUPVAL                         R0 0
       31 JUMP                             ; [+6]
       32 GETUPVAL                         R0 4
       33 LOADK                            R2 K10 ["rbxasset://models/ViewSelector/ViewSelector.rbxm"]
       34 NAMECALL                         R0 R0 K11 ["LoadLocalAsset"]
       36 CALL                             R0 2 1
       37 SETUPVAL                         R0 0
       38 GETUPVAL                         R0 0
       39 GETUPVAL                         R1 1
       40 SETTABLEKS                       R1 R0 K7 ["Parent"]
       42 GETUPVAL                         R0 0
       43 LOADB                            R1 0
       44 SETTABLEKS                       R1 R0 K12 ["Enabled"]
       46 GETUPVAL                         R0 0
       47 LOADK                            R2 K13 ["Panel"]
       48 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       50 CALL                             R0 2 1
       51 SETUPVAL                         R0 5
       52 GETUPVAL                         R0 5
       53 LOADK                            R2 K15 ["Viewport"]
       54 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       56 CALL                             R0 2 1
       57 SETUPVAL                         R0 6
       58 GETUPVAL                         R0 6
       59 GETTABLEKS                       R0 R0 K16 ["AbsoluteSize"]
       61 GETTABLEKS                       R0 R0 K17 ["x"]
       63 SETUPVAL                         R0 7
       64 GETUPVAL                         R0 6
       65 LOADK                            R2 K18 ["EventReceiver"]
       66 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       68 CALL                             R0 2 1
       69 SETUPVAL                         R0 8
       70 GETUPVAL                         R0 8
       71 GETIMPORT                        R1 K21 [UDim2.new]
       73 LOADN                            R2 1
       74 LOADN                            R3 0
       75 LOADN                            R4 0
       76 GETUPVAL                         R5 7
       77 CALL                             R1 4 1
       78 SETTABLEKS                       R1 R0 K22 ["Size"]
       80 GETUPVAL                         R0 6
       81 LOADK                            R2 K23 ["Model"]
       82 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       84 CALL                             R0 2 1
       85 SETUPVAL                         R0 9
       86 GETUPVAL                         R0 5
       87 LOADK                            R2 K24 ["X"]
       88 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       90 CALL                             R0 2 1
       91 SETUPVAL                         R0 10
       92 GETUPVAL                         R0 5
       93 LOADK                            R2 K25 ["Y"]
       94 NAMECALL                         R0 R0 K14 ["WaitForChild"]
       96 CALL                             R0 2 1
       97 SETUPVAL                         R0 11
       98 GETUPVAL                         R0 5
       99 LOADK                            R2 K26 ["Z"]
      100 NAMECALL                         R0 R0 K14 ["WaitForChild"]
      102 CALL                             R0 2 1
      103 SETUPVAL                         R0 12
      104 GETUPVAL                         R0 5
      105 LOADK                            R2 K27 ["ArrowButtons"]
      106 NAMECALL                         R0 R0 K14 ["WaitForChild"]
      108 CALL                             R0 2 1
      109 SETUPVAL                         R0 13
      110 GETUPVAL                         R0 13
      111 LOADB                            R1 0
      112 SETTABLEKS                       R1 R0 K28 ["Visible"]
      114 LOADB                            R0 0
      115 SETUPVAL                         R0 14
      116 GETIMPORT                        R0 K30 [game]
      118 LOADK                            R2 K31 ["NextGenDraggersEnabledFeature"]
      119 NAMECALL                         R0 R0 K32 ["GetEngineFeature"]
      121 CALL                             R0 2 1
      122 JUMPIFNOT                        R0 ; [+36]
      123 GETUPVAL                         R0 10
      124 GETUPVAL                         R1 15
      125 SETTABLEKS                       R1 R0 K33 ["TextColor3"]
      127 GETUPVAL                         R0 11
      128 GETUPVAL                         R1 16
      129 SETTABLEKS                       R1 R0 K33 ["TextColor3"]
      131 GETUPVAL                         R0 12
      132 GETUPVAL                         R1 17
      133 SETTABLEKS                       R1 R0 K33 ["TextColor3"]
      135 GETUPVAL                         R0 9
      136 LOADK                            R2 K17 ["x"]
      137 NAMECALL                         R0 R0 K14 ["WaitForChild"]
      139 CALL                             R0 2 1
      140 GETUPVAL                         R1 9
      141 LOADK                            R3 K34 ["y"]
      142 NAMECALL                         R1 R1 K14 ["WaitForChild"]
      144 CALL                             R1 2 1
      145 GETUPVAL                         R2 9
      146 LOADK                            R4 K35 ["z"]
      147 NAMECALL                         R2 R2 K14 ["WaitForChild"]
      149 CALL                             R2 2 1
      150 GETUPVAL                         R3 15
      151 SETTABLEKS                       R3 R0 K36 ["Color"]
      153 GETUPVAL                         R3 16
      154 SETTABLEKS                       R3 R1 K36 ["Color"]
      156 GETUPVAL                         R3 17
      157 SETTABLEKS                       R3 R2 K36 ["Color"]
      159 GETIMPORT                        R0 K38 [Instance.new]
      161 LOADK                            R1 K39 ["Camera"]
      162 CALL                             R0 1 1
      163 SETUPVAL                         R0 18
      164 GETUPVAL                         R0 18
      165 GETUPVAL                         R1 6
      166 SETTABLEKS                       R1 R0 K7 ["Parent"]
      168 GETUPVAL                         R0 18
      169 GETIMPORT                        R1 K41 [CFrame.new]
      171 LOADK                            R2 K42 [{0, 0, 0}]
      172 LOADK                            R3 K43 [{0, 0, -1}]
      173 CALL                             R1 2 1
      174 SETTABLEKS                       R1 R0 K40 ["CFrame"]
      176 GETUPVAL                         R0 18
      177 LOADN                            R1 70
      178 SETTABLEKS                       R1 R0 K44 ["FieldOfView"]
      180 GETUPVAL                         R0 6
      181 GETUPVAL                         R1 18
      182 SETTABLEKS                       R1 R0 K45 ["CurrentCamera"]
      184 GETIMPORT                        R0 K6 [script]
      186 GETTABLEKS                       R0 R0 K7 ["Parent"]
      188 GETTABLEKS                       R0 R0 K46 ["LocalizedStrings"]
      190 GETUPVAL                         R3 20
      191 GETTABLEKS                       R3 R3 K47 ["StudioLocaleId"]
      193 NAMECALL                         R1 R0 K48 ["GetTranslator"]
      195 CALL                             R1 2 1
      196 SETUPVAL                         R1 19
      197 LOADK                            R3 K49 ["en-us"]
      198 NAMECALL                         R1 R0 K48 ["GetTranslator"]
      200 CALL                             R1 2 1
      201 SETUPVAL                         R1 21
      202 GETIMPORT                        R1 K6 [script]
      204 GETTABLEKS                       R1 R1 K7 ["Parent"]
      206 GETTABLEKS                       R1 R1 K50 ["Resources"]
      208 GETTABLEKS                       R1 R1 K51 ["Localization"]
      210 LOADK                            R4 K46 ["LocalizedStrings"]
      211 NAMECALL                         R2 R1 K1 ["FindFirstChild"]
      213 CALL                             R2 2 1
      214 JUMPIFNOT                        R2 ; [+11]
      215 GETUPVAL                         R4 22
      216 GETUPVAL                         R7 20
      217 GETTABLEKS                       R7 R7 K47 ["StudioLocaleId"]
      219 NAMECALL                         R5 R2 K48 ["GetTranslator"]
      221 CALL                             R5 2 -1
      222 FASTCALL                         TABLE_INSERT ; [+2]
      223 GETIMPORT                        R3 K54 [table.insert]
      225 CALL                             R3 -1 0
      226 GETUPVAL                         R4 22
      227 GETTABLEKS                       R5 R1 K55 ["SourceStrings"]
      229 LOADK                            R7 K49 ["en-us"]
      230 NAMECALL                         R5 R5 K48 ["GetTranslator"]
      232 CALL                             R5 2 -1
      233 FASTCALL                         TABLE_INSERT ; [+2]
      234 GETIMPORT                        R3 K54 [table.insert]
      236 CALL                             R3 -1 0
      237 GETUPVAL                         R3 9
      238 NAMECALL                         R3 R3 K56 ["GetChildren"]
      240 CALL                             R3 1 1
      241 LOADN                            R6 1
      242 LENGTH                           R4 R3
      243 LOADN                            R5 1
      244 FORNPREP                         R4
      245 GETTABLE                         R7 R3 R6
      246 GETTABLEKS                       R8 R7 K57 ["ClassName"]
      248 JUMPIFEQKS                       R8 K58 ["Part"] ; [+5]
      250 GETTABLEKS                       R8 R7 K57 ["ClassName"]
      252 JUMPIFNOTEQKS                    R8 K59 ["MeshPart"] ; [+12]
      254 GETUPVAL                         R8 9
      255 GETTABLEKS                       R8 R8 K40 ["CFrame"]
      257 GETTABLEKS                       R10 R7 K40 ["CFrame"]
      259 NAMECALL                         R8 R8 K60 ["ToObjectSpace"]
      261 CALL                             R8 2 1
      262 SETTABLEKS                       R8 R7 K40 ["CFrame"]
      264 JUMP                             ; [+51]
      265 GETTABLEKS                       R8 R7 K57 ["ClassName"]
      267 JUMPIFNOTEQKS                    R8 K61 ["Decal"] ; [+48]
      269 GETTABLEKS                       R8 R7 K62 ["Name"]
      271 GETTABLEKS                       R10 R7 K62 ["Name"]
      273 LOADK                            R11 K63 ["_hover"]
      274 CONCAT                           R9 R10 R11
      275 NEWCLOSURE                       R11 P0
      276 CAPTURE                          UPVAL U23
      277 CAPTURE                          VAL R7
      278 CAPTURE                          UPVAL U19
      279 CAPTURE                          VAL R8
      280 CAPTURE                          VAL R9
      281 FASTPCALL                        pcall 1 ; [+2]
      282 GETIMPORT                        R10 K65 [pcall]
      284 CALL                             R10 1 1
      285 JUMPIF                           R10 ; [+22]
      286 GETUPVAL                         R11 23
      287 GETTABLEKS                       R11 R11 K66 ["Normal"]
      289 GETTABLEKS                       R12 R7 K62 ["Name"]
      291 GETUPVAL                         R13 21
      292 MOVE                             R15 R8
      293 NAMECALL                         R13 R13 K67 ["FormatByKey"]
      295 CALL                             R13 2 1
      296 SETTABLE                         R13 R11 R12
      297 GETUPVAL                         R11 23
      298 GETTABLEKS                       R11 R11 K68 ["Hover"]
      300 GETTABLEKS                       R12 R7 K62 ["Name"]
      302 GETUPVAL                         R13 21
      303 MOVE                             R15 R9
      304 NAMECALL                         R13 R13 K67 ["FormatByKey"]
      306 CALL                             R13 2 1
      307 SETTABLE                         R13 R11 R12
      308 GETUPVAL                         R12 23
      309 GETTABLEKS                       R12 R12 K66 ["Normal"]
      311 GETTABLEKS                       R13 R7 K62 ["Name"]
      313 GETTABLE                         R11 R12 R13
      314 SETTABLEKS                       R11 R7 K69 ["Texture"]
      316 FORNLOOP                         R4
      317 GETUPVAL                         R4 9
      318 GETIMPORT                        R5 K41 [CFrame.new]
      320 CALL                             R5 0 1
      321 SETTABLEKS                       R5 R4 K40 ["CFrame"]
      323 NEWTABLE                         R4 0 3
      325 LOADK                            R5 K70 ["n"]
      326 LOADK                            R6 K71 ["0"]
      327 LOADK                            R7 K72 ["p"]
      328 SETLIST                          R4 R5 3 [1]
      330 LOADN                            R7 -1
      331 LOADN                            R5 1
      332 LOADN                            R6 1
      333 FORNPREP                         R5
      334 LOADN                            R10 -1
      335 LOADN                            R8 1
      336 LOADN                            R9 1
      337 FORNPREP                         R8
      338 LOADN                            R13 -1
      339 LOADN                            R11 1
      340 LOADN                            R12 1
      341 FORNPREP                         R11
      342 ADDK                             R16 R7 K73 [2]
      343 GETTABLE                         R15 R4 R16
      344 ADDK                             R17 R10 K73 [2]
      345 GETTABLE                         R16 R4 R17
      346 ADDK                             R18 R13 K73 [2]
      347 GETTABLE                         R17 R4 R18
      348 CONCAT                           R14 R15 R17
      349 GETUPVAL                         R15 24
      350 GETIMPORT                        R16 K41 [CFrame.new]
      352 FASTCALL                         VECTOR ; [+2]
      353 GETIMPORT                        R17 K75 [Vector3.new]
      355 CALL                             R17 0 1
      356 MINUS                            R19 R7
      357 MINUS                            R20 R10
      358 MINUS                            R21 R13
      359 FASTCALL                         VECTOR ; [+2]
      360 GETIMPORT                        R18 K75 [Vector3.new]
      362 CALL                             R18 3 1
      363 GETTABLEKS                       R18 R18 K76 ["Unit"]
      365 CALL                             R16 2 1
      366 SETTABLE                         R16 R15 R14
      367 FORNLOOP                         R11
      368 FORNLOOP                         R8
      369 FORNLOOP                         R5
      370 GETUPVAL                         R5 24
      371 GETIMPORT                        R6 K78 [CFrame.fromEulerAnglesYXZ]
      373 LOADK                            R7 K79 [-1.5707963267948966]
      374 LOADK                            R8 K80 [3.141592653589793]
      375 LOADN                            R9 0
      376 CALL                             R6 3 1
      377 SETTABLEKS                       R6 R5 K81 ["0p0"]
      379 GETUPVAL                         R5 24
      380 GETIMPORT                        R6 K83 [CFrame.fromEulerAnglesXYZ]
      382 LOADK                            R7 K79 [-1.5707963267948966]
      383 LOADK                            R8 K80 [3.141592653589793]
      384 LOADN                            R9 0
      385 CALL                             R6 3 1
      386 SETTABLEKS                       R6 R5 K84 ["0n0"]
      388 LOADK                            R5 K85 [{0.576, -0.48, -0.48}]
      389 SETUPVAL                         R5 25
      390 LOADK                            R5 K86 [{-0.48, 0.576, -0.48}]
      391 SETUPVAL                         R5 26
      392 LOADK                            R5 K87 [{-0.48, -0.48, 0.576}]
      393 SETUPVAL                         R5 27
      394 GETIMPORT                        R5 K89 [plugin]
      396 GETUPVAL                         R7 29
      397 NAMECALL                         R5 R5 K90 ["GetSetting"]
      399 CALL                             R5 2 1
      400 SETUPVAL                         R5 28
      401 GETUPVAL                         R5 28
      402 JUMPIFNOTEQKNIL                  R5 ; [+3]
      404 LOADB                            R5 1
      405 SETUPVAL                         R5 28
      406 GETUPVAL                         R5 30
      407 GETUPVAL                         R7 28
      408 NAMECALL                         R5 R5 K91 ["SetActive"]
      410 CALL                             R5 2 0
      411 RETURN                           R0 0

PROTO_24:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["Workspace"]
        4 GETTABLEKS                       R0 R0 K3 ["CurrentCamera"]
        6 GETTABLEKS                       R0 R0 K4 ["CameraType"]
        8 GETIMPORT                        R1 K7 [Enum.CameraType.Attach]
       10 JUMPIFEQ                         R0 R1 ; [+5]
       12 GETIMPORT                        R1 K9 [Enum.CameraType.Scriptable]
       14 JUMPIFNOTEQ                      R0 R1 ; [+3]
       16 LOADB                            R1 1
       17 RETURN                           R1 1
       18 LOADB                            R1 0
       19 RETURN                           R1 1

PROTO_25:
        0 FASTCALL1                        MATH_ABS R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K2 [math.abs]
        4 CALL                             R2 1 1
        5 LOADK                            R3 K3 [0.001]
        6 JUMPIFNOTLT                      R3 R2 ; [+31]
        8 ADDK                             R3 R0 K4 [0.48]
        9 DIV                              R2 R3 R1
       10 SUBK                             R4 R0 K4 [0.48]
       11 DIV                              R3 R4 R1
       12 JUMPIFNOTLT                      R3 R2 ; [+4]
       14 MOVE                             R4 R3
       15 MOVE                             R3 R2
       16 MOVE                             R2 R4
       17 GETUPVAL                         R4 0
       18 JUMPIFNOTLT                      R4 R2 ; [+2]
       20 SETUPVAL                         R2 0
       21 GETUPVAL                         R4 1
       22 JUMPIFNOTLT                      R3 R4 ; [+2]
       24 SETUPVAL                         R3 1
       25 GETUPVAL                         R4 0
       26 GETUPVAL                         R5 1
       27 JUMPIFNOTLT                      R5 R4 ; [+3]
       29 LOADN                            R4 0
       30 RETURN                           R4 1
       31 GETUPVAL                         R4 1
       32 LOADN                            R5 0
       33 JUMPIFNOTLT                      R4 R5 ; [+16]
       35 LOADN                            R4 0
       36 RETURN                           R4 1
       37 RETURN                           R0 0
       38 MINUS                            R3 R0
       39 SUBK                             R2 R3 K4 [0.48]
       40 LOADN                            R3 0
       41 JUMPIFLT                         R3 R2 ; [+6]
       43 MINUS                            R3 R0
       44 ADDK                             R2 R3 K4 [0.48]
       45 LOADN                            R3 0
       46 JUMPIFNOTLT                      R2 R3 ; [+3]
       48 LOADN                            R2 0
       49 RETURN                           R2 1
       50 RETURN                           R0 0

PROTO_26:
        0 LOADN                            R2 -100
        1 LOADN                            R3 100
        2 MINUS                            R4 R0
        3 NEWCLOSURE                       R5 P0
        4 CAPTURE                          REF R2
        5 CAPTURE                          REF R3
        6 MOVE                             R6 R5
        7 GETTABLEKS                       R7 R4 K0 ["X"]
        9 GETTABLEKS                       R8 R1 K0 ["X"]
       11 CALL                             R6 2 1
       12 JUMPIFNOTEQKN                    R6 K1 [0] ; [+3]
       14 CLOSEUPVALS                      R2
       15 RETURN                           R0 0
       16 MOVE                             R6 R5
       17 GETTABLEKS                       R7 R4 K2 ["Y"]
       19 GETTABLEKS                       R8 R1 K2 ["Y"]
       21 CALL                             R6 2 1
       22 JUMPIFNOTEQKN                    R6 K1 [0] ; [+3]
       24 CLOSEUPVALS                      R2
       25 RETURN                           R0 0
       26 MOVE                             R6 R5
       27 GETTABLEKS                       R7 R4 K3 ["Z"]
       29 GETTABLEKS                       R8 R1 K3 ["Z"]
       31 CALL                             R6 2 1
       32 JUMPIFNOTEQKN                    R6 K1 [0] ; [+3]
       34 CLOSEUPVALS                      R2
       35 RETURN                           R0 0
       36 LOADN                            R6 0
       37 JUMPIFNOTLT                      R6 R2 ; [+5]
       39 MUL                              R7 R1 R2
       40 ADD                              R6 R0 R7
       41 CLOSEUPVALS                      R2
       42 RETURN                           R6 1
       43 MUL                              R7 R1 R3
       44 ADD                              R6 R0 R7
       45 CLOSEUPVALS                      R2
       46 RETURN                           R6 1

PROTO_27:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        4 JUMPIFNOTEQKS                    R1 K1 ["Decal"] ; [+10]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["Hover"]
        9 GETTABLEKS                       R3 R0 K3 ["Name"]
       11 GETTABLE                         R1 R2 R3
       12 SETTABLEKS                       R1 R0 K4 ["Texture"]
       14 RETURN                           R0 0
       15 LOADK                            R1 K5 [0.3]
       16 SETTABLEKS                       R1 R0 K6 ["Transparency"]
       18 RETURN                           R0 0

PROTO_28:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        4 JUMPIFNOTEQKS                    R1 K1 ["Decal"] ; [+10]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K2 ["Normal"]
        9 GETTABLEKS                       R3 R0 K3 ["Name"]
       11 GETTABLE                         R1 R2 R3
       12 SETTABLEKS                       R1 R0 K4 ["Texture"]
       14 RETURN                           R0 0
       15 LOADN                            R1 1
       16 SETTABLEKS                       R1 R0 K5 ["Transparency"]
       18 RETURN                           R0 0

PROTO_29:
        0 LOADN                            R1 0
        1 JUMPIFNOTLE                      R1 R0 ; [+3]
        3 LOADK                            R1 K0 ["p"]
        4 RETURN                           R1 1
        5 LOADK                            R1 K1 ["n"]
        6 RETURN                           R1 1

PROTO_30:
        0 GETTABLEKS                       R5 R0 K0 ["x"]
        2 FASTCALL1                        MATH_ABS R5 ; [+2]
        3 GETIMPORT                        R4 K3 [math.abs]
        5 CALL                             R4 1 1
        6 MOVE                             R1 R4
        7 GETTABLEKS                       R5 R0 K4 ["y"]
        9 FASTCALL1                        MATH_ABS R5 ; [+2]
       10 GETIMPORT                        R4 K3 [math.abs]
       12 CALL                             R4 1 1
       13 MOVE                             R2 R4
       14 GETTABLEKS                       R4 R0 K5 ["z"]
       16 FASTCALL1                        MATH_ABS R4 ; [+2]
       17 GETIMPORT                        R3 K3 [math.abs]
       19 CALL                             R3 1 1
       20 DUPCLOSURE                       R4 K6 [PROTO_29]
       21 ADD                              R6 R1 R2
       22 ADD                              R5 R6 R3
       23 LOADK                            R6 K7 [1.056]
       24 JUMPIFNOTLT                      R6 R5 ; [+27]
       26 GETTABLEKS                       R7 R0 K0 ["x"]
       28 LOADN                            R8 0
       29 JUMPIFNOTLE                      R8 R7 ; [+3]
       31 LOADK                            R6 K8 ["p"]
       32 JUMP                             ; [+1]
       33 LOADK                            R6 K9 ["n"]
       34 GETTABLEKS                       R8 R0 K4 ["y"]
       36 LOADN                            R9 0
       37 JUMPIFNOTLE                      R9 R8 ; [+3]
       39 LOADK                            R7 K8 ["p"]
       40 JUMP                             ; [+1]
       41 LOADK                            R7 K9 ["n"]
       42 GETTABLEKS                       R9 R0 K5 ["z"]
       44 LOADN                            R10 0
       45 JUMPIFNOTLE                      R10 R9 ; [+3]
       47 LOADK                            R8 K8 ["p"]
       48 JUMP                             ; [+1]
       49 LOADK                            R8 K9 ["n"]
       50 CONCAT                           R5 R6 R8
       51 RETURN                           R5 1
       52 JUMPIFNOTLT                      R2 R1 ; [+14]
       54 JUMPIFNOTLT                      R3 R1 ; [+12]
       56 GETTABLEKS                       R7 R0 K0 ["x"]
       58 LOADN                            R8 0
       59 JUMPIFNOTLE                      R8 R7 ; [+3]
       61 LOADK                            R6 K8 ["p"]
       62 JUMP                             ; [+1]
       63 LOADK                            R6 K9 ["n"]
       64 LOADK                            R7 K10 ["00"]
       65 CONCAT                           R5 R6 R7
       66 RETURN                           R5 1
       67 JUMPIFNOTLT                      R1 R2 ; [+15]
       69 JUMPIFNOTLT                      R3 R2 ; [+13]
       71 LOADK                            R6 K11 ["0"]
       72 GETTABLEKS                       R8 R0 K4 ["y"]
       74 LOADN                            R9 0
       75 JUMPIFNOTLE                      R9 R8 ; [+3]
       77 LOADK                            R7 K8 ["p"]
       78 JUMP                             ; [+1]
       79 LOADK                            R7 K9 ["n"]
       80 LOADK                            R8 K11 ["0"]
       81 CONCAT                           R5 R6 R8
       82 RETURN                           R5 1
       83 LOADK                            R6 K10 ["00"]
       84 GETTABLEKS                       R8 R0 K5 ["z"]
       86 LOADN                            R9 0
       87 JUMPIFNOTLE                      R9 R8 ; [+3]
       89 LOADK                            R7 K8 ["p"]
       90 JUMP                             ; [+1]
       91 LOADK                            R7 K9 ["n"]
       92 CONCAT                           R5 R6 R7
       93 RETURN                           R5 1

PROTO_31:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["GetGuiInset"]
        3 CALL                             R2 1 1
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K1 ["AbsolutePosition"]
        7 GETTABLEKS                       R5 R5 K2 ["X"]
        9 SUB                              R4 R0 R5
       10 GETTABLEKS                       R5 R2 K3 ["x"]
       12 SUB                              R3 R4 R5
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K1 ["AbsolutePosition"]
       16 GETTABLEKS                       R6 R6 K4 ["Y"]
       18 SUB                              R5 R1 R6
       19 GETTABLEKS                       R6 R2 K5 ["y"]
       21 SUB                              R4 R5 R6
       22 RETURN                           R3 2

PROTO_32:
        0 GETIMPORT                        R3 K1 [game]
        2 GETTABLEKS                       R3 R3 K2 ["Workspace"]
        4 GETTABLEKS                       R3 R3 K3 ["CurrentCamera"]
        6 GETTABLEKS                       R3 R3 K4 ["CameraType"]
        8 GETIMPORT                        R4 K7 [Enum.CameraType.Attach]
       10 JUMPIFEQ                         R3 R4 ; [+5]
       12 GETIMPORT                        R4 K9 [Enum.CameraType.Scriptable]
       14 JUMPIFNOTEQ                      R3 R4 ; [+3]
       16 LOADB                            R2 1
       17 JUMP                             ; [+1]
       18 LOADB                            R2 0
       19 JUMPIFNOT                        R2 ; [+1]
       20 RETURN                           R0 0
       21 GETUPVAL                         R4 0
       22 NAMECALL                         R4 R4 K10 ["GetGuiInset"]
       24 CALL                             R4 1 1
       25 GETUPVAL                         R7 1
       26 GETTABLEKS                       R7 R7 K11 ["AbsolutePosition"]
       28 GETTABLEKS                       R7 R7 K12 ["X"]
       30 SUB                              R6 R0 R7
       31 GETTABLEKS                       R7 R4 K13 ["x"]
       33 SUB                              R5 R6 R7
       34 GETUPVAL                         R8 1
       35 GETTABLEKS                       R8 R8 K11 ["AbsolutePosition"]
       37 GETTABLEKS                       R8 R8 K14 ["Y"]
       39 SUB                              R7 R1 R8
       40 GETTABLEKS                       R8 R4 K15 ["y"]
       42 SUB                              R6 R7 R8
       43 MOVE                             R2 R5
       44 MOVE                             R3 R6
       45 GETUPVAL                         R4 2
       46 GETUPVAL                         R7 3
       47 DIV                              R6 R2 R7
       48 GETUPVAL                         R8 3
       49 DIV                              R7 R3 R8
       50 LOADN                            R8 0
       51 NAMECALL                         R4 R4 K16 ["ViewportPointToRay"]
       53 CALL                             R4 4 1
       54 GETUPVAL                         R5 4
       55 GETTABLEKS                       R6 R4 K17 ["Origin"]
       57 GETTABLEKS                       R7 R4 K18 ["Direction"]
       59 CALL                             R5 2 1
       60 JUMPIFNOT                        R5 ; [+47]
       61 GETUPVAL                         R6 5
       62 MOVE                             R7 R5
       63 CALL                             R6 1 1
       64 GETUPVAL                         R8 6
       65 GETTABLE                         R7 R8 R6
       66 GETUPVAL                         R8 7
       67 JUMPIFEQ                         R8 R7 ; [+61]
       69 GETUPVAL                         R8 7
       70 JUMPIF                           R8 ; [+1]
       71 JUMP                             ; [+16]
       72 GETTABLEKS                       R9 R8 K19 ["ClassName"]
       74 JUMPIFNOTEQKS                    R9 K20 ["Decal"] ; [+10]
       76 GETUPVAL                         R10 8
       77 GETTABLEKS                       R10 R10 K21 ["Normal"]
       79 GETTABLEKS                       R11 R8 K22 ["Name"]
       81 GETTABLE                         R9 R10 R11
       82 SETTABLEKS                       R9 R8 K23 ["Texture"]
       84 JUMP                             ; [+3]
       85 LOADN                            R9 1
       86 SETTABLEKS                       R9 R8 K24 ["Transparency"]
       88 JUMPIF                           R7 ; [+1]
       89 JUMP                             ; [+16]
       90 GETTABLEKS                       R8 R7 K19 ["ClassName"]
       92 JUMPIFNOTEQKS                    R8 K20 ["Decal"] ; [+10]
       94 GETUPVAL                         R9 8
       95 GETTABLEKS                       R9 R9 K25 ["Hover"]
       97 GETTABLEKS                       R10 R7 K22 ["Name"]
       99 GETTABLE                         R8 R9 R10
      100 SETTABLEKS                       R8 R7 K23 ["Texture"]
      102 JUMP                             ; [+3]
      103 LOADK                            R8 K26 [0.3]
      104 SETTABLEKS                       R8 R7 K24 ["Transparency"]
      106 SETUPVAL                         R7 7
      107 RETURN                           R0 0
      108 GETUPVAL                         R6 7
      109 JUMPIF                           R6 ; [+1]
      110 JUMP                             ; [+16]
      111 GETTABLEKS                       R7 R6 K19 ["ClassName"]
      113 JUMPIFNOTEQKS                    R7 K20 ["Decal"] ; [+10]
      115 GETUPVAL                         R8 8
      116 GETTABLEKS                       R8 R8 K21 ["Normal"]
      118 GETTABLEKS                       R9 R6 K22 ["Name"]
      120 GETTABLE                         R7 R8 R9
      121 SETTABLEKS                       R7 R6 K23 ["Texture"]
      123 JUMP                             ; [+3]
      124 LOADN                            R7 1
      125 SETTABLEKS                       R7 R6 K24 ["Transparency"]
      127 LOADNIL                          R6
      128 SETUPVAL                         R6 7
      129 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R5 0
        1 MOVE                             R7 R0
        2 NAMECALL                         R5 R5 K1 ["Dot"]
        4 CALL                             R5 2 1
        5 FASTCALL1                        MATH_ABS R5 ; [+2]
        6 GETIMPORT                        R4 K4 [math.abs]
        8 CALL                             R4 1 1
        9 SUBK                             R3 R4 K0 [1]
       10 FASTCALL1                        MATH_ABS R3 ; [+2]
       11 GETIMPORT                        R2 K4 [math.abs]
       13 CALL                             R2 1 1
       14 LOADK                            R3 K5 [0.001]
       15 JUMPIFLT                         R2 R3 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_34:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["LookVector"]
        6 NEWCLOSURE                       R1 P0
        7 CAPTURE                          VAL R0
        8 GETUPVAL                         R2 2
        9 LOADK                            R9 K2 [{1, 0, 0}]
       10 NAMECALL                         R7 R0 K3 ["Dot"]
       12 CALL                             R7 2 1
       13 FASTCALL1                        MATH_ABS R7 ; [+2]
       14 GETIMPORT                        R6 K6 [math.abs]
       16 CALL                             R6 1 1
       17 SUBK                             R5 R6 K1 [1]
       18 FASTCALL1                        MATH_ABS R5 ; [+2]
       19 GETIMPORT                        R4 K6 [math.abs]
       21 CALL                             R4 1 1
       22 LOADK                            R5 K7 [0.001]
       23 JUMPIFLT                         R4 R5 ; [+2]
       25 LOADB                            R3 0 +1
       26 LOADB                            R3 1
       27 JUMPIF                           R3 ; [+37]
       28 LOADK                            R9 K8 [{0, 1, 0}]
       29 NAMECALL                         R7 R0 K3 ["Dot"]
       31 CALL                             R7 2 1
       32 FASTCALL1                        MATH_ABS R7 ; [+2]
       33 GETIMPORT                        R6 K6 [math.abs]
       35 CALL                             R6 1 1
       36 SUBK                             R5 R6 K1 [1]
       37 FASTCALL1                        MATH_ABS R5 ; [+2]
       38 GETIMPORT                        R4 K6 [math.abs]
       40 CALL                             R4 1 1
       41 LOADK                            R5 K7 [0.001]
       42 JUMPIFLT                         R4 R5 ; [+2]
       44 LOADB                            R3 0 +1
       45 LOADB                            R3 1
       46 JUMPIF                           R3 ; [+18]
       47 LOADK                            R9 K9 [{0, 0, 1}]
       48 NAMECALL                         R7 R0 K3 ["Dot"]
       50 CALL                             R7 2 1
       51 FASTCALL1                        MATH_ABS R7 ; [+2]
       52 GETIMPORT                        R6 K6 [math.abs]
       54 CALL                             R6 1 1
       55 SUBK                             R5 R6 K1 [1]
       56 FASTCALL1                        MATH_ABS R5 ; [+2]
       57 GETIMPORT                        R4 K6 [math.abs]
       59 CALL                             R4 1 1
       60 LOADK                            R5 K7 [0.001]
       61 JUMPIFLT                         R4 R5 ; [+2]
       63 LOADB                            R3 0 +1
       64 LOADB                            R3 1
       65 SETTABLEKS                       R3 R2 K10 ["Visible"]
       67 RETURN                           R0 0

PROTO_35:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 JUMP                             ; [+16]
        3 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        5 JUMPIFNOTEQKS                    R1 K1 ["Decal"] ; [+10]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["Normal"]
       10 GETTABLEKS                       R3 R0 K3 ["Name"]
       12 GETTABLE                         R1 R2 R3
       13 SETTABLEKS                       R1 R0 K4 ["Texture"]
       15 JUMP                             ; [+3]
       16 LOADN                            R1 1
       17 SETTABLEKS                       R1 R0 K5 ["Transparency"]
       19 LOADNIL                          R0
       20 SETUPVAL                         R0 0
       21 GETUPVAL                         R0 2
       22 LOADB                            R1 0
       23 SETTABLEKS                       R1 R0 K6 ["Visible"]
       25 LOADB                            R0 0
       26 SETUPVAL                         R0 3
       27 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        5 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseMovement]
        7 JUMPIFNOTEQ                      R1 R2 ; [+67]
        9 GETTABLEKS                       R1 R0 K4 ["Position"]
       11 GETTABLEKS                       R1 R1 K5 ["x"]
       13 GETTABLEKS                       R2 R0 K4 ["Position"]
       15 GETTABLEKS                       R2 R2 K6 ["y"]
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K5 ["x"]
       20 SUB                              R5 R6 R1
       21 FASTCALL1                        MATH_ABS R5 ; [+2]
       22 GETIMPORT                        R4 K9 [math.abs]
       24 CALL                             R4 1 1
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K6 ["y"]
       28 SUB                              R6 R7 R2
       29 FASTCALL1                        MATH_ABS R6 ; [+2]
       30 GETIMPORT                        R5 K9 [math.abs]
       32 CALL                             R5 1 1
       33 ADD                              R3 R4 R5
       34 LOADN                            R4 5
       35 JUMPIFNOTLT                      R4 R3 ; [+39]
       37 GETUPVAL                         R6 1
       38 GETTABLEKS                       R6 R6 K10 ["X"]
       40 GETTABLEKS                       R6 R6 K11 ["Offset"]
       42 ADD                              R5 R6 R1
       43 GETUPVAL                         R6 0
       44 GETTABLEKS                       R6 R6 K5 ["x"]
       46 SUB                              R4 R5 R6
       47 GETUPVAL                         R7 1
       48 GETTABLEKS                       R7 R7 K12 ["Y"]
       50 GETTABLEKS                       R7 R7 K11 ["Offset"]
       52 ADD                              R6 R7 R2
       53 GETUPVAL                         R7 0
       54 GETTABLEKS                       R7 R7 K6 ["y"]
       56 SUB                              R5 R6 R7
       57 GETUPVAL                         R6 2
       58 GETIMPORT                        R7 K15 [UDim2.new]
       60 GETUPVAL                         R8 1
       61 GETTABLEKS                       R8 R8 K10 ["X"]
       63 GETTABLEKS                       R8 R8 K16 ["Scale"]
       65 MOVE                             R9 R4
       66 GETUPVAL                         R10 1
       67 GETTABLEKS                       R10 R10 K12 ["Y"]
       69 GETTABLEKS                       R10 R10 K16 ["Scale"]
       71 MOVE                             R11 R5
       72 CALL                             R7 4 1
       73 SETTABLEKS                       R7 R6 K4 ["Position"]
       75 RETURN                           R0 0

PROTO_38:
        0 GETIMPORT                        R5 K1 [game]
        2 GETTABLEKS                       R5 R5 K2 ["Workspace"]
        4 GETTABLEKS                       R5 R5 K3 ["CurrentCamera"]
        6 GETTABLEKS                       R5 R5 K4 ["ViewportSize"]
        8 GETTABLE                         R4 R5 R0
        9 GETUPVAL                         R8 0
       10 SUB                              R7 R4 R8
       11 SUB                              R6 R7 R2
       12 SUB                              R5 R6 R3
       13 LOADK                            R6 K5 [0.5]
       14 LOADK                            R7 K5 [0.5]
       15 LOADN                            R8 0
       16 JUMPIFNOTLT                      R8 R5 ; [+16]
       18 GETIMPORT                        R8 K7 [plugin]
       20 LOADK                            R11 K8 ["ViewSelector_Position"]
       21 MOVE                             R12 R0
       22 CONCAT                           R10 R11 R12
       23 NAMECALL                         R8 R8 K9 ["GetSetting"]
       25 CALL                             R8 2 1
       26 OR                               R6 R8 R1
       27 MUL                              R9 R6 R5
       28 ADD                              R8 R2 R9
       29 GETUPVAL                         R11 0
       30 MUL                              R10 R6 R11
       31 ADD                              R9 R8 R10
       32 DIV                              R7 R9 R4
       33 RETURN                           R6 2

PROTO_39:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Left"]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K1 ["Right"]
        8 GETIMPORT                        R6 K4 [game]
       10 GETTABLEKS                       R6 R6 K5 ["Workspace"]
       12 GETTABLEKS                       R6 R6 K6 ["CurrentCamera"]
       14 GETTABLEKS                       R6 R6 K7 ["ViewportSize"]
       16 GETTABLEKS                       R5 R6 K2 ["X"]
       18 GETUPVAL                         R9 0
       19 SUB                              R8 R5 R9
       20 SUB                              R7 R8 R3
       21 SUB                              R6 R7 R4
       22 LOADK                            R7 K8 [0.5]
       23 LOADK                            R8 K8 [0.5]
       24 LOADN                            R9 0
       25 JUMPIFNOTLT                      R9 R6 ; [+14]
       27 GETIMPORT                        R9 K11 [plugin]
       29 LOADK                            R11 K12 ["ViewSelector_PositionX"]
       30 NAMECALL                         R9 R9 K13 ["GetSetting"]
       32 CALL                             R9 2 1
       33 ORK                              R7 R9 K9 [1]
       34 MUL                              R10 R7 R6
       35 ADD                              R9 R3 R10
       36 GETUPVAL                         R12 0
       37 MUL                              R11 R7 R12
       38 ADD                              R10 R9 R11
       39 DIV                              R8 R10 R5
       40 MOVE                             R1 R7
       41 MOVE                             R2 R8
       42 GETUPVAL                         R5 1
       43 GETTABLEKS                       R5 R5 K14 ["Top"]
       45 GETUPVAL                         R6 1
       46 GETTABLEKS                       R6 R6 K15 ["Bottom"]
       48 GETIMPORT                        R8 K4 [game]
       50 GETTABLEKS                       R8 R8 K5 ["Workspace"]
       52 GETTABLEKS                       R8 R8 K6 ["CurrentCamera"]
       54 GETTABLEKS                       R8 R8 K7 ["ViewportSize"]
       56 GETTABLEKS                       R7 R8 K16 ["Y"]
       58 GETUPVAL                         R11 0
       59 SUB                              R10 R7 R11
       60 SUB                              R9 R10 R5
       61 SUB                              R8 R9 R6
       62 LOADK                            R9 K8 [0.5]
       63 LOADK                            R10 K8 [0.5]
       64 LOADN                            R11 0
       65 JUMPIFNOTLT                      R11 R8 ; [+14]
       67 GETIMPORT                        R11 K11 [plugin]
       69 LOADK                            R13 K18 ["ViewSelector_PositionY"]
       70 NAMECALL                         R11 R11 K13 ["GetSetting"]
       72 CALL                             R11 2 1
       73 ORK                              R9 R11 K17 [0]
       74 MUL                              R12 R9 R8
       75 ADD                              R11 R5 R12
       76 GETUPVAL                         R14 0
       77 MUL                              R13 R9 R14
       78 ADD                              R12 R11 R13
       79 DIV                              R10 R12 R7
       80 MOVE                             R3 R9
       81 MOVE                             R4 R10
       82 GETUPVAL                         R5 2
       83 GETIMPORT                        R6 K21 [Vector2.new]
       85 MOVE                             R7 R1
       86 MOVE                             R8 R3
       87 CALL                             R6 2 1
       88 SETTABLEKS                       R6 R5 K22 ["AnchorPoint"]
       90 GETUPVAL                         R5 2
       91 GETIMPORT                        R6 K25 [UDim2.fromScale]
       93 MOVE                             R7 R2
       94 MOVE                             R8 R4
       95 CALL                             R6 2 1
       96 SETTABLEKS                       R6 R5 K26 ["Position"]
       98 RETURN                           R0 0

PROTO_40:
        0 GETIMPORT                        R4 K1 [game]
        2 GETTABLEKS                       R4 R4 K2 ["Workspace"]
        4 GETTABLEKS                       R4 R4 K3 ["CurrentCamera"]
        6 GETTABLEKS                       R4 R4 K4 ["ViewportSize"]
        8 GETTABLE                         R3 R4 R0
        9 GETUPVAL                         R7 0
       10 SUB                              R6 R3 R7
       11 SUB                              R5 R6 R1
       12 SUB                              R4 R5 R2
       13 LOADK                            R5 K5 [0.5]
       14 LOADK                            R6 K5 [0.5]
       15 LOADN                            R7 0
       16 JUMPIFNOTLT                      R7 R4 ; [+20]
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R9 R9 K6 ["AbsolutePosition"]
       21 GETTABLE                         R8 R9 R0
       22 GETUPVAL                         R12 0
       23 SUB                              R11 R3 R12
       24 SUB                              R10 R11 R2
       25 FASTCALL3                        MATH_CLAMP R8 R1 R10
       27 MOVE                             R9 R1
       28 GETIMPORT                        R7 K9 [math.clamp]
       30 CALL                             R7 3 1
       31 SUB                              R8 R7 R1
       32 DIV                              R5 R8 R4
       33 GETUPVAL                         R10 0
       34 MUL                              R9 R5 R10
       35 ADD                              R8 R7 R9
       36 DIV                              R6 R8 R3
       37 GETIMPORT                        R7 K11 [plugin]
       39 LOADK                            R10 K12 ["ViewSelector_Position"]
       40 MOVE                             R11 R0
       41 CONCAT                           R9 R10 R11
       42 MOVE                             R10 R5
       43 NAMECALL                         R7 R7 K13 ["SetSetting"]
       45 CALL                             R7 3 0
       46 RETURN                           R5 2

PROTO_41:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 MOVE                             R1 R0
        4 LOADK                            R2 K0 ["X"]
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K1 ["Left"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K2 ["Right"]
       11 CALL                             R1 3 2
       12 MOVE                             R3 R0
       13 LOADK                            R4 K3 ["Y"]
       14 GETUPVAL                         R5 2
       15 GETTABLEKS                       R5 R5 K4 ["Top"]
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K5 ["Bottom"]
       20 CALL                             R3 3 2
       21 GETUPVAL                         R5 1
       22 GETIMPORT                        R6 K8 [Vector2.new]
       24 MOVE                             R7 R1
       25 MOVE                             R8 R3
       26 CALL                             R6 2 1
       27 SETTABLEKS                       R6 R5 K9 ["AnchorPoint"]
       29 GETUPVAL                         R5 1
       30 GETIMPORT                        R6 K12 [UDim2.fromScale]
       32 MOVE                             R7 R2
       33 MOVE                             R8 R4
       34 CALL                             R6 2 1
       35 SETTABLEKS                       R6 R5 K13 ["Position"]
       37 RETURN                           R0 0

PROTO_42:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFNOTEQ                      R1 R2 ; [+7]
        6 GETUPVAL                         R1 0
        7 JUMPIFNOT                        R1 ; [+4]
        8 LOADNIL                          R1
        9 SETUPVAL                         R1 0
       10 GETUPVAL                         R1 1
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_43:
        0 GETIMPORT                        R2 K2 [Vector2.new]
        2 MOVE                             R3 R0
        3 MOVE                             R4 R1
        4 CALL                             R2 2 1
        5 SETUPVAL                         R2 0
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K3 ["Position"]
        9 SETUPVAL                         R2 1
       10 RETURN                           R0 0

PROTO_44:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["Workspace"]
        4 GETTABLEKS                       R1 R1 K3 ["CurrentCamera"]
        6 GETTABLEKS                       R2 R1 K4 ["Focus"]
        8 GETTABLEKS                       R2 R2 K5 ["Position"]
       10 GETTABLEKS                       R4 R1 K6 ["CFrame"]
       12 GETTABLEKS                       R4 R4 K5 ["Position"]
       14 SUB                              R3 R2 R4
       15 GETTABLEKS                       R3 R3 K7 ["Magnitude"]
       17 GETTABLEKS                       R6 R0 K8 ["LookVector"]
       19 MUL                              R5 R6 R3
       20 SUB                              R4 R2 R5
       21 SETUPVAL                         R2 0
       22 ADD                              R5 R0 R4
       23 SETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R1 K6 ["CFrame"]
       26 SETUPVAL                         R5 2
       27 SETUPVAL                         R3 3
       28 LOADN                            R5 0
       29 SETUPVAL                         R5 4
       30 RETURN                           R0 0

PROTO_45:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K0 ["x"]
        6 SUB                              R4 R5 R0
        7 FASTCALL1                        MATH_ABS R4 ; [+2]
        8 GETIMPORT                        R3 K3 [math.abs]
       10 CALL                             R3 1 1
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K4 ["y"]
       14 SUB                              R5 R6 R1
       15 FASTCALL1                        MATH_ABS R5 ; [+2]
       16 GETIMPORT                        R4 K3 [math.abs]
       18 CALL                             R4 1 1
       19 ADD                              R2 R3 R4
       20 LOADNIL                          R3
       21 SETUPVAL                         R3 0
       22 LOADN                            R3 5
       23 JUMPIFNOTLE                      R2 R3 ; [+39]
       25 GETUPVAL                         R3 1
       26 JUMPIFNOT                        R3 ; [+38]
       27 GETUPVAL                         R4 2
       28 GETUPVAL                         R5 1
       29 GETTABLEKS                       R5 R5 K5 ["Name"]
       31 GETTABLE                         R3 R4 R5
       32 GETIMPORT                        R4 K7 [game]
       34 GETTABLEKS                       R4 R4 K8 ["Workspace"]
       36 GETTABLEKS                       R4 R4 K9 ["CurrentCamera"]
       38 GETTABLEKS                       R5 R4 K10 ["Focus"]
       40 GETTABLEKS                       R5 R5 K11 ["Position"]
       42 GETTABLEKS                       R7 R4 K12 ["CFrame"]
       44 GETTABLEKS                       R7 R7 K11 ["Position"]
       46 SUB                              R6 R5 R7
       47 GETTABLEKS                       R6 R6 K13 ["Magnitude"]
       49 GETTABLEKS                       R9 R3 K14 ["LookVector"]
       51 MUL                              R8 R9 R6
       52 SUB                              R7 R5 R8
       53 SETUPVAL                         R5 3
       54 ADD                              R8 R3 R7
       55 SETUPVAL                         R8 4
       56 GETTABLEKS                       R8 R4 K12 ["CFrame"]
       58 SETUPVAL                         R8 5
       59 SETUPVAL                         R6 6
       60 LOADN                            R8 0
       61 SETUPVAL                         R8 7
       62 RETURN                           R0 0
       63 GETUPVAL                         R3 8
       64 CALL                             R3 0 0
       65 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["CFrame"]
        3 MUL                              R2 R3 R1
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K1 ["LookVector"]
        7 NAMECALL                         R3 R1 K2 ["Dot"]
        9 CALL                             R3 2 1
       10 LOADN                            R4 0
       11 JUMPIFNOTLT                      R3 R4 ; [+8]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K4 ["ZIndex"]
       16 ADDK                             R3 R4 K3 [1]
       17 SETTABLEKS                       R3 R0 K4 ["ZIndex"]
       19 JUMP                             ; [+6]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K4 ["ZIndex"]
       23 SUBK                             R3 R4 K3 [1]
       24 SETTABLEKS                       R3 R0 K4 ["ZIndex"]
       26 GETUPVAL                         R3 3
       27 MOVE                             R5 R2
       28 NAMECALL                         R3 R3 K5 ["WorldToViewportPoint"]
       30 CALL                             R3 2 2
       31 JUMPIFNOT                        R4 ; [+17]
       32 LOADB                            R5 1
       33 SETTABLEKS                       R5 R0 K6 ["Visible"]
       35 GETIMPORT                        R5 K9 [UDim2.fromOffset]
       37 GETTABLEKS                       R7 R3 K10 ["x"]
       39 GETUPVAL                         R8 4
       40 MUL                              R6 R7 R8
       41 GETTABLEKS                       R8 R3 K11 ["y"]
       43 GETUPVAL                         R9 4
       44 MUL                              R7 R8 R9
       45 CALL                             R5 2 1
       46 SETTABLEKS                       R5 R0 K12 ["Position"]
       48 RETURN                           R0 0
       49 LOADB                            R5 0
       50 SETTABLEKS                       R5 R0 K6 ["Visible"]
       52 RETURN                           R0 0

PROTO_47:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 MOVE                             R1 R0
        7 GETUPVAL                         R2 5
        8 GETUPVAL                         R3 6
        9 CALL                             R1 2 0
       10 MOVE                             R1 R0
       11 GETUPVAL                         R2 7
       12 GETUPVAL                         R3 8
       13 CALL                             R1 2 0
       14 MOVE                             R1 R0
       15 GETUPVAL                         R2 9
       16 GETUPVAL                         R3 10
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_48:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["Workspace"]
        4 GETTABLEKS                       R1 R1 K3 ["CurrentCamera"]
        6 GETUPVAL                         R2 0
        7 JUMPIFNOT                        R2 ; [+42]
        8 GETUPVAL                         R3 0
        9 ADD                              R2 R3 R0
       10 SETUPVAL                         R2 0
       11 GETUPVAL                         R2 0
       12 LOADK                            R3 K4 [0.2]
       13 JUMPIFNOTLT                      R3 R2 ; [+13]
       15 GETUPVAL                         R2 1
       16 SETTABLEKS                       R2 R1 K5 ["CFrame"]
       18 GETIMPORT                        R2 K7 [CFrame.new]
       20 GETUPVAL                         R3 2
       21 CALL                             R2 1 1
       22 SETTABLEKS                       R2 R1 K8 ["Focus"]
       24 LOADNIL                          R2
       25 SETUPVAL                         R2 0
       26 JUMP                             ; [+23]
       27 GETUPVAL                         R2 3
       28 GETUPVAL                         R4 1
       29 GETUPVAL                         R6 0
       30 DIVK                             R5 R6 K4 [0.2]
       31 NAMECALL                         R2 R2 K9 ["Lerp"]
       33 CALL                             R2 3 1
       34 SETTABLEKS                       R2 R1 K5 ["CFrame"]
       36 GETUPVAL                         R3 4
       37 JUMPIFNOT                        R3 ; [+12]
       38 GETIMPORT                        R3 K7 [CFrame.new]
       40 GETTABLEKS                       R5 R2 K10 ["Position"]
       42 GETTABLEKS                       R7 R2 K11 ["LookVector"]
       44 GETUPVAL                         R8 5
       45 MUL                              R6 R7 R8
       46 ADD                              R4 R5 R6
       47 CALL                             R3 1 1
       48 SETTABLEKS                       R3 R1 K8 ["Focus"]
       50 GETTABLEKS                       R2 R1 K5 ["CFrame"]
       52 GETUPVAL                         R3 6
       53 GETIMPORT                        R4 K13 [CFrame.fromMatrix]
       55 GETTABLEKS                       R7 R2 K11 ["LookVector"]
       57 MINUS                            R6 R7
       58 MULK                             R5 R6 K14 [1.9]
       59 GETTABLEKS                       R6 R2 K15 ["RightVector"]
       61 GETTABLEKS                       R7 R2 K16 ["UpVector"]
       63 GETTABLEKS                       R9 R2 K11 ["LookVector"]
       65 MINUS                            R8 R9
       66 CALL                             R4 4 1
       67 SETTABLEKS                       R4 R3 K5 ["CFrame"]
       69 GETUPVAL                         R3 6
       70 GETTABLEKS                       R3 R3 K5 ["CFrame"]
       72 GETUPVAL                         R4 7
       73 JUMPIFEQ                         R3 R4 ; [+44]
       75 GETUPVAL                         R3 6
       76 GETTABLEKS                       R3 R3 K5 ["CFrame"]
       78 SETUPVAL                         R3 7
       79 GETUPVAL                         R3 8
       80 GETUPVAL                         R5 7
       81 GETUPVAL                         R6 7
       82 GETTABLEKS                       R6 R6 K10 ["Position"]
       84 SUB                              R4 R5 R6
       85 GETIMPORT                        R6 K7 [CFrame.new]
       87 LOADN                            R7 -1
       88 LOADN                            R8 -1
       89 LOADN                            R9 -1
       90 CALL                             R6 3 -1
       91 NAMECALL                         R4 R4 K17 ["ToWorldSpace"]
       93 CALL                             R4 -1 1
       94 GETTABLEKS                       R4 R4 K10 ["Position"]
       96 SETTABLEKS                       R4 R3 K18 ["LightDirection"]
       98 NEWCLOSURE                       R3 P0
       99 CAPTURE                          UPVAL U9
      100 CAPTURE                          UPVAL U7
      101 CAPTURE                          UPVAL U8
      102 CAPTURE                          UPVAL U6
      103 CAPTURE                          UPVAL U10
      104 MOVE                             R4 R3
      105 GETUPVAL                         R5 11
      106 GETUPVAL                         R6 12
      107 CALL                             R4 2 0
      108 MOVE                             R4 R3
      109 GETUPVAL                         R5 13
      110 GETUPVAL                         R6 14
      111 CALL                             R4 2 0
      112 MOVE                             R4 R3
      113 GETUPVAL                         R5 15
      114 GETUPVAL                         R6 16
      115 CALL                             R4 2 0
      116 GETUPVAL                         R3 17
      117 CALL                             R3 0 0
      118 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R2 0 1
        3 GETUPVAL                         R3 1
        4 SETLIST                          R2 R3 1 [1]
        6 NAMECALL                         R0 R0 K0 ["PreloadAsync"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enabled"]
        3 JUMPIFNOTEQ                      R1 R0 ; [+2]
        5 RETURN                           R0 0
        6 GETIMPORT                        R1 K2 [plugin]
        8 GETUPVAL                         R3 1
        9 MOVE                             R4 R0
       10 NAMECALL                         R1 R1 K3 ["SetSetting"]
       12 CALL                             R1 3 0
       13 JUMPIFNOT                        R0 ; [+24]
       14 NEWCLOSURE                       R2 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U0
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R1 K5 [pcall]
       20 CALL                             R1 1 0
       21 GETUPVAL                         R1 3
       22 LOADN                            R2 0
       23 CALL                             R1 1 0
       24 GETUPVAL                         R1 4
       25 LOADK                            R3 K6 ["ViewSelectorAfterCamera"]
       26 GETIMPORT                        R5 K11 [Enum.RenderPriority.Camera]
       28 GETTABLEKS                       R5 R5 K12 ["Value"]
       30 ADDK                             R4 R5 K7 [1]
       31 GETUPVAL                         R5 3
       32 NAMECALL                         R1 R1 K13 ["BindToRenderStep"]
       34 CALL                             R1 4 0
       35 GETUPVAL                         R1 5
       36 CALL                             R1 0 0
       37 JUMP                             ; [+5]
       38 GETUPVAL                         R1 4
       39 LOADK                            R3 K6 ["ViewSelectorAfterCamera"]
       40 NAMECALL                         R1 R1 K14 ["UnbindFromRenderStep"]
       42 CALL                             R1 2 0
       43 GETUPVAL                         R1 6
       44 MOVE                             R3 R0
       45 NAMECALL                         R1 R1 K15 ["SetActive"]
       47 CALL                             R1 2 0
       48 GETUPVAL                         R1 0
       49 SETTABLEKS                       R0 R1 K0 ["Enabled"]
       51 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 SETUPVAL                         R0 0
        3 GETUPVAL                         R0 1
        4 GETUPVAL                         R1 0
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["RightVector"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["UpVector"]
        6 MINUS                            R4 R0
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K2 ["y"]
       10 MUL                              R3 R4 R5
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K3 ["x"]
       14 MUL                              R4 R1 R5
       15 ADD                              R2 R3 R4
       16 GETIMPORT                        R3 K6 [CFrame.fromAxisAngle]
       18 MOVE                             R4 R2
       19 LOADK                            R5 K7 [1.5707963267948966]
       20 CALL                             R3 2 1
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K8 ["LookVector"]
       24 MUL                              R4 R3 R5
       25 MINUS                            R6 R4
       26 MULK                             R5 R6 K9 [2]
       27 GETUPVAL                         R6 2
       28 MOVE                             R7 R5
       29 MOVE                             R8 R4
       30 CALL                             R6 2 1
       31 JUMPIFNOT                        R6 ; [+35]
       32 GETUPVAL                         R7 3
       33 MOVE                             R8 R6
       34 CALL                             R7 1 1
       35 GETUPVAL                         R9 4
       36 GETTABLE                         R8 R9 R7
       37 GETIMPORT                        R9 K11 [game]
       39 GETTABLEKS                       R9 R9 K12 ["Workspace"]
       41 GETTABLEKS                       R9 R9 K13 ["CurrentCamera"]
       43 GETTABLEKS                       R10 R9 K14 ["Focus"]
       45 GETTABLEKS                       R10 R10 K15 ["Position"]
       47 GETTABLEKS                       R12 R9 K4 ["CFrame"]
       49 GETTABLEKS                       R12 R12 K15 ["Position"]
       51 SUB                              R11 R10 R12
       52 GETTABLEKS                       R11 R11 K16 ["Magnitude"]
       54 GETTABLEKS                       R14 R8 K8 ["LookVector"]
       56 MUL                              R13 R14 R11
       57 SUB                              R12 R10 R13
       58 SETUPVAL                         R10 5
       59 ADD                              R13 R8 R12
       60 SETUPVAL                         R13 6
       61 GETTABLEKS                       R13 R9 K4 ["CFrame"]
       63 SETUPVAL                         R13 7
       64 SETUPVAL                         R11 8
       65 LOADN                            R13 0
       66 SETUPVAL                         R13 9
       67 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R1 K2 [Color3.fromRGB]
        3 LOADN                            R2 79
        4 LOADN                            R3 178
        5 LOADN                            R4 229
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K3 ["ImageColor3"]
        9 GETUPVAL                         R0 0
       10 LOADN                            R1 0
       11 SETTABLEKS                       R1 R0 K4 ["ImageTransparency"]
       13 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R1 K2 [Color3.fromRGB]
        3 LOADN                            R2 247
        4 LOADN                            R3 249
        5 LOADN                            R4 255
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K3 ["ImageColor3"]
        9 GETUPVAL                         R0 0
       10 LOADK                            R1 K4 [0.6]
       11 SETTABLEKS                       R1 R0 K5 ["ImageTransparency"]
       13 RETURN                           R0 0

PROTO_55:
        0 GETTABLEKS                       R2 R0 K0 ["MouseButton1Click"]
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 CAPTURE                          UPVAL U8
       13 NAMECALL                         R2 R2 K1 ["connect"]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R2 R0 K2 ["MouseButton1Up"]
       18 GETUPVAL                         R4 9
       19 NAMECALL                         R2 R2 K1 ["connect"]
       21 CALL                             R2 2 0
       22 GETTABLEKS                       R2 R0 K3 ["MouseEnter"]
       24 NEWCLOSURE                       R4 P1
       25 CAPTURE                          VAL R0
       26 NAMECALL                         R2 R2 K4 ["Connect"]
       28 CALL                             R2 2 0
       29 GETTABLEKS                       R2 R0 K5 ["MouseLeave"]
       31 NEWCLOSURE                       R4 P2
       32 CAPTURE                          VAL R0
       33 NAMECALL                         R2 R2 K4 ["Connect"]
       35 CALL                             R2 2 0
       36 RETURN                           R0 0

PROTO_56:
        0 GETIMPORT                        R0 K1 [workspace]
        2 GETTABLEKS                       R0 R0 K2 ["CurrentCamera"]
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 GETIMPORT                        R1 K5 [RaycastParams.new]
        9 CALL                             R1 0 1
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R1 K6 ["BruteForceAllSlow"]
       13 LOADK                            R2 K7 ["StudioSelectable"]
       14 SETTABLEKS                       R2 R1 K8 ["CollisionGroup"]
       16 GETTABLEKS                       R2 R0 K9 ["CFrame"]
       18 GETIMPORT                        R3 K1 [workspace]
       20 GETTABLEKS                       R5 R2 K10 ["Position"]
       22 GETTABLEKS                       R7 R2 K12 ["LookVector"]
       24 MULK                             R6 R7 K11 [15000]
       25 MOVE                             R7 R1
       26 NAMECALL                         R3 R3 K13 ["Raycast"]
       28 CALL                             R3 4 1
       29 JUMPIF                           R3 ; [+11]
       30 GETIMPORT                        R3 K1 [workspace]
       32 MOVE                             R5 R2
       33 LOADK                            R6 K14 [{4, 4, 4}]
       34 GETTABLEKS                       R8 R2 K12 ["LookVector"]
       36 MULK                             R7 R8 K15 [1024]
       37 MOVE                             R8 R1
       38 NAMECALL                         R3 R3 K16 ["Blockcast"]
       40 CALL                             R3 5 1
       41 JUMPIFNOT                        R3 ; [+11]
       42 GETTABLEKS                       R5 R3 K10 ["Position"]
       44 GETTABLEKS                       R6 R2 K10 ["Position"]
       46 SUB                              R4 R5 R6
       47 GETTABLEKS                       R6 R2 K12 ["LookVector"]
       49 NAMECALL                         R4 R4 K17 ["Dot"]
       51 CALL                             R4 2 1
       52 RETURN                           R4 1
       53 LOADNIL                          R4
       54 RETURN                           R4 1

PROTO_57:
        0 GETTABLEKS                       R2 R0 K0 ["ViewportSize"]
        2 LOADN                            R3 0
        3 JUMPIFLE                         R1 R3 ; [+6]
        5 GETTABLEKS                       R3 R2 K1 ["Y"]
        7 LOADN                            R4 0
        8 JUMPIFNOTLE                      R3 R4 ; [+4]
       10 GETTABLEKS                       R3 R0 K2 ["OrthographicSize"]
       12 RETURN                           R3 1
       13 MULK                             R4 R1 K3 [2]
       14 GETTABLEKS                       R8 R0 K4 ["FieldOfView"]
       16 FASTCALL1                        MATH_RAD R8 ; [+2]
       17 GETIMPORT                        R7 K7 [math.rad]
       19 CALL                             R7 1 1
       20 DIVK                             R6 R7 K3 [2]
       21 FASTCALL1                        MATH_TAN R6 ; [+2]
       22 GETIMPORT                        R5 K9 [math.tan]
       24 CALL                             R5 1 1
       25 MUL                              R3 R4 R5
       26 GETTABLEKS                       R5 R2 K10 ["X"]
       28 GETTABLEKS                       R6 R2 K1 ["Y"]
       30 DIV                              R4 R5 R6
       31 GETTABLEKS                       R6 R0 K11 ["ViewStretch"]
       33 MUL                              R5 R4 R6
       34 GETTABLEKS                       R6 R0 K12 ["OrthographicMode"]
       36 GETIMPORT                        R7 K15 [Enum.OrthographicMode.Horizontal]
       38 JUMPIFNOTEQ                      R6 R7 ; [+3]
       40 MUL                              R7 R3 R5
       41 RETURN                           R7 1
       42 GETIMPORT                        R7 K17 [Enum.OrthographicMode.Diagonal]
       44 JUMPIFNOTEQ                      R6 R7 ; [+10]
       46 LOADN                            R10 1
       47 MUL                              R11 R5 R5
       48 ADD                              R9 R10 R11
       49 FASTCALL1                        MATH_SQRT R9 ; [+2]
       50 GETIMPORT                        R8 K19 [math.sqrt]
       52 CALL                             R8 1 1
       53 MUL                              R7 R3 R8
       54 RETURN                           R7 1
       55 GETIMPORT                        R7 K21 [Enum.OrthographicMode.MaxAxis]
       57 JUMPIFNOTEQ                      R6 R7 ; [+8]
       59 LOADN                            R8 1
       60 JUMPIFNOTLT                      R8 R4 ; [+3]
       62 MUL                              R7 R3 R5
       63 RETURN                           R7 1
       64 MOVE                             R7 R3
       65 RETURN                           R7 1
       66 RETURN                           R3 1

PROTO_58:
        0 RETURN                           R0 0

PROTO_59:
        0 LOADN                            R2 1
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["fade"]
        4 FASTCALL3                        MATH_LERP R2 R0 R4
        6 MOVE                             R3 R0
        7 GETIMPORT                        R1 K3 [math.lerp]
        9 CALL                             R1 3 1
       10 RETURN                           R1 1

PROTO_60:
        0 DUPCLOSURE                       R0 K0 [PROTO_59]
        1 CAPTURE                          UPVAL U0
        2 LOADB                            R1 0
        3 GETUPVAL                         R2 1
        4 JUMPIFEQKNIL                     R2 ; [+10]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["ProjectionType"]
        9 GETIMPORT                        R3 K4 [Enum.ProjectionType.Orthographic]
       11 JUMPIFEQ                         R2 R3 ; [+2]
       13 LOADB                            R1 0 +1
       14 LOADB                            R1 1
       15 GETUPVAL                         R2 2
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K5 ["ControlSurfaceTransparency"]
       19 LOADN                            R6 1
       20 GETUPVAL                         R8 0
       21 GETTABLEKS                       R8 R8 K6 ["fade"]
       23 FASTCALL3                        MATH_LERP R6 R4 R8
       25 MOVE                             R7 R4
       26 GETIMPORT                        R5 K9 [math.lerp]
       28 CALL                             R5 3 1
       29 MOVE                             R3 R5
       30 SETTABLEKS                       R3 R2 K10 ["BackgroundTransparency"]
       32 GETUPVAL                         R2 2
       33 JUMPIFNOT                        R1 ; [+4]
       34 GETUPVAL                         R3 3
       35 GETTABLEKS                       R3 R3 K11 ["SelectedControl"]
       37 JUMP                             ; [+9]
       38 GETUPVAL                         R4 4
       39 JUMPIFNOT                        R4 ; [+4]
       40 GETUPVAL                         R3 3
       41 GETTABLEKS                       R3 R3 K12 ["HoveredControl"]
       43 JUMP                             ; [+3]
       44 GETUPVAL                         R3 3
       45 GETTABLEKS                       R3 R3 K13 ["Control"]
       47 SETTABLEKS                       R3 R2 K14 ["BackgroundColor3"]
       49 GETUPVAL                         R2 5
       50 JUMPIF                           R1 ; [+2]
       51 GETUPVAL                         R4 4
       52 JUMPIFNOT                        R4 ; [+4]
       53 GETUPVAL                         R3 3
       54 GETTABLEKS                       R3 R3 K15 ["ControlContentEmphasis"]
       56 JUMP                             ; [+3]
       57 GETUPVAL                         R3 3
       58 GETTABLEKS                       R3 R3 K16 ["ControlContentDefault"]
       60 SETTABLEKS                       R3 R2 K17 ["TextColor3"]
       62 GETUPVAL                         R2 5
       63 LOADN                            R4 1
       64 LOADN                            R5 0
       65 GETUPVAL                         R6 0
       66 GETTABLEKS                       R6 R6 K6 ["fade"]
       68 FASTCALL                         MATH_LERP ; [+2]
       69 GETIMPORT                        R3 K9 [math.lerp]
       71 CALL                             R3 3 1
       72 SETTABLEKS                       R3 R2 K18 ["TextTransparency"]
       74 RETURN                           R0 0

PROTO_61:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETIMPORT                        R0 K2 [game]
       10 GETTABLEKS                       R0 R0 K3 ["Workspace"]
       12 GETTABLEKS                       R0 R0 K4 ["CurrentCamera"]
       14 SETUPVAL                         R0 1
       15 GETUPVAL                         R0 1
       16 JUMPIFNOT                        R0 ; [+10]
       17 GETUPVAL                         R0 1
       18 LOADK                            R2 K5 ["ProjectionType"]
       19 NAMECALL                         R0 R0 K6 ["GetPropertyChangedSignal"]
       21 CALL                             R0 2 1
       22 GETUPVAL                         R2 2
       23 NAMECALL                         R0 R0 K7 ["Connect"]
       25 CALL                             R0 2 1
       26 SETUPVAL                         R0 0
       27 GETUPVAL                         R0 2
       28 CALL                             R0 0 0
       29 RETURN                           R0 0

PROTO_62:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["Workspace"]
        4 GETTABLEKS                       R0 R0 K3 ["CurrentCamera"]
        6 JUMPIF                           R0 ; [+1]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R1 R0 K4 ["ProjectionType"]
       10 GETIMPORT                        R2 K7 [Enum.ProjectionType.Orthographic]
       12 JUMPIFNOTEQ                      R1 R2 ; [+6]
       14 GETIMPORT                        R1 K9 [Enum.ProjectionType.Perspective]
       16 SETTABLEKS                       R1 R0 K4 ["ProjectionType"]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R1 R0 K10 ["CFrame"]
       21 GETTABLEKS                       R1 R1 K11 ["LookVector"]
       23 GETTABLEKS                       R4 R0 K12 ["Focus"]
       25 GETTABLEKS                       R4 R4 K13 ["Position"]
       27 GETTABLEKS                       R5 R0 K10 ["CFrame"]
       29 GETTABLEKS                       R5 R5 K13 ["Position"]
       31 SUB                              R3 R4 R5
       32 NAMECALL                         R1 R1 K14 ["Dot"]
       34 CALL                             R1 2 1
       35 GETUPVAL                         R2 0
       36 CALL                             R2 0 1
       37 JUMPIFNOT                        R2 ; [+12]
       38 LOADN                            R3 0
       39 JUMPIFNOTLT                      R3 R2 ; [+10]
       41 MOVE                             R1 R2
       42 GETIMPORT                        R3 K1 [game]
       44 LOADK                            R5 K15 ["StudioCameraService"]
       45 NAMECALL                         R3 R3 K16 ["GetService"]
       47 CALL                             R3 2 1
       48 SETTABLEKS                       R1 R3 K17 ["GraspDistance"]
       50 GETUPVAL                         R3 1
       51 MOVE                             R4 R0
       52 MOVE                             R5 R1
       53 CALL                             R3 2 1
       54 SETTABLEKS                       R3 R0 K18 ["OrthographicSize"]
       56 GETIMPORT                        R3 K7 [Enum.ProjectionType.Orthographic]
       58 SETTABLEKS                       R3 R0 K4 ["ProjectionType"]
       60 RETURN                           R0 0

PROTO_63:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_64:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 2
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_65:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_66:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Control"]
        4 SETTABLEKS                       R1 R0 K1 ["BackgroundColor3"]
        6 GETUPVAL                         R0 0
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["ControlContentDefault"]
       10 SETTABLEKS                       R1 R0 K3 ["TextColor3"]
       12 RETURN                           R0 0

PROTO_67:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R0 R1 K0 ["CameraNavigationModelLocked"]
        3 JUMPIF                           R0 ; [+2]
        4 GETUPVAL                         R0 1
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["CameraNavigationModel"]
        9 GETIMPORT                        R2 K4 [Enum.CameraNavigationModel.Roblox]
       11 JUMPIFNOTEQ                      R1 R2 ; [+3]
       13 GETUPVAL                         R0 2
       14 RETURN                           R0 1
       15 GETUPVAL                         R0 3
       16 RETURN                           R0 1

PROTO_68:
        0 LOADN                            R2 1
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["Value"]
        4 FASTCALL3                        MATH_LERP R2 R0 R4
        6 MOVE                             R3 R0
        7 GETIMPORT                        R1 K3 [math.lerp]
        9 CALL                             R1 3 1
       10 RETURN                           R1 1

PROTO_69:
        0 DUPCLOSURE                       R0 K0 [PROTO_68]
        1 CAPTURE                          UPVAL U0
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R3 R4 K1 ["CameraNavigationModelLocked"]
        6 JUMPIF                           R3 ; [+2]
        7 GETUPVAL                         R2 3
        8 JUMP                             ; [+10]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K2 ["CameraNavigationModel"]
       12 GETIMPORT                        R4 K5 [Enum.CameraNavigationModel.Roblox]
       14 JUMPIFNOTEQ                      R3 R4 ; [+3]
       16 GETUPVAL                         R2 4
       17 JUMP                             ; [+1]
       18 GETUPVAL                         R2 5
       19 GETTABLEKS                       R2 R2 K6 ["glyph"]
       21 SETTABLEKS                       R2 R1 K7 ["Text"]
       23 GETUPVAL                         R1 6
       24 GETUPVAL                         R3 7
       25 JUMPIFNOT                        R3 ; [+4]
       26 GETUPVAL                         R2 8
       27 GETTABLEKS                       R2 R2 K8 ["HoveredControl"]
       29 JUMP                             ; [+3]
       30 GETUPVAL                         R2 8
       31 GETTABLEKS                       R2 R2 K9 ["Control"]
       33 SETTABLEKS                       R2 R1 K10 ["BackgroundColor3"]
       35 GETUPVAL                         R1 6
       36 GETUPVAL                         R3 8
       37 GETTABLEKS                       R3 R3 K11 ["ControlSurfaceTransparency"]
       39 LOADN                            R5 1
       40 GETUPVAL                         R7 0
       41 GETTABLEKS                       R7 R7 K12 ["Value"]
       43 FASTCALL3                        MATH_LERP R5 R3 R7
       45 MOVE                             R6 R3
       46 GETIMPORT                        R4 K15 [math.lerp]
       48 CALL                             R4 3 1
       49 MOVE                             R2 R4
       50 SETTABLEKS                       R2 R1 K16 ["BackgroundTransparency"]
       52 GETUPVAL                         R2 7
       53 JUMPIF                           R2 ; [+4]
       54 GETUPVAL                         R2 9
       55 GETTABLEKS                       R2 R2 K17 ["menuOpen"]
       57 JUMPIFNOT                        R2 ; [+4]
       58 GETUPVAL                         R1 8
       59 GETTABLEKS                       R1 R1 K18 ["ControlContentEmphasis"]
       61 JUMP                             ; [+3]
       62 GETUPVAL                         R1 8
       63 GETTABLEKS                       R1 R1 K19 ["ControlContentDefault"]
       65 GETUPVAL                         R2 1
       66 SETTABLEKS                       R1 R2 K20 ["TextColor3"]
       68 GETUPVAL                         R2 1
       69 LOADN                            R4 1
       70 LOADN                            R5 0
       71 GETUPVAL                         R6 0
       72 GETTABLEKS                       R6 R6 K12 ["Value"]
       74 FASTCALL                         MATH_LERP ; [+2]
       75 GETIMPORT                        R3 K15 [math.lerp]
       77 CALL                             R3 3 1
       78 SETTABLEKS                       R3 R2 K21 ["TextTransparency"]
       80 GETUPVAL                         R2 10
       81 SETTABLEKS                       R1 R2 K20 ["TextColor3"]
       83 GETUPVAL                         R2 10
       84 LOADN                            R4 1
       85 LOADN                            R5 0
       86 GETUPVAL                         R6 0
       87 GETTABLEKS                       R6 R6 K12 ["Value"]
       89 FASTCALL                         MATH_LERP ; [+2]
       90 GETIMPORT                        R3 K15 [math.lerp]
       92 CALL                             R3 3 1
       93 SETTABLEKS                       R3 R2 K21 ["TextTransparency"]
       95 GETUPVAL                         R2 11
       96 GETUPVAL                         R3 0
       97 GETTABLEKS                       R3 R3 K12 ["Value"]
       99 SETTABLEKS                       R3 R2 K22 ["fade"]
      101 GETUPVAL                         R2 11
      102 GETTABLEKS                       R2 R2 K23 ["apply"]
      104 CALL                             R2 0 0
      105 GETUPVAL                         R2 12
      106 GETUPVAL                         R4 8
      107 GETTABLEKS                       R4 R4 K11 ["ControlSurfaceTransparency"]
      109 LOADN                            R6 1
      110 GETUPVAL                         R8 0
      111 GETTABLEKS                       R8 R8 K12 ["Value"]
      113 FASTCALL3                        MATH_LERP R6 R4 R8
      115 MOVE                             R7 R4
      116 GETIMPORT                        R5 K15 [math.lerp]
      118 CALL                             R5 3 1
      119 MOVE                             R3 R5
      120 SETTABLEKS                       R3 R2 K16 ["BackgroundTransparency"]
      122 GETUPVAL                         R2 12
      123 GETUPVAL                         R4 9
      124 GETTABLEKS                       R4 R4 K24 ["editingSpeed"]
      126 JUMPIFNOT                        R4 ; [+2]
      127 LOADN                            R3 1
      128 JUMP                             ; [+9]
      129 LOADN                            R4 1
      130 LOADN                            R5 0
      131 GETUPVAL                         R6 0
      132 GETTABLEKS                       R6 R6 K12 ["Value"]
      134 FASTCALL                         MATH_LERP ; [+2]
      135 GETIMPORT                        R3 K15 [math.lerp]
      137 CALL                             R3 3 1
      138 SETTABLEKS                       R3 R2 K21 ["TextTransparency"]
      140 RETURN                           R0 0

PROTO_70:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_71:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_72:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_73:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CameraNavigationModel"]
        3 GETIMPORT                        R1 K3 [Enum.CameraNavigationModel.IndustryCompatible]
        5 JUMPIFNOTEQ                      R0 R1 ; [+5]
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R1 2
        9 SETTABLEKS                       R1 R0 K4 ["GraspDistance"]
       11 RETURN                           R0 0

PROTO_74:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CameraNavigationModel"]
        3 GETIMPORT                        R2 K3 [Enum.CameraNavigationModel.Roblox]
        5 JUMPIFEQ                         R1 R2 ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 GETUPVAL                         R1 0
       10 GETIMPORT                        R2 K5 [Enum.CameraNavigationModel.IndustryCompatible]
       12 SETTABLEKS                       R2 R1 K0 ["CameraNavigationModel"]
       14 JUMPIF                           R0 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 1
       17 CALL                             R1 0 1
       18 JUMPIF                           R1 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R2 2
       21 GETTABLEKS                       R2 R2 K6 ["UpdateUI"]
       23 NEWCLOSURE                       R4 P0
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          VAL R1
       27 NAMECALL                         R2 R2 K7 ["Once"]
       29 CALL                             R2 2 0
       30 RETURN                           R0 0

PROTO_75:
        0 GETTABLEKS                       R1 R0 K0 ["model"]
        2 GETIMPORT                        R2 K4 [Enum.CameraNavigationModel.IndustryCompatible]
        4 JUMPIFNOTEQ                      R1 R2 ; [+4]
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 0
        8 JUMP                             ; [+8]
        9 GETTABLEKS                       R1 R0 K0 ["model"]
       11 JUMPIFNOT                        R1 ; [+5]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R2 R0 K0 ["model"]
       15 SETTABLEKS                       R2 R1 K2 ["CameraNavigationModel"]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R2 R0 K5 ["locked"]
       20 SETTABLEKS                       R2 R1 K6 ["CameraNavigationModelLocked"]
       22 RETURN                           R0 0

PROTO_76:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 LOADNIL                          R2
        6 FORGPREP                         R0
        7 NAMECALL                         R5 R4 K0 ["Disconnect"]
        9 CALL                             R5 1 0
       10 FORGLOOP                         R0 2 ; [-4]
       12 GETIMPORT                        R0 K3 [table.clear]
       14 GETUPVAL                         R1 1
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 2
       17 CALL                             R0 0 0
       18 GETUPVAL                         R0 0
       19 NAMECALL                         R0 R0 K4 ["Destroy"]
       21 CALL                             R0 1 0
       22 LOADNIL                          R0
       23 SETUPVAL                         R0 0
       24 GETUPVAL                         R0 3
       25 JUMPIFNOT                        R0 ; [+6]
       26 GETUPVAL                         R0 3
       27 NAMECALL                         R0 R0 K4 ["Destroy"]
       29 CALL                             R0 1 0
       30 LOADNIL                          R0
       31 SETUPVAL                         R0 3
       32 LOADB                            R0 0
       33 SETUPVAL                         R0 4
       34 GETUPVAL                         R0 5
       35 LOADB                            R1 0
       36 SETTABLEKS                       R1 R0 K5 ["menuOpen"]
       38 GETUPVAL                         R0 6
       39 CALL                             R0 0 0
       40 GETUPVAL                         R0 7
       41 CALL                             R0 0 0
       42 RETURN                           R0 0

PROTO_77:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["HoverTransparency"]
        4 SETTABLEKS                       R1 R0 K1 ["BackgroundTransparency"]
        6 RETURN                           R0 0

PROTO_78:
        0 GETUPVAL                         R0 0
        1 LOADN                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["BackgroundTransparency"]
        4 RETURN                           R0 0

PROTO_79:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R1 R0 K0 ["model"]
        3 GETIMPORT                        R2 K4 [Enum.CameraNavigationModel.IndustryCompatible]
        5 JUMPIFNOTEQ                      R1 R2 ; [+4]
        7 GETUPVAL                         R1 1
        8 CALL                             R1 0 0
        9 JUMP                             ; [+8]
       10 GETTABLEKS                       R1 R0 K0 ["model"]
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R2 R0 K0 ["model"]
       16 SETTABLEKS                       R2 R1 K2 ["CameraNavigationModel"]
       18 GETUPVAL                         R1 2
       19 GETTABLEKS                       R2 R0 K5 ["locked"]
       21 SETTABLEKS                       R2 R1 K6 ["CameraNavigationModelLocked"]
       23 GETUPVAL                         R0 3
       24 CALL                             R0 0 0
       25 RETURN                           R0 0

PROTO_80:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsolutePosition"]
        3 GETTABLEKS                       R3 R0 K1 ["Y"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K2 ["AbsoluteSize"]
        8 GETTABLEKS                       R4 R4 K1 ["Y"]
       10 ADD                              R2 R3 R4
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K3 ["Size_100"]
       14 ADD                              R1 R2 R3
       15 GETTABLEKS                       R4 R0 K1 ["Y"]
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K3 ["Size_100"]
       20 SUB                              R3 R4 R5
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K2 ["AbsoluteSize"]
       24 GETTABLEKS                       R4 R4 K1 ["Y"]
       26 SUB                              R2 R3 R4
       27 GETUPVAL                         R3 3
       28 GETTABLEKS                       R3 R3 K2 ["AbsoluteSize"]
       30 GETUPVAL                         R6 2
       31 GETTABLEKS                       R6 R6 K2 ["AbsoluteSize"]
       33 GETTABLEKS                       R6 R6 K1 ["Y"]
       35 ADD                              R5 R1 R6
       36 GETTABLEKS                       R6 R3 K1 ["Y"]
       38 JUMPIFLE                         R5 R6 ; [+2]
       40 LOADB                            R4 0 +1
       41 LOADB                            R4 1
       42 GETTABLEKS                       R7 R0 K4 ["X"]
       44 GETTABLEKS                       R10 R3 K4 ["X"]
       46 GETUPVAL                         R11 2
       47 GETTABLEKS                       R11 R11 K2 ["AbsoluteSize"]
       49 GETTABLEKS                       R11 R11 K4 ["X"]
       51 SUB                              R9 R10 R11
       52 GETUPVAL                         R10 1
       53 GETTABLEKS                       R10 R10 K5 ["Size_200"]
       55 SUB                              R8 R9 R10
       56 FASTCALL2                        MATH_MIN R7 R8 ; [+3]
       58 GETIMPORT                        R6 K8 [math.min]
       60 CALL                             R6 2 1
       61 FASTCALL2K                       MATH_MAX R6 K9 ; [+4]
       63 LOADK                            R7 K9 [0]
       64 GETIMPORT                        R5 K11 [math.max]
       66 CALL                             R5 2 1
       67 GETUPVAL                         R6 2
       68 GETIMPORT                        R7 K14 [UDim2.fromOffset]
       70 MOVE                             R8 R5
       71 JUMPIF                           R4 ; [+3]
       72 LOADN                            R10 0
       73 JUMPIFNOTLT                      R2 R10 ; [+3]
       75 MOVE                             R9 R1
       76 JUMP                             ; [+1]
       77 MOVE                             R9 R2
       78 CALL                             R7 2 1
       79 SETTABLEKS                       R7 R6 K15 ["Position"]
       81 RETURN                           R0 0

PROTO_81:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseButton1]
        4 JUMPIFEQ                         R1 R2 ; [+13]
        6 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        8 GETIMPORT                        R2 K5 [Enum.UserInputType.MouseButton2]
       10 JUMPIFEQ                         R1 R2 ; [+7]
       12 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
       14 GETIMPORT                        R2 K7 [Enum.UserInputType.MouseButton3]
       16 JUMPIFNOTEQ                      R1 R2 ; [+3]
       18 GETUPVAL                         R1 0
       19 CALL                             R1 0 0
       20 RETURN                           R0 0

PROTO_82:
        0 GETTABLEKS                       R1 R0 K0 ["KeyCode"]
        2 GETIMPORT                        R2 K3 [Enum.KeyCode.Escape]
        4 JUMPIFNOTEQ                      R1 R2 ; [+3]
        6 GETUPVAL                         R1 0
        7 CALL                             R1 0 0
        8 RETURN                           R0 0

PROTO_83:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Enabled"]
        3 JUMPIF                           R0 ; [+2]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_84:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 1
        4 GETUPVAL                         R0 2
        5 LOADB                            R1 1
        6 SETTABLEKS                       R1 R0 K0 ["menuOpen"]
        8 GETUPVAL                         R0 3
        9 CALL                             R0 0 0
       10 GETUPVAL                         R0 4
       11 CALL                             R0 0 0
       12 GETIMPORT                        R0 K3 [Instance.new]
       14 LOADK                            R1 K4 ["Frame"]
       15 CALL                             R0 1 1
       16 LOADK                            R1 K5 ["CameraModeMenu"]
       17 SETTABLEKS                       R1 R0 K6 ["Name"]
       19 GETUPVAL                         R1 5
       20 GETTABLEKS                       R1 R1 K7 ["Surface_200"]
       22 SETTABLEKS                       R1 R0 K8 ["BackgroundColor3"]
       24 LOADN                            R1 0
       25 SETTABLEKS                       R1 R0 K9 ["BorderSizePixel"]
       27 GETIMPORT                        R1 K13 [Enum.AutomaticSize.XY]
       29 SETTABLEKS                       R1 R0 K11 ["AutomaticSize"]
       31 LOADN                            R1 101
       32 SETTABLEKS                       R1 R0 K14 ["ZIndex"]
       34 GETUPVAL                         R1 6
       35 GETTABLEKS                       R1 R1 K15 ["RadiusMedium"]
       37 GETIMPORT                        R2 K3 [Instance.new]
       39 LOADK                            R3 K16 ["UICorner"]
       40 CALL                             R2 1 1
       41 SETTABLEKS                       R1 R2 K17 ["CornerRadius"]
       43 SETTABLEKS                       R0 R2 K18 ["Parent"]
       45 GETUPVAL                         R1 7
       46 MOVE                             R2 R0
       47 GETUPVAL                         R3 6
       48 GETTABLEKS                       R3 R3 K19 ["Size_100"]
       50 GETUPVAL                         R4 6
       51 GETTABLEKS                       R4 R4 K19 ["Size_100"]
       53 GETUPVAL                         R5 6
       54 GETTABLEKS                       R5 R5 K19 ["Size_100"]
       56 GETUPVAL                         R6 6
       57 GETTABLEKS                       R6 R6 K19 ["Size_100"]
       59 CALL                             R1 5 0
       60 GETIMPORT                        R1 K3 [Instance.new]
       62 LOADK                            R2 K20 ["UIListLayout"]
       63 CALL                             R1 1 1
       64 GETIMPORT                        R2 K23 [Enum.SortOrder.LayoutOrder]
       66 SETTABLEKS                       R2 R1 K21 ["SortOrder"]
       68 SETTABLEKS                       R0 R1 K18 ["Parent"]
       70 GETUPVAL                         R4 8
       71 GETTABLEKS                       R3 R4 K24 ["CameraNavigationModelLocked"]
       73 JUMPIF                           R3 ; [+2]
       74 GETUPVAL                         R2 9
       75 JUMP                             ; [+10]
       76 GETUPVAL                         R3 8
       77 GETTABLEKS                       R3 R3 K25 ["CameraNavigationModel"]
       79 GETIMPORT                        R4 K27 [Enum.CameraNavigationModel.Roblox]
       81 JUMPIFNOTEQ                      R3 R4 ; [+3]
       83 GETUPVAL                         R2 10
       84 JUMP                             ; [+1]
       85 GETUPVAL                         R2 11
       86 GETUPVAL                         R3 12
       87 LOADNIL                          R4
       88 LOADNIL                          R5
       89 FORGPREP                         R3
       90 GETTABLEKS                       R9 R7 K28 ["name"]
       92 GETIMPORT                        R10 K3 [Instance.new]
       94 LOADK                            R11 K29 ["TextButton"]
       95 CALL                             R10 1 1
       96 MOVE                             R8 R10
       97 SETTABLEKS                       R9 R8 K6 ["Name"]
       99 LOADK                            R10 K30 [""]
      100 SETTABLEKS                       R10 R8 K31 ["Text"]
      102 LOADB                            R10 0
      103 SETTABLEKS                       R10 R8 K32 ["AutoButtonColor"]
      105 LOADN                            R10 0
      106 SETTABLEKS                       R10 R8 K9 ["BorderSizePixel"]
      108 LOADN                            R10 1
      109 SETTABLEKS                       R10 R8 K33 ["BackgroundTransparency"]
      111 LOADN                            R10 102
      112 SETTABLEKS                       R10 R8 K14 ["ZIndex"]
      114 GETUPVAL                         R9 5
      115 GETTABLEKS                       R9 R9 K34 ["Shift"]
      117 SETTABLEKS                       R9 R8 K8 ["BackgroundColor3"]
      119 GETIMPORT                        R9 K36 [Enum.AutomaticSize.X]
      121 SETTABLEKS                       R9 R8 K11 ["AutomaticSize"]
      123 GETIMPORT                        R9 K39 [UDim2.fromOffset]
      125 LOADN                            R10 0
      126 GETUPVAL                         R11 13
      127 CALL                             R9 2 1
      128 SETTABLEKS                       R9 R8 K40 ["Size"]
      130 SETTABLEKS                       R6 R8 K22 ["LayoutOrder"]
      132 GETUPVAL                         R9 6
      133 GETTABLEKS                       R9 R9 K41 ["RadiusSmall"]
      135 GETIMPORT                        R10 K3 [Instance.new]
      137 LOADK                            R11 K16 ["UICorner"]
      138 CALL                             R10 1 1
      139 SETTABLEKS                       R9 R10 K17 ["CornerRadius"]
      141 SETTABLEKS                       R8 R10 K18 ["Parent"]
      143 GETUPVAL                         R9 7
      144 MOVE                             R10 R8
      145 LOADN                            R11 0
      146 LOADN                            R12 0
      147 GETUPVAL                         R13 6
      148 GETTABLEKS                       R13 R13 K19 ["Size_100"]
      150 GETUPVAL                         R14 6
      151 GETTABLEKS                       R14 R14 K42 ["Size_200"]
      153 CALL                             R9 5 0
      154 GETUPVAL                         R9 6
      155 GETTABLEKS                       R9 R9 K19 ["Size_100"]
      157 GETIMPORT                        R10 K3 [Instance.new]
      159 LOADK                            R11 K20 ["UIListLayout"]
      160 CALL                             R10 1 1
      161 GETIMPORT                        R11 K45 [Enum.FillDirection.Horizontal]
      163 SETTABLEKS                       R11 R10 K43 ["FillDirection"]
      165 GETIMPORT                        R11 K23 [Enum.SortOrder.LayoutOrder]
      167 SETTABLEKS                       R11 R10 K21 ["SortOrder"]
      169 GETIMPORT                        R11 K48 [Enum.VerticalAlignment.Center]
      171 SETTABLEKS                       R11 R10 K46 ["VerticalAlignment"]
      173 GETIMPORT                        R11 K50 [UDim.new]
      175 LOADN                            R12 0
      176 MOVE                             R13 R9
      177 CALL                             R11 2 1
      178 SETTABLEKS                       R11 R10 K51 ["Padding"]
      180 SETTABLEKS                       R8 R10 K18 ["Parent"]
      182 GETIMPORT                        R9 K3 [Instance.new]
      184 LOADK                            R10 K52 ["TextLabel"]
      185 CALL                             R9 1 1
      186 LOADK                            R10 K53 ["Icon"]
      187 SETTABLEKS                       R10 R9 K6 ["Name"]
      189 LOADN                            R10 1
      190 SETTABLEKS                       R10 R9 K33 ["BackgroundTransparency"]
      192 GETIMPORT                        R10 K39 [UDim2.fromOffset]
      194 GETUPVAL                         R11 6
      195 GETTABLEKS                       R11 R11 K54 ["IconSize"]
      197 GETUPVAL                         R12 6
      198 GETTABLEKS                       R12 R12 K54 ["IconSize"]
      200 CALL                             R10 2 1
      201 SETTABLEKS                       R10 R9 K40 ["Size"]
      203 GETUPVAL                         R10 14
      204 SETTABLEKS                       R10 R9 K55 ["FontFace"]
      206 GETUPVAL                         R10 6
      207 GETTABLEKS                       R10 R10 K54 ["IconSize"]
      209 SETTABLEKS                       R10 R9 K56 ["TextSize"]
      211 GETUPVAL                         R10 5
      212 GETTABLEKS                       R10 R10 K57 ["ContentEmphasis"]
      214 SETTABLEKS                       R10 R9 K58 ["TextColor3"]
      216 LOADK                            R10 K59 ["check"]
      217 SETTABLEKS                       R10 R9 K31 ["Text"]
      219 LOADN                            R10 103
      220 SETTABLEKS                       R10 R9 K14 ["ZIndex"]
      222 SETTABLEKS                       R8 R9 K18 ["Parent"]
      224 JUMPIFNOTEQ                      R7 R2 ; [+3]
      226 LOADN                            R10 0
      227 JUMP                             ; [+1]
      228 LOADN                            R10 1
      229 SETTABLEKS                       R10 R9 K60 ["TextTransparency"]
      231 LOADN                            R10 1
      232 SETTABLEKS                       R10 R9 K22 ["LayoutOrder"]
      234 GETTABLEKS                       R11 R7 K61 ["glyph"]
      236 GETIMPORT                        R12 K3 [Instance.new]
      238 LOADK                            R13 K52 ["TextLabel"]
      239 CALL                             R12 1 1
      240 MOVE                             R10 R12
      241 LOADK                            R12 K53 ["Icon"]
      242 SETTABLEKS                       R12 R10 K6 ["Name"]
      244 LOADN                            R12 1
      245 SETTABLEKS                       R12 R10 K33 ["BackgroundTransparency"]
      247 GETIMPORT                        R12 K39 [UDim2.fromOffset]
      249 GETUPVAL                         R13 6
      250 GETTABLEKS                       R13 R13 K54 ["IconSize"]
      252 GETUPVAL                         R14 6
      253 GETTABLEKS                       R14 R14 K54 ["IconSize"]
      255 CALL                             R12 2 1
      256 SETTABLEKS                       R12 R10 K40 ["Size"]
      258 GETUPVAL                         R12 14
      259 SETTABLEKS                       R12 R10 K55 ["FontFace"]
      261 GETUPVAL                         R12 6
      262 GETTABLEKS                       R12 R12 K54 ["IconSize"]
      264 SETTABLEKS                       R12 R10 K56 ["TextSize"]
      266 GETUPVAL                         R12 5
      267 GETTABLEKS                       R12 R12 K57 ["ContentEmphasis"]
      269 SETTABLEKS                       R12 R10 K58 ["TextColor3"]
      271 SETTABLEKS                       R11 R10 K31 ["Text"]
      273 LOADN                            R12 103
      274 SETTABLEKS                       R12 R10 K14 ["ZIndex"]
      276 SETTABLEKS                       R8 R10 K18 ["Parent"]
      278 LOADN                            R11 2
      279 SETTABLEKS                       R11 R10 K22 ["LayoutOrder"]
      281 GETUPVAL                         R10 15
      282 MOVE                             R11 R8
      283 GETUPVAL                         R12 16
      284 GETTABLEKS                       R13 R7 K62 ["keys"]
      286 GETTABLEKS                       R13 R13 K63 ["title"]
      288 CALL                             R12 1 1
      289 LOADN                            R13 103
      290 CALL                             R10 3 1
      291 LOADN                            R11 3
      292 SETTABLEKS                       R11 R10 K22 ["LayoutOrder"]
      294 GETTABLEKS                       R10 R8 K64 ["MouseEnter"]
      296 NEWCLOSURE                       R12 P0
      297 CAPTURE                          VAL R8
      298 CAPTURE                          UPVAL U6
      299 NAMECALL                         R10 R10 K65 ["Connect"]
      301 CALL                             R10 2 0
      302 GETTABLEKS                       R10 R8 K66 ["MouseLeave"]
      304 NEWCLOSURE                       R12 P1
      305 CAPTURE                          VAL R8
      306 NAMECALL                         R10 R10 K65 ["Connect"]
      308 CALL                             R10 2 0
      309 GETTABLEKS                       R10 R8 K67 ["MouseButton1Up"]
      311 NEWCLOSURE                       R12 P2
      312 CAPTURE                          VAL R7
      313 CAPTURE                          UPVAL U17
      314 CAPTURE                          UPVAL U8
      315 CAPTURE                          UPVAL U18
      316 NAMECALL                         R10 R10 K65 ["Connect"]
      318 CALL                             R10 2 0
      319 GETUPVAL                         R10 19
      320 MOVE                             R11 R8
      321 GETTABLEKS                       R12 R7 K62 ["keys"]
      323 LOADK                            R13 K68 ["Beside"]
      324 DUPTABLE                         R14 K72 [{["edgeOf"], ["inMenu"] = True}]
      325 SETTABLEKS                       R0 R14 K69 ["edgeOf"]
      327 CALL                             R10 4 0
      328 SETTABLEKS                       R0 R8 K18 ["Parent"]
      330 FORGLOOP                         R3 2 ; [-241]
      332 NEWCLOSURE                       R3 P3
      333 CAPTURE                          UPVAL U20
      334 CAPTURE                          UPVAL U6
      335 CAPTURE                          VAL R0
      336 CAPTURE                          UPVAL U21
      337 GETIMPORT                        R4 K3 [Instance.new]
      339 LOADK                            R5 K29 ["TextButton"]
      340 CALL                             R4 1 1
      341 LOADK                            R5 K73 ["CameraModeMenuBlocker"]
      342 SETTABLEKS                       R5 R4 K6 ["Name"]
      344 LOADK                            R5 K30 [""]
      345 SETTABLEKS                       R5 R4 K31 ["Text"]
      347 LOADB                            R5 0
      348 SETTABLEKS                       R5 R4 K32 ["AutoButtonColor"]
      350 LOADN                            R5 0
      351 SETTABLEKS                       R5 R4 K9 ["BorderSizePixel"]
      353 LOADN                            R5 1
      354 SETTABLEKS                       R5 R4 K33 ["BackgroundTransparency"]
      356 LOADN                            R5 100
      357 SETTABLEKS                       R5 R4 K14 ["ZIndex"]
      359 GETUPVAL                         R5 22
      360 NAMECALL                         R5 R5 K74 ["GetGuiInset"]
      362 CALL                             R5 1 1
      363 GETIMPORT                        R6 K39 [UDim2.fromOffset]
      365 GETTABLEKS                       R8 R5 K35 ["X"]
      367 MINUS                            R7 R8
      368 GETTABLEKS                       R9 R5 K75 ["Y"]
      370 MINUS                            R8 R9
      371 CALL                             R6 2 1
      372 SETTABLEKS                       R6 R4 K76 ["Position"]
      374 GETIMPORT                        R6 K77 [UDim2.new]
      376 LOADN                            R7 1
      377 GETTABLEKS                       R8 R5 K35 ["X"]
      379 LOADN                            R9 1
      380 GETTABLEKS                       R10 R5 K75 ["Y"]
      382 CALL                             R6 4 1
      383 SETTABLEKS                       R6 R4 K40 ["Size"]
      385 GETTABLEKS                       R6 R4 K78 ["InputBegan"]
      387 DUPCLOSURE                       R8 K79 [PROTO_81]
      388 CAPTURE                          UPVAL U18
      389 NAMECALL                         R6 R6 K65 ["Connect"]
      391 CALL                             R6 2 0
      392 GETUPVAL                         R6 21
      393 SETTABLEKS                       R6 R4 K18 ["Parent"]
      395 SETUPVAL                         R4 23
      396 GETUPVAL                         R6 21
      397 SETTABLEKS                       R6 R0 K18 ["Parent"]
      399 SETUPVAL                         R0 24
      400 GETUPVAL                         R7 25
      401 LOADK                            R10 K80 ["AbsoluteSize"]
      402 NAMECALL                         R8 R0 K81 ["GetPropertyChangedSignal"]
      404 CALL                             R8 2 1
      405 MOVE                             R10 R3
      406 NAMECALL                         R8 R8 K65 ["Connect"]
      408 CALL                             R8 2 -1
      409 FASTCALL                         TABLE_INSERT ; [+2]
      410 GETIMPORT                        R6 K84 [table.insert]
      412 CALL                             R6 -1 0
      413 MOVE                             R6 R3
      414 CALL                             R6 0 0
      415 GETUPVAL                         R7 25
      416 GETUPVAL                         R8 26
      417 GETTABLEKS                       R8 R8 K78 ["InputBegan"]
      419 DUPCLOSURE                       R10 K85 [PROTO_82]
      420 CAPTURE                          UPVAL U18
      421 NAMECALL                         R8 R8 K65 ["Connect"]
      423 CALL                             R8 2 -1
      424 FASTCALL                         TABLE_INSERT ; [+2]
      425 GETIMPORT                        R6 K84 [table.insert]
      427 CALL                             R6 -1 0
      428 GETUPVAL                         R7 25
      429 GETUPVAL                         R8 26
      430 GETTABLEKS                       R8 R8 K86 ["WindowFocusReleased"]
      432 GETUPVAL                         R10 18
      433 NAMECALL                         R8 R8 K65 ["Connect"]
      435 CALL                             R8 2 -1
      436 FASTCALL                         TABLE_INSERT ; [+2]
      437 GETIMPORT                        R6 K84 [table.insert]
      439 CALL                             R6 -1 0
      440 GETUPVAL                         R7 25
      441 GETUPVAL                         R8 21
      442 LOADK                            R10 K87 ["Enabled"]
      443 NAMECALL                         R8 R8 K81 ["GetPropertyChangedSignal"]
      445 CALL                             R8 2 1
      446 NEWCLOSURE                       R10 P6
      447 CAPTURE                          UPVAL U21
      448 CAPTURE                          UPVAL U18
      449 NAMECALL                         R8 R8 K65 ["Connect"]
      451 CALL                             R8 2 -1
      452 FASTCALL                         TABLE_INSERT ; [+2]
      453 GETIMPORT                        R6 K84 [table.insert]
      455 CALL                             R6 -1 0
      456 RETURN                           R0 0

PROTO_85:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_86:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R1 R2 K0 ["CameraNavigationModelLocked"]
        3 JUMPIF                           R1 ; [+2]
        4 GETUPVAL                         R0 1
        5 JUMP                             ; [+10]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["CameraNavigationModel"]
        9 GETIMPORT                        R2 K4 [Enum.CameraNavigationModel.Roblox]
       11 JUMPIFNOTEQ                      R1 R2 ; [+3]
       13 GETUPVAL                         R0 2
       14 JUMP                             ; [+1]
       15 GETUPVAL                         R0 3
       16 GETTABLEKS                       R0 R0 K5 ["keys"]
       18 RETURN                           R0 1

PROTO_87:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["AbsoluteSize"]
        3 GETTABLEKS                       R1 R0 K1 ["X"]
        5 LOADN                            R2 0
        6 JUMPIFNOTLE                      R1 R2 ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K0 ["AbsoluteSize"]
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K2 ["Size_200"]
       15 GETTABLEKS                       R8 R0 K1 ["X"]
       17 GETTABLEKS                       R9 R1 K1 ["X"]
       19 SUB                              R7 R8 R9
       20 DIVK                             R6 R7 K3 [2]
       21 ADD                              R5 R6 R2
       22 FASTCALL1                        MATH_CEIL R5 ; [+2]
       23 GETIMPORT                        R4 K6 [math.ceil]
       25 CALL                             R4 1 1
       26 FASTCALL2K                       MATH_MAX R4 K7 ; [+4]
       28 LOADK                            R5 K7 [0]
       29 GETIMPORT                        R3 K9 [math.max]
       31 CALL                             R3 2 1
       32 GETUPVAL                         R8 0
       33 GETTABLEKS                       R8 R8 K10 ["AbsolutePosition"]
       35 GETTABLEKS                       R8 R8 K11 ["Y"]
       37 GETTABLEKS                       R9 R0 K11 ["Y"]
       39 ADD                              R7 R8 R9
       40 ADD                              R6 R7 R2
       41 GETUPVAL                         R8 1
       42 GETTABLEKS                       R8 R8 K10 ["AbsolutePosition"]
       44 GETTABLEKS                       R8 R8 K11 ["Y"]
       46 GETTABLEKS                       R9 R1 K11 ["Y"]
       48 ADD                              R7 R8 R9
       49 SUB                              R5 R6 R7
       50 FASTCALL2K                       MATH_MAX R5 K7 ; [+4]
       52 LOADK                            R6 K7 [0]
       53 GETIMPORT                        R4 K9 [math.max]
       55 CALL                             R4 2 1
       56 GETUPVAL                         R5 3
       57 GETTABLEKS                       R5 R5 K12 ["Left"]
       59 JUMPIFNOTEQ                      R5 R3 ; [+12]
       61 GETUPVAL                         R5 3
       62 GETTABLEKS                       R5 R5 K13 ["Right"]
       64 JUMPIFNOTEQ                      R5 R3 ; [+7]
       66 GETUPVAL                         R5 3
       67 GETTABLEKS                       R5 R5 K14 ["Bottom"]
       69 JUMPIFNOTEQ                      R5 R4 ; [+2]
       71 RETURN                           R0 0
       72 GETUPVAL                         R5 3
       73 SETTABLEKS                       R3 R5 K12 ["Left"]
       75 GETUPVAL                         R5 3
       76 SETTABLEKS                       R3 R5 K13 ["Right"]
       78 GETUPVAL                         R5 3
       79 SETTABLEKS                       R4 R5 K14 ["Bottom"]
       81 GETUPVAL                         R5 4
       82 GETTABLEKS                       R5 R5 K15 ["Enabled"]
       84 JUMPIFNOT                        R5 ; [+2]
       85 GETUPVAL                         R5 5
       86 CALL                             R5 0 0
       87 RETURN                           R0 0

PROTO_88:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["Cancel"]
        3 CALL                             R1 1 0
        4 JUMPIFNOT                        R0 ; [+5]
        5 GETUPVAL                         R1 1
        6 NAMECALL                         R1 R1 K1 ["Play"]
        8 CALL                             R1 1 0
        9 RETURN                           R0 0
       10 GETUPVAL                         R1 1
       11 NAMECALL                         R1 R1 K0 ["Cancel"]
       13 CALL                             R1 1 0
       14 GETUPVAL                         R1 2
       15 LOADN                            R2 1
       16 SETTABLEKS                       R2 R1 K2 ["Value"]
       18 RETURN                           R0 0

PROTO_89:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 NAMECALL                         R1 R1 K0 ["Cancel"]
        5 CALL                             R1 1 0
        6 JUMPIFNOT                        R0 ; [+5]
        7 GETUPVAL                         R1 2
        8 LOADN                            R2 0
        9 SETTABLEKS                       R2 R1 K1 ["Value"]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 3
       13 NAMECALL                         R1 R1 K2 ["Play"]
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_90:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CameraNavigationModel"]
        3 GETIMPORT                        R1 K3 [Enum.CameraNavigationModel.Roblox]
        5 JUMPIFNOTEQ                      R0 R1 ; [+6]
        7 GETUPVAL                         R1 1
        8 LOADK                            R2 K4 ["rbxasset://textures/StudioCameraUI/iconFPS.png"]
        9 SETTABLEKS                       R2 R1 K5 ["Image"]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 1
       13 LOADK                            R2 K6 ["rbxasset://textures/StudioCameraUI/iconFocus.png"]
       14 SETTABLEKS                       R2 R1 K5 ["Image"]
       16 RETURN                           R0 0

PROTO_91:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CameraNavigationModel"]
        3 GETIMPORT                        R1 K3 [Enum.CameraNavigationModel.Roblox]
        5 JUMPIFNOTEQ                      R0 R1 ; [+6]
        7 GETUPVAL                         R1 1
        8 LOADK                            R2 K4 ["rbxasset://textures/StudioCameraUI/iconFPS.png"]
        9 SETTABLEKS                       R2 R1 K5 ["Image"]
       11 RETURN                           R0 0
       12 GETUPVAL                         R1 1
       13 LOADK                            R2 K6 ["rbxasset://textures/StudioCameraUI/iconFocus.png"]
       14 SETTABLEKS                       R2 R1 K5 ["Image"]
       16 RETURN                           R0 0

PROTO_92:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Play"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Play"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Play"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_93:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Cancel"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Cancel"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Cancel"]
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 3
       13 JUMPIFNOT                        R0 ; [+4]
       14 GETIMPORT                        R0 K3 [task.cancel]
       16 GETUPVAL                         R1 3
       17 CALL                             R0 1 0
       18 GETUPVAL                         R0 4
       19 LOADK                            R1 K4 [0.1]
       20 SETTABLEKS                       R1 R0 K5 ["TextTransparency"]
       22 GETUPVAL                         R0 5
       23 LOADN                            R1 0
       24 SETTABLEKS                       R1 R0 K6 ["BackgroundTransparency"]
       26 GETUPVAL                         R0 4
       27 LOADK                            R1 K7 [0.6]
       28 SETTABLEKS                       R1 R0 K6 ["BackgroundTransparency"]
       30 GETUPVAL                         R0 6
       31 GETTABLEKS                       R0 R0 K8 ["mouseOverSlider"]
       33 JUMPIF                           R0 ; [+4]
       34 GETUPVAL                         R0 6
       35 GETTABLEKS                       R0 R0 K9 ["isDraggingSlider"]
       37 JUMPIFNOT                        R0 ; [+5]
       38 GETUPVAL                         R0 7
       39 LOADK                            R1 K4 [0.1]
       40 SETTABLEKS                       R1 R0 K10 ["Transparency"]
       42 JUMP                             ; [+4]
       43 GETUPVAL                         R0 7
       44 LOADN                            R1 1
       45 SETTABLEKS                       R1 R0 K10 ["Transparency"]
       47 GETUPVAL                         R0 8
       48 LOADN                            R1 0
       49 SETTABLEKS                       R1 R0 K11 ["ImageTransparency"]
       51 GETUPVAL                         R0 8
       52 LOADN                            R1 0
       53 SETTABLEKS                       R1 R0 K6 ["BackgroundTransparency"]
       55 GETUPVAL                         R0 6
       56 GETTABLEKS                       R0 R0 K12 ["mouseOverViewSelector"]
       58 JUMPIF                           R0 ; [+21]
       59 GETUPVAL                         R0 6
       60 GETTABLEKS                       R0 R0 K8 ["mouseOverSlider"]
       62 JUMPIF                           R0 ; [+17]
       63 GETUPVAL                         R0 6
       64 GETTABLEKS                       R0 R0 K9 ["isDraggingSlider"]
       66 JUMPIF                           R0 ; [+13]
       67 GETUPVAL                         R0 6
       68 GETTABLEKS                       R0 R0 K13 ["mouseOverNavModel"]
       70 JUMPIF                           R0 ; [+9]
       71 GETIMPORT                        R0 K15 [task.delay]
       73 LOADK                            R1 K16 [3.5]
       74 DUPCLOSURE                       R2 K17 [PROTO_92]
       75 CAPTURE                          UPVAL U0
       76 CAPTURE                          UPVAL U1
       77 CAPTURE                          UPVAL U2
       78 CALL                             R0 2 1
       79 SETUPVAL                         R0 3
       80 RETURN                           R0 0

PROTO_94:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+9]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["CameraNavigationModel"]
        5 GETIMPORT                        R2 K3 [Enum.CameraNavigationModel.IndustryCompatible]
        7 JUMPIFEQ                         R1 R2 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 RETURN                           R0 1

PROTO_95:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mouseOverViewSelector"]
        3 JUMPIF                           R0 ; [+28]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["mouseOverSlider"]
        7 JUMPIF                           R0 ; [+24]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["isDraggingSlider"]
       11 JUMPIF                           R0 ; [+20]
       12 LOADB                            R0 1
       13 GETIMPORT                        R1 K4 [next]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K5 ["hoveredNavButtons"]
       18 CALL                             R1 1 1
       19 JUMPIFNOTEQKNIL                  R1 ; [+12]
       21 GETUPVAL                         R0 0
       22 GETTABLEKS                       R0 R0 K6 ["menuOpen"]
       24 JUMPIF                           R0 ; [+7]
       25 GETUPVAL                         R0 0
       26 GETTABLEKS                       R0 R0 K7 ["editingSpeed"]
       28 JUMPIF                           R0 ; [+3]
       29 GETUPVAL                         R0 0
       30 GETTABLEKS                       R0 R0 K8 ["approaching"]
       32 RETURN                           R0 1

PROTO_96:
        0 RETURN                           R0 0

PROTO_97:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mouseOverViewSelector"]
        3 JUMPIF                           R0 ; [+28]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["mouseOverSlider"]
        7 JUMPIF                           R0 ; [+24]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["isDraggingSlider"]
       11 JUMPIF                           R0 ; [+20]
       12 LOADB                            R0 1
       13 GETIMPORT                        R1 K4 [next]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K5 ["hoveredNavButtons"]
       18 CALL                             R1 1 1
       19 JUMPIFNOTEQKNIL                  R1 ; [+12]
       21 GETUPVAL                         R0 0
       22 GETTABLEKS                       R0 R0 K6 ["menuOpen"]
       24 JUMPIF                           R0 ; [+7]
       25 GETUPVAL                         R0 0
       26 GETTABLEKS                       R0 R0 K7 ["editingSpeed"]
       28 JUMPIF                           R0 ; [+3]
       29 GETUPVAL                         R0 0
       30 GETTABLEKS                       R0 R0 K8 ["approaching"]
       32 JUMPIFNOT                        R0 ; [+2]
       33 LOADB                            R0 0
       34 RETURN                           R0 1
       35 GETUPVAL                         R0 1
       36 JUMPIFNOT                        R0 ; [+6]
       37 GETIMPORT                        R0 K11 [task.cancel]
       39 GETUPVAL                         R1 1
       40 CALL                             R0 1 0
       41 LOADNIL                          R0
       42 SETUPVAL                         R0 1
       43 GETUPVAL                         R0 2
       44 GETTABLEKS                       R0 R0 K12 ["hide"]
       46 CALL                             R0 0 0
       47 GETUPVAL                         R0 3
       48 CALL                             R0 0 0
       49 LOADB                            R0 1
       50 RETURN                           R0 1

PROTO_98:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["mouseOverViewSelector"]
        5 JUMPIF                           R0 ; [+28]
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K1 ["mouseOverSlider"]
        9 JUMPIF                           R0 ; [+24]
       10 GETUPVAL                         R0 1
       11 GETTABLEKS                       R0 R0 K2 ["isDraggingSlider"]
       13 JUMPIF                           R0 ; [+20]
       14 LOADB                            R0 1
       15 GETIMPORT                        R1 K4 [next]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K5 ["hoveredNavButtons"]
       20 CALL                             R1 1 1
       21 JUMPIFNOTEQKNIL                  R1 ; [+12]
       23 GETUPVAL                         R0 1
       24 GETTABLEKS                       R0 R0 K6 ["menuOpen"]
       26 JUMPIF                           R0 ; [+7]
       27 GETUPVAL                         R0 1
       28 GETTABLEKS                       R0 R0 K7 ["editingSpeed"]
       30 JUMPIF                           R0 ; [+3]
       31 GETUPVAL                         R0 1
       32 GETTABLEKS                       R0 R0 K8 ["approaching"]
       34 JUMPIFNOT                        R0 ; [+1]
       35 RETURN                           R0 0
       36 GETUPVAL                         R0 0
       37 JUMPIFNOT                        R0 ; [+6]
       38 GETIMPORT                        R0 K11 [task.cancel]
       40 GETUPVAL                         R1 0
       41 CALL                             R0 1 0
       42 LOADNIL                          R0
       43 SETUPVAL                         R0 0
       44 GETUPVAL                         R0 2
       45 GETTABLEKS                       R0 R0 K12 ["hide"]
       47 CALL                             R0 0 0
       48 GETUPVAL                         R0 3
       49 CALL                             R0 0 0
       50 RETURN                           R0 0

PROTO_99:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETIMPORT                        R0 K2 [task.cancel]
        4 GETUPVAL                         R1 0
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K3 ["mouseOverViewSelector"]
       11 JUMPIF                           R0 ; [+28]
       12 GETUPVAL                         R0 1
       13 GETTABLEKS                       R0 R0 K4 ["mouseOverSlider"]
       15 JUMPIF                           R0 ; [+24]
       16 GETUPVAL                         R0 1
       17 GETTABLEKS                       R0 R0 K5 ["isDraggingSlider"]
       19 JUMPIF                           R0 ; [+20]
       20 LOADB                            R0 1
       21 GETIMPORT                        R1 K7 [next]
       23 GETUPVAL                         R2 1
       24 GETTABLEKS                       R2 R2 K8 ["hoveredNavButtons"]
       26 CALL                             R1 1 1
       27 JUMPIFNOTEQKNIL                  R1 ; [+12]
       29 GETUPVAL                         R0 1
       30 GETTABLEKS                       R0 R0 K9 ["menuOpen"]
       32 JUMPIF                           R0 ; [+7]
       33 GETUPVAL                         R0 1
       34 GETTABLEKS                       R0 R0 K10 ["editingSpeed"]
       36 JUMPIF                           R0 ; [+3]
       37 GETUPVAL                         R0 1
       38 GETTABLEKS                       R0 R0 K11 ["approaching"]
       40 JUMPIFNOT                        R0 ; [+1]
       41 RETURN                           R0 0
       42 GETIMPORT                        R0 K13 [task.delay]
       44 LOADK                            R1 K14 [3.5]
       45 NEWCLOSURE                       R2 P0
       46 CAPTURE                          UPVAL U0
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          UPVAL U2
       49 CAPTURE                          UPVAL U3
       50 CALL                             R0 2 1
       51 SETUPVAL                         R0 0
       52 RETURN                           R0 0

PROTO_100:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mouseOverSlider"]
        3 JUMPIF                           R0 ; [+7]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["isDraggingSlider"]
        7 JUMPIF                           R0 ; [+3]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K2 ["editingSpeed"]
       11 GETUPVAL                         R1 1
       12 JUMPIFNOT                        R0 ; [+2]
       13 LOADK                            R2 K3 [0.1]
       14 JUMP                             ; [+1]
       15 LOADN                            R2 1
       16 SETTABLEKS                       R2 R1 K4 ["Transparency"]
       18 RETURN                           R0 0

PROTO_101:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETIMPORT                        R1 K2 [task.cancel]
        4 GETUPVAL                         R2 0
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K3 ["mouseOverSlider"]
        9 JUMPIF                           R1 ; [+7]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K4 ["isDraggingSlider"]
       13 JUMPIF                           R1 ; [+3]
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K5 ["editingSpeed"]
       17 GETUPVAL                         R2 2
       18 JUMPIFNOT                        R1 ; [+2]
       19 LOADK                            R3 K6 [0.1]
       20 JUMP                             ; [+1]
       21 LOADN                            R3 1
       22 SETTABLEKS                       R3 R2 K7 ["Transparency"]
       24 GETUPVAL                         R1 3
       25 GETTABLEKS                       R1 R1 K8 ["show"]
       27 MOVE                             R2 R0
       28 CALL                             R1 1 0
       29 GETUPVAL                         R1 3
       30 GETTABLEKS                       R1 R1 K9 ["repaint"]
       32 CALL                             R1 0 0
       33 GETUPVAL                         R1 4
       34 CALL                             R1 0 0
       35 RETURN                           R0 0

PROTO_102:
        0 SUBK                             R3 R0 K0 [0.1]
        1 GETUPVAL                         R5 0
        2 SUBK                             R4 R5 K0 [0.1]
        3 DIV                              R2 R3 R4
        4 LOADN                            R3 0
        5 LOADN                            R4 1
        6 FASTCALL                         MATH_CLAMP ; [+2]
        7 GETIMPORT                        R1 K3 [math.clamp]
        9 CALL                             R1 3 1
       10 LOADN                            R4 10
       11 GETUPVAL                         R5 1
       12 FASTCALL2K                       MATH_POW R1 K4 ; [+5]
       14 MOVE                             R7 R1
       15 LOADK                            R8 K4 [0.45454545454545453]
       16 GETIMPORT                        R6 K6 [math.pow]
       18 CALL                             R6 2 1
       19 FASTCALL                         MATH_LERP ; [+2]
       20 GETIMPORT                        R3 K8 [math.lerp]
       22 CALL                             R3 3 1
       23 LOADN                            R4 10
       24 GETUPVAL                         R5 1
       25 FASTCALL                         MATH_CLAMP ; [+2]
       26 GETIMPORT                        R2 K3 [math.clamp]
       28 CALL                             R2 3 1
       29 RETURN                           R2 1

PROTO_103:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K1 ["AbsolutePosition"]
        3 GETTABLEKS                       R2 R2 K2 ["X"]
        5 ADDK                             R1 R2 K0 [10]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["AbsolutePosition"]
        9 GETTABLEKS                       R3 R3 K2 ["X"]
       11 GETUPVAL                         R4 1
       12 ADD                              R2 R3 R4
       13 SUB                              R5 R0 R1
       14 SUB                              R6 R2 R1
       15 DIV                              R4 R5 R6
       16 LOADN                            R5 0
       17 LOADN                            R6 1
       18 FASTCALL                         MATH_CLAMP ; [+2]
       19 GETIMPORT                        R3 K5 [math.clamp]
       21 CALL                             R3 3 1
       22 LOADK                            R6 K6 [0.1]
       23 GETUPVAL                         R7 2
       24 FASTCALL2K                       MATH_POW R3 K7 ; [+5]
       26 MOVE                             R9 R3
       27 LOADK                            R10 K7 [2.2]
       28 GETIMPORT                        R8 K9 [math.pow]
       30 CALL                             R8 2 1
       31 FASTCALL                         MATH_LERP ; [+2]
       32 GETIMPORT                        R5 K11 [math.lerp]
       34 CALL                             R5 3 1
       35 LOADK                            R6 K6 [0.1]
       36 GETUPVAL                         R7 2
       37 FASTCALL                         MATH_CLAMP ; [+2]
       38 GETIMPORT                        R4 K5 [math.clamp]
       40 CALL                             R4 3 1
       41 RETURN                           R4 1

PROTO_104:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["CameraNavigationModel"]
        5 GETIMPORT                        R3 K3 [Enum.CameraNavigationModel.IndustryCompatible]
        7 JUMPIFEQ                         R2 R3 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 JUMPIFNOT                        R1 ; [+2]
       12 LOADK                            R0 K4 ["Camera Orbit Speed"]
       13 RETURN                           R0 1
       14 LOADK                            R0 K5 ["Camera Speed"]
       15 RETURN                           R0 1

PROTO_105:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["CameraNavigationModel"]
        5 GETIMPORT                        R3 K3 [Enum.CameraNavigationModel.IndustryCompatible]
        7 JUMPIFEQ                         R2 R3 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 JUMPIFNOT                        R1 ; [+6]
       12 GETIMPORT                        R1 K6 [string.format]
       14 LOADK                            R2 K7 ["%.2f"]
       15 MOVE                             R3 R0
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1
       18 LOADK                            R2 K8 [0.5]
       19 JUMPIFNOTLT                      R0 R2 ; [+7]
       21 GETIMPORT                        R1 K6 [string.format]
       23 LOADK                            R2 K7 ["%.2f"]
       24 MOVE                             R3 R0
       25 CALL                             R1 2 1
       26 RETURN                           R1 1
       27 GETIMPORT                        R1 K6 [string.format]
       29 LOADK                            R2 K9 ["%.1f"]
       30 MOVE                             R3 R0
       31 CALL                             R1 2 1
       32 RETURN                           R1 1

PROTO_106:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+79]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R3 0
        4 JUMPIFNOT                        R3 ; [+9]
        5 GETUPVAL                         R4 1
        6 GETTABLEKS                       R4 R4 K0 ["CameraNavigationModel"]
        8 GETIMPORT                        R5 K3 [Enum.CameraNavigationModel.IndustryCompatible]
       10 JUMPIFEQ                         R4 R5 ; [+2]
       12 LOADB                            R3 0 +1
       13 LOADB                            R3 1
       14 JUMPIFNOT                        R3 ; [+2]
       15 LOADK                            R2 K4 ["Camera Orbit Speed"]
       16 JUMP                             ; [+1]
       17 LOADK                            R2 K5 ["Camera Speed"]
       18 GETTABLE                         R0 R1 R2
       19 GETUPVAL                         R1 2
       20 GETUPVAL                         R3 3
       21 MOVE                             R4 R0
       22 CALL                             R3 1 1
       23 GETUPVAL                         R5 0
       24 JUMPIFNOT                        R5 ; [+9]
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K0 ["CameraNavigationModel"]
       28 GETIMPORT                        R7 K3 [Enum.CameraNavigationModel.IndustryCompatible]
       30 JUMPIFEQ                         R6 R7 ; [+2]
       32 LOADB                            R5 0 +1
       33 LOADB                            R5 1
       34 JUMPIFNOT                        R5 ; [+2]
       35 LOADK                            R4 K6 ["x"]
       36 JUMP                             ; [+1]
       37 LOADK                            R4 K7 [""]
       38 CONCAT                           R2 R3 R4
       39 SETTABLEKS                       R2 R1 K8 ["Text"]
       41 GETUPVAL                         R1 4
       42 GETIMPORT                        R2 K11 [UDim2.new]
       44 LOADN                            R3 0
       45 SUBK                             R7 R0 K12 [0.1]
       46 GETUPVAL                         R9 5
       47 SUBK                             R8 R9 K12 [0.1]
       48 DIV                              R6 R7 R8
       49 LOADN                            R7 0
       50 LOADN                            R8 1
       51 FASTCALL                         MATH_CLAMP ; [+2]
       52 GETIMPORT                        R5 K15 [math.clamp]
       54 CALL                             R5 3 1
       55 LOADN                            R8 10
       56 GETUPVAL                         R9 6
       57 FASTCALL2K                       MATH_POW R5 K16 ; [+5]
       59 MOVE                             R11 R5
       60 LOADK                            R12 K16 [0.45454545454545453]
       61 GETIMPORT                        R10 K18 [math.pow]
       63 CALL                             R10 2 1
       64 FASTCALL                         MATH_LERP ; [+2]
       65 GETIMPORT                        R7 K20 [math.lerp]
       67 CALL                             R7 3 1
       68 LOADN                            R8 10
       69 GETUPVAL                         R9 6
       70 FASTCALL                         MATH_CLAMP ; [+2]
       71 GETIMPORT                        R6 K15 [math.clamp]
       73 CALL                             R6 3 1
       74 MOVE                             R4 R6
       75 LOADN                            R5 1
       76 LOADN                            R6 0
       77 CALL                             R2 4 1
       78 SETTABLEKS                       R2 R1 K21 ["Size"]
       80 RETURN                           R0 0
       81 GETUPVAL                         R1 1
       82 GETTABLEKS                       R0 R1 K5 ["Camera Speed"]
       84 GETUPVAL                         R1 2
       85 LOADK                            R3 K22 [0.5]
       86 JUMPIFNOTLT                      R0 R3 ; [+7]
       88 GETIMPORT                        R2 K25 [string.format]
       90 LOADK                            R3 K26 ["%.2f"]
       91 MOVE                             R4 R0
       92 CALL                             R2 2 1
       93 JUMP                             ; [+5]
       94 GETIMPORT                        R2 K25 [string.format]
       96 LOADK                            R3 K27 ["%.1f"]
       97 MOVE                             R4 R0
       98 CALL                             R2 2 1
       99 SETTABLEKS                       R2 R1 K8 ["Text"]
      101 GETUPVAL                         R1 4
      102 GETIMPORT                        R2 K11 [UDim2.new]
      104 LOADN                            R3 0
      105 SUBK                             R7 R0 K12 [0.1]
      106 GETUPVAL                         R9 5
      107 SUBK                             R8 R9 K12 [0.1]
      108 DIV                              R6 R7 R8
      109 LOADN                            R7 0
      110 LOADN                            R8 1
      111 FASTCALL                         MATH_CLAMP ; [+2]
      112 GETIMPORT                        R5 K15 [math.clamp]
      114 CALL                             R5 3 1
      115 LOADN                            R8 10
      116 GETUPVAL                         R9 6
      117 FASTCALL2K                       MATH_POW R5 K16 ; [+5]
      119 MOVE                             R11 R5
      120 LOADK                            R12 K16 [0.45454545454545453]
      121 GETIMPORT                        R10 K18 [math.pow]
      123 CALL                             R10 2 1
      124 FASTCALL                         MATH_LERP ; [+2]
      125 GETIMPORT                        R7 K20 [math.lerp]
      127 CALL                             R7 3 1
      128 LOADN                            R8 10
      129 GETUPVAL                         R9 6
      130 FASTCALL                         MATH_CLAMP ; [+2]
      131 GETIMPORT                        R6 K15 [math.clamp]
      133 CALL                             R6 3 1
      134 MOVE                             R4 R6
      135 LOADN                            R5 1
      136 LOADN                            R6 0
      137 CALL                             R2 4 1
      138 SETTABLEKS                       R2 R1 K21 ["Size"]
      140 RETURN                           R0 0

PROTO_107:
        0 RETURN                           R0 0

PROTO_108:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["ControlContentEmphasis"]
        4 SETTABLEKS                       R1 R0 K1 ["TextColor3"]
        6 RETURN                           R0 0

PROTO_109:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["editingSpeed"]
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 3
        9 GETUPVAL                         R1 4
       10 GETUPVAL                         R3 5
       11 GETUPVAL                         R5 6
       12 JUMPIFNOT                        R5 ; [+9]
       13 GETUPVAL                         R6 5
       14 GETTABLEKS                       R6 R6 K1 ["CameraNavigationModel"]
       16 GETIMPORT                        R7 K4 [Enum.CameraNavigationModel.IndustryCompatible]
       18 JUMPIFEQ                         R6 R7 ; [+2]
       20 LOADB                            R5 0 +1
       21 LOADB                            R5 1
       22 JUMPIFNOT                        R5 ; [+2]
       23 LOADK                            R4 K5 ["Camera Orbit Speed"]
       24 JUMP                             ; [+1]
       25 LOADK                            R4 K6 ["Camera Speed"]
       26 GETTABLE                         R2 R3 R4
       27 CALL                             R1 1 1
       28 SETTABLEKS                       R1 R0 K7 ["Text"]
       30 GETUPVAL                         R0 3
       31 LOADB                            R1 1
       32 SETTABLEKS                       R1 R0 K8 ["Visible"]
       34 GETUPVAL                         R0 7
       35 CALL                             R0 0 0
       36 GETUPVAL                         R0 3
       37 NAMECALL                         R0 R0 K9 ["CaptureFocus"]
       39 CALL                             R0 1 0
       40 GETUPVAL                         R0 3
       41 LOADN                            R1 1
       42 SETTABLEKS                       R1 R0 K10 ["SelectionStart"]
       44 GETUPVAL                         R0 3
       45 GETUPVAL                         R3 3
       46 GETTABLEKS                       R3 R3 K7 ["Text"]
       48 LENGTH                           R2 R3
       49 ADDK                             R1 R2 K11 [1]
       50 SETTABLEKS                       R1 R0 K12 ["CursorPosition"]
       52 RETURN                           R0 0

PROTO_110:
        0 LOADB                            R2 0
        1 JUMPIFEQKNIL                     R1 ; [+9]
        3 GETTABLEKS                       R3 R1 K0 ["KeyCode"]
        5 GETIMPORT                        R4 K3 [Enum.KeyCode.Escape]
        7 JUMPIFEQ                         R3 R4 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 GETIMPORT                        R4 K6 [string.gsub]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K7 ["Text"]
       16 LOADK                            R6 K8 ["[%sxX]"]
       17 LOADK                            R7 K9 [""]
       18 CALL                             R4 3 1
       19 FASTCALL1                        TONUMBER R4 ; [+2]
       20 GETIMPORT                        R3 K11 [tonumber]
       22 CALL                             R3 1 1
       23 JUMPIF                           R2 ; [+28]
       24 JUMPIFNOT                        R3 ; [+27]
       25 JUMPIFNOTEQ                      R3 R3 ; [+26]
       27 GETUPVAL                         R4 1
       28 GETUPVAL                         R6 2
       29 JUMPIFNOT                        R6 ; [+9]
       30 GETUPVAL                         R7 1
       31 GETTABLEKS                       R7 R7 K12 ["CameraNavigationModel"]
       33 GETIMPORT                        R8 K14 [Enum.CameraNavigationModel.IndustryCompatible]
       35 JUMPIFEQ                         R7 R8 ; [+2]
       37 LOADB                            R6 0 +1
       38 LOADB                            R6 1
       39 JUMPIFNOT                        R6 ; [+2]
       40 LOADK                            R5 K15 ["Camera Orbit Speed"]
       41 JUMP                             ; [+1]
       42 LOADK                            R5 K16 ["Camera Speed"]
       43 LOADK                            R8 K17 [0.1]
       44 GETUPVAL                         R9 3
       45 FASTCALL3                        MATH_CLAMP R3 R8 R9
       47 MOVE                             R7 R3
       48 GETIMPORT                        R6 K20 [math.clamp]
       50 CALL                             R6 3 1
       51 SETTABLE                         R6 R4 R5
       52 GETUPVAL                         R4 0
       53 LOADB                            R5 0
       54 SETTABLEKS                       R5 R4 K21 ["Visible"]
       56 GETUPVAL                         R4 4
       57 LOADB                            R5 0
       58 SETTABLEKS                       R5 R4 K22 ["editingSpeed"]
       60 GETUPVAL                         R4 5
       61 CALL                             R4 0 0
       62 GETUPVAL                         R4 6
       63 CALL                             R4 0 0
       64 RETURN                           R0 0

PROTO_111:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_112:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_113:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 CALL                             R1 0 0
        4 RETURN                           R0 0

PROTO_114:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverViewSelector"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_115:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverViewSelector"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_116:
        0 LOADB                            R0 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_117:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+4]
        2 LOADB                            R1 1
        3 SETUPVAL                         R1 0
        4 SETUPVAL                         R0 1
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 FASTCALL2                        MATH_MIN R2 R0 ; [+4]
        9 MOVE                             R3 R0
       10 GETIMPORT                        R1 K2 [math.min]
       12 CALL                             R1 2 1
       13 SETUPVAL                         R1 1
       14 RETURN                           R0 0

PROTO_118:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETIMPORT                        R0 K2 [task.cancel]
        4 GETUPVAL                         R1 0
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K3 ["approaching"]
       11 JUMPIFNOT                        R0 ; [+7]
       12 GETUPVAL                         R0 1
       13 LOADB                            R1 0
       14 SETTABLEKS                       R1 R0 K3 ["approaching"]
       16 GETUPVAL                         R0 2
       17 LOADB                            R1 1
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_119:
        0 JUMPIFNOTEQKN                    R0 K0 [0] ; [+8]
        2 LOADN                            R4 0
        3 JUMPIFNOTLT                      R1 R4 ; [+4]
        5 LOADN                            R4 1
        6 LOADN                            R5 0
        7 RETURN                           R4 2
        8 RETURN                           R2 2
        9 DIV                              R4 R1 R0
       10 LOADN                            R5 0
       11 JUMPIFNOTLT                      R0 R5 ; [+10]
       13 FASTCALL2                        MATH_MAX R2 R4 ; [+5]
       15 MOVE                             R6 R2
       16 MOVE                             R7 R4
       17 GETIMPORT                        R5 K3 [math.max]
       19 CALL                             R5 2 1
       20 MOVE                             R6 R3
       21 RETURN                           R5 2
       22 MOVE                             R5 R2
       23 FASTCALL2                        MATH_MIN R3 R4 ; [+5]
       25 MOVE                             R7 R3
       26 MOVE                             R8 R4
       27 GETIMPORT                        R6 K5 [math.min]
       29 CALL                             R6 2 1
       30 RETURN                           R5 2

PROTO_120:
        0 SUB                              R4 R1 R0
        1 LOADN                            R5 0
        2 LOADN                            R6 1
        3 GETTABLEKS                       R10 R4 K0 ["X"]
        5 MINUS                            R9 R10
        6 GETTABLEKS                       R11 R0 K0 ["X"]
        8 GETTABLEKS                       R12 R2 K0 ["X"]
       10 SUB                              R10 R11 R12
       11 JUMPIFNOTEQKN                    R9 K1 [0] ; [+10]
       13 LOADN                            R13 0
       14 JUMPIFNOTLT                      R10 R13 ; [+4]
       16 LOADN                            R7 1
       17 LOADN                            R8 0
       18 JUMP                             ; [+26]
       19 MOVE                             R7 R5
       20 MOVE                             R8 R6
       21 JUMP                             ; [+23]
       22 DIV                              R13 R10 R9
       23 LOADN                            R14 0
       24 JUMPIFNOTLT                      R9 R14 ; [+11]
       26 FASTCALL2                        MATH_MAX R5 R13 ; [+5]
       28 MOVE                             R15 R5
       29 MOVE                             R16 R13
       30 GETIMPORT                        R14 K4 [math.max]
       32 CALL                             R14 2 1
       33 MOVE                             R7 R14
       34 MOVE                             R8 R6
       35 JUMP                             ; [+9]
       36 MOVE                             R7 R5
       37 FASTCALL2                        MATH_MIN R6 R13 ; [+5]
       39 MOVE                             R15 R6
       40 MOVE                             R16 R13
       41 GETIMPORT                        R14 K6 [math.min]
       43 CALL                             R14 2 1
       44 MOVE                             R8 R14
       45 MOVE                             R5 R7
       46 MOVE                             R6 R8
       47 GETTABLEKS                       R9 R4 K0 ["X"]
       49 GETTABLEKS                       R11 R3 K0 ["X"]
       51 GETTABLEKS                       R12 R0 K0 ["X"]
       53 SUB                              R10 R11 R12
       54 JUMPIFNOTEQKN                    R9 K1 [0] ; [+10]
       56 LOADN                            R13 0
       57 JUMPIFNOTLT                      R10 R13 ; [+4]
       59 LOADN                            R7 1
       60 LOADN                            R8 0
       61 JUMP                             ; [+26]
       62 MOVE                             R7 R5
       63 MOVE                             R8 R6
       64 JUMP                             ; [+23]
       65 DIV                              R13 R10 R9
       66 LOADN                            R14 0
       67 JUMPIFNOTLT                      R9 R14 ; [+11]
       69 FASTCALL2                        MATH_MAX R5 R13 ; [+5]
       71 MOVE                             R15 R5
       72 MOVE                             R16 R13
       73 GETIMPORT                        R14 K4 [math.max]
       75 CALL                             R14 2 1
       76 MOVE                             R7 R14
       77 MOVE                             R8 R6
       78 JUMP                             ; [+9]
       79 MOVE                             R7 R5
       80 FASTCALL2                        MATH_MIN R6 R13 ; [+5]
       82 MOVE                             R15 R6
       83 MOVE                             R16 R13
       84 GETIMPORT                        R14 K6 [math.min]
       86 CALL                             R14 2 1
       87 MOVE                             R8 R14
       88 MOVE                             R5 R7
       89 MOVE                             R6 R8
       90 GETTABLEKS                       R10 R4 K7 ["Y"]
       92 MINUS                            R9 R10
       93 GETTABLEKS                       R11 R0 K7 ["Y"]
       95 GETTABLEKS                       R12 R2 K7 ["Y"]
       97 SUB                              R10 R11 R12
       98 JUMPIFNOTEQKN                    R9 K1 [0] ; [+10]
      100 LOADN                            R13 0
      101 JUMPIFNOTLT                      R10 R13 ; [+4]
      103 LOADN                            R7 1
      104 LOADN                            R8 0
      105 JUMP                             ; [+26]
      106 MOVE                             R7 R5
      107 MOVE                             R8 R6
      108 JUMP                             ; [+23]
      109 DIV                              R13 R10 R9
      110 LOADN                            R14 0
      111 JUMPIFNOTLT                      R9 R14 ; [+11]
      113 FASTCALL2                        MATH_MAX R5 R13 ; [+5]
      115 MOVE                             R15 R5
      116 MOVE                             R16 R13
      117 GETIMPORT                        R14 K4 [math.max]
      119 CALL                             R14 2 1
      120 MOVE                             R7 R14
      121 MOVE                             R8 R6
      122 JUMP                             ; [+9]
      123 MOVE                             R7 R5
      124 FASTCALL2                        MATH_MIN R6 R13 ; [+5]
      126 MOVE                             R15 R6
      127 MOVE                             R16 R13
      128 GETIMPORT                        R14 K6 [math.min]
      130 CALL                             R14 2 1
      131 MOVE                             R8 R14
      132 MOVE                             R5 R7
      133 MOVE                             R6 R8
      134 GETTABLEKS                       R9 R4 K7 ["Y"]
      136 GETTABLEKS                       R11 R3 K7 ["Y"]
      138 GETTABLEKS                       R12 R0 K7 ["Y"]
      140 SUB                              R10 R11 R12
      141 JUMPIFNOTEQKN                    R9 K1 [0] ; [+10]
      143 LOADN                            R13 0
      144 JUMPIFNOTLT                      R10 R13 ; [+4]
      146 LOADN                            R7 1
      147 LOADN                            R8 0
      148 JUMP                             ; [+26]
      149 MOVE                             R7 R5
      150 MOVE                             R8 R6
      151 JUMP                             ; [+23]
      152 DIV                              R13 R10 R9
      153 LOADN                            R14 0
      154 JUMPIFNOTLT                      R9 R14 ; [+11]
      156 FASTCALL2                        MATH_MAX R5 R13 ; [+5]
      158 MOVE                             R15 R5
      159 MOVE                             R16 R13
      160 GETIMPORT                        R14 K4 [math.max]
      162 CALL                             R14 2 1
      163 MOVE                             R7 R14
      164 MOVE                             R8 R6
      165 JUMP                             ; [+9]
      166 MOVE                             R7 R5
      167 FASTCALL2                        MATH_MIN R6 R13 ; [+5]
      169 MOVE                             R15 R6
      170 MOVE                             R16 R13
      171 GETIMPORT                        R14 K6 [math.min]
      173 CALL                             R14 2 1
      174 MOVE                             R8 R14
      175 MOVE                             R5 R7
      176 MOVE                             R6 R8
      177 JUMPIFLE                         R5 R6 ; [+2]
      179 LOADB                            R7 0 +1
      180 LOADB                            R7 1
      181 RETURN                           R7 1

PROTO_121:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K2 [os.clock]
        3 CALL                             R2 0 1
        4 SUB                              R0 R1 R2
        5 LOADN                            R1 0
        6 JUMPIFNOTLT                      R1 R0 ; [+8]
        8 GETIMPORT                        R1 K5 [task.delay]
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 2
       12 CALL                             R1 2 1
       13 SETUPVAL                         R1 1
       14 RETURN                           R0 0
       15 LOADNIL                          R1
       16 SETUPVAL                         R1 1
       17 GETUPVAL                         R1 1
       18 JUMPIFNOT                        R1 ; [+6]
       19 GETIMPORT                        R1 K7 [task.cancel]
       21 GETUPVAL                         R2 1
       22 CALL                             R1 1 0
       23 LOADNIL                          R1
       24 SETUPVAL                         R1 1
       25 GETUPVAL                         R1 3
       26 GETTABLEKS                       R1 R1 K8 ["approaching"]
       28 JUMPIFNOT                        R1 ; [+7]
       29 GETUPVAL                         R1 3
       30 LOADB                            R2 0
       31 SETTABLEKS                       R2 R1 K8 ["approaching"]
       33 GETUPVAL                         R1 4
       34 LOADB                            R2 1
       35 CALL                             R1 1 0
       36 RETURN                           R0 0

PROTO_122:
        0 ADDK                             R1 R0 K0 [0.25]
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+1]
        4 RETURN                           R0 0
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 GETIMPORT                        R2 K3 [task.delay]
       13 LOADK                            R3 K0 [0.25]
       14 MOVE                             R4 R1
       15 CALL                             R2 2 1
       16 SETUPVAL                         R2 1
       17 RETURN                           R0 0

PROTO_123:
        0 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        2 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseMovement]
        4 JUMPIFNOTEQ                      R1 R2 ; [+5]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K4 ["Enabled"]
        9 JUMPIF                           R1 ; [+1]
       10 RETURN                           R0 0
       11 GETIMPORT                        R1 K7 [os.clock]
       13 CALL                             R1 0 1
       14 GETUPVAL                         R3 1
       15 NAMECALL                         R3 R3 K8 ["GetMouseLocation"]
       17 CALL                             R3 1 1
       18 GETUPVAL                         R4 2
       19 NAMECALL                         R4 R4 K9 ["GetGuiInset"]
       21 CALL                             R4 1 1
       22 SUB                              R2 R3 R4
       23 GETUPVAL                         R4 3
       24 DUPTABLE                         R5 K12 [{"position", "time"}]
       25 SETTABLEKS                       R2 R5 K10 ["position"]
       27 SETTABLEKS                       R1 R5 K11 ["time"]
       29 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       31 GETIMPORT                        R3 K15 [table.insert]
       33 CALL                             R3 2 0
       34 GETUPVAL                         R4 3
       35 LENGTH                           R3 R4
       36 LOADN                            R4 1
       37 JUMPIFNOTLT                      R4 R3 ; [+15]
       39 GETUPVAL                         R5 3
       40 GETTABLEN                        R4 R5 1
       41 GETTABLEKS                       R4 R4 K11 ["time"]
       43 SUB                              R3 R1 R4
       44 LOADK                            R4 K16 [0.1]
       45 JUMPIFNOTLT                      R4 R3 ; [+7]
       47 GETIMPORT                        R3 K18 [table.remove]
       49 GETUPVAL                         R4 3
       50 LOADN                            R5 1
       51 CALL                             R3 2 0
       52 JUMPBACK                         ; [-19]
       53 GETUPVAL                         R5 3
       54 GETTABLEN                        R4 R5 1
       55 GETTABLEKS                       R4 R4 K11 ["time"]
       57 SUB                              R3 R1 R4
       58 LOADN                            R4 0
       59 JUMPIFNOTLE                      R3 R4 ; [+2]
       61 RETURN                           R0 0
       62 GETUPVAL                         R7 3
       63 GETTABLEN                        R6 R7 1
       64 GETTABLEKS                       R6 R6 K10 ["position"]
       66 SUB                              R5 R2 R6
       67 DIV                              R4 R5 R3
       68 GETUPVAL                         R6 4
       69 GETTABLEKS                       R6 R6 K19 ["AbsolutePosition"]
       71 GETIMPORT                        R7 K22 [Vector2.new]
       73 GETUPVAL                         R8 5
       74 GETTABLEKS                       R8 R8 K23 ["Left"]
       76 GETUPVAL                         R9 5
       77 GETTABLEKS                       R9 R9 K24 ["Top"]
       79 CALL                             R7 2 1
       80 SUB                              R5 R6 R7
       81 GETUPVAL                         R8 4
       82 GETTABLEKS                       R8 R8 K19 ["AbsolutePosition"]
       84 GETUPVAL                         R9 4
       85 GETTABLEKS                       R9 R9 K25 ["AbsoluteSize"]
       87 ADD                              R7 R8 R9
       88 GETIMPORT                        R8 K22 [Vector2.new]
       90 GETUPVAL                         R9 5
       91 GETTABLEKS                       R9 R9 K26 ["Right"]
       93 GETUPVAL                         R10 5
       94 GETTABLEKS                       R10 R10 K27 ["Bottom"]
       96 CALL                             R8 2 1
       97 ADD                              R6 R7 R8
       98 GETIMPORT                        R7 K22 [Vector2.new]
      100 GETTABLEKS                       R9 R2 K28 ["X"]
      102 GETTABLEKS                       R10 R5 K28 ["X"]
      104 GETTABLEKS                       R11 R6 K28 ["X"]
      106 FASTCALL                         MATH_CLAMP ; [+2]
      107 GETIMPORT                        R8 K31 [math.clamp]
      109 CALL                             R8 3 1
      110 GETTABLEKS                       R10 R2 K32 ["Y"]
      112 GETTABLEKS                       R11 R5 K32 ["Y"]
      114 GETTABLEKS                       R12 R6 K32 ["Y"]
      116 FASTCALL                         MATH_CLAMP ; [+2]
      117 GETIMPORT                        R9 K31 [math.clamp]
      119 CALL                             R9 3 1
      120 CALL                             R7 2 1
      121 SUB                              R8 R2 R7
      122 GETTABLEKS                       R8 R8 K33 ["Magnitude"]
      124 GETTABLEKS                       R9 R4 K33 ["Magnitude"]
      126 JUMPIFNOTEQKN                    R8 K34 [0] ; [+17]
      128 GETUPVAL                         R10 6
      129 JUMPIF                           R10 ; [+5]
      130 LOADB                            R10 1
      131 SETUPVAL                         R10 6
      132 LOADN                            R10 0
      133 SETUPVAL                         R10 7
      134 JUMP                             ; [+19]
      135 GETUPVAL                         R11 7
      136 FASTCALL2K                       MATH_MIN R11 K34 ; [+4]
      138 LOADK                            R12 K34 [0]
      139 GETIMPORT                        R10 K36 [math.min]
      141 CALL                             R10 2 1
      142 SETUPVAL                         R10 7
      143 JUMP                             ; [+10]
      144 GETUPVAL                         R10 6
      145 JUMPIFNOT                        R10 ; [+8]
      146 GETUPVAL                         R11 7
      147 FASTCALL2                        MATH_MIN R11 R8 ; [+4]
      149 MOVE                             R12 R8
      150 GETIMPORT                        R10 K36 [math.min]
      152 CALL                             R10 2 1
      153 SETUPVAL                         R10 7
      154 LOADB                            R10 0
      155 LOADN                            R11 120
      156 JUMPIFNOTLE                      R8 R11 ; [+19]
      158 LOADB                            R10 0
      159 LOADN                            R11 20
      160 JUMPIFNOTLE                      R11 R9 ; [+15]
      162 LOADB                            R10 0
      163 MULK                             R11 R9 K37 [0.8]
      164 JUMPIFNOTLE                      R8 R11 ; [+11]
      166 GETUPVAL                         R10 8
      167 MOVE                             R11 R2
      168 GETTABLEKS                       R15 R4 K40 ["Unit"]
      170 MULK                             R14 R15 K39 [2]
      171 MULK                             R13 R14 K38 [120]
      172 ADD                              R12 R2 R13
      173 MOVE                             R13 R5
      174 MOVE                             R14 R6
      175 CALL                             R10 4 1
      176 JUMPIF                           R10 ; [+94]
      177 GETUPVAL                         R11 9
      178 JUMPIFNOT                        R11 ; [+6]
      179 GETIMPORT                        R11 K43 [task.cancel]
      181 GETUPVAL                         R12 9
      182 CALL                             R11 1 0
      183 LOADNIL                          R11
      184 SETUPVAL                         R11 9
      185 GETUPVAL                         R11 10
      186 GETTABLEKS                       R11 R11 K44 ["approaching"]
      188 JUMPIFNOT                        R11 ; [+7]
      189 GETUPVAL                         R11 10
      190 LOADB                            R12 0
      191 SETTABLEKS                       R12 R11 K44 ["approaching"]
      193 GETUPVAL                         R11 11
      194 LOADB                            R12 1
      195 CALL                             R11 1 0
      196 GETUPVAL                         R11 6
      197 JUMPIFNOT                        R11 ; [+23]
      198 LOADB                            R11 0
      199 GETUPVAL                         R13 7
      200 SUB                              R12 R8 R13
      201 LOADN                            R13 80
      202 JUMPIFNOTLE                      R13 R12 ; [+18]
      204 LOADB                            R11 0
      205 LOADN                            R12 20
      206 JUMPIFNOTLE                      R12 R9 ; [+14]
      208 GETTABLEKS                       R12 R4 K40 ["Unit"]
      210 SUB                              R14 R2 R7
      211 GETTABLEKS                       R14 R14 K40 ["Unit"]
      213 NAMECALL                         R12 R12 K45 ["Dot"]
      215 CALL                             R12 2 1
      216 LOADK                            R13 K46 [0.7]
      217 JUMPIFLE                         R13 R12 ; [+2]
      219 LOADB                            R11 0 +1
      220 LOADB                            R11 1
      221 JUMPIFNOT                        R11 ; [+48]
      222 GETUPVAL                         R12 10
      223 GETTABLEKS                       R12 R12 K47 ["mouseOverViewSelector"]
      225 JUMPIF                           R12 ; [+28]
      226 GETUPVAL                         R12 10
      227 GETTABLEKS                       R12 R12 K48 ["mouseOverSlider"]
      229 JUMPIF                           R12 ; [+24]
      230 GETUPVAL                         R12 10
      231 GETTABLEKS                       R12 R12 K49 ["isDraggingSlider"]
      233 JUMPIF                           R12 ; [+20]
      234 LOADB                            R12 1
      235 GETIMPORT                        R13 K51 [next]
      237 GETUPVAL                         R14 10
      238 GETTABLEKS                       R14 R14 K52 ["hoveredNavButtons"]
      240 CALL                             R13 1 1
      241 JUMPIFNOTEQKNIL                  R13 ; [+12]
      243 GETUPVAL                         R12 10
      244 GETTABLEKS                       R12 R12 K53 ["menuOpen"]
      246 JUMPIF                           R12 ; [+7]
      247 GETUPVAL                         R12 10
      248 GETTABLEKS                       R12 R12 K54 ["editingSpeed"]
      250 JUMPIF                           R12 ; [+3]
      251 GETUPVAL                         R12 10
      252 GETTABLEKS                       R12 R12 K44 ["approaching"]
      254 JUMPIFNOT                        R12 ; [+1]
      255 RETURN                           R0 0
      256 GETUPVAL                         R12 12
      257 JUMPIFNOT                        R12 ; [+6]
      258 GETIMPORT                        R12 K43 [task.cancel]
      260 GETUPVAL                         R13 12
      261 CALL                             R12 1 0
      262 LOADNIL                          R12
      263 SETUPVAL                         R12 12
      264 GETUPVAL                         R12 13
      265 GETTABLEKS                       R12 R12 K55 ["hide"]
      267 CALL                             R12 0 0
      268 GETUPVAL                         R12 14
      269 CALL                             R12 0 0
      270 RETURN                           R0 0
      271 GETUPVAL                         R11 6
      272 JUMPIF                           R11 ; [+4]
      273 LOADB                            R11 1
      274 SETUPVAL                         R11 6
      275 SETUPVAL                         R8 7
      276 JUMP                             ; [+8]
      277 GETUPVAL                         R12 7
      278 FASTCALL2                        MATH_MIN R12 R8 ; [+4]
      280 MOVE                             R13 R8
      281 GETIMPORT                        R11 K36 [math.min]
      283 CALL                             R11 2 1
      284 SETUPVAL                         R11 7
      285 ADDK                             R11 R1 K56 [0.25]
      286 SETUPVAL                         R11 15
      287 GETUPVAL                         R11 9
      288 JUMPIFNOT                        R11 ; [+1]
      289 JUMP                             ; [+12]
      290 NEWCLOSURE                       R11 P0
      291 CAPTURE                          UPVAL U15
      292 CAPTURE                          UPVAL U9
      293 CAPTURE                          VAL R11
      294 CAPTURE                          UPVAL U10
      295 CAPTURE                          UPVAL U11
      296 GETIMPORT                        R12 K58 [task.delay]
      298 LOADK                            R13 K56 [0.25]
      299 MOVE                             R14 R11
      300 CALL                             R12 2 1
      301 SETUPVAL                         R12 9
      302 GETUPVAL                         R11 10
      303 GETTABLEKS                       R11 R11 K44 ["approaching"]
      305 JUMPIF                           R11 ; [+7]
      306 GETUPVAL                         R11 10
      307 LOADB                            R12 1
      308 SETTABLEKS                       R12 R11 K44 ["approaching"]
      310 GETUPVAL                         R11 11
      311 LOADB                            R12 1
      312 CALL                             R11 1 0
      313 RETURN                           R0 0

PROTO_124:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverViewSelector"]
        4 GETUPVAL                         R0 0
        5 LOADB                            R1 0
        6 SETTABLEKS                       R1 R0 K1 ["mouseOverSlider"]
        8 GETIMPORT                        R0 K4 [table.clear]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["hoveredNavButtons"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 1
       15 JUMPIFNOT                        R0 ; [+6]
       16 GETIMPORT                        R0 K8 [task.cancel]
       18 GETUPVAL                         R1 1
       19 CALL                             R0 1 0
       20 LOADNIL                          R0
       21 SETUPVAL                         R0 1
       22 GETUPVAL                         R0 0
       23 LOADB                            R1 0
       24 SETTABLEKS                       R1 R0 K9 ["approaching"]
       26 GETIMPORT                        R0 K4 [table.clear]
       28 GETUPVAL                         R1 2
       29 CALL                             R0 1 0
       30 GETUPVAL                         R0 0
       31 GETTABLEKS                       R0 R0 K1 ["mouseOverSlider"]
       33 JUMPIF                           R0 ; [+7]
       34 GETUPVAL                         R0 0
       35 GETTABLEKS                       R0 R0 K10 ["isDraggingSlider"]
       37 JUMPIF                           R0 ; [+3]
       38 GETUPVAL                         R0 0
       39 GETTABLEKS                       R0 R0 K11 ["editingSpeed"]
       41 GETUPVAL                         R1 3
       42 JUMPIFNOT                        R0 ; [+2]
       43 LOADK                            R2 K12 [0.1]
       44 JUMP                             ; [+1]
       45 LOADN                            R2 1
       46 SETTABLEKS                       R2 R1 K13 ["Transparency"]
       48 GETUPVAL                         R0 4
       49 JUMPIFNOT                        R0 ; [+49]
       50 GETUPVAL                         R0 0
       51 GETTABLEKS                       R0 R0 K0 ["mouseOverViewSelector"]
       53 JUMPIF                           R0 ; [+28]
       54 GETUPVAL                         R0 0
       55 GETTABLEKS                       R0 R0 K1 ["mouseOverSlider"]
       57 JUMPIF                           R0 ; [+24]
       58 GETUPVAL                         R0 0
       59 GETTABLEKS                       R0 R0 K10 ["isDraggingSlider"]
       61 JUMPIF                           R0 ; [+20]
       62 LOADB                            R0 1
       63 GETIMPORT                        R1 K15 [next]
       65 GETUPVAL                         R2 0
       66 GETTABLEKS                       R2 R2 K5 ["hoveredNavButtons"]
       68 CALL                             R1 1 1
       69 JUMPIFNOTEQKNIL                  R1 ; [+12]
       71 GETUPVAL                         R0 0
       72 GETTABLEKS                       R0 R0 K16 ["menuOpen"]
       74 JUMPIF                           R0 ; [+7]
       75 GETUPVAL                         R0 0
       76 GETTABLEKS                       R0 R0 K11 ["editingSpeed"]
       78 JUMPIF                           R0 ; [+3]
       79 GETUPVAL                         R0 0
       80 GETTABLEKS                       R0 R0 K9 ["approaching"]
       82 JUMPIFNOT                        R0 ; [+1]
       83 RETURN                           R0 0
       84 GETUPVAL                         R0 5
       85 JUMPIFNOT                        R0 ; [+6]
       86 GETIMPORT                        R0 K8 [task.cancel]
       88 GETUPVAL                         R1 5
       89 CALL                             R0 1 0
       90 LOADNIL                          R0
       91 SETUPVAL                         R0 5
       92 GETUPVAL                         R0 6
       93 GETTABLEKS                       R0 R0 K17 ["hide"]
       95 CALL                             R0 0 0
       96 GETUPVAL                         R0 7
       97 CALL                             R0 0 0
       98 RETURN                           R0 0
       99 GETUPVAL                         R0 5
      100 JUMPIF                           R0 ; [+2]
      101 GETUPVAL                         R0 8
      102 CALL                             R0 0 0
      103 RETURN                           R0 0

PROTO_125:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverSlider"]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 SETTABLEKS                       R1 R0 K1 ["Visible"]
        8 GETUPVAL                         R0 2
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_126:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverSlider"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_127:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["IsFocused"]
        7 CALL                             R0 1 1
        8 JUMPIF                           R0 ; [+2]
        9 GETUPVAL                         R0 2
       10 CALL                             R0 0 0
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 3
       13 LOADB                            R1 1
       14 SETTABLEKS                       R1 R0 K1 ["isDraggingSlider"]
       16 GETUPVAL                         R0 4
       17 CALL                             R0 0 0
       18 GETIMPORT                        R0 K3 [settings]
       20 CALL                             R0 0 1
       21 GETTABLEKS                       R0 R0 K4 ["Studio"]
       23 GETUPVAL                         R2 5
       24 NAMECALL                         R2 R2 K5 ["GetMouseLocation"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R2 R2 K6 ["X"]
       29 GETUPVAL                         R4 6
       30 GETTABLEKS                       R4 R4 K8 ["AbsolutePosition"]
       32 GETTABLEKS                       R4 R4 K6 ["X"]
       34 ADDK                             R3 R4 K7 [10]
       35 GETUPVAL                         R5 6
       36 GETTABLEKS                       R5 R5 K8 ["AbsolutePosition"]
       38 GETTABLEKS                       R5 R5 K6 ["X"]
       40 GETUPVAL                         R6 7
       41 ADD                              R4 R5 R6
       42 SUB                              R7 R2 R3
       43 SUB                              R8 R4 R3
       44 DIV                              R6 R7 R8
       45 LOADN                            R7 0
       46 LOADN                            R8 1
       47 FASTCALL                         MATH_CLAMP ; [+2]
       48 GETIMPORT                        R5 K11 [math.clamp]
       50 CALL                             R5 3 1
       51 LOADK                            R8 K12 [0.1]
       52 GETUPVAL                         R9 8
       53 FASTCALL2K                       MATH_POW R5 K13 ; [+5]
       55 MOVE                             R11 R5
       56 LOADK                            R12 K13 [2.2]
       57 GETIMPORT                        R10 K15 [math.pow]
       59 CALL                             R10 2 1
       60 FASTCALL                         MATH_LERP ; [+2]
       61 GETIMPORT                        R7 K17 [math.lerp]
       63 CALL                             R7 3 1
       64 LOADK                            R8 K12 [0.1]
       65 GETUPVAL                         R9 8
       66 FASTCALL                         MATH_CLAMP ; [+2]
       67 GETIMPORT                        R6 K11 [math.clamp]
       69 CALL                             R6 3 1
       70 MOVE                             R1 R6
       71 SETTABLEKS                       R1 R0 K18 ["Camera Speed"]
       73 GETUPVAL                         R0 9
       74 GETTABLEKS                       R0 R0 K19 ["RenderStepped"]
       76 NAMECALL                         R0 R0 K20 ["Wait"]
       78 CALL                             R0 1 0
       79 GETUPVAL                         R0 5
       80 GETIMPORT                        R2 K24 [Enum.UserInputType.MouseButton1]
       82 NAMECALL                         R0 R0 K25 ["IsMouseButtonPressed"]
       84 CALL                             R0 2 1
       85 JUMPIFNOT                        R0 ; [+1]
       86 JUMPBACK                         ; [-69]
       87 GETUPVAL                         R0 3
       88 LOADB                            R1 0
       89 SETTABLEKS                       R1 R0 K1 ["isDraggingSlider"]
       91 GETUPVAL                         R0 4
       92 CALL                             R0 0 0
       93 RETURN                           R0 0

PROTO_128:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+95]
        2 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
        4 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseWheel]
        6 JUMPIFNOTEQ                      R1 R2 ; [+167]
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K4 ["editingSpeed"]
       11 JUMPIF                           R1 ; [+162]
       12 GETUPVAL                         R2 0
       13 JUMPIFNOT                        R2 ; [+9]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K5 ["CameraNavigationModel"]
       17 GETIMPORT                        R4 K7 [Enum.CameraNavigationModel.IndustryCompatible]
       19 JUMPIFEQ                         R3 R4 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 JUMPIFNOT                        R2 ; [+2]
       24 LOADK                            R1 K8 ["Camera Orbit Speed"]
       25 JUMP                             ; [+1]
       26 LOADK                            R1 K9 ["Camera Speed"]
       27 GETUPVAL                         R4 2
       28 GETTABLE                         R3 R4 R1
       29 SUBK                             R6 R3 K10 [0.1]
       30 GETUPVAL                         R8 3
       31 SUBK                             R7 R8 K10 [0.1]
       32 DIV                              R5 R6 R7
       33 LOADN                            R6 0
       34 LOADN                            R7 1
       35 FASTCALL                         MATH_CLAMP ; [+2]
       36 GETIMPORT                        R4 K13 [math.clamp]
       38 CALL                             R4 3 1
       39 LOADN                            R7 10
       40 GETUPVAL                         R8 4
       41 FASTCALL2K                       MATH_POW R4 K14 ; [+5]
       43 MOVE                             R10 R4
       44 LOADK                            R11 K14 [0.45454545454545453]
       45 GETIMPORT                        R9 K16 [math.pow]
       47 CALL                             R9 2 1
       48 FASTCALL                         MATH_LERP ; [+2]
       49 GETIMPORT                        R6 K18 [math.lerp]
       51 CALL                             R6 3 1
       52 LOADN                            R7 10
       53 GETUPVAL                         R8 4
       54 FASTCALL                         MATH_CLAMP ; [+2]
       55 GETIMPORT                        R5 K13 [math.clamp]
       57 CALL                             R5 3 1
       58 MOVE                             R2 R5
       59 GETTABLEKS                       R5 R0 K20 ["Position"]
       61 GETTABLEKS                       R5 R5 K21 ["Z"]
       63 MULK                             R4 R5 K19 [3]
       64 ADD                              R3 R2 R4
       65 SUBK                             R6 R3 K22 [10]
       66 GETUPVAL                         R8 4
       67 SUBK                             R7 R8 K22 [10]
       68 DIV                              R5 R6 R7
       69 LOADN                            R6 0
       70 LOADN                            R7 1
       71 FASTCALL                         MATH_CLAMP ; [+2]
       72 GETIMPORT                        R4 K13 [math.clamp]
       74 CALL                             R4 3 1
       75 GETUPVAL                         R5 2
       76 LOADK                            R8 K10 [0.1]
       77 GETUPVAL                         R9 3
       78 FASTCALL2K                       MATH_POW R4 K23 ; [+5]
       80 MOVE                             R11 R4
       81 LOADK                            R12 K23 [2.2]
       82 GETIMPORT                        R10 K16 [math.pow]
       84 CALL                             R10 2 1
       85 FASTCALL                         MATH_LERP ; [+2]
       86 GETIMPORT                        R7 K18 [math.lerp]
       88 CALL                             R7 3 1
       89 LOADK                            R8 K10 [0.1]
       90 GETUPVAL                         R9 3
       91 FASTCALL                         MATH_CLAMP ; [+2]
       92 GETIMPORT                        R6 K13 [math.clamp]
       94 CALL                             R6 3 1
       95 SETTABLE                         R6 R5 R1
       96 RETURN                           R0 0
       97 GETTABLEKS                       R1 R0 K0 ["UserInputType"]
       99 GETIMPORT                        R2 K3 [Enum.UserInputType.MouseWheel]
      101 JUMPIFNOTEQ                      R1 R2 ; [+72]
      103 GETUPVAL                         R3 2
      104 GETTABLEKS                       R2 R3 K9 ["Camera Speed"]
      106 SUBK                             R5 R2 K10 [0.1]
      107 GETUPVAL                         R7 3
      108 SUBK                             R6 R7 K10 [0.1]
      109 DIV                              R4 R5 R6
      110 LOADN                            R5 0
      111 LOADN                            R6 1
      112 FASTCALL                         MATH_CLAMP ; [+2]
      113 GETIMPORT                        R3 K13 [math.clamp]
      115 CALL                             R3 3 1
      116 LOADN                            R6 10
      117 GETUPVAL                         R7 4
      118 FASTCALL2K                       MATH_POW R3 K14 ; [+5]
      120 MOVE                             R9 R3
      121 LOADK                            R10 K14 [0.45454545454545453]
      122 GETIMPORT                        R8 K16 [math.pow]
      124 CALL                             R8 2 1
      125 FASTCALL                         MATH_LERP ; [+2]
      126 GETIMPORT                        R5 K18 [math.lerp]
      128 CALL                             R5 3 1
      129 LOADN                            R6 10
      130 GETUPVAL                         R7 4
      131 FASTCALL                         MATH_CLAMP ; [+2]
      132 GETIMPORT                        R4 K13 [math.clamp]
      134 CALL                             R4 3 1
      135 MOVE                             R1 R4
      136 GETTABLEKS                       R4 R0 K20 ["Position"]
      138 GETTABLEKS                       R4 R4 K21 ["Z"]
      140 MULK                             R3 R4 K19 [3]
      141 ADD                              R2 R1 R3
      142 SUBK                             R5 R2 K22 [10]
      143 GETUPVAL                         R7 4
      144 SUBK                             R6 R7 K22 [10]
      145 DIV                              R4 R5 R6
      146 LOADN                            R5 0
      147 LOADN                            R6 1
      148 FASTCALL                         MATH_CLAMP ; [+2]
      149 GETIMPORT                        R3 K13 [math.clamp]
      151 CALL                             R3 3 1
      152 GETUPVAL                         R4 2
      153 LOADK                            R7 K10 [0.1]
      154 GETUPVAL                         R8 3
      155 FASTCALL2K                       MATH_POW R3 K23 ; [+5]
      157 MOVE                             R10 R3
      158 LOADK                            R11 K23 [2.2]
      159 GETIMPORT                        R9 K16 [math.pow]
      161 CALL                             R9 2 1
      162 FASTCALL                         MATH_LERP ; [+2]
      163 GETIMPORT                        R6 K18 [math.lerp]
      165 CALL                             R6 3 1
      166 LOADK                            R7 K10 [0.1]
      167 GETUPVAL                         R8 3
      168 FASTCALL                         MATH_CLAMP ; [+2]
      169 GETIMPORT                        R5 K13 [math.clamp]
      171 CALL                             R5 3 1
      172 SETTABLEKS                       R5 R4 K9 ["Camera Speed"]
      174 RETURN                           R0 0

PROTO_129:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hoveredNavButtons"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 1
        5 SETTABLE                         R2 R0 R1
        6 GETUPVAL                         R0 2
        7 LOADB                            R1 0
        8 SETTABLEKS                       R1 R0 K1 ["Visible"]
       10 GETUPVAL                         R0 3
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_130:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["hoveredNavButtons"]
        3 GETUPVAL                         R1 1
        4 LOADNIL                          R2
        5 SETTABLE                         R2 R0 R1
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 3
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_131:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["refresh"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_132:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["refreshLock"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_133:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverNavModel"]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 SETTABLEKS                       R1 R0 K1 ["Visible"]
        8 GETUPVAL                         R0 2
        9 CALL                             R0 0 0
       10 RETURN                           R0 0

PROTO_134:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 SETTABLEKS                       R1 R0 K0 ["mouseOverNavModel"]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_135:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CameraNavigationModel"]
        3 GETIMPORT                        R1 K3 [Enum.CameraNavigationModel.Roblox]
        5 JUMPIFNOTEQ                      R0 R1 ; [+7]
        7 GETUPVAL                         R1 0
        8 GETIMPORT                        R2 K5 [Enum.CameraNavigationModel.IndustryCompatible]
       10 SETTABLEKS                       R2 R1 K0 ["CameraNavigationModel"]
       12 RETURN                           R0 0
       13 GETUPVAL                         R1 0
       14 GETIMPORT                        R2 K3 [Enum.CameraNavigationModel.Roblox]
       16 SETTABLEKS                       R2 R1 K0 ["CameraNavigationModel"]
       18 RETURN                           R0 0

PROTO_136:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["ViewSelectorWaitUntilRender"]
       10 LOADB                            R4 0
       11 NAMECALL                         R1 R1 K5 ["DefineFastFlag"]
       13 CALL                             R1 3 1
       14 JUMPIFNOT                        R1 ; [+5]
       15 GETTABLEKS                       R1 R0 K6 ["RenderStepped"]
       17 NAMECALL                         R1 R1 K7 ["Wait"]
       19 CALL                             R1 1 0
       20 GETIMPORT                        R1 K1 [game]
       22 LOADK                            R3 K8 ["ViewSelectorEmbedViewCubeModel"]
       23 LOADB                            R4 0
       24 NAMECALL                         R1 R1 K5 ["DefineFastFlag"]
       26 CALL                             R1 3 1
       27 GETIMPORT                        R2 K1 [game]
       29 LOADK                            R4 K9 ["NewCameraControls_StudioCameraUI"]
       30 NAMECALL                         R2 R2 K10 ["GetEngineFeature"]
       32 CALL                             R2 2 1
       33 JUMPIFNOT                        R2 ; [+1]
       34 RETURN                           R0 0
       35 GETIMPORT                        R2 K1 [game]
       37 LOADK                            R4 K11 ["GuiService"]
       38 NAMECALL                         R2 R2 K3 ["GetService"]
       40 CALL                             R2 2 1
       41 GETIMPORT                        R3 K1 [game]
       43 LOADK                            R5 K12 ["CoreGui"]
       44 NAMECALL                         R3 R3 K3 ["GetService"]
       46 CALL                             R3 2 1
       47 GETIMPORT                        R4 K1 [game]
       49 LOADK                            R6 K13 ["ContentProvider"]
       50 NAMECALL                         R4 R4 K3 ["GetService"]
       52 CALL                             R4 2 1
       53 GETIMPORT                        R5 K1 [game]
       55 LOADK                            R7 K14 ["UserInputService"]
       56 NAMECALL                         R5 R5 K3 ["GetService"]
       58 CALL                             R5 2 1
       59 GETIMPORT                        R6 K1 [game]
       61 LOADK                            R8 K15 ["InsertService"]
       62 NAMECALL                         R6 R6 K3 ["GetService"]
       64 CALL                             R6 2 1
       65 GETIMPORT                        R7 K1 [game]
       67 LOADK                            R9 K16 ["StudioService"]
       68 NAMECALL                         R7 R7 K3 ["GetService"]
       70 CALL                             R7 2 1
       71 GETIMPORT                        R8 K1 [game]
       73 LOADK                            R10 K17 ["TweenService"]
       74 NAMECALL                         R8 R8 K3 ["GetService"]
       76 CALL                             R8 2 1
       77 GETIMPORT                        R9 K1 [game]
       79 LOADK                            R11 K18 ["MouseService"]
       80 NAMECALL                         R9 R9 K3 ["GetService"]
       82 CALL                             R9 2 1
       83 GETIMPORT                        R10 K20 [settings]
       85 CALL                             R10 0 1
       86 GETTABLEKS                       R10 R10 K21 ["Studio"]
       88 GETIMPORT                        R12 K1 [game]
       90 LOADK                            R14 K22 ["NewCameraControls"]
       91 NAMECALL                         R12 R12 K10 ["GetEngineFeature"]
       93 CALL                             R12 2 1
       94 JUMPIFNOT                        R12 ; [+9]
       95 GETIMPORT                        R12 K1 [game]
       97 LOADK                            R14 K23 ["NewCameraControls_AxisCameraUpdate"]
       98 NAMECALL                         R12 R12 K10 ["GetEngineFeature"]
      100 CALL                             R12 2 1
      101 JUMPIFNOT                        R12 ; [+2]
      102 LOADK                            R11 K24 ["ViewSelector_Active_WithControls"]
      103 JUMP                             ; [+1]
      104 LOADK                            R11 K25 ["ViewSelector_Active"]
      105 GETIMPORT                        R12 K27 [plugin]
      107 LOADK                            R14 K28 ["ViewSelector"]
      108 NAMECALL                         R12 R12 K29 ["CreateToolbar"]
      110 CALL                             R12 2 1
      111 LOADK                            R15 K28 ["ViewSelector"]
      112 LOADK                            R16 K30 ["Show View Selector"]
      113 LOADK                            R17 K31 [""]
      114 NAMECALL                         R13 R12 K32 ["CreateButton"]
      116 CALL                             R13 4 1
      117 LOADB                            R14 0
      118 SETTABLEKS                       R14 R13 K33 ["ClickableWhenViewportHidden"]
      120 LOADNIL                          R14
      121 LOADNIL                          R15
      122 LOADNIL                          R16
      123 LOADNIL                          R17
      124 LOADNIL                          R18
      125 LOADNIL                          R19
      126 LOADNIL                          R20
      127 LOADNIL                          R21
      128 LOADNIL                          R22
      129 LOADNIL                          R23
      130 LOADNIL                          R24
      131 LOADNIL                          R25
      132 LOADNIL                          R26
      133 LOADNIL                          R27
      134 LOADNIL                          R28
      135 LOADNIL                          R29
      136 LOADNIL                          R30
      137 LOADNIL                          R31
      138 LOADNIL                          R32
      139 LOADNIL                          R33
      140 LOADNIL                          R34
      141 LOADNIL                          R35
      142 LOADNIL                          R36
      143 LOADNIL                          R37
      144 LOADNIL                          R38
      145 NEWTABLE                         R39 0 0
      147 NEWTABLE                         R40 2 0
      149 NEWTABLE                         R41 0 0
      151 SETTABLEKS                       R41 R40 K34 ["Normal"]
      153 NEWTABLE                         R41 0 0
      155 SETTABLEKS                       R41 R40 K35 ["Hover"]
      157 DUPCLOSURE                       R41 K36 [PROTO_0]
      158 GETIMPORT                        R42 K1 [game]
      160 LOADK                            R44 K37 ["NewCameraControls_AxisCamera"]
      161 NAMECALL                         R42 R42 K10 ["GetEngineFeature"]
      163 CALL                             R42 2 1
      164 GETIMPORT                        R43 K1 [game]
      166 LOADK                            R45 K23 ["NewCameraControls_AxisCameraUpdate"]
      167 NAMECALL                         R43 R43 K10 ["GetEngineFeature"]
      169 CALL                             R43 2 1
      170 GETIMPORT                        R44 K1 [game]
      172 LOADK                            R46 K38 ["SupportOrthoCameraApi"]
      173 NAMECALL                         R44 R44 K10 ["GetEngineFeature"]
      175 CALL                             R44 2 1
      176 DUPCLOSURE                       R45 K39 [PROTO_1]
      177 CAPTURE                          VAL R42
      178 CAPTURE                          VAL R44
      179 DUPCLOSURE                       R46 K40 [PROTO_2]
      180 DUPCLOSURE                       R47 K41 [PROTO_3]
      181 DUPTABLE                         R48 K66 [{["Size_100"], ["Size_150"], ["Size_200"], ["ControlHeight"], ["IconSize"], ["RadiusSmall"], ["RadiusMedium"], ["RadiusCircle"], ["TooltipMaxWidth"], ["TooltipArrowSize"], ["TitleFont"], ["BodyFont"], ["TextSize"], ["LineHeight"] = 1.2, ["ControlTransparency"] = 0.92, ["SelectedTransparency"] = 0.84, ["HoverTransparency"] = 0.92, ["HoveredControlTransparency"] = 0.8464, ["SelectedControlTransparency"] = 0.7728}]
      182 LOADN                            R49 4
      183 SETTABLEKS                       R49 R48 K42 ["Size_100"]
      185 LOADN                            R49 6
      186 SETTABLEKS                       R49 R48 K43 ["Size_150"]
      188 LOADN                            R49 7
      189 SETTABLEKS                       R49 R48 K44 ["Size_200"]
      191 LOADN                            R50 22
      192 ADDK                             R49 R50 K67 [4]
      193 SETTABLEKS                       R49 R48 K45 ["ControlHeight"]
      195 LOADN                            R49 15
      196 SETTABLEKS                       R49 R48 K46 ["IconSize"]
      198 GETIMPORT                        R49 K70 [UDim.new]
      200 LOADN                            R50 0
      201 LOADN                            R51 4
      202 CALL                             R49 2 1
      203 SETTABLEKS                       R49 R48 K47 ["RadiusSmall"]
      205 GETIMPORT                        R49 K70 [UDim.new]
      207 LOADN                            R50 0
      208 LOADN                            R51 7
      209 CALL                             R49 2 1
      210 SETTABLEKS                       R49 R48 K48 ["RadiusMedium"]
      212 GETIMPORT                        R49 K70 [UDim.new]
      214 LOADK                            R50 K71 [0.5]
      215 LOADN                            R51 0
      216 CALL                             R49 2 1
      217 SETTABLEKS                       R49 R48 K49 ["RadiusCircle"]
      219 LOADN                            R49 257
      220 SETTABLEKS                       R49 R48 K50 ["TooltipMaxWidth"]
      222 LOADN                            R49 7
      223 SETTABLEKS                       R49 R48 K51 ["TooltipArrowSize"]
      225 GETIMPORT                        R49 K74 [Font.fromEnum]
      227 GETIMPORT                        R50 K77 [Enum.Font.BuilderSansMedium]
      229 CALL                             R49 1 1
      230 SETTABLEKS                       R49 R48 K52 ["TitleFont"]
      232 GETIMPORT                        R49 K74 [Font.fromEnum]
      234 GETIMPORT                        R50 K79 [Enum.Font.BuilderSans]
      236 CALL                             R49 1 1
      237 SETTABLEKS                       R49 R48 K53 ["BodyFont"]
      239 LOADN                            R49 14
      240 SETTABLEKS                       R49 R48 K54 ["TextSize"]
      242 DUPTABLE                         R49 K82 [{"Dark", "Light"}]
      243 DUPTABLE                         R50 K90 [{"Shift", "ContentDefault", "ContentEmphasis", "Surface_200", "InverseSurface", "InverseContentEmphasis", "InverseContentDefault"}]
      244 GETIMPORT                        R51 K93 [Color3.fromRGB]
      246 LOADN                            R52 208
      247 LOADN                            R53 217
      248 LOADN                            R54 251
      249 CALL                             R51 3 1
      250 SETTABLEKS                       R51 R50 K83 ["Shift"]
      252 GETIMPORT                        R51 K93 [Color3.fromRGB]
      254 LOADN                            R52 213
      255 LOADN                            R53 215
      256 LOADN                            R54 221
      257 CALL                             R51 3 1
      258 SETTABLEKS                       R51 R50 K84 ["ContentDefault"]
      260 GETIMPORT                        R51 K93 [Color3.fromRGB]
      262 LOADN                            R52 247
      263 LOADN                            R53 247
      264 LOADN                            R54 248
      265 CALL                             R51 3 1
      266 SETTABLEKS                       R51 R50 K85 ["ContentEmphasis"]
      268 GETIMPORT                        R51 K93 [Color3.fromRGB]
      270 LOADN                            R52 32
      271 LOADN                            R53 34
      272 LOADN                            R54 39
      273 CALL                             R51 3 1
      274 SETTABLEKS                       R51 R50 K86 ["Surface_200"]
      276 GETIMPORT                        R51 K93 [Color3.fromRGB]
      278 LOADN                            R52 255
      279 LOADN                            R53 255
      280 LOADN                            R54 255
      281 CALL                             R51 3 1
      282 SETTABLEKS                       R51 R50 K87 ["InverseSurface"]
      284 GETIMPORT                        R51 K93 [Color3.fromRGB]
      286 LOADN                            R52 32
      287 LOADN                            R53 34
      288 LOADN                            R54 39
      289 CALL                             R51 3 1
      290 SETTABLEKS                       R51 R50 K88 ["InverseContentEmphasis"]
      292 GETIMPORT                        R51 K93 [Color3.fromRGB]
      294 LOADN                            R52 73
      295 LOADN                            R53 77
      296 LOADN                            R54 90
      297 CALL                             R51 3 1
      298 SETTABLEKS                       R51 R50 K89 ["InverseContentDefault"]
      300 SETTABLEKS                       R50 R49 K80 ["Dark"]
      302 DUPTABLE                         R50 K90 [{"Shift", "ContentDefault", "ContentEmphasis", "Surface_200", "InverseSurface", "InverseContentEmphasis", "InverseContentDefault"}]
      303 GETIMPORT                        R51 K93 [Color3.fromRGB]
      305 LOADN                            R52 27
      306 LOADN                            R53 37
      307 LOADN                            R54 75
      308 CALL                             R51 3 1
      309 SETTABLEKS                       R51 R50 K83 ["Shift"]
      311 GETIMPORT                        R51 K93 [Color3.fromRGB]
      313 LOADN                            R52 73
      314 LOADN                            R53 77
      315 LOADN                            R54 90
      316 CALL                             R51 3 1
      317 SETTABLEKS                       R51 R50 K84 ["ContentDefault"]
      319 GETIMPORT                        R51 K93 [Color3.fromRGB]
      321 LOADN                            R52 32
      322 LOADN                            R53 34
      323 LOADN                            R54 39
      324 CALL                             R51 3 1
      325 SETTABLEKS                       R51 R50 K85 ["ContentEmphasis"]
      327 GETIMPORT                        R51 K93 [Color3.fromRGB]
      329 LOADN                            R52 255
      330 LOADN                            R53 255
      331 LOADN                            R54 255
      332 CALL                             R51 3 1
      333 SETTABLEKS                       R51 R50 K86 ["Surface_200"]
      335 GETIMPORT                        R51 K93 [Color3.fromRGB]
      337 LOADN                            R52 18
      338 LOADN                            R53 18
      339 LOADN                            R54 21
      340 CALL                             R51 3 1
      341 SETTABLEKS                       R51 R50 K87 ["InverseSurface"]
      343 GETIMPORT                        R51 K93 [Color3.fromRGB]
      345 LOADN                            R52 247
      346 LOADN                            R53 247
      347 LOADN                            R54 248
      348 CALL                             R51 3 1
      349 SETTABLEKS                       R51 R50 K88 ["InverseContentEmphasis"]
      351 GETIMPORT                        R51 K93 [Color3.fromRGB]
      353 LOADN                            R52 213
      354 LOADN                            R53 215
      355 LOADN                            R54 221
      356 CALL                             R51 3 1
      357 SETTABLEKS                       R51 R50 K89 ["InverseContentDefault"]
      359 SETTABLEKS                       R50 R49 K81 ["Light"]
      361 DUPTABLE                         R50 K96 [{"Surface", "Hovered", "ContentDefault", "ContentEmphasis"}]
      362 GETIMPORT                        R51 K97 [Color3.new]
      364 LOADN                            R52 1
      365 LOADN                            R53 1
      366 LOADN                            R54 1
      367 CALL                             R51 3 1
      368 SETTABLEKS                       R51 R50 K94 ["Surface"]
      370 GETIMPORT                        R51 K93 [Color3.fromRGB]
      372 LOADN                            R52 79
      373 LOADN                            R53 178
      374 LOADN                            R54 229
      375 CALL                             R51 3 1
      376 SETTABLEKS                       R51 R50 K95 ["Hovered"]
      378 GETTABLEKS                       R51 R49 K81 ["Light"]
      380 GETTABLEKS                       R51 R51 K84 ["ContentDefault"]
      382 SETTABLEKS                       R51 R50 K84 ["ContentDefault"]
      384 GETTABLEKS                       R51 R49 K81 ["Light"]
      386 GETTABLEKS                       R51 R51 K85 ["ContentEmphasis"]
      388 SETTABLEKS                       R51 R50 K85 ["ContentEmphasis"]
      390 GETIMPORT                        R53 K1 [game]
      392 LOADK                            R55 K99 ["NewCameraControls_ViewSelectorControlTransparency"]
      393 LOADN                            R56 60
      394 NAMECALL                         R53 R53 K100 ["DefineFastInt"]
      396 CALL                             R53 3 1
      397 LOADN                            R54 0
      398 LOADN                            R55 100
      399 FASTCALL                         MATH_CLAMP ; [+2]
      400 GETIMPORT                        R52 K103 [math.clamp]
      402 CALL                             R52 3 1
      403 DIVK                             R51 R52 K98 [100]
      404 DUPTABLE                         R52 K111 [{["Control"], ["HoveredControl"], ["SelectedControl"], ["ControlSurfaceTransparency"] = 0, ["ControlContentDefault"], ["ControlContentEmphasis"], ["Shift"], ["ContentDefault"], ["ContentEmphasis"], ["Surface_200"], ["InverseSurface"], ["InverseContentEmphasis"], ["InverseContentDefault"]}]
      405 GETIMPORT                        R53 K97 [Color3.new]
      407 CALL                             R53 0 1
      408 SETTABLEKS                       R53 R52 K104 ["Control"]
      410 GETIMPORT                        R53 K97 [Color3.new]
      412 CALL                             R53 0 1
      413 SETTABLEKS                       R53 R52 K105 ["HoveredControl"]
      415 GETIMPORT                        R53 K97 [Color3.new]
      417 CALL                             R53 0 1
      418 SETTABLEKS                       R53 R52 K106 ["SelectedControl"]
      420 GETIMPORT                        R53 K97 [Color3.new]
      422 CALL                             R53 0 1
      423 SETTABLEKS                       R53 R52 K109 ["ControlContentDefault"]
      425 GETIMPORT                        R53 K97 [Color3.new]
      427 CALL                             R53 0 1
      428 SETTABLEKS                       R53 R52 K110 ["ControlContentEmphasis"]
      430 GETIMPORT                        R53 K97 [Color3.new]
      432 CALL                             R53 0 1
      433 SETTABLEKS                       R53 R52 K83 ["Shift"]
      435 GETIMPORT                        R53 K97 [Color3.new]
      437 CALL                             R53 0 1
      438 SETTABLEKS                       R53 R52 K84 ["ContentDefault"]
      440 GETIMPORT                        R53 K97 [Color3.new]
      442 CALL                             R53 0 1
      443 SETTABLEKS                       R53 R52 K85 ["ContentEmphasis"]
      445 GETIMPORT                        R53 K97 [Color3.new]
      447 CALL                             R53 0 1
      448 SETTABLEKS                       R53 R52 K86 ["Surface_200"]
      450 GETIMPORT                        R53 K97 [Color3.new]
      452 CALL                             R53 0 1
      453 SETTABLEKS                       R53 R52 K87 ["InverseSurface"]
      455 GETIMPORT                        R53 K97 [Color3.new]
      457 CALL                             R53 0 1
      458 SETTABLEKS                       R53 R52 K88 ["InverseContentEmphasis"]
      460 GETIMPORT                        R53 K97 [Color3.new]
      462 CALL                             R53 0 1
      463 SETTABLEKS                       R53 R52 K89 ["InverseContentDefault"]
      465 DUPCLOSURE                       R53 K112 [PROTO_4]
      466 CAPTURE                          VAL R10
      467 CAPTURE                          VAL R49
      468 CAPTURE                          VAL R52
      469 CAPTURE                          VAL R48
      470 CAPTURE                          VAL R51
      471 CAPTURE                          VAL R50
      472 MOVE                             R54 R53
      473 CALL                             R54 0 0
      474 NEWTABLE                         R54 0 0
      476 DUPCLOSURE                       R55 K113 [PROTO_5]
      477 CAPTURE                          VAL R54
      478 GETTABLEKS                       R56 R10 K114 ["ThemeChanged"]
      480 DUPCLOSURE                       R58 K115 [PROTO_6]
      481 CAPTURE                          VAL R53
      482 CAPTURE                          VAL R54
      483 NAMECALL                         R56 R56 K116 ["Connect"]
      485 CALL                             R56 2 0
      486 GETIMPORT                        R56 K117 [Font.new]
      488 LOADK                            R57 K118 ["rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"]
      489 CALL                             R56 1 1
      490 DUPTABLE                         R57 K123 [{["Left"] = 0, ["Right"] = 0, ["Top"], ["Bottom"] = 0}]
      491 AND                              R59 R42 R44
      492 JUMPIFNOT                        R59 ; [+10]
      493 GETTABLEKS                       R60 R48 K45 ["ControlHeight"]
      495 SUBK                             R59 R60 K124 [16]
      496 FASTCALL2K                       MATH_MAX R59 K108 ; [+4]
      498 LOADK                            R60 K108 [0]
      499 GETIMPORT                        R58 K126 [math.max]
      501 CALL                             R58 2 1
      502 JUMP                             ; [+1]
      503 LOADN                            R58 0
      504 SETTABLEKS                       R58 R57 K121 ["Top"]
      506 LOADNIL                          R58
      507 LOADNIL                          R59
      508 NEWTABLE                         R60 0 0
      510 DUPCLOSURE                       R61 K127 [PROTO_8]
      511 CAPTURE                          VAL R60
      512 DUPCLOSURE                       R62 K128 [PROTO_9]
      513 DUPCLOSURE                       R63 K129 [PROTO_10]
      514 DUPCLOSURE                       R64 K130 [PROTO_11]
      515 DUPCLOSURE                       R65 K131 [PROTO_12]
      516 CAPTURE                          VAL R48
      517 CAPTURE                          VAL R56
      518 CAPTURE                          VAL R52
      519 DUPCLOSURE                       R66 K132 [PROTO_13]
      520 CAPTURE                          VAL R48
      521 CAPTURE                          VAL R52
      522 DUPCLOSURE                       R67 K133 [PROTO_14]
      523 DUPCLOSURE                       R68 K134 [PROTO_15]
      524 LOADB                            R69 0
      525 NEWCLOSURE                       R70 P15
      526 CAPTURE                          REF R20
      527 CAPTURE                          VAL R48
      528 CAPTURE                          REF R69
      529 CAPTURE                          REF R68
      530 CAPTURE                          VAL R52
      531 CAPTURE                          VAL R63
      532 CAPTURE                          VAL R66
      533 CAPTURE                          VAL R61
      534 LOADNIL                          R71
      535 LOADNIL                          R72
      536 LOADNIL                          R73
      537 GETIMPORT                        R74 K1 [game]
      539 LOADK                            R76 K135 ["NextGenDraggersEnabledFeature"]
      540 NAMECALL                         R74 R74 K10 ["GetEngineFeature"]
      542 CALL                             R74 2 1
      543 JUMPIFNOT                        R74 ; [+42]
      544 GETIMPORT                        R74 K137 [Color3.fromHex]
      546 GETIMPORT                        R75 K140 [string.format]
      548 LOADK                            R76 K141 ["%06X"]
      549 GETIMPORT                        R77 K1 [game]
      551 LOADK                            R79 K142 ["rbxRed"]
      552 NAMECALL                         R77 R77 K143 ["GetFastInt"]
      554 CALL                             R77 2 -1
      555 CALL                             R75 -1 -1
      556 CALL                             R74 -1 1
      557 MOVE                             R71 R74
      558 GETIMPORT                        R74 K137 [Color3.fromHex]
      560 GETIMPORT                        R75 K140 [string.format]
      562 LOADK                            R76 K141 ["%06X"]
      563 GETIMPORT                        R77 K1 [game]
      565 LOADK                            R79 K144 ["rbxGreen"]
      566 NAMECALL                         R77 R77 K143 ["GetFastInt"]
      568 CALL                             R77 2 -1
      569 CALL                             R75 -1 -1
      570 CALL                             R74 -1 1
      571 MOVE                             R72 R74
      572 GETIMPORT                        R74 K137 [Color3.fromHex]
      574 GETIMPORT                        R75 K140 [string.format]
      576 LOADK                            R76 K141 ["%06X"]
      577 GETIMPORT                        R77 K1 [game]
      579 LOADK                            R79 K145 ["rbxBlue"]
      580 NAMECALL                         R77 R77 K143 ["GetFastInt"]
      582 CALL                             R77 2 -1
      583 CALL                             R75 -1 -1
      584 CALL                             R74 -1 1
      585 MOVE                             R73 R74
      586 NEWCLOSURE                       R74 P16
      587 CAPTURE                          REF R20
      588 CAPTURE                          VAL R3
      589 CAPTURE                          VAL R0
      590 CAPTURE                          VAL R1
      591 CAPTURE                          VAL R6
      592 CAPTURE                          REF R21
      593 CAPTURE                          REF R22
      594 CAPTURE                          REF R23
      595 CAPTURE                          REF R33
      596 CAPTURE                          REF R24
      597 CAPTURE                          REF R25
      598 CAPTURE                          REF R26
      599 CAPTURE                          REF R27
      600 CAPTURE                          REF R31
      601 CAPTURE                          REF R32
      602 CAPTURE                          REF R71
      603 CAPTURE                          REF R72
      604 CAPTURE                          REF R73
      605 CAPTURE                          REF R19
      606 CAPTURE                          REF R58
      607 CAPTURE                          VAL R7
      608 CAPTURE                          REF R59
      609 CAPTURE                          VAL R60
      610 CAPTURE                          VAL R40
      611 CAPTURE                          VAL R39
      612 CAPTURE                          REF R28
      613 CAPTURE                          REF R29
      614 CAPTURE                          REF R30
      615 CAPTURE                          REF R14
      616 CAPTURE                          VAL R11
      617 CAPTURE                          VAL R13
      618 DUPCLOSURE                       R75 K146 [PROTO_24]
      619 DUPCLOSURE                       R76 K147 [PROTO_26]
      620 DUPCLOSURE                       R77 K148 [PROTO_27]
      621 CAPTURE                          VAL R40
      622 DUPCLOSURE                       R78 K149 [PROTO_28]
      623 CAPTURE                          VAL R40
      624 DUPCLOSURE                       R79 K150 [PROTO_30]
      625 NEWCLOSURE                       R80 P22
      626 CAPTURE                          VAL R2
      627 CAPTURE                          REF R22
      628 NEWCLOSURE                       R81 P23
      629 CAPTURE                          VAL R2
      630 CAPTURE                          REF R22
      631 CAPTURE                          REF R19
      632 CAPTURE                          REF R23
      633 CAPTURE                          VAL R76
      634 CAPTURE                          VAL R79
      635 CAPTURE                          REF R24
      636 CAPTURE                          REF R18
      637 CAPTURE                          VAL R40
      638 NEWCLOSURE                       R82 P24
      639 CAPTURE                          REF R32
      640 CAPTURE                          REF R15
      641 CAPTURE                          REF R31
      642 NEWCLOSURE                       R83 P25
      643 CAPTURE                          REF R32
      644 CAPTURE                          VAL R82
      645 NEWCLOSURE                       R84 P26
      646 CAPTURE                          REF R18
      647 CAPTURE                          VAL R40
      648 CAPTURE                          REF R31
      649 CAPTURE                          REF R32
      650 NEWCLOSURE                       R85 P27
      651 CAPTURE                          REF R16
      652 CAPTURE                          REF R17
      653 CAPTURE                          REF R21
      654 NEWCLOSURE                       R86 P28
      655 CAPTURE                          REF R23
      656 CAPTURE                          VAL R57
      657 CAPTURE                          REF R21
      658 NEWCLOSURE                       R87 P29
      659 CAPTURE                          REF R23
      660 CAPTURE                          REF R21
      661 CAPTURE                          VAL R57
      662 NEWCLOSURE                       R88 P30
      663 CAPTURE                          REF R16
      664 CAPTURE                          VAL R87
      665 NEWCLOSURE                       R89 P31
      666 CAPTURE                          REF R16
      667 CAPTURE                          REF R17
      668 CAPTURE                          REF R21
      669 NEWCLOSURE                       R90 P32
      670 CAPTURE                          REF R37
      671 CAPTURE                          REF R36
      672 CAPTURE                          REF R35
      673 CAPTURE                          REF R38
      674 CAPTURE                          REF R34
      675 NEWCLOSURE                       R91 P33
      676 CAPTURE                          REF R16
      677 CAPTURE                          REF R18
      678 CAPTURE                          VAL R39
      679 CAPTURE                          REF R37
      680 CAPTURE                          REF R36
      681 CAPTURE                          REF R35
      682 CAPTURE                          REF R38
      683 CAPTURE                          REF R34
      684 CAPTURE                          VAL R87
      685 NEWCLOSURE                       R92 P34
      686 CAPTURE                          REF R24
      687 CAPTURE                          REF R15
      688 CAPTURE                          REF R22
      689 CAPTURE                          REF R19
      690 CAPTURE                          REF R23
      691 CAPTURE                          REF R25
      692 CAPTURE                          REF R28
      693 CAPTURE                          REF R26
      694 CAPTURE                          REF R29
      695 CAPTURE                          REF R27
      696 CAPTURE                          REF R30
      697 NEWCLOSURE                       R93 P35
      698 CAPTURE                          REF R34
      699 CAPTURE                          REF R36
      700 CAPTURE                          REF R37
      701 CAPTURE                          REF R35
      702 CAPTURE                          VAL R42
      703 CAPTURE                          REF R38
      704 CAPTURE                          REF R19
      705 CAPTURE                          REF R15
      706 CAPTURE                          REF R22
      707 CAPTURE                          REF R24
      708 CAPTURE                          REF R23
      709 CAPTURE                          REF R25
      710 CAPTURE                          REF R28
      711 CAPTURE                          REF R26
      712 CAPTURE                          REF R29
      713 CAPTURE                          REF R27
      714 CAPTURE                          REF R30
      715 CAPTURE                          VAL R82
      716 NEWCLOSURE                       R94 P36
      717 CAPTURE                          REF R20
      718 CAPTURE                          VAL R11
      719 CAPTURE                          VAL R4
      720 CAPTURE                          VAL R93
      721 CAPTURE                          VAL R0
      722 CAPTURE                          VAL R86
      723 CAPTURE                          VAL R13
      724 NEWCLOSURE                       R95 P37
      725 CAPTURE                          REF R14
      726 CAPTURE                          VAL R94
      727 NEWCLOSURE                       R96 P38
      728 CAPTURE                          REF R15
      729 CAPTURE                          VAL R76
      730 CAPTURE                          VAL R79
      731 CAPTURE                          VAL R39
      732 CAPTURE                          REF R37
      733 CAPTURE                          REF R36
      734 CAPTURE                          REF R35
      735 CAPTURE                          REF R38
      736 CAPTURE                          REF R34
      737 CAPTURE                          VAL R91
      738 NAMECALL                         R97 R0 K151 ["IsEdit"]
      740 CALL                             R97 1 1
      741 JUMPIF                           R97 ; [+9]
      742 NAMECALL                         R97 R0 K152 ["IsServer"]
      744 CALL                             R97 1 1
      745 JUMPIF                           R97 ; [+5]
      746 LOADB                            R97 0
      747 SETTABLEKS                       R97 R13 K153 ["Enabled"]
      749 CLOSEUPVALS                      R14
      750 RETURN                           R0 0
      751 MOVE                             R97 R74
      752 CALL                             R97 0 0
      753 MOVE                             R97 R94
      754 MOVE                             R98 R14
      755 CALL                             R97 1 0
      756 GETTABLEKS                       R97 R13 K154 ["Click"]
      758 MOVE                             R99 R95
      759 NAMECALL                         R97 R97 K155 ["connect"]
      761 CALL                             R97 2 0
      762 GETTABLEKS                       R97 R33 K156 ["MouseMoved"]
      764 MOVE                             R99 R81
      765 NAMECALL                         R97 R97 K155 ["connect"]
      767 CALL                             R97 2 0
      768 GETTABLEKS                       R97 R33 K157 ["MouseEnter"]
      770 MOVE                             R99 R83
      771 NAMECALL                         R97 R97 K155 ["connect"]
      773 CALL                             R97 2 0
      774 GETTABLEKS                       R97 R33 K158 ["MouseLeave"]
      776 MOVE                             R99 R84
      777 NAMECALL                         R97 R97 K155 ["connect"]
      779 CALL                             R97 2 0
      780 GETTABLEKS                       R97 R33 K159 ["MouseButton1Down"]
      782 MOVE                             R99 R89
      783 NAMECALL                         R97 R97 K155 ["connect"]
      785 CALL                             R97 2 0
      786 GETTABLEKS                       R97 R33 K160 ["MouseButton1Up"]
      788 MOVE                             R99 R91
      789 NAMECALL                         R97 R97 K155 ["connect"]
      791 CALL                             R97 2 0
      792 GETTABLEKS                       R97 R5 K161 ["InputChanged"]
      794 MOVE                             R99 R85
      795 NAMECALL                         R97 R97 K155 ["connect"]
      797 CALL                             R97 2 0
      798 GETTABLEKS                       R97 R5 K162 ["InputEnded"]
      800 MOVE                             R99 R88
      801 NAMECALL                         R97 R97 K155 ["connect"]
      803 CALL                             R97 2 0
      804 MOVE                             R97 R96
      805 LOADK                            R100 K163 ["RightArrow"]
      806 NAMECALL                         R98 R31 K164 ["WaitForChild"]
      808 CALL                             R98 2 1
      809 GETIMPORT                        R99 K166 [Vector2.new]
      811 LOADN                            R100 1
      812 LOADN                            R101 0
      813 CALL                             R99 2 -1
      814 CALL                             R97 -1 0
      815 MOVE                             R97 R96
      816 LOADK                            R100 K167 ["LeftArrow"]
      817 NAMECALL                         R98 R31 K164 ["WaitForChild"]
      819 CALL                             R98 2 1
      820 GETIMPORT                        R99 K166 [Vector2.new]
      822 LOADN                            R100 -1
      823 LOADN                            R101 0
      824 CALL                             R99 2 -1
      825 CALL                             R97 -1 0
      826 MOVE                             R97 R96
      827 LOADK                            R100 K168 ["UpArrow"]
      828 NAMECALL                         R98 R31 K164 ["WaitForChild"]
      830 CALL                             R98 2 1
      831 GETIMPORT                        R99 K166 [Vector2.new]
      833 LOADN                            R100 0
      834 LOADN                            R101 1
      835 CALL                             R99 2 -1
      836 CALL                             R97 -1 0
      837 MOVE                             R97 R96
      838 LOADK                            R100 K169 ["DownArrow"]
      839 NAMECALL                         R98 R31 K164 ["WaitForChild"]
      841 CALL                             R98 2 1
      842 GETIMPORT                        R99 K166 [Vector2.new]
      844 LOADN                            R100 0
      845 LOADN                            R101 -1
      846 CALL                             R99 2 -1
      847 CALL                             R97 -1 0
      848 DUPCLOSURE                       R97 K170 [PROTO_56]
      849 DUPCLOSURE                       R98 K171 [PROTO_57]
      850 DUPTABLE                         R99 K175 [{["fade"] = 1, ["apply"]}]
      851 DUPCLOSURE                       R100 K176 [PROTO_58]
      852 SETTABLEKS                       R100 R99 K174 ["apply"]
      854 AND                              R100 R42 R44
      855 JUMPIFNOT                        R100 ; [+218]
      856 GETTABLEKS                       R102 R31 K177 ["ZIndex"]
      858 ADDK                             R101 R102 K173 [1]
      859 GETIMPORT                        R102 K179 [Instance.new]
      861 LOADK                            R103 K180 ["TextButton"]
      862 CALL                             R102 1 1
      863 MOVE                             R100 R102
      864 LOADK                            R102 K181 ["OrthographicButton"]
      865 SETTABLEKS                       R102 R100 K182 ["Name"]
      867 LOADK                            R102 K31 [""]
      868 SETTABLEKS                       R102 R100 K183 ["Text"]
      870 LOADB                            R102 0
      871 SETTABLEKS                       R102 R100 K184 ["AutoButtonColor"]
      873 LOADN                            R102 0
      874 SETTABLEKS                       R102 R100 K185 ["BorderSizePixel"]
      876 LOADN                            R102 1
      877 SETTABLEKS                       R102 R100 K186 ["BackgroundTransparency"]
      879 SETTABLEKS                       R101 R100 K177 ["ZIndex"]
      881 GETIMPORT                        R101 K166 [Vector2.new]
      883 LOADK                            R102 K71 [0.5]
      884 LOADN                            R103 1
      885 CALL                             R101 2 1
      886 SETTABLEKS                       R101 R100 K187 ["AnchorPoint"]
      888 GETIMPORT                        R101 K189 [UDim2.new]
      890 LOADK                            R102 K71 [0.5]
      891 LOADN                            R103 0
      892 LOADN                            R104 0
      893 LOADN                            R105 16
      894 CALL                             R101 4 1
      895 SETTABLEKS                       R101 R100 K190 ["Position"]
      897 GETIMPORT                        R101 K192 [UDim2.fromOffset]
      899 GETTABLEKS                       R102 R48 K45 ["ControlHeight"]
      901 GETTABLEKS                       R103 R48 K45 ["ControlHeight"]
      903 CALL                             R101 2 1
      904 SETTABLEKS                       R101 R100 K193 ["Size"]
      906 GETTABLEKS                       R101 R48 K49 ["RadiusCircle"]
      908 GETIMPORT                        R102 K179 [Instance.new]
      910 LOADK                            R103 K194 ["UICorner"]
      911 CALL                             R102 1 1
      912 SETTABLEKS                       R101 R102 K195 ["CornerRadius"]
      914 SETTABLEKS                       R100 R102 K196 ["Parent"]
      916 GETTABLEKS                       R103 R100 K177 ["ZIndex"]
      918 ADDK                             R102 R103 K173 [1]
      919 GETIMPORT                        R103 K179 [Instance.new]
      921 LOADK                            R104 K197 ["TextLabel"]
      922 CALL                             R103 1 1
      923 MOVE                             R101 R103
      924 LOADK                            R103 K198 ["Icon"]
      925 SETTABLEKS                       R103 R101 K182 ["Name"]
      927 LOADN                            R103 1
      928 SETTABLEKS                       R103 R101 K186 ["BackgroundTransparency"]
      930 GETIMPORT                        R103 K192 [UDim2.fromOffset]
      932 GETTABLEKS                       R104 R48 K46 ["IconSize"]
      934 GETTABLEKS                       R105 R48 K46 ["IconSize"]
      936 CALL                             R103 2 1
      937 SETTABLEKS                       R103 R101 K193 ["Size"]
      939 SETTABLEKS                       R56 R101 K199 ["FontFace"]
      941 GETTABLEKS                       R103 R48 K46 ["IconSize"]
      943 SETTABLEKS                       R103 R101 K54 ["TextSize"]
      945 GETTABLEKS                       R103 R52 K85 ["ContentEmphasis"]
      947 SETTABLEKS                       R103 R101 K200 ["TextColor3"]
      949 LOADK                            R103 K201 ["grid"]
      950 SETTABLEKS                       R103 R101 K183 ["Text"]
      952 SETTABLEKS                       R102 R101 K177 ["ZIndex"]
      954 SETTABLEKS                       R100 R101 K196 ["Parent"]
      956 GETIMPORT                        R102 K166 [Vector2.new]
      958 LOADK                            R103 K71 [0.5]
      959 LOADK                            R104 K71 [0.5]
      960 CALL                             R102 2 1
      961 SETTABLEKS                       R102 R101 K187 ["AnchorPoint"]
      963 GETIMPORT                        R102 K203 [UDim2.fromScale]
      965 LOADK                            R103 K71 [0.5]
      966 LOADK                            R104 K71 [0.5]
      967 CALL                             R102 2 1
      968 SETTABLEKS                       R102 R101 K190 ["Position"]
      970 SETTABLEKS                       R21 R100 K196 ["Parent"]
      972 LOADB                            R102 0
      973 SETTABLEKS                       R102 R21 K204 ["ClipsDescendants"]
      975 LOADB                            R102 0
      976 LOADNIL                          R103
      977 LOADNIL                          R104
      978 NEWCLOSURE                       R105 P42
      979 CAPTURE                          VAL R99
      980 CAPTURE                          REF R103
      981 CAPTURE                          VAL R100
      982 CAPTURE                          VAL R52
      983 CAPTURE                          REF R102
      984 CAPTURE                          VAL R101
      985 SETTABLEKS                       R105 R99 K174 ["apply"]
      987 NEWCLOSURE                       R106 P43
      988 CAPTURE                          REF R104
      989 CAPTURE                          REF R103
      990 CAPTURE                          VAL R105
      991 GETIMPORT                        R107 K1 [game]
      993 GETTABLEKS                       R107 R107 K205 ["Workspace"]
      995 LOADK                            R109 K206 ["CurrentCamera"]
      996 NAMECALL                         R107 R107 K207 ["GetPropertyChangedSignal"]
      998 CALL                             R107 2 1
      999 MOVE                             R109 R106
     1000 NAMECALL                         R107 R107 K116 ["Connect"]
     1002 CALL                             R107 2 0
     1003 JUMPIFNOT                        R104 ; [+4]
     1004 NAMECALL                         R107 R104 K208 ["Disconnect"]
     1006 CALL                             R107 1 0
     1007 LOADNIL                          R104
     1008 GETIMPORT                        R107 K1 [game]
     1010 GETTABLEKS                       R107 R107 K205 ["Workspace"]
     1012 GETTABLEKS                       R103 R107 K206 ["CurrentCamera"]
     1014 JUMPIFNOT                        R103 ; [+9]
     1015 LOADK                            R109 K209 ["ProjectionType"]
     1016 NAMECALL                         R107 R103 K207 ["GetPropertyChangedSignal"]
     1018 CALL                             R107 2 1
     1019 MOVE                             R109 R105
     1020 NAMECALL                         R107 R107 K116 ["Connect"]
     1022 CALL                             R107 2 1
     1023 MOVE                             R104 R107
     1024 MOVE                             R107 R105
     1025 CALL                             R107 0 0
     1026 FASTCALL2                        TABLE_INSERT R54 R105 ; [+5]
     1028 MOVE                             R108 R54
     1029 MOVE                             R109 R105
     1030 GETIMPORT                        R107 K212 [table.insert]
     1032 CALL                             R107 2 0
     1033 MOVE                             R107 R105
     1034 CALL                             R107 0 0
     1035 GETTABLEKS                       R107 R100 K213 ["Activated"]
     1037 DUPCLOSURE                       R109 K214 [PROTO_62]
     1038 CAPTURE                          VAL R97
     1039 CAPTURE                          VAL R98
     1040 NAMECALL                         R107 R107 K116 ["Connect"]
     1042 CALL                             R107 2 0
     1043 GETTABLEKS                       R107 R100 K157 ["MouseEnter"]
     1045 NEWCLOSURE                       R109 P45
     1046 CAPTURE                          REF R102
     1047 CAPTURE                          VAL R105
     1048 NAMECALL                         R107 R107 K116 ["Connect"]
     1050 CALL                             R107 2 0
     1051 GETTABLEKS                       R107 R9 K215 ["MouseLeaveStudioViewport"]
     1053 NEWCLOSURE                       R109 P46
     1054 CAPTURE                          REF R102
     1055 CAPTURE                          REF R68
     1056 CAPTURE                          VAL R105
     1057 NAMECALL                         R107 R107 K116 ["Connect"]
     1059 CALL                             R107 2 0
     1060 GETTABLEKS                       R107 R100 K158 ["MouseLeave"]
     1062 NEWCLOSURE                       R109 P47
     1063 CAPTURE                          REF R102
     1064 CAPTURE                          VAL R105
     1065 NAMECALL                         R107 R107 K116 ["Connect"]
     1067 CALL                             R107 2 0
     1068 MOVE                             R107 R70
     1069 MOVE                             R108 R100
     1070 DUPTABLE                         R109 K220 [{["title"] = "Studio.ViewSelector2.Orthographic.Title", ["body"] = "Studio.ViewSelector2.Orthographic.Body"}]
     1071 LOADK                            R110 K121 ["Top"]
     1072 CALL                             R107 3 0
     1073 CLOSEUPVALS                      R102
     1074 GETIMPORT                        R100 K1 [game]
     1076 LOADK                            R102 K22 ["NewCameraControls"]
     1077 NAMECALL                         R100 R100 K10 ["GetEngineFeature"]
     1079 CALL                             R100 2 1
     1080 JUMPIFNOT                        R100 ; [+1154]
     1081 JUMPIFNOT                        R42 ; [+2]
     1082 LOADN                            R100 40
     1083 JUMP                             ; [+1]
     1084 LOADN                            R100 20
     1085 GETIMPORT                        R101 K222 [TweenInfo.new]
     1087 LOADK                            R102 K223 [0.2]
     1088 GETIMPORT                        R103 K226 [Enum.EasingStyle.Linear]
     1090 CALL                             R101 2 1
     1091 GETTABLEKS                       R102 R21 K227 ["CamSpeed"]
     1093 GETTABLEKS                       R103 R102 K228 ["UIStroke"]
     1095 GETTABLEKS                       R104 R102 K229 ["Slider"]
     1097 JUMPIFNOT                        R42 ; [+2]
     1098 LOADN                            R105 55
     1099 JUMP                             ; [+1]
     1100 LOADN                            R105 96
     1101 MOVE                             R108 R102
     1102 MOVE                             R109 R101
     1103 DUPTABLE                         R110 K231 [{["TextTransparency"] = 1, ["BackgroundTransparency"] = 1}]
     1104 NAMECALL                         R106 R8 K232 ["Create"]
     1106 CALL                             R106 4 1
     1107 MOVE                             R109 R104
     1108 MOVE                             R110 R101
     1109 DUPTABLE                         R111 K233 [{["BackgroundTransparency"] = 1}]
     1110 NAMECALL                         R107 R8 K232 ["Create"]
     1112 CALL                             R107 4 1
     1113 LOADNIL                          R108
     1114 JUMPIFNOT                        R42 ; [+57]
     1115 GETIMPORT                        R109 K192 [UDim2.fromOffset]
     1117 MOVE                             R110 R105
     1118 GETTABLEKS                       R111 R48 K45 ["ControlHeight"]
     1120 CALL                             R109 2 1
     1121 SETTABLEKS                       R109 R102 K193 ["Size"]
     1123 GETTABLEKS                       R109 R48 K52 ["TitleFont"]
     1125 SETTABLEKS                       R109 R102 K199 ["FontFace"]
     1127 GETTABLEKS                       R109 R48 K54 ["TextSize"]
     1129 SETTABLEKS                       R109 R102 K54 ["TextSize"]
     1131 GETIMPORT                        R109 K235 [Enum.TextXAlignment.Left]
     1133 SETTABLEKS                       R109 R102 K234 ["TextXAlignment"]
     1135 MOVE                             R109 R63
     1136 MOVE                             R110 R102
     1137 LOADN                            R111 0
     1138 LOADN                            R112 0
     1139 GETTABLEKS                       R113 R48 K44 ["Size_200"]
     1141 GETTABLEKS                       R114 R48 K44 ["Size_200"]
     1143 CALL                             R109 5 0
     1144 GETTABLEKS                       R109 R102 K194 ["UICorner"]
     1146 GETTABLEKS                       R110 R48 K49 ["RadiusCircle"]
     1148 SETTABLEKS                       R110 R109 K195 ["CornerRadius"]
     1150 LOADB                            R109 0
     1151 SETTABLEKS                       R109 R104 K236 ["Visible"]
     1153 DUPCLOSURE                       R109 K237 [PROTO_66]
     1154 CAPTURE                          VAL R102
     1155 CAPTURE                          VAL R52
     1156 FASTCALL2                        TABLE_INSERT R54 R109 ; [+5]
     1158 MOVE                             R111 R54
     1159 MOVE                             R112 R109
     1160 GETIMPORT                        R110 K212 [table.insert]
     1162 CALL                             R110 2 0
     1163 GETTABLEKS                       R110 R52 K104 ["Control"]
     1165 SETTABLEKS                       R110 R102 K238 ["BackgroundColor3"]
     1167 GETTABLEKS                       R110 R52 K109 ["ControlContentDefault"]
     1169 SETTABLEKS                       R110 R102 K200 ["TextColor3"]
     1171 JUMP                             ; [+33]
     1172 GETIMPORT                        R109 K192 [UDim2.fromOffset]
     1174 LOADN                            R110 96
     1175 LOADN                            R111 22
     1176 CALL                             R109 2 1
     1177 SETTABLEKS                       R109 R102 K193 ["Size"]
     1179 GETIMPORT                        R109 K97 [Color3.new]
     1181 LOADN                            R110 1
     1182 LOADN                            R111 1
     1183 LOADN                            R112 1
     1184 CALL                             R109 3 1
     1185 SETTABLEKS                       R109 R102 K238 ["BackgroundColor3"]
     1187 GETIMPORT                        R109 K97 [Color3.new]
     1189 LOADN                            R110 1
     1190 LOADN                            R111 1
     1191 LOADN                            R112 1
     1192 CALL                             R109 3 1
     1193 SETTABLEKS                       R109 R104 K238 ["BackgroundColor3"]
     1195 GETTABLEKS                       R110 R102 K190 ["Position"]
     1197 GETIMPORT                        R111 K192 [UDim2.fromOffset]
     1199 LOADN                            R112 13
     1200 LOADN                            R113 3
     1201 CALL                             R111 2 1
     1202 ADD                              R109 R110 R111
     1203 SETTABLEKS                       R109 R102 K190 ["Position"]
     1205 GETIMPORT                        R109 K1 [game]
     1207 LOADK                            R111 K239 ["StudioCameraService"]
     1208 NAMECALL                         R109 R109 K3 ["GetService"]
     1210 CALL                             R109 2 1
     1211 LOADB                            R110 0
     1212 SETTABLEKS                       R110 R102 K204 ["ClipsDescendants"]
     1214 LOADNIL                          R110
     1215 DUPTABLE                         R111 K249 [{["mouseOverViewSelector"] = False, ["mouseOverSlider"] = False, ["isDraggingSlider"] = False, ["hoveredNavButtons"], ["mouseOverNavModel"] = False, ["menuOpen"] = False, ["editingSpeed"] = False, ["approaching"] = False}]
     1216 NEWTABLE                         R112 0 0
     1218 SETTABLEKS                       R112 R111 K244 ["hoveredNavButtons"]
     1220 LOADNIL                          R112
     1221 LOADNIL                          R113
     1222 JUMPIFNOT                        R42 ; [+494]
     1223 GETTABLEKS                       R114 R48 K45 ["ControlHeight"]
     1225 GETIMPORT                        R115 K179 [Instance.new]
     1227 LOADK                            R116 K250 ["Frame"]
     1228 CALL                             R115 1 1
     1229 LOADK                            R116 K251 ["NavRow"]
     1230 SETTABLEKS                       R116 R115 K182 ["Name"]
     1232 LOADN                            R116 1
     1233 SETTABLEKS                       R116 R115 K186 ["BackgroundTransparency"]
     1235 GETIMPORT                        R116 K166 [Vector2.new]
     1237 LOADK                            R117 K71 [0.5]
     1238 LOADN                            R118 0
     1239 CALL                             R116 2 1
     1240 SETTABLEKS                       R116 R115 K187 ["AnchorPoint"]
     1242 GETIMPORT                        R116 K189 [UDim2.new]
     1244 LOADK                            R117 K71 [0.5]
     1245 LOADN                            R118 0
     1246 LOADN                            R119 0
     1247 GETTABLEKS                       R121 R102 K190 ["Position"]
     1249 GETTABLEKS                       R121 R121 K253 ["Y"]
     1251 GETTABLEKS                       R121 R121 K254 ["Offset"]
     1253 ADDK                             R120 R121 K252 [3]
     1254 CALL                             R116 4 1
     1255 SETTABLEKS                       R116 R115 K190 ["Position"]
     1257 GETIMPORT                        R116 K257 [Enum.AutomaticSize.X]
     1259 SETTABLEKS                       R116 R115 K255 ["AutomaticSize"]
     1261 GETIMPORT                        R116 K192 [UDim2.fromOffset]
     1263 LOADN                            R117 0
     1264 MOVE                             R118 R114
     1265 CALL                             R116 2 1
     1266 SETTABLEKS                       R116 R115 K193 ["Size"]
     1268 LOADN                            R116 20
     1269 SETTABLEKS                       R116 R115 K177 ["ZIndex"]
     1271 GETTABLEKS                       R116 R48 K44 ["Size_200"]
     1273 GETIMPORT                        R117 K179 [Instance.new]
     1275 LOADK                            R118 K258 ["UIListLayout"]
     1276 CALL                             R117 1 1
     1277 GETIMPORT                        R118 K261 [Enum.FillDirection.Horizontal]
     1279 SETTABLEKS                       R118 R117 K259 ["FillDirection"]
     1281 GETIMPORT                        R118 K264 [Enum.SortOrder.LayoutOrder]
     1283 SETTABLEKS                       R118 R117 K262 ["SortOrder"]
     1285 GETIMPORT                        R118 K267 [Enum.VerticalAlignment.Center]
     1287 SETTABLEKS                       R118 R117 K265 ["VerticalAlignment"]
     1289 GETIMPORT                        R118 K70 [UDim.new]
     1291 LOADN                            R119 0
     1292 MOVE                             R120 R116
     1293 CALL                             R118 2 1
     1294 SETTABLEKS                       R118 R117 K268 ["Padding"]
     1296 SETTABLEKS                       R115 R117 K196 ["Parent"]
     1298 SETTABLEKS                       R21 R115 K196 ["Parent"]
     1300 LOADB                            R116 0
     1301 SETTABLEKS                       R116 R21 K204 ["ClipsDescendants"]
     1303 DUPTABLE                         R116 K277 [{["name"] = "Adaptive", ["glyph"] = "frame-small-diamond", ["keys"], ["locked"] = False, ["model"] = }]
     1304 DUPTABLE                         R117 K280 [{["title"] = "Studio.ViewSelector2.Adaptive.Title", ["body"] = "Studio.ViewSelector2.Adaptive.Body"}]
     1305 SETTABLEKS                       R117 R116 K273 ["keys"]
     1307 DUPTABLE                         R117 K284 [{["name"] = "FirstPerson", ["glyph"] = "ps-dpad-up", ["keys"], ["locked"] = True, ["model"]}]
     1308 DUPTABLE                         R118 K287 [{["title"] = "Studio.ViewSelector2.FirstPerson.Title", ["body"] = "Studio.ViewSelector2.FirstPerson.Body"}]
     1309 SETTABLEKS                       R118 R117 K273 ["keys"]
     1311 GETIMPORT                        R118 K290 [Enum.CameraNavigationModel.Roblox]
     1313 SETTABLEKS                       R118 R117 K275 ["model"]
     1315 DUPTABLE                         R118 K293 [{["name"] = "Orbit", ["glyph"] = "arrow-spin-clockwise-dashed-dot", ["keys"], ["locked"] = True, ["model"]}]
     1316 DUPTABLE                         R119 K296 [{["title"] = "Studio.ViewSelector2.Orbit.Title", ["body"] = "Studio.ViewSelector2.Orbit.Body"}]
     1317 SETTABLEKS                       R119 R118 K273 ["keys"]
     1319 GETIMPORT                        R119 K298 [Enum.CameraNavigationModel.IndustryCompatible]
     1321 SETTABLEKS                       R119 R118 K275 ["model"]
     1323 NEWTABLE                         R119 0 3
     1325 MOVE                             R120 R116
     1326 MOVE                             R121 R117
     1327 MOVE                             R122 R118
     1328 SETLIST                          R119 R120 3 [1]
     1330 DUPCLOSURE                       R120 K299 [PROTO_67]
     1331 CAPTURE                          VAL R10
     1332 CAPTURE                          VAL R116
     1333 CAPTURE                          VAL R117
     1334 CAPTURE                          VAL R118
     1335 GETIMPORT                        R121 K179 [Instance.new]
     1337 LOADK                            R122 K180 ["TextButton"]
     1338 CALL                             R121 1 1
     1339 LOADK                            R122 K300 ["CameraMode"]
     1340 SETTABLEKS                       R122 R121 K182 ["Name"]
     1342 LOADK                            R122 K31 [""]
     1343 SETTABLEKS                       R122 R121 K183 ["Text"]
     1345 LOADB                            R122 0
     1346 SETTABLEKS                       R122 R121 K184 ["AutoButtonColor"]
     1348 LOADN                            R122 0
     1349 SETTABLEKS                       R122 R121 K185 ["BorderSizePixel"]
     1351 LOADN                            R122 1
     1352 SETTABLEKS                       R122 R121 K186 ["BackgroundTransparency"]
     1354 LOADN                            R122 20
     1355 SETTABLEKS                       R122 R121 K177 ["ZIndex"]
     1357 LOADN                            R122 1
     1358 SETTABLEKS                       R122 R121 K263 ["LayoutOrder"]
     1360 GETIMPORT                        R122 K257 [Enum.AutomaticSize.X]
     1362 SETTABLEKS                       R122 R121 K255 ["AutomaticSize"]
     1364 GETIMPORT                        R122 K192 [UDim2.fromOffset]
     1366 LOADN                            R123 0
     1367 MOVE                             R124 R114
     1368 CALL                             R122 2 1
     1369 SETTABLEKS                       R122 R121 K193 ["Size"]
     1371 GETTABLEKS                       R122 R48 K49 ["RadiusCircle"]
     1373 GETIMPORT                        R123 K179 [Instance.new]
     1375 LOADK                            R124 K194 ["UICorner"]
     1376 CALL                             R123 1 1
     1377 SETTABLEKS                       R122 R123 K195 ["CornerRadius"]
     1379 SETTABLEKS                       R121 R123 K196 ["Parent"]
     1381 MOVE                             R122 R63
     1382 MOVE                             R123 R121
     1383 LOADN                            R124 0
     1384 LOADN                            R125 0
     1385 GETTABLEKS                       R126 R48 K44 ["Size_200"]
     1387 GETTABLEKS                       R127 R48 K43 ["Size_150"]
     1389 CALL                             R122 5 0
     1390 GETTABLEKS                       R122 R48 K42 ["Size_100"]
     1392 GETIMPORT                        R123 K179 [Instance.new]
     1394 LOADK                            R124 K258 ["UIListLayout"]
     1395 CALL                             R123 1 1
     1396 GETIMPORT                        R124 K261 [Enum.FillDirection.Horizontal]
     1398 SETTABLEKS                       R124 R123 K259 ["FillDirection"]
     1400 GETIMPORT                        R124 K264 [Enum.SortOrder.LayoutOrder]
     1402 SETTABLEKS                       R124 R123 K262 ["SortOrder"]
     1404 GETIMPORT                        R124 K267 [Enum.VerticalAlignment.Center]
     1406 SETTABLEKS                       R124 R123 K265 ["VerticalAlignment"]
     1408 GETIMPORT                        R124 K70 [UDim.new]
     1410 LOADN                            R125 0
     1411 MOVE                             R126 R122
     1412 CALL                             R124 2 1
     1413 SETTABLEKS                       R124 R123 K268 ["Padding"]
     1415 SETTABLEKS                       R121 R123 K196 ["Parent"]
     1417 GETIMPORT                        R122 K179 [Instance.new]
     1419 LOADK                            R123 K197 ["TextLabel"]
     1420 CALL                             R122 1 1
     1421 LOADK                            R123 K198 ["Icon"]
     1422 SETTABLEKS                       R123 R122 K182 ["Name"]
     1424 LOADN                            R123 1
     1425 SETTABLEKS                       R123 R122 K186 ["BackgroundTransparency"]
     1427 GETIMPORT                        R123 K192 [UDim2.fromOffset]
     1429 GETTABLEKS                       R124 R48 K46 ["IconSize"]
     1431 GETTABLEKS                       R125 R48 K46 ["IconSize"]
     1433 CALL                             R123 2 1
     1434 SETTABLEKS                       R123 R122 K193 ["Size"]
     1436 SETTABLEKS                       R56 R122 K199 ["FontFace"]
     1438 GETTABLEKS                       R123 R48 K46 ["IconSize"]
     1440 SETTABLEKS                       R123 R122 K54 ["TextSize"]
     1442 GETTABLEKS                       R123 R52 K85 ["ContentEmphasis"]
     1444 SETTABLEKS                       R123 R122 K200 ["TextColor3"]
     1446 LOADK                            R123 K31 [""]
     1447 SETTABLEKS                       R123 R122 K183 ["Text"]
     1449 LOADN                            R123 21
     1450 SETTABLEKS                       R123 R122 K177 ["ZIndex"]
     1452 SETTABLEKS                       R121 R122 K196 ["Parent"]
     1454 LOADN                            R123 1
     1455 SETTABLEKS                       R123 R122 K263 ["LayoutOrder"]
     1457 GETIMPORT                        R123 K179 [Instance.new]
     1459 LOADK                            R124 K197 ["TextLabel"]
     1460 CALL                             R123 1 1
     1461 LOADK                            R124 K198 ["Icon"]
     1462 SETTABLEKS                       R124 R123 K182 ["Name"]
     1464 LOADN                            R124 1
     1465 SETTABLEKS                       R124 R123 K186 ["BackgroundTransparency"]
     1467 GETIMPORT                        R124 K192 [UDim2.fromOffset]
     1469 GETTABLEKS                       R125 R48 K46 ["IconSize"]
     1471 GETTABLEKS                       R126 R48 K46 ["IconSize"]
     1473 CALL                             R124 2 1
     1474 SETTABLEKS                       R124 R123 K193 ["Size"]
     1476 SETTABLEKS                       R56 R123 K199 ["FontFace"]
     1478 GETTABLEKS                       R124 R48 K46 ["IconSize"]
     1480 SETTABLEKS                       R124 R123 K54 ["TextSize"]
     1482 GETTABLEKS                       R124 R52 K85 ["ContentEmphasis"]
     1484 SETTABLEKS                       R124 R123 K200 ["TextColor3"]
     1486 LOADK                            R124 K301 ["chevron-small-down"]
     1487 SETTABLEKS                       R124 R123 K183 ["Text"]
     1489 LOADN                            R124 21
     1490 SETTABLEKS                       R124 R123 K177 ["ZIndex"]
     1492 SETTABLEKS                       R121 R123 K196 ["Parent"]
     1494 LOADN                            R124 2
     1495 SETTABLEKS                       R124 R123 K263 ["LayoutOrder"]
     1497 SETTABLEKS                       R115 R121 K196 ["Parent"]
     1499 GETIMPORT                        R124 K303 [Vector2.zero]
     1501 SETTABLEKS                       R124 R102 K187 ["AnchorPoint"]
     1503 LOADN                            R124 2
     1504 SETTABLEKS                       R124 R102 K263 ["LayoutOrder"]
     1506 SETTABLEKS                       R115 R102 K196 ["Parent"]
     1508 LOADK                            R126 K181 ["OrthographicButton"]
     1509 NAMECALL                         R124 R21 K304 ["FindFirstChild"]
     1511 CALL                             R124 2 1
     1512 JUMPIFNOT                        R124 ; [+12]
     1513 GETIMPORT                        R125 K303 [Vector2.zero]
     1515 SETTABLEKS                       R125 R124 K187 ["AnchorPoint"]
     1517 LOADN                            R125 3
     1518 SETTABLEKS                       R125 R124 K263 ["LayoutOrder"]
     1520 SETTABLEKS                       R115 R124 K196 ["Parent"]
     1522 LOADN                            R125 0
     1523 SETTABLEKS                       R125 R57 K121 ["Top"]
     1525 GETIMPORT                        R125 K179 [Instance.new]
     1527 LOADK                            R126 K305 ["NumberValue"]
     1528 CALL                             R125 1 1
     1529 LOADK                            R126 K306 ["Fade"]
     1530 SETTABLEKS                       R126 R125 K182 ["Name"]
     1532 SETTABLEKS                       R115 R125 K196 ["Parent"]
     1534 LOADB                            R126 0
     1535 MOVE                             R129 R125
     1536 MOVE                             R130 R101
     1537 DUPTABLE                         R131 K308 [{["Value"] = 0}]
     1538 NAMECALL                         R127 R8 K232 ["Create"]
     1540 CALL                             R127 4 1
     1541 MOVE                             R130 R125
     1542 MOVE                             R131 R101
     1543 DUPTABLE                         R132 K309 [{["Value"] = 1}]
     1544 NAMECALL                         R128 R8 K232 ["Create"]
     1546 CALL                             R128 4 1
     1547 NEWCLOSURE                       R129 P50
     1548 CAPTURE                          VAL R125
     1549 CAPTURE                          VAL R122
     1550 CAPTURE                          VAL R10
     1551 CAPTURE                          VAL R116
     1552 CAPTURE                          VAL R117
     1553 CAPTURE                          VAL R118
     1554 CAPTURE                          VAL R121
     1555 CAPTURE                          REF R126
     1556 CAPTURE                          VAL R52
     1557 CAPTURE                          VAL R111
     1558 CAPTURE                          VAL R123
     1559 CAPTURE                          VAL R99
     1560 CAPTURE                          VAL R102
     1561 GETTABLEKS                       R130 R125 K310 ["Changed"]
     1563 MOVE                             R132 R129
     1564 NAMECALL                         R130 R130 K116 ["Connect"]
     1566 CALL                             R130 2 0
     1567 GETTABLEKS                       R130 R121 K157 ["MouseEnter"]
     1569 NEWCLOSURE                       R132 P51
     1570 CAPTURE                          REF R126
     1571 CAPTURE                          VAL R129
     1572 NAMECALL                         R130 R130 K116 ["Connect"]
     1574 CALL                             R130 2 0
     1575 GETTABLEKS                       R130 R121 K158 ["MouseLeave"]
     1577 NEWCLOSURE                       R132 P52
     1578 CAPTURE                          REF R126
     1579 CAPTURE                          VAL R129
     1580 NAMECALL                         R130 R130 K116 ["Connect"]
     1582 CALL                             R130 2 0
     1583 GETTABLEKS                       R130 R9 K215 ["MouseLeaveStudioViewport"]
     1585 NEWCLOSURE                       R132 P53
     1586 CAPTURE                          REF R126
     1587 CAPTURE                          VAL R129
     1588 NAMECALL                         R130 R130 K116 ["Connect"]
     1590 CALL                             R130 2 0
     1591 MOVE                             R130 R55
     1592 MOVE                             R131 R129
     1593 CALL                             R130 1 0
     1594 DUPCLOSURE                       R130 K311 [PROTO_74]
     1595 CAPTURE                          VAL R10
     1596 CAPTURE                          VAL R97
     1597 CAPTURE                          VAL R109
     1598 DUPCLOSURE                       R131 K312 [PROTO_75]
     1599 CAPTURE                          VAL R130
     1600 CAPTURE                          VAL R10
     1601 LOADNIL                          R132
     1602 LOADNIL                          R133
     1603 NEWTABLE                         R134 0 0
     1605 NEWCLOSURE                       R135 P56
     1606 CAPTURE                          REF R132
     1607 CAPTURE                          VAL R134
     1608 CAPTURE                          REF R68
     1609 CAPTURE                          REF R133
     1610 CAPTURE                          REF R69
     1611 CAPTURE                          VAL R111
     1612 CAPTURE                          VAL R129
     1613 CAPTURE                          REF R112
     1614 NEWCLOSURE                       R136 P57
     1615 CAPTURE                          REF R68
     1616 CAPTURE                          REF R69
     1617 CAPTURE                          VAL R111
     1618 CAPTURE                          VAL R129
     1619 CAPTURE                          REF R112
     1620 CAPTURE                          VAL R52
     1621 CAPTURE                          VAL R48
     1622 CAPTURE                          VAL R63
     1623 CAPTURE                          VAL R10
     1624 CAPTURE                          VAL R116
     1625 CAPTURE                          VAL R117
     1626 CAPTURE                          VAL R118
     1627 CAPTURE                          VAL R119
     1628 CAPTURE                          VAL R114
     1629 CAPTURE                          VAL R56
     1630 CAPTURE                          VAL R66
     1631 CAPTURE                          VAL R61
     1632 CAPTURE                          VAL R130
     1633 CAPTURE                          VAL R135
     1634 CAPTURE                          VAL R70
     1635 CAPTURE                          VAL R121
     1636 CAPTURE                          REF R20
     1637 CAPTURE                          VAL R2
     1638 CAPTURE                          REF R133
     1639 CAPTURE                          REF R132
     1640 CAPTURE                          VAL R134
     1641 CAPTURE                          VAL R5
     1642 GETTABLEKS                       R137 R121 K159 ["MouseButton1Down"]
     1644 NEWCLOSURE                       R139 P58
     1645 CAPTURE                          REF R132
     1646 CAPTURE                          VAL R136
     1647 NAMECALL                         R137 R137 K116 ["Connect"]
     1649 CALL                             R137 2 0
     1650 MOVE                             R137 R70
     1651 MOVE                             R138 R121
     1652 DUPCLOSURE                       R139 K313 [PROTO_86]
     1653 CAPTURE                          VAL R10
     1654 CAPTURE                          VAL R116
     1655 CAPTURE                          VAL R117
     1656 CAPTURE                          VAL R118
     1657 LOADK                            R140 K122 ["Bottom"]
     1658 CALL                             R137 3 0
     1659 NEWCLOSURE                       R137 P60
     1660 CAPTURE                          VAL R115
     1661 CAPTURE                          REF R21
     1662 CAPTURE                          VAL R48
     1663 CAPTURE                          VAL R57
     1664 CAPTURE                          REF R20
     1665 CAPTURE                          VAL R86
     1666 LOADK                            R140 K314 ["AbsoluteSize"]
     1667 NAMECALL                         R138 R115 K207 ["GetPropertyChangedSignal"]
     1669 CALL                             R138 2 1
     1670 MOVE                             R140 R137
     1671 NAMECALL                         R138 R138 K116 ["Connect"]
     1673 CALL                             R138 2 0
     1674 MOVE                             R138 R137
     1675 CALL                             R138 0 0
     1676 DUPTABLE                         R138 K321 [{"refresh", "refreshLock", "repaint", "show", "hide", "buttons"}]
     1677 SETTABLEKS                       R129 R138 K315 ["refresh"]
     1679 SETTABLEKS                       R129 R138 K316 ["refreshLock"]
     1681 SETTABLEKS                       R129 R138 K317 ["repaint"]
     1683 DUPCLOSURE                       R139 K322 [PROTO_88]
     1684 CAPTURE                          VAL R127
     1685 CAPTURE                          VAL R128
     1686 CAPTURE                          VAL R125
     1687 SETTABLEKS                       R139 R138 K318 ["show"]
     1689 NEWCLOSURE                       R139 P62
     1690 CAPTURE                          REF R68
     1691 CAPTURE                          VAL R128
     1692 CAPTURE                          VAL R125
     1693 CAPTURE                          VAL R127
     1694 SETTABLEKS                       R139 R138 K319 ["hide"]
     1696 JUMPIFNOT                        R124 ; [+7]
     1697 NEWTABLE                         R139 0 2
     1699 MOVE                             R140 R121
     1700 MOVE                             R141 R124
     1701 SETLIST                          R139 R140 2 [1]
     1703 JUMP                             ; [+5]
     1704 NEWTABLE                         R139 0 1
     1706 MOVE                             R140 R121
     1707 SETLIST                          R139 R140 1 [1]
     1709 SETTABLEKS                       R139 R138 K320 ["buttons"]
     1711 MOVE                             R110 R138
     1712 GETTABLEKS                       R138 R110 K315 ["refresh"]
     1714 CALL                             R138 0 0
     1715 CLOSEUPVALS                      R126
     1716 JUMP                             ; [+116]
     1717 GETIMPORT                        R114 K179 [Instance.new]
     1719 LOADK                            R115 K323 ["ImageButton"]
     1720 MOVE                             R116 R102
     1721 CALL                             R114 2 1
     1722 MOVE                             R113 R114
     1723 LOADK                            R114 K324 ["NavModelButton"]
     1724 SETTABLEKS                       R114 R113 K182 ["Name"]
     1726 LOADN                            R114 0
     1727 SETTABLEKS                       R114 R113 K186 ["BackgroundTransparency"]
     1729 GETIMPORT                        R114 K97 [Color3.new]
     1731 LOADN                            R115 1
     1732 LOADN                            R116 1
     1733 LOADN                            R117 1
     1734 CALL                             R114 3 1
     1735 SETTABLEKS                       R114 R113 K238 ["BackgroundColor3"]
     1737 LOADN                            R114 0
     1738 SETTABLEKS                       R114 R113 K185 ["BorderSizePixel"]
     1740 GETIMPORT                        R114 K166 [Vector2.new]
     1742 LOADN                            R115 1
     1743 LOADN                            R116 0
     1744 CALL                             R114 2 1
     1745 SETTABLEKS                       R114 R113 K187 ["AnchorPoint"]
     1747 GETIMPORT                        R114 K192 [UDim2.fromOffset]
     1749 LOADN                            R115 -5
     1750 LOADN                            R116 0
     1751 CALL                             R114 2 1
     1752 SETTABLEKS                       R114 R113 K190 ["Position"]
     1754 GETIMPORT                        R114 K192 [UDim2.fromOffset]
     1756 LOADN                            R115 22
     1757 LOADN                            R116 22
     1758 CALL                             R114 2 1
     1759 SETTABLEKS                       R114 R113 K193 ["Size"]
     1761 LOADN                            R114 20
     1762 SETTABLEKS                       R114 R113 K177 ["ZIndex"]
     1764 GETIMPORT                        R114 K327 [Enum.ScaleType.Fit]
     1766 SETTABLEKS                       R114 R113 K325 ["ScaleType"]
     1768 GETIMPORT                        R114 K97 [Color3.new]
     1770 LOADN                            R115 0
     1771 LOADN                            R116 0
     1772 LOADN                            R117 0
     1773 CALL                             R114 3 1
     1774 SETTABLEKS                       R114 R113 K328 ["ImageColor3"]
     1776 LOADN                            R114 0
     1777 SETTABLEKS                       R114 R113 K329 ["ImageTransparency"]
     1779 GETIMPORT                        R114 K179 [Instance.new]
     1781 LOADK                            R115 K194 ["UICorner"]
     1782 MOVE                             R116 R113
     1783 CALL                             R114 2 1
     1784 GETIMPORT                        R115 K70 [UDim.new]
     1786 LOADN                            R116 0
     1787 LOADN                            R117 4
     1788 CALL                             R115 2 1
     1789 SETTABLEKS                       R115 R114 K195 ["CornerRadius"]
     1791 MOVE                             R117 R113
     1792 MOVE                             R118 R101
     1793 DUPTABLE                         R119 K330 [{["ImageTransparency"] = 1, ["BackgroundTransparency"] = 1}]
     1794 NAMECALL                         R115 R8 K232 ["Create"]
     1796 CALL                             R115 4 1
     1797 NEWCLOSURE                       R116 P63
     1798 CAPTURE                          VAL R10
     1799 CAPTURE                          REF R113
     1800 GETTABLEKS                       R117 R10 K288 ["CameraNavigationModel"]
     1802 GETIMPORT                        R118 K290 [Enum.CameraNavigationModel.Roblox]
     1804 JUMPIFNOTEQ                      R117 R118 ; [+5]
     1806 LOADK                            R118 K331 ["rbxasset://textures/StudioCameraUI/iconFPS.png"]
     1807 SETTABLEKS                       R118 R113 K332 ["Image"]
     1809 JUMP                             ; [+3]
     1810 LOADK                            R118 K333 ["rbxasset://textures/StudioCameraUI/iconFocus.png"]
     1811 SETTABLEKS                       R118 R113 K332 ["Image"]
     1813 LOADK                            R119 K288 ["CameraNavigationModel"]
     1814 NAMECALL                         R117 R10 K207 ["GetPropertyChangedSignal"]
     1816 CALL                             R117 2 1
     1817 NEWCLOSURE                       R119 P64
     1818 CAPTURE                          VAL R10
     1819 CAPTURE                          REF R113
     1820 NAMECALL                         R117 R117 K116 ["Connect"]
     1822 CALL                             R117 2 0
     1823 NEWCLOSURE                       R112 P65
     1824 CAPTURE                          VAL R106
     1825 CAPTURE                          VAL R107
     1826 CAPTURE                          VAL R115
     1827 CAPTURE                          REF R108
     1828 CAPTURE                          VAL R102
     1829 CAPTURE                          VAL R104
     1830 CAPTURE                          VAL R111
     1831 CAPTURE                          VAL R103
     1832 CAPTURE                          REF R113
     1833 DUPCLOSURE                       R114 K334 [PROTO_94]
     1834 CAPTURE                          VAL R42
     1835 CAPTURE                          VAL R10
     1836 DUPCLOSURE                       R115 K335 [PROTO_95]
     1837 CAPTURE                          VAL R111
     1838 DUPCLOSURE                       R116 K336 [PROTO_96]
     1839 NEWCLOSURE                       R117 P69
     1840 CAPTURE                          VAL R111
     1841 CAPTURE                          REF R108
     1842 CAPTURE                          REF R110
     1843 CAPTURE                          REF R116
     1844 NEWCLOSURE                       R118 P70
     1845 CAPTURE                          REF R108
     1846 CAPTURE                          VAL R111
     1847 CAPTURE                          REF R110
     1848 CAPTURE                          REF R116
     1849 DUPCLOSURE                       R119 K337 [PROTO_100]
     1850 CAPTURE                          VAL R111
     1851 CAPTURE                          VAL R103
     1852 JUMPIFNOT                        R42 ; [+6]
     1853 NEWCLOSURE                       R112 P72
     1854 CAPTURE                          REF R108
     1855 CAPTURE                          VAL R111
     1856 CAPTURE                          VAL R103
     1857 CAPTURE                          REF R110
     1858 CAPTURE                          VAL R118
     1859 DUPCLOSURE                       R120 K338 [PROTO_102]
     1860 CAPTURE                          VAL R100
     1861 CAPTURE                          VAL R105
     1862 DUPCLOSURE                       R121 K339 [PROTO_103]
     1863 CAPTURE                          VAL R102
     1864 CAPTURE                          VAL R105
     1865 CAPTURE                          VAL R100
     1866 DUPCLOSURE                       R122 K340 [PROTO_104]
     1867 CAPTURE                          VAL R42
     1868 CAPTURE                          VAL R10
     1869 DUPCLOSURE                       R123 K341 [PROTO_105]
     1870 CAPTURE                          VAL R42
     1871 CAPTURE                          VAL R10
     1872 DUPCLOSURE                       R124 K342 [PROTO_106]
     1873 CAPTURE                          VAL R42
     1874 CAPTURE                          VAL R10
     1875 CAPTURE                          VAL R102
     1876 CAPTURE                          VAL R123
     1877 CAPTURE                          VAL R104
     1878 CAPTURE                          VAL R100
     1879 CAPTURE                          VAL R105
     1880 LOADNIL                          R125
     1881 DUPCLOSURE                       R126 K343 [PROTO_107]
     1882 JUMPIFNOT                        R42 ; [+83]
     1883 GETIMPORT                        R127 K179 [Instance.new]
     1885 LOADK                            R128 K344 ["TextBox"]
     1886 CALL                             R127 1 1
     1887 LOADK                            R128 K345 ["SpeedInput"]
     1888 SETTABLEKS                       R128 R127 K182 ["Name"]
     1890 LOADN                            R128 1
     1891 SETTABLEKS                       R128 R127 K186 ["BackgroundTransparency"]
     1893 GETIMPORT                        R128 K203 [UDim2.fromScale]
     1895 LOADN                            R129 1
     1896 LOADN                            R130 1
     1897 CALL                             R128 2 1
     1898 SETTABLEKS                       R128 R127 K193 ["Size"]
     1900 GETTABLEKS                       R128 R48 K52 ["TitleFont"]
     1902 SETTABLEKS                       R128 R127 K199 ["FontFace"]
     1904 GETTABLEKS                       R128 R48 K54 ["TextSize"]
     1906 SETTABLEKS                       R128 R127 K54 ["TextSize"]
     1908 LOADB                            R128 0
     1909 SETTABLEKS                       R128 R127 K346 ["ClearTextOnFocus"]
     1911 DUPCLOSURE                       R128 K347 [PROTO_108]
     1912 CAPTURE                          VAL R127
     1913 CAPTURE                          VAL R52
     1914 FASTCALL2                        TABLE_INSERT R54 R128 ; [+5]
     1916 MOVE                             R130 R54
     1917 MOVE                             R131 R128
     1918 GETIMPORT                        R129 K212 [table.insert]
     1920 CALL                             R129 2 0
     1921 MOVE                             R129 R128
     1922 CALL                             R129 0 0
     1923 LOADB                            R128 0
     1924 SETTABLEKS                       R128 R127 K236 ["Visible"]
     1926 GETTABLEKS                       R129 R102 K177 ["ZIndex"]
     1928 ADDK                             R128 R129 K173 [1]
     1929 SETTABLEKS                       R128 R127 K177 ["ZIndex"]
     1931 GETIMPORT                        R128 K235 [Enum.TextXAlignment.Left]
     1933 SETTABLEKS                       R128 R127 K234 ["TextXAlignment"]
     1935 SETTABLEKS                       R102 R127 K196 ["Parent"]
     1937 MOVE                             R125 R127
     1938 NEWCLOSURE                       R126 P80
     1939 CAPTURE                          VAL R111
     1940 CAPTURE                          VAL R43
     1941 CAPTURE                          REF R68
     1942 CAPTURE                          VAL R127
     1943 CAPTURE                          VAL R123
     1944 CAPTURE                          VAL R10
     1945 CAPTURE                          VAL R42
     1946 CAPTURE                          REF R112
     1947 GETTABLEKS                       R128 R127 K348 ["FocusLost"]
     1949 NEWCLOSURE                       R130 P81
     1950 CAPTURE                          VAL R127
     1951 CAPTURE                          VAL R10
     1952 CAPTURE                          VAL R42
     1953 CAPTURE                          VAL R100
     1954 CAPTURE                          VAL R111
     1955 CAPTURE                          VAL R124
     1956 CAPTURE                          REF R112
     1957 NAMECALL                         R128 R128 K116 ["Connect"]
     1959 CALL                             R128 2 0
     1960 JUMPIFNOT                        R43 ; [+5]
     1961 MOVE                             R128 R70
     1962 MOVE                             R129 R102
     1963 DUPTABLE                         R130 K351 [{["title"] = "Studio.ViewSelector2.CameraSpeed.Title", ["body"] = "Studio.ViewSelector2.CameraSpeed.Body"}]
     1964 LOADK                            R131 K122 ["Bottom"]
     1965 CALL                             R128 3 0
     1966 LOADK                            R129 K352 ["Camera Speed"]
     1967 NAMECALL                         R127 R10 K207 ["GetPropertyChangedSignal"]
     1969 CALL                             R127 2 1
     1970 NEWCLOSURE                       R129 P82
     1971 CAPTURE                          VAL R124
     1972 CAPTURE                          REF R112
     1973 NAMECALL                         R127 R127 K116 ["Connect"]
     1975 CALL                             R127 2 0
     1976 JUMPIFNOT                        R42 ; [+10]
     1977 LOADK                            R129 K353 ["Camera Orbit Speed"]
     1978 NAMECALL                         R127 R10 K207 ["GetPropertyChangedSignal"]
     1980 CALL                             R127 2 1
     1981 NEWCLOSURE                       R129 P83
     1982 CAPTURE                          VAL R124
     1983 CAPTURE                          REF R112
     1984 NAMECALL                         R127 R127 K116 ["Connect"]
     1986 CALL                             R127 2 0
     1987 GETTABLEKS                       R127 R109 K354 ["ShowCameraSpeed"]
     1989 NEWCLOSURE                       R129 P84
     1990 CAPTURE                          VAL R124
     1991 CAPTURE                          REF R112
     1992 NAMECALL                         R127 R127 K116 ["Connect"]
     1994 CALL                             R127 2 0
     1995 GETTABLEKS                       R127 R33 K157 ["MouseEnter"]
     1997 NEWCLOSURE                       R129 P85
     1998 CAPTURE                          VAL R111
     1999 CAPTURE                          REF R112
     2000 NAMECALL                         R127 R127 K116 ["Connect"]
     2002 CALL                             R127 2 0
     2003 GETTABLEKS                       R127 R33 K158 ["MouseLeave"]
     2005 NEWCLOSURE                       R129 P86
     2006 CAPTURE                          VAL R111
     2007 CAPTURE                          REF R112
     2008 NAMECALL                         R127 R127 K116 ["Connect"]
     2010 CALL                             R127 2 0
     2011 JUMPIFNOT                        R42 ; [+60]
     2012 NEWTABLE                         R127 0 0
     2014 LOADNIL                          R128
     2015 LOADN                            R129 0
     2016 LOADB                            R130 0
     2017 LOADN                            R131 0
     2018 NEWCLOSURE                       R116 P87
     2019 CAPTURE                          REF R130
     2020 NEWCLOSURE                       R132 P88
     2021 CAPTURE                          REF R130
     2022 CAPTURE                          REF R131
     2023 NEWCLOSURE                       R133 P89
     2024 CAPTURE                          REF R128
     2025 CAPTURE                          VAL R111
     2026 CAPTURE                          REF R112
     2027 DUPCLOSURE                       R134 K355 [PROTO_119]
     2028 DUPCLOSURE                       R135 K356 [PROTO_120]
     2029 NEWCLOSURE                       R136 P92
     2030 CAPTURE                          REF R129
     2031 CAPTURE                          REF R128
     2032 CAPTURE                          VAL R111
     2033 CAPTURE                          REF R112
     2034 GETTABLEKS                       R137 R5 K161 ["InputChanged"]
     2036 NEWCLOSURE                       R139 P93
     2037 CAPTURE                          REF R20
     2038 CAPTURE                          VAL R5
     2039 CAPTURE                          VAL R2
     2040 CAPTURE                          VAL R127
     2041 CAPTURE                          REF R21
     2042 CAPTURE                          VAL R57
     2043 CAPTURE                          REF R130
     2044 CAPTURE                          REF R131
     2045 CAPTURE                          VAL R135
     2046 CAPTURE                          REF R128
     2047 CAPTURE                          VAL R111
     2048 CAPTURE                          REF R112
     2049 CAPTURE                          REF R108
     2050 CAPTURE                          REF R110
     2051 CAPTURE                          REF R116
     2052 CAPTURE                          REF R129
     2053 NAMECALL                         R137 R137 K116 ["Connect"]
     2055 CALL                             R137 2 0
     2056 GETTABLEKS                       R137 R9 K215 ["MouseLeaveStudioViewport"]
     2058 NEWCLOSURE                       R139 P94
     2059 CAPTURE                          VAL R111
     2060 CAPTURE                          REF R128
     2061 CAPTURE                          VAL R127
     2062 CAPTURE                          VAL R103
     2063 CAPTURE                          REF R130
     2064 CAPTURE                          REF R108
     2065 CAPTURE                          REF R110
     2066 CAPTURE                          REF R116
     2067 CAPTURE                          VAL R118
     2068 NAMECALL                         R137 R137 K116 ["Connect"]
     2070 CALL                             R137 2 0
     2071 CLOSEUPVALS                      R128
     2072 GETTABLEKS                       R127 R102 K157 ["MouseEnter"]
     2074 NEWCLOSURE                       R129 P95
     2075 CAPTURE                          VAL R111
     2076 CAPTURE                          REF R31
     2077 CAPTURE                          REF R112
     2078 NAMECALL                         R127 R127 K116 ["Connect"]
     2080 CALL                             R127 2 0
     2081 GETTABLEKS                       R127 R102 K158 ["MouseLeave"]
     2083 NEWCLOSURE                       R129 P96
     2084 CAPTURE                          VAL R111
     2085 CAPTURE                          VAL R82
     2086 CAPTURE                          REF R112
     2087 NAMECALL                         R127 R127 K116 ["Connect"]
     2089 CALL                             R127 2 0
     2090 GETTABLEKS                       R127 R102 K159 ["MouseButton1Down"]
     2092 NEWCLOSURE                       R129 P97
     2093 CAPTURE                          VAL R42
     2094 CAPTURE                          REF R125
     2095 CAPTURE                          REF R126
     2096 CAPTURE                          VAL R111
     2097 CAPTURE                          REF R112
     2098 CAPTURE                          VAL R5
     2099 CAPTURE                          VAL R102
     2100 CAPTURE                          VAL R105
     2101 CAPTURE                          VAL R100
     2102 CAPTURE                          VAL R0
     2103 NAMECALL                         R127 R127 K116 ["Connect"]
     2105 CALL                             R127 2 0
     2106 GETTABLEKS                       R127 R102 K161 ["InputChanged"]
     2108 DUPCLOSURE                       R129 K357 [PROTO_128]
     2109 CAPTURE                          VAL R42
     2110 CAPTURE                          VAL R111
     2111 CAPTURE                          VAL R10
     2112 CAPTURE                          VAL R100
     2113 CAPTURE                          VAL R105
     2114 NAMECALL                         R127 R127 K116 ["Connect"]
     2116 CALL                             R127 2 0
     2117 JUMPIFNOT                        R42 ; [+61]
     2118 GETTABLEKS                       R127 R110 K320 ["buttons"]
     2120 LOADNIL                          R128
     2121 LOADNIL                          R129
     2122 FORGPREP                         R127
     2123 GETTABLEKS                       R132 R131 K157 ["MouseEnter"]
     2125 NEWCLOSURE                       R134 P99
     2126 CAPTURE                          VAL R111
     2127 CAPTURE                          VAL R131
     2128 CAPTURE                          REF R31
     2129 CAPTURE                          REF R112
     2130 NAMECALL                         R132 R132 K116 ["Connect"]
     2132 CALL                             R132 2 0
     2133 GETTABLEKS                       R132 R131 K158 ["MouseLeave"]
     2135 NEWCLOSURE                       R134 P100
     2136 CAPTURE                          VAL R111
     2137 CAPTURE                          VAL R131
     2138 CAPTURE                          VAL R82
     2139 CAPTURE                          REF R112
     2140 NAMECALL                         R132 R132 K116 ["Connect"]
     2142 CALL                             R132 2 0
     2143 FORGLOOP                         R127 2 ; [-21]
     2145 LOADK                            R129 K288 ["CameraNavigationModel"]
     2146 NAMECALL                         R127 R10 K207 ["GetPropertyChangedSignal"]
     2148 CALL                             R127 2 1
     2149 NEWCLOSURE                       R129 P101
     2150 CAPTURE                          REF R110
     2151 CAPTURE                          VAL R124
     2152 CAPTURE                          REF R112
     2153 NAMECALL                         R127 R127 K116 ["Connect"]
     2155 CALL                             R127 2 0
     2156 LOADK                            R129 K358 ["CameraNavigationModelLocked"]
     2157 NAMECALL                         R127 R10 K207 ["GetPropertyChangedSignal"]
     2159 CALL                             R127 2 1
     2160 NEWCLOSURE                       R129 P102
     2161 CAPTURE                          REF R110
     2162 CAPTURE                          REF R112
     2163 NAMECALL                         R127 R127 K116 ["Connect"]
     2165 CALL                             R127 2 0
     2166 MOVE                             R127 R124
     2167 CALL                             R127 0 0
     2168 LOADN                            R127 1
     2169 SETTABLEKS                       R127 R103 K359 ["Transparency"]
     2171 GETTABLEKS                       R127 R110 K319 ["hide"]
     2173 LOADB                            R128 1
     2174 CALL                             R127 1 0
     2175 GETTABLEKS                       R127 R110 K317 ["repaint"]
     2177 CALL                             R127 0 0
     2178 JUMP                             ; [+54]
     2179 GETTABLEKS                       R127 R113 K157 ["MouseEnter"]
     2181 NEWCLOSURE                       R129 P103
     2182 CAPTURE                          VAL R111
     2183 CAPTURE                          REF R31
     2184 CAPTURE                          REF R112
     2185 NAMECALL                         R127 R127 K116 ["Connect"]
     2187 CALL                             R127 2 0
     2188 GETTABLEKS                       R127 R113 K158 ["MouseLeave"]
     2190 NEWCLOSURE                       R129 P104
     2191 CAPTURE                          VAL R111
     2192 CAPTURE                          VAL R82
     2193 CAPTURE                          REF R112
     2194 NAMECALL                         R127 R127 K116 ["Connect"]
     2196 CALL                             R127 2 0
     2197 GETTABLEKS                       R127 R113 K213 ["Activated"]
     2199 DUPCLOSURE                       R129 K360 [PROTO_135]
     2200 CAPTURE                          VAL R10
     2201 NAMECALL                         R127 R127 K116 ["Connect"]
     2203 CALL                             R127 2 0
     2204 LOADK                            R129 K288 ["CameraNavigationModel"]
     2205 NAMECALL                         R127 R10 K207 ["GetPropertyChangedSignal"]
     2207 CALL                             R127 2 1
     2208 NEWCLOSURE                       R129 P106
     2209 CAPTURE                          REF R112
     2210 NAMECALL                         R127 R127 K116 ["Connect"]
     2212 CALL                             R127 2 0
     2213 MOVE                             R127 R124
     2214 CALL                             R127 0 0
     2215 LOADN                            R127 1
     2216 SETTABLEKS                       R127 R102 K186 ["BackgroundTransparency"]
     2218 LOADN                            R127 1
     2219 SETTABLEKS                       R127 R102 K230 ["TextTransparency"]
     2221 LOADN                            R127 1
     2222 SETTABLEKS                       R127 R103 K359 ["Transparency"]
     2224 LOADN                            R127 1
     2225 SETTABLEKS                       R127 R104 K186 ["BackgroundTransparency"]
     2227 LOADN                            R127 1
     2228 SETTABLEKS                       R127 R113 K329 ["ImageTransparency"]
     2230 LOADN                            R127 1
     2231 SETTABLEKS                       R127 R113 K186 ["BackgroundTransparency"]
     2233 CLOSEUPVALS                      R108
     2234 JUMP                             ; [+5]
     2235 GETTABLEKS                       R100 R21 K227 ["CamSpeed"]
     2237 NAMECALL                         R100 R100 K361 ["Destroy"]
     2239 CALL                             R100 1 0
     2240 CLOSEUPVALS                      R14
     2241 RETURN                           R0 0
