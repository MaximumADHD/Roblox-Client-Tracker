MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Ribbon"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Styling"]
       16 GETTABLEKS                       R2 R2 K9 ["createStyleSheet"]
       18 GETTABLEKS                       R3 R1 K8 ["Styling"]
       20 GETTABLEKS                       R3 R3 K10 ["createStyleRule"]
       22 NEWTABLE                         R4 64 0
       24 LOADK                            R5 K11 ["$GlobalSpace100"]
       25 SETTABLEKS                       R5 R4 K12 ["DividerWithLabelsPadding"]
       27 LOADK                            R5 K13 ["$GlobalSpace0"]
       28 SETTABLEKS                       R5 R4 K14 ["DividerWithoutLabelsPadding"]
       30 GETIMPORT                        R5 K17 [UDim2.fromOffset]
       32 LOADN                            R6 1
       33 LOADN                            R7 58
       34 CALL                             R5 2 1
       35 SETTABLEKS                       R5 R4 K18 ["LargeSeparatorWithLabels"]
       37 GETIMPORT                        R5 K17 [UDim2.fromOffset]
       39 LOADN                            R6 1
       40 LOADN                            R7 56
       41 CALL                             R5 2 1
       42 SETTABLEKS                       R5 R4 K19 ["LargeSeparatorWithoutLabels"]
       44 LOADK                            R5 K20 ["$FontSize50"]
       45 SETTABLEKS                       R5 R4 K21 ["RibbonButtonLabelTextSize"]
       47 GETIMPORT                        R5 K17 [UDim2.fromOffset]
       49 LOADN                            R6 60
       50 LOADN                            R7 14
       51 CALL                             R5 2 1
       52 SETTABLEKS                       R5 R4 K22 ["RibbonButtonTextLabelSize"]
       54 GETIMPORT                        R5 K25 [Vector2.new]
       56 LOADN                            R6 60
       57 LOADN                            R7 58
       58 CALL                             R5 2 1
       59 SETTABLEKS                       R5 R4 K26 ["RibbonButtonWithLabelsLargeMaxSize"]
       61 GETIMPORT                        R5 K25 [Vector2.new]
       63 LOADN                            R6 40
       64 LOADN                            R7 40
       65 CALL                             R5 2 1
       66 SETTABLEKS                       R5 R4 K27 ["RibbonButtonWithoutLabelsLargeMaxSize"]
       68 LOADK                            R5 K11 ["$GlobalSpace100"]
       69 SETTABLEKS                       R5 R4 K28 ["RibbonContentsWithLabelsBottomPadding"]
       71 LOADK                            R5 K11 ["$GlobalSpace100"]
       72 SETTABLEKS                       R5 R4 K29 ["RibbonContentsWithLabelsLeftPadding"]
       74 LOADK                            R5 K11 ["$GlobalSpace100"]
       75 SETTABLEKS                       R5 R4 K30 ["RibbonContentsWithLabelsRightPadding"]
       77 LOADK                            R5 K11 ["$GlobalSpace100"]
       78 SETTABLEKS                       R5 R4 K31 ["RibbonContentsWithLabelsTopPadding"]
       80 LOADK                            R5 K11 ["$GlobalSpace100"]
       81 SETTABLEKS                       R5 R4 K32 ["RibbonContentsWithoutLabelsBottomPadding"]
       83 LOADK                            R5 K13 ["$GlobalSpace0"]
       84 SETTABLEKS                       R5 R4 K33 ["RibbonContentsWithoutLabelsPadding"]
       86 LOADK                            R5 K11 ["$GlobalSpace100"]
       87 SETTABLEKS                       R5 R4 K34 ["RibbonContentsWithoutLabelsTopPadding"]
       89 GETIMPORT                        R5 K35 [UDim2.new]
       91 LOADN                            R6 1
       92 LOADN                            R7 0
       93 LOADN                            R8 0
       94 LOADN                            R9 74
       95 CALL                             R5 4 1
       96 SETTABLEKS                       R5 R4 K36 ["ScrollerWithLabelsSize"]
       98 GETIMPORT                        R5 K35 [UDim2.new]
      100 LOADN                            R6 1
      101 LOADN                            R7 0
      102 LOADN                            R8 0
      103 LOADN                            R9 56
      104 CALL                             R5 4 1
      105 SETTABLEKS                       R5 R4 K37 ["ScrollerWithoutLabelsSize"]
      107 GETIMPORT                        R5 K17 [UDim2.fromOffset]
      109 LOADN                            R6 4
      110 LOADN                            R7 40
      111 CALL                             R5 2 1
      112 SETTABLEKS                       R5 R4 K38 ["SplitButtonArrowComponentHeight"]
      114 LOADK                            R5 K11 ["$GlobalSpace100"]
      115 SETTABLEKS                       R5 R4 K39 ["PaddingLeftMedium"]
      117 LOADK                            R5 K40 ["$GlobalSpace50"]
      118 SETTABLEKS                       R5 R4 K41 ["ColumnSpacingDefault"]
      120 LOADK                            R5 K11 ["$GlobalSpace100"]
      121 SETTABLEKS                       R5 R4 K42 ["ColumnSpacingMedium"]
      123 LOADK                            R5 K20 ["$FontSize50"]
      124 SETTABLEKS                       R5 R4 K43 ["ContentTextFontSize"]
      126 LOADK                            R5 K44 ["$FontWeight400"]
      127 SETTABLEKS                       R5 R4 K45 ["ContentTextFontWeight"]
      129 LOADK                            R5 K46 ["$GlobalSpace150"]
      130 SETTABLEKS                       R5 R4 K47 ["MenuColumnSpacing"]
      132 LOADK                            R5 K11 ["$GlobalSpace100"]
      133 SETTABLEKS                       R5 R4 K48 ["MenuItemPaddingHorizontal"]
      135 LOADK                            R5 K49 ["$GlobalSpace25"]
      136 SETTABLEKS                       R5 R4 K50 ["MenuItemPaddingVertical"]
      138 LOADK                            R5 K11 ["$GlobalSpace100"]
      139 SETTABLEKS                       R5 R4 K51 ["MenuItemSpacing"]
      141 LOADK                            R5 K11 ["$GlobalSpace100"]
      142 SETTABLEKS                       R5 R4 K52 ["MenuPadding"]
      144 LOADK                            R5 K11 ["$GlobalSpace100"]
      145 SETTABLEKS                       R5 R4 K53 ["MezzaninePadding"]
      147 GETIMPORT                        R5 K25 [Vector2.new]
      149 LOADN                            R6 24
      150 LOADN                            R7 24
      151 CALL                             R5 2 1
      152 SETTABLEKS                       R5 R4 K54 ["RibbonButtonSmallMaxSize"]
      154 LOADK                            R5 K40 ["$GlobalSpace50"]
      155 SETTABLEKS                       R5 R4 K55 ["RibbonContentsWithLabelsPadding"]
      157 LOADK                            R5 K11 ["$GlobalSpace100"]
      158 SETTABLEKS                       R5 R4 K56 ["RibbonContentsWithoutLabelsLeftPadding"]
      160 LOADK                            R5 K11 ["$GlobalSpace100"]
      161 SETTABLEKS                       R5 R4 K57 ["RibbonContentsWithoutLabelsRightPadding"]
      163 LOADK                            R5 K11 ["$GlobalSpace100"]
      164 SETTABLEKS                       R5 R4 K58 ["RibbonTabsContainerSpacing"]
      166 LOADK                            R5 K40 ["$GlobalSpace50"]
      167 SETTABLEKS                       R5 R4 K59 ["RibbonTabsSpacing"]
      169 LOADK                            R5 K60 ["$GlobalSpace200"]
      170 SETTABLEKS                       R5 R4 K61 ["RibbonToggleSpacing"]
      172 LOADK                            R5 K40 ["$GlobalSpace50"]
      173 SETTABLEKS                       R5 R4 K62 ["RowSpacingDefault"]
      175 LOADK                            R5 K63 ["$GlobalRadiusXSmall"]
      176 SETTABLEKS                       R5 R4 K64 ["SelectInputCornerRadius"]
      178 LOADK                            R5 K49 ["$GlobalSpace25"]
      179 SETTABLEKS                       R5 R4 K65 ["SelectInputPaddingBottom"]
      181 LOADK                            R5 K11 ["$GlobalSpace100"]
      182 SETTABLEKS                       R5 R4 K66 ["SelectInputPaddingLeft"]
      184 LOADK                            R5 K40 ["$GlobalSpace50"]
      185 SETTABLEKS                       R5 R4 K67 ["SelectInputPaddingRight"]
      187 LOADK                            R5 K49 ["$GlobalSpace25"]
      188 SETTABLEKS                       R5 R4 K68 ["SelectInputPaddingTop"]
      190 GETIMPORT                        R5 K17 [UDim2.fromOffset]
      192 LOADN                            R6 1
      193 LOADN                            R7 24
      194 CALL                             R5 2 1
      195 SETTABLEKS                       R5 R4 K69 ["SmallSeparator"]
      197 LOADK                            R5 K63 ["$GlobalRadiusXSmall"]
      198 SETTABLEKS                       R5 R4 K70 ["SpinboxCornerRadius"]
      200 LOADK                            R5 K63 ["$GlobalRadiusXSmall"]
      201 SETTABLEKS                       R5 R4 K71 ["TabCornerRadius"]
      203 LOADK                            R5 K72 ["$FontSize25"]
      204 SETTABLEKS                       R5 R4 K73 ["TitleTextFontSize"]
      206 LOADK                            R5 K74 ["$FontWeight600"]
      207 SETTABLEKS                       R5 R4 K75 ["TitleTextFontWeight"]
      209 LOADK                            R5 K20 ["$FontSize50"]
      210 SETTABLEKS                       R5 R4 K76 ["ToggleControlFontSize"]
      212 LOADK                            R5 K40 ["$GlobalSpace50"]
      213 SETTABLEKS                       R5 R4 K77 ["TooltipContentSpacing"]
      215 GETIMPORT                        R5 K25 [Vector2.new]
      217 LOADN                            R6 150
      218 LOADK                            R7 K78 [Infinity]
      219 CALL                             R5 2 1
      220 SETTABLEKS                       R5 R4 K79 ["TooltipMaxSize"]
      222 LOADK                            R5 K49 ["$GlobalSpace25"]
      223 SETTABLEKS                       R5 R4 K80 ["TooltipTextSpacing"]
      225 NEWTABLE                         R5 0 4
      227 MOVE                             R6 R3
      228 LOADK                            R7 K81 [".Role-Tooltip"]
      229 NEWTABLE                         R8 0 0
      231 NEWTABLE                         R9 0 1
      233 MOVE                             R10 R3
      234 LOADK                            R11 K82 ["> #Wrapper"]
      235 NEWTABLE                         R12 0 0
      237 NEWTABLE                         R13 0 2
      239 MOVE                             R14 R3
      240 LOADK                            R15 K83 ["::UIPadding"]
      241 DUPTABLE                         R16 K88 [{["PaddingLeft"] = "$GlobalSpace100", ["PaddingRight"] = "$GlobalSpace100", ["PaddingTop"] = "$GlobalSpace50", ["PaddingBottom"] = "$GlobalSpace50"}]
      242 CALL                             R14 2 1
      243 MOVE                             R15 R3
      244 LOADK                            R16 K89 ["> #Content"]
      245 NEWTABLE                         R17 0 0
      247 NEWTABLE                         R18 0 1
      249 MOVE                             R19 R3
      250 LOADK                            R20 K90 [">> TextLabel"]
      251 DUPTABLE                         R21 K92 [{["TextSize"] = "$FontSize25"}]
      252 CALL                             R19 2 -1
      253 SETLIST                          R18 R19 -1 [1]
      255 CALL                             R15 3 -1
      256 SETLIST                          R13 R14 -1 [1]
      258 CALL                             R10 3 -1
      259 SETLIST                          R9 R10 -1 [1]
      261 CALL                             R6 3 1
      262 MOVE                             R7 R3
      263 LOADK                            R8 K93 [".Role-TextControl"]
      264 NEWTABLE                         R9 0 0
      266 NEWTABLE                         R10 0 1
      268 MOVE                             R11 R3
      269 LOADK                            R12 K94 ["::UIListLayout"]
      270 DUPTABLE                         R13 K98 [{["FillDirection"], ["Padding"] = "$GlobalSpace25", ["SortOrder"]}]
      271 GETIMPORT                        R14 K101 [Enum.FillDirection.Vertical]
      273 SETTABLEKS                       R14 R13 K95 ["FillDirection"]
      275 GETIMPORT                        R14 K103 [Enum.SortOrder.LayoutOrder]
      277 SETTABLEKS                       R14 R13 K97 ["SortOrder"]
      279 CALL                             R11 2 -1
      280 SETLIST                          R10 R11 -1 [1]
      282 CALL                             R7 3 1
      283 MOVE                             R8 R3
      284 LOADK                            R9 K104 [".Component-Button"]
      285 NEWTABLE                         R10 0 0
      287 NEWTABLE                         R11 0 1
      289 MOVE                             R12 R3
      290 LOADK                            R13 K105 ["> #StateLayer"]
      291 NEWTABLE                         R14 0 0
      293 NEWTABLE                         R15 0 4
      295 MOVE                             R16 R3
      296 LOADK                            R17 K94 ["::UIListLayout"]
      297 DUPTABLE                         R18 K106 [{["Padding"] = "$GlobalSpace50"}]
      298 CALL                             R16 2 1
      299 MOVE                             R17 R3
      300 LOADK                            R18 K107 [".Small ::UIPadding"]
      301 DUPTABLE                         R19 K88 [{["PaddingLeft"] = "$GlobalSpace100", ["PaddingRight"] = "$GlobalSpace100", ["PaddingTop"] = "$GlobalSpace50", ["PaddingBottom"] = "$GlobalSpace50"}]
      302 CALL                             R17 2 1
      303 MOVE                             R18 R3
      304 LOADK                            R19 K108 [".Large ::UIPadding"]
      305 DUPTABLE                         R20 K109 [{["PaddingLeft"] = "$GlobalSpace200", ["PaddingRight"] = "$GlobalSpace200", ["PaddingTop"] = "$GlobalSpace150", ["PaddingBottom"] = "$GlobalSpace150"}]
      306 CALL                             R18 2 1
      307 MOVE                             R19 R3
      308 LOADK                            R20 K110 [".Medium ::UIPadding"]
      309 DUPTABLE                         R21 K111 [{["PaddingLeft"] = "$GlobalSpace150", ["PaddingRight"] = "$GlobalSpace150", ["PaddingTop"] = "$GlobalSpace100", ["PaddingBottom"] = "$GlobalSpace100"}]
      310 CALL                             R19 2 -1
      311 SETLIST                          R15 R16 -1 [1]
      313 CALL                             R12 3 -1
      314 SETLIST                          R11 R12 -1 [1]
      316 CALL                             R8 3 1
      317 MOVE                             R9 R3
      318 LOADK                            R10 K112 [".Component-RibbonButton"]
      319 NEWTABLE                         R11 0 0
      321 NEWTABLE                         R12 0 2
      323 MOVE                             R13 R3
      324 LOADK                            R14 K113 [".Large"]
      325 NEWTABLE                         R15 0 0
      327 NEWTABLE                         R16 0 1
      329 MOVE                             R17 R3
      330 LOADK                            R18 K114 ["> #RibbonTool"]
      331 NEWTABLE                         R19 0 0
      333 NEWTABLE                         R20 0 1
      335 MOVE                             R21 R3
      336 LOADK                            R22 K83 ["::UIPadding"]
      337 DUPTABLE                         R23 K115 [{["PaddingLeft"] = "$GlobalSpace100", ["PaddingRight"] = "$GlobalSpace100", ["PaddingTop"] = "$GlobalSpace100", ["PaddingBottom"] = "$GlobalSpace100"}]
      338 CALL                             R21 2 -1
      339 SETLIST                          R20 R21 -1 [1]
      341 CALL                             R17 3 -1
      342 SETLIST                          R16 R17 -1 [1]
      344 CALL                             R13 3 1
      345 MOVE                             R14 R3
      346 LOADK                            R15 K116 [".Small"]
      347 NEWTABLE                         R16 0 0
      349 NEWTABLE                         R17 0 1
      351 MOVE                             R18 R3
      352 LOADK                            R19 K114 ["> #RibbonTool"]
      353 NEWTABLE                         R20 0 0
      355 NEWTABLE                         R21 0 1
      357 MOVE                             R22 R3
      358 LOADK                            R23 K83 ["::UIPadding"]
      359 DUPTABLE                         R24 K117 [{["PaddingLeft"] = "$GlobalSpace50", ["PaddingRight"] = "$GlobalSpace50", ["PaddingTop"] = "$GlobalSpace50", ["PaddingBottom"] = "$GlobalSpace50"}]
      360 CALL                             R22 2 -1
      361 SETLIST                          R21 R22 -1 [1]
      363 CALL                             R18 3 -1
      364 SETLIST                          R17 R18 -1 [1]
      366 CALL                             R14 3 -1
      367 SETLIST                          R12 R13 -1 [1]
      369 CALL                             R9 3 -1
      370 SETLIST                          R5 R6 -1 [1]
      372 MOVE                             R6 R2
      373 LOADK                            R7 K118 ["DensityDefault"]
      374 MOVE                             R8 R5
      375 MOVE                             R9 R4
      376 CALL                             R6 3 1
      377 RETURN                           R6 1
