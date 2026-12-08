PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["OpenBrowserWindow"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 DUPCLOSURE                       R1 K0 [PROTO_0]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 SETTABLEKS                       R1 R0 K1 ["onManageClick"]
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 LOADK                            R6 K3 ["Banner"]
        7 LOADK                            R7 K4 ["PublishEligibility"]
        8 NAMECALL                         R4 R3 K5 ["getText"]
       10 CALL                             R4 3 1
       11 LOADK                            R7 K6 ["Button"]
       12 LOADK                            R8 K7 ["Manage"]
       13 NAMECALL                         R5 R3 K5 ["getText"]
       15 CALL                             R5 3 1
       16 GETUPVAL                         R6 0
       17 GETTABLEKS                       R6 R6 K8 ["createElement"]
       19 LOADK                            R7 K9 ["Frame"]
       20 DUPTABLE                         R8 K16 [{["Position"], ["Size"], ["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0}]
       21 GETTABLEKS                       R9 R1 K10 ["Position"]
       23 SETTABLEKS                       R9 R8 K10 ["Position"]
       25 GETIMPORT                        R9 K19 [UDim2.fromScale]
       27 LOADN                            R10 1
       28 LOADN                            R11 0
       29 CALL                             R9 2 1
       30 SETTABLEKS                       R9 R8 K11 ["Size"]
       32 GETIMPORT                        R9 K22 [Enum.AutomaticSize.Y]
       34 SETTABLEKS                       R9 R8 K12 ["AutomaticSize"]
       36 GETTABLEKS                       R9 R2 K23 ["eligibilityBanner"]
       38 GETTABLEKS                       R9 R9 K24 ["backgroundColor"]
       40 SETTABLEKS                       R9 R8 K13 ["BackgroundColor3"]
       42 DUPTABLE                         R9 K29 [{"UICorner", "UIPadding", "LeftContent", "ManageButton"}]
       43 GETUPVAL                         R10 0
       44 GETTABLEKS                       R10 R10 K8 ["createElement"]
       46 LOADK                            R11 K25 ["UICorner"]
       47 DUPTABLE                         R12 K31 [{"CornerRadius"}]
       48 GETIMPORT                        R13 K34 [UDim.new]
       50 LOADN                            R14 0
       51 LOADN                            R15 8
       52 CALL                             R13 2 1
       53 SETTABLEKS                       R13 R12 K30 ["CornerRadius"]
       55 CALL                             R10 2 1
       56 SETTABLEKS                       R10 R9 K25 ["UICorner"]
       58 GETUPVAL                         R10 0
       59 GETTABLEKS                       R10 R10 K8 ["createElement"]
       61 LOADK                            R11 K26 ["UIPadding"]
       62 DUPTABLE                         R12 K39 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       63 GETIMPORT                        R13 K34 [UDim.new]
       65 LOADN                            R14 0
       66 LOADN                            R15 12
       67 CALL                             R13 2 1
       68 SETTABLEKS                       R13 R12 K35 ["PaddingTop"]
       70 GETIMPORT                        R13 K34 [UDim.new]
       72 LOADN                            R14 0
       73 LOADN                            R15 12
       74 CALL                             R13 2 1
       75 SETTABLEKS                       R13 R12 K36 ["PaddingBottom"]
       77 GETIMPORT                        R13 K34 [UDim.new]
       79 LOADN                            R14 0
       80 LOADN                            R15 16
       81 CALL                             R13 2 1
       82 SETTABLEKS                       R13 R12 K37 ["PaddingLeft"]
       84 GETIMPORT                        R13 K34 [UDim.new]
       86 LOADN                            R14 0
       87 LOADN                            R15 16
       88 CALL                             R13 2 1
       89 SETTABLEKS                       R13 R12 K38 ["PaddingRight"]
       91 CALL                             R10 2 1
       92 SETTABLEKS                       R10 R9 K26 ["UIPadding"]
       94 GETUPVAL                         R10 0
       95 GETTABLEKS                       R10 R10 K8 ["createElement"]
       97 GETUPVAL                         R11 1
       98 DUPTABLE                         R12 K46 [{["Size"], ["AutomaticSize"], ["Layout"], ["Spacing"] = 12, ["HorizontalAlignment"], ["VerticalAlignment"], ["BackgroundTransparency"] = 1}]
       99 GETIMPORT                        R13 K47 [UDim2.new]
      101 LOADN                            R14 1
      102 LOADN                            R15 -100
      103 LOADN                            R16 0
      104 LOADN                            R17 0
      105 CALL                             R13 4 1
      106 SETTABLEKS                       R13 R12 K11 ["Size"]
      108 GETIMPORT                        R13 K22 [Enum.AutomaticSize.Y]
      110 SETTABLEKS                       R13 R12 K12 ["AutomaticSize"]
      112 GETIMPORT                        R13 K50 [Enum.FillDirection.Horizontal]
      114 SETTABLEKS                       R13 R12 K40 ["Layout"]
      116 GETIMPORT                        R13 K52 [Enum.HorizontalAlignment.Left]
      118 SETTABLEKS                       R13 R12 K43 ["HorizontalAlignment"]
      120 GETIMPORT                        R13 K54 [Enum.VerticalAlignment.Center]
      122 SETTABLEKS                       R13 R12 K44 ["VerticalAlignment"]
      124 DUPTABLE                         R13 K57 [{"InfoIcon", "BannerText"}]
      125 GETUPVAL                         R14 0
      126 GETTABLEKS                       R14 R14 K8 ["createElement"]
      128 LOADK                            R15 K58 ["ImageLabel"]
      129 DUPTABLE                         R16 K61 [{["Image"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 0}]
      130 GETTABLEKS                       R17 R2 K62 ["genreInfo"]
      132 GETTABLEKS                       R17 R17 K63 ["image"]
      134 SETTABLEKS                       R17 R16 K59 ["Image"]
      136 GETIMPORT                        R17 K65 [UDim2.fromOffset]
      138 GETTABLEKS                       R18 R2 K62 ["genreInfo"]
      140 GETTABLEKS                       R18 R18 K66 ["imageSize"]
      142 GETTABLEKS                       R19 R2 K62 ["genreInfo"]
      144 GETTABLEKS                       R19 R19 K66 ["imageSize"]
      146 CALL                             R17 2 1
      147 SETTABLEKS                       R17 R16 K11 ["Size"]
      149 CALL                             R14 2 1
      150 SETTABLEKS                       R14 R13 K55 ["InfoIcon"]
      152 GETUPVAL                         R14 0
      153 GETTABLEKS                       R14 R14 K8 ["createElement"]
      155 LOADK                            R15 K67 ["TextLabel"]
      156 GETUPVAL                         R16 2
      157 GETTABLEKS                       R16 R16 K68 ["Dictionary"]
      159 GETTABLEKS                       R16 R16 K69 ["join"]
      161 GETTABLEKS                       R17 R2 K70 ["fontStyle"]
      163 GETTABLEKS                       R17 R17 K71 ["Normal"]
      165 DUPTABLE                         R18 K78 [{["Text"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      166 SETTABLEKS                       R4 R18 K72 ["Text"]
      168 GETTABLEKS                       R19 R2 K23 ["eligibilityBanner"]
      170 GETTABLEKS                       R19 R19 K79 ["textColor"]
      172 SETTABLEKS                       R19 R18 K73 ["TextColor3"]
      174 GETIMPORT                        R19 K80 [Enum.TextXAlignment.Left]
      176 SETTABLEKS                       R19 R18 K74 ["TextXAlignment"]
      178 GETIMPORT                        R19 K81 [Enum.TextYAlignment.Center]
      180 SETTABLEKS                       R19 R18 K75 ["TextYAlignment"]
      182 GETIMPORT                        R19 K83 [Enum.AutomaticSize.XY]
      184 SETTABLEKS                       R19 R18 K12 ["AutomaticSize"]
      186 CALL                             R16 2 -1
      187 CALL                             R14 -1 1
      188 SETTABLEKS                       R14 R13 K56 ["BannerText"]
      190 CALL                             R10 3 1
      191 SETTABLEKS                       R10 R9 K27 ["LeftContent"]
      193 GETUPVAL                         R10 0
      194 GETTABLEKS                       R10 R10 K8 ["createElement"]
      196 GETUPVAL                         R11 3
      197 DUPTABLE                         R12 K87 [{["Text"], ["Style"] = "ManageButton", ["Size"], ["Position"], ["AnchorPoint"], ["OnClick"]}]
      198 SETTABLEKS                       R5 R12 K72 ["Text"]
      200 GETIMPORT                        R13 K65 [UDim2.fromOffset]
      202 LOADN                            R14 80
      203 LOADN                            R15 32
      204 CALL                             R13 2 1
      205 SETTABLEKS                       R13 R12 K11 ["Size"]
      207 GETIMPORT                        R13 K47 [UDim2.new]
      209 LOADN                            R14 1
      210 LOADN                            R15 -16
      211 LOADK                            R16 K88 [0.5]
      212 LOADN                            R17 0
      213 CALL                             R13 4 1
      214 SETTABLEKS                       R13 R12 K10 ["Position"]
      216 GETIMPORT                        R13 K90 [Vector2.new]
      218 LOADN                            R14 1
      219 LOADK                            R15 K88 [0.5]
      220 CALL                             R13 2 1
      221 SETTABLEKS                       R13 R12 K85 ["AnchorPoint"]
      223 GETTABLEKS                       R13 R0 K91 ["onManageClick"]
      225 SETTABLEKS                       R13 R12 K86 ["OnClick"]
      227 CALL                             R10 2 1
      228 SETTABLEKS                       R10 R9 K28 ["ManageButton"]
      230 CALL                             R6 3 -1
      231 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["GuiService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K8 [require]
       17 GETTABLEKS                       R3 R0 K9 ["Packages"]
       19 GETTABLEKS                       R3 R3 K10 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K8 [require]
       24 GETTABLEKS                       R4 R0 K9 ["Packages"]
       26 GETTABLEKS                       R4 R4 K11 ["Framework"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K12 ["ContextServices"]
       31 GETTABLEKS                       R5 R4 K13 ["withContext"]
       33 GETIMPORT                        R6 K8 [require]
       35 GETTABLEKS                       R7 R0 K9 ["Packages"]
       37 GETTABLEKS                       R7 R7 K14 ["Cryo"]
       39 CALL                             R6 1 1
       40 GETTABLEKS                       R7 R3 K15 ["UI"]
       42 GETTABLEKS                       R8 R7 K16 ["Button"]
       44 GETTABLEKS                       R9 R7 K17 ["Pane"]
       46 GETIMPORT                        R10 K4 [game]
       48 LOADK                            R12 K18 ["StudioPublishEligibilityBannerLink"]
       49 NAMECALL                         R10 R10 K19 ["GetFastString"]
       51 CALL                             R10 2 1
       52 GETTABLEKS                       R11 R2 K20 ["PureComponent"]
       54 LOADK                            R13 K21 ["EligibilityBanner"]
       55 NAMECALL                         R11 R11 K22 ["extend"]
       57 CALL                             R11 2 1
       58 DUPCLOSURE                       R12 K23 [PROTO_1]
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R10
       61 SETTABLEKS                       R12 R11 K24 ["init"]
       63 DUPCLOSURE                       R12 K25 [PROTO_2]
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R9
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R8
       68 SETTABLEKS                       R12 R11 K26 ["render"]
       70 MOVE                             R12 R5
       71 DUPTABLE                         R13 K29 [{"Localization", "Stylizer"}]
       72 GETTABLEKS                       R14 R4 K27 ["Localization"]
       74 SETTABLEKS                       R14 R13 K27 ["Localization"]
       76 GETTABLEKS                       R14 R4 K28 ["Stylizer"]
       78 SETTABLEKS                       R14 R13 K28 ["Stylizer"]
       80 CALL                             R12 1 1
       81 MOVE                             R13 R11
       82 CALL                             R12 1 1
       83 MOVE                             R11 R12
       84 RETURN                           R11 1
