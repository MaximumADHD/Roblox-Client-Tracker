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
       20 DUPTABLE                         R8 K17 [{["Position"], ["LayoutOrder"], ["Size"], ["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0}]
       21 GETTABLEKS                       R9 R1 K10 ["Position"]
       23 SETTABLEKS                       R9 R8 K10 ["Position"]
       25 GETTABLEKS                       R9 R1 K11 ["LayoutOrder"]
       27 SETTABLEKS                       R9 R8 K11 ["LayoutOrder"]
       29 GETIMPORT                        R9 K20 [UDim2.fromScale]
       31 LOADN                            R10 1
       32 LOADN                            R11 0
       33 CALL                             R9 2 1
       34 SETTABLEKS                       R9 R8 K12 ["Size"]
       36 GETIMPORT                        R9 K23 [Enum.AutomaticSize.Y]
       38 SETTABLEKS                       R9 R8 K13 ["AutomaticSize"]
       40 GETTABLEKS                       R9 R2 K24 ["eligibilityBanner"]
       42 GETTABLEKS                       R9 R9 K25 ["backgroundColor"]
       44 SETTABLEKS                       R9 R8 K14 ["BackgroundColor3"]
       46 DUPTABLE                         R9 K30 [{"UICorner", "UIPadding", "LeftContent", "ManageButton"}]
       47 GETUPVAL                         R10 0
       48 GETTABLEKS                       R10 R10 K8 ["createElement"]
       50 LOADK                            R11 K26 ["UICorner"]
       51 DUPTABLE                         R12 K32 [{"CornerRadius"}]
       52 GETIMPORT                        R13 K35 [UDim.new]
       54 LOADN                            R14 0
       55 LOADN                            R15 8
       56 CALL                             R13 2 1
       57 SETTABLEKS                       R13 R12 K31 ["CornerRadius"]
       59 CALL                             R10 2 1
       60 SETTABLEKS                       R10 R9 K26 ["UICorner"]
       62 GETUPVAL                         R10 0
       63 GETTABLEKS                       R10 R10 K8 ["createElement"]
       65 LOADK                            R11 K27 ["UIPadding"]
       66 DUPTABLE                         R12 K40 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       67 GETIMPORT                        R13 K35 [UDim.new]
       69 LOADN                            R14 0
       70 LOADN                            R15 12
       71 CALL                             R13 2 1
       72 SETTABLEKS                       R13 R12 K36 ["PaddingTop"]
       74 GETIMPORT                        R13 K35 [UDim.new]
       76 LOADN                            R14 0
       77 LOADN                            R15 12
       78 CALL                             R13 2 1
       79 SETTABLEKS                       R13 R12 K37 ["PaddingBottom"]
       81 GETIMPORT                        R13 K35 [UDim.new]
       83 LOADN                            R14 0
       84 LOADN                            R15 16
       85 CALL                             R13 2 1
       86 SETTABLEKS                       R13 R12 K38 ["PaddingLeft"]
       88 GETIMPORT                        R13 K35 [UDim.new]
       90 LOADN                            R14 0
       91 LOADN                            R15 16
       92 CALL                             R13 2 1
       93 SETTABLEKS                       R13 R12 K39 ["PaddingRight"]
       95 CALL                             R10 2 1
       96 SETTABLEKS                       R10 R9 K27 ["UIPadding"]
       98 GETUPVAL                         R10 0
       99 GETTABLEKS                       R10 R10 K8 ["createElement"]
      101 GETUPVAL                         R11 1
      102 DUPTABLE                         R12 K47 [{["Size"], ["AutomaticSize"], ["Layout"], ["Spacing"] = 12, ["HorizontalAlignment"], ["VerticalAlignment"], ["BackgroundTransparency"] = 1}]
      103 GETIMPORT                        R13 K48 [UDim2.new]
      105 LOADN                            R14 1
      106 LOADN                            R15 -100
      107 LOADN                            R16 0
      108 LOADN                            R17 0
      109 CALL                             R13 4 1
      110 SETTABLEKS                       R13 R12 K12 ["Size"]
      112 GETIMPORT                        R13 K23 [Enum.AutomaticSize.Y]
      114 SETTABLEKS                       R13 R12 K13 ["AutomaticSize"]
      116 GETIMPORT                        R13 K51 [Enum.FillDirection.Horizontal]
      118 SETTABLEKS                       R13 R12 K41 ["Layout"]
      120 GETIMPORT                        R13 K53 [Enum.HorizontalAlignment.Left]
      122 SETTABLEKS                       R13 R12 K44 ["HorizontalAlignment"]
      124 GETIMPORT                        R13 K55 [Enum.VerticalAlignment.Center]
      126 SETTABLEKS                       R13 R12 K45 ["VerticalAlignment"]
      128 DUPTABLE                         R13 K58 [{"InfoIcon", "BannerText"}]
      129 GETUPVAL                         R14 0
      130 GETTABLEKS                       R14 R14 K8 ["createElement"]
      132 LOADK                            R15 K59 ["ImageLabel"]
      133 DUPTABLE                         R16 K61 [{["Image"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 0}]
      134 GETTABLEKS                       R17 R2 K62 ["genreInfo"]
      136 GETTABLEKS                       R17 R17 K63 ["image"]
      138 SETTABLEKS                       R17 R16 K60 ["Image"]
      140 GETIMPORT                        R17 K65 [UDim2.fromOffset]
      142 GETTABLEKS                       R18 R2 K62 ["genreInfo"]
      144 GETTABLEKS                       R18 R18 K66 ["imageSize"]
      146 GETTABLEKS                       R19 R2 K62 ["genreInfo"]
      148 GETTABLEKS                       R19 R19 K66 ["imageSize"]
      150 CALL                             R17 2 1
      151 SETTABLEKS                       R17 R16 K12 ["Size"]
      153 CALL                             R14 2 1
      154 SETTABLEKS                       R14 R13 K56 ["InfoIcon"]
      156 GETUPVAL                         R14 0
      157 GETTABLEKS                       R14 R14 K8 ["createElement"]
      159 LOADK                            R15 K67 ["TextLabel"]
      160 GETUPVAL                         R16 2
      161 GETTABLEKS                       R16 R16 K68 ["Dictionary"]
      163 GETTABLEKS                       R16 R16 K69 ["join"]
      165 GETTABLEKS                       R17 R2 K70 ["fontStyle"]
      167 GETTABLEKS                       R17 R17 K71 ["Normal"]
      169 DUPTABLE                         R18 K78 [{["Text"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      170 SETTABLEKS                       R4 R18 K72 ["Text"]
      172 GETTABLEKS                       R19 R2 K24 ["eligibilityBanner"]
      174 GETTABLEKS                       R19 R19 K79 ["textColor"]
      176 SETTABLEKS                       R19 R18 K73 ["TextColor3"]
      178 GETIMPORT                        R19 K80 [Enum.TextXAlignment.Left]
      180 SETTABLEKS                       R19 R18 K74 ["TextXAlignment"]
      182 GETIMPORT                        R19 K81 [Enum.TextYAlignment.Center]
      184 SETTABLEKS                       R19 R18 K75 ["TextYAlignment"]
      186 GETUPVAL                         R20 3
      187 CALL                             R20 0 1
      188 JUMPIFNOT                        R20 ; [+13]
      189 GETIMPORT                        R19 K48 [UDim2.new]
      191 LOADN                            R20 1
      192 GETTABLEKS                       R23 R2 K62 ["genreInfo"]
      194 GETTABLEKS                       R23 R23 K66 ["imageSize"]
      196 MINUS                            R22 R23
      197 SUBK                             R21 R22 K43 [12]
      198 LOADN                            R22 0
      199 LOADN                            R23 0
      200 CALL                             R19 4 1
      201 JUMP                             ; [+1]
      202 LOADNIL                          R19
      203 SETTABLEKS                       R19 R18 K12 ["Size"]
      205 GETUPVAL                         R20 3
      206 CALL                             R20 0 1
      207 JUMPIFNOT                        R20 ; [+3]
      208 GETIMPORT                        R19 K23 [Enum.AutomaticSize.Y]
      210 JUMP                             ; [+2]
      211 GETIMPORT                        R19 K83 [Enum.AutomaticSize.XY]
      213 SETTABLEKS                       R19 R18 K13 ["AutomaticSize"]
      215 CALL                             R16 2 -1
      216 CALL                             R14 -1 1
      217 SETTABLEKS                       R14 R13 K57 ["BannerText"]
      219 CALL                             R10 3 1
      220 SETTABLEKS                       R10 R9 K28 ["LeftContent"]
      222 GETUPVAL                         R10 0
      223 GETTABLEKS                       R10 R10 K8 ["createElement"]
      225 GETUPVAL                         R11 4
      226 DUPTABLE                         R12 K87 [{["Text"], ["Style"] = "ManageButton", ["Size"], ["Position"], ["AnchorPoint"], ["OnClick"]}]
      227 SETTABLEKS                       R5 R12 K72 ["Text"]
      229 GETIMPORT                        R13 K65 [UDim2.fromOffset]
      231 LOADN                            R14 80
      232 LOADN                            R15 32
      233 CALL                             R13 2 1
      234 SETTABLEKS                       R13 R12 K12 ["Size"]
      236 GETIMPORT                        R13 K48 [UDim2.new]
      238 LOADN                            R14 1
      239 LOADN                            R15 -16
      240 LOADK                            R16 K88 [0.5]
      241 LOADN                            R17 0
      242 CALL                             R13 4 1
      243 SETTABLEKS                       R13 R12 K10 ["Position"]
      245 GETIMPORT                        R13 K90 [Vector2.new]
      247 LOADN                            R14 1
      248 LOADK                            R15 K88 [0.5]
      249 CALL                             R13 2 1
      250 SETTABLEKS                       R13 R12 K85 ["AnchorPoint"]
      252 GETTABLEKS                       R13 R0 K91 ["onManageClick"]
      254 SETTABLEKS                       R13 R12 K86 ["OnClick"]
      256 CALL                             R10 2 1
      257 SETTABLEKS                       R10 R9 K29 ["ManageButton"]
      259 CALL                             R6 3 -1
      260 RETURN                           R6 -1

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
       24 GETTABLEKS                       R4 R0 K11 ["Src"]
       26 GETTABLEKS                       R4 R4 K12 ["Flags"]
       28 GETTABLEKS                       R4 R4 K13 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
       30 CALL                             R3 1 1
       31 GETIMPORT                        R4 K8 [require]
       33 GETTABLEKS                       R5 R0 K9 ["Packages"]
       35 GETTABLEKS                       R5 R5 K14 ["Framework"]
       37 CALL                             R4 1 1
       38 GETTABLEKS                       R5 R4 K15 ["ContextServices"]
       40 GETTABLEKS                       R6 R5 K16 ["withContext"]
       42 GETIMPORT                        R7 K8 [require]
       44 GETTABLEKS                       R8 R0 K9 ["Packages"]
       46 GETTABLEKS                       R8 R8 K17 ["Cryo"]
       48 CALL                             R7 1 1
       49 GETTABLEKS                       R8 R4 K18 ["UI"]
       51 GETTABLEKS                       R9 R8 K19 ["Button"]
       53 GETTABLEKS                       R10 R8 K20 ["Pane"]
       55 GETIMPORT                        R11 K4 [game]
       57 LOADK                            R13 K21 ["StudioPublishEligibilityBannerLink"]
       58 NAMECALL                         R11 R11 K22 ["GetFastString"]
       60 CALL                             R11 2 1
       61 GETTABLEKS                       R12 R2 K23 ["PureComponent"]
       63 LOADK                            R14 K24 ["EligibilityBanner"]
       64 NAMECALL                         R12 R12 K25 ["extend"]
       66 CALL                             R12 2 1
       67 DUPCLOSURE                       R13 K26 [PROTO_1]
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R11
       70 SETTABLEKS                       R13 R12 K27 ["init"]
       72 DUPCLOSURE                       R13 K28 [PROTO_2]
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R10
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R9
       78 SETTABLEKS                       R13 R12 K29 ["render"]
       80 MOVE                             R13 R6
       81 DUPTABLE                         R14 K32 [{"Localization", "Stylizer"}]
       82 GETTABLEKS                       R15 R5 K30 ["Localization"]
       84 SETTABLEKS                       R15 R14 K30 ["Localization"]
       86 GETTABLEKS                       R15 R5 K31 ["Stylizer"]
       88 SETTABLEKS                       R15 R14 K31 ["Stylizer"]
       90 CALL                             R13 1 1
       91 MOVE                             R14 R12
       92 CALL                             R13 1 1
       93 MOVE                             R12 R13
       94 RETURN                           R12 1
