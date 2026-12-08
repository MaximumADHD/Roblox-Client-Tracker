PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["instances"]
        4 JUMPIFNOT                        R1 ; [+16]
        5 GETTABLEKS                       R2 R0 K0 ["props"]
        7 GETTABLEKS                       R2 R2 K1 ["instances"]
        9 LENGTH                           R1 R2
       10 LOADN                            R2 0
       11 JUMPIFNOTLT                      R2 R1 ; [+9]
       13 GETTABLEKS                       R2 R0 K0 ["props"]
       15 GETTABLEKS                       R2 R2 K1 ["instances"]
       17 GETTABLEN                        R1 R2 1
       18 GETTABLEKS                       R1 R1 K2 ["Name"]
       20 RETURN                           R1 1
       21 LOADK                            R1 K3 [""]
       22 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["title"]
        6 JUMPIF                           R3 ; [+3]
        7 NAMECALL                         R3 R0 K3 ["getName"]
        9 CALL                             R3 1 1
       10 LOADB                            R4 1
       11 GETTABLEKS                       R5 R1 K4 ["ShowTitle"]
       13 JUMPIFEQKNIL                     R5 ; [+3]
       15 GETTABLEKS                       R4 R1 K5 ["showTitle"]
       17 GETTABLEKS                       R5 R1 K6 ["Position"]
       19 JUMPIF                           R5 ; [+5]
       20 GETIMPORT                        R5 K9 [UDim2.fromScale]
       22 LOADN                            R6 1
       23 LOADN                            R7 1
       24 CALL                             R5 2 1
       25 GETTABLEKS                       R7 R1 K11 ["titleHeight"]
       27 ORK                              R6 R7 K10 [24]
       28 GETTABLEKS                       R8 R1 K13 ["titlePadding"]
       30 ORK                              R7 R8 K12 [12]
       31 GETTABLEKS                       R9 R1 K15 ["LayoutOrder"]
       33 ORK                              R8 R9 K14 [1]
       34 GETUPVAL                         R9 0
       35 GETTABLEKS                       R9 R9 K16 ["createElement"]
       37 LOADK                            R10 K17 ["Frame"]
       38 DUPTABLE                         R11 K20 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["LayoutOrder"]}]
       39 GETTABLEKS                       R12 R1 K19 ["Size"]
       41 SETTABLEKS                       R12 R11 K19 ["Size"]
       43 SETTABLEKS                       R5 R11 K6 ["Position"]
       45 SETTABLEKS                       R8 R11 K15 ["LayoutOrder"]
       47 DUPTABLE                         R12 K23 [{"PreviewFrame", "Title"}]
       48 GETUPVAL                         R13 0
       49 GETTABLEKS                       R13 R13 K16 ["createElement"]
       51 GETUPVAL                         R14 1
       52 DUPTABLE                         R15 K26 [{"BackgroundColor3", "BorderColor3", "Size"}]
       53 GETTABLEKS                       R16 R2 K27 ["thumbnailPreview"]
       55 GETTABLEKS                       R16 R16 K28 ["background"]
       57 SETTABLEKS                       R16 R15 K24 ["BackgroundColor3"]
       59 GETTABLEKS                       R16 R2 K27 ["thumbnailPreview"]
       61 GETTABLEKS                       R16 R16 K29 ["border"]
       63 SETTABLEKS                       R16 R15 K25 ["BorderColor3"]
       65 JUMPIFNOT                        R4 ; [+9]
       66 GETIMPORT                        R16 K31 [UDim2.new]
       68 LOADN                            R17 1
       69 LOADN                            R18 0
       70 LOADN                            R19 1
       71 ADD                              R21 R6 R7
       72 MINUS                            R20 R21
       73 CALL                             R16 4 1
       74 JUMPIF                           R16 ; [+5]
       75 GETIMPORT                        R16 K9 [UDim2.fromScale]
       77 LOADN                            R17 1
       78 LOADN                            R18 1
       79 CALL                             R16 2 1
       80 SETTABLEKS                       R16 R15 K19 ["Size"]
       82 DUPTABLE                         R16 K33 [{"Thumbnail"}]
       83 GETUPVAL                         R17 0
       84 GETTABLEKS                       R17 R17 K16 ["createElement"]
       86 GETUPVAL                         R18 2
       87 DUPTABLE                         R19 K38 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/StudioToolbox/Animation.png", ["defaultImage"] = ""}]
       88 GETIMPORT                        R20 K9 [UDim2.fromScale]
       90 LOADN                            R21 1
       91 LOADN                            R22 1
       92 CALL                             R20 2 1
       93 SETTABLEKS                       R20 R19 K19 ["Size"]
       95 CALL                             R17 2 1
       96 SETTABLEKS                       R17 R16 K32 ["Thumbnail"]
       98 CALL                             R13 3 1
       99 SETTABLEKS                       R13 R12 K21 ["PreviewFrame"]
      101 MOVE                             R13 R4
      102 JUMPIFNOT                        R13 ; [+42]
      103 GETUPVAL                         R13 0
      104 GETTABLEKS                       R13 R13 K16 ["createElement"]
      106 LOADK                            R14 K39 ["TextLabel"]
      107 DUPTABLE                         R15 K44 [{["Text"], ["Font"], ["TextSize"], ["TextColor3"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1}]
      108 SETTABLEKS                       R3 R15 K40 ["Text"]
      110 GETUPVAL                         R16 3
      111 GETTABLEKS                       R16 R16 K45 ["FONT"]
      113 SETTABLEKS                       R16 R15 K41 ["Font"]
      115 GETUPVAL                         R16 3
      116 GETTABLEKS                       R16 R16 K46 ["FONT_SIZE_MEDIUM"]
      118 SETTABLEKS                       R16 R15 K42 ["TextSize"]
      120 GETTABLEKS                       R16 R2 K27 ["thumbnailPreview"]
      122 GETTABLEKS                       R16 R16 K47 ["text"]
      124 SETTABLEKS                       R16 R15 K43 ["TextColor3"]
      126 GETIMPORT                        R16 K31 [UDim2.new]
      128 LOADN                            R17 0
      129 LOADN                            R18 0
      130 LOADN                            R19 1
      131 MINUS                            R20 R6
      132 CALL                             R16 4 1
      133 SETTABLEKS                       R16 R15 K6 ["Position"]
      135 GETIMPORT                        R16 K31 [UDim2.new]
      137 LOADN                            R17 1
      138 LOADN                            R18 0
      139 LOADN                            R19 0
      140 MOVE                             R20 R6
      141 CALL                             R16 4 1
      142 SETTABLEKS                       R16 R15 K19 ["Size"]
      144 CALL                             R13 2 1
      145 SETTABLEKS                       R13 R12 K22 ["Title"]
      147 CALL                             R9 3 -1
      148 RETURN                           R9 -1

PROTO_2:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 DUPTABLE                         R2 K1 [{"instances"}]
        6 GETTABLEKS                       R3 R0 K0 ["instances"]
        8 SETTABLEKS                       R3 R2 K0 ["instances"]
       10 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Roact"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["RoactRodux"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R0 K9 ["Src"]
       30 GETTABLEKS                       R5 R5 K10 ["Util"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R5 K11 ["Constants"]
       36 CALL                             R6 1 1
       37 GETTABLEKS                       R7 R4 K12 ["ContextServices"]
       39 GETTABLEKS                       R8 R7 K13 ["withContext"]
       41 GETTABLEKS                       R9 R0 K9 ["Src"]
       43 GETTABLEKS                       R9 R9 K14 ["Components"]
       45 GETIMPORT                        R10 K5 [require]
       47 GETTABLEKS                       R11 R9 K15 ["RoundFrame"]
       49 CALL                             R10 1 1
       50 GETIMPORT                        R11 K5 [require]
       52 GETTABLEKS                       R12 R0 K9 ["Src"]
       54 GETTABLEKS                       R12 R12 K14 ["Components"]
       56 GETTABLEKS                       R12 R12 K16 ["ImageWithDefault"]
       58 CALL                             R11 1 1
       59 GETTABLEKS                       R12 R2 K17 ["PureComponent"]
       61 LOADK                            R14 K18 ["DefaultThumbnailPreview"]
       62 NAMECALL                         R12 R12 K19 ["extend"]
       64 CALL                             R12 2 1
       65 DUPCLOSURE                       R13 K20 [PROTO_0]
       66 SETTABLEKS                       R13 R12 K21 ["getName"]
       68 DUPCLOSURE                       R13 K22 [PROTO_1]
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R10
       71 CAPTURE                          VAL R11
       72 CAPTURE                          VAL R6
       73 SETTABLEKS                       R13 R12 K23 ["render"]
       75 DUPCLOSURE                       R13 K24 [PROTO_2]
       76 MOVE                             R14 R8
       77 DUPTABLE                         R15 K26 [{"Stylizer"}]
       78 GETTABLEKS                       R16 R7 K25 ["Stylizer"]
       80 SETTABLEKS                       R16 R15 K25 ["Stylizer"]
       82 CALL                             R14 1 1
       83 MOVE                             R15 R12
       84 CALL                             R14 1 1
       85 MOVE                             R12 R14
       86 GETTABLEKS                       R14 R3 K27 ["connect"]
       88 MOVE                             R15 R13
       89 CALL                             R14 1 1
       90 MOVE                             R15 R12
       91 CALL                             R14 1 -1
       92 RETURN                           R14 -1
