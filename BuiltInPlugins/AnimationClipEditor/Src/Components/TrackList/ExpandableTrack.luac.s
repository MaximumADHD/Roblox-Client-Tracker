PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnExpandToggled"]
        5 JUMPIFNOT                        R0 ; [+12]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["OnExpandToggled"]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K0 ["props"]
       14 GETTABLEKS                       R2 R2 K2 ["Expanded"]
       16 NOT                              R1 R2
       17 CALL                             R0 1 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["isDoubleClick"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["onExpandToggled"]
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 1
       10 GETTABLEKS                       R0 R0 K2 ["props"]
       12 GETTABLEKS                       R0 R0 K3 ["OnTrackSelected"]
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETUPVAL                         R0 1
       16 GETTABLEKS                       R0 R0 K2 ["props"]
       18 GETTABLEKS                       R0 R0 K3 ["OnTrackSelected"]
       20 CALL                             R0 0 0
       21 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnContextButtonClick"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 0
        7 GETTABLEKS                       R0 R0 K0 ["props"]
        9 GETTABLEKS                       R0 R0 K1 ["OnContextButtonClick"]
       11 CALL                             R0 0 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 CALL                             R1 0 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R0 K1 ["onExpandToggled"]
        8 NEWCLOSURE                       R2 P1
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R2 R0 K2 ["onTrackSelected"]
       13 NEWCLOSURE                       R2 P2
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R0 K3 ["onContextButtonClick"]
       17 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["LayoutOrder"]
        6 GETTABLEKS                       R5 R1 K4 ["Indent"]
        8 ORK                              R4 R5 K3 [0]
        9 GETTABLEKS                       R5 R1 K5 ["Name"]
       11 GETTABLEKS                       R6 R2 K6 ["trackTheme"]
       13 GETTABLEKS                       R7 R6 K7 ["arrow"]
       15 GETTABLEKS                       R9 R1 K9 ["Expanded"]
       17 ORK                              R8 R9 K8 [False]
       18 GETTABLEKS                       R10 R1 K10 ["Selected"]
       20 ORK                              R9 R10 K8 [False]
       21 GETUPVAL                         R10 0
       22 GETTABLEKS                       R10 R10 K11 ["createElement"]
       24 GETUPVAL                         R11 1
       25 DUPTABLE                         R12 K13 [{"Selected", "Height", "Indent", "LayoutOrder"}]
       26 SETTABLEKS                       R9 R12 K10 ["Selected"]
       28 GETUPVAL                         R13 2
       29 GETTABLEKS                       R13 R13 K14 ["TRACK_HEIGHT"]
       31 SETTABLEKS                       R13 R12 K12 ["Height"]
       33 SETTABLEKS                       R4 R12 K4 ["Indent"]
       35 SETTABLEKS                       R3 R12 K2 ["LayoutOrder"]
       37 DUPTABLE                         R13 K18 [{"Arrow", "NameLabel", "ContextButton"}]
       38 GETUPVAL                         R14 0
       39 GETTABLEKS                       R14 R14 K11 ["createElement"]
       41 LOADK                            R15 K19 ["ImageButton"]
       42 NEWTABLE                         R16 8 0
       44 GETIMPORT                        R17 K22 [UDim2.fromOffset]
       46 GETUPVAL                         R18 2
       47 GETTABLEKS                       R18 R18 K23 ["ARROW_SIZE"]
       49 GETUPVAL                         R19 2
       50 GETTABLEKS                       R19 R19 K23 ["ARROW_SIZE"]
       52 CALL                             R17 2 1
       53 SETTABLEKS                       R17 R16 K24 ["Size"]
       55 GETIMPORT                        R17 K27 [Vector2.new]
       57 LOADN                            R18 0
       58 LOADK                            R19 K28 [0.5]
       59 CALL                             R17 2 1
       60 SETTABLEKS                       R17 R16 K29 ["AnchorPoint"]
       62 GETIMPORT                        R17 K30 [UDim2.new]
       64 LOADN                            R18 0
       65 GETUPVAL                         R20 2
       66 GETTABLEKS                       R20 R20 K23 ["ARROW_SIZE"]
       68 DIVK                             R19 R20 K31 [2]
       69 LOADK                            R20 K28 [0.5]
       70 LOADN                            R21 0
       71 CALL                             R17 4 1
       72 SETTABLEKS                       R17 R16 K32 ["Position"]
       74 LOADN                            R17 1
       75 SETTABLEKS                       R17 R16 K33 ["BackgroundTransparency"]
       77 JUMPIFNOT                        R8 ; [+3]
       78 GETTABLEKS                       R17 R7 K34 ["expanded"]
       80 JUMPIF                           R17 ; [+2]
       81 GETTABLEKS                       R17 R7 K35 ["collapsed"]
       83 SETTABLEKS                       R17 R16 K36 ["Image"]
       85 JUMPIFNOT                        R9 ; [+3]
       86 GETTABLEKS                       R17 R6 K37 ["selectedTextColor"]
       88 JUMPIF                           R17 ; [+2]
       89 GETTABLEKS                       R17 R6 K38 ["textColor"]
       91 SETTABLEKS                       R17 R16 K39 ["ImageColor3"]
       93 GETIMPORT                        R17 K43 [Enum.ScaleType.Fit]
       95 SETTABLEKS                       R17 R16 K41 ["ScaleType"]
       97 GETUPVAL                         R17 0
       98 GETTABLEKS                       R17 R17 K44 ["Event"]
      100 GETTABLEKS                       R17 R17 K45 ["Activated"]
      102 GETTABLEKS                       R18 R0 K46 ["onExpandToggled"]
      104 SETTABLE                         R18 R16 R17
      105 CALL                             R14 2 1
      106 SETTABLEKS                       R14 R13 K15 ["Arrow"]
      108 GETUPVAL                         R14 0
      109 GETTABLEKS                       R14 R14 K11 ["createElement"]
      111 LOADK                            R15 K47 ["TextButton"]
      112 NEWTABLE                         R16 16 0
      114 GETIMPORT                        R17 K30 [UDim2.new]
      116 LOADN                            R18 1
      117 GETUPVAL                         R21 2
      118 GETTABLEKS                       R21 R21 K48 ["TRACKLIST_BUTTON_SIZE"]
      120 MINUS                            R20 R21
      121 GETUPVAL                         R22 2
      122 GETTABLEKS                       R22 R22 K23 ["ARROW_SIZE"]
      124 MULK                             R21 R22 K31 [2]
      125 SUB                              R19 R20 R21
      126 LOADN                            R20 1
      127 LOADN                            R21 0
      128 CALL                             R17 4 1
      129 SETTABLEKS                       R17 R16 K24 ["Size"]
      131 GETIMPORT                        R17 K22 [UDim2.fromOffset]
      133 GETUPVAL                         R19 2
      134 GETTABLEKS                       R19 R19 K23 ["ARROW_SIZE"]
      136 MULK                             R18 R19 K31 [2]
      137 LOADN                            R19 0
      138 CALL                             R17 2 1
      139 SETTABLEKS                       R17 R16 K32 ["Position"]
      141 LOADN                            R17 1
      142 SETTABLEKS                       R17 R16 K33 ["BackgroundTransparency"]
      144 LOADB                            R17 0
      145 SETTABLEKS                       R17 R16 K49 ["AutoButtonColor"]
      147 SETTABLEKS                       R5 R16 K50 ["Text"]
      149 GETTABLEKS                       R17 R2 K51 ["font"]
      151 SETTABLEKS                       R17 R16 K52 ["Font"]
      153 GETTABLEKS                       R17 R6 K53 ["textSize"]
      155 SETTABLEKS                       R17 R16 K54 ["TextSize"]
      157 JUMPIFNOT                        R9 ; [+3]
      158 GETTABLEKS                       R17 R6 K37 ["selectedTextColor"]
      160 JUMPIF                           R17 ; [+2]
      161 GETTABLEKS                       R17 R6 K38 ["textColor"]
      163 SETTABLEKS                       R17 R16 K55 ["TextColor3"]
      165 GETIMPORT                        R17 K58 [Enum.TextXAlignment.Left]
      167 SETTABLEKS                       R17 R16 K56 ["TextXAlignment"]
      169 GETUPVAL                         R17 0
      170 GETTABLEKS                       R17 R17 K44 ["Event"]
      172 GETTABLEKS                       R17 R17 K45 ["Activated"]
      174 GETTABLEKS                       R18 R0 K59 ["onTrackSelected"]
      176 SETTABLE                         R18 R16 R17
      177 CALL                             R14 2 1
      178 SETTABLEKS                       R14 R13 K16 ["NameLabel"]
      180 GETUPVAL                         R14 0
      181 GETTABLEKS                       R14 R14 K11 ["createElement"]
      183 GETUPVAL                         R15 3
      184 DUPTABLE                         R16 K62 [{"AnchorPoint", "Position", "TrackSelected", "OnActivated"}]
      185 GETIMPORT                        R17 K27 [Vector2.new]
      187 LOADN                            R18 1
      188 LOADK                            R19 K28 [0.5]
      189 CALL                             R17 2 1
      190 SETTABLEKS                       R17 R16 K29 ["AnchorPoint"]
      192 GETIMPORT                        R17 K30 [UDim2.new]
      194 LOADN                            R18 1
      195 GETUPVAL                         R20 2
      196 GETTABLEKS                       R20 R20 K63 ["TRACKLIST_RIGHT_PADDING"]
      198 MINUS                            R19 R20
      199 LOADK                            R20 K28 [0.5]
      200 LOADN                            R21 0
      201 CALL                             R17 4 1
      202 SETTABLEKS                       R17 R16 K32 ["Position"]
      204 SETTABLEKS                       R9 R16 K60 ["TrackSelected"]
      206 GETTABLEKS                       R17 R0 K64 ["onContextButtonClick"]
      208 SETTABLEKS                       R17 R16 K61 ["OnActivated"]
      210 CALL                             R14 2 1
      211 SETTABLEKS                       R14 R13 K17 ["ContextButton"]
      213 CALL                             R10 3 -1
      214 RETURN                           R10 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["DoubleClickDetector"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K12 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K13 ["withContext"]
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K8 ["Src"]
       38 GETTABLEKS                       R7 R7 K14 ["Components"]
       40 GETTABLEKS                       R7 R7 K15 ["TrackList"]
       42 GETTABLEKS                       R7 R7 K16 ["TrackListEntry"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETTABLEKS                       R8 R0 K8 ["Src"]
       49 GETTABLEKS                       R8 R8 K14 ["Components"]
       51 GETTABLEKS                       R8 R8 K17 ["ContextButton"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K8 ["Src"]
       58 GETTABLEKS                       R9 R9 K9 ["Util"]
       60 GETTABLEKS                       R9 R9 K18 ["Constants"]
       62 CALL                             R8 1 1
       63 GETTABLEKS                       R9 R1 K19 ["PureComponent"]
       65 LOADK                            R11 K20 ["ExpandableTrack"]
       66 NAMECALL                         R9 R9 K21 ["extend"]
       68 CALL                             R9 2 1
       69 DUPCLOSURE                       R10 K22 [PROTO_3]
       70 CAPTURE                          VAL R2
       71 SETTABLEKS                       R10 R9 K23 ["init"]
       73 DUPCLOSURE                       R10 K24 [PROTO_4]
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R7
       78 SETTABLEKS                       R10 R9 K25 ["render"]
       80 MOVE                             R10 R5
       81 DUPTABLE                         R11 K27 [{"Stylizer"}]
       82 GETTABLEKS                       R12 R4 K26 ["Stylizer"]
       84 SETTABLEKS                       R12 R11 K26 ["Stylizer"]
       86 CALL                             R10 1 1
       87 MOVE                             R11 R9
       88 CALL                             R10 1 1
       89 MOVE                             R9 R10
       90 RETURN                           R9 1
