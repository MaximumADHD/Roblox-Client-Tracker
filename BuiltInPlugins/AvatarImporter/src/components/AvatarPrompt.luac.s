PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R4 2
        3 GETTABLEKS                       R4 R4 K0 ["AVATAR_IMPORTER_DEVHUB"]
        5 NAMECALL                         R2 R2 K1 ["GetDocumentationUrl"]
        7 CALL                             R2 2 -1
        8 NAMECALL                         R0 R0 K2 ["OpenBrowserWindow"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["Frame"]
        4 DUPTABLE                         R3 K6 [{["Name"] = "AvatarPrompt", ["Size"], ["BackgroundColor3"]}]
        5 GETIMPORT                        R4 K9 [UDim2.fromScale]
        7 LOADN                            R5 1
        8 LOADN                            R6 1
        9 CALL                             R4 2 1
       10 SETTABLEKS                       R4 R3 K4 ["Size"]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K10 ["Theme"]
       15 GETIMPORT                        R6 K14 [Enum.StudioStyleGuideColor.MainBackground]
       17 GETIMPORT                        R7 K17 [Enum.StudioStyleGuideModifier.Default]
       19 NAMECALL                         R4 R4 K18 ["GetColor"]
       21 CALL                             R4 3 1
       22 SETTABLEKS                       R4 R3 K5 ["BackgroundColor3"]
       24 DUPTABLE                         R4 K20 [{"content"}]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K0 ["createElement"]
       28 LOADK                            R6 K1 ["Frame"]
       29 DUPTABLE                         R7 K25 [{["BackgroundTransparency"] = 1, ["Name"] = "Content", ["Position"], ["Size"]}]
       30 GETIMPORT                        R8 K27 [UDim2.new]
       32 LOADN                            R9 0
       33 LOADN                            R10 0
       34 LOADN                            R11 0
       35 LOADN                            R12 0
       36 CALL                             R8 4 1
       37 SETTABLEKS                       R8 R7 K24 ["Position"]
       39 GETIMPORT                        R8 K9 [UDim2.fromScale]
       41 LOADN                            R9 1
       42 LOADN                            R10 1
       43 CALL                             R8 2 1
       44 SETTABLEKS                       R8 R7 K4 ["Size"]
       46 DUPTABLE                         R8 K31 [{"topDescription", "buttons", "bottomDescription"}]
       47 GETUPVAL                         R9 0
       48 GETTABLEKS                       R9 R9 K0 ["createElement"]
       50 LOADK                            R10 K32 ["TextLabel"]
       51 DUPTABLE                         R11 K41 [{["BackgroundTransparency"] = 1, ["Font"], ["Name"] = "TopDescription", ["Position"], ["Size"], ["Text"] = "Choose the Avatar type you are going to import:", ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
       52 GETUPVAL                         R12 2
       53 GETTABLEKS                       R12 R12 K42 ["FONT"]
       55 SETTABLEKS                       R12 R11 K33 ["Font"]
       57 GETIMPORT                        R12 K44 [UDim2.fromOffset]
       59 LOADN                            R13 0
       60 LOADN                            R14 20
       61 CALL                             R12 2 1
       62 SETTABLEKS                       R12 R11 K24 ["Position"]
       64 GETIMPORT                        R12 K27 [UDim2.new]
       66 LOADN                            R13 1
       67 LOADN                            R14 0
       68 LOADN                            R15 0
       69 LOADN                            R16 18
       70 CALL                             R12 4 1
       71 SETTABLEKS                       R12 R11 K4 ["Size"]
       73 GETUPVAL                         R12 2
       74 GETTABLEKS                       R12 R12 K45 ["FONT_SIZE_LARGE"]
       76 SETTABLEKS                       R12 R11 K37 ["TextSize"]
       78 GETIMPORT                        R12 K47 [Enum.TextXAlignment.Center]
       80 SETTABLEKS                       R12 R11 K38 ["TextXAlignment"]
       82 GETIMPORT                        R12 K49 [Enum.TextYAlignment.Top]
       84 SETTABLEKS                       R12 R11 K39 ["TextYAlignment"]
       86 GETUPVAL                         R12 1
       87 GETTABLEKS                       R12 R12 K10 ["Theme"]
       89 GETIMPORT                        R14 K51 [Enum.StudioStyleGuideColor.MainText]
       91 GETIMPORT                        R15 K17 [Enum.StudioStyleGuideModifier.Default]
       93 NAMECALL                         R12 R12 K18 ["GetColor"]
       95 CALL                             R12 3 1
       96 SETTABLEKS                       R12 R11 K40 ["TextColor3"]
       98 CALL                             R9 2 1
       99 SETTABLEKS                       R9 R8 K28 ["topDescription"]
      101 GETUPVAL                         R9 0
      102 GETTABLEKS                       R9 R9 K0 ["createElement"]
      104 LOADK                            R10 K1 ["Frame"]
      105 DUPTABLE                         R11 K53 [{["BackgroundTransparency"] = 1, ["Name"] = "Buttons", ["Position"], ["Size"]}]
      106 GETIMPORT                        R12 K44 [UDim2.fromOffset]
      108 GETUPVAL                         R13 2
      109 GETTABLEKS                       R13 R13 K54 ["BUTTON_SIDE_PADDING"]
      111 GETUPVAL                         R15 2
      112 GETTABLEKS                       R15 R15 K56 ["BUTTON_TOP_PADDING"]
      114 ADDK                             R14 R15 K55 [0]
      115 CALL                             R12 2 1
      116 SETTABLEKS                       R12 R11 K24 ["Position"]
      118 GETIMPORT                        R12 K27 [UDim2.new]
      120 LOADN                            R13 1
      121 GETUPVAL                         R16 2
      122 GETTABLEKS                       R16 R16 K54 ["BUTTON_SIDE_PADDING"]
      124 MINUS                            R15 R16
      125 MULK                             R14 R15 K57 [2]
      126 LOADN                            R15 0
      127 GETUPVAL                         R16 2
      128 GETTABLEKS                       R16 R16 K58 ["BUTTON_HEIGHT"]
      130 CALL                             R12 4 1
      131 SETTABLEKS                       R12 R11 K4 ["Size"]
      133 DUPTABLE                         R12 K64 [{"buttonsListLayout", "rthroButton", "rthroNarrowButton", "r15Button", "customButton"}]
      134 GETUPVAL                         R13 0
      135 GETTABLEKS                       R13 R13 K0 ["createElement"]
      137 LOADK                            R14 K65 ["UIListLayout"]
      138 DUPTABLE                         R15 K69 [{"FillDirection", "Padding", "SortOrder"}]
      139 GETIMPORT                        R16 K71 [Enum.FillDirection.Horizontal]
      141 SETTABLEKS                       R16 R15 K66 ["FillDirection"]
      143 GETIMPORT                        R16 K73 [UDim.new]
      145 LOADN                            R17 0
      146 GETUPVAL                         R18 2
      147 GETTABLEKS                       R18 R18 K74 ["BUTTON_CENTER_PADDING"]
      149 CALL                             R16 2 1
      150 SETTABLEKS                       R16 R15 K67 ["Padding"]
      152 GETIMPORT                        R16 K76 [Enum.SortOrder.LayoutOrder]
      154 SETTABLEKS                       R16 R15 K68 ["SortOrder"]
      156 CALL                             R13 2 1
      157 SETTABLEKS                       R13 R12 K59 ["buttonsListLayout"]
      159 GETUPVAL                         R13 0
      160 GETTABLEKS                       R13 R13 K0 ["createElement"]
      162 GETUPVAL                         R14 3
      163 DUPTABLE                         R15 K83 [{["name"] = "Rthro", ["avatarType"], ["iconOptions"], ["contextInfo"], ["layoutOrder"] = 0}]
      164 GETUPVAL                         R16 2
      165 GETTABLEKS                       R16 R16 K84 ["AVATAR_TYPE"]
      167 GETTABLEKS                       R16 R16 K85 ["RTHRO"]
      169 SETTABLEKS                       R16 R15 K79 ["avatarType"]
      171 GETUPVAL                         R16 4
      172 GETTABLEKS                       R16 R16 K85 ["RTHRO"]
      174 SETTABLEKS                       R16 R15 K80 ["iconOptions"]
      176 GETUPVAL                         R16 2
      177 GETTABLEKS                       R16 R16 K86 ["RTHRO_INFO"]
      179 SETTABLEKS                       R16 R15 K81 ["contextInfo"]
      181 CALL                             R13 2 1
      182 SETTABLEKS                       R13 R12 K60 ["rthroButton"]
      184 GETUPVAL                         R13 0
      185 GETTABLEKS                       R13 R13 K0 ["createElement"]
      187 GETUPVAL                         R14 3
      188 DUPTABLE                         R15 K88 [{["name"] = "Rthro Narrow", ["avatarType"], ["iconOptions"], ["contextInfo"], ["layoutOrder"] = 1}]
      189 GETUPVAL                         R16 2
      190 GETTABLEKS                       R16 R16 K84 ["AVATAR_TYPE"]
      192 GETTABLEKS                       R16 R16 K89 ["RTHRO_SLENDER"]
      194 SETTABLEKS                       R16 R15 K79 ["avatarType"]
      196 GETUPVAL                         R16 4
      197 GETTABLEKS                       R16 R16 K90 ["RTHRO_NARROW"]
      199 SETTABLEKS                       R16 R15 K80 ["iconOptions"]
      201 GETUPVAL                         R16 2
      202 GETTABLEKS                       R16 R16 K91 ["RTHRO_SLENDER_INFO"]
      204 SETTABLEKS                       R16 R15 K81 ["contextInfo"]
      206 CALL                             R13 2 1
      207 SETTABLEKS                       R13 R12 K61 ["rthroNarrowButton"]
      209 GETUPVAL                         R13 0
      210 GETTABLEKS                       R13 R13 K0 ["createElement"]
      212 GETUPVAL                         R14 3
      213 DUPTABLE                         R15 K93 [{["name"] = "R15", ["avatarType"], ["iconOptions"], ["contextInfo"], ["layoutOrder"] = 2}]
      214 GETUPVAL                         R16 2
      215 GETTABLEKS                       R16 R16 K84 ["AVATAR_TYPE"]
      217 GETTABLEKS                       R16 R16 K92 ["R15"]
      219 SETTABLEKS                       R16 R15 K79 ["avatarType"]
      221 GETUPVAL                         R16 4
      222 GETTABLEKS                       R16 R16 K92 ["R15"]
      224 SETTABLEKS                       R16 R15 K80 ["iconOptions"]
      226 GETUPVAL                         R16 2
      227 GETTABLEKS                       R16 R16 K94 ["R15_INFO"]
      229 SETTABLEKS                       R16 R15 K81 ["contextInfo"]
      231 CALL                             R13 2 1
      232 SETTABLEKS                       R13 R12 K62 ["r15Button"]
      234 GETUPVAL                         R13 0
      235 GETTABLEKS                       R13 R13 K0 ["createElement"]
      237 GETUPVAL                         R14 3
      238 DUPTABLE                         R15 K97 [{["name"] = "Custom", ["avatarType"], ["iconOptions"], ["contextInfo"], ["layoutOrder"] = 3}]
      239 GETUPVAL                         R16 2
      240 GETTABLEKS                       R16 R16 K84 ["AVATAR_TYPE"]
      242 GETTABLEKS                       R16 R16 K98 ["CUSTOM"]
      244 SETTABLEKS                       R16 R15 K79 ["avatarType"]
      246 GETUPVAL                         R16 4
      247 GETTABLEKS                       R16 R16 K98 ["CUSTOM"]
      249 SETTABLEKS                       R16 R15 K80 ["iconOptions"]
      251 GETUPVAL                         R16 2
      252 GETTABLEKS                       R16 R16 K99 ["CUSTOM_INFO"]
      254 SETTABLEKS                       R16 R15 K81 ["contextInfo"]
      256 CALL                             R13 2 1
      257 SETTABLEKS                       R13 R12 K63 ["customButton"]
      259 CALL                             R9 3 1
      260 SETTABLEKS                       R9 R8 K29 ["buttons"]
      262 GETUPVAL                         R9 0
      263 GETTABLEKS                       R9 R9 K0 ["createElement"]
      265 LOADK                            R10 K1 ["Frame"]
      266 DUPTABLE                         R11 K100 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      267 GETIMPORT                        R12 K44 [UDim2.fromOffset]
      269 LOADN                            R13 0
      270 LOADN                            R14 307
      271 CALL                             R12 2 1
      272 SETTABLEKS                       R12 R11 K24 ["Position"]
      274 GETIMPORT                        R12 K27 [UDim2.new]
      276 LOADN                            R13 1
      277 LOADN                            R14 0
      278 LOADN                            R15 1
      279 LOADN                            R16 -307
      280 CALL                             R12 4 1
      281 SETTABLEKS                       R12 R11 K4 ["Size"]
      283 DUPTABLE                         R12 K105 [{["bottomDescriptionListLayout"], ["requirementsText"], ["infoLink"] = False}]
      284 GETUPVAL                         R13 0
      285 GETTABLEKS                       R13 R13 K0 ["createElement"]
      287 LOADK                            R14 K65 ["UIListLayout"]
      288 DUPTABLE                         R15 K107 [{"FillDirection", "HorizontalAlignment", "SortOrder"}]
      289 GETIMPORT                        R16 K109 [Enum.FillDirection.Vertical]
      291 SETTABLEKS                       R16 R15 K66 ["FillDirection"]
      293 GETIMPORT                        R16 K110 [Enum.HorizontalAlignment.Center]
      295 SETTABLEKS                       R16 R15 K106 ["HorizontalAlignment"]
      297 GETIMPORT                        R16 K76 [Enum.SortOrder.LayoutOrder]
      299 SETTABLEKS                       R16 R15 K68 ["SortOrder"]
      301 CALL                             R13 2 1
      302 SETTABLEKS                       R13 R12 K101 ["bottomDescriptionListLayout"]
      304 GETUPVAL                         R13 0
      305 GETTABLEKS                       R13 R13 K0 ["createElement"]
      307 LOADK                            R14 K32 ["TextLabel"]
      308 DUPTABLE                         R15 K111 [{["BackgroundTransparency"] = 1, ["Font"], ["LayoutOrder"] = 0, ["Size"], ["Text"], ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
      309 GETUPVAL                         R16 2
      310 GETTABLEKS                       R16 R16 K42 ["FONT"]
      312 SETTABLEKS                       R16 R15 K33 ["Font"]
      314 GETIMPORT                        R16 K44 [UDim2.fromOffset]
      316 GETUPVAL                         R17 5
      317 GETUPVAL                         R18 2
      318 GETTABLEKS                       R18 R18 K112 ["REQUIREMENTS_DESCRIPTION"]
      320 GETUPVAL                         R19 2
      321 GETTABLEKS                       R19 R19 K113 ["FONT_SIZE_SMALL"]
      323 GETUPVAL                         R20 2
      324 GETTABLEKS                       R20 R20 K42 ["FONT"]
      326 CALL                             R17 3 1
      327 GETUPVAL                         R18 2
      328 GETTABLEKS                       R18 R18 K113 ["FONT_SIZE_SMALL"]
      330 CALL                             R16 2 1
      331 SETTABLEKS                       R16 R15 K4 ["Size"]
      333 GETUPVAL                         R16 2
      334 GETTABLEKS                       R16 R16 K112 ["REQUIREMENTS_DESCRIPTION"]
      336 SETTABLEKS                       R16 R15 K35 ["Text"]
      338 GETUPVAL                         R16 2
      339 GETTABLEKS                       R16 R16 K113 ["FONT_SIZE_SMALL"]
      341 SETTABLEKS                       R16 R15 K37 ["TextSize"]
      343 GETIMPORT                        R16 K47 [Enum.TextXAlignment.Center]
      345 SETTABLEKS                       R16 R15 K38 ["TextXAlignment"]
      347 GETIMPORT                        R16 K114 [Enum.TextYAlignment.Center]
      349 SETTABLEKS                       R16 R15 K39 ["TextYAlignment"]
      351 GETUPVAL                         R16 6
      352 DUPTABLE                         R17 K117 [{"Light", "Dark"}]
      353 GETIMPORT                        R18 K120 [Color3.fromRGB]
      355 LOADN                            R19 98
      356 LOADN                            R20 98
      357 LOADN                            R21 98
      358 CALL                             R18 3 1
      359 SETTABLEKS                       R18 R17 K115 ["Light"]
      361 GETIMPORT                        R18 K120 [Color3.fromRGB]
      363 LOADN                            R19 204
      364 LOADN                            R20 204
      365 LOADN                            R21 204
      366 CALL                             R18 3 1
      367 SETTABLEKS                       R18 R17 K116 ["Dark"]
      369 CALL                             R16 1 1
      370 SETTABLEKS                       R16 R15 K40 ["TextColor3"]
      372 CALL                             R13 2 1
      373 SETTABLEKS                       R13 R12 K102 ["requirementsText"]
      375 CALL                             R9 3 1
      376 SETTABLEKS                       R9 R8 K30 ["bottomDescription"]
      378 CALL                             R5 3 1
      379 SETTABLEKS                       R5 R4 K19 ["content"]
      381 CALL                             R1 3 -1
      382 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [game]
       11 LOADK                            R3 K5 ["GuiService"]
       12 NAMECALL                         R1 R1 K6 ["GetService"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K4 [game]
       17 LOADK                            R4 K7 ["HttpRbxApiService"]
       18 NAMECALL                         R2 R2 K6 ["GetService"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Packages"]
       25 GETTABLEKS                       R4 R4 K11 ["Roact"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K9 [require]
       30 GETTABLEKS                       R5 R0 K12 ["src"]
       32 GETTABLEKS                       R5 R5 K13 ["Assets"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K9 [require]
       37 GETTABLEKS                       R6 R0 K12 ["src"]
       39 GETTABLEKS                       R6 R6 K14 ["components"]
       41 GETTABLEKS                       R6 R6 K15 ["AvatarButton"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K9 [require]
       46 GETTABLEKS                       R7 R0 K12 ["src"]
       48 GETTABLEKS                       R7 R7 K16 ["Constants"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K9 [require]
       53 GETTABLEKS                       R8 R0 K12 ["src"]
       55 GETTABLEKS                       R8 R8 K17 ["utils"]
       57 GETTABLEKS                       R8 R8 K18 ["themeConfig"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K9 [require]
       62 GETTABLEKS                       R9 R0 K12 ["src"]
       64 GETTABLEKS                       R9 R9 K17 ["utils"]
       66 GETTABLEKS                       R9 R9 K19 ["getTextWidth"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K21 [settings]
       71 CALL                             R9 0 1
       72 GETTABLEKS                       R9 R9 K22 ["Studio"]
       74 GETTABLEKS                       R10 R3 K23 ["Component"]
       76 LOADK                            R12 K24 ["AvatarPrompt"]
       77 NAMECALL                         R10 R10 K25 ["extend"]
       79 CALL                             R10 2 1
       80 DUPCLOSURE                       R11 K26 [PROTO_1]
       81 CAPTURE                          VAL R3
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R4
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R7
       88 SETTABLEKS                       R11 R10 K27 ["render"]
       90 RETURN                           R10 1
