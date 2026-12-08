PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 JUMPIFNOT                        R1 ; [+7]
        3 GETTABLEKS                       R3 R2 K1 ["Mouse"]
        5 LOADK                            R5 K2 ["PointingHand"]
        6 NAMECALL                         R3 R3 K3 ["__pushCursor"]
        8 CALL                             R3 2 0
        9 JUMP                             ; [+5]
       10 GETTABLEKS                       R3 R2 K1 ["Mouse"]
       12 NAMECALL                         R3 R3 K4 ["__resetCursor"]
       14 CALL                             R3 1 0
       15 DUPTABLE                         R5 K6 [{"Hovering"}]
       16 SETTABLEKS                       R1 R5 K5 ["Hovering"]
       18 NAMECALL                         R3 R0 K7 ["setState"]
       20 CALL                             R3 2 0
       21 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 1
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["mouseHoverChanged"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["OnClicked"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["Index"]
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R0 K2 ["state"]
        6 GETTABLEKS                       R3 R3 K3 ["Hovering"]
        8 GETTABLEKS                       R4 R0 K0 ["props"]
       10 GETTABLEKS                       R4 R4 K4 ["Selected"]
       12 OR                               R5 R3 R4
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K5 ["createElement"]
       16 LOADK                            R7 K6 ["Frame"]
       17 NEWTABLE                         R8 8 0
       19 GETIMPORT                        R9 K9 [UDim2.new]
       21 LOADN                            R10 1
       22 LOADN                            R11 0
       23 LOADN                            R12 0
       24 GETUPVAL                         R13 1
       25 GETTABLEKS                       R13 R13 K10 ["MENU_ENTRY_HEIGHT"]
       27 CALL                             R9 4 1
       28 SETTABLEKS                       R9 R8 K11 ["Size"]
       30 JUMPIFNOT                        R5 ; [+5]
       31 GETTABLEKS                       R9 R2 K12 ["menuEntry"]
       33 GETTABLEKS                       R9 R9 K13 ["hover"]
       35 JUMPIF                           R9 ; [+4]
       36 GETTABLEKS                       R9 R2 K14 ["menuBar"]
       38 GETTABLEKS                       R9 R9 K15 ["backgroundColor"]
       40 SETTABLEKS                       R9 R8 K16 ["BackgroundColor3"]
       42 LOADN                            R9 0
       43 SETTABLEKS                       R9 R8 K17 ["BorderSizePixel"]
       45 GETUPVAL                         R9 0
       46 GETTABLEKS                       R9 R9 K18 ["Event"]
       48 GETTABLEKS                       R9 R9 K19 ["MouseEnter"]
       50 NEWCLOSURE                       R10 P0
       51 CAPTURE                          VAL R0
       52 SETTABLE                         R10 R8 R9
       53 GETUPVAL                         R9 0
       54 GETTABLEKS                       R9 R9 K18 ["Event"]
       56 GETTABLEKS                       R9 R9 K20 ["MouseLeave"]
       58 NEWCLOSURE                       R10 P1
       59 CAPTURE                          VAL R0
       60 SETTABLE                         R10 R8 R9
       61 DUPTABLE                         R9 K24 [{"Highlight", "Title", "Error"}]
       62 GETUPVAL                         R10 0
       63 GETTABLEKS                       R10 R10 K5 ["createElement"]
       65 LOADK                            R11 K6 ["Frame"]
       66 DUPTABLE                         R12 K29 [{["ZIndex"] = 1, ["Size"], ["BorderSizePixel"] = 0, ["BackgroundColor3"], ["BackgroundTransparency"]}]
       67 GETIMPORT                        R13 K31 [UDim2.fromScale]
       69 LOADN                            R14 1
       70 LOADN                            R15 1
       71 CALL                             R13 2 1
       72 SETTABLEKS                       R13 R12 K11 ["Size"]
       74 GETTABLEKS                       R13 R2 K12 ["menuEntry"]
       76 GETTABLEKS                       R13 R13 K32 ["highlight"]
       78 SETTABLEKS                       R13 R12 K16 ["BackgroundColor3"]
       80 JUMPIFNOT                        R4 ; [+2]
       81 LOADN                            R13 0
       82 JUMP                             ; [+1]
       83 LOADN                            R13 1
       84 SETTABLEKS                       R13 R12 K28 ["BackgroundTransparency"]
       86 CALL                             R10 2 1
       87 SETTABLEKS                       R10 R9 K21 ["Highlight"]
       89 GETUPVAL                         R10 0
       90 GETTABLEKS                       R10 R10 K5 ["createElement"]
       92 LOADK                            R11 K33 ["TextButton"]
       93 GETUPVAL                         R12 2
       94 GETTABLEKS                       R12 R12 K34 ["Dictionary"]
       96 GETTABLEKS                       R12 R12 K35 ["join"]
       98 GETTABLEKS                       R13 R2 K36 ["fontStyle"]
      100 GETTABLEKS                       R13 R13 K22 ["Title"]
      102 NEWTABLE                         R14 16 0
      104 LOADN                            R15 2
      105 SETTABLEKS                       R15 R14 K25 ["ZIndex"]
      107 GETIMPORT                        R15 K9 [UDim2.new]
      109 LOADN                            R16 1
      110 LOADN                            R17 -15
      111 LOADN                            R18 1
      112 LOADN                            R19 0
      113 CALL                             R15 4 1
      114 SETTABLEKS                       R15 R14 K11 ["Size"]
      116 GETIMPORT                        R15 K38 [UDim2.fromOffset]
      118 LOADN                            R16 15
      119 LOADN                            R17 0
      120 CALL                             R15 2 1
      121 SETTABLEKS                       R15 R14 K39 ["Position"]
      123 LOADN                            R15 1
      124 SETTABLEKS                       R15 R14 K28 ["BackgroundTransparency"]
      126 LOADN                            R15 0
      127 SETTABLEKS                       R15 R14 K17 ["BorderSizePixel"]
      129 GETIMPORT                        R15 K43 [Enum.TextXAlignment.Left]
      131 SETTABLEKS                       R15 R14 K41 ["TextXAlignment"]
      133 GETIMPORT                        R15 K46 [Enum.TextYAlignment.Center]
      135 SETTABLEKS                       R15 R14 K44 ["TextYAlignment"]
      137 GETUPVAL                         R16 3
      138 JUMPIFNOT                        R16 ; [+6]
      139 JUMPIFNOT                        R4 ; [+5]
      140 GETTABLEKS                       R15 R2 K12 ["menuEntry"]
      142 GETTABLEKS                       R15 R15 K47 ["text"]
      144 JUMP                             ; [+1]
      145 LOADNIL                          R15
      146 SETTABLEKS                       R15 R14 K48 ["TextColor3"]
      148 GETTABLEKS                       R15 R0 K0 ["props"]
      150 GETTABLEKS                       R15 R15 K22 ["Title"]
      152 SETTABLEKS                       R15 R14 K49 ["Text"]
      154 JUMPIFNOT                        R4 ; [+3]
      155 GETIMPORT                        R15 K52 [Enum.Font.SourceSansSemibold]
      157 JUMPIF                           R15 ; [+2]
      158 GETIMPORT                        R15 K54 [Enum.Font.SourceSans]
      160 SETTABLEKS                       R15 R14 K50 ["Font"]
      162 GETUPVAL                         R15 0
      163 GETTABLEKS                       R15 R15 K18 ["Event"]
      165 GETTABLEKS                       R15 R15 K55 ["Activated"]
      167 NEWCLOSURE                       R16 P2
      168 CAPTURE                          VAL R0
      169 SETTABLE                         R16 R14 R15
      170 CALL                             R12 2 -1
      171 CALL                             R10 -1 1
      172 SETTABLEKS                       R10 R9 K22 ["Title"]
      174 GETUPVAL                         R10 0
      175 GETTABLEKS                       R10 R10 K5 ["createElement"]
      177 LOADK                            R11 K56 ["ImageLabel"]
      178 DUPTABLE                         R12 K61 [{["ZIndex"] = 3, ["Visible"], ["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Image"]}]
      179 GETTABLEKS                       R13 R0 K0 ["props"]
      181 GETTABLEKS                       R13 R13 K23 ["Error"]
      183 JUMPIF                           R13 ; [+6]
      184 GETTABLEKS                       R13 R0 K0 ["props"]
      186 GETTABLEKS                       R13 R13 K62 ["Warning"]
      188 JUMPIF                           R13 ; [+1]
      189 LOADB                            R13 0
      190 SETTABLEKS                       R13 R12 K58 ["Visible"]
      192 GETIMPORT                        R13 K38 [UDim2.fromOffset]
      194 LOADN                            R14 18
      195 LOADN                            R15 18
      196 CALL                             R13 2 1
      197 SETTABLEKS                       R13 R12 K11 ["Size"]
      199 GETIMPORT                        R13 K9 [UDim2.new]
      201 LOADN                            R14 1
      202 LOADN                            R15 -12
      203 LOADK                            R16 K63 [0.5]
      204 LOADN                            R17 0
      205 CALL                             R13 4 1
      206 SETTABLEKS                       R13 R12 K39 ["Position"]
      208 GETIMPORT                        R13 K65 [Vector2.new]
      210 LOADN                            R14 1
      211 LOADK                            R15 K63 [0.5]
      212 CALL                             R13 2 1
      213 SETTABLEKS                       R13 R12 K59 ["AnchorPoint"]
      215 GETTABLEKS                       R14 R0 K0 ["props"]
      217 GETTABLEKS                       R14 R14 K23 ["Error"]
      219 JUMPIFNOT                        R14 ; [+4]
      220 GETUPVAL                         R13 1
      221 GETTABLEKS                       R13 R13 K66 ["ERROR_IMAGE"]
      223 JUMPIF                           R13 ; [+3]
      224 GETUPVAL                         R13 1
      225 GETTABLEKS                       R13 R13 K67 ["WARNING_IMAGE"]
      227 SETTABLEKS                       R13 R12 K60 ["Image"]
      229 CALL                             R10 2 1
      230 SETTABLEKS                       R10 R9 K23 ["Error"]
      232 CALL                             R6 3 -1
      233 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Flags"]
       15 GETTABLEKS                       R2 R2 K7 ["getFFlagGameSettingsFixMoreLayoutIssues"]
       17 CALL                             R1 1 1
       18 CALL                             R1 0 1
       19 GETIMPORT                        R2 K4 [require]
       21 GETTABLEKS                       R3 R0 K8 ["Packages"]
       23 GETTABLEKS                       R3 R3 K9 ["Roact"]
       25 CALL                             R2 1 1
       26 GETIMPORT                        R3 K4 [require]
       28 GETTABLEKS                       R4 R0 K8 ["Packages"]
       30 GETTABLEKS                       R4 R4 K10 ["Framework"]
       32 CALL                             R3 1 1
       33 GETIMPORT                        R4 K4 [require]
       35 GETTABLEKS                       R5 R0 K8 ["Packages"]
       37 GETTABLEKS                       R5 R5 K11 ["Cryo"]
       39 CALL                             R4 1 1
       40 GETTABLEKS                       R5 R3 K12 ["ContextServices"]
       42 GETTABLEKS                       R6 R5 K13 ["withContext"]
       44 GETIMPORT                        R7 K4 [require]
       46 GETTABLEKS                       R8 R0 K5 ["Src"]
       48 GETTABLEKS                       R8 R8 K14 ["Util"]
       50 GETTABLEKS                       R8 R8 K15 ["DEPRECATED_Constants"]
       52 CALL                             R7 1 1
       53 GETTABLEKS                       R8 R2 K16 ["PureComponent"]
       55 LOADK                            R10 K17 ["MenuEntry"]
       56 NAMECALL                         R8 R8 K18 ["extend"]
       58 CALL                             R8 2 1
       59 DUPCLOSURE                       R9 K19 [PROTO_0]
       60 SETTABLEKS                       R9 R8 K20 ["mouseHoverChanged"]
       62 DUPCLOSURE                       R9 K21 [PROTO_4]
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R7
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R1
       67 SETTABLEKS                       R9 R8 K22 ["render"]
       69 MOVE                             R9 R6
       70 DUPTABLE                         R10 K25 [{"Stylizer", "Mouse"}]
       71 GETTABLEKS                       R11 R5 K23 ["Stylizer"]
       73 SETTABLEKS                       R11 R10 K23 ["Stylizer"]
       75 GETTABLEKS                       R11 R5 K24 ["Mouse"]
       77 SETTABLEKS                       R11 R10 K24 ["Mouse"]
       79 CALL                             R9 1 1
       80 MOVE                             R10 R8
       81 CALL                             R9 1 1
       82 MOVE                             R8 R9
       83 RETURN                           R8 1
