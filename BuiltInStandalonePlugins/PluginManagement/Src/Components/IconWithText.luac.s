PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Image"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["imageSize"]
       12 GETTABLEKS                       R4 R0 K0 ["props"]
       14 GETTABLEKS                       R4 R4 K4 ["imageTopPadding"]
       16 GETTABLEKS                       R5 R0 K0 ["props"]
       18 GETTABLEKS                       R5 R5 K5 ["LayoutOrder"]
       20 GETTABLEKS                       R6 R0 K0 ["props"]
       22 GETTABLEKS                       R6 R6 K6 ["Text"]
       24 GETTABLEKS                       R7 R0 K0 ["props"]
       26 GETTABLEKS                       R7 R7 K7 ["TextColor3"]
       28 JUMPIF                           R7 ; [+2]
       29 GETTABLEKS                       R7 R1 K8 ["TextColor"]
       31 GETTABLEKS                       R8 R0 K0 ["props"]
       33 GETTABLEKS                       R8 R8 K9 ["TextSize"]
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K10 ["createElement"]
       38 GETUPVAL                         R10 1
       39 DUPTABLE                         R11 K16 [{["BackgroundTransparency"] = 1, ["FillDirection"], ["height"], ["LayoutOrder"], ["VerticalAlignment"]}]
       40 GETIMPORT                        R12 K19 [Enum.FillDirection.Horizontal]
       42 SETTABLEKS                       R12 R11 K13 ["FillDirection"]
       44 GETIMPORT                        R12 K22 [UDim.new]
       46 LOADN                            R13 0
       47 MOVE                             R14 R8
       48 CALL                             R12 2 1
       49 SETTABLEKS                       R12 R11 K14 ["height"]
       51 SETTABLEKS                       R5 R11 K5 ["LayoutOrder"]
       53 GETIMPORT                        R12 K24 [Enum.VerticalAlignment.Center]
       55 SETTABLEKS                       R12 R11 K15 ["VerticalAlignment"]
       57 DUPTABLE                         R12 K27 [{"IconContainer", "CountText"}]
       58 GETUPVAL                         R13 0
       59 GETTABLEKS                       R13 R13 K10 ["createElement"]
       61 LOADK                            R14 K28 ["Frame"]
       62 DUPTABLE                         R15 K31 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 0, ["Size"]}]
       63 GETIMPORT                        R16 K34 [UDim2.fromOffset]
       65 MOVE                             R17 R3
       66 MOVE                             R18 R3
       67 CALL                             R16 2 1
       68 SETTABLEKS                       R16 R15 K30 ["Size"]
       70 DUPTABLE                         R16 K37 [{"Padding", "Icon"}]
       71 GETUPVAL                         R17 0
       72 GETTABLEKS                       R17 R17 K10 ["createElement"]
       74 LOADK                            R18 K38 ["UIPadding"]
       75 DUPTABLE                         R19 K40 [{"PaddingTop"}]
       76 GETIMPORT                        R20 K22 [UDim.new]
       78 LOADN                            R21 0
       79 MOVE                             R22 R4
       80 CALL                             R20 2 1
       81 SETTABLEKS                       R20 R19 K39 ["PaddingTop"]
       83 CALL                             R17 2 1
       84 SETTABLEKS                       R17 R16 K35 ["Padding"]
       86 GETUPVAL                         R17 0
       87 GETTABLEKS                       R17 R17 K10 ["createElement"]
       89 LOADK                            R18 K41 ["ImageLabel"]
       90 DUPTABLE                         R19 K43 [{["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["LayoutOrder"] = 0, ["Size"]}]
       91 SETTABLEKS                       R2 R19 K2 ["Image"]
       93 SETTABLEKS                       R7 R19 K42 ["ImageColor3"]
       95 GETIMPORT                        R20 K34 [UDim2.fromOffset]
       97 MOVE                             R21 R3
       98 MOVE                             R22 R3
       99 CALL                             R20 2 1
      100 SETTABLEKS                       R20 R19 K30 ["Size"]
      102 CALL                             R17 2 1
      103 SETTABLEKS                       R17 R16 K36 ["Icon"]
      105 CALL                             R13 3 1
      106 SETTABLEKS                       R13 R12 K25 ["IconContainer"]
      108 GETUPVAL                         R13 0
      109 GETTABLEKS                       R13 R13 K10 ["createElement"]
      111 GETUPVAL                         R14 2
      112 DUPTABLE                         R15 K46 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1, ["Font"], ["Text"], ["TextColor3"], ["TextSize"], ["width"]}]
      113 GETTABLEKS                       R16 R1 K44 ["Font"]
      115 SETTABLEKS                       R16 R15 K44 ["Font"]
      117 SETTABLEKS                       R6 R15 K6 ["Text"]
      119 SETTABLEKS                       R7 R15 K7 ["TextColor3"]
      121 SETTABLEKS                       R8 R15 K9 ["TextSize"]
      123 GETUPVAL                         R16 2
      124 GETTABLEKS                       R16 R16 K47 ["Width"]
      126 GETTABLEKS                       R16 R16 K48 ["FitToText"]
      128 SETTABLEKS                       R16 R15 K45 ["width"]
      130 CALL                             R13 2 1
      131 SETTABLEKS                       R13 R12 K26 ["CountText"]
      133 CALL                             R9 3 -1
      134 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["FitFrame"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R3 R3 K9 ["ContextServices"]
       32 GETTABLEKS                       R4 R3 K10 ["withContext"]
       34 GETTABLEKS                       R5 R2 K11 ["FitFrameHorizontal"]
       36 GETTABLEKS                       R6 R2 K12 ["FitTextLabel"]
       38 GETTABLEKS                       R7 R1 K13 ["PureComponent"]
       40 LOADK                            R9 K14 ["IconWithText"]
       41 NAMECALL                         R7 R7 K15 ["extend"]
       43 CALL                             R7 2 1
       44 DUPTABLE                         R8 K24 [{["Image"] = "", ["imageSize"] = 16, ["imageTopPadding"] = 0, ["TextSize"] = 14}]
       45 SETTABLEKS                       R8 R7 K25 ["defaultProps"]
       47 DUPCLOSURE                       R8 K26 [PROTO_0]
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R6
       51 SETTABLEKS                       R8 R7 K27 ["render"]
       53 MOVE                             R8 R4
       54 DUPTABLE                         R9 K29 [{"Stylizer"}]
       55 GETTABLEKS                       R10 R3 K28 ["Stylizer"]
       57 SETTABLEKS                       R10 R9 K28 ["Stylizer"]
       59 CALL                             R8 1 1
       60 MOVE                             R9 R7
       61 CALL                             R8 1 1
       62 MOVE                             R7 R8
       63 RETURN                           R7 1
