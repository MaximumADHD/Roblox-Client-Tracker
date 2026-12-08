PROTO_0:
        0 GETTABLEKS                       R5 R0 K0 ["props"]
        2 GETTABLEKS                       R5 R5 K1 ["Stylizer"]
        4 GETTABLEKS                       R5 R5 K2 ["button"]
        6 GETUPVAL                         R6 0
        7 GETTABLEKS                       R6 R6 K3 ["createElement"]
        9 LOADK                            R7 K4 ["Frame"]
       10 DUPTABLE                         R8 K9 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
       11 GETTABLEKS                       R9 R0 K10 ["layoutOrderIterator"]
       13 NAMECALL                         R9 R9 K11 ["getNextOrder"]
       15 CALL                             R9 1 1
       16 SETTABLEKS                       R9 R8 K5 ["LayoutOrder"]
       18 GETIMPORT                        R9 K14 [UDim2.fromOffset]
       20 GETUPVAL                         R10 1
       21 GETTABLEKS                       R10 R10 K15 ["TIMELINE_HEIGHT"]
       23 GETUPVAL                         R11 1
       24 GETTABLEKS                       R11 R11 K15 ["TIMELINE_HEIGHT"]
       26 CALL                             R9 2 1
       27 SETTABLEKS                       R9 R8 K6 ["Size"]
       29 DUPTABLE                         R9 K17 [{"Button"}]
       30 GETUPVAL                         R10 0
       31 GETTABLEKS                       R10 R10 K3 ["createElement"]
       33 GETUPVAL                         R11 2
       34 DUPTABLE                         R12 K21 [{["ZIndex"] = 1, ["Size"], ["OnClick"], ["Style"]}]
       35 GETIMPORT                        R13 K23 [UDim2.fromScale]
       37 LOADN                            R14 1
       38 LOADN                            R15 1
       39 CALL                             R13 2 1
       40 SETTABLEKS                       R13 R12 K6 ["Size"]
       42 SETTABLEKS                       R2 R12 K19 ["OnClick"]
       44 GETTABLEKS                       R13 R5 K24 ["MediaControl"]
       46 SETTABLEKS                       R13 R12 K20 ["Style"]
       48 DUPTABLE                         R13 K27 [{"Image", "Tooltip"}]
       49 GETUPVAL                         R14 0
       50 GETTABLEKS                       R14 R14 K3 ["createElement"]
       52 LOADK                            R15 K28 ["ImageLabel"]
       53 DUPTABLE                         R16 K30 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["ImageColor3"]}]
       54 GETIMPORT                        R17 K23 [UDim2.fromScale]
       56 LOADN                            R18 1
       57 LOADN                            R19 1
       58 CALL                             R17 2 1
       59 SETTABLEKS                       R17 R16 K6 ["Size"]
       61 SETTABLEKS                       R1 R16 K25 ["Image"]
       63 GETTABLEKS                       R17 R3 K31 ["iconColor"]
       65 SETTABLEKS                       R17 R16 K29 ["ImageColor3"]
       67 CALL                             R14 2 1
       68 SETTABLEKS                       R14 R13 K25 ["Image"]
       70 MOVE                             R14 R4
       71 JUMPIFNOT                        R14 ; [+8]
       72 GETUPVAL                         R14 0
       73 GETTABLEKS                       R14 R14 K3 ["createElement"]
       75 GETUPVAL                         R15 3
       76 DUPTABLE                         R16 K33 [{"TextKey"}]
       77 SETTABLEKS                       R4 R16 K32 ["TextKey"]
       79 CALL                             R14 2 1
       80 SETTABLEKS                       R14 R13 K26 ["Tooltip"]
       82 CALL                             R10 3 1
       83 SETTABLEKS                       R10 R9 K16 ["Button"]
       85 CALL                             R6 3 -1
       86 RETURN                           R6 -1

PROTO_1:
        0 GETTABLEKS                       R7 R0 K0 ["props"]
        2 GETTABLEKS                       R7 R7 K1 ["Stylizer"]
        4 GETTABLEKS                       R7 R7 K2 ["button"]
        6 GETUPVAL                         R8 0
        7 GETTABLEKS                       R8 R8 K3 ["createElement"]
        9 LOADK                            R9 K4 ["Frame"]
       10 DUPTABLE                         R10 K9 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
       11 GETTABLEKS                       R11 R0 K10 ["layoutOrderIterator"]
       13 NAMECALL                         R11 R11 K11 ["getNextOrder"]
       15 CALL                             R11 1 1
       16 SETTABLEKS                       R11 R10 K5 ["LayoutOrder"]
       18 GETIMPORT                        R11 K14 [UDim2.fromOffset]
       20 GETUPVAL                         R12 1
       21 GETTABLEKS                       R12 R12 K15 ["TIMELINE_HEIGHT"]
       23 GETUPVAL                         R13 1
       24 GETTABLEKS                       R13 R13 K15 ["TIMELINE_HEIGHT"]
       26 CALL                             R11 2 1
       27 SETTABLEKS                       R11 R10 K6 ["Size"]
       29 DUPTABLE                         R11 K17 [{"Button"}]
       30 GETUPVAL                         R12 0
       31 GETTABLEKS                       R12 R12 K3 ["createElement"]
       33 GETUPVAL                         R13 2
       34 DUPTABLE                         R14 K21 [{["ZIndex"] = 1, ["Size"], ["Style"], ["OnClick"]}]
       35 GETIMPORT                        R15 K23 [UDim2.fromScale]
       37 LOADN                            R16 1
       38 LOADN                            R17 1
       39 CALL                             R15 2 1
       40 SETTABLEKS                       R15 R14 K6 ["Size"]
       42 JUMPIFNOT                        R1 ; [+3]
       43 GETTABLEKS                       R15 R7 K24 ["ActiveControl"]
       45 JUMPIF                           R15 ; [+2]
       46 GETTABLEKS                       R15 R7 K25 ["MediaControl"]
       48 SETTABLEKS                       R15 R14 K19 ["Style"]
       50 SETTABLEKS                       R4 R14 K20 ["OnClick"]
       52 DUPTABLE                         R15 K28 [{"Image", "Tooltip"}]
       53 GETUPVAL                         R16 0
       54 GETTABLEKS                       R16 R16 K3 ["createElement"]
       56 LOADK                            R17 K29 ["ImageLabel"]
       57 DUPTABLE                         R18 K31 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["ImageColor3"]}]
       58 GETIMPORT                        R19 K23 [UDim2.fromScale]
       60 LOADN                            R20 1
       61 LOADN                            R21 1
       62 CALL                             R19 2 1
       63 SETTABLEKS                       R19 R18 K6 ["Size"]
       65 JUMPIFNOT                        R1 ; [+2]
       66 MOVE                             R19 R2
       67 JUMPIF                           R19 ; [+1]
       68 MOVE                             R19 R3
       69 SETTABLEKS                       R19 R18 K26 ["Image"]
       71 JUMPIFNOT                        R1 ; [+3]
       72 GETTABLEKS                       R19 R5 K32 ["iconHighlightColor"]
       74 JUMPIF                           R19 ; [+2]
       75 GETTABLEKS                       R19 R5 K33 ["iconColor"]
       77 SETTABLEKS                       R19 R18 K30 ["ImageColor3"]
       79 CALL                             R16 2 1
       80 SETTABLEKS                       R16 R15 K26 ["Image"]
       82 MOVE                             R16 R6
       83 JUMPIFNOT                        R16 ; [+8]
       84 GETUPVAL                         R16 0
       85 GETTABLEKS                       R16 R16 K3 ["createElement"]
       87 GETUPVAL                         R17 3
       88 DUPTABLE                         R18 K35 [{"TextKey"}]
       89 SETTABLEKS                       R6 R18 K34 ["TextKey"]
       91 CALL                             R16 2 1
       92 SETTABLEKS                       R16 R15 K27 ["Tooltip"]
       94 CALL                             R12 3 1
       95 SETTABLEKS                       R12 R11 K16 ["Button"]
       97 CALL                             R8 3 -1
       98 RETURN                           R8 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["SetPlayState"]
        5 JUMPIFNOT                        R0 ; [+15]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["SetPlayState"]
       11 GETUPVAL                         R2 1
       12 JUMPIFNOT                        R2 ; [+6]
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K2 ["PLAY_STATE"]
       16 GETTABLEKS                       R1 R1 K3 ["Pause"]
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R1 3
       20 CALL                             R0 1 0
       21 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R8 R0 K0 ["props"]
        2 GETTABLEKS                       R8 R8 K1 ["Stylizer"]
        4 GETTABLEKS                       R8 R8 K2 ["button"]
        6 GETUPVAL                         R9 0
        7 GETTABLEKS                       R9 R9 K3 ["createElement"]
        9 LOADK                            R10 K4 ["Frame"]
       10 DUPTABLE                         R11 K9 [{["LayoutOrder"], ["Size"], ["BackgroundTransparency"] = 1}]
       11 GETTABLEKS                       R12 R0 K10 ["layoutOrderIterator"]
       13 NAMECALL                         R12 R12 K11 ["getNextOrder"]
       15 CALL                             R12 1 1
       16 SETTABLEKS                       R12 R11 K5 ["LayoutOrder"]
       18 GETIMPORT                        R12 K14 [UDim2.fromOffset]
       20 GETUPVAL                         R13 1
       21 GETTABLEKS                       R13 R13 K15 ["TIMELINE_HEIGHT"]
       23 GETUPVAL                         R14 1
       24 GETTABLEKS                       R14 R14 K15 ["TIMELINE_HEIGHT"]
       26 CALL                             R12 2 1
       27 SETTABLEKS                       R12 R11 K6 ["Size"]
       29 DUPTABLE                         R12 K17 [{"Button"}]
       30 GETUPVAL                         R13 0
       31 GETTABLEKS                       R13 R13 K3 ["createElement"]
       33 GETUPVAL                         R14 2
       34 DUPTABLE                         R15 K21 [{["ZIndex"] = 1, ["Size"], ["Style"], ["OnClick"]}]
       35 GETIMPORT                        R16 K23 [UDim2.fromScale]
       37 LOADN                            R17 1
       38 LOADN                            R18 1
       39 CALL                             R16 2 1
       40 SETTABLEKS                       R16 R15 K6 ["Size"]
       42 JUMPIFNOT                        R1 ; [+3]
       43 GETTABLEKS                       R16 R8 K24 ["ActiveControl"]
       45 JUMPIF                           R16 ; [+2]
       46 GETTABLEKS                       R16 R8 K25 ["MediaControl"]
       48 SETTABLEKS                       R16 R15 K19 ["Style"]
       50 NEWCLOSURE                       R16 P0
       51 CAPTURE                          VAL R0
       52 CAPTURE                          VAL R1
       53 CAPTURE                          UPVAL U1
       54 CAPTURE                          VAL R4
       55 SETTABLEKS                       R16 R15 K20 ["OnClick"]
       57 DUPTABLE                         R16 K28 [{"Image", "Tooltip"}]
       58 GETUPVAL                         R17 0
       59 GETTABLEKS                       R17 R17 K3 ["createElement"]
       61 LOADK                            R18 K29 ["ImageLabel"]
       62 DUPTABLE                         R19 K31 [{["BackgroundTransparency"] = 1, ["Size"], ["Image"], ["ImageColor3"]}]
       63 GETIMPORT                        R20 K23 [UDim2.fromScale]
       65 LOADN                            R21 1
       66 LOADN                            R22 1
       67 CALL                             R20 2 1
       68 SETTABLEKS                       R20 R19 K6 ["Size"]
       70 JUMPIFNOT                        R1 ; [+2]
       71 MOVE                             R20 R2
       72 JUMP                             ; [+1]
       73 MOVE                             R20 R3
       74 SETTABLEKS                       R20 R19 K26 ["Image"]
       76 JUMPIFNOT                        R1 ; [+3]
       77 GETTABLEKS                       R20 R5 K32 ["iconHighlightColor"]
       79 JUMPIF                           R20 ; [+2]
       80 GETTABLEKS                       R20 R5 K33 ["iconColor"]
       82 SETTABLEKS                       R20 R19 K30 ["ImageColor3"]
       84 CALL                             R17 2 1
       85 SETTABLEKS                       R17 R16 K26 ["Image"]
       87 GETUPVAL                         R17 0
       88 GETTABLEKS                       R17 R17 K3 ["createElement"]
       90 GETUPVAL                         R18 3
       91 DUPTABLE                         R19 K35 [{"TextKey"}]
       92 JUMPIFNOT                        R1 ; [+2]
       93 MOVE                             R20 R6
       94 JUMP                             ; [+1]
       95 MOVE                             R20 R7
       96 SETTABLEKS                       R20 R19 K34 ["TextKey"]
       98 CALL                             R17 2 1
       99 SETTABLEKS                       R17 R16 K27 ["Tooltip"]
      101 CALL                             R13 3 1
      102 SETTABLEKS                       R13 R12 K16 ["Button"]
      104 CALL                             R9 3 -1
      105 RETURN                           R9 -1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["IsLooping"]
        6 GETTABLEKS                       R5 R1 K3 ["PlayState"]
        8 GETUPVAL                         R6 0
        9 GETTABLEKS                       R6 R6 K4 ["PLAY_STATE"]
       11 GETTABLEKS                       R6 R6 K5 ["Reverse"]
       13 JUMPIFEQ                         R5 R6 ; [+2]
       15 LOADB                            R4 0 +1
       16 LOADB                            R4 1
       17 GETTABLEKS                       R6 R1 K3 ["PlayState"]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K4 ["PLAY_STATE"]
       22 GETTABLEKS                       R7 R7 K6 ["Play"]
       24 JUMPIFEQ                         R6 R7 ; [+2]
       26 LOADB                            R5 0 +1
       27 LOADB                            R5 1
       28 GETTABLEKS                       R6 R1 K7 ["LayoutOrder"]
       30 GETTABLEKS                       R7 R1 K8 ["SkipBackward"]
       32 GETTABLEKS                       R8 R1 K9 ["SkipForward"]
       34 GETTABLEKS                       R9 R1 K10 ["ToggleLooping"]
       36 GETTABLEKS                       R10 R1 K11 ["GoToFirstFrame"]
       38 GETTABLEKS                       R11 R1 K12 ["GoToLastFrame"]
       40 GETTABLEKS                       R12 R2 K13 ["playbackTheme"]
       42 GETUPVAL                         R13 1
       43 GETTABLEKS                       R13 R13 K14 ["new"]
       45 CALL                             R13 0 1
       46 SETTABLEKS                       R13 R0 K15 ["layoutOrderIterator"]
       48 GETUPVAL                         R13 2
       49 GETTABLEKS                       R13 R13 K16 ["createElement"]
       51 LOADK                            R14 K17 ["Frame"]
       52 DUPTABLE                         R15 K21 [{["BackgroundTransparency"] = 1, ["LayoutOrder"], ["Size"]}]
       53 SETTABLEKS                       R6 R15 K7 ["LayoutOrder"]
       55 GETIMPORT                        R16 K24 [UDim2.fromOffset]
       57 GETUPVAL                         R17 0
       58 GETTABLEKS                       R17 R17 K25 ["CONTROLS_WIDTH"]
       60 GETUPVAL                         R18 0
       61 GETTABLEKS                       R18 R18 K26 ["TIMELINE_HEIGHT"]
       63 CALL                             R16 2 1
       64 SETTABLEKS                       R16 R15 K20 ["Size"]
       66 DUPTABLE                         R16 K29 [{"Layout", "GoToFirstFrame", "SkipBackward", "Reverse", "Play", "SkipForward", "GoToLastFrame", "Loop"}]
       67 GETUPVAL                         R17 2
       68 GETTABLEKS                       R17 R17 K16 ["createElement"]
       70 LOADK                            R18 K30 ["UIListLayout"]
       71 DUPTABLE                         R19 K35 [{"FillDirection", "HorizontalAlignment", "SortOrder", "VerticalAlignment"}]
       72 GETIMPORT                        R20 K38 [Enum.FillDirection.Horizontal]
       74 SETTABLEKS                       R20 R19 K31 ["FillDirection"]
       76 GETIMPORT                        R20 K40 [Enum.HorizontalAlignment.Left]
       78 SETTABLEKS                       R20 R19 K32 ["HorizontalAlignment"]
       80 GETIMPORT                        R20 K41 [Enum.SortOrder.LayoutOrder]
       82 SETTABLEKS                       R20 R19 K33 ["SortOrder"]
       84 GETIMPORT                        R20 K43 [Enum.VerticalAlignment.Center]
       86 SETTABLEKS                       R20 R19 K34 ["VerticalAlignment"]
       88 CALL                             R17 2 1
       89 SETTABLEKS                       R17 R16 K27 ["Layout"]
       91 GETTABLEKS                       R19 R12 K44 ["goToFirstFrame"]
       93 MOVE                             R20 R10
       94 MOVE                             R21 R12
       95 LOADK                            R22 K11 ["GoToFirstFrame"]
       96 NAMECALL                         R17 R0 K45 ["makeButton"]
       98 CALL                             R17 5 1
       99 SETTABLEKS                       R17 R16 K11 ["GoToFirstFrame"]
      101 GETTABLEKS                       R19 R12 K46 ["skipBackward"]
      103 MOVE                             R20 R7
      104 MOVE                             R21 R12
      105 LOADK                            R22 K8 ["SkipBackward"]
      106 NAMECALL                         R17 R0 K45 ["makeButton"]
      108 CALL                             R17 5 1
      109 SETTABLEKS                       R17 R16 K8 ["SkipBackward"]
      111 MOVE                             R19 R4
      112 GETTABLEKS                       R20 R12 K47 ["pause"]
      114 GETTABLEKS                       R21 R12 K48 ["reverse"]
      116 GETUPVAL                         R22 0
      117 GETTABLEKS                       R22 R22 K4 ["PLAY_STATE"]
      119 GETTABLEKS                       R22 R22 K5 ["Reverse"]
      121 MOVE                             R23 R12
      122 LOADK                            R24 K49 ["Pause"]
      123 LOADK                            R25 K5 ["Reverse"]
      124 NAMECALL                         R17 R0 K50 ["makePlayToggle"]
      126 CALL                             R17 8 1
      127 SETTABLEKS                       R17 R16 K5 ["Reverse"]
      129 MOVE                             R19 R5
      130 GETTABLEKS                       R20 R12 K47 ["pause"]
      132 GETTABLEKS                       R21 R12 K51 ["play"]
      134 GETUPVAL                         R22 0
      135 GETTABLEKS                       R22 R22 K4 ["PLAY_STATE"]
      137 GETTABLEKS                       R22 R22 K6 ["Play"]
      139 MOVE                             R23 R12
      140 LOADK                            R24 K49 ["Pause"]
      141 LOADK                            R25 K6 ["Play"]
      142 NAMECALL                         R17 R0 K50 ["makePlayToggle"]
      144 CALL                             R17 8 1
      145 SETTABLEKS                       R17 R16 K6 ["Play"]
      147 GETTABLEKS                       R19 R12 K52 ["skipForward"]
      149 MOVE                             R20 R8
      150 MOVE                             R21 R12
      151 LOADK                            R22 K9 ["SkipForward"]
      152 NAMECALL                         R17 R0 K45 ["makeButton"]
      154 CALL                             R17 5 1
      155 SETTABLEKS                       R17 R16 K9 ["SkipForward"]
      157 GETTABLEKS                       R19 R12 K53 ["goToLastFrame"]
      159 MOVE                             R20 R11
      160 MOVE                             R21 R12
      161 LOADK                            R22 K12 ["GoToLastFrame"]
      162 NAMECALL                         R17 R0 K45 ["makeButton"]
      164 CALL                             R17 5 1
      165 SETTABLEKS                       R17 R16 K12 ["GoToLastFrame"]
      167 MOVE                             R19 R3
      168 GETTABLEKS                       R20 R12 K54 ["loop"]
      170 GETTABLEKS                       R21 R12 K54 ["loop"]
      172 MOVE                             R22 R9
      173 MOVE                             R23 R12
      174 LOADK                            R24 K10 ["ToggleLooping"]
      175 NAMECALL                         R17 R0 K55 ["makeToggle"]
      177 CALL                             R17 7 1
      178 SETTABLEKS                       R17 R16 K28 ["Loop"]
      180 CALL                             R13 3 -1
      181 RETURN                           R13 -1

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
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Util"]
       31 GETTABLEKS                       R6 R6 K13 ["Constants"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K12 ["Util"]
       40 GETTABLEKS                       R7 R7 K14 ["LayoutOrderIterator"]
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R7 R2 K15 ["UI"]
       45 GETTABLEKS                       R7 R7 K16 ["Button"]
       47 GETIMPORT                        R8 K5 [require]
       49 GETTABLEKS                       R9 R0 K11 ["Src"]
       51 GETTABLEKS                       R9 R9 K17 ["Components"]
       53 GETTABLEKS                       R9 R9 K18 ["Tooltip"]
       55 CALL                             R8 1 1
       56 GETTABLEKS                       R9 R1 K19 ["PureComponent"]
       58 LOADK                            R11 K20 ["MediaControls"]
       59 NAMECALL                         R9 R9 K21 ["extend"]
       61 CALL                             R9 2 1
       62 DUPCLOSURE                       R10 K22 [PROTO_0]
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R8
       67 SETTABLEKS                       R10 R9 K23 ["makeButton"]
       69 DUPCLOSURE                       R10 K24 [PROTO_1]
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R8
       74 SETTABLEKS                       R10 R9 K25 ["makeToggle"]
       76 DUPCLOSURE                       R10 K26 [PROTO_3]
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R8
       81 SETTABLEKS                       R10 R9 K27 ["makePlayToggle"]
       83 DUPCLOSURE                       R10 K28 [PROTO_4]
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R1
       87 SETTABLEKS                       R10 R9 K29 ["render"]
       89 MOVE                             R10 R4
       90 DUPTABLE                         R11 K31 [{"Stylizer"}]
       91 GETTABLEKS                       R12 R3 K30 ["Stylizer"]
       93 SETTABLEKS                       R12 R11 K30 ["Stylizer"]
       95 CALL                             R10 1 1
       96 MOVE                             R11 R9
       97 CALL                             R10 1 1
       98 MOVE                             R9 R10
       99 RETURN                           R9 1
