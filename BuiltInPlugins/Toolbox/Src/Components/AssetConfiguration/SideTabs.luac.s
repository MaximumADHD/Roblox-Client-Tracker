PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["createElement"]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K3 ["Icon"]
       12 DUPTABLE                         R4 K11 [{"name", "variant", "size", "style", "AnchorPoint", "Position", "LayoutOrder"}]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K12 ["Enums"]
       16 GETTABLEKS                       R5 R5 K13 ["IconName"]
       18 GETTABLEKS                       R5 R5 K14 ["TriangleExclamation"]
       20 SETTABLEKS                       R5 R4 K4 ["name"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K12 ["Enums"]
       25 GETTABLEKS                       R5 R5 K15 ["IconVariant"]
       27 GETTABLEKS                       R5 R5 K16 ["Filled"]
       29 SETTABLEKS                       R5 R4 K5 ["variant"]
       31 GETUPVAL                         R5 0
       32 GETTABLEKS                       R5 R5 K12 ["Enums"]
       34 GETTABLEKS                       R5 R5 K17 ["IconSize"]
       36 GETTABLEKS                       R5 R5 K18 ["Medium"]
       38 SETTABLEKS                       R5 R4 K6 ["size"]
       40 GETTABLEKS                       R5 R1 K19 ["Color"]
       42 GETTABLEKS                       R5 R5 K20 ["System"]
       44 GETTABLEKS                       R5 R5 K21 ["Warning"]
       46 SETTABLEKS                       R5 R4 K7 ["style"]
       48 GETIMPORT                        R5 K24 [Vector2.new]
       50 LOADN                            R6 1
       51 LOADK                            R7 K25 [0.5]
       52 CALL                             R5 2 1
       53 SETTABLEKS                       R5 R4 K8 ["AnchorPoint"]
       55 GETIMPORT                        R5 K28 [UDim2.fromScale]
       57 LOADN                            R6 1
       58 LOADK                            R7 K25 [0.5]
       59 CALL                             R5 2 1
       60 SETTABLEKS                       R5 R4 K9 ["Position"]
       62 GETTABLEKS                       R5 R0 K10 ["LayoutOrder"]
       64 SETTABLEKS                       R5 R4 K10 ["LayoutOrder"]
       66 CALL                             R2 2 -1
       67 RETURN                           R2 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"hoveredIndex"}]
        2 SETTABLEKS                       R0 R3 K0 ["hoveredIndex"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K2 [{[1] = 0}]
        2 NAMECALL                         R1 R1 K3 ["setState"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R2 K2 [{[1] = 0}]
        1 SETTABLEKS                       R2 R0 K3 ["state"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 SETTABLEKS                       R2 R0 K4 ["onItemEntered"]
        7 NEWCLOSURE                       R2 P1
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R2 R0 K5 ["onItemLeft"]
       11 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["ItemClickCallBack"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["ItemClickCallBack"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["ItemClickCallBack"]
        5 GETUPVAL                         R2 1
        6 GETUPVAL                         R3 2
        7 CALL                             R1 2 0
        8 RETURN                           R0 0

PROTO_7:
        0 MULK                             R7 R3 K0 [0.4]
        1 DUPTABLE                         R8 K2 [{"UIListLayout"}]
        2 GETUPVAL                         R9 0
        3 GETTABLEKS                       R9 R9 K3 ["createElement"]
        5 LOADK                            R10 K1 ["UIListLayout"]
        6 DUPTABLE                         R11 K9 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder", "Padding"}]
        7 GETIMPORT                        R12 K12 [Enum.FillDirection.Vertical]
        9 SETTABLEKS                       R12 R11 K4 ["FillDirection"]
       11 GETIMPORT                        R12 K14 [Enum.HorizontalAlignment.Center]
       13 SETTABLEKS                       R12 R11 K5 ["HorizontalAlignment"]
       15 GETIMPORT                        R12 K16 [Enum.VerticalAlignment.Top]
       17 SETTABLEKS                       R12 R11 K6 ["VerticalAlignment"]
       19 GETIMPORT                        R12 K18 [Enum.SortOrder.LayoutOrder]
       21 SETTABLEKS                       R12 R11 K7 ["SortOrder"]
       23 GETIMPORT                        R12 K21 [UDim.new]
       25 LOADN                            R13 0
       26 LOADN                            R14 0
       27 CALL                             R12 2 1
       28 SETTABLEKS                       R12 R11 K8 ["Padding"]
       30 CALL                             R9 2 1
       31 SETTABLEKS                       R9 R8 K1 ["UIListLayout"]
       33 GETTABLEKS                       R9 R5 K22 ["current"]
       35 LOADN                            R10 0
       36 JUMPIFNOT                        R9 ; [+4]
       37 GETTABLEKS                       R11 R9 K23 ["AbsoluteSize"]
       39 GETTABLEKS                       R10 R11 K24 ["X"]
       41 GETIMPORT                        R11 K26 [pairs]
       43 MOVE                             R12 R1
       44 CALL                             R11 1 3
       45 FORGPREP_NEXT                    R11
       46 GETUPVAL                         R17 1
       47 GETTABLEKS                       R18 R0 K27 ["props"]
       49 GETTABLEKS                       R18 R18 K28 ["Localization"]
       51 CALL                             R17 1 1
       52 GETTABLEKS                       R18 R15 K29 ["name"]
       54 GETTABLE                         R16 R17 R18
       55 JUMPIFEQ                         R15 R2 ; [+2]
       57 LOADB                            R17 0 +1
       58 LOADB                            R17 1
       59 GETTABLEKS                       R18 R4 K30 ["sideTab"]
       61 GETTABLEKS                       R18 R18 K31 ["contentColor"]
       63 GETUPVAL                         R19 2
       64 CALL                             R19 0 1
       65 JUMPIFNOT                        R19 ; [+14]
       66 LOADB                            R19 0
       67 GETTABLEKS                       R20 R15 K29 ["name"]
       69 GETUPVAL                         R21 3
       70 GETTABLEKS                       R21 R21 K32 ["SIDE_TABS"]
       72 GETTABLEKS                       R21 R21 K33 ["Versions"]
       74 JUMPIFNOTEQ                      R20 R21 ; [+5]
       76 GETTABLEKS                       R19 R0 K27 ["props"]
       78 GETTABLEKS                       R19 R19 K34 ["isLatestVersionRejected"]
       80 NOT                              R20 R19
       81 JUMPIFNOT                        R20 ; [+7]
       82 GETTABLEKS                       R20 R0 K27 ["props"]
       84 GETTABLEKS                       R20 R20 K35 ["tabHasErrors"]
       86 GETTABLEKS                       R21 R15 K29 ["name"]
       88 CALL                             R20 1 1
       89 GETUPVAL                         R21 0
       90 GETTABLEKS                       R21 R21 K3 ["createElement"]
       92 LOADK                            R22 K36 ["Frame"]
       93 DUPTABLE                         R23 K40 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"]}]
       94 GETIMPORT                        R24 K42 [UDim2.new]
       96 LOADK                            R25 K43 [0.5]
       97 LOADN                            R26 0
       98 LOADN                            R27 0
       99 MOVE                             R28 R3
      100 CALL                             R24 4 1
      101 SETTABLEKS                       R24 R23 K37 ["Size"]
      103 SETTABLEKS                       R14 R23 K17 ["LayoutOrder"]
      105 DUPTABLE                         R24 K49 [{"Icon", "Text", "Selection", "ModerationWarning", "Error"}]
      106 GETUPVAL                         R25 0
      107 GETTABLEKS                       R25 R25 K3 ["createElement"]
      109 LOADK                            R26 K50 ["ImageButton"]
      110 NEWTABLE                         R27 8 0
      112 GETIMPORT                        R28 K52 [Vector2.new]
      114 LOADN                            R29 0
      115 LOADK                            R30 K43 [0.5]
      116 CALL                             R28 2 1
      117 SETTABLEKS                       R28 R27 K53 ["AnchorPoint"]
      119 GETIMPORT                        R28 K55 [UDim2.fromScale]
      121 LOADN                            R29 0
      122 LOADK                            R30 K43 [0.5]
      123 CALL                             R28 2 1
      124 SETTABLEKS                       R28 R27 K56 ["Position"]
      126 GETIMPORT                        R28 K58 [UDim2.fromOffset]
      128 MOVE                             R29 R7
      129 MOVE                             R30 R7
      130 CALL                             R28 2 1
      131 SETTABLEKS                       R28 R27 K37 ["Size"]
      133 LOADN                            R28 1
      134 SETTABLEKS                       R28 R27 K38 ["BackgroundTransparency"]
      136 SETTABLEKS                       R18 R27 K59 ["ImageColor3"]
      138 GETTABLEKS                       R28 R15 K60 ["image"]
      140 SETTABLEKS                       R28 R27 K61 ["Image"]
      142 GETUPVAL                         R28 0
      143 GETTABLEKS                       R28 R28 K62 ["Event"]
      145 GETTABLEKS                       R28 R28 K63 ["Activated"]
      147 NEWCLOSURE                       R29 P0
      148 CAPTURE                          VAL R0
      149 CAPTURE                          VAL R14
      150 CAPTURE                          VAL R15
      151 SETTABLE                         R29 R27 R28
      152 LOADN                            R28 1
      153 SETTABLEKS                       R28 R27 K17 ["LayoutOrder"]
      155 CALL                             R25 2 1
      156 SETTABLEKS                       R25 R24 K44 ["Icon"]
      158 GETUPVAL                         R25 0
      159 GETTABLEKS                       R25 R25 K3 ["createElement"]
      161 LOADK                            R26 K64 ["TextButton"]
      162 NEWTABLE                         R27 16 0
      164 GETIMPORT                        R28 K58 [UDim2.fromOffset]
      166 MULK                             R29 R7 K65 [2]
      167 LOADN                            R30 0
      168 CALL                             R28 2 1
      169 SETTABLEKS                       R28 R27 K56 ["Position"]
      171 GETIMPORT                        R28 K42 [UDim2.new]
      173 LOADN                            R29 1
      174 MINUS                            R30 R7
      175 LOADN                            R31 1
      176 LOADN                            R32 0
      177 CALL                             R28 4 1
      178 SETTABLEKS                       R28 R27 K37 ["Size"]
      180 LOADN                            R28 1
      181 SETTABLEKS                       R28 R27 K38 ["BackgroundTransparency"]
      183 SETTABLEKS                       R16 R27 K45 ["Text"]
      185 GETUPVAL                         R28 4
      186 GETTABLEKS                       R28 R28 K66 ["FONT"]
      188 SETTABLEKS                       R28 R27 K67 ["Font"]
      190 GETUPVAL                         R28 4
      191 GETTABLEKS                       R28 R28 K68 ["FONT_SIZE_LARGE"]
      193 SETTABLEKS                       R28 R27 K69 ["TextSize"]
      195 GETIMPORT                        R28 K72 [Enum.TextXAlignment.Left]
      197 SETTABLEKS                       R28 R27 K70 ["TextXAlignment"]
      199 GETTABLEKS                       R28 R4 K30 ["sideTab"]
      201 GETTABLEKS                       R28 R28 K73 ["textColor"]
      203 SETTABLEKS                       R28 R27 K74 ["TextColor3"]
      205 GETUPVAL                         R28 0
      206 GETTABLEKS                       R28 R28 K62 ["Event"]
      208 GETTABLEKS                       R28 R28 K63 ["Activated"]
      210 NEWCLOSURE                       R29 P1
      211 CAPTURE                          VAL R0
      212 CAPTURE                          VAL R14
      213 CAPTURE                          VAL R15
      214 SETTABLE                         R29 R27 R28
      215 LOADN                            R28 2
      216 SETTABLEKS                       R28 R27 K17 ["LayoutOrder"]
      218 CALL                             R25 2 1
      219 SETTABLEKS                       R25 R24 K45 ["Text"]
      221 MOVE                             R25 R17
      222 JUMPIFNOT                        R25 ; [+69]
      223 GETUPVAL                         R25 0
      224 GETTABLEKS                       R25 R25 K3 ["createElement"]
      226 LOADK                            R26 K36 ["Frame"]
      227 DUPTABLE                         R27 K79 [{["Position"], ["Size"], ["BackgroundTransparency"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["ZIndex"], ["LayoutOrder"] = 0}]
      228 GETIMPORT                        R28 K55 [UDim2.fromScale]
      230 LOADK                            R29 K80 [-0.5]
      231 LOADN                            R30 0
      232 CALL                             R28 2 1
      233 SETTABLEKS                       R28 R27 K56 ["Position"]
      235 GETIMPORT                        R28 K42 [UDim2.new]
      237 LOADN                            R29 0
      238 MOVE                             R30 R10
      239 LOADN                            R31 1
      240 LOADN                            R32 0
      241 CALL                             R28 4 1
      242 SETTABLEKS                       R28 R27 K37 ["Size"]
      244 GETTABLEKS                       R28 R6 K81 ["selecteBarTrans"]
      246 SETTABLEKS                       R28 R27 K38 ["BackgroundTransparency"]
      248 GETTABLEKS                       R28 R6 K82 ["selecteBarColor"]
      250 SETTABLEKS                       R28 R27 K75 ["BackgroundColor3"]
      252 GETTABLEKS                       R28 R6 K83 ["selecteBarZindex"]
      254 SETTABLEKS                       R28 R27 K78 ["ZIndex"]
      256 DUPTABLE                         R28 K85 [{"Indicator"}]
      257 GETUPVAL                         R29 0
      258 GETTABLEKS                       R29 R29 K3 ["createElement"]
      260 LOADK                            R30 K36 ["Frame"]
      261 DUPTABLE                         R31 K86 [{["Position"], ["Size"], ["BackgroundTransparency"], ["BackgroundColor3"], ["BorderSizePixel"] = 0}]
      262 GETIMPORT                        R32 K42 [UDim2.new]
      264 LOADN                            R33 0
      265 LOADN                            R34 0
      266 LOADN                            R35 0
      267 LOADN                            R36 0
      268 CALL                             R32 4 1
      269 SETTABLEKS                       R32 R31 K56 ["Position"]
      271 GETIMPORT                        R32 K42 [UDim2.new]
      273 LOADN                            R33 0
      274 LOADN                            R34 4
      275 LOADN                            R35 1
      276 LOADN                            R36 0
      277 CALL                             R32 4 1
      278 SETTABLEKS                       R32 R31 K37 ["Size"]
      280 GETTABLEKS                       R32 R6 K87 ["selecteIndicatorTrans"]
      282 SETTABLEKS                       R32 R31 K38 ["BackgroundTransparency"]
      284 GETTABLEKS                       R32 R6 K88 ["selecteIndicatorColor"]
      286 SETTABLEKS                       R32 R31 K75 ["BackgroundColor3"]
      288 CALL                             R29 2 1
      289 SETTABLEKS                       R29 R28 K84 ["Indicator"]
      291 CALL                             R25 3 1
      292 SETTABLEKS                       R25 R24 K46 ["Selection"]
      294 JUMPIFNOT                        R19 ; [+7]
      295 GETUPVAL                         R25 0
      296 GETTABLEKS                       R25 R25 K3 ["createElement"]
      298 GETUPVAL                         R26 5
      299 DUPTABLE                         R27 K90 [{["LayoutOrder"] = 3}]
      300 CALL                             R25 2 1
      301 JUMP                             ; [+1]
      302 LOADNIL                          R25
      303 SETTABLEKS                       R25 R24 K47 ["ModerationWarning"]
      305 MOVE                             R25 R20
      306 JUMPIFNOT                        R25 ; [+44]
      307 GETUPVAL                         R25 0
      308 GETTABLEKS                       R25 R25 K3 ["createElement"]
      310 LOADK                            R26 K50 ["ImageButton"]
      311 NEWTABLE                         R27 8 0
      313 LOADN                            R28 1
      314 SETTABLEKS                       R28 R27 K38 ["BackgroundTransparency"]
      316 GETIMPORT                        R28 K58 [UDim2.fromOffset]
      318 LOADN                            R29 20
      319 LOADN                            R30 20
      320 CALL                             R28 2 1
      321 SETTABLEKS                       R28 R27 K37 ["Size"]
      323 GETIMPORT                        R28 K42 [UDim2.new]
      325 LOADN                            R29 1
      326 LOADN                            R30 -20
      327 LOADK                            R31 K43 [0.5]
      328 LOADN                            R32 -10
      329 CALL                             R28 4 1
      330 SETTABLEKS                       R28 R27 K56 ["Position"]
      332 GETUPVAL                         R28 6
      333 GETTABLEKS                       R28 R28 K91 ["ERROR_ICON"]
      335 SETTABLEKS                       R28 R27 K61 ["Image"]
      337 GETUPVAL                         R28 0
      338 GETTABLEKS                       R28 R28 K62 ["Event"]
      340 GETTABLEKS                       R28 R28 K63 ["Activated"]
      342 NEWCLOSURE                       R29 P2
      343 CAPTURE                          VAL R0
      344 CAPTURE                          VAL R14
      345 CAPTURE                          VAL R15
      346 SETTABLE                         R29 R27 R28
      347 LOADN                            R28 3
      348 SETTABLEKS                       R28 R27 K17 ["LayoutOrder"]
      350 CALL                             R25 2 1
      351 SETTABLEKS                       R25 R24 K48 ["Error"]
      353 CALL                             R21 3 1
      354 SETTABLE                         R21 R8 R16
      355 FORGLOOP                         R11 2 ; [-310]
      357 RETURN                           R8 1

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["LayoutOrder"]
        6 GETTABLEKS                       R4 R1 K3 ["Size"]
        8 GETTABLEKS                       R5 R1 K4 ["Position"]
       10 GETTABLEKS                       R6 R1 K5 ["Items"]
       12 GETTABLEKS                       R7 R1 K6 ["ItemHeight"]
       14 GETTABLEKS                       R8 R1 K7 ["CurrentTab"]
       16 GETTABLEKS                       R9 R1 K8 ["SelectParentRef"]
       18 GETTABLEKS                       R10 R2 K9 ["sideTab"]
       20 MOVE                             R13 R6
       21 MOVE                             R14 R8
       22 MOVE                             R15 R7
       23 MOVE                             R16 R2
       24 MOVE                             R17 R9
       25 MOVE                             R18 R10
       26 NAMECALL                         R11 R0 K10 ["createSideButtons"]
       28 CALL                             R11 7 1
       29 GETUPVAL                         R12 0
       30 GETTABLEKS                       R12 R12 K11 ["createElement"]
       32 LOADK                            R13 K12 ["Frame"]
       33 DUPTABLE                         R14 K17 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["LayoutOrder"]}]
       34 SETTABLEKS                       R5 R14 K4 ["Position"]
       36 SETTABLEKS                       R4 R14 K3 ["Size"]
       38 SETTABLEKS                       R3 R14 K2 ["LayoutOrder"]
       40 MOVE                             R15 R11
       41 CALL                             R12 3 -1
       42 RETURN                           R12 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["tabErrors"]
        3 JUMPIFNOT                        R1 ; [+16]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["tabErrors"]
        7 GETTABLE                         R1 R2 R0
        8 JUMPIFNOT                        R1 ; [+11]
        9 GETIMPORT                        R2 K2 [pairs]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 3
       13 FORGPREP_NEXT                    R2
       14 JUMPIFNOTEQKB                    R6 TRUE ; [+3]
       16 LOADB                            R7 1
       17 RETURN                           R7 1
       18 FORGLOOP                         R2 2 ; [-5]
       20 LOADB                            R1 0
       21 RETURN                           R1 1

PROTO_10:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETUPVAL                         R3 0
        6 CALL                             R3 0 1
        7 JUMPIFNOT                        R3 ; [+7]
        8 GETTABLEKS                       R2 R0 K0 ["versionHistoryWithDescriptions"]
       10 JUMPIFNOT                        R2 ; [+5]
       11 GETTABLEKS                       R3 R0 K0 ["versionHistoryWithDescriptions"]
       13 GETTABLEN                        R2 R3 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R2
       16 DUPTABLE                         R3 K3 [{"isLatestVersionRejected", "tabHasErrors"}]
       17 LOADB                            R4 0
       18 JUMPIFEQKNIL                     R2 ; [+10]
       20 GETTABLEKS                       R5 R2 K4 ["moderationState"]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K5 ["MODERATION_STATE_REJECTED"]
       25 JUMPIFEQ                         R5 R6 ; [+2]
       27 LOADB                            R4 0 +1
       28 LOADB                            R4 1
       29 SETTABLEKS                       R4 R3 K1 ["isLatestVersionRejected"]
       31 NEWCLOSURE                       R4 P0
       32 CAPTURE                          REF R0
       33 SETTABLEKS                       R4 R3 K2 ["tabHasErrors"]
       35 CLOSEUPVALS                      R0
       36 RETURN                           R3 1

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
       20 GETTABLEKS                       R4 R1 K7 ["React"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["RoactRodux"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Framework"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K5 [require]
       35 GETTABLEKS                       R7 R1 K10 ["Foundation"]
       37 CALL                             R6 1 1
       38 GETTABLEKS                       R7 R0 K11 ["Src"]
       40 GETTABLEKS                       R7 R7 K12 ["Util"]
       42 GETIMPORT                        R8 K5 [require]
       44 GETTABLEKS                       R9 R7 K13 ["AssetConfigConstants"]
       46 CALL                             R8 1 1
       47 GETIMPORT                        R9 K5 [require]
       49 GETTABLEKS                       R10 R7 K14 ["Constants"]
       51 CALL                             R9 1 1
       52 GETIMPORT                        R10 K5 [require]
       54 GETTABLEKS                       R11 R7 K15 ["Images"]
       56 CALL                             R10 1 1
       57 GETIMPORT                        R11 K5 [require]
       59 GETTABLEKS                       R12 R0 K11 ["Src"]
       61 GETTABLEKS                       R12 R12 K16 ["Flags"]
       63 GETTABLEKS                       R12 R12 K17 ["getFFlagToolboxEnableExtendedVersioning"]
       65 CALL                             R11 1 1
       66 GETIMPORT                        R12 K5 [require]
       68 GETTABLEKS                       R13 R0 K11 ["Src"]
       70 GETTABLEKS                       R13 R13 K18 ["Localization"]
       72 GETTABLEKS                       R13 R13 K19 ["getLocalizedSideTabsMap"]
       74 CALL                             R12 1 1
       75 GETTABLEKS                       R13 R5 K20 ["ContextServices"]
       77 GETTABLEKS                       R14 R13 K21 ["withContext"]
       79 GETTABLEKS                       R15 R2 K22 ["PureComponent"]
       81 LOADK                            R17 K23 ["SideTabs"]
       82 NAMECALL                         R15 R15 K24 ["extend"]
       84 CALL                             R15 2 1
       85 DUPCLOSURE                       R16 K25 [PROTO_0]
       86 CAPTURE                          VAL R6
       87 CAPTURE                          VAL R3
       88 DUPCLOSURE                       R17 K26 [PROTO_3]
       89 SETTABLEKS                       R17 R15 K27 ["init"]
       91 DUPCLOSURE                       R17 K28 [PROTO_7]
       92 CAPTURE                          VAL R2
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R11
       95 CAPTURE                          VAL R8
       96 CAPTURE                          VAL R9
       97 CAPTURE                          VAL R16
       98 CAPTURE                          VAL R10
       99 SETTABLEKS                       R17 R15 K29 ["createSideButtons"]
      101 DUPCLOSURE                       R17 K30 [PROTO_8]
      102 CAPTURE                          VAL R2
      103 SETTABLEKS                       R17 R15 K31 ["render"]
      105 DUPCLOSURE                       R17 K32 [PROTO_10]
      106 CAPTURE                          VAL R11
      107 CAPTURE                          VAL R8
      108 MOVE                             R18 R14
      109 DUPTABLE                         R19 K34 [{"Stylizer", "Localization"}]
      110 GETTABLEKS                       R20 R13 K33 ["Stylizer"]
      112 SETTABLEKS                       R20 R19 K33 ["Stylizer"]
      114 GETTABLEKS                       R20 R13 K18 ["Localization"]
      116 SETTABLEKS                       R20 R19 K18 ["Localization"]
      118 CALL                             R18 1 1
      119 MOVE                             R19 R15
      120 CALL                             R18 1 1
      121 MOVE                             R15 R18
      122 GETTABLEKS                       R18 R4 K35 ["connect"]
      124 MOVE                             R19 R17
      125 CALL                             R18 1 1
      126 MOVE                             R19 R15
      127 CALL                             R18 1 -1
      128 RETURN                           R18 -1
