PROTO_0:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 GETUPVAL                         R3 1
        3 NEWTABLE                         R4 8 0
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K0 ["CloseWidget"]
        8 LOADK                            R6 K1 ["rbxasset://textures/ManageCollaborators/closeWidget_dark.png"]
        9 SETTABLE                         R6 R4 R5
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K2 ["RightArrow"]
       13 LOADK                            R6 K3 ["rbxasset://textures/ManageCollaborators/arrowRight_dark.png"]
       14 SETTABLE                         R6 R4 R5
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K4 ["DownArrow"]
       18 LOADK                            R6 K5 ["rbxasset://textures/ManageCollaborators/arrowDown_dark.png"]
       19 SETTABLE                         R6 R4 R5
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K6 ["FriendIcon"]
       23 LOADK                            R6 K7 ["rbxasset://textures/ManageCollaborators/friendIcon_dark.png"]
       24 SETTABLE                         R6 R4 R5
       25 GETUPVAL                         R5 2
       26 GETTABLEKS                       R5 R5 K8 ["FooterBorder"]
       28 GETIMPORT                        R6 K11 [Color3.fromRGB]
       30 LOADN                            R7 0
       31 LOADN                            R8 0
       32 LOADN                            R9 0
       33 CALL                             R6 3 1
       34 SETTABLE                         R6 R4 R5
       35 GETUPVAL                         R5 2
       36 GETTABLEKS                       R5 R5 K12 ["Border"]
       38 GETUPVAL                         R7 3
       39 GETTABLEKS                       R7 R7 K13 ["Gray"]
       41 GETTABLEN                        R6 R7 70
       42 SETTABLE                         R6 R4 R5
       43 CALL                             R2 2 1
       44 GETUPVAL                         R3 0
       45 GETUPVAL                         R4 4
       46 NEWTABLE                         R5 8 0
       48 GETUPVAL                         R6 2
       49 GETTABLEKS                       R6 R6 K0 ["CloseWidget"]
       51 LOADK                            R7 K14 ["rbxasset://textures/ManageCollaborators/closeWidget_light.png"]
       52 SETTABLE                         R7 R5 R6
       53 GETUPVAL                         R6 2
       54 GETTABLEKS                       R6 R6 K2 ["RightArrow"]
       56 LOADK                            R7 K15 ["rbxasset://textures/ManageCollaborators/arrowRight_light.png"]
       57 SETTABLE                         R7 R5 R6
       58 GETUPVAL                         R6 2
       59 GETTABLEKS                       R6 R6 K4 ["DownArrow"]
       61 LOADK                            R7 K16 ["rbxasset://textures/ManageCollaborators/arrowDown_light.png"]
       62 SETTABLE                         R7 R5 R6
       63 GETUPVAL                         R6 2
       64 GETTABLEKS                       R6 R6 K6 ["FriendIcon"]
       66 LOADK                            R7 K17 ["rbxasset://textures/ManageCollaborators/friendIcon_light.png"]
       67 SETTABLE                         R7 R5 R6
       68 GETUPVAL                         R6 2
       69 GETTABLEKS                       R6 R6 K8 ["FooterBorder"]
       71 GETIMPORT                        R7 K11 [Color3.fromRGB]
       73 LOADN                            R8 244
       74 LOADN                            R9 244
       75 LOADN                            R10 244
       76 CALL                             R7 3 1
       77 SETTABLE                         R7 R5 R6
       78 GETUPVAL                         R6 2
       79 GETTABLEKS                       R6 R6 K18 ["Dropdown"]
       81 GETIMPORT                        R7 K11 [Color3.fromRGB]
       83 LOADN                            R8 228
       84 LOADN                            R9 238
       85 LOADN                            R10 254
       86 CALL                             R7 3 1
       87 SETTABLE                         R7 R5 R6
       88 GETUPVAL                         R6 2
       89 GETTABLEKS                       R6 R6 K12 ["Border"]
       91 GETUPVAL                         R8 3
       92 GETTABLEKS                       R8 R8 K13 ["Gray"]
       94 GETTABLEN                        R7 R8 40
       95 SETTABLE                         R7 R5 R6
       96 CALL                             R3 2 1
       97 JUMPIFNOT                        R0 ; [+8]
       98 GETUPVAL                         R4 5
       99 GETTABLEKS                       R4 R4 K19 ["mock"]
      101 MOVE                             R5 R2
      102 MOVE                             R6 R3
      103 CALL                             R4 2 1
      104 MOVE                             R1 R4
      105 JUMP                             ; [+7]
      106 GETUPVAL                         R4 5
      107 GETTABLEKS                       R4 R4 K20 ["new"]
      109 MOVE                             R5 R2
      110 MOVE                             R6 R3
      111 CALL                             R4 2 1
      112 MOVE                             R1 R4
      113 GETUPVAL                         R6 6
      114 NAMECALL                         R4 R1 K21 ["extend"]
      116 CALL                             R4 2 -1
      117 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Framework"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K7 ["Style"]
       18 GETTABLEKS                       R3 R2 K8 ["getRawComponentStyle"]
       20 GETIMPORT                        R4 K4 [require]
       22 GETTABLEKS                       R5 R0 K5 ["Packages"]
       24 GETTABLEKS                       R5 R5 K9 ["Cryo"]
       26 CALL                             R4 1 1
       27 GETTABLEKS                       R5 R1 K10 ["UIData"]
       29 GETTABLEKS                       R6 R2 K11 ["ComponentSymbols"]
       31 GETIMPORT                        R7 K4 [require]
       33 GETTABLEKS                       R8 R5 K12 ["ExpandablePane"]
       35 GETTABLEKS                       R8 R8 K13 ["style"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R8 R7 K14 ["&Default"]
       40 GETTABLEKS                       R9 R7 K15 ["Header"]
       42 GETIMPORT                        R10 K4 [require]
       44 GETTABLEKS                       R11 R5 K16 ["Button"]
       46 GETTABLEKS                       R11 R11 K13 ["style"]
       48 CALL                             R10 1 1
       49 GETTABLEKS                       R11 R10 K17 ["&RoundPrimary"]
       51 GETTABLEKS                       R12 R10 K18 ["&Round"]
       53 GETTABLEKS                       R13 R1 K7 ["Style"]
       55 GETTABLEKS                       R14 R13 K19 ["Themes"]
       57 GETTABLEKS                       R14 R14 K20 ["BaseTheme"]
       59 GETTABLEKS                       R15 R13 K19 ["Themes"]
       61 GETTABLEKS                       R15 R15 K21 ["StudioTheme"]
       63 GETTABLEKS                       R16 R13 K19 ["Themes"]
       65 GETTABLEKS                       R16 R16 K22 ["DarkTheme"]
       67 GETTABLEKS                       R17 R13 K19 ["Themes"]
       69 GETTABLEKS                       R17 R17 K23 ["LightTheme"]
       71 GETTABLEKS                       R18 R13 K24 ["StyleKey"]
       73 GETTABLEKS                       R19 R13 K25 ["ColorSystem"]
       75 GETTABLEKS                       R20 R1 K26 ["Dash"]
       77 GETTABLEKS                       R21 R20 K27 ["join"]
       79 GETIMPORT                        R22 K29 [game]
       81 LOADK                            R24 K30 ["Collab8818_ShowSearchItemDisplayName"]
       82 NAMECALL                         R22 R22 K31 ["GetFastFlag"]
       84 CALL                             R22 2 1
       85 GETIMPORT                        R23 K29 [game]
       87 LOADK                            R25 K32 ["Collab9031_ManageCollaboratorsEarlyFoundationMigration1"]
       88 NAMECALL                         R23 R23 K31 ["GetFastFlag"]
       90 CALL                             R23 2 1
       91 GETIMPORT                        R24 K29 [game]
       93 LOADK                            R26 K33 ["UpsellCollabSafety2"]
       94 NAMECALL                         R24 R24 K31 ["GetFastFlag"]
       96 CALL                             R24 2 1
       97 GETIMPORT                        R25 K29 [game]
       99 LOADK                            R27 K34 ["ManageCollabFilterWidgetSpacingFix"]
      100 NAMECALL                         R25 R25 K31 ["GetFastFlag"]
      102 CALL                             R25 2 1
      103 GETIMPORT                        R26 K29 [game]
      105 LOADK                            R28 K35 ["ManageCollabSearchFilterHorizontalAlignFix"]
      106 NAMECALL                         R26 R26 K31 ["GetFastFlag"]
      108 CALL                             R26 2 1
      109 GETIMPORT                        R27 K29 [game]
      111 LOADK                            R29 K36 ["ORGS272_GroupGameEarlyTesters"]
      112 NAMECALL                         R27 R27 K31 ["GetFastFlag"]
      114 CALL                             R27 2 1
      115 JUMPIFNOT                        R23 ; [+3]
      116 GETIMPORT                        R28 K40 [Enum.Font.BuilderSans]
      118 JUMP                             ; [+2]
      119 GETIMPORT                        R28 K42 [Enum.Font.SourceSans]
      121 JUMPIFNOT                        R23 ; [+3]
      122 GETIMPORT                        R29 K44 [Enum.Font.BuilderSansMedium]
      124 JUMP                             ; [+2]
      125 GETIMPORT                        R29 K46 [Enum.Font.SourceSansSemibold]
      127 NEWTABLE                         R30 32 0
      129 GETTABLEKS                       R31 R6 K12 ["ExpandablePane"]
      131 MOVE                             R32 R21
      132 GETTABLEKS                       R34 R6 K12 ["ExpandablePane"]
      134 GETTABLE                         R33 R14 R34
      135 NEWTABLE                         R34 1 0
      137 MOVE                             R35 R21
      138 MOVE                             R36 R8
      139 DUPTABLE                         R37 K47 [{"Header"}]
      140 MOVE                             R38 R21
      141 MOVE                             R39 R9
      142 DUPTABLE                         R40 K52 [{["Arrow"], ["HorizontalAlignment"], ["Padding"] = 0}]
      143 DUPTABLE                         R41 K54 [{"Size"}]
      144 GETIMPORT                        R42 K57 [UDim2.fromOffset]
      146 LOADN                            R43 0
      147 LOADN                            R44 0
      148 CALL                             R42 2 1
      149 SETTABLEKS                       R42 R41 K53 ["Size"]
      151 SETTABLEKS                       R41 R40 K48 ["Arrow"]
      153 GETIMPORT                        R41 K59 [Enum.HorizontalAlignment.Right]
      155 SETTABLEKS                       R41 R40 K49 ["HorizontalAlignment"]
      157 CALL                             R38 2 1
      158 SETTABLEKS                       R38 R37 K15 ["Header"]
      160 CALL                             R35 2 1
      161 SETTABLEKS                       R35 R34 K60 ["&Arrowless"]
      163 CALL                             R32 2 1
      164 SETTABLE                         R32 R30 R31
      165 GETTABLEKS                       R31 R6 K61 ["SelectInput"]
      167 MOVE                             R32 R21
      168 GETTABLEKS                       R34 R6 K61 ["SelectInput"]
      170 GETTABLE                         R33 R14 R34
      171 NEWTABLE                         R34 2 0
      173 MOVE                             R35 R21
      174 MOVE                             R36 R8
      175 DUPTABLE                         R37 K63 [{"PlaceholderTextColor"}]
      176 GETTABLEKS                       R38 R18 K64 ["TitlebarText"]
      178 SETTABLEKS                       R38 R37 K62 ["PlaceholderTextColor"]
      180 CALL                             R35 2 1
      181 SETTABLEKS                       R35 R34 K65 ["&Editable"]
      183 MOVE                             R35 R21
      184 MOVE                             R36 R8
      185 DUPTABLE                         R37 K63 [{"PlaceholderTextColor"}]
      186 GETTABLEKS                       R38 R18 K66 ["DimmedText"]
      188 SETTABLEKS                       R38 R37 K62 ["PlaceholderTextColor"]
      190 CALL                             R35 2 1
      191 SETTABLEKS                       R35 R34 K67 ["&NonEditable"]
      193 CALL                             R32 2 1
      194 SETTABLE                         R32 R30 R31
      195 GETTABLEKS                       R31 R6 K16 ["Button"]
      197 MOVE                             R32 R21
      198 GETTABLEKS                       R34 R6 K16 ["Button"]
      200 GETTABLE                         R33 R14 R34
      201 NEWTABLE                         R34 4 0
      203 MOVE                             R35 R21
      204 MOVE                             R36 R11
      205 DUPTABLE                         R37 K70 [{["Font"], ["TextSize"] = 24}]
      206 SETTABLEKS                       R28 R37 K38 ["Font"]
      208 CALL                             R35 2 1
      209 SETTABLEKS                       R35 R34 K71 ["&Active"]
      211 MOVE                             R35 R21
      212 MOVE                             R36 R11
      213 DUPTABLE                         R37 K70 [{["Font"], ["TextSize"] = 24}]
      214 SETTABLEKS                       R28 R37 K38 ["Font"]
      216 CALL                             R35 2 1
      217 SETTABLEKS                       R35 R34 K72 ["&Passive"]
      219 MOVE                             R35 R21
      220 MOVE                             R36 R12
      221 DUPTABLE                         R37 K70 [{["Font"], ["TextSize"] = 24}]
      222 SETTABLEKS                       R28 R37 K38 ["Font"]
      224 CALL                             R35 2 1
      225 SETTABLEKS                       R35 R34 K73 ["&Cancel"]
      227 MOVE                             R35 R21
      228 MOVE                             R36 R12
      229 DUPTABLE                         R37 K76 [{["Font"], ["TextSize"] = 22, ["border"]}]
      230 SETTABLEKS                       R28 R37 K38 ["Font"]
      232 GETTABLEKS                       R38 R18 K77 ["Border"]
      234 SETTABLEKS                       R38 R37 K75 ["border"]
      236 CALL                             R35 2 1
      237 SETTABLEKS                       R35 R34 K78 ["&Pill"]
      239 CALL                             R32 2 1
      240 SETTABLE                         R32 R30 R31
      241 GETTABLEKS                       R31 R6 K79 ["StyledDialog"]
      243 GETTABLEKS                       R32 R4 K80 ["Dictionary"]
      245 GETTABLEKS                       R32 R32 K27 ["join"]
      247 MOVE                             R33 R3
      248 LOADK                            R34 K79 ["StyledDialog"]
      249 CALL                             R33 1 1
      250 NEWTABLE                         R34 1 0
      252 DUPTABLE                         R35 K84 [{["Font"], ["ButtonPadding"] = 24, ["ContentPadding"] = 0, ["ButtonHorizontalAlignment"]}]
      253 GETIMPORT                        R36 K42 [Enum.Font.SourceSans]
      255 SETTABLEKS                       R36 R35 K38 ["Font"]
      257 GETIMPORT                        R36 K86 [Enum.HorizontalAlignment.Center]
      259 SETTABLEKS                       R36 R35 K83 ["ButtonHorizontalAlignment"]
      261 SETTABLEKS                       R35 R34 K87 ["&CancelDialog"]
      263 CALL                             R32 2 1
      264 SETTABLE                         R32 R30 R31
      265 GETTABLEKS                       R31 R6 K88 ["DropdownMenu"]
      267 GETTABLEKS                       R32 R4 K80 ["Dictionary"]
      269 GETTABLEKS                       R32 R32 K27 ["join"]
      271 MOVE                             R33 R3
      272 LOADK                            R34 K88 ["DropdownMenu"]
      273 CALL                             R33 1 1
      274 NEWTABLE                         R34 1 0
      276 DUPTABLE                         R35 K91 [{"Offset", "BackgroundColor"}]
      277 GETIMPORT                        R36 K94 [Vector2.new]
      279 LOADN                            R37 -12
      280 LOADN                            R38 0
      281 CALL                             R36 2 1
      282 SETTABLEKS                       R36 R35 K89 ["Offset"]
      284 JUMPIFNOT                        R22 ; [+3]
      285 GETTABLEKS                       R36 R18 K95 ["MainBackground"]
      287 JUMP                             ; [+1]
      288 LOADNIL                          R36
      289 SETTABLEKS                       R36 R35 K90 ["BackgroundColor"]
      291 SETTABLEKS                       R35 R34 K96 ["&Search"]
      293 CALL                             R32 2 1
      294 SETTABLE                         R32 R30 R31
      295 GETTABLEKS                       R31 R18 K95 ["MainBackground"]
      297 SETTABLEKS                       R31 R30 K97 ["backgroundColor"]
      299 DUPTABLE                         R31 K101 [{"Subtitle", "Normal", "Subtext"}]
      300 DUPTABLE                         R32 K103 [{["Font"], ["TextSize"] = 22, ["TextColor3"]}]
      301 SETTABLEKS                       R28 R32 K38 ["Font"]
      303 GETTABLEKS                       R33 R18 K104 ["SubText"]
      305 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      307 SETTABLEKS                       R32 R31 K98 ["Subtitle"]
      309 DUPTABLE                         R32 K106 [{["Font"], ["TextSize"] = 20, ["TextColor3"]}]
      310 SETTABLEKS                       R28 R32 K38 ["Font"]
      312 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      314 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      316 SETTABLEKS                       R32 R31 K99 ["Normal"]
      318 DUPTABLE                         R32 K108 [{["Font"], ["TextSize"] = 16, ["TextColor3"]}]
      319 SETTABLEKS                       R28 R32 K38 ["Font"]
      321 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      323 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      325 SETTABLEKS                       R32 R31 K100 ["Subtext"]
      327 SETTABLEKS                       R31 R30 K109 ["fontStyle"]
      329 DUPTABLE                         R31 K113 [{["padding"] = 10, ["edgePadding"]}]
      330 JUMPIFNOT                        R23 ; [+2]
      331 LOADN                            R32 20
      332 JUMP                             ; [+1]
      333 LOADN                            R32 67
      334 SETTABLEKS                       R32 R31 K112 ["edgePadding"]
      336 SETTABLEKS                       R31 R30 K114 ["buttonBar"]
      338 DUPTABLE                         R31 K117 [{"TitleText", "DescriptionText"}]
      339 DUPTABLE                         R32 K103 [{["Font"], ["TextSize"] = 22, ["TextColor3"]}]
      340 SETTABLEKS                       R29 R32 K38 ["Font"]
      342 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      344 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      346 SETTABLEKS                       R32 R31 K115 ["TitleText"]
      348 DUPTABLE                         R32 K119 [{["Font"], ["TextSize"] = 18, ["TextColor3"]}]
      349 SETTABLEKS                       R28 R32 K38 ["Font"]
      351 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      353 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      355 SETTABLEKS                       R32 R31 K116 ["DescriptionText"]
      357 SETTABLEKS                       R31 R30 K120 ["confirmTcDialog"]
      359 DUPTABLE                         R31 K123 [{"Text", "Size", "Position"}]
      360 DUPTABLE                         R32 K124 [{["Font"], ["TextSize"] = 24, ["TextColor3"]}]
      361 GETIMPORT                        R33 K42 [Enum.Font.SourceSans]
      363 SETTABLEKS                       R33 R32 K38 ["Font"]
      365 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      367 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      369 SETTABLEKS                       R32 R31 K121 ["Text"]
      371 GETIMPORT                        R32 K94 [Vector2.new]
      373 LOADN                            R33 343
      374 LOADN                            R34 65
      375 CALL                             R32 2 1
      376 SETTABLEKS                       R32 R31 K53 ["Size"]
      378 GETIMPORT                        R32 K125 [UDim2.new]
      380 LOADK                            R33 K126 [0.5]
      381 LOADN                            R34 0
      382 LOADK                            R35 K126 [0.5]
      383 LOADN                            R36 10
      384 CALL                             R32 4 1
      385 SETTABLEKS                       R32 R31 K122 ["Position"]
      387 SETTABLEKS                       R31 R30 K127 ["cancelDialog"]
      389 DUPTABLE                         R31 K129 [{"Text", "publishButton"}]
      390 DUPTABLE                         R32 K132 [{["Font"], ["TextSize"] = 20, ["TextColor3"], ["YOffset"] = 70}]
      391 SETTABLEKS                       R28 R32 K38 ["Font"]
      393 GETTABLEKS                       R33 R18 K133 ["MainText"]
      395 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      397 SETTABLEKS                       R32 R31 K121 ["Text"]
      399 DUPTABLE                         R32 K140 [{["offset"] = 125, ["paddingX"] = 75, ["paddingY"] = 15}]
      400 SETTABLEKS                       R32 R31 K128 ["publishButton"]
      402 SETTABLEKS                       R31 R30 K141 ["saveToRobloxView"]
      404 DUPTABLE                         R31 K142 [{"Padding"}]
      405 JUMPIFNOT                        R23 ; [+2]
      406 LOADN                            R32 0
      407 JUMP                             ; [+1]
      408 LOADN                            R32 2
      409 SETTABLEKS                       R32 R31 K50 ["Padding"]
      411 SETTABLEKS                       R31 R30 K143 ["permissionsView"]
      413 DUPTABLE                         R31 K148 [{["bannerPaddingTop"], ["counterHeight"] = 24, ["emptyStateHeight"] = 320}]
      414 GETIMPORT                        R32 K150 [UDim.new]
      416 LOADN                            R33 0
      417 LOADN                            R34 8
      418 CALL                             R32 2 1
      419 SETTABLEKS                       R32 R31 K144 ["bannerPaddingTop"]
      421 SETTABLEKS                       R31 R30 K151 ["audienceTabs"]
      423 DUPTABLE                         R31 K153 [{"hover"}]
      424 GETTABLEKS                       R32 R18 K154 ["MenuEntryHover"]
      426 SETTABLEKS                       R32 R31 K152 ["hover"]
      428 SETTABLEKS                       R31 R30 K155 ["menuEntry"]
      430 DUPTABLE                         R31 K159 [{"paddingTop", "paddingHorizontal", "ageWarning"}]
      431 JUMPIFNOT                        R23 ; [+6]
      432 GETIMPORT                        R32 K150 [UDim.new]
      434 LOADN                            R33 0
      435 LOADN                            R34 5
      436 CALL                             R32 2 1
      437 JUMP                             ; [+5]
      438 GETIMPORT                        R32 K150 [UDim.new]
      440 LOADN                            R33 0
      441 LOADN                            R34 32
      442 CALL                             R32 2 1
      443 SETTABLEKS                       R32 R31 K156 ["paddingTop"]
      445 JUMPIFNOT                        R23 ; [+6]
      446 GETIMPORT                        R32 K150 [UDim.new]
      448 LOADN                            R33 0
      449 LOADN                            R34 15
      450 CALL                             R32 2 1
      451 JUMP                             ; [+5]
      452 GETIMPORT                        R32 K150 [UDim.new]
      454 LOADN                            R33 0
      455 LOADN                            R34 67
      456 CALL                             R32 2 1
      457 SETTABLEKS                       R32 R31 K157 ["paddingHorizontal"]
      459 DUPTABLE                         R32 K161 [{["fontStyle"], ["Height"] = 15}]
      460 DUPTABLE                         R33 K108 [{["Font"], ["TextSize"] = 16, ["TextColor3"]}]
      461 SETTABLEKS                       R28 R33 K38 ["Font"]
      463 GETTABLEKS                       R34 R18 K133 ["MainText"]
      465 SETTABLEKS                       R34 R33 K102 ["TextColor3"]
      467 SETTABLEKS                       R33 R32 K109 ["fontStyle"]
      469 SETTABLEKS                       R32 R31 K158 ["ageWarning"]
      471 SETTABLEKS                       R31 R30 K162 ["searchWidget"]
      473 DUPTABLE                         R31 K192 [{["border"], ["borderHover"], ["borderSelected"], ["borderError"], ["placeholderText"], ["backgroundColor"], ["collabTypeTextPosition"], ["friendsAccessTextPosition"], ["searchIcon"], ["friendIcon"], ["clearButton"], ["headerHeight"] = 25, ["itemHeight"] = 75, ["ribbonWidth"] = 5, ["thumbnailSize"] = 48, ["thumbnailPaddingLeft"] = 40, ["renderItemTextPadding"] = 19, ["searchBarHeight"] = 40, ["clearButtonIconSize"] = 32, ["textPadding"] = 16, ["nameLabelWidth"] = 460, ["nameHeight"] = 55, ["dropDown"]}]
      474 GETTABLEKS                       R32 R18 K77 ["Border"]
      476 SETTABLEKS                       R32 R31 K75 ["border"]
      478 GETTABLEKS                       R32 R18 K193 ["DialogMainButton"]
      480 SETTABLEKS                       R32 R31 K163 ["borderHover"]
      482 GETTABLEKS                       R32 R18 K193 ["DialogMainButton"]
      484 SETTABLEKS                       R32 R31 K164 ["borderSelected"]
      486 GETIMPORT                        R32 K196 [Color3.fromRGB]
      488 LOADN                            R33 223
      489 LOADN                            R34 40
      490 LOADN                            R35 31
      491 CALL                             R32 3 1
      492 SETTABLEKS                       R32 R31 K165 ["borderError"]
      494 GETTABLEKS                       R32 R18 K66 ["DimmedText"]
      496 SETTABLEKS                       R32 R31 K166 ["placeholderText"]
      498 GETTABLEKS                       R32 R18 K197 ["SubBackground2"]
      500 SETTABLEKS                       R32 R31 K97 ["backgroundColor"]
      502 GETIMPORT                        R32 K57 [UDim2.fromOffset]
      504 LOADN                            R33 26
      505 LOADN                            R34 14
      506 CALL                             R32 2 1
      507 SETTABLEKS                       R32 R31 K167 ["collabTypeTextPosition"]
      509 GETIMPORT                        R32 K125 [UDim2.new]
      511 LOADN                            R33 1
      512 LOADN                            R34 -28
      513 LOADN                            R35 0
      514 LOADN                            R36 14
      515 CALL                             R32 4 1
      516 SETTABLEKS                       R32 R31 K168 ["friendsAccessTextPosition"]
      518 GETTABLEKS                       R32 R18 K104 ["SubText"]
      520 SETTABLEKS                       R32 R31 K169 ["searchIcon"]
      522 DUPTABLE                         R32 K206 [{["Image"], ["LabelWidth"] = 20, ["LabelHeight"] = 13, ["FrameWidth"] = 37, ["Width"] = 17, ["Height"] = 10}]
      523 GETTABLEKS                       R33 R18 K207 ["FriendIcon"]
      525 SETTABLEKS                       R33 R32 K198 ["Image"]
      527 SETTABLEKS                       R32 R31 K170 ["friendIcon"]
      529 DUPTABLE                         R32 K210 [{"imageSelected", "image"}]
      530 GETTABLEKS                       R33 R18 K104 ["SubText"]
      532 SETTABLEKS                       R33 R32 K208 ["imageSelected"]
      534 GETTABLEKS                       R33 R18 K104 ["SubText"]
      536 SETTABLEKS                       R33 R32 K209 ["image"]
      538 SETTABLEKS                       R32 R31 K171 ["clearButton"]
      540 DUPTABLE                         R32 K221 [{["collaboratorTypeText"], ["backgroundColor"], ["itemText"], ["headerText"], ["hovered"], ["item"], ["selected"], ["maxHeight"] = 425, ["eligibilityLabelWidth"] = 100}]
      541 DUPTABLE                         R33 K108 [{["Font"], ["TextSize"] = 16, ["TextColor3"]}]
      542 SETTABLEKS                       R28 R33 K38 ["Font"]
      544 GETTABLEKS                       R34 R18 K133 ["MainText"]
      546 SETTABLEKS                       R34 R33 K102 ["TextColor3"]
      548 SETTABLEKS                       R33 R32 K211 ["collaboratorTypeText"]
      550 GETTABLEKS                       R33 R18 K222 ["InputFieldBackground"]
      552 SETTABLEKS                       R33 R32 K97 ["backgroundColor"]
      554 GETTABLEKS                       R33 R18 K133 ["MainText"]
      556 SETTABLEKS                       R33 R32 K212 ["itemText"]
      558 GETTABLEKS                       R33 R18 K104 ["SubText"]
      560 SETTABLEKS                       R33 R32 K213 ["headerText"]
      562 DUPTABLE                         R33 K223 [{"backgroundColor", "itemText"}]
      563 GETTABLEKS                       R34 R18 K224 ["Dropdown"]
      565 SETTABLEKS                       R34 R33 K97 ["backgroundColor"]
      567 GETTABLEKS                       R34 R18 K133 ["MainText"]
      569 SETTABLEKS                       R34 R33 K212 ["itemText"]
      571 SETTABLEKS                       R33 R32 K214 ["hovered"]
      573 DUPTABLE                         R33 K226 [{["offset"] = 2}]
      574 SETTABLEKS                       R33 R32 K215 ["item"]
      576 DUPTABLE                         R33 K227 [{"backgroundColor"}]
      577 GETTABLEKS                       R34 R18 K228 ["ButtonHover"]
      579 SETTABLEKS                       R34 R33 K97 ["backgroundColor"]
      581 SETTABLEKS                       R33 R32 K216 ["selected"]
      583 SETTABLEKS                       R32 R31 K191 ["dropDown"]
      585 SETTABLEKS                       R31 R30 K229 ["searchBar"]
      587 DUPTABLE                         R31 K234 [{["loadingImage"] = "rbxasset://textures/StudioSharedUI/default_group.png", ["loadFailureImage"] = "rbxasset://textures/GameSettings/ModeratedAsset.jpg"}]
      588 SETTABLEKS                       R31 R30 K235 ["groupThumbnail"]
      590 DUPTABLE                         R31 K240 [{["background"], ["maskImage"] = "rbxasset://textures/StudioSharedUI/avatarMask.png", ["loadingImage"] = "rbxasset://textures/StudioSharedUI/default_user.png", ["loadFailureImage"] = "rbxasset://textures/GameSettings/ModeratedAsset.jpg"}]
      591 GETTABLEKS                       R32 R18 K241 ["TableItem"]
      593 SETTABLEKS                       R32 R31 K236 ["background"]
      595 SETTABLEKS                       R31 R30 K242 ["subjectThumbnail"]
      597 DUPTABLE                         R31 K244 [{["Image"] = "rbxasset://textures/ManageCollaborators/OrgRoleIcon_mask.png"}]
      598 SETTABLEKS                       R31 R30 K245 ["orgRoleThumbnail"]
      600 DUPTABLE                         R31 K248 [{["button"], ["padding"] = 10, ["width"]}]
      601 DUPTABLE                         R32 K251 [{["height"] = 50}]
      602 SETTABLEKS                       R32 R31 K246 ["button"]
      604 JUMPIFNOT                        R23 ; [+2]
      605 LOADN                            R32 210
      606 JUMP                             ; [+1]
      607 LOADN                            R32 264
      608 SETTABLEKS                       R32 R31 K247 ["width"]
      610 SETTABLEKS                       R31 R30 K252 ["selectInput"]
      612 DUPTABLE                         R31 K257 [{["yPadding"], ["xPadding"] = 25, ["yPaddingNonOwner"] = 35}]
      613 JUMPIFNOT                        R23 ; [+2]
      614 LOADN                            R32 20
      615 JUMP                             ; [+1]
      616 LOADN                            R32 47
      617 SETTABLEKS                       R32 R31 K253 ["yPadding"]
      619 SETTABLEKS                       R31 R30 K258 ["scrollingFrame"]
      621 DUPTABLE                         R31 K263 [{["boxHeight"] = 45, ["textStyle"], ["InnerTextPosition"]}]
      622 DUPTABLE                         R32 K108 [{["Font"], ["TextSize"] = 16, ["TextColor3"]}]
      623 SETTABLEKS                       R28 R32 K38 ["Font"]
      625 GETTABLEKS                       R33 R18 K64 ["TitlebarText"]
      627 SETTABLEKS                       R33 R32 K102 ["TextColor3"]
      629 SETTABLEKS                       R32 R31 K261 ["textStyle"]
      631 GETIMPORT                        R32 K125 [UDim2.new]
      633 LOADN                            R33 0
      634 LOADN                            R34 67
      635 LOADK                            R35 K126 [0.5]
      636 LOADN                            R36 0
      637 CALL                             R32 4 1
      638 SETTABLEKS                       R32 R31 K262 ["InnerTextPosition"]
      640 SETTABLEKS                       R31 R30 K264 ["saveMessage"]
      642 DUPTABLE                         R31 K267 [{"height", "paddingTop", "paddingLeft", "paddingRight"}]
      643 JUMPIFNOT                        R23 ; [+2]
      644 LOADN                            R32 50
      645 JUMP                             ; [+1]
      646 LOADN                            R32 98
      647 SETTABLEKS                       R32 R31 K249 ["height"]
      649 JUMPIFNOT                        R23 ; [+6]
      650 GETIMPORT                        R32 K150 [UDim.new]
      652 LOADN                            R33 0
      653 LOADN                            R34 20
      654 CALL                             R32 2 1
      655 JUMP                             ; [+5]
      656 GETIMPORT                        R32 K150 [UDim.new]
      658 LOADN                            R33 0
      659 LOADN                            R34 26
      660 CALL                             R32 2 1
      661 SETTABLEKS                       R32 R31 K156 ["paddingTop"]
      663 GETIMPORT                        R32 K150 [UDim.new]
      665 LOADN                            R33 0
      666 LOADN                            R34 67
      667 CALL                             R32 2 1
      668 SETTABLEKS                       R32 R31 K265 ["paddingLeft"]
      670 JUMPIFNOT                        R23 ; [+6]
      671 GETIMPORT                        R32 K150 [UDim.new]
      673 LOADN                            R33 0
      674 LOADN                            R34 22
      675 CALL                             R32 2 1
      676 JUMP                             ; [+5]
      677 GETIMPORT                        R32 K150 [UDim.new]
      679 LOADN                            R33 0
      680 LOADN                            R34 75
      681 CALL                             R32 2 1
      682 SETTABLEKS                       R32 R31 K266 ["paddingRight"]
      684 SETTABLEKS                       R31 R30 K268 ["header"]
      686 DUPTABLE                         R31 K272 [{["font"], ["textSize"] = 40, ["textColor3"]}]
      687 SETTABLEKS                       R28 R31 K269 ["font"]
      689 GETTABLEKS                       R32 R18 K64 ["TitlebarText"]
      691 SETTABLEKS                       R32 R31 K271 ["textColor3"]
      693 SETTABLEKS                       R31 R30 K273 ["title"]
      695 DUPTABLE                         R31 K278 [{["height"], ["gradientSize"] = 3, ["gradientTransparency"] = 0.9, ["border"]}]
      696 JUMPIFNOT                        R23 ; [+2]
      697 LOADN                            R32 60
      698 JUMP                             ; [+1]
      699 LOADN                            R32 65
      700 SETTABLEKS                       R32 R31 K249 ["height"]
      702 JUMPIFNOT                        R23 ; [+3]
      703 GETTABLEKS                       R32 R18 K77 ["Border"]
      705 JUMP                             ; [+2]
      706 GETTABLEKS                       R32 R18 K279 ["FooterBorder"]
      708 SETTABLEKS                       R32 R31 K75 ["border"]
      710 SETTABLEKS                       R31 R30 K280 ["footer"]
      712 DUPTABLE                         R31 K283 [{"paddingHorizontal", "paddingTop", "size", "pills"}]
      713 JUMPIFNOT                        R23 ; [+13]
      714 JUMPIFNOT                        R26 ; [+6]
      715 GETIMPORT                        R32 K150 [UDim.new]
      717 LOADN                            R33 0
      718 LOADN                            R34 15
      719 CALL                             R32 2 1
      720 JUMP                             ; [+11]
      721 GETIMPORT                        R32 K150 [UDim.new]
      723 LOADN                            R33 0
      724 LOADN                            R34 20
      725 CALL                             R32 2 1
      726 JUMP                             ; [+5]
      727 GETIMPORT                        R32 K150 [UDim.new]
      729 LOADN                            R33 0
      730 LOADN                            R34 67
      731 CALL                             R32 2 1
      732 SETTABLEKS                       R32 R31 K157 ["paddingHorizontal"]
      734 JUMPIFNOT                        R27 ; [+6]
      735 GETIMPORT                        R32 K150 [UDim.new]
      737 LOADN                            R33 0
      738 LOADN                            R34 20
      739 CALL                             R32 2 1
      740 JUMP                             ; [+9]
      741 JUMPIFNOT                        R24 ; [+7]
      742 JUMPIFNOT                        R25 ; [+6]
      743 GETIMPORT                        R32 K150 [UDim.new]
      745 LOADN                            R33 0
      746 LOADN                            R34 12
      747 CALL                             R32 2 1
      748 JUMP                             ; [+1]
      749 LOADNIL                          R32
      750 SETTABLEKS                       R32 R31 K156 ["paddingTop"]
      752 GETIMPORT                        R32 K125 [UDim2.new]
      754 LOADN                            R33 1
      755 LOADN                            R34 0
      756 LOADN                            R35 0
      757 JUMPIFNOT                        R27 ; [+2]
      758 LOADN                            R36 50
      759 JUMP                             ; [+5]
      760 JUMPIFNOT                        R24 ; [+3]
      761 JUMPIFNOT                        R25 ; [+2]
      762 LOADN                            R36 42
      763 JUMP                             ; [+1]
      764 LOADN                            R36 30
      765 CALL                             R32 4 1
      766 SETTABLEKS                       R32 R31 K281 ["size"]
      768 DUPTABLE                         R32 K284 [{"paddingHorizontal", "size"}]
      769 GETIMPORT                        R33 K150 [UDim.new]
      771 LOADN                            R34 0
      772 LOADN                            R35 8
      773 CALL                             R33 2 1
      774 SETTABLEKS                       R33 R32 K157 ["paddingHorizontal"]
      776 GETIMPORT                        R33 K125 [UDim2.new]
      778 LOADN                            R34 0
      779 LOADN                            R35 100
      780 LOADN                            R36 1
      781 LOADN                            R37 0
      782 CALL                             R33 4 1
      783 SETTABLEKS                       R33 R32 K281 ["size"]
      785 SETTABLEKS                       R32 R31 K282 ["pills"]
      787 SETTABLEKS                       R31 R30 K285 ["collaboratorFilter"]
      789 DUPTABLE                         R31 K297 [{["FadeTransparency"] = 0.75, ["groupCollaboratorItem"], ["deleteButton"], ["permissionEditor"], ["collaboratorName"], ["collaboratorSubText"], ["ownerLabel"], ["iconContainerSize"] = 40, ["nonRolesetFrame"], ["rolesetFrame"]}]
      790 DUPTABLE                         R32 K303 [{["ExpandTextSize"] = 14, ["size"], ["collaboratorItemOffset"] = 16, ["expandablePaneSize"], ["headerComponent"]}]
      791 JUMPIFNOT                        R23 ; [+6]
      792 GETIMPORT                        R33 K57 [UDim2.fromOffset]
      794 LOADN                            R34 750
      795 LOADN                            R35 60
      796 CALL                             R33 2 1
      797 JUMP                             ; [+5]
      798 GETIMPORT                        R33 K57 [UDim2.fromOffset]
      800 LOADN                            R34 665
      801 LOADN                            R35 74
      802 CALL                             R33 2 1
      803 SETTABLEKS                       R33 R32 K281 ["size"]
      805 GETIMPORT                        R33 K125 [UDim2.new]
      807 LOADN                            R34 1
      808 LOADN                            R35 0
      809 LOADN                            R36 0
      810 LOADN                            R37 34
      811 CALL                             R33 4 1
      812 SETTABLEKS                       R33 R32 K301 ["expandablePaneSize"]
      814 DUPTABLE                         R33 K306 [{"size", "arrowLabel", "textLabel"}]
      815 GETIMPORT                        R34 K57 [UDim2.fromOffset]
      817 LOADN                            R35 608
      818 LOADN                            R36 34
      819 CALL                             R34 2 1
      820 SETTABLEKS                       R34 R33 K281 ["size"]
      822 DUPTABLE                         R34 K308 [{"position", "size"}]
      823 GETIMPORT                        R35 K125 [UDim2.new]
      825 LOADN                            R36 0
      826 LOADN                            R37 42
      827 LOADK                            R38 K126 [0.5]
      828 LOADN                            R39 0
      829 CALL                             R35 4 1
      830 SETTABLEKS                       R35 R34 K307 ["position"]
      832 GETIMPORT                        R35 K57 [UDim2.fromOffset]
      834 LOADN                            R36 17
      835 LOADN                            R37 17
      836 CALL                             R35 2 1
      837 SETTABLEKS                       R35 R34 K281 ["size"]
      839 SETTABLEKS                       R34 R33 K304 ["arrowLabel"]
      841 DUPTABLE                         R34 K309 [{"position"}]
      842 GETIMPORT                        R35 K125 [UDim2.new]
      844 LOADN                            R36 0
      845 LOADN                            R37 60
      846 LOADK                            R38 K126 [0.5]
      847 LOADN                            R39 0
      848 CALL                             R35 4 1
      849 SETTABLEKS                       R35 R34 K307 ["position"]
      851 SETTABLEKS                       R34 R33 K305 ["textLabel"]
      853 SETTABLEKS                       R33 R32 K302 ["headerComponent"]
      855 SETTABLEKS                       R32 R31 K288 ["groupCollaboratorItem"]
      857 DUPTABLE                         R32 K312 [{["size"] = 16, ["xOffset"] = 6, ["hovered"]}]
      858 GETTABLEKS                       R33 R18 K224 ["Dropdown"]
      860 SETTABLEKS                       R33 R32 K214 ["hovered"]
      862 SETTABLEKS                       R32 R31 K289 ["deleteButton"]
      864 DUPTABLE                         R32 K317 [{["heightOffset"] = 54, ["yOffset"] = 11}]
      865 SETTABLEKS                       R32 R31 K290 ["permissionEditor"]
      867 DUPTABLE                         R32 K322 [{"withIcon", "withoutIcon", "withSubtext", "withoutSubtext"}]
      868 DUPTABLE                         R33 K324 [{["withSubText"], ["size"], ["xOffset"] = 50}]
      869 DUPTABLE                         R34 K325 [{"size"}]
      870 GETIMPORT                        R35 K125 [UDim2.new]
      872 LOADN                            R36 1
      873 LOADN                            R37 -264
      874 LOADN                            R38 0
      875 LOADN                            R39 30
      876 CALL                             R35 4 1
      877 SETTABLEKS                       R35 R34 K281 ["size"]
      879 SETTABLEKS                       R34 R33 K323 ["withSubText"]
      881 GETIMPORT                        R34 K125 [UDim2.new]
      883 LOADN                            R35 1
      884 LOADN                            R36 -264
      885 LOADN                            R37 0
      886 LOADN                            R38 54
      887 CALL                             R34 4 1
      888 SETTABLEKS                       R34 R33 K281 ["size"]
      890 SETTABLEKS                       R33 R32 K318 ["withIcon"]
      892 NEWTABLE                         R33 2 1
      894 DUPTABLE                         R35 K325 [{"size"}]
      895 GETIMPORT                        R36 K125 [UDim2.new]
      897 LOADN                            R37 1
      898 LOADN                            R38 -264
      899 LOADN                            R39 0
      900 LOADN                            R40 30
      901 CALL                             R36 4 1
      902 SETTABLEKS                       R36 R35 K281 ["size"]
      904 SETTABLEKS                       R35 R33 K323 ["withSubText"]
      906 GETIMPORT                        R34 K125 [UDim2.new]
      908 LOADN                            R35 1
      909 LOADN                            R36 -126
      910 LOADN                            R37 0
      911 LOADN                            R38 54
      912 CALL                             R34 4 1
      913 SETLIST                          R33 R34 1 [1]
      915 LOADN                            R35 28
      916 SETTABLEKS                       R35 R33 K310 ["xOffset"]
      918 SETTABLEKS                       R33 R32 K319 ["withoutIcon"]
      920 DUPTABLE                         R33 K327 [{["yOffset"] = -10}]
      921 SETTABLEKS                       R33 R32 K320 ["withSubtext"]
      923 DUPTABLE                         R33 K328 [{["yOffset"] = 0}]
      924 SETTABLEKS                       R33 R32 K321 ["withoutSubtext"]
      926 SETTABLEKS                       R32 R31 K291 ["collaboratorName"]
      928 DUPTABLE                         R32 K329 [{["withIcon"], ["withoutIcon"], ["yOffset"] = 10}]
      929 DUPTABLE                         R33 K330 [{["size"], ["xOffset"] = 50}]
      930 GETIMPORT                        R34 K125 [UDim2.new]
      932 LOADN                            R35 1
      933 LOADN                            R36 -264
      934 LOADN                            R37 0
      935 LOADN                            R38 24
      936 CALL                             R34 4 1
      937 SETTABLEKS                       R34 R33 K281 ["size"]
      939 SETTABLEKS                       R33 R32 K318 ["withIcon"]
      941 NEWTABLE                         R33 1 1
      943 GETIMPORT                        R34 K125 [UDim2.new]
      945 LOADN                            R35 1
      946 LOADN                            R36 -126
      947 LOADN                            R37 0
      948 LOADN                            R38 24
      949 CALL                             R34 4 1
      950 SETLIST                          R33 R34 1 [1]
      952 LOADN                            R35 28
      953 SETTABLEKS                       R35 R33 K310 ["xOffset"]
      955 SETTABLEKS                       R33 R32 K319 ["withoutIcon"]
      957 SETTABLEKS                       R32 R31 K292 ["collaboratorSubText"]
      959 DUPTABLE                         R32 K333 [{"withIconSize", "withoutIconSize", "position"}]
      960 GETIMPORT                        R33 K125 [UDim2.new]
      962 LOADN                            R34 1
      963 LOADN                            R35 -264
      964 LOADN                            R36 0
      965 LOADN                            R37 54
      966 CALL                             R33 4 1
      967 SETTABLEKS                       R33 R32 K331 ["withIconSize"]
      969 GETIMPORT                        R33 K125 [UDim2.new]
      971 LOADN                            R34 1
      972 LOADN                            R35 -126
      973 LOADN                            R36 0
      974 LOADN                            R37 54
      975 CALL                             R33 4 1
      976 SETTABLEKS                       R33 R32 K332 ["withoutIconSize"]
      978 GETIMPORT                        R33 K125 [UDim2.new]
      980 LOADN                            R34 1
      981 LOADN                            R35 -7
      982 LOADK                            R36 K126 [0.5]
      983 LOADN                            R37 0
      984 CALL                             R33 4 1
      985 SETTABLEKS                       R33 R32 K307 ["position"]
      987 SETTABLEKS                       R32 R31 K293 ["ownerLabel"]
      989 DUPTABLE                         R32 K337 [{["width"], ["height"] = 74, ["position"] = , ["anchorPoint"] = }]
      990 JUMPIFNOT                        R23 ; [+2]
      991 LOADN                            R33 750
      992 JUMP                             ; [+1]
      993 LOADN                            R33 665
      994 SETTABLEKS                       R33 R32 K247 ["width"]
      996 SETTABLEKS                       R32 R31 K295 ["nonRolesetFrame"]
      998 DUPTABLE                         R32 K339 [{["width"], ["height"] = 54, ["position"], ["anchorPont"]}]
      999 JUMPIFNOT                        R23 ; [+2]
     1000 LOADN                            R33 750
     1001 JUMP                             ; [+1]
     1002 LOADN                            R33 608
     1003 SETTABLEKS                       R33 R32 K247 ["width"]
     1005 GETIMPORT                        R33 K125 [UDim2.new]
     1007 LOADK                            R34 K340 [1.5]
     1008 LOADN                            R35 200
     1009 LOADN                            R36 0
     1010 LOADN                            R37 20
     1011 CALL                             R33 4 1
     1012 SETTABLEKS                       R33 R32 K307 ["position"]
     1014 GETIMPORT                        R33 K94 [Vector2.new]
     1016 LOADN                            R34 1
     1017 LOADN                            R35 0
     1018 CALL                             R33 2 1
     1019 SETTABLEKS                       R33 R32 K338 ["anchorPont"]
     1021 SETTABLEKS                       R32 R31 K296 ["rolesetFrame"]
     1023 SETTABLEKS                       R31 R30 K341 ["collaboratorItem"]
     1025 GETTABLEKS                       R31 R18 K342 ["CloseWidget"]
     1027 SETTABLEKS                       R31 R30 K343 ["deleteIcon"]
     1029 DUPTABLE                         R31 K346 [{"right", "down"}]
     1030 GETTABLEKS                       R32 R18 K347 ["RightArrow"]
     1032 SETTABLEKS                       R32 R31 K344 ["right"]
     1034 GETTABLEKS                       R32 R18 K348 ["DownArrow"]
     1036 SETTABLEKS                       R32 R31 K345 ["down"]
     1038 SETTABLEKS                       R31 R30 K349 ["arrows"]
     1040 DUPCLOSURE                       R31 K350 [PROTO_0]
     1041 CAPTURE                          VAL R21
     1042 CAPTURE                          VAL R16
     1043 CAPTURE                          VAL R18
     1044 CAPTURE                          VAL R19
     1045 CAPTURE                          VAL R17
     1046 CAPTURE                          VAL R15
     1047 CAPTURE                          VAL R30
     1048 RETURN                           R31 1
