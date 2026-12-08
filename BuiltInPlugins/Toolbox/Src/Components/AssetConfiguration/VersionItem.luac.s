PROTO_0:
        0 NEWTABLE                         R2 0 0
        2 SETTABLEKS                       R2 R0 K0 ["state"]
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ItemClickCallBack"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["versions"]
        6 GETTABLEKS                       R4 R1 K3 ["ItemInfo"]
        8 JUMPIF                           R4 ; [+2]
        9 NEWTABLE                         R4 0 0
       11 GETTABLEKS                       R5 R1 K4 ["IsCurrent"]
       13 GETTABLEKS                       R6 R1 K5 ["SelectVersion"]
       15 LOADNIL                          R7
       16 JUMPIFNOT                        R5 ; [+2]
       17 LOADN                            R7 1
       18 JUMP                             ; [+7]
       19 GETTABLEKS                       R8 R4 K6 ["assetVersionNumber"]
       21 JUMPIFNOTEQ                      R6 R8 ; [+3]
       23 LOADN                            R7 2
       24 JUMP                             ; [+1]
       25 LOADN                            R7 3
       26 GETUPVAL                         R8 0
       27 GETTABLEKS                       R8 R8 K7 ["constructAssetThumbnailUrl"]
       29 GETTABLEKS                       R9 R4 K8 ["assetId"]
       31 GETUPVAL                         R10 1
       32 GETTABLEKS                       R10 R10 K9 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       34 GETUPVAL                         R11 1
       35 GETTABLEKS                       R11 R11 K9 ["ASSET_THUMBNAIL_REQUESTED_IMAGE_SIZE"]
       37 CALL                             R8 3 1
       38 GETTABLEKS                       R9 R2 K2 ["versions"]
       40 GETUPVAL                         R10 2
       41 GETTABLEKS                       R10 R10 K10 ["createElement"]
       43 LOADK                            R11 K11 ["Frame"]
       44 DUPTABLE                         R12 K18 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
       45 GETTABLEKS                       R13 R1 K12 ["Size"]
       47 SETTABLEKS                       R13 R12 K12 ["Size"]
       49 GETTABLEKS                       R13 R1 K17 ["LayoutOrder"]
       51 SETTABLEKS                       R13 R12 K17 ["LayoutOrder"]
       53 DUPTABLE                         R13 K23 [{"Version", "LastChange", "SelectButton", "Divider"}]
       54 GETUPVAL                         R14 2
       55 GETTABLEKS                       R14 R14 K10 ["createElement"]
       57 LOADK                            R15 K24 ["TextLabel"]
       58 DUPTABLE                         R16 K33 [{["AnchorPoint"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       59 GETIMPORT                        R17 K36 [Vector2.new]
       61 LOADN                            R18 0
       62 LOADK                            R19 K37 [0.5]
       63 CALL                             R17 2 1
       64 SETTABLEKS                       R17 R16 K25 ["AnchorPoint"]
       66 GETIMPORT                        R17 K40 [UDim2.fromOffset]
       68 LOADN                            R18 120
       69 LOADN                            R19 25
       70 CALL                             R17 2 1
       71 SETTABLEKS                       R17 R16 K26 ["Position"]
       73 GETIMPORT                        R17 K41 [UDim2.new]
       75 LOADN                            R18 1
       76 LOADN                            R19 -67
       77 LOADN                            R20 0
       78 LOADN                            R21 20
       79 CALL                             R17 4 1
       80 SETTABLEKS                       R17 R16 K12 ["Size"]
       82 LOADK                            R18 K42 ["V"]
       83 GETTABLEKS                       R20 R4 K6 ["assetVersionNumber"]
       85 FASTCALL1                        TOSTRING R20 ; [+2]
       86 GETIMPORT                        R19 K44 [tostring]
       88 CALL                             R19 1 1
       89 CONCAT                           R17 R18 R19
       90 SETTABLEKS                       R17 R16 K27 ["Text"]
       92 GETTABLEKS                       R17 R9 K45 ["textColor"]
       94 SETTABLEKS                       R17 R16 K28 ["TextColor3"]
       96 GETUPVAL                         R17 1
       97 GETTABLEKS                       R17 R17 K46 ["FONT_BOLD"]
       99 SETTABLEKS                       R17 R16 K29 ["Font"]
      101 GETUPVAL                         R17 1
      102 GETTABLEKS                       R17 R17 K47 ["FONT_SIZE_MEDIUM"]
      104 SETTABLEKS                       R17 R16 K30 ["TextSize"]
      106 GETIMPORT                        R17 K50 [Enum.TextXAlignment.Left]
      108 SETTABLEKS                       R17 R16 K31 ["TextXAlignment"]
      110 GETIMPORT                        R17 K52 [Enum.TextYAlignment.Center]
      112 SETTABLEKS                       R17 R16 K32 ["TextYAlignment"]
      114 CALL                             R14 2 1
      115 SETTABLEKS                       R14 R13 K19 ["Version"]
      117 GETUPVAL                         R14 2
      118 GETTABLEKS                       R14 R14 K10 ["createElement"]
      120 LOADK                            R15 K24 ["TextLabel"]
      121 DUPTABLE                         R16 K33 [{["AnchorPoint"], ["Position"], ["Size"], ["Text"], ["TextColor3"], ["Font"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      122 GETIMPORT                        R17 K36 [Vector2.new]
      124 LOADN                            R18 0
      125 LOADN                            R19 0
      126 CALL                             R17 2 1
      127 SETTABLEKS                       R17 R16 K25 ["AnchorPoint"]
      129 GETIMPORT                        R17 K40 [UDim2.fromOffset]
      131 LOADN                            R18 120
      132 LOADN                            R19 35
      133 CALL                             R17 2 1
      134 SETTABLEKS                       R17 R16 K26 ["Position"]
      136 GETIMPORT                        R17 K41 [UDim2.new]
      138 LOADN                            R18 1
      139 LOADN                            R19 -67
      140 LOADN                            R20 0
      141 LOADN                            R21 20
      142 CALL                             R17 4 1
      143 SETTABLEKS                       R17 R16 K12 ["Size"]
      145 GETUPVAL                         R17 3
      146 GETTABLEKS                       R18 R4 K53 ["created"]
      148 LOADK                            R19 K54 ["L LTS"]
      149 GETTABLEKS                       R20 R0 K0 ["props"]
      151 GETTABLEKS                       R20 R20 K55 ["Localization"]
      153 NAMECALL                         R20 R20 K56 ["getLocale"]
      155 CALL                             R20 1 -1
      156 CALL                             R17 -1 1
      157 SETTABLEKS                       R17 R16 K27 ["Text"]
      159 GETTABLEKS                       R17 R9 K45 ["textColor"]
      161 SETTABLEKS                       R17 R16 K28 ["TextColor3"]
      163 GETUPVAL                         R17 1
      164 GETTABLEKS                       R17 R17 K57 ["FONT"]
      166 SETTABLEKS                       R17 R16 K29 ["Font"]
      168 GETUPVAL                         R17 1
      169 GETTABLEKS                       R17 R17 K47 ["FONT_SIZE_MEDIUM"]
      171 SETTABLEKS                       R17 R16 K30 ["TextSize"]
      173 GETIMPORT                        R17 K50 [Enum.TextXAlignment.Left]
      175 SETTABLEKS                       R17 R16 K31 ["TextXAlignment"]
      177 GETIMPORT                        R17 K52 [Enum.TextYAlignment.Center]
      179 SETTABLEKS                       R17 R16 K32 ["TextYAlignment"]
      181 CALL                             R14 2 1
      182 SETTABLEKS                       R14 R13 K20 ["LastChange"]
      184 LOADB                            R14 0
      185 JUMPIFEQKN                       R7 K14 [1] ; [+60]
      187 GETUPVAL                         R14 2
      188 GETTABLEKS                       R14 R14 K10 ["createElement"]
      190 LOADK                            R15 K58 ["ImageButton"]
      191 NEWTABLE                         R16 8 0
      193 GETIMPORT                        R17 K36 [Vector2.new]
      195 LOADN                            R18 1
      196 LOADK                            R19 K37 [0.5]
      197 CALL                             R17 2 1
      198 SETTABLEKS                       R17 R16 K25 ["AnchorPoint"]
      200 GETIMPORT                        R17 K41 [UDim2.new]
      202 LOADN                            R18 1
      203 LOADN                            R19 -160
      204 LOADK                            R20 K37 [0.5]
      205 LOADN                            R21 0
      206 CALL                             R17 4 1
      207 SETTABLEKS                       R17 R16 K26 ["Position"]
      209 GETIMPORT                        R17 K40 [UDim2.fromOffset]
      211 LOADN                            R18 28
      212 LOADN                            R19 28
      213 CALL                             R17 2 1
      214 SETTABLEKS                       R17 R16 K12 ["Size"]
      216 GETUPVAL                         R17 4
      217 GETTABLEKS                       R17 R17 K59 ["MAKE_CURRENT_VERSION"]
      219 SETTABLEKS                       R17 R16 K60 ["Image"]
      221 LOADN                            R17 1
      222 SETTABLEKS                       R17 R16 K13 ["BackgroundTransparency"]
      224 JUMPIFNOTEQKN                    R7 K61 [3] ; [+4]
      226 GETTABLEKS                       R17 R9 K62 ["buttonDefaultColor"]
      228 JUMPIF                           R17 ; [+2]
      229 GETTABLEKS                       R17 R9 K63 ["buttonSelectedColor"]
      231 SETTABLEKS                       R17 R16 K64 ["ImageColor3"]
      233 GETUPVAL                         R17 2
      234 GETTABLEKS                       R17 R17 K65 ["Event"]
      236 GETTABLEKS                       R17 R17 K66 ["Activated"]
      238 NEWCLOSURE                       R18 P0
      239 CAPTURE                          VAL R1
      240 CAPTURE                          VAL R4
      241 SETTABLE                         R18 R16 R17
      242 LOADN                            R17 0
      243 SETTABLEKS                       R17 R16 K15 ["BorderSizePixel"]
      245 CALL                             R14 2 1
      246 SETTABLEKS                       R14 R13 K21 ["SelectButton"]
      248 GETUPVAL                         R14 2
      249 GETTABLEKS                       R14 R14 K10 ["createElement"]
      251 GETUPVAL                         R15 5
      252 DUPTABLE                         R16 K67 [{["AnchorPoint"], ["Position"], ["Size"], ["BorderSizePixel"] = 0}]
      253 GETTABLEKS                       R17 R1 K68 ["DividerAnchorPoint"]
      255 SETTABLEKS                       R17 R16 K25 ["AnchorPoint"]
      257 GETTABLEKS                       R17 R1 K69 ["DividerPosition"]
      259 SETTABLEKS                       R17 R16 K26 ["Position"]
      261 GETTABLEKS                       R17 R1 K70 ["DividerSize"]
      263 SETTABLEKS                       R17 R16 K12 ["Size"]
      265 CALL                             R14 2 1
      266 SETTABLEKS                       R14 R13 K22 ["Divider"]
      268 CALL                             R10 3 -1
      269 RETURN                           R10 -1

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
       27 GETTABLEKS                       R6 R3 K10 ["Util"]
       29 GETTABLEKS                       R6 R6 K11 ["formatLocalDateTime"]
       31 GETTABLEKS                       R7 R0 K12 ["Src"]
       33 GETTABLEKS                       R7 R7 K13 ["Components"]
       35 GETTABLEKS                       R7 R7 K14 ["AssetConfiguration"]
       37 GETIMPORT                        R8 K5 [require]
       39 GETTABLEKS                       R9 R7 K15 ["VersionDivider"]
       41 CALL                             R8 1 1
       42 GETTABLEKS                       R9 R0 K12 ["Src"]
       44 GETTABLEKS                       R9 R9 K10 ["Util"]
       46 GETIMPORT                        R10 K5 [require]
       48 GETTABLEKS                       R11 R9 K16 ["Constants"]
       50 CALL                             R10 1 1
       51 GETIMPORT                        R11 K5 [require]
       53 GETTABLEKS                       R12 R9 K17 ["Urls"]
       55 CALL                             R11 1 1
       56 GETIMPORT                        R12 K5 [require]
       58 GETTABLEKS                       R13 R9 K18 ["Images"]
       60 CALL                             R12 1 1
       61 GETTABLEKS                       R13 R2 K19 ["PureComponent"]
       63 LOADK                            R15 K20 ["VersionItem"]
       64 NAMECALL                         R13 R13 K21 ["extend"]
       66 CALL                             R13 2 1
       67 DUPTABLE                         R14 K28 [{["CURRENT"] = 1, ["SELECTED"] = 2, ["DEFAULT"] = 3}]
       68 DUPCLOSURE                       R15 K29 [PROTO_0]
       69 SETTABLEKS                       R15 R13 K30 ["init"]
       71 DUPCLOSURE                       R15 K31 [PROTO_2]
       72 CAPTURE                          VAL R11
       73 CAPTURE                          VAL R10
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R6
       76 CAPTURE                          VAL R12
       77 CAPTURE                          VAL R8
       78 SETTABLEKS                       R15 R13 K32 ["render"]
       80 MOVE                             R15 R5
       81 DUPTABLE                         R16 K35 [{"Localization", "Stylizer"}]
       82 GETTABLEKS                       R17 R4 K33 ["Localization"]
       84 SETTABLEKS                       R17 R16 K33 ["Localization"]
       86 GETTABLEKS                       R17 R4 K34 ["Stylizer"]
       88 SETTABLEKS                       R17 R16 K34 ["Stylizer"]
       90 CALL                             R15 1 1
       91 MOVE                             R16 R13
       92 CALL                             R15 1 1
       93 MOVE                             R13 R15
       94 RETURN                           R13 1
