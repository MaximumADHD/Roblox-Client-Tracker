PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Localization"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R3 R2 K2 ["Stylizer"]
        8 GETTABLEKS                       R4 R2 K3 ["IKMode"]
       10 GETTABLEKS                       R5 R2 K4 ["Height"]
       12 GETTABLEKS                       R6 R2 K5 ["LayoutOrder"]
       14 GETTABLEKS                       R7 R2 K6 ["SetIKMode"]
       16 GETUPVAL                         R8 0
       17 GETTABLEKS                       R8 R8 K7 ["createElement"]
       19 LOADK                            R9 K8 ["Frame"]
       20 DUPTABLE                         R10 K14 [{["Size"], ["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["LayoutOrder"]}]
       21 GETIMPORT                        R11 K17 [UDim2.new]
       23 LOADN                            R12 1
       24 LOADN                            R13 0
       25 LOADN                            R14 0
       26 MOVE                             R15 R5
       27 CALL                             R11 4 1
       28 SETTABLEKS                       R11 R10 K9 ["Size"]
       30 GETTABLEKS                       R11 R3 K18 ["ikTheme"]
       32 GETTABLEKS                       R11 R11 K19 ["headerColor"]
       34 SETTABLEKS                       R11 R10 K10 ["BackgroundColor3"]
       36 GETTABLEKS                       R11 R3 K18 ["ikTheme"]
       38 GETTABLEKS                       R11 R11 K20 ["headerBorder"]
       40 SETTABLEKS                       R11 R10 K13 ["BorderColor3"]
       42 SETTABLEKS                       R6 R10 K5 ["LayoutOrder"]
       44 DUPTABLE                         R11 K23 [{"IKModeLabel", "RadioButtonsFrame"}]
       45 GETUPVAL                         R12 0
       46 GETTABLEKS                       R12 R12 K7 ["createElement"]
       48 LOADK                            R13 K24 ["TextLabel"]
       49 DUPTABLE                         R14 K35 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["TextSize"], ["Font"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["LayoutOrder"] = 0}]
       50 GETIMPORT                        R15 K37 [Vector2.new]
       52 LOADN                            R16 0
       53 LOADK                            R17 K38 [0.5]
       54 CALL                             R15 2 1
       55 SETTABLEKS                       R15 R14 K25 ["AnchorPoint"]
       57 GETIMPORT                        R15 K40 [UDim2.fromScale]
       59 LOADN                            R16 0
       60 LOADK                            R17 K38 [0.5]
       61 CALL                             R15 2 1
       62 SETTABLEKS                       R15 R14 K26 ["Position"]
       64 GETIMPORT                        R15 K42 [UDim2.fromOffset]
       66 LOADN                            R16 64
       67 GETUPVAL                         R17 1
       68 GETTABLEKS                       R17 R17 K43 ["TRACK_HEIGHT"]
       70 CALL                             R15 2 1
       71 SETTABLEKS                       R15 R14 K9 ["Size"]
       73 GETTABLEKS                       R15 R3 K18 ["ikTheme"]
       75 GETTABLEKS                       R15 R15 K44 ["textSize"]
       77 SETTABLEKS                       R15 R14 K28 ["TextSize"]
       79 GETTABLEKS                       R15 R3 K45 ["font"]
       81 SETTABLEKS                       R15 R14 K29 ["Font"]
       83 GETTABLEKS                       R15 R3 K18 ["ikTheme"]
       85 GETTABLEKS                       R15 R15 K46 ["textColor"]
       87 SETTABLEKS                       R15 R14 K30 ["TextColor3"]
       89 GETIMPORT                        R15 K49 [Enum.TextXAlignment.Center]
       91 SETTABLEKS                       R15 R14 K31 ["TextXAlignment"]
       93 GETIMPORT                        R15 K50 [Enum.TextYAlignment.Center]
       95 SETTABLEKS                       R15 R14 K32 ["TextYAlignment"]
       97 LOADK                            R17 K51 ["IKMenu"]
       98 LOADK                            R18 K3 ["IKMode"]
       99 NAMECALL                         R15 R1 K52 ["getText"]
      101 CALL                             R15 3 1
      102 SETTABLEKS                       R15 R14 K33 ["Text"]
      104 CALL                             R12 2 1
      105 SETTABLEKS                       R12 R11 K21 ["IKModeLabel"]
      107 GETUPVAL                         R12 0
      108 GETTABLEKS                       R12 R12 K7 ["createElement"]
      110 LOADK                            R13 K8 ["Frame"]
      111 DUPTABLE                         R14 K53 [{["BackgroundTransparency"] = 1, ["AnchorPoint"], ["Position"], ["Size"], ["LayoutOrder"] = 1}]
      112 GETIMPORT                        R15 K37 [Vector2.new]
      114 LOADN                            R16 1
      115 LOADK                            R17 K38 [0.5]
      116 CALL                             R15 2 1
      117 SETTABLEKS                       R15 R14 K25 ["AnchorPoint"]
      119 GETIMPORT                        R15 K40 [UDim2.fromScale]
      121 LOADN                            R16 1
      122 LOADK                            R17 K38 [0.5]
      123 CALL                             R15 2 1
      124 SETTABLEKS                       R15 R14 K26 ["Position"]
      126 GETIMPORT                        R15 K17 [UDim2.new]
      128 LOADN                            R16 0
      129 LOADN                            R17 186
      130 LOADK                            R18 K38 [0.5]
      131 LOADN                            R19 0
      132 CALL                             R15 4 1
      133 SETTABLEKS                       R15 R14 K9 ["Size"]
      135 DUPTABLE                         R15 K55 [{"RadioButtons"}]
      136 GETUPVAL                         R16 0
      137 GETTABLEKS                       R16 R16 K7 ["createElement"]
      139 GETUPVAL                         R17 2
      140 DUPTABLE                         R18 K60 [{["Buttons"], ["SelectedKey"], ["FillDirection"], ["LayoutOrder"] = 1, ["OnClick"]}]
      141 NEWTABLE                         R19 0 2
      143 DUPTABLE                         R20 K62 [{"Key", "Text"}]
      144 GETUPVAL                         R21 1
      145 GETTABLEKS                       R21 R21 K63 ["IK_MODE"]
      147 GETTABLEKS                       R21 R21 K64 ["BodyPart"]
      149 SETTABLEKS                       R21 R20 K61 ["Key"]
      151 LOADK                            R23 K51 ["IKMenu"]
      152 LOADK                            R24 K64 ["BodyPart"]
      153 NAMECALL                         R21 R1 K52 ["getText"]
      155 CALL                             R21 3 1
      156 SETTABLEKS                       R21 R20 K33 ["Text"]
      158 DUPTABLE                         R21 K62 [{"Key", "Text"}]
      159 GETUPVAL                         R22 1
      160 GETTABLEKS                       R22 R22 K63 ["IK_MODE"]
      162 GETTABLEKS                       R22 R22 K65 ["FullBody"]
      164 SETTABLEKS                       R22 R21 K61 ["Key"]
      166 LOADK                            R24 K51 ["IKMenu"]
      167 LOADK                            R25 K65 ["FullBody"]
      168 NAMECALL                         R22 R1 K52 ["getText"]
      170 CALL                             R22 3 1
      171 SETTABLEKS                       R22 R21 K33 ["Text"]
      173 SETLIST                          R19 R20 2 [1]
      175 SETTABLEKS                       R19 R18 K56 ["Buttons"]
      177 SETTABLEKS                       R4 R18 K57 ["SelectedKey"]
      179 GETIMPORT                        R19 K67 [Enum.FillDirection.Horizontal]
      181 SETTABLEKS                       R19 R18 K58 ["FillDirection"]
      183 SETTABLEKS                       R7 R18 K59 ["OnClick"]
      185 CALL                             R16 2 1
      186 SETTABLEKS                       R16 R15 K54 ["RadioButtons"]
      188 CALL                             R12 3 1
      189 SETTABLEKS                       R12 R11 K22 ["RadioButtonsFrame"]
      191 CALL                             R8 3 -1
      192 RETURN                           R8 -1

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
       21 GETTABLEKS                       R3 R2 K9 ["UI"]
       23 GETTABLEKS                       R3 R3 K10 ["RadioButtonList"]
       25 GETTABLEKS                       R4 R2 K11 ["ContextServices"]
       27 GETTABLEKS                       R5 R4 K12 ["withContext"]
       29 GETIMPORT                        R6 K5 [require]
       31 GETTABLEKS                       R7 R0 K13 ["Src"]
       33 GETTABLEKS                       R7 R7 K14 ["Util"]
       35 GETTABLEKS                       R7 R7 K15 ["Constants"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R1 K16 ["PureComponent"]
       40 LOADK                            R9 K17 ["IKModeButtons"]
       41 NAMECALL                         R7 R7 K18 ["extend"]
       43 CALL                             R7 2 1
       44 DUPCLOSURE                       R8 K19 [PROTO_0]
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R6
       47 CAPTURE                          VAL R3
       48 SETTABLEKS                       R8 R7 K20 ["render"]
       50 MOVE                             R8 R5
       51 DUPTABLE                         R9 K23 [{"Stylizer", "Localization"}]
       52 GETTABLEKS                       R10 R4 K21 ["Stylizer"]
       54 SETTABLEKS                       R10 R9 K21 ["Stylizer"]
       56 GETTABLEKS                       R10 R4 K22 ["Localization"]
       58 SETTABLEKS                       R10 R9 K22 ["Localization"]
       60 CALL                             R8 1 1
       61 MOVE                             R9 R7
       62 CALL                             R8 1 1
       63 MOVE                             R7 R8
       64 RETURN                           R7 1
