PROTO_0:
        0 DUPTABLE                         R1 K2 [{[1] = 0}]
        1 SETTABLEKS                       R1 R0 K3 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K4 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K5 ["footerRef"]
        9 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["footerRef"]
        2 NAMECALL                         R1 R1 K1 ["getValue"]
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+13]
        6 GETUPVAL                         R2 0
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+10]
        9 DUPTABLE                         R4 K3 [{"footerWidth"}]
       10 GETTABLEKS                       R5 R1 K4 ["AbsoluteSize"]
       12 GETTABLEKS                       R5 R5 K5 ["X"]
       14 SETTABLEKS                       R5 R4 K2 ["footerWidth"]
       16 NAMECALL                         R2 R0 K6 ["setState"]
       18 CALL                             R2 2 0
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"footerWidth"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["X"]
        6 SETTABLEKS                       R4 R3 K0 ["footerWidth"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["OnActivated"]
        4 CALL                             R1 0 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["reportSaveCancel"]
        9 GETUPVAL                         R2 2
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 3
       12 NAMECALL                         R1 R1 K2 ["SaveOrPublishPlaceToRobloxIsCanceled"]
       14 CALL                             R1 1 0
       15 GETUPVAL                         R1 4
       16 CALL                             R1 0 0
       17 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETTABLEKS                       R4 R1 K3 ["OnClose"]
        8 GETTABLEKS                       R5 R1 K4 ["MainButton"]
       10 GETTABLEKS                       R6 R1 K5 ["NextScreen"]
       12 GETTABLEKS                       R7 R1 K6 ["NextScreenText"]
       14 GETTABLEKS                       R8 R1 K7 ["OpenNextScreen"]
       16 GETTABLEKS                       R9 R1 K8 ["IsPublish"]
       18 GETUPVAL                         R11 0
       19 GETTABLEKS                       R11 R11 K9 ["Children"]
       21 GETTABLE                         R10 R1 R11
       22 GETUPVAL                         R11 1
       23 CALL                             R11 0 1
       24 GETUPVAL                         R12 0
       25 GETTABLEKS                       R12 R12 K10 ["createElement"]
       27 LOADK                            R13 K11 ["Frame"]
       28 NEWTABLE                         R14 16 0
       30 SETTABLEKS                       R11 R14 K12 ["Active"]
       32 GETTABLEKS                       R15 R2 K13 ["backgroundColor"]
       34 SETTABLEKS                       R15 R14 K14 ["BackgroundColor3"]
       36 LOADN                            R15 0
       37 SETTABLEKS                       R15 R14 K15 ["BorderSizePixel"]
       39 GETIMPORT                        R15 K18 [UDim2.new]
       41 LOADN                            R16 1
       42 LOADN                            R17 0
       43 LOADN                            R18 0
       44 GETTABLEKS                       R19 R2 K19 ["FOOTER_HEIGHT"]
       46 CALL                             R15 4 1
       47 SETTABLEKS                       R15 R14 K20 ["Size"]
       49 GETIMPORT                        R15 K22 [Vector2.new]
       51 LOADN                            R16 0
       52 LOADN                            R17 1
       53 CALL                             R15 2 1
       54 SETTABLEKS                       R15 R14 K23 ["AnchorPoint"]
       56 GETIMPORT                        R15 K25 [UDim2.fromScale]
       58 LOADN                            R16 0
       59 LOADN                            R17 1
       60 CALL                             R15 2 1
       61 SETTABLEKS                       R15 R14 K26 ["Position"]
       63 LOADN                            R15 2
       64 SETTABLEKS                       R15 R14 K27 ["ZIndex"]
       66 GETUPVAL                         R15 0
       67 GETTABLEKS                       R15 R15 K28 ["Ref"]
       69 GETTABLEKS                       R16 R0 K29 ["footerRef"]
       71 SETTABLE                         R16 R14 R15
       72 GETUPVAL                         R15 0
       73 GETTABLEKS                       R15 R15 K30 ["Change"]
       75 GETTABLEKS                       R15 R15 K31 ["AbsoluteSize"]
       77 JUMPIFNOT                        R11 ; [+3]
       78 NEWCLOSURE                       R16 P0
       79 CAPTURE                          VAL R0
       80 JUMP                             ; [+1]
       81 LOADNIL                          R16
       82 SETTABLE                         R16 R14 R15
       83 DUPTABLE                         R15 K35 [{"Gradient", "SaveSettings", "GotoNextScreen"}]
       84 GETUPVAL                         R16 0
       85 GETTABLEKS                       R16 R16 K10 ["createElement"]
       87 LOADK                            R17 K36 ["ImageLabel"]
       88 DUPTABLE                         R18 K46 [{["Size"], ["AnchorPoint"], ["Image"] = "rbxasset://textures/gradient.png", ["ImageRectSize"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["ImageColor3"], ["ImageTransparency"] = 0.9, ["ZIndex"] = 1}]
       89 GETIMPORT                        R19 K18 [UDim2.new]
       91 LOADN                            R20 1
       92 LOADN                            R21 0
       93 LOADN                            R22 0
       94 LOADN                            R23 3
       95 CALL                             R19 4 1
       96 SETTABLEKS                       R19 R18 K20 ["Size"]
       98 GETIMPORT                        R19 K22 [Vector2.new]
      100 LOADN                            R20 0
      101 LOADN                            R21 1
      102 CALL                             R19 2 1
      103 SETTABLEKS                       R19 R18 K23 ["AnchorPoint"]
      105 GETUPVAL                         R19 2
      106 SETTABLEKS                       R19 R18 K39 ["ImageRectSize"]
      108 GETTABLEKS                       R19 R2 K47 ["footer"]
      110 GETTABLEKS                       R19 R19 K48 ["gradient"]
      112 SETTABLEKS                       R19 R18 K43 ["ImageColor3"]
      114 CALL                             R16 2 1
      115 SETTABLEKS                       R16 R15 K32 ["Gradient"]
      117 GETUPVAL                         R16 0
      118 GETTABLEKS                       R16 R16 K10 ["createElement"]
      120 GETUPVAL                         R17 3
      121 DUPTABLE                         R18 K53 [{["ZIndex"] = 2, ["Buttons"], ["HorizontalAlignment"], ["buttonActivated"]}]
      122 NEWTABLE                         R19 0 2
      124 DUPTABLE                         R20 K59 [{["Name"] = "Cancel", ["Active"] = True, ["Value"] = False}]
      125 DUPTABLE                         R21 K61 [{["Name"], ["Default"] = True, ["Active"], ["Value"] = True}]
      126 GETTABLEKS                       R22 R5 K54 ["Name"]
      128 SETTABLEKS                       R22 R21 K54 ["Name"]
      130 GETTABLEKS                       R22 R5 K12 ["Active"]
      132 SETTABLEKS                       R22 R21 K12 ["Active"]
      134 SETLIST                          R19 R20 2 [1]
      136 SETTABLEKS                       R19 R18 K50 ["Buttons"]
      138 GETIMPORT                        R19 K64 [Enum.HorizontalAlignment.Right]
      140 SETTABLEKS                       R19 R18 K51 ["HorizontalAlignment"]
      142 NEWCLOSURE                       R19 P1
      143 CAPTURE                          VAL R5
      144 CAPTURE                          UPVAL U4
      145 CAPTURE                          VAL R9
      146 CAPTURE                          UPVAL U5
      147 CAPTURE                          VAL R4
      148 SETTABLEKS                       R19 R18 K52 ["buttonActivated"]
      150 MOVE                             R19 R10
      151 CALL                             R16 3 1
      152 SETTABLEKS                       R16 R15 K33 ["SaveSettings"]
      154 LOADB                            R16 0
      155 JUMPIFEQKNIL                     R6 ; [+155]
      157 GETUPVAL                         R16 0
      158 GETTABLEKS                       R16 R16 K10 ["createElement"]
      160 LOADK                            R17 K65 ["TextButton"]
      161 NEWTABLE                         R18 16 0
      163 JUMPIFNOT                        R11 ; [+2]
      164 LOADB                            R19 1
      165 JUMP                             ; [+1]
      166 LOADNIL                          R19
      167 SETTABLEKS                       R19 R18 K12 ["Active"]
      169 JUMPIFNOT                        R11 ; [+2]
      170 LOADN                            R19 3
      171 JUMP                             ; [+1]
      172 LOADNIL                          R19
      173 SETTABLEKS                       R19 R18 K27 ["ZIndex"]
      175 JUMPIFNOT                        R11 ; [+8]
      176 GETIMPORT                        R19 K18 [UDim2.new]
      178 LOADN                            R20 0
      179 LOADN                            R21 0
      180 LOADN                            R22 1
      181 LOADN                            R23 -16
      182 CALL                             R19 4 1
      183 JUMP                             ; [+5]
      184 GETIMPORT                        R19 K25 [UDim2.fromScale]
      186 LOADK                            R20 K66 [0.15]
      187 LOADK                            R21 K67 [0.5]
      188 CALL                             R19 2 1
      189 SETTABLEKS                       R19 R18 K20 ["Size"]
      191 JUMPIFNOT                        R11 ; [+3]
      192 GETIMPORT                        R19 K70 [Enum.AutomaticSize.X]
      194 JUMP                             ; [+1]
      195 LOADNIL                          R19
      196 SETTABLEKS                       R19 R18 K68 ["AutomaticSize"]
      198 JUMPIFNOT                        R11 ; [+8]
      199 GETIMPORT                        R19 K18 [UDim2.new]
      201 LOADN                            R20 0
      202 LOADN                            R21 30
      203 LOADK                            R22 K67 [0.5]
      204 LOADN                            R23 0
      205 CALL                             R19 4 1
      206 JUMP                             ; [+5]
      207 GETIMPORT                        R19 K25 [UDim2.fromScale]
      209 LOADK                            R20 K71 [0.13]
      210 LOADK                            R21 K67 [0.5]
      211 CALL                             R19 2 1
      212 SETTABLEKS                       R19 R18 K26 ["Position"]
      214 JUMPIFNOT                        R11 ; [+6]
      215 GETIMPORT                        R19 K22 [Vector2.new]
      217 LOADN                            R20 0
      218 LOADK                            R21 K67 [0.5]
      219 CALL                             R19 2 1
      220 JUMP                             ; [+5]
      221 GETIMPORT                        R19 K22 [Vector2.new]
      223 LOADK                            R20 K67 [0.5]
      224 LOADK                            R21 K67 [0.5]
      225 CALL                             R19 2 1
      226 SETTABLEKS                       R19 R18 K23 ["AnchorPoint"]
      228 SETTABLEKS                       R11 R18 K72 ["TextWrapped"]
      230 LOADN                            R19 3
      231 SETTABLEKS                       R19 R18 K15 ["BorderSizePixel"]
      233 GETTABLEKS                       R19 R2 K73 ["defaultButton"]
      235 GETTABLEKS                       R19 R19 K74 ["ButtonColor"]
      237 SETTABLEKS                       R19 R18 K75 ["TextColor3"]
      239 LOADN                            R19 1
      240 SETTABLEKS                       R19 R18 K41 ["BackgroundTransparency"]
      242 GETIMPORT                        R19 K78 [Enum.TextXAlignment.Left]
      244 SETTABLEKS                       R19 R18 K76 ["TextXAlignment"]
      246 LOADN                            R19 20
      247 SETTABLEKS                       R19 R18 K79 ["TextSize"]
      249 GETTABLEKS                       R19 R2 K47 ["footer"]
      251 GETTABLEKS                       R19 R19 K80 ["textbutton"]
      253 GETTABLEKS                       R19 R19 K81 ["font"]
      255 SETTABLEKS                       R19 R18 K82 ["Font"]
      257 LOADK                            R21 K83 ["FooterButton"]
      258 MOVE                             R22 R7
      259 NAMECALL                         R19 R3 K84 ["getText"]
      261 CALL                             R19 3 1
      262 SETTABLEKS                       R19 R18 K85 ["Text"]
      264 GETUPVAL                         R19 0
      265 GETTABLEKS                       R19 R19 K86 ["Event"]
      267 GETTABLEKS                       R19 R19 K87 ["Activated"]
      269 NEWCLOSURE                       R20 P2
      270 CAPTURE                          VAL R8
      271 CAPTURE                          VAL R6
      272 SETTABLE                         R20 R18 R19
      273 DUPTABLE                         R19 K89 [{"MaxWidth"}]
      274 MOVE                             R20 R11
      275 JUMPIFNOT                        R20 ; [+32]
      276 GETUPVAL                         R20 0
      277 GETTABLEKS                       R20 R20 K10 ["createElement"]
      279 LOADK                            R21 K90 ["UISizeConstraint"]
      280 DUPTABLE                         R22 K92 [{"MaxSize"}]
      281 GETIMPORT                        R23 K22 [Vector2.new]
      283 GETTABLEKS                       R25 R0 K93 ["state"]
      285 GETTABLEKS                       R25 R25 K94 ["footerWidth"]
      287 LOADN                            R26 0
      288 JUMPIFNOTLT                      R26 R25 ; [+13]
      290 LOADN                            R25 0
      291 GETTABLEKS                       R27 R0 K93 ["state"]
      293 GETTABLEKS                       R27 R27 K94 ["footerWidth"]
      295 SUBK                             R26 R27 K95 [370]
      296 FASTCALL2                        MATH_MAX R25 R26 ; [+3]
      298 GETIMPORT                        R24 K98 [math.max]
      300 CALL                             R24 2 1
      301 JUMP                             ; [+1]
      302 LOADK                            R24 K99 [Infinity]
      303 LOADK                            R25 K99 [Infinity]
      304 CALL                             R23 2 1
      305 SETTABLEKS                       R23 R22 K91 ["MaxSize"]
      307 CALL                             R20 2 1
      308 SETTABLEKS                       R20 R19 K88 ["MaxWidth"]
      310 CALL                             R16 3 1
      311 SETTABLEKS                       R16 R15 K34 ["GotoNextScreen"]
      313 CALL                             R12 3 -1
      314 RETURN                           R12 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R1 K1 [{"OpenNextScreen"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["OpenNextScreen"]
        6 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [Vector2.new]
        3 LOADN                            R1 512
        4 LOADN                            R2 256
        5 CALL                             R0 2 1
        6 GETIMPORT                        R1 K4 [script]
        8 GETTABLEKS                       R1 R1 K5 ["Parent"]
       10 GETTABLEKS                       R1 R1 K5 ["Parent"]
       12 GETTABLEKS                       R1 R1 K5 ["Parent"]
       14 GETIMPORT                        R2 K7 [require]
       16 GETTABLEKS                       R3 R1 K8 ["Packages"]
       18 GETTABLEKS                       R3 R3 K9 ["Roact"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K7 [require]
       23 GETTABLEKS                       R4 R1 K10 ["Src"]
       25 GETTABLEKS                       R4 R4 K11 ["Flags"]
       27 GETTABLEKS                       R4 R4 K12 ["getFFlagSTUDIOPLAT45990FixCompactPublishLayout"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K7 [require]
       32 GETTABLEKS                       R5 R1 K8 ["Packages"]
       34 GETTABLEKS                       R5 R5 K13 ["RoactRodux"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K7 [require]
       39 GETTABLEKS                       R6 R1 K8 ["Packages"]
       41 GETTABLEKS                       R6 R6 K14 ["Framework"]
       43 CALL                             R5 1 1
       44 GETTABLEKS                       R6 R5 K15 ["ContextServices"]
       46 GETTABLEKS                       R7 R6 K16 ["withContext"]
       48 GETIMPORT                        R8 K7 [require]
       50 GETTABLEKS                       R9 R1 K10 ["Src"]
       52 GETTABLEKS                       R9 R9 K17 ["Actions"]
       54 GETTABLEKS                       R9 R9 K18 ["SetScreen"]
       56 CALL                             R8 1 1
       57 GETIMPORT                        R9 K7 [require]
       59 GETTABLEKS                       R10 R1 K10 ["Src"]
       61 GETTABLEKS                       R10 R10 K19 ["Components"]
       63 GETTABLEKS                       R10 R10 K20 ["ButtonBar"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K7 [require]
       68 GETTABLEKS                       R11 R1 K10 ["Src"]
       70 GETTABLEKS                       R11 R11 K21 ["Util"]
       72 GETTABLEKS                       R11 R11 K22 ["Analytics"]
       74 CALL                             R10 1 1
       75 GETIMPORT                        R11 K24 [game]
       77 LOADK                            R13 K25 ["StudioPublishService"]
       78 NAMECALL                         R11 R11 K26 ["GetService"]
       80 CALL                             R11 2 1
       81 GETTABLEKS                       R12 R2 K27 ["PureComponent"]
       83 LOADK                            R14 K28 ["Footer"]
       84 NAMECALL                         R12 R12 K29 ["extend"]
       86 CALL                             R12 2 1
       87 DUPCLOSURE                       R13 K30 [PROTO_0]
       88 CAPTURE                          VAL R2
       89 SETTABLEKS                       R13 R12 K31 ["init"]
       91 DUPCLOSURE                       R13 K32 [PROTO_1]
       92 CAPTURE                          VAL R3
       93 SETTABLEKS                       R13 R12 K33 ["didMount"]
       95 DUPCLOSURE                       R13 K34 [PROTO_5]
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R3
       98 CAPTURE                          VAL R0
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R11
      102 SETTABLEKS                       R13 R12 K35 ["render"]
      104 MOVE                             R13 R7
      105 DUPTABLE                         R14 K38 [{"Stylizer", "Localization"}]
      106 GETTABLEKS                       R15 R6 K36 ["Stylizer"]
      108 SETTABLEKS                       R15 R14 K36 ["Stylizer"]
      110 GETTABLEKS                       R15 R6 K37 ["Localization"]
      112 SETTABLEKS                       R15 R14 K37 ["Localization"]
      114 CALL                             R13 1 1
      115 MOVE                             R14 R12
      116 CALL                             R13 1 1
      117 MOVE                             R12 R13
      118 DUPCLOSURE                       R13 K39 [PROTO_7]
      119 CAPTURE                          VAL R8
      120 GETTABLEKS                       R14 R4 K40 ["connect"]
      122 LOADNIL                          R15
      123 MOVE                             R16 R13
      124 CALL                             R14 2 1
      125 MOVE                             R15 R12
      126 CALL                             R14 1 -1
      127 RETURN                           R14 -1
