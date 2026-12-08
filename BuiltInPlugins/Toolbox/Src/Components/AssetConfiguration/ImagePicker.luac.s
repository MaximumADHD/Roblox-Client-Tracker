PROTO_0:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["props"]
        3 GETTABLEKS                       R3 R3 K1 ["ChooseThumbnail"]
        5 JUMPIFNOT                        R3 ; [+5]
        6 GETUPVAL                         R3 0
        7 DUPTABLE                         R5 K4 [{["hovered"] = True}]
        8 NAMECALL                         R3 R3 K5 ["setState"]
       10 CALL                             R3 2 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 DUPTABLE                         R5 K2 [{[1] = False}]
        2 NAMECALL                         R3 R3 K3 ["setState"]
        4 CALL                             R3 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R2 K2 [{[1] = False}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R2 R0 K4 ["onMouseEnter"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R2 R0 K5 ["onMouseLeave"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R2 R0 K1 ["props"]
        4 GETTABLEKS                       R3 R2 K2 ["IconFile"]
        6 GETTABLEKS                       R4 R2 K3 ["ThumbnailStatus"]
        8 GETTABLEKS                       R5 R1 K4 ["hovered"]
       10 LOADNIL                          R6
       11 LOADB                            R7 1
       12 JUMPIFEQKS                       R4 K5 ["Completed"] ; [+5]
       14 JUMPIFEQKNIL                     R4 ; [+2]
       16 LOADB                            R7 0 +1
       17 LOADB                            R7 1
       18 MOVE                             R9 R5
       19 JUMPIF                           R9 ; [+6]
       20 MOVE                             R9 R7
       21 JUMPIFNOT                        R9 ; [+4]
       22 JUMPIFEQKNIL                     R3 ; [+2]
       24 LOADB                            R9 0 +1
       25 LOADB                            R9 1
       26 NOT                              R8 R9
       27 JUMPIFNOT                        R3 ; [+9]
       28 GETTABLEKS                       R9 R2 K6 ["Localization"]
       30 LOADK                            R11 K7 ["AssetConfigPreview"]
       31 LOADK                            R12 K8 ["Preview"]
       32 NAMECALL                         R9 R9 K9 ["getText"]
       34 CALL                             R9 3 1
       35 MOVE                             R6 R9
       36 JUMP                             ; [+11]
       37 JUMPIFNOT                        R4 ; [+9]
       38 GETTABLEKS                       R9 R2 K6 ["Localization"]
       40 LOADK                            R11 K3 ["ThumbnailStatus"]
       41 MOVE                             R12 R4
       42 NAMECALL                         R9 R9 K9 ["getText"]
       44 CALL                             R9 3 1
       45 MOVE                             R6 R9
       46 JUMP                             ; [+1]
       47 LOADK                            R6 K10 [""]
       48 MOVE                             R9 R6
       49 MOVE                             R10 R8
       50 RETURN                           R9 2

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Size"]
        6 GETTABLEKS                       R4 R1 K3 ["Position"]
        8 GETTABLEKS                       R5 R1 K4 ["LayoutOrder"]
       10 GETTABLEKS                       R6 R1 K5 ["IconFile"]
       12 GETTABLEKS                       R7 R1 K6 ["AssetId"]
       14 GETTABLEKS                       R8 R1 K7 ["ChooseThumbnail"]
       16 GETTABLEKS                       R9 R2 K8 ["hovered"]
       18 GETTABLEKS                       R12 R1 K9 ["Localization"]
       20 NAMECALL                         R10 R0 K10 ["getStatus"]
       22 CALL                             R10 2 2
       23 GETUPVAL                         R12 0
       24 GETTABLEKS                       R12 R12 K11 ["PLUGIN_TEMP"]
       26 JUMPIFNOT                        R6 ; [+5]
       27 NAMECALL                         R13 R6 K12 ["GetTemporaryId"]
       29 CALL                             R13 1 1
       30 MOVE                             R12 R13
       31 JUMP                             ; [+13]
       32 JUMPIFNOT                        R7 ; [+12]
       33 GETUPVAL                         R13 1
       34 GETTABLEKS                       R13 R13 K13 ["constructAssetThumbnailUrl"]
       36 MOVE                             R14 R7
       37 GETUPVAL                         R15 2
       38 GETTABLEKS                       R15 R15 K14 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       40 GETUPVAL                         R16 2
       41 GETTABLEKS                       R16 R16 K14 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       43 CALL                             R13 3 1
       44 MOVE                             R12 R13
       45 GETUPVAL                         R13 3
       46 GETTABLEKS                       R13 R13 K15 ["createElement"]
       48 LOADK                            R14 K16 ["ImageButton"]
       49 NEWTABLE                         R15 16 0
       51 SETTABLEKS                       R4 R15 K3 ["Position"]
       53 SETTABLEKS                       R3 R15 K2 ["Size"]
       55 LOADN                            R16 1
       56 SETTABLEKS                       R16 R15 K17 ["BackgroundTransparency"]
       58 LOADN                            R16 0
       59 SETTABLEKS                       R16 R15 K18 ["BorderSizePixel"]
       61 LOADB                            R16 1
       62 SETTABLEKS                       R16 R15 K19 ["ClipsDescendants"]
       64 SETTABLEKS                       R12 R15 K20 ["Image"]
       66 GETUPVAL                         R16 3
       67 GETTABLEKS                       R16 R16 K21 ["Event"]
       69 GETTABLEKS                       R16 R16 K22 ["Activated"]
       71 SETTABLE                         R8 R15 R16
       72 GETUPVAL                         R16 3
       73 GETTABLEKS                       R16 R16 K21 ["Event"]
       75 GETTABLEKS                       R16 R16 K23 ["MouseEnter"]
       77 GETTABLEKS                       R17 R0 K24 ["onMouseEnter"]
       79 SETTABLE                         R17 R15 R16
       80 GETUPVAL                         R16 3
       81 GETTABLEKS                       R16 R16 K21 ["Event"]
       83 GETTABLEKS                       R16 R16 K25 ["mouseLeave"]
       85 GETTABLEKS                       R17 R0 K26 ["onMouseLeave"]
       87 SETTABLE                         R17 R15 R16
       88 SETTABLEKS                       R5 R15 K4 ["LayoutOrder"]
       90 DUPTABLE                         R16 K30 [{"ChangeIndication", "StatusFrame", "ChangeLabel"}]
       91 GETUPVAL                         R17 3
       92 GETTABLEKS                       R17 R17 K15 ["createElement"]
       94 LOADK                            R18 K31 ["ImageLabel"]
       95 DUPTABLE                         R19 K37 [{["Visible"], ["AnchorPoint"], ["Position"], ["Size"], ["Image"], ["ImageColor3"], ["BackgroundTransparency"] = 1, ["ImageRectSize"]}]
       96 SETTABLEKS                       R9 R19 K32 ["Visible"]
       98 GETIMPORT                        R20 K40 [Vector2.new]
      100 LOADN                            R21 0
      101 LOADN                            R22 1
      102 CALL                             R20 2 1
      103 SETTABLEKS                       R20 R19 K33 ["AnchorPoint"]
      105 GETIMPORT                        R20 K43 [UDim2.fromScale]
      107 LOADN                            R21 0
      108 LOADN                            R22 1
      109 CALL                             R20 2 1
      110 SETTABLEKS                       R20 R19 K3 ["Position"]
      112 GETIMPORT                        R20 K43 [UDim2.fromScale]
      114 LOADN                            R21 1
      115 LOADK                            R22 K44 [1.5]
      116 CALL                             R20 2 1
      117 SETTABLEKS                       R20 R19 K2 ["Size"]
      119 GETUPVAL                         R20 0
      120 GETTABLEKS                       R20 R20 K45 ["GRADIENT"]
      122 SETTABLEKS                       R20 R19 K20 ["Image"]
      124 GETIMPORT                        R20 K47 [Color3.new]
      126 LOADN                            R21 0
      127 LOADN                            R22 0
      128 LOADN                            R23 0
      129 CALL                             R20 3 1
      130 SETTABLEKS                       R20 R19 K34 ["ImageColor3"]
      132 GETUPVAL                         R20 4
      133 SETTABLEKS                       R20 R19 K36 ["ImageRectSize"]
      135 CALL                             R17 2 1
      136 SETTABLEKS                       R17 R16 K27 ["ChangeIndication"]
      138 MOVE                             R17 R11
      139 JUMPIFNOT                        R17 ; [+77]
      140 GETUPVAL                         R17 3
      141 GETTABLEKS                       R17 R17 K15 ["createElement"]
      143 LOADK                            R18 K48 ["Frame"]
      144 DUPTABLE                         R19 K51 [{["Position"], ["Size"], ["BackgroundColor3"], ["BackgroundTransparency"] = 0.5}]
      145 GETIMPORT                        R20 K52 [UDim2.new]
      147 LOADN                            R21 0
      148 LOADN                            R22 0
      149 LOADN                            R23 1
      150 LOADN                            R24 -40
      151 CALL                             R20 4 1
      152 SETTABLEKS                       R20 R19 K3 ["Position"]
      154 GETIMPORT                        R20 K52 [UDim2.new]
      156 LOADN                            R21 1
      157 LOADN                            R22 0
      158 LOADN                            R23 0
      159 LOADN                            R24 40
      160 CALL                             R20 4 1
      161 SETTABLEKS                       R20 R19 K2 ["Size"]
      163 GETIMPORT                        R20 K47 [Color3.new]
      165 LOADN                            R21 0
      166 LOADN                            R22 0
      167 LOADN                            R23 0
      168 CALL                             R20 3 1
      169 SETTABLEKS                       R20 R19 K49 ["BackgroundColor3"]
      171 DUPTABLE                         R20 K54 [{"Status"}]
      172 GETUPVAL                         R21 3
      173 GETTABLEKS                       R21 R21 K15 ["createElement"]
      175 LOADK                            R22 K55 ["TextLabel"]
      176 DUPTABLE                         R23 K60 [{["AnchorPoint"], ["Size"], ["Position"], ["Text"], ["TextColor3"], ["TextSize"], ["Font"], ["BackgroundTransparency"] = 1}]
      177 GETIMPORT                        R24 K40 [Vector2.new]
      179 LOADK                            R25 K50 [0.5]
      180 LOADK                            R26 K50 [0.5]
      181 CALL                             R24 2 1
      182 SETTABLEKS                       R24 R23 K33 ["AnchorPoint"]
      184 GETIMPORT                        R24 K43 [UDim2.fromScale]
      186 LOADN                            R25 1
      187 LOADN                            R26 1
      188 CALL                             R24 2 1
      189 SETTABLEKS                       R24 R23 K2 ["Size"]
      191 GETIMPORT                        R24 K43 [UDim2.fromScale]
      193 LOADK                            R25 K50 [0.5]
      194 LOADK                            R26 K50 [0.5]
      195 CALL                             R24 2 1
      196 SETTABLEKS                       R24 R23 K3 ["Position"]
      198 SETTABLEKS                       R10 R23 K56 ["Text"]
      200 GETUPVAL                         R24 5
      201 GETTABLEKS                       R24 R24 K61 ["WHITE"]
      203 SETTABLEKS                       R24 R23 K57 ["TextColor3"]
      205 GETUPVAL                         R24 6
      206 SETTABLEKS                       R24 R23 K58 ["TextSize"]
      208 GETUPVAL                         R24 2
      209 GETTABLEKS                       R24 R24 K62 ["FONT"]
      211 SETTABLEKS                       R24 R23 K59 ["Font"]
      213 CALL                             R21 2 1
      214 SETTABLEKS                       R21 R20 K53 ["Status"]
      216 CALL                             R17 3 1
      217 SETTABLEKS                       R17 R16 K28 ["StatusFrame"]
      219 MOVE                             R17 R9
      220 JUMPIFNOT                        R17 ; [+53]
      221 GETUPVAL                         R17 3
      222 GETTABLEKS                       R17 R17 K15 ["createElement"]
      224 LOADK                            R18 K55 ["TextLabel"]
      225 DUPTABLE                         R19 K65 [{["AnchorPoint"], ["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["TextColor3"], ["TextSize"], ["Font"], ["ZIndex"] = 2}]
      226 GETIMPORT                        R20 K40 [Vector2.new]
      228 LOADN                            R21 0
      229 LOADN                            R22 1
      230 CALL                             R20 2 1
      231 SETTABLEKS                       R20 R19 K33 ["AnchorPoint"]
      233 GETIMPORT                        R20 K52 [UDim2.new]
      235 LOADN                            R21 0
      236 LOADN                            R22 0
      237 LOADN                            R23 1
      238 LOADN                            R24 -15
      239 CALL                             R20 4 1
      240 SETTABLEKS                       R20 R19 K3 ["Position"]
      242 GETIMPORT                        R20 K52 [UDim2.new]
      244 LOADN                            R21 1
      245 LOADN                            R22 0
      246 LOADN                            R23 0
      247 LOADN                            R24 30
      248 CALL                             R20 4 1
      249 SETTABLEKS                       R20 R19 K2 ["Size"]
      251 GETTABLEKS                       R20 R1 K9 ["Localization"]
      253 LOADK                            R22 K66 ["AssetConfigPreview"]
      254 LOADK                            R23 K67 ["Change"]
      255 NAMECALL                         R20 R20 K68 ["getText"]
      257 CALL                             R20 3 1
      258 SETTABLEKS                       R20 R19 K56 ["Text"]
      260 GETUPVAL                         R20 5
      261 GETTABLEKS                       R20 R20 K61 ["WHITE"]
      263 SETTABLEKS                       R20 R19 K57 ["TextColor3"]
      265 GETUPVAL                         R20 6
      266 SETTABLEKS                       R20 R19 K58 ["TextSize"]
      268 GETUPVAL                         R20 2
      269 GETTABLEKS                       R20 R20 K62 ["FONT"]
      271 SETTABLEKS                       R20 R19 K59 ["Font"]
      273 CALL                             R17 2 1
      274 SETTABLEKS                       R17 R16 K29 ["ChangeLabel"]
      276 CALL                             R13 3 -1
      277 RETURN                           R13 -1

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
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K9 ["Util"]
       27 GETIMPORT                        R5 K5 [require]
       29 GETTABLEKS                       R6 R4 K10 ["Images"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R4 K11 ["Constants"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K5 [require]
       39 GETTABLEKS                       R8 R4 K12 ["Urls"]
       41 CALL                             R7 1 1
       42 GETIMPORT                        R8 K5 [require]
       44 GETTABLEKS                       R9 R4 K13 ["Colors"]
       46 CALL                             R8 1 1
       47 GETTABLEKS                       R9 R3 K14 ["ContextServices"]
       49 GETTABLEKS                       R10 R9 K15 ["withContext"]
       51 GETTABLEKS                       R11 R2 K16 ["PureComponent"]
       53 LOADK                            R13 K17 ["ImagePicker"]
       54 NAMECALL                         R11 R11 K18 ["extend"]
       56 CALL                             R11 2 1
       57 GETTABLEKS                       R12 R6 K19 ["FONT_SIZE_MEDIUM"]
       59 GETIMPORT                        R13 K22 [Vector2.new]
       61 LOADN                            R14 512
       62 LOADN                            R15 256
       63 CALL                             R13 2 1
       64 DUPCLOSURE                       R14 K23 [PROTO_2]
       65 SETTABLEKS                       R14 R11 K24 ["init"]
       67 DUPCLOSURE                       R14 K25 [PROTO_3]
       68 SETTABLEKS                       R14 R11 K26 ["getStatus"]
       70 DUPCLOSURE                       R14 K27 [PROTO_4]
       71 CAPTURE                          VAL R5
       72 CAPTURE                          VAL R7
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R13
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R12
       78 SETTABLEKS                       R14 R11 K28 ["render"]
       80 MOVE                             R14 R10
       81 DUPTABLE                         R15 K31 [{"Stylizer", "Localization"}]
       82 GETTABLEKS                       R16 R9 K29 ["Stylizer"]
       84 SETTABLEKS                       R16 R15 K29 ["Stylizer"]
       86 GETTABLEKS                       R16 R9 K30 ["Localization"]
       88 SETTABLEKS                       R16 R15 K30 ["Localization"]
       90 CALL                             R14 1 1
       91 MOVE                             R15 R11
       92 CALL                             R14 1 1
       93 MOVE                             R11 R14
       94 RETURN                           R11 1
