MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PlaceAnnotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Bin"]
       18 GETTABLEKS                       R3 R3 K9 ["Common"]
       20 GETTABLEKS                       R3 R3 K10 ["defineLuaFlags"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R1 K11 ["Styling"]
       25 GETTABLEKS                       R3 R3 K12 ["createStyleRule"]
       27 GETTABLEKS                       R4 R1 K11 ["Styling"]
       29 GETTABLEKS                       R4 R4 K13 ["createStyleSheet"]
       31 GETTABLEKS                       R6 R2 K14 ["fflagAnnotationsColorErrorFixes"]
       33 JUMPIFNOT                        R6 ; [+2]
       34 LOADK                            R5 K15 ["$SemanticColorSurface100"]
       35 JUMP                             ; [+1]
       36 LOADK                            R5 K16 ["$ForegroundContrast"]
       37 NEWTABLE                         R6 0 15
       39 MOVE                             R7 R3
       40 LOADK                            R8 K17 ["Frame"]
       41 DUPTABLE                         R9 K20 [{["BorderSizePixel"] = 0}]
       42 CALL                             R7 2 1
       43 MOVE                             R8 R3
       44 LOADK                            R9 K21 ["GuiButton"]
       45 DUPTABLE                         R10 K24 [{["AutoButtonColor"] = False}]
       46 CALL                             R8 2 1
       47 MOVE                             R9 R3
       48 LOADK                            R10 K25 ["TextLabel"]
       49 DUPTABLE                         R11 K33 [{["TextColor3"] = "$TextPrimary", ["Font"] = "$Font", ["TextSize"] = "$FontSizeM", ["AutomaticSize"]}]
       50 GETIMPORT                        R12 K36 [Enum.AutomaticSize.XY]
       52 SETTABLEKS                       R12 R11 K32 ["AutomaticSize"]
       54 NEWTABLE                         R12 0 1
       56 MOVE                             R13 R3
       57 LOADK                            R14 K37 [".Disabled"]
       58 DUPTABLE                         R15 K40 [{["TextTransparency"] = 0.4}]
       59 CALL                             R13 2 -1
       60 SETLIST                          R12 R13 -1 [1]
       62 CALL                             R9 3 1
       63 MOVE                             R10 R3
       64 LOADK                            R11 K41 ["TextButton"]
       65 DUPTABLE                         R12 K42 [{["TextColor3"] = "$TextPrimary", ["Font"] = "$Font", ["TextSize"] = "$FontSizeM"}]
       66 CALL                             R10 2 1
       67 MOVE                             R11 R3
       68 LOADK                            R12 K43 [".Component-Avatar"]
       69 DUPTABLE                         R13 K45 [{"Size"}]
       70 GETIMPORT                        R14 K48 [UDim2.fromOffset]
       72 LOADN                            R15 32
       73 LOADN                            R16 32
       74 CALL                             R14 2 1
       75 SETTABLEKS                       R14 R13 K44 ["Size"]
       77 NEWTABLE                         R14 0 1
       79 MOVE                             R15 R3
       80 LOADK                            R16 K49 ["::UICorner"]
       81 DUPTABLE                         R17 K51 [{"CornerRadius"}]
       82 GETIMPORT                        R18 K54 [UDim.new]
       84 LOADN                            R19 1
       85 LOADN                            R20 0
       86 CALL                             R18 2 1
       87 SETTABLEKS                       R18 R17 K50 ["CornerRadius"]
       89 CALL                             R15 2 -1
       90 SETLIST                          R14 R15 -1 [1]
       92 CALL                             R11 3 1
       93 MOVE                             R12 R3
       94 LOADK                            R13 K55 [".Component-Dropdown"]
       95 DUPTABLE                         R14 K57 [{"BackgroundColor3"}]
       96 SETTABLEKS                       R5 R14 K56 ["BackgroundColor3"]
       98 NEWTABLE                         R15 0 3
      100 MOVE                             R16 R3
      101 LOADK                            R17 K58 ["::UIStroke"]
      102 DUPTABLE                         R18 K63 [{["Thickness"] = 1, ["Color"] = "$ForegroundMain"}]
      103 CALL                             R16 2 1
      104 MOVE                             R17 R3
      105 LOADK                            R18 K64 ["::UIPadding"]
      106 DUPTABLE                         R19 K67 [{"PaddingTop", "PaddingBottom"}]
      107 GETIMPORT                        R20 K54 [UDim.new]
      109 LOADN                            R21 0
      110 LOADN                            R22 4
      111 CALL                             R20 2 1
      112 SETTABLEKS                       R20 R19 K65 ["PaddingTop"]
      114 GETIMPORT                        R20 K54 [UDim.new]
      116 LOADN                            R21 0
      117 LOADN                            R22 4
      118 CALL                             R20 2 1
      119 SETTABLEKS                       R20 R19 K66 ["PaddingBottom"]
      121 CALL                             R17 2 1
      122 MOVE                             R18 R3
      123 LOADK                            R19 K49 ["::UICorner"]
      124 DUPTABLE                         R20 K51 [{"CornerRadius"}]
      125 GETIMPORT                        R21 K54 [UDim.new]
      127 LOADN                            R22 0
      128 LOADN                            R23 4
      129 CALL                             R21 2 1
      130 SETTABLEKS                       R21 R20 K50 ["CornerRadius"]
      132 CALL                             R18 2 -1
      133 SETLIST                          R15 R16 -1 [1]
      135 CALL                             R12 3 1
      136 MOVE                             R13 R3
      137 LOADK                            R14 K68 [".Component-DropdownItem"]
      138 DUPTABLE                         R15 K70 [{["BorderSizePixel"] = 0, ["BackgroundColor3"], ["TextColor3"] = "$TextPrimary", ["Size"], ["AutomaticSize"], ["TextXAlignment"]}]
      139 SETTABLEKS                       R5 R15 K56 ["BackgroundColor3"]
      141 GETIMPORT                        R16 K72 [UDim2.fromScale]
      143 LOADN                            R17 1
      144 LOADN                            R18 0
      145 CALL                             R16 2 1
      146 SETTABLEKS                       R16 R15 K44 ["Size"]
      148 GETIMPORT                        R16 K36 [Enum.AutomaticSize.XY]
      150 SETTABLEKS                       R16 R15 K32 ["AutomaticSize"]
      152 GETIMPORT                        R16 K74 [Enum.TextXAlignment.Left]
      154 SETTABLEKS                       R16 R15 K69 ["TextXAlignment"]
      156 NEWTABLE                         R16 0 5
      158 MOVE                             R17 R3
      159 LOADK                            R18 K64 ["::UIPadding"]
      160 DUPTABLE                         R19 K77 [{"PaddingRight", "PaddingLeft", "PaddingTop", "PaddingBottom"}]
      161 GETIMPORT                        R20 K54 [UDim.new]
      163 LOADN                            R21 0
      164 LOADN                            R22 10
      165 CALL                             R20 2 1
      166 SETTABLEKS                       R20 R19 K75 ["PaddingRight"]
      168 GETIMPORT                        R20 K54 [UDim.new]
      170 LOADN                            R21 0
      171 LOADN                            R22 10
      172 CALL                             R20 2 1
      173 SETTABLEKS                       R20 R19 K76 ["PaddingLeft"]
      175 GETIMPORT                        R20 K54 [UDim.new]
      177 LOADN                            R21 0
      178 LOADN                            R22 5
      179 CALL                             R20 2 1
      180 SETTABLEKS                       R20 R19 K65 ["PaddingTop"]
      182 GETIMPORT                        R20 K54 [UDim.new]
      184 LOADN                            R21 0
      185 LOADN                            R22 5
      186 CALL                             R20 2 1
      187 SETTABLEKS                       R20 R19 K66 ["PaddingBottom"]
      189 CALL                             R17 2 1
      190 MOVE                             R18 R3
      191 LOADK                            R19 K78 [":hover"]
      192 DUPTABLE                         R20 K80 [{["BackgroundColor3"] = "$SecondaryHoverBackground"}]
      193 CALL                             R18 2 1
      194 MOVE                             R19 R3
      195 LOADK                            R20 K81 [":press"]
      196 DUPTABLE                         R21 K83 [{["BackgroundColor3"] = "$ActionActivated"}]
      197 CALL                             R19 2 1
      198 MOVE                             R20 R3
      199 LOADK                            R21 K84 [".Delete"]
      200 DUPTABLE                         R22 K86 [{["TextColor3"] = "$ErrorMain"}]
      201 CALL                             R20 2 1
      202 MOVE                             R21 R3
      203 LOADK                            R22 K87 [".SectionTitle"]
      204 DUPTABLE                         R23 K92 [{["Size"], ["FontSize"] = "$FontSizeS", ["TextColor3"] = "$TextSecondary", ["Font"] = "$FontBold"}]
      205 GETIMPORT                        R24 K48 [UDim2.fromOffset]
      207 LOADN                            R25 200
      208 LOADN                            R26 0
      209 CALL                             R24 2 1
      210 SETTABLEKS                       R24 R23 K44 ["Size"]
      212 NEWTABLE                         R24 0 1
      214 MOVE                             R25 R3
      215 LOADK                            R26 K64 ["::UIPadding"]
      216 DUPTABLE                         R27 K93 [{"PaddingLeft", "PaddingTop"}]
      217 GETIMPORT                        R28 K54 [UDim.new]
      219 LOADN                            R29 0
      220 LOADN                            R30 12
      221 CALL                             R28 2 1
      222 SETTABLEKS                       R28 R27 K76 ["PaddingLeft"]
      224 GETIMPORT                        R28 K54 [UDim.new]
      226 LOADN                            R29 0
      227 LOADN                            R30 8
      228 CALL                             R28 2 1
      229 SETTABLEKS                       R28 R27 K65 ["PaddingTop"]
      231 CALL                             R25 2 -1
      232 SETLIST                          R24 R25 -1 [1]
      234 CALL                             R21 3 -1
      235 SETLIST                          R16 R17 -1 [1]
      237 CALL                             R13 3 1
      238 MOVE                             R14 R3
      239 LOADK                            R15 K94 [".Component-Divider"]
      240 DUPTABLE                         R16 K98 [{["Size"], ["BackgroundColor3"] = "$SemanticColorDivider", ["BackgroundTransparency"] = "$SemanticColorDividerTransparency"}]
      241 GETIMPORT                        R17 K99 [UDim2.new]
      243 LOADN                            R18 1
      244 LOADN                            R19 0
      245 LOADN                            R20 0
      246 LOADN                            R21 1
      247 CALL                             R17 4 1
      248 SETTABLEKS                       R17 R16 K44 ["Size"]
      250 CALL                             R14 2 1
      251 MOVE                             R15 R3
      252 LOADK                            R16 K100 [".MoreIcon"]
      253 DUPTABLE                         R17 K103 [{["Image"] = "$MoreIcon", ["Size"]}]
      254 GETIMPORT                        R18 K48 [UDim2.fromOffset]
      256 LOADN                            R19 16
      257 LOADN                            R20 16
      258 CALL                             R18 2 1
      259 SETTABLEKS                       R18 R17 K44 ["Size"]
      261 CALL                             R15 2 1
      262 MOVE                             R16 R3
      263 LOADK                            R17 K104 [".CheckboxOnIcon"]
      264 DUPTABLE                         R18 K106 [{["Image"] = "$CheckboxOn", ["Size"]}]
      265 GETIMPORT                        R19 K48 [UDim2.fromOffset]
      267 LOADN                            R20 16
      268 LOADN                            R21 16
      269 CALL                             R19 2 1
      270 SETTABLEKS                       R19 R18 K44 ["Size"]
      272 CALL                             R16 2 1
      273 MOVE                             R17 R3
      274 LOADK                            R18 K107 [".CheckboxOffIcon"]
      275 DUPTABLE                         R19 K109 [{["Image"] = "$CheckboxOff", ["Size"]}]
      276 GETIMPORT                        R20 K48 [UDim2.fromOffset]
      278 LOADN                            R21 16
      279 LOADN                            R22 16
      280 CALL                             R20 2 1
      281 SETTABLEKS                       R20 R19 K44 ["Size"]
      283 CALL                             R17 2 1
      284 MOVE                             R18 R3
      285 LOADK                            R19 K110 [".ErrorIcon"]
      286 DUPTABLE                         R20 K112 [{["Image"] = "$Error", ["Size"]}]
      287 GETIMPORT                        R21 K48 [UDim2.fromOffset]
      289 LOADN                            R22 16
      290 LOADN                            R23 16
      291 CALL                             R21 2 1
      292 SETTABLEKS                       R21 R20 K44 ["Size"]
      294 CALL                             R18 2 1
      295 MOVE                             R19 R3
      296 LOADK                            R20 K113 [".CloseIcon"]
      297 DUPTABLE                         R21 K115 [{["Image"] = "$Close", ["Size"]}]
      298 GETIMPORT                        R22 K48 [UDim2.fromOffset]
      300 LOADN                            R23 16
      301 LOADN                            R24 16
      302 CALL                             R22 2 1
      303 SETTABLEKS                       R22 R21 K44 ["Size"]
      305 CALL                             R19 2 1
      306 MOVE                             R20 R3
      307 LOADK                            R21 K116 [".SettingsIcon"]
      308 DUPTABLE                         R22 K118 [{["Image"] = "$Settings", ["Size"]}]
      309 GETIMPORT                        R23 K48 [UDim2.fromOffset]
      311 LOADN                            R24 16
      312 LOADN                            R25 16
      313 CALL                             R23 2 1
      314 SETTABLEKS                       R23 R22 K44 ["Size"]
      316 CALL                             R20 2 1
      317 MOVE                             R21 R3
      318 LOADK                            R22 K119 [".AddAnnotationIcon"]
      319 DUPTABLE                         R23 K121 [{["Image"] = "$AddAnnotation", ["Size"]}]
      320 GETIMPORT                        R24 K48 [UDim2.fromOffset]
      322 LOADN                            R25 16
      323 LOADN                            R26 16
      324 CALL                             R24 2 1
      325 SETTABLEKS                       R24 R23 K44 ["Size"]
      327 CALL                             R21 2 -1
      328 SETLIST                          R6 R7 -1 [1]
      330 DUPTABLE                         R7 K133 [{["Font"], ["FontBold"], ["FontSizeS"] = 14, ["FontSizeM"] = 16, ["FontSizeL"] = 18, ["Shift100Transparency"] = 0.96, ["Shift200Transparency"] = 0.92}]
      331 GETIMPORT                        R8 K135 [Enum.Font.BuilderSans]
      333 SETTABLEKS                       R8 R7 K28 ["Font"]
      335 GETIMPORT                        R8 K137 [Enum.Font.BuilderSansBold]
      337 SETTABLEKS                       R8 R7 K122 ["FontBold"]
      339 MOVE                             R8 R4
      340 LOADK                            R9 K2 ["PlaceAnnotations"]
      341 MOVE                             R10 R6
      342 MOVE                             R11 R7
      343 CALL                             R8 3 -1
      344 RETURN                           R8 -1
