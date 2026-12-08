PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["GameId"]
        5 JUMPIFNOT                        R0 ; [+6]
        6 JUMPIFEQKN                       R0 K2 [0] ; [+5]
        8 GETUPVAL                         R1 1
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 CALL                             R1 0 0
       12 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 SETTABLEKS                       R1 R0 K0 ["onManageClick"]
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["BannerText"]
        8 LOADK                            R7 K4 ["General"]
        9 LOADK                            R8 K5 ["PermissionsBannerManageButton"]
       10 NAMECALL                         R5 R3 K6 ["getText"]
       12 CALL                             R5 3 1
       13 GETUPVAL                         R6 0
       14 GETTABLEKS                       R6 R6 K7 ["createElement"]
       16 LOADK                            R7 K8 ["Frame"]
       17 DUPTABLE                         R8 K14 [{["Size"], ["AutomaticSize"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0}]
       18 GETIMPORT                        R9 K17 [UDim2.fromScale]
       20 LOADN                            R10 1
       21 LOADN                            R11 0
       22 CALL                             R9 2 1
       23 SETTABLEKS                       R9 R8 K9 ["Size"]
       25 GETIMPORT                        R9 K20 [Enum.AutomaticSize.Y]
       27 SETTABLEKS                       R9 R8 K10 ["AutomaticSize"]
       29 GETTABLEKS                       R9 R2 K21 ["permissionsBanner"]
       31 GETTABLEKS                       R9 R9 K22 ["backgroundColor"]
       33 SETTABLEKS                       R9 R8 K11 ["BackgroundColor3"]
       35 DUPTABLE                         R9 K27 [{"UICorner", "UIPadding", "LeftContent", "ManageButton"}]
       36 GETUPVAL                         R10 0
       37 GETTABLEKS                       R10 R10 K7 ["createElement"]
       39 LOADK                            R11 K23 ["UICorner"]
       40 DUPTABLE                         R12 K29 [{"CornerRadius"}]
       41 GETIMPORT                        R13 K32 [UDim.new]
       43 LOADN                            R14 0
       44 LOADN                            R15 8
       45 CALL                             R13 2 1
       46 SETTABLEKS                       R13 R12 K28 ["CornerRadius"]
       48 CALL                             R10 2 1
       49 SETTABLEKS                       R10 R9 K23 ["UICorner"]
       51 GETUPVAL                         R10 0
       52 GETTABLEKS                       R10 R10 K7 ["createElement"]
       54 LOADK                            R11 K24 ["UIPadding"]
       55 DUPTABLE                         R12 K37 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       56 GETIMPORT                        R13 K32 [UDim.new]
       58 LOADN                            R14 0
       59 GETTABLEKS                       R15 R2 K21 ["permissionsBanner"]
       61 GETTABLEKS                       R15 R15 K38 ["padding"]
       63 GETTABLEKS                       R15 R15 K39 ["Top"]
       65 CALL                             R13 2 1
       66 SETTABLEKS                       R13 R12 K33 ["PaddingTop"]
       68 GETIMPORT                        R13 K32 [UDim.new]
       70 LOADN                            R14 0
       71 GETTABLEKS                       R15 R2 K21 ["permissionsBanner"]
       73 GETTABLEKS                       R15 R15 K38 ["padding"]
       75 GETTABLEKS                       R15 R15 K40 ["Bottom"]
       77 CALL                             R13 2 1
       78 SETTABLEKS                       R13 R12 K34 ["PaddingBottom"]
       80 GETIMPORT                        R13 K32 [UDim.new]
       82 LOADN                            R14 0
       83 GETTABLEKS                       R15 R2 K21 ["permissionsBanner"]
       85 GETTABLEKS                       R15 R15 K38 ["padding"]
       87 GETTABLEKS                       R15 R15 K41 ["Left"]
       89 CALL                             R13 2 1
       90 SETTABLEKS                       R13 R12 K35 ["PaddingLeft"]
       92 GETIMPORT                        R13 K32 [UDim.new]
       94 LOADN                            R14 0
       95 GETTABLEKS                       R15 R2 K21 ["permissionsBanner"]
       97 GETTABLEKS                       R15 R15 K38 ["padding"]
       99 GETTABLEKS                       R15 R15 K42 ["Right"]
      101 CALL                             R13 2 1
      102 SETTABLEKS                       R13 R12 K36 ["PaddingRight"]
      104 CALL                             R10 2 1
      105 SETTABLEKS                       R10 R9 K24 ["UIPadding"]
      107 GETUPVAL                         R10 0
      108 GETTABLEKS                       R10 R10 K7 ["createElement"]
      110 GETUPVAL                         R11 1
      111 DUPTABLE                         R12 K49 [{["Size"], ["AutomaticSize"], ["Layout"], ["Spacing"] = 12, ["HorizontalAlignment"], ["VerticalAlignment"], ["BackgroundTransparency"] = 1}]
      112 GETIMPORT                        R13 K50 [UDim2.new]
      114 LOADN                            R14 1
      115 LOADN                            R15 -100
      116 LOADN                            R16 0
      117 LOADN                            R17 0
      118 CALL                             R13 4 1
      119 SETTABLEKS                       R13 R12 K9 ["Size"]
      121 GETIMPORT                        R13 K20 [Enum.AutomaticSize.Y]
      123 SETTABLEKS                       R13 R12 K10 ["AutomaticSize"]
      125 GETIMPORT                        R13 K53 [Enum.FillDirection.Horizontal]
      127 SETTABLEKS                       R13 R12 K43 ["Layout"]
      129 GETIMPORT                        R13 K54 [Enum.HorizontalAlignment.Left]
      131 SETTABLEKS                       R13 R12 K46 ["HorizontalAlignment"]
      133 GETIMPORT                        R13 K56 [Enum.VerticalAlignment.Center]
      135 SETTABLEKS                       R13 R12 K47 ["VerticalAlignment"]
      137 DUPTABLE                         R13 K58 [{"InfoIcon", "BannerText"}]
      138 GETUPVAL                         R14 0
      139 GETTABLEKS                       R14 R14 K7 ["createElement"]
      141 LOADK                            R15 K59 ["ImageLabel"]
      142 DUPTABLE                         R16 K62 [{["Image"], ["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"] = 0}]
      143 GETTABLEKS                       R17 R2 K63 ["genreInfo"]
      145 GETTABLEKS                       R17 R17 K64 ["image"]
      147 SETTABLEKS                       R17 R16 K60 ["Image"]
      149 GETIMPORT                        R17 K66 [UDim2.fromOffset]
      151 GETTABLEKS                       R18 R2 K63 ["genreInfo"]
      153 GETTABLEKS                       R18 R18 K67 ["imageSize"]
      155 GETTABLEKS                       R19 R2 K63 ["genreInfo"]
      157 GETTABLEKS                       R19 R19 K67 ["imageSize"]
      159 CALL                             R17 2 1
      160 SETTABLEKS                       R17 R16 K9 ["Size"]
      162 CALL                             R14 2 1
      163 SETTABLEKS                       R14 R13 K57 ["InfoIcon"]
      165 GETUPVAL                         R14 0
      166 GETTABLEKS                       R14 R14 K7 ["createElement"]
      168 LOADK                            R15 K68 ["TextLabel"]
      169 GETUPVAL                         R16 2
      170 GETTABLEKS                       R16 R16 K69 ["Dictionary"]
      172 GETTABLEKS                       R16 R16 K70 ["join"]
      174 GETTABLEKS                       R17 R2 K71 ["fontStyle"]
      176 GETTABLEKS                       R17 R17 K72 ["Normal"]
      178 DUPTABLE                         R18 K79 [{["Text"], ["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True, ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      179 SETTABLEKS                       R4 R18 K73 ["Text"]
      181 GETTABLEKS                       R19 R2 K21 ["permissionsBanner"]
      183 GETTABLEKS                       R19 R19 K80 ["textColor"]
      185 SETTABLEKS                       R19 R18 K74 ["TextColor3"]
      187 GETIMPORT                        R19 K81 [Enum.TextXAlignment.Left]
      189 SETTABLEKS                       R19 R18 K75 ["TextXAlignment"]
      191 GETIMPORT                        R19 K82 [Enum.TextYAlignment.Center]
      193 SETTABLEKS                       R19 R18 K76 ["TextYAlignment"]
      195 GETIMPORT                        R19 K84 [Enum.AutomaticSize.XY]
      197 SETTABLEKS                       R19 R18 K10 ["AutomaticSize"]
      199 CALL                             R16 2 -1
      200 CALL                             R14 -1 1
      201 SETTABLEKS                       R14 R13 K3 ["BannerText"]
      203 CALL                             R10 3 1
      204 SETTABLEKS                       R10 R9 K25 ["LeftContent"]
      206 GETUPVAL                         R10 0
      207 GETTABLEKS                       R10 R10 K7 ["createElement"]
      209 GETUPVAL                         R11 3
      210 DUPTABLE                         R12 K90 [{["Text"], ["Style"] = "GameSettingsButton", ["Size"], ["Position"], ["AnchorPoint"], ["OnClick"]}]
      211 SETTABLEKS                       R5 R12 K73 ["Text"]
      213 GETIMPORT                        R13 K66 [UDim2.fromOffset]
      215 LOADN                            R14 80
      216 LOADN                            R15 32
      217 CALL                             R13 2 1
      218 SETTABLEKS                       R13 R12 K9 ["Size"]
      220 GETIMPORT                        R13 K50 [UDim2.new]
      222 LOADN                            R14 1
      223 GETTABLEKS                       R16 R2 K21 ["permissionsBanner"]
      225 GETTABLEKS                       R16 R16 K38 ["padding"]
      227 GETTABLEKS                       R16 R16 K42 ["Right"]
      229 MINUS                            R15 R16
      230 LOADK                            R16 K91 [0.5]
      231 LOADN                            R17 0
      232 CALL                             R13 4 1
      233 SETTABLEKS                       R13 R12 K87 ["Position"]
      235 GETIMPORT                        R13 K93 [Vector2.new]
      237 LOADN                            R14 1
      238 LOADK                            R15 K91 [0.5]
      239 CALL                             R13 2 1
      240 SETTABLEKS                       R13 R12 K88 ["AnchorPoint"]
      242 GETTABLEKS                       R13 R0 K94 ["onManageClick"]
      244 SETTABLEKS                       R13 R12 K89 ["OnClick"]
      246 CALL                             R10 2 1
      247 SETTABLEKS                       R10 R9 K26 ["ManageButton"]
      249 CALL                             R6 3 -1
      250 RETURN                           R6 -1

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
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R3 K9 ["withContext"]
       27 GETIMPORT                        R5 K4 [require]
       29 GETTABLEKS                       R6 R0 K5 ["Packages"]
       31 GETTABLEKS                       R6 R6 K10 ["Cryo"]
       33 CALL                             R5 1 1
       34 GETTABLEKS                       R6 R2 K11 ["UI"]
       36 GETTABLEKS                       R7 R6 K12 ["Button"]
       38 GETTABLEKS                       R8 R6 K13 ["Pane"]
       40 GETIMPORT                        R9 K4 [require]
       42 GETTABLEKS                       R10 R0 K14 ["Src"]
       44 GETTABLEKS                       R10 R10 K15 ["Util"]
       46 GETTABLEKS                       R10 R10 K16 ["BrowserUtils"]
       48 CALL                             R9 1 1
       49 GETTABLEKS                       R9 R9 K17 ["OpenExperienceSettings"]
       51 GETTABLEKS                       R10 R1 K18 ["PureComponent"]
       53 LOADK                            R12 K19 ["PermissionsBanner"]
       54 NAMECALL                         R10 R10 K20 ["extend"]
       56 CALL                             R10 2 1
       57 DUPCLOSURE                       R11 K21 [PROTO_1]
       58 CAPTURE                          VAL R9
       59 SETTABLEKS                       R11 R10 K22 ["init"]
       61 DUPCLOSURE                       R11 K23 [PROTO_2]
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R5
       65 CAPTURE                          VAL R7
       66 SETTABLEKS                       R11 R10 K24 ["render"]
       68 MOVE                             R11 R4
       69 DUPTABLE                         R12 K27 [{"Localization", "Stylizer"}]
       70 GETTABLEKS                       R13 R3 K25 ["Localization"]
       72 SETTABLEKS                       R13 R12 K25 ["Localization"]
       74 GETTABLEKS                       R13 R3 K26 ["Stylizer"]
       76 SETTABLEKS                       R13 R12 K26 ["Stylizer"]
       78 CALL                             R11 1 1
       79 MOVE                             R12 R10
       80 CALL                             R11 1 1
       81 MOVE                             R10 R11
       82 RETURN                           R10 1
