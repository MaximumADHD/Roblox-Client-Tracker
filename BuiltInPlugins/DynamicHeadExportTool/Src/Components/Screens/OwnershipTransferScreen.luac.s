PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["close"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["createElement"]
        7 LOADK                            R4 K3 ["Frame"]
        8 DUPTABLE                         R5 K6 [{"BackgroundColor3", "Size"}]
        9 GETTABLEKS                       R7 R1 K7 ["Stylizer"]
       11 GETUPVAL                         R8 1
       12 GETTABLEKS                       R8 R8 K8 ["MainBackground"]
       14 GETTABLE                         R6 R7 R8
       15 SETTABLEKS                       R6 R5 K4 ["BackgroundColor3"]
       17 GETIMPORT                        R6 K11 [UDim2.fromScale]
       19 LOADN                            R7 1
       20 LOADN                            R8 1
       21 CALL                             R6 2 1
       22 SETTABLEKS                       R6 R5 K5 ["Size"]
       24 DUPTABLE                         R6 K15 [{"UIPadding", "Content", "Button"}]
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K2 ["createElement"]
       28 LOADK                            R8 K12 ["UIPadding"]
       29 DUPTABLE                         R9 K20 [{"PaddingBottom", "PaddingLeft", "PaddingRight", "PaddingTop"}]
       30 GETIMPORT                        R10 K23 [UDim.new]
       32 LOADN                            R11 0
       33 GETUPVAL                         R12 2
       34 GETTABLEKS                       R12 R12 K24 ["Padding"]
       36 CALL                             R10 2 1
       37 SETTABLEKS                       R10 R9 K16 ["PaddingBottom"]
       39 GETIMPORT                        R10 K23 [UDim.new]
       41 LOADN                            R11 0
       42 GETUPVAL                         R12 2
       43 GETTABLEKS                       R12 R12 K24 ["Padding"]
       45 CALL                             R10 2 1
       46 SETTABLEKS                       R10 R9 K17 ["PaddingLeft"]
       48 GETIMPORT                        R10 K23 [UDim.new]
       50 LOADN                            R11 0
       51 GETUPVAL                         R12 2
       52 GETTABLEKS                       R12 R12 K24 ["Padding"]
       54 CALL                             R10 2 1
       55 SETTABLEKS                       R10 R9 K18 ["PaddingRight"]
       57 GETIMPORT                        R10 K23 [UDim.new]
       59 LOADN                            R11 0
       60 GETUPVAL                         R12 2
       61 GETTABLEKS                       R12 R12 K24 ["Padding"]
       63 CALL                             R10 2 1
       64 SETTABLEKS                       R10 R9 K19 ["PaddingTop"]
       66 CALL                             R7 2 1
       67 SETTABLEKS                       R7 R6 K12 ["UIPadding"]
       69 GETUPVAL                         R7 0
       70 GETTABLEKS                       R7 R7 K2 ["createElement"]
       72 LOADK                            R8 K3 ["Frame"]
       73 DUPTABLE                         R9 K27 [{["BackgroundTransparency"] = 1, ["Size"]}]
       74 GETIMPORT                        R10 K28 [UDim2.new]
       76 LOADN                            R11 1
       77 LOADN                            R12 0
       78 LOADN                            R13 1
       79 LOADN                            R16 30
       80 GETUPVAL                         R17 2
       81 GETTABLEKS                       R17 R17 K24 ["Padding"]
       83 ADD                              R15 R16 R17
       84 MINUS                            R14 R15
       85 CALL                             R10 4 1
       86 SETTABLEKS                       R10 R9 K5 ["Size"]
       88 DUPTABLE                         R10 K32 [{"UIListLayout", "TextLabel", "MultiLineTextInput"}]
       89 GETUPVAL                         R11 0
       90 GETTABLEKS                       R11 R11 K2 ["createElement"]
       92 LOADK                            R12 K29 ["UIListLayout"]
       93 DUPTABLE                         R13 K35 [{"SortOrder", "VerticalAlignment", "Padding"}]
       94 GETIMPORT                        R14 K38 [Enum.SortOrder.LayoutOrder]
       96 SETTABLEKS                       R14 R13 K33 ["SortOrder"]
       98 GETIMPORT                        R14 K40 [Enum.VerticalAlignment.Top]
      100 SETTABLEKS                       R14 R13 K34 ["VerticalAlignment"]
      102 GETIMPORT                        R14 K23 [UDim.new]
      104 LOADN                            R15 0
      105 GETUPVAL                         R16 2
      106 GETTABLEKS                       R16 R16 K24 ["Padding"]
      108 CALL                             R14 2 1
      109 SETTABLEKS                       R14 R13 K24 ["Padding"]
      111 CALL                             R11 2 1
      112 SETTABLEKS                       R11 R10 K29 ["UIListLayout"]
      114 GETUPVAL                         R11 0
      115 GETTABLEKS                       R11 R11 K2 ["createElement"]
      117 GETUPVAL                         R12 3
      118 DUPTABLE                         R13 K46 [{["LayoutOrder"] = 1, ["Text"], ["Style"] = "Title", ["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["TextXAlignment"]}]
      119 LOADK                            R16 K47 ["Plugin"]
      120 LOADK                            R17 K48 ["OwnershipTransferAssetIds"]
      121 NAMECALL                         R14 R2 K49 ["getText"]
      123 CALL                             R14 3 1
      124 SETTABLEKS                       R14 R13 K41 ["Text"]
      126 GETIMPORT                        R14 K28 [UDim2.new]
      128 LOADN                            R15 1
      129 LOADN                            R16 0
      130 LOADN                            R17 0
      131 LOADN                            R18 20
      132 CALL                             R14 4 1
      133 SETTABLEKS                       R14 R13 K5 ["Size"]
      135 GETIMPORT                        R14 K28 [UDim2.new]
      137 LOADN                            R15 0
      138 LOADN                            R16 0
      139 LOADN                            R17 0
      140 LOADN                            R18 0
      141 CALL                             R14 4 1
      142 SETTABLEKS                       R14 R13 K44 ["Position"]
      144 GETIMPORT                        R14 K51 [Enum.TextXAlignment.Center]
      146 SETTABLEKS                       R14 R13 K45 ["TextXAlignment"]
      148 CALL                             R11 2 1
      149 SETTABLEKS                       R11 R10 K30 ["TextLabel"]
      151 GETUPVAL                         R11 0
      152 GETTABLEKS                       R11 R11 K2 ["createElement"]
      154 GETUPVAL                         R12 4
      155 DUPTABLE                         R13 K55 [{["LayoutOrder"] = 2, ["TextInputProps"], ["Style"] = "FilledRoundedBorder", ["Size"], ["Position"]}]
      156 DUPTABLE                         R14 K58 [{["Text"], ["Enabled"] = False}]
      157 GETTABLEKS                       R15 R0 K0 ["props"]
      159 GETTABLEKS                       R15 R15 K59 ["ownershipTransferText"]
      161 SETTABLEKS                       R15 R14 K41 ["Text"]
      163 SETTABLEKS                       R14 R13 K53 ["TextInputProps"]
      165 GETIMPORT                        R14 K28 [UDim2.new]
      167 LOADN                            R15 1
      168 LOADN                            R16 0
      169 LOADN                            R17 1
      170 LOADN                            R20 20
      171 GETUPVAL                         R21 2
      172 GETTABLEKS                       R21 R21 K24 ["Padding"]
      174 ADD                              R19 R20 R21
      175 MINUS                            R18 R19
      176 CALL                             R14 4 1
      177 SETTABLEKS                       R14 R13 K5 ["Size"]
      179 GETIMPORT                        R14 K28 [UDim2.new]
      181 LOADN                            R15 0
      182 LOADN                            R16 0
      183 LOADN                            R17 0
      184 LOADN                            R18 0
      185 CALL                             R14 4 1
      186 SETTABLEKS                       R14 R13 K44 ["Position"]
      188 CALL                             R11 2 1
      189 SETTABLEKS                       R11 R10 K31 ["MultiLineTextInput"]
      191 CALL                             R7 3 1
      192 SETTABLEKS                       R7 R6 K13 ["Content"]
      194 GETUPVAL                         R7 0
      195 GETTABLEKS                       R7 R7 K2 ["createElement"]
      197 GETUPVAL                         R8 5
      198 DUPTABLE                         R9 K64 [{["Text"], ["Style"] = "Round", ["TextSize"] = 24, ["Size"], ["Position"], ["OnClick"]}]
      199 LOADK                            R12 K47 ["Plugin"]
      200 LOADK                            R13 K65 ["CloseButton"]
      201 NAMECALL                         R10 R2 K49 ["getText"]
      203 CALL                             R10 3 1
      204 SETTABLEKS                       R10 R9 K41 ["Text"]
      206 GETIMPORT                        R10 K28 [UDim2.new]
      208 LOADN                            R11 1
      209 LOADN                            R12 0
      210 LOADN                            R13 0
      211 LOADN                            R14 30
      212 CALL                             R10 4 1
      213 SETTABLEKS                       R10 R9 K5 ["Size"]
      215 GETIMPORT                        R10 K28 [UDim2.new]
      217 LOADN                            R11 0
      218 LOADN                            R12 0
      219 LOADN                            R13 1
      220 LOADN                            R14 -30
      221 CALL                             R10 4 1
      222 SETTABLEKS                       R10 R9 K44 ["Position"]
      224 NEWCLOSURE                       R10 P0
      225 CAPTURE                          VAL R1
      226 SETTABLEKS                       R10 R9 K63 ["OnClick"]
      228 CALL                             R7 2 1
      229 SETTABLEKS                       R7 R6 K14 ["Button"]
      231 CALL                             R3 3 -1
      232 RETURN                           R3 -1

PROTO_2:
        0 DUPTABLE                         R2 K1 [{"ownershipTransferText"}]
        1 GETTABLEKS                       R3 R0 K2 ["PluginReducer"]
        3 GETTABLEKS                       R3 R3 K0 ["ownershipTransferText"]
        5 SETTABLEKS                       R3 R2 K0 ["ownershipTransferText"]
        7 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADB                            R2 0
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K1 [{"close"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["close"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["DynamicHeadExportTool"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["RoactRodux"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       30 GETTABLEKS                       R5 R3 K11 ["UI"]
       32 GETTABLEKS                       R6 R5 K12 ["Button"]
       34 GETTABLEKS                       R7 R5 K13 ["TextLabel"]
       36 GETTABLEKS                       R8 R3 K11 ["UI"]
       38 GETTABLEKS                       R8 R8 K14 ["MultiLineTextInput"]
       40 GETTABLEKS                       R9 R3 K15 ["Style"]
       42 GETTABLEKS                       R9 R9 K16 ["StyleKey"]
       44 GETIMPORT                        R10 K5 [require]
       46 GETTABLEKS                       R11 R0 K17 ["Src"]
       48 GETTABLEKS                       R11 R11 K18 ["Actions"]
       50 GETTABLEKS                       R11 R11 K19 ["SetEnabled"]
       52 CALL                             R10 1 1
       53 GETIMPORT                        R11 K5 [require]
       55 GETTABLEKS                       R12 R0 K17 ["Src"]
       57 GETTABLEKS                       R12 R12 K20 ["Constants"]
       59 CALL                             R11 1 1
       60 GETTABLEKS                       R12 R1 K21 ["PureComponent"]
       62 LOADK                            R14 K22 ["OwnershipTransferScreen"]
       63 NAMECALL                         R12 R12 K23 ["extend"]
       65 CALL                             R12 2 1
       66 DUPCLOSURE                       R13 K24 [PROTO_1]
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R9
       69 CAPTURE                          VAL R11
       70 CAPTURE                          VAL R7
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R6
       73 SETTABLEKS                       R13 R12 K25 ["render"]
       75 GETTABLEKS                       R13 R4 K26 ["withContext"]
       77 DUPTABLE                         R14 K30 [{"Localization", "Stylizer", "Plugin"}]
       78 GETTABLEKS                       R15 R4 K27 ["Localization"]
       80 SETTABLEKS                       R15 R14 K27 ["Localization"]
       82 GETTABLEKS                       R15 R4 K28 ["Stylizer"]
       84 SETTABLEKS                       R15 R14 K28 ["Stylizer"]
       86 GETTABLEKS                       R15 R4 K29 ["Plugin"]
       88 SETTABLEKS                       R15 R14 K29 ["Plugin"]
       90 CALL                             R13 1 1
       91 MOVE                             R14 R12
       92 CALL                             R13 1 1
       93 MOVE                             R12 R13
       94 DUPCLOSURE                       R13 K31 [PROTO_2]
       95 DUPCLOSURE                       R14 K32 [PROTO_4]
       96 CAPTURE                          VAL R10
       97 GETTABLEKS                       R15 R2 K33 ["connect"]
       99 MOVE                             R16 R13
      100 MOVE                             R17 R14
      101 CALL                             R15 2 1
      102 MOVE                             R16 R12
      103 CALL                             R15 1 -1
      104 RETURN                           R15 -1
