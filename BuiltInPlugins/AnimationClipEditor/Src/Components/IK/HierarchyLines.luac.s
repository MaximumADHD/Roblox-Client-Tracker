PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["ToggleExpanded"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K1 ["Element"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["IsLeafNode"]
        6 GETTABLEKS                       R4 R1 K3 ["InActiveChain"]
        8 GETTABLEKS                       R5 R1 K4 ["IsChildNode"]
       10 GETTABLEKS                       R6 R1 K5 ["IsExpanded"]
       12 GETTABLEKS                       R7 R1 K6 ["Indent"]
       14 GETTABLEKS                       R8 R1 K7 ["Height"]
       16 GETTABLEKS                       R9 R1 K8 ["IKHeight"]
       18 GETTABLEKS                       R10 R1 K9 ["LayoutOrder"]
       20 GETTABLEKS                       R11 R1 K10 ["Highlight"]
       22 GETTABLEKS                       R12 R1 K11 ["IsSelected"]
       24 LOADN                            R14 0
       25 JUMPIFNOTLT                      R14 R7 ; [+3]
       27 LOADN                            R13 20
       28 JUMP                             ; [+1]
       29 LOADN                            R13 0
       30 JUMPIFNOT                        R3 ; [+2]
       31 LOADN                            R14 3
       32 JUMP                             ; [+1]
       33 LOADN                            R14 6
       34 LOADN                            R16 1
       35 JUMPIFNOTLT                      R16 R7 ; [+4]
       37 SUBK                             R16 R7 K13 [1]
       38 MULK                             R15 R16 K12 [20]
       39 JUMPIF                           R15 ; [+1]
       40 LOADN                            R15 0
       41 GETUPVAL                         R16 0
       42 GETTABLEKS                       R16 R16 K14 ["createElement"]
       44 LOADK                            R17 K15 ["Frame"]
       45 DUPTABLE                         R18 K18 [{["BackgroundTransparency"] = 1, ["Size"], ["LayoutOrder"]}]
       46 GETIMPORT                        R19 K21 [UDim2.fromOffset]
       48 ADD                              R20 R15 R13
       49 LOADN                            R21 0
       50 CALL                             R19 2 1
       51 SETTABLEKS                       R19 R18 K17 ["Size"]
       53 SETTABLEKS                       R10 R18 K9 ["LayoutOrder"]
       55 DUPTABLE                         R19 K27 [{"Indent", "VerticalLine", "IKVerticalLine", "HorizontalLine", "LeafNode", "Toggle"}]
       56 GETUPVAL                         R20 0
       57 GETTABLEKS                       R20 R20 K14 ["createElement"]
       59 LOADK                            R21 K15 ["Frame"]
       60 DUPTABLE                         R22 K29 [{["BackgroundTransparency"] = 1, ["LayoutOrder"] = 0, ["Size"]}]
       61 GETIMPORT                        R23 K31 [UDim2.new]
       63 LOADN                            R24 0
       64 MOVE                             R25 R15
       65 LOADN                            R26 1
       66 LOADN                            R27 0
       67 CALL                             R23 4 1
       68 SETTABLEKS                       R23 R22 K17 ["Size"]
       70 CALL                             R20 2 1
       71 SETTABLEKS                       R20 R19 K6 ["Indent"]
       73 NOT                              R20 R3
       74 JUMPIFNOT                        R20 ; [+41]
       75 MOVE                             R20 R6
       76 JUMPIFNOT                        R20 ; [+39]
       77 GETUPVAL                         R20 0
       78 GETTABLEKS                       R20 R20 K14 ["createElement"]
       80 LOADK                            R21 K15 ["Frame"]
       81 DUPTABLE                         R22 K37 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"], ["Position"], ["BackgroundColor3"], ["ZIndex"] = 2}]
       82 GETIMPORT                        R23 K21 [UDim2.fromOffset]
       84 LOADN                            R24 1
       85 SUBK                             R25 R8 K38 [6]
       86 CALL                             R23 2 1
       87 SETTABLEKS                       R23 R22 K17 ["Size"]
       89 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
       91 GETTABLEKS                       R23 R23 K40 ["transparency"]
       93 SETTABLEKS                       R23 R22 K16 ["BackgroundTransparency"]
       95 GETIMPORT                        R23 K21 [UDim2.fromOffset]
       97 ADD                              R25 R15 R13
       98 ADDK                             R24 R25 K38 [6]
       99 LOADN                            R25 6
      100 CALL                             R23 2 1
      101 SETTABLEKS                       R23 R22 K33 ["Position"]
      103 JUMPIFNOT                        R11 ; [+5]
      104 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      106 GETTABLEKS                       R23 R23 K41 ["ikLineColor"]
      108 JUMPIF                           R23 ; [+4]
      109 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      111 GETTABLEKS                       R23 R23 K42 ["lineColor"]
      113 SETTABLEKS                       R23 R22 K34 ["BackgroundColor3"]
      115 CALL                             R20 2 1
      116 SETTABLEKS                       R20 R19 K22 ["VerticalLine"]
      118 NOT                              R20 R3
      119 JUMPIFNOT                        R20 ; [+43]
      120 MOVE                             R20 R6
      121 JUMPIFNOT                        R20 ; [+41]
      122 MOVE                             R20 R4
      123 JUMPIFNOT                        R20 ; [+39]
      124 GETUPVAL                         R20 0
      125 GETTABLEKS                       R20 R20 K14 ["createElement"]
      127 LOADK                            R21 K15 ["Frame"]
      128 DUPTABLE                         R22 K45 [{["Size"], ["BorderSizePixel"] = 0, ["Position"], ["BackgroundColor3"], ["BorderColor3"], ["ZIndex"] = 3}]
      129 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      131 LOADN                            R24 1
      132 SUBK                             R26 R9 K38 [6]
      133 FASTCALL2K                       MATH_MAX R26 K28 ; [+4]
      135 LOADK                            R27 K28 [0]
      136 GETIMPORT                        R25 K48 [math.max]
      138 CALL                             R25 2 1
      139 CALL                             R23 2 1
      140 SETTABLEKS                       R23 R22 K17 ["Size"]
      142 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      144 ADD                              R25 R15 R13
      145 ADDK                             R24 R25 K38 [6]
      146 LOADN                            R25 6
      147 CALL                             R23 2 1
      148 SETTABLEKS                       R23 R22 K33 ["Position"]
      150 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      152 GETTABLEKS                       R23 R23 K41 ["ikLineColor"]
      154 SETTABLEKS                       R23 R22 K34 ["BackgroundColor3"]
      156 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      158 GETTABLEKS                       R23 R23 K41 ["ikLineColor"]
      160 SETTABLEKS                       R23 R22 K43 ["BorderColor3"]
      162 CALL                             R20 2 1
      163 SETTABLEKS                       R20 R19 K23 ["IKVerticalLine"]
      165 MOVE                             R20 R5
      166 JUMPIFNOT                        R20 ; [+42]
      167 GETUPVAL                         R20 0
      168 GETTABLEKS                       R20 R20 K14 ["createElement"]
      170 LOADK                            R21 K15 ["Frame"]
      171 DUPTABLE                         R22 K49 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"], ["BackgroundColor3"], ["Position"], ["ZIndex"] = 2}]
      172 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      174 SUB                              R24 R13 R14
      175 LOADN                            R25 1
      176 CALL                             R23 2 1
      177 SETTABLEKS                       R23 R22 K17 ["Size"]
      179 JUMPIFNOT                        R11 ; [+1]
      180 JUMPIF                           R4 ; [+5]
      181 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      183 GETTABLEKS                       R23 R23 K40 ["transparency"]
      185 JUMPIF                           R23 ; [+1]
      186 LOADN                            R23 0
      187 SETTABLEKS                       R23 R22 K16 ["BackgroundTransparency"]
      189 JUMPIFNOT                        R11 ; [+5]
      190 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      192 GETTABLEKS                       R23 R23 K41 ["ikLineColor"]
      194 JUMPIF                           R23 ; [+4]
      195 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      197 GETTABLEKS                       R23 R23 K42 ["lineColor"]
      199 SETTABLEKS                       R23 R22 K34 ["BackgroundColor3"]
      201 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      203 ADDK                             R24 R15 K38 [6]
      204 LOADN                            R25 0
      205 CALL                             R23 2 1
      206 SETTABLEKS                       R23 R22 K33 ["Position"]
      208 CALL                             R20 2 1
      209 SETTABLEKS                       R20 R19 K24 ["HorizontalLine"]
      211 MOVE                             R20 R3
      212 JUMPIFNOT                        R20 ; [+47]
      213 GETUPVAL                         R20 0
      214 GETTABLEKS                       R20 R20 K14 ["createElement"]
      216 LOADK                            R21 K50 ["ImageLabel"]
      217 DUPTABLE                         R22 K55 [{["Size"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Position"], ["AnchorPoint"], ["ZIndex"] = 4}]
      218 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      220 LOADN                            R24 6
      221 LOADN                            R25 6
      222 CALL                             R23 2 1
      223 SETTABLEKS                       R23 R22 K17 ["Size"]
      225 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      227 GETTABLEKS                       R23 R23 K56 ["leafNodeImage"]
      229 SETTABLEKS                       R23 R22 K51 ["Image"]
      231 JUMPIFNOT                        R12 ; [+5]
      232 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      234 GETTABLEKS                       R23 R23 K57 ["primaryTextColor"]
      236 JUMPIF                           R23 ; [+4]
      237 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      239 GETTABLEKS                       R23 R23 K42 ["lineColor"]
      241 SETTABLEKS                       R23 R22 K52 ["ImageColor3"]
      243 GETIMPORT                        R23 K31 [UDim2.new]
      245 LOADN                            R24 0
      246 ADD                              R25 R15 R13
      247 LOADK                            R26 K58 [0.5]
      248 LOADN                            R27 0
      249 CALL                             R23 4 1
      250 SETTABLEKS                       R23 R22 K33 ["Position"]
      252 GETIMPORT                        R23 K60 [Vector2.new]
      254 LOADN                            R24 0
      255 LOADK                            R25 K58 [0.5]
      256 CALL                             R23 2 1
      257 SETTABLEKS                       R23 R22 K53 ["AnchorPoint"]
      259 CALL                             R20 2 1
      260 SETTABLEKS                       R20 R19 K25 ["LeafNode"]
      262 NOT                              R20 R3
      263 JUMPIFNOT                        R20 ; [+74]
      264 GETUPVAL                         R20 0
      265 GETTABLEKS                       R20 R20 K14 ["createElement"]
      267 LOADK                            R21 K61 ["ImageButton"]
      268 NEWTABLE                         R22 16 0
      270 GETIMPORT                        R23 K21 [UDim2.fromOffset]
      272 LOADN                            R24 12
      273 LOADN                            R25 12
      274 CALL                             R23 2 1
      275 SETTABLEKS                       R23 R22 K17 ["Size"]
      277 LOADN                            R23 0
      278 SETTABLEKS                       R23 R22 K32 ["BorderSizePixel"]
      280 LOADN                            R23 1
      281 SETTABLEKS                       R23 R22 K16 ["BackgroundTransparency"]
      283 JUMPIFNOT                        R6 ; [+5]
      284 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      286 GETTABLEKS                       R23 R23 K62 ["collapseImage"]
      288 JUMPIF                           R23 ; [+4]
      289 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      291 GETTABLEKS                       R23 R23 K63 ["expandImage"]
      293 SETTABLEKS                       R23 R22 K51 ["Image"]
      295 JUMPIFNOT                        R12 ; [+5]
      296 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      298 GETTABLEKS                       R23 R23 K57 ["primaryTextColor"]
      300 JUMPIF                           R23 ; [+4]
      301 GETTABLEKS                       R23 R2 K39 ["ikTheme"]
      303 GETTABLEKS                       R23 R23 K42 ["lineColor"]
      305 SETTABLEKS                       R23 R22 K52 ["ImageColor3"]
      307 GETIMPORT                        R23 K31 [UDim2.new]
      309 LOADN                            R24 0
      310 ADD                              R25 R15 R13
      311 LOADK                            R26 K58 [0.5]
      312 LOADN                            R27 0
      313 CALL                             R23 4 1
      314 SETTABLEKS                       R23 R22 K33 ["Position"]
      316 GETIMPORT                        R23 K60 [Vector2.new]
      318 LOADN                            R24 0
      319 LOADK                            R25 K58 [0.5]
      320 CALL                             R23 2 1
      321 SETTABLEKS                       R23 R22 K53 ["AnchorPoint"]
      323 LOADB                            R23 0
      324 SETTABLEKS                       R23 R22 K64 ["AutoButtonColor"]
      326 LOADN                            R23 4
      327 SETTABLEKS                       R23 R22 K35 ["ZIndex"]
      329 GETUPVAL                         R23 0
      330 GETTABLEKS                       R23 R23 K65 ["Event"]
      332 GETTABLEKS                       R23 R23 K66 ["MouseButton1Click"]
      334 NEWCLOSURE                       R24 P0
      335 CAPTURE                          VAL R1
      336 SETTABLE                         R24 R22 R23
      337 CALL                             R20 2 1
      338 SETTABLEKS                       R20 R19 K26 ["Toggle"]
      340 CALL                             R16 3 -1
      341 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["withContext"]
       25 GETTABLEKS                       R5 R1 K11 ["PureComponent"]
       27 LOADK                            R7 K12 ["HierarchyLines"]
       28 NAMECALL                         R5 R5 K13 ["extend"]
       30 CALL                             R5 2 1
       31 DUPCLOSURE                       R6 K14 [PROTO_1]
       32 CAPTURE                          VAL R1
       33 SETTABLEKS                       R6 R5 K15 ["render"]
       35 MOVE                             R6 R4
       36 DUPTABLE                         R7 K17 [{"Stylizer"}]
       37 GETTABLEKS                       R8 R3 K16 ["Stylizer"]
       39 SETTABLEKS                       R8 R7 K16 ["Stylizer"]
       41 CALL                             R6 1 1
       42 MOVE                             R7 R5
       43 CALL                             R6 1 1
       44 MOVE                             R5 R6
       45 RETURN                           R5 1
