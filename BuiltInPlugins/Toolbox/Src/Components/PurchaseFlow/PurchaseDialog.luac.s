PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Buttons"]
        4 GETTABLEKS                       R3 R1 K2 ["OnButtonClicked"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["Title"]
       10 GETTABLEKS                       R6 R1 K5 ["Prompt"]
       12 GETTABLEKS                       R7 R1 K6 ["Thumbnail"]
       14 GETTABLEKS                       R8 R1 K7 ["Balance"]
       16 GETTABLEKS                       R9 R0 K0 ["props"]
       18 GETTABLEKS                       R9 R9 K8 ["Stylizer"]
       20 GETUPVAL                         R10 0
       21 GETTABLEKS                       R11 R1 K9 ["Localization"]
       23 LOADK                            R13 K10 ["Purchase"]
       24 LOADK                            R14 K11 ["RobuxBalance"]
       25 NAMECALL                         R11 R11 K12 ["getText"]
       27 CALL                             R11 3 1
       28 GETUPVAL                         R12 1
       29 GETTABLEKS                       R12 R12 K13 ["FONT_SIZE_MEDIUM"]
       31 LOADNIL                          R13
       32 GETIMPORT                        R14 K16 [Vector2.new]
       34 LOADN                            R15 0
       35 LOADN                            R16 0
       36 CALL                             R14 2 -1
       37 CALL                             R10 -1 1
       38 GETTABLEKS                       R10 R10 K17 ["X"]
       40 GETUPVAL                         R12 2
       41 GETTABLEKS                       R12 R12 K18 ["IMAGE_SIZE"]
       43 GETTABLEKS                       R12 R12 K17 ["X"]
       45 GETTABLEKS                       R12 R12 K19 ["Offset"]
       47 GETUPVAL                         R13 2
       48 GETTABLEKS                       R13 R13 K20 ["PROMPT_SIZE"]
       50 GETTABLEKS                       R13 R13 K17 ["X"]
       52 GETTABLEKS                       R13 R13 K19 ["Offset"]
       54 ADD                              R11 R12 R13
       55 GETUPVAL                         R13 2
       56 GETTABLEKS                       R13 R13 K20 ["PROMPT_SIZE"]
       58 GETTABLEKS                       R13 R13 K21 ["Y"]
       60 GETTABLEKS                       R13 R13 K19 ["Offset"]
       62 GETUPVAL                         R14 2
       63 GETTABLEKS                       R14 R14 K22 ["BALANCE_SIZE"]
       65 GETTABLEKS                       R14 R14 K21 ["Y"]
       67 GETTABLEKS                       R14 R14 K19 ["Offset"]
       69 ADD                              R12 R13 R14
       70 GETUPVAL                         R13 3
       71 GETTABLEKS                       R13 R13 K23 ["createElement"]
       73 GETUPVAL                         R14 4
       74 DUPTABLE                         R15 K27 [{"Title", "MinContentSize", "Buttons", "OnButtonPressed", "OnClose", "MigrateToStudioFoundation"}]
       75 SETTABLEKS                       R5 R15 K4 ["Title"]
       77 GETIMPORT                        R16 K16 [Vector2.new]
       79 MOVE                             R17 R11
       80 MOVE                             R18 R12
       81 CALL                             R16 2 1
       82 SETTABLEKS                       R16 R15 K24 ["MinContentSize"]
       84 SETTABLEKS                       R2 R15 K1 ["Buttons"]
       86 SETTABLEKS                       R3 R15 K25 ["OnButtonPressed"]
       88 SETTABLEKS                       R4 R15 K3 ["OnClose"]
       90 GETTABLEKS                       R16 R1 K26 ["MigrateToStudioFoundation"]
       92 SETTABLEKS                       R16 R15 K26 ["MigrateToStudioFoundation"]
       94 DUPTABLE                         R16 K28 [{"Thumbnail", "Prompt", "Balance"}]
       95 GETUPVAL                         R17 3
       96 GETTABLEKS                       R17 R17 K23 ["createElement"]
       98 LOADK                            R18 K29 ["ImageLabel"]
       99 DUPTABLE                         R19 K34 [{["Size"], ["BackgroundTransparency"] = 1, ["Image"]}]
      100 GETUPVAL                         R20 2
      101 GETTABLEKS                       R20 R20 K18 ["IMAGE_SIZE"]
      103 SETTABLEKS                       R20 R19 K30 ["Size"]
      105 SETTABLEKS                       R7 R19 K33 ["Image"]
      107 CALL                             R17 2 1
      108 SETTABLEKS                       R17 R16 K6 ["Thumbnail"]
      110 GETUPVAL                         R17 3
      111 GETTABLEKS                       R17 R17 K23 ["createElement"]
      113 LOADK                            R18 K35 ["TextLabel"]
      114 DUPTABLE                         R19 K46 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"], ["TextWrapped"] = True}]
      115 GETUPVAL                         R20 2
      116 GETTABLEKS                       R20 R20 K20 ["PROMPT_SIZE"]
      118 SETTABLEKS                       R20 R19 K30 ["Size"]
      120 GETIMPORT                        R20 K49 [UDim2.fromScale]
      122 LOADN                            R21 1
      123 LOADN                            R22 0
      124 CALL                             R20 2 1
      125 SETTABLEKS                       R20 R19 K36 ["Position"]
      127 GETIMPORT                        R20 K16 [Vector2.new]
      129 LOADN                            R21 1
      130 LOADN                            R22 0
      131 CALL                             R20 2 1
      132 SETTABLEKS                       R20 R19 K37 ["AnchorPoint"]
      134 SETTABLEKS                       R6 R19 K38 ["Text"]
      136 GETUPVAL                         R20 1
      137 GETTABLEKS                       R20 R20 K50 ["FONT_SIZE_LARGE"]
      139 SETTABLEKS                       R20 R19 K39 ["TextSize"]
      141 GETUPVAL                         R20 1
      142 GETTABLEKS                       R20 R20 K51 ["FONT"]
      144 SETTABLEKS                       R20 R19 K40 ["Font"]
      146 GETIMPORT                        R20 K54 [Enum.TextXAlignment.Left]
      148 SETTABLEKS                       R20 R19 K41 ["TextXAlignment"]
      150 GETIMPORT                        R20 K56 [Enum.TextYAlignment.Top]
      152 SETTABLEKS                       R20 R19 K42 ["TextYAlignment"]
      154 GETTABLEKS                       R20 R9 K57 ["purchaseDialog"]
      156 GETTABLEKS                       R20 R20 K58 ["promptText"]
      158 SETTABLEKS                       R20 R19 K43 ["TextColor3"]
      160 CALL                             R17 2 1
      161 SETTABLEKS                       R17 R16 K5 ["Prompt"]
      163 GETUPVAL                         R17 3
      164 GETTABLEKS                       R17 R17 K23 ["createElement"]
      166 LOADK                            R18 K59 ["Frame"]
      167 DUPTABLE                         R19 K60 [{["Size"], ["Position"], ["AnchorPoint"], ["BackgroundTransparency"] = 1}]
      168 GETUPVAL                         R20 2
      169 GETTABLEKS                       R20 R20 K22 ["BALANCE_SIZE"]
      171 SETTABLEKS                       R20 R19 K30 ["Size"]
      173 GETUPVAL                         R20 2
      174 GETTABLEKS                       R20 R20 K61 ["BALANCE_POSITION"]
      176 SETTABLEKS                       R20 R19 K36 ["Position"]
      178 GETIMPORT                        R20 K16 [Vector2.new]
      180 LOADN                            R21 1
      181 LOADN                            R22 0
      182 CALL                             R20 2 1
      183 SETTABLEKS                       R20 R19 K37 ["AnchorPoint"]
      185 DUPTABLE                         R20 K65 [{"Layout", "Text", "Icon", "Robux"}]
      186 GETUPVAL                         R21 3
      187 GETTABLEKS                       R21 R21 K23 ["createElement"]
      189 LOADK                            R22 K66 ["UIListLayout"]
      190 DUPTABLE                         R23 K71 [{"SortOrder", "FillDirection", "VerticalAlignment", "Padding"}]
      191 GETIMPORT                        R24 K73 [Enum.SortOrder.LayoutOrder]
      193 SETTABLEKS                       R24 R23 K67 ["SortOrder"]
      195 GETIMPORT                        R24 K75 [Enum.FillDirection.Horizontal]
      197 SETTABLEKS                       R24 R23 K68 ["FillDirection"]
      199 GETIMPORT                        R24 K77 [Enum.VerticalAlignment.Center]
      201 SETTABLEKS                       R24 R23 K69 ["VerticalAlignment"]
      203 GETUPVAL                         R24 2
      204 GETTABLEKS                       R24 R24 K78 ["BALANCE_PADDING"]
      206 SETTABLEKS                       R24 R23 K70 ["Padding"]
      208 CALL                             R21 2 1
      209 SETTABLEKS                       R21 R20 K62 ["Layout"]
      211 GETUPVAL                         R21 3
      212 GETTABLEKS                       R21 R21 K23 ["createElement"]
      214 LOADK                            R22 K35 ["TextLabel"]
      215 DUPTABLE                         R23 K79 [{["LayoutOrder"] = 1, ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextColor3"]}]
      216 GETIMPORT                        R24 K80 [UDim2.new]
      218 LOADN                            R25 0
      219 MOVE                             R26 R10
      220 LOADN                            R27 1
      221 LOADN                            R28 0
      222 CALL                             R24 4 1
      223 SETTABLEKS                       R24 R23 K30 ["Size"]
      225 GETTABLEKS                       R24 R1 K9 ["Localization"]
      227 LOADK                            R26 K10 ["Purchase"]
      228 LOADK                            R27 K11 ["RobuxBalance"]
      229 NAMECALL                         R24 R24 K12 ["getText"]
      231 CALL                             R24 3 1
      232 SETTABLEKS                       R24 R23 K38 ["Text"]
      234 GETUPVAL                         R24 1
      235 GETTABLEKS                       R24 R24 K13 ["FONT_SIZE_MEDIUM"]
      237 SETTABLEKS                       R24 R23 K39 ["TextSize"]
      239 GETUPVAL                         R24 1
      240 GETTABLEKS                       R24 R24 K51 ["FONT"]
      242 SETTABLEKS                       R24 R23 K40 ["Font"]
      244 GETTABLEKS                       R24 R9 K57 ["purchaseDialog"]
      246 GETTABLEKS                       R24 R24 K81 ["balanceText"]
      248 SETTABLEKS                       R24 R23 K43 ["TextColor3"]
      250 CALL                             R21 2 1
      251 SETTABLEKS                       R21 R20 K38 ["Text"]
      253 GETUPVAL                         R21 3
      254 GETTABLEKS                       R21 R21 K23 ["createElement"]
      256 LOADK                            R22 K29 ["ImageLabel"]
      257 DUPTABLE                         R23 K84 [{["LayoutOrder"] = 2, ["Size"], ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"]}]
      258 GETUPVAL                         R24 2
      259 GETTABLEKS                       R24 R24 K85 ["ROBUX_SIZE"]
      261 SETTABLEKS                       R24 R23 K30 ["Size"]
      263 GETUPVAL                         R24 5
      264 GETTABLEKS                       R24 R24 K86 ["ROBUX_SMALL"]
      266 SETTABLEKS                       R24 R23 K33 ["Image"]
      268 GETTABLEKS                       R24 R9 K57 ["purchaseDialog"]
      270 GETTABLEKS                       R24 R24 K81 ["balanceText"]
      272 SETTABLEKS                       R24 R23 K83 ["ImageColor3"]
      274 CALL                             R21 2 1
      275 SETTABLEKS                       R21 R20 K63 ["Icon"]
      277 GETUPVAL                         R21 3
      278 GETTABLEKS                       R21 R21 K23 ["createElement"]
      280 LOADK                            R22 K35 ["TextLabel"]
      281 DUPTABLE                         R23 K88 [{["LayoutOrder"] = 3, ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextSize"], ["Font"], ["TextXAlignment"], ["TextColor3"]}]
      282 GETIMPORT                        R24 K49 [UDim2.fromScale]
      284 LOADN                            R25 1
      285 LOADN                            R26 1
      286 CALL                             R24 2 1
      287 SETTABLEKS                       R24 R23 K30 ["Size"]
      289 SETTABLEKS                       R8 R23 K38 ["Text"]
      291 GETUPVAL                         R24 1
      292 GETTABLEKS                       R24 R24 K13 ["FONT_SIZE_MEDIUM"]
      294 SETTABLEKS                       R24 R23 K39 ["TextSize"]
      296 GETUPVAL                         R24 1
      297 GETTABLEKS                       R24 R24 K51 ["FONT"]
      299 SETTABLEKS                       R24 R23 K40 ["Font"]
      301 GETIMPORT                        R24 K54 [Enum.TextXAlignment.Left]
      303 SETTABLEKS                       R24 R23 K41 ["TextXAlignment"]
      305 GETTABLEKS                       R24 R9 K57 ["purchaseDialog"]
      307 GETTABLEKS                       R24 R24 K81 ["balanceText"]
      309 SETTABLEKS                       R24 R23 K43 ["TextColor3"]
      311 CALL                             R21 2 1
      312 SETTABLEKS                       R21 R20 K64 ["Robux"]
      314 CALL                             R17 3 1
      315 SETTABLEKS                       R17 R16 K7 ["Balance"]
      317 CALL                             R13 3 -1
      318 RETURN                           R13 -1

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
       20 GETTABLEKS                       R4 R1 K7 ["Framework"]
       22 CALL                             R3 1 1
       23 GETTABLEKS                       R4 R3 K8 ["ContextServices"]
       25 GETTABLEKS                       R5 R4 K9 ["withContext"]
       27 GETIMPORT                        R6 K5 [require]
       29 GETTABLEKS                       R7 R0 K10 ["Src"]
       31 GETTABLEKS                       R7 R7 K11 ["Components"]
       33 GETTABLEKS                       R7 R7 K12 ["ToolboxStyledDialog"]
       35 CALL                             R6 1 1
       36 GETTABLEKS                       R7 R3 K13 ["Util"]
       38 GETTABLEKS                       R7 R7 K14 ["GetTextSize"]
       40 GETIMPORT                        R8 K5 [require]
       42 GETTABLEKS                       R9 R0 K10 ["Src"]
       44 GETTABLEKS                       R9 R9 K13 ["Util"]
       46 GETTABLEKS                       R9 R9 K15 ["Images"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K5 [require]
       51 GETTABLEKS                       R10 R0 K10 ["Src"]
       53 GETTABLEKS                       R10 R10 K13 ["Util"]
       55 GETTABLEKS                       R10 R10 K16 ["Constants"]
       57 CALL                             R9 1 1
       58 GETTABLEKS                       R10 R9 K17 ["Dialog"]
       60 GETTABLEKS                       R11 R2 K18 ["PureComponent"]
       62 LOADK                            R13 K19 ["PurchaseDialog"]
       63 NAMECALL                         R11 R11 K20 ["extend"]
       65 CALL                             R11 2 1
       66 DUPCLOSURE                       R12 K21 [PROTO_0]
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R9
       69 CAPTURE                          VAL R10
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R6
       72 CAPTURE                          VAL R8
       73 SETTABLEKS                       R12 R11 K22 ["render"]
       75 MOVE                             R12 R5
       76 DUPTABLE                         R13 K25 [{"Localization", "Stylizer"}]
       77 GETTABLEKS                       R14 R4 K23 ["Localization"]
       79 SETTABLEKS                       R14 R13 K23 ["Localization"]
       81 GETTABLEKS                       R14 R4 K24 ["Stylizer"]
       83 SETTABLEKS                       R14 R13 K24 ["Stylizer"]
       85 CALL                             R12 1 1
       86 MOVE                             R13 R11
       87 CALL                             R12 1 1
       88 MOVE                             R11 R12
       89 RETURN                           R11 1
