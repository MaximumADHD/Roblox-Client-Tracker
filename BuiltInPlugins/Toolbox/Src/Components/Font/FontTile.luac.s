PROTO_0:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_0]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R0 K2 [{[1] = False}]
        1 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_2]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["AssetInfo"]
        5 GETTABLEKS                       R2 R0 K2 ["LogImpression"]
        7 JUMPIFNOT                        R2 ; [+14]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R3 R0 K2 ["LogImpression"]
       11 MOVE                             R4 R1
       12 GETTABLEKS                       R5 R0 K3 ["AbsoluteSize"]
       14 GETTABLEKS                       R6 R0 K4 ["AbsolutePosition"]
       16 GETUPVAL                         R7 0
       17 GETTABLEKS                       R7 R7 K5 ["wasAssetBoundsWithinScrollingBounds"]
       19 CALL                             R3 4 1
       20 SETTABLEKS                       R3 R2 K5 ["wasAssetBoundsWithinScrollingBounds"]
       22 RETURN                           R0 0

PROTO_5:
        0 LOADB                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["wasAssetBoundsWithinScrollingBounds"]
        3 DUPTABLE                         R2 K3 [{["isHovered"] = False}]
        4 SETTABLEKS                       R2 R0 K4 ["state"]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R2 R0 K5 ["onMouseEnter"]
       10 NEWCLOSURE                       R2 P1
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R2 R0 K6 ["onMouseLeave"]
       14 NEWCLOSURE                       R2 P2
       15 CAPTURE                          VAL R0
       16 SETTABLEKS                       R2 R0 K7 ["logImpression"]
       18 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["AssetInfo"]
        4 GETTABLEKS                       R3 R1 K2 ["LogImpression"]
        6 JUMPIFNOT                        R2 ; [+4]
        7 JUMPIFNOT                        R3 ; [+3]
        8 GETTABLEKS                       R4 R0 K3 ["logImpression"]
       10 CALL                             R4 0 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R3 R0 K0 ["props"]
        2 GETTABLEKS                       R4 R1 K1 ["AbsolutePosition"]
        4 GETTABLEKS                       R5 R3 K1 ["AbsolutePosition"]
        6 JUMPIFNOTEQ                      R4 R5 ; [+13]
        8 GETTABLEKS                       R4 R1 K2 ["ParentAbsoluteSize"]
       10 GETTABLEKS                       R5 R3 K2 ["ParentAbsoluteSize"]
       12 JUMPIFNOTEQ                      R4 R5 ; [+7]
       14 GETTABLEKS                       R4 R1 K3 ["AbsoluteSize"]
       16 GETTABLEKS                       R5 R3 K3 ["AbsoluteSize"]
       18 JUMPIFEQ                         R4 R5 ; [+4]
       20 GETTABLEKS                       R4 R0 K4 ["logImpression"]
       22 CALL                             R4 0 0
       23 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["AssetInfo"]
        6 GETTABLEKS                       R3 R3 K3 ["Asset"]
        8 JUMPIFNOT                        R3 ; [+7]
        9 GETTABLEKS                       R5 R3 K4 ["Id"]
       11 FASTCALL1                        TOSTRING R5 ; [+2]
       12 GETIMPORT                        R4 K6 [tostring]
       14 CALL                             R4 1 1
       15 JUMP                             ; [+1]
       16 LOADK                            R4 K7 [""]
       17 JUMPIFNOT                        R3 ; [+7]
       18 GETTABLEKS                       R6 R3 K8 ["Name"]
       20 FASTCALL1                        TOSTRING R6 ; [+2]
       21 GETIMPORT                        R5 K6 [tostring]
       23 CALL                             R5 1 1
       24 JUMP                             ; [+1]
       25 LOADK                            R5 K7 [""]
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K9 ["constructAssetThumbnailUrl"]
       29 MOVE                             R7 R4
       30 LOADN                            R8 1200
       31 LOADN                            R9 80
       32 LOADK                            R10 K10 ["FontFamily"]
       33 CALL                             R6 4 1
       34 GETTABLEKS                       R7 R2 K11 ["isHovered"]
       36 GETTABLEKS                       R8 R1 K12 ["Stylizer"]
       38 GETTABLEKS                       R9 R8 K13 ["fontTile"]
       40 GETTABLEKS                       R9 R9 K14 ["backgroundColor"]
       42 JUMPIFNOT                        R7 ; [+4]
       43 GETTABLEKS                       R10 R8 K13 ["fontTile"]
       45 GETTABLEKS                       R9 R10 K15 ["hoveredBackgroundColor"]
       47 GETTABLEKS                       R10 R8 K13 ["fontTile"]
       49 GETTABLEKS                       R10 R10 K16 ["textFillColor"]
       51 GETUPVAL                         R11 1
       52 GETTABLEKS                       R11 R11 K17 ["new"]
       54 CALL                             R11 0 1
       55 GETUPVAL                         R12 2
       56 GETTABLEKS                       R12 R12 K18 ["join"]
       58 NEWTABLE                         R13 16 0
       60 SETTABLEKS                       R9 R13 K19 ["BackgroundColor"]
       62 LOADN                            R14 1
       63 SETTABLEKS                       R14 R13 K20 ["BorderSizePixel"]
       65 GETTABLEKS                       R14 R1 K21 ["LayoutOrder"]
       67 SETTABLEKS                       R14 R13 K21 ["LayoutOrder"]
       69 GETTABLEKS                       R14 R1 K22 ["OnAssetPreviewButtonClicked"]
       71 SETTABLEKS                       R14 R13 K23 ["OnClick"]
       73 DUPTABLE                         R14 K26 [{["Right"] = 1}]
       74 SETTABLEKS                       R14 R13 K27 ["Padding"]
       76 GETTABLEKS                       R14 R1 K28 ["Size"]
       78 SETTABLEKS                       R14 R13 K28 ["Size"]
       80 LOADK                            R14 K29 ["BorderBox"]
       81 SETTABLEKS                       R14 R13 K30 ["Style"]
       83 GETUPVAL                         R14 3
       84 GETTABLEKS                       R14 R14 K31 ["Event"]
       86 GETTABLEKS                       R14 R14 K32 ["MouseEnter"]
       88 GETTABLEKS                       R15 R0 K33 ["onMouseEnter"]
       90 SETTABLE                         R15 R13 R14
       91 GETUPVAL                         R14 3
       92 GETTABLEKS                       R14 R14 K31 ["Event"]
       94 GETTABLEKS                       R14 R14 K34 ["MouseLeave"]
       96 GETTABLEKS                       R15 R0 K35 ["onMouseLeave"]
       98 SETTABLE                         R15 R13 R14
       99 GETTABLEKS                       R14 R1 K36 ["WrapperProps"]
      101 CALL                             R12 2 1
      102 GETUPVAL                         R13 3
      103 GETTABLEKS                       R13 R13 K37 ["createElement"]
      105 GETUPVAL                         R14 4
      106 MOVE                             R15 R12
      107 DUPTABLE                         R16 K41 [{"AssetPreviewTriggerButtonFrame", "UIGradientFrame", "TileComponent"}]
      108 GETUPVAL                         R17 3
      109 GETTABLEKS                       R17 R17 K37 ["createElement"]
      111 LOADK                            R18 K42 ["Frame"]
      112 DUPTABLE                         R19 K49 [{["AnchorPoint"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Position"], ["ZIndex"] = 200}]
      113 GETIMPORT                        R20 K51 [Vector2.new]
      115 LOADN                            R21 1
      116 LOADN                            R22 0
      117 CALL                             R20 2 1
      118 SETTABLEKS                       R20 R19 K43 ["AnchorPoint"]
      120 GETIMPORT                        R20 K54 [Enum.AutomaticSize.XY]
      122 SETTABLEKS                       R20 R19 K44 ["AutomaticSize"]
      124 GETIMPORT                        R20 K57 [UDim2.fromScale]
      126 LOADN                            R21 1
      127 LOADN                            R22 0
      128 CALL                             R20 2 1
      129 SETTABLEKS                       R20 R19 K46 ["Position"]
      131 DUPTABLE                         R20 K59 [{"AssetPreviewTriggerButton"}]
      132 GETUPVAL                         R21 3
      133 GETTABLEKS                       R21 R21 K37 ["createElement"]
      135 GETUPVAL                         R22 5
      136 DUPTABLE                         R23 K63 [{"onClick", "position", "ShowIcon"}]
      137 GETTABLEKS                       R24 R1 K22 ["OnAssetPreviewButtonClicked"]
      139 SETTABLEKS                       R24 R23 K60 ["onClick"]
      141 GETUPVAL                         R24 6
      142 SETTABLEKS                       R24 R23 K61 ["position"]
      144 SETTABLEKS                       R7 R23 K62 ["ShowIcon"]
      146 CALL                             R21 2 1
      147 SETTABLEKS                       R21 R20 K58 ["AssetPreviewTriggerButton"]
      149 CALL                             R17 3 1
      150 SETTABLEKS                       R17 R16 K38 ["AssetPreviewTriggerButtonFrame"]
      152 GETUPVAL                         R17 3
      153 GETTABLEKS                       R17 R17 K37 ["createElement"]
      155 LOADK                            R18 K42 ["Frame"]
      156 DUPTABLE                         R19 K67 [{["AnchorPoint"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["Position"], ["Size"], ["ZIndex"] = 100}]
      157 GETIMPORT                        R20 K51 [Vector2.new]
      159 LOADN                            R21 1
      160 LOADK                            R22 K68 [0.5]
      161 CALL                             R20 2 1
      162 SETTABLEKS                       R20 R19 K43 ["AnchorPoint"]
      164 SETTABLEKS                       R9 R19 K64 ["BackgroundColor3"]
      166 GETIMPORT                        R20 K57 [UDim2.fromScale]
      168 LOADN                            R21 1
      169 LOADK                            R22 K68 [0.5]
      170 CALL                             R20 2 1
      171 SETTABLEKS                       R20 R19 K46 ["Position"]
      173 GETIMPORT                        R20 K69 [UDim2.new]
      175 LOADN                            R21 0
      176 LOADN                            R22 60
      177 LOADN                            R23 1
      178 LOADN                            R24 -2
      179 CALL                             R20 4 1
      180 SETTABLEKS                       R20 R19 K28 ["Size"]
      182 DUPTABLE                         R20 K71 [{"UIGradient"}]
      183 GETUPVAL                         R21 3
      184 GETTABLEKS                       R21 R21 K37 ["createElement"]
      186 LOADK                            R22 K70 ["UIGradient"]
      187 DUPTABLE                         R23 K73 [{"Transparency"}]
      188 GETIMPORT                        R24 K75 [NumberSequence.new]
      190 NEWTABLE                         R25 0 2
      192 GETIMPORT                        R26 K77 [NumberSequenceKeypoint.new]
      194 LOADN                            R27 0
      195 LOADN                            R28 1
      196 CALL                             R26 2 1
      197 GETIMPORT                        R27 K77 [NumberSequenceKeypoint.new]
      199 LOADN                            R28 1
      200 LOADN                            R29 0
      201 CALL                             R27 2 -1
      202 SETLIST                          R25 R26 -1 [1]
      204 CALL                             R24 1 1
      205 SETTABLEKS                       R24 R23 K72 ["Transparency"]
      207 CALL                             R21 2 1
      208 SETTABLEKS                       R21 R20 K70 ["UIGradient"]
      210 CALL                             R17 3 1
      211 SETTABLEKS                       R17 R16 K39 ["UIGradientFrame"]
      213 GETUPVAL                         R17 3
      214 GETTABLEKS                       R17 R17 K37 ["createElement"]
      216 GETUPVAL                         R18 4
      217 DUPTABLE                         R19 K82 [{["AutomaticSize"], ["BackgroundTransparency"] = 1, ["HorizontalAlignment"], ["Layout"], ["Padding"], ["Size"], ["Spacing"] = 8}]
      218 GETIMPORT                        R20 K84 [Enum.AutomaticSize.Y]
      220 SETTABLEKS                       R20 R19 K44 ["AutomaticSize"]
      222 GETIMPORT                        R20 K86 [Enum.HorizontalAlignment.Left]
      224 SETTABLEKS                       R20 R19 K78 ["HorizontalAlignment"]
      226 GETIMPORT                        R20 K89 [Enum.FillDirection.Vertical]
      228 SETTABLEKS                       R20 R19 K79 ["Layout"]
      230 DUPTABLE                         R20 K94 [{["Bottom"] = 12, ["Left"] = 10, ["Right"] = 0, ["Top"] = 12}]
      231 SETTABLEKS                       R20 R19 K27 ["Padding"]
      233 GETIMPORT                        R20 K57 [UDim2.fromScale]
      235 LOADN                            R21 1
      236 LOADN                            R22 0
      237 CALL                             R20 2 1
      238 SETTABLEKS                       R20 R19 K28 ["Size"]
      240 DUPTABLE                         R20 K97 [{"FontTitle", "FontThumbnailPane"}]
      241 GETUPVAL                         R21 3
      242 GETTABLEKS                       R21 R21 K37 ["createElement"]
      244 GETUPVAL                         R22 7
      245 DUPTABLE                         R23 K102 [{["AutomaticSize"], ["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"], ["Text"], ["TextSize"], ["TextXAlignment"]}]
      246 GETIMPORT                        R24 K54 [Enum.AutomaticSize.XY]
      248 SETTABLEKS                       R24 R23 K44 ["AutomaticSize"]
      250 GETUPVAL                         R24 8
      251 GETTABLEKS                       R24 R24 K103 ["FONT"]
      253 SETTABLEKS                       R24 R23 K98 ["Font"]
      255 NAMECALL                         R24 R11 K104 ["getNextOrder"]
      257 CALL                             R24 1 1
      258 SETTABLEKS                       R24 R23 K21 ["LayoutOrder"]
      260 SETTABLEKS                       R5 R23 K99 ["Text"]
      262 GETUPVAL                         R24 8
      263 GETTABLEKS                       R24 R24 K105 ["FONT_SIZE_MEDIUM"]
      265 SETTABLEKS                       R24 R23 K100 ["TextSize"]
      267 GETIMPORT                        R24 K106 [Enum.TextXAlignment.Left]
      269 SETTABLEKS                       R24 R23 K101 ["TextXAlignment"]
      271 CALL                             R21 2 1
      272 SETTABLEKS                       R21 R20 K95 ["FontTitle"]
      274 GETUPVAL                         R21 3
      275 GETTABLEKS                       R21 R21 K37 ["createElement"]
      277 GETUPVAL                         R22 4
      278 DUPTABLE                         R23 K109 [{["AutomaticSize"], ["BackgroundColor"], ["BorderSizePixel"] = 0, ["ClipsDescendants"] = True, ["LayoutOrder"], ["Size"]}]
      279 GETIMPORT                        R24 K84 [Enum.AutomaticSize.Y]
      281 SETTABLEKS                       R24 R23 K44 ["AutomaticSize"]
      283 SETTABLEKS                       R9 R23 K19 ["BackgroundColor"]
      285 NAMECALL                         R24 R11 K104 ["getNextOrder"]
      287 CALL                             R24 1 1
      288 SETTABLEKS                       R24 R23 K21 ["LayoutOrder"]
      290 GETIMPORT                        R24 K57 [UDim2.fromScale]
      292 LOADN                            R25 1
      293 LOADN                            R26 0
      294 CALL                             R24 2 1
      295 SETTABLEKS                       R24 R23 K28 ["Size"]
      297 DUPTABLE                         R24 K111 [{"FontThumbnail"}]
      298 GETUPVAL                         R25 3
      299 GETTABLEKS                       R25 R25 K37 ["createElement"]
      301 LOADK                            R26 K112 ["ImageLabel"]
      302 DUPTABLE                         R27 K115 [{["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Size"]}]
      303 SETTABLEKS                       R6 R27 K113 ["Image"]
      305 SETTABLEKS                       R10 R27 K114 ["ImageColor3"]
      307 GETIMPORT                        R28 K117 [UDim2.fromOffset]
      309 LOADN                            R29 600
      310 LOADN                            R30 40
      311 CALL                             R28 2 1
      312 SETTABLEKS                       R28 R27 K28 ["Size"]
      314 CALL                             R25 2 1
      315 SETTABLEKS                       R25 R24 K110 ["FontThumbnail"]
      317 CALL                             R21 3 1
      318 SETTABLEKS                       R21 R20 K96 ["FontThumbnailPane"]
      320 CALL                             R17 3 1
      321 SETTABLEKS                       R17 R16 K40 ["TileComponent"]
      323 CALL                             R13 3 -1
      324 RETURN                           R13 -1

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
       29 GETTABLEKS                       R7 R1 K10 ["Dash"]
       31 CALL                             R6 1 1
       32 GETTABLEKS                       R7 R3 K11 ["Wrappers"]
       34 GETTABLEKS                       R7 R7 K12 ["withAbsoluteSizeAndPosition"]
       36 GETTABLEKS                       R8 R3 K13 ["Util"]
       38 GETTABLEKS                       R8 R8 K14 ["LayoutOrderIterator"]
       40 GETTABLEKS                       R9 R3 K15 ["UI"]
       42 GETTABLEKS                       R9 R9 K16 ["Pane"]
       44 GETTABLEKS                       R10 R3 K15 ["UI"]
       46 GETTABLEKS                       R10 R10 K17 ["TextLabel"]
       48 GETIMPORT                        R11 K5 [require]
       50 GETTABLEKS                       R12 R0 K18 ["Src"]
       52 GETTABLEKS                       R12 R12 K19 ["Models"]
       54 GETTABLEKS                       R12 R12 K20 ["AssetInfo"]
       56 CALL                             R11 1 1
       57 GETIMPORT                        R12 K5 [require]
       59 GETTABLEKS                       R13 R0 K18 ["Src"]
       61 GETTABLEKS                       R13 R13 K21 ["Components"]
       63 GETTABLEKS                       R13 R13 K22 ["AssetLogicWrapper"]
       65 CALL                             R12 1 1
       66 GETIMPORT                        R13 K5 [require]
       68 GETTABLEKS                       R14 R0 K18 ["Src"]
       70 GETTABLEKS                       R14 R14 K13 ["Util"]
       72 GETTABLEKS                       R14 R14 K23 ["Constants"]
       74 CALL                             R13 1 1
       75 GETIMPORT                        R14 K5 [require]
       77 GETTABLEKS                       R15 R0 K18 ["Src"]
       79 GETTABLEKS                       R15 R15 K21 ["Components"]
       81 GETTABLEKS                       R15 R15 K24 ["Asset"]
       83 GETTABLEKS                       R15 R15 K25 ["Preview"]
       85 GETTABLEKS                       R15 R15 K26 ["PopUpWrapperButton"]
       87 CALL                             R14 1 1
       88 GETIMPORT                        R15 K5 [require]
       90 GETTABLEKS                       R16 R0 K18 ["Src"]
       92 GETTABLEKS                       R16 R16 K13 ["Util"]
       94 GETTABLEKS                       R16 R16 K27 ["Urls"]
       96 CALL                             R15 1 1
       97 GETIMPORT                        R16 K30 [UDim2.fromOffset]
       99 LOADN                            R17 -14
      100 LOADN                            R18 14
      101 CALL                             R16 2 1
      102 GETTABLEKS                       R17 R13 K31 ["FONT_TILE_HEIGHT"]
      104 GETTABLEKS                       R18 R2 K32 ["PureComponent"]
      106 LOADK                            R20 K33 ["FontTile"]
      107 NAMECALL                         R18 R18 K34 ["extend"]
      109 CALL                             R18 2 1
      110 DUPTABLE                         R19 K36 [{"Size"}]
      111 GETIMPORT                        R20 K38 [UDim2.new]
      113 LOADN                            R21 1
      114 LOADN                            R22 0
      115 LOADN                            R23 0
      116 MOVE                             R24 R17
      117 CALL                             R20 4 1
      118 SETTABLEKS                       R20 R19 K35 ["Size"]
      120 SETTABLEKS                       R19 R18 K39 ["defaultProps"]
      122 DUPCLOSURE                       R19 K40 [PROTO_5]
      123 SETTABLEKS                       R19 R18 K41 ["init"]
      125 DUPCLOSURE                       R19 K42 [PROTO_6]
      126 SETTABLEKS                       R19 R18 K43 ["didMount"]
      128 DUPCLOSURE                       R19 K44 [PROTO_7]
      129 SETTABLEKS                       R19 R18 K45 ["didUpdate"]
      131 DUPCLOSURE                       R19 K46 [PROTO_8]
      132 CAPTURE                          VAL R15
      133 CAPTURE                          VAL R8
      134 CAPTURE                          VAL R6
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R9
      137 CAPTURE                          VAL R14
      138 CAPTURE                          VAL R16
      139 CAPTURE                          VAL R10
      140 CAPTURE                          VAL R13
      141 SETTABLEKS                       R19 R18 K47 ["render"]
      143 MOVE                             R19 R5
      144 DUPTABLE                         R20 K49 [{"Stylizer"}]
      145 GETTABLEKS                       R21 R4 K48 ["Stylizer"]
      147 SETTABLEKS                       R21 R20 K48 ["Stylizer"]
      149 CALL                             R19 1 1
      150 MOVE                             R20 R18
      151 CALL                             R19 1 1
      152 MOVE                             R18 R19
      153 MOVE                             R19 R7
      154 MOVE                             R20 R18
      155 CALL                             R19 1 -1
      156 RETURN                           R19 -1
