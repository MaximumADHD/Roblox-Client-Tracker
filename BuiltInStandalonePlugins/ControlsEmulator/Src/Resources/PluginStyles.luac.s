MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ControlsEmulator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleRule"]
       18 GETTABLEKS                       R3 R1 K8 ["Styling"]
       20 GETTABLEKS                       R3 R3 K10 ["createStyleSheet"]
       22 GETIMPORT                        R4 K5 [require]
       24 GETTABLEKS                       R5 R0 K11 ["Src"]
       26 GETTABLEKS                       R5 R5 K12 ["Resources"]
       28 GETTABLEKS                       R5 R5 K13 ["StyleConstants"]
       30 CALL                             R4 1 1
       31 NEWTABLE                         R5 0 14
       33 MOVE                             R6 R2
       34 LOADK                            R7 K14 ["TextLabel, TextButton, TextBox"]
       35 DUPTABLE                         R8 K17 [{"Font", "TextSize"}]
       36 GETTABLEKS                       R9 R4 K18 ["defaultFont"]
       38 SETTABLEKS                       R9 R8 K15 ["Font"]
       40 GETTABLEKS                       R9 R4 K19 ["normalFontSize"]
       42 SETTABLEKS                       R9 R8 K16 ["TextSize"]
       44 CALL                             R6 2 1
       45 MOVE                             R7 R2
       46 LOADK                            R8 K20 ["ScrollingFrame"]
       47 DUPTABLE                         R9 K25 [{["ScrollBarThickness"] = 8, ["ScrollBarImageColor3"] = "$SecondaryButtonBackgroundColor"}]
       48 CALL                             R7 2 1
       49 MOVE                             R8 R2
       50 LOADK                            R9 K26 ["Frame"]
       51 DUPTABLE                         R10 K29 [{["BorderSizePixel"] = 0}]
       52 CALL                             R8 2 1
       53 MOVE                             R9 R2
       54 LOADK                            R10 K30 [".HeaderButton"]
       55 DUPTABLE                         R11 K38 [{["Size"], ["TextSize"], ["AutomaticSize"], ["BackgroundTransparency"] = 0, ["Wraps"] = True, ["AutoButtonColor"] = False}]
       56 GETIMPORT                        R12 K41 [UDim2.fromOffset]
       58 LOADN                            R13 0
       59 GETTABLEKS                       R15 R4 K42 ["headerFontSize"]
       61 ADDK                             R14 R15 K22 [8]
       62 CALL                             R12 2 1
       63 SETTABLEKS                       R12 R11 K31 ["Size"]
       65 GETTABLEKS                       R12 R4 K42 ["headerFontSize"]
       67 SETTABLEKS                       R12 R11 K16 ["TextSize"]
       69 GETIMPORT                        R12 K45 [Enum.AutomaticSize.X]
       71 SETTABLEKS                       R12 R11 K32 ["AutomaticSize"]
       73 NEWTABLE                         R12 0 5
       75 MOVE                             R13 R2
       76 LOADK                            R14 K46 ["::UIPadding"]
       77 DUPTABLE                         R15 K51 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
       78 GETIMPORT                        R16 K54 [UDim.new]
       80 LOADN                            R17 0
       81 GETTABLEKS                       R18 R4 K55 ["buttonPaddingHorizontal"]
       83 CALL                             R16 2 1
       84 SETTABLEKS                       R16 R15 K47 ["PaddingLeft"]
       86 GETIMPORT                        R16 K54 [UDim.new]
       88 LOADN                            R17 0
       89 GETTABLEKS                       R18 R4 K55 ["buttonPaddingHorizontal"]
       91 CALL                             R16 2 1
       92 SETTABLEKS                       R16 R15 K48 ["PaddingRight"]
       94 GETIMPORT                        R16 K54 [UDim.new]
       96 LOADN                            R17 0
       97 GETTABLEKS                       R18 R4 K56 ["buttonPaddingVertical"]
       99 CALL                             R16 2 1
      100 SETTABLEKS                       R16 R15 K49 ["PaddingTop"]
      102 GETIMPORT                        R16 K54 [UDim.new]
      104 LOADN                            R17 0
      105 GETTABLEKS                       R18 R4 K56 ["buttonPaddingVertical"]
      107 CALL                             R16 2 1
      108 SETTABLEKS                       R16 R15 K50 ["PaddingBottom"]
      110 CALL                             R13 2 1
      111 MOVE                             R14 R2
      112 LOADK                            R15 K57 ["::UICorner"]
      113 DUPTABLE                         R16 K59 [{"CornerRadius"}]
      114 GETIMPORT                        R17 K54 [UDim.new]
      116 LOADN                            R18 0
      117 GETTABLEKS                       R19 R4 K60 ["buttonCornerRadius"]
      119 CALL                             R17 2 1
      120 SETTABLEKS                       R17 R16 K58 ["CornerRadius"]
      122 CALL                             R14 2 1
      123 MOVE                             R15 R2
      124 LOADK                            R16 K61 [".Primary"]
      125 DUPTABLE                         R17 K66 [{["TextColor3"] = "$ButtonTextColor", ["BackgroundColor3"] = "$PrimaryButtonBackgroundColor"}]
      126 NEWTABLE                         R18 0 1
      128 MOVE                             R19 R2
      129 LOADK                            R20 K67 [":hover"]
      130 DUPTABLE                         R21 K69 [{["BackgroundColor3"] = "$PrimaryButtonHoverBackgroundColor"}]
      131 CALL                             R19 2 -1
      132 SETLIST                          R18 R19 -1 [1]
      134 CALL                             R15 3 1
      135 MOVE                             R16 R2
      136 LOADK                            R17 K70 [".Secondary"]
      137 DUPTABLE                         R18 K71 [{["TextColor3"] = "$ButtonTextColor", ["BackgroundColor3"] = "$SecondaryButtonBackgroundColor"}]
      138 NEWTABLE                         R19 0 1
      140 MOVE                             R20 R2
      141 LOADK                            R21 K67 [":hover"]
      142 DUPTABLE                         R22 K73 [{["BackgroundColor3"] = "$SecondaryButtonHoverBackgroundColor"}]
      143 CALL                             R20 2 -1
      144 SETLIST                          R19 R20 -1 [1]
      146 CALL                             R16 3 1
      147 MOVE                             R17 R2
      148 LOADK                            R18 K74 [".Inactive"]
      149 DUPTABLE                         R19 K77 [{["TextColor3"] = "$ButtonTextColor", ["BackgroundTransparency"] = 0.4, ["TextTransparency"] = 0.4, ["BackgroundColor3"] = "$PrimaryButtonBackgroundColor"}]
      150 NEWTABLE                         R20 0 1
      152 MOVE                             R21 R2
      153 LOADK                            R22 K67 [":hover"]
      154 DUPTABLE                         R23 K78 [{["BackgroundColor3"] = "$PrimaryButtonBackgroundColor"}]
      155 CALL                             R21 2 -1
      156 SETLIST                          R20 R21 -1 [1]
      158 CALL                             R17 3 -1
      159 SETLIST                          R12 R13 -1 [1]
      161 CALL                             R9 3 1
      162 MOVE                             R10 R2
      163 LOADK                            R11 K79 [".CX-Invisible"]
      164 DUPTABLE                         R12 K81 [{["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      165 CALL                             R10 2 1
      166 MOVE                             R11 R2
      167 LOADK                            R12 K82 [".CX-Divider"]
      168 DUPTABLE                         R13 K84 [{["Size"], ["BackgroundColor3"] = "$DividerColor", ["BorderSizePixel"] = 0}]
      169 GETIMPORT                        R14 K85 [UDim2.new]
      171 LOADN                            R15 1
      172 LOADN                            R16 0
      173 LOADN                            R17 0
      174 LOADN                            R18 1
      175 CALL                             R14 4 1
      176 SETTABLEKS                       R14 R13 K31 ["Size"]
      178 CALL                             R11 2 1
      179 MOVE                             R12 R2
      180 LOADK                            R13 K86 [".Width-Scaling"]
      181 DUPTABLE                         R14 K88 [{["BorderSizePixel"] = 0, ["Size"], ["SizeConstraint"]}]
      182 GETIMPORT                        R15 K90 [UDim2.fromScale]
      184 LOADN                            R16 1
      185 LOADN                            R17 1
      186 CALL                             R15 2 1
      187 SETTABLEKS                       R15 R14 K31 ["Size"]
      189 GETIMPORT                        R15 K92 [Enum.SizeConstraint.RelativeXX]
      191 SETTABLEKS                       R15 R14 K87 ["SizeConstraint"]
      193 CALL                             R12 2 1
      194 MOVE                             R13 R2
      195 LOADK                            R14 K93 [">> .Widget-Button"]
      196 DUPTABLE                         R15 K94 [{["BackgroundTransparency"] = 1}]
      197 CALL                             R13 2 1
      198 MOVE                             R14 R2
      199 LOADK                            R15 K95 [".Active"]
      200 DUPTABLE                         R16 K98 [{["BackgroundColor3"] = "$ControlActiveColor", ["BackgroundTransparency"] = 0.3}]
      201 CALL                             R14 2 1
      202 MOVE                             R15 R2
      203 LOADK                            R16 K99 [".Hovered"]
      204 DUPTABLE                         R17 K101 [{["BackgroundColor3"] = "$ControlActiveColor", ["BackgroundTransparency"] = 0.6}]
      205 CALL                             R15 2 1
      206 MOVE                             R16 R2
      207 LOADK                            R17 K102 [".Hovered.Active"]
      208 DUPTABLE                         R18 K98 [{["BackgroundColor3"] = "$ControlActiveColor", ["BackgroundTransparency"] = 0.3}]
      209 CALL                             R16 2 1
      210 MOVE                             R17 R2
      211 LOADK                            R18 K103 ["#ScrollableBlueprintContainer"]
      212 DUPTABLE                         R19 K108 [{["Size"], ["BackgroundColor3"] = "$BlueprintBackgroundColor", ["ScrollBarThickness"] = 8, ["ScrollingDirection"], ["AutomaticCanvasSize"], ["CanvasSize"], ["BorderSizePixel"] = 0, ["ScrollBarImageColor3"] = "$SecondaryButtonBackgroundColor"}]
      213 GETIMPORT                        R20 K85 [UDim2.new]
      215 LOADN                            R21 1
      216 LOADN                            R22 0
      217 LOADN                            R23 1
      218 GETTABLEKS                       R25 R4 K109 ["deviceHeaderHeight"]
      220 MINUS                            R24 R25
      221 CALL                             R20 4 1
      222 SETTABLEKS                       R20 R19 K31 ["Size"]
      224 GETIMPORT                        R20 K111 [Enum.ScrollingDirection.XY]
      226 SETTABLEKS                       R20 R19 K105 ["ScrollingDirection"]
      228 GETIMPORT                        R20 K112 [Enum.AutomaticSize.XY]
      230 SETTABLEKS                       R20 R19 K106 ["AutomaticCanvasSize"]
      232 GETIMPORT                        R20 K85 [UDim2.new]
      234 LOADN                            R21 0
      235 LOADN                            R22 0
      236 LOADN                            R23 0
      237 LOADN                            R24 0
      238 CALL                             R20 4 1
      239 SETTABLEKS                       R20 R19 K107 ["CanvasSize"]
      241 NEWTABLE                         R20 0 1
      243 MOVE                             R21 R2
      244 LOADK                            R22 K113 [">> #GamepadAndVRLayoutContainer"]
      245 NEWTABLE                         R23 0 0
      247 NEWTABLE                         R24 0 1
      249 MOVE                             R25 R2
      250 LOADK                            R26 K114 ["::UIListLayout"]
      251 DUPTABLE                         R27 K118 [{"SortOrder", "HorizontalAlignment", "FillDirection"}]
      252 GETIMPORT                        R28 K120 [Enum.SortOrder.LayoutOrder]
      254 SETTABLEKS                       R28 R27 K115 ["SortOrder"]
      256 GETIMPORT                        R28 K122 [Enum.HorizontalAlignment.Center]
      258 SETTABLEKS                       R28 R27 K116 ["HorizontalAlignment"]
      260 GETIMPORT                        R28 K124 [Enum.FillDirection.Vertical]
      262 SETTABLEKS                       R28 R27 K117 ["FillDirection"]
      264 CALL                             R25 2 -1
      265 SETLIST                          R24 R25 -1 [1]
      267 CALL                             R21 3 -1
      268 SETLIST                          R20 R21 -1 [1]
      270 CALL                             R17 3 1
      271 MOVE                             R18 R2
      272 LOADK                            R19 K125 [">> .Mapping-Widget"]
      273 DUPTABLE                         R20 K126 [{["BackgroundTransparency"] = 1, ["Size"]}]
      274 GETIMPORT                        R21 K90 [UDim2.fromScale]
      276 LOADN                            R22 1
      277 LOADN                            R23 1
      278 CALL                             R21 2 1
      279 SETTABLEKS                       R21 R20 K31 ["Size"]
      281 NEWTABLE                         R21 0 3
      283 MOVE                             R22 R2
      284 LOADK                            R23 K127 [">> .Mapping-Label"]
      285 DUPTABLE                         R24 K128 [{["Size"], ["BackgroundTransparency"] = 1}]
      286 GETIMPORT                        R25 K90 [UDim2.fromScale]
      288 LOADK                            R26 K129 [0.04]
      289 LOADK                            R27 K129 [0.04]
      290 CALL                             R25 2 1
      291 SETTABLEKS                       R25 R24 K31 ["Size"]
      293 NEWTABLE                         R25 0 1
      295 MOVE                             R26 R2
      296 LOADK                            R27 K130 [">> TextLabel"]
      297 DUPTABLE                         R28 K133 [{["Font"], ["BackgroundTransparency"] = 1, ["TextColor3"] = "$BlueprintLabelsColor", ["TextSize"], ["TextScaled"] = True, ["HorizontalAlignment"]}]
      298 GETTABLEKS                       R29 R4 K134 ["defaultFontBold"]
      300 SETTABLEKS                       R29 R28 K15 ["Font"]
      302 GETTABLEKS                       R29 R4 K135 ["blueprintLabelFontSize"]
      304 SETTABLEKS                       R29 R28 K16 ["TextSize"]
      306 GETIMPORT                        R29 K122 [Enum.HorizontalAlignment.Center]
      308 SETTABLEKS                       R29 R28 K116 ["HorizontalAlignment"]
      310 CALL                             R26 2 -1
      311 SETLIST                          R25 R26 -1 [1]
      313 CALL                             R22 3 1
      314 MOVE                             R23 R2
      315 LOADK                            R24 K136 [">> .Component-Arrow"]
      316 DUPTABLE                         R25 K139 [{["Color3"] = "$BlueprintArrowColor"}]
      317 CALL                             R23 2 1
      318 MOVE                             R24 R2
      319 LOADK                            R25 K140 [">> .Component-Arrow-Circle"]
      320 DUPTABLE                         R26 K142 [{["Size"], ["Color3"] = "$BlueprintArrowColor", ["AnchorPoint"]}]
      321 GETIMPORT                        R27 K90 [UDim2.fromScale]
      323 LOADK                            R28 K143 [0.02]
      324 LOADK                            R29 K143 [0.02]
      325 CALL                             R27 2 1
      326 SETTABLEKS                       R27 R26 K31 ["Size"]
      328 GETIMPORT                        R27 K145 [Vector2.new]
      330 LOADK                            R28 K146 [0.5]
      331 LOADK                            R29 K146 [0.5]
      332 CALL                             R27 2 1
      333 SETTABLEKS                       R27 R26 K141 ["AnchorPoint"]
      335 CALL                             R24 2 -1
      336 SETLIST                          R21 R22 -1 [1]
      338 CALL                             R18 3 1
      339 MOVE                             R19 R2
      340 LOADK                            R20 K147 [">> .X-Circle"]
      341 NEWTABLE                         R21 0 0
      343 NEWTABLE                         R22 0 1
      345 MOVE                             R23 R2
      346 LOADK                            R24 K57 ["::UICorner"]
      347 DUPTABLE                         R25 K59 [{"CornerRadius"}]
      348 GETIMPORT                        R26 K54 [UDim.new]
      350 LOADN                            R27 1
      351 LOADN                            R28 0
      352 CALL                             R26 2 1
      353 SETTABLEKS                       R26 R25 K58 ["CornerRadius"]
      355 CALL                             R23 2 -1
      356 SETLIST                          R22 R23 -1 [1]
      358 CALL                             R19 3 -1
      359 SETLIST                          R5 R6 -1 [1]
      361 DUPTABLE                         R6 K150 [{"BlueprintWithMappingsPadding", "TooltipPadding"}]
      362 GETIMPORT                        R7 K54 [UDim.new]
      364 LOADK                            R8 K151 [0.2]
      365 LOADN                            R9 0
      366 CALL                             R7 2 1
      367 SETTABLEKS                       R7 R6 K148 ["BlueprintWithMappingsPadding"]
      369 GETIMPORT                        R7 K54 [UDim.new]
      371 LOADN                            R8 0
      372 LOADN                            R9 10
      373 CALL                             R7 2 1
      374 SETTABLEKS                       R7 R6 K149 ["TooltipPadding"]
      376 MOVE                             R7 R3
      377 LOADK                            R8 K2 ["ControlsEmulator"]
      378 MOVE                             R9 R5
      379 MOVE                             R10 R6
      380 CALL                             R7 3 -1
      381 RETURN                           R7 -1
