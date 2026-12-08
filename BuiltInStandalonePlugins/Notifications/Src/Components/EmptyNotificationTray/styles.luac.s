MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Framework"]
       17 CALL                             R1 1 1
       18 GETTABLEKS                       R2 R1 K7 ["Styling"]
       20 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       22 GETIMPORT                        R3 K11 [UDim2.fromOffset]
       24 LOADN                            R4 96
       25 LOADN                            R5 96
       26 CALL                             R3 2 1
       27 MOVE                             R4 R2
       28 LOADK                            R5 K12 [".Component-EmptyNotificationTray"]
       29 DUPTABLE                         R6 K18 [{["BackgroundTransparency"] = 1, ["Size"], ["BorderSizePixel"] = 0}]
       30 GETIMPORT                        R7 K20 [UDim2.new]
       32 LOADN                            R8 1
       33 LOADN                            R9 0
       34 LOADN                            R10 1
       35 LOADN                            R11 -43
       36 CALL                             R7 4 1
       37 SETTABLEKS                       R7 R6 K15 ["Size"]
       39 NEWTABLE                         R7 0 6
       41 MOVE                             R8 R2
       42 LOADK                            R9 K21 ["::UIPadding"]
       43 DUPTABLE                         R10 K24 [{"PaddingLeft", "PaddingRight"}]
       44 GETIMPORT                        R11 K26 [UDim.new]
       46 LOADN                            R12 0
       47 LOADN                            R13 12
       48 CALL                             R11 2 1
       49 SETTABLEKS                       R11 R10 K22 ["PaddingLeft"]
       51 GETIMPORT                        R11 K26 [UDim.new]
       53 LOADN                            R12 0
       54 LOADN                            R13 12
       55 CALL                             R11 2 1
       56 SETTABLEKS                       R11 R10 K23 ["PaddingRight"]
       58 CALL                             R8 2 1
       59 MOVE                             R9 R2
       60 LOADK                            R10 K27 ["> #ErrorState"]
       61 NEWTABLE                         R11 0 0
       63 NEWTABLE                         R12 0 3
       65 MOVE                             R13 R2
       66 LOADK                            R14 K28 ["::UIListLayout"]
       67 DUPTABLE                         R15 K33 [{"FillDirection", "HorizontalAlignment", "SortOrder", "Padding"}]
       68 GETIMPORT                        R16 K36 [Enum.FillDirection.Vertical]
       70 SETTABLEKS                       R16 R15 K29 ["FillDirection"]
       72 GETIMPORT                        R16 K38 [Enum.HorizontalAlignment.Center]
       74 SETTABLEKS                       R16 R15 K30 ["HorizontalAlignment"]
       76 GETIMPORT                        R16 K40 [Enum.SortOrder.LayoutOrder]
       78 SETTABLEKS                       R16 R15 K31 ["SortOrder"]
       80 GETIMPORT                        R16 K26 [UDim.new]
       82 LOADN                            R17 0
       83 LOADN                            R18 24
       84 CALL                             R16 2 1
       85 SETTABLEKS                       R16 R15 K32 ["Padding"]
       87 CALL                             R13 2 1
       88 MOVE                             R14 R2
       89 LOADK                            R15 K41 ["> #ErrorImage"]
       90 DUPTABLE                         R16 K44 [{["Image"] = "$NotificationErrorIcon", ["Size"], ["BackgroundTransparency"] = 1}]
       91 SETTABLEKS                       R3 R16 K15 ["Size"]
       93 CALL                             R14 2 1
       94 MOVE                             R15 R2
       95 LOADK                            R16 K45 ["> #RefreshButton"]
       96 DUPTABLE                         R17 K56 [{["AutomaticSize"], ["BackgroundColor3"] = "$BackgroundPaper", ["TextColor3"] = "$TextPrimary", ["TextSize"] = 24, ["TextWrapped"] = True, ["Font"]}]
       97 GETIMPORT                        R18 K58 [Enum.AutomaticSize.XY]
       99 SETTABLEKS                       R18 R17 K46 ["AutomaticSize"]
      101 GETIMPORT                        R18 K60 [Enum.Font.SourceSansSemibold]
      103 SETTABLEKS                       R18 R17 K55 ["Font"]
      105 NEWTABLE                         R18 0 3
      107 MOVE                             R19 R2
      108 LOADK                            R20 K61 ["::UICorner"]
      109 DUPTABLE                         R21 K63 [{"CornerRadius"}]
      110 GETIMPORT                        R22 K26 [UDim.new]
      112 LOADN                            R23 0
      113 LOADN                            R24 8
      114 CALL                             R22 2 1
      115 SETTABLEKS                       R22 R21 K62 ["CornerRadius"]
      117 CALL                             R19 2 1
      118 MOVE                             R20 R2
      119 LOADK                            R21 K64 ["::UIStroke"]
      120 DUPTABLE                         R22 K70 [{["Color"] = "$SecondaryRestingOutlineBorder", ["Thickness"] = 1, ["LineJoinMode"], ["ApplyStrokeMode"]}]
      121 GETIMPORT                        R23 K72 [Enum.LineJoinMode.Round]
      123 SETTABLEKS                       R23 R22 K68 ["LineJoinMode"]
      125 GETIMPORT                        R23 K74 [Enum.ApplyStrokeMode.Border]
      127 SETTABLEKS                       R23 R22 K69 ["ApplyStrokeMode"]
      129 CALL                             R20 2 1
      130 MOVE                             R21 R2
      131 LOADK                            R22 K21 ["::UIPadding"]
      132 DUPTABLE                         R23 K77 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      133 GETIMPORT                        R24 K26 [UDim.new]
      135 LOADN                            R25 0
      136 LOADN                            R26 4
      137 CALL                             R24 2 1
      138 SETTABLEKS                       R24 R23 K75 ["PaddingTop"]
      140 GETIMPORT                        R24 K26 [UDim.new]
      142 LOADN                            R25 0
      143 LOADN                            R26 4
      144 CALL                             R24 2 1
      145 SETTABLEKS                       R24 R23 K76 ["PaddingBottom"]
      147 GETIMPORT                        R24 K26 [UDim.new]
      149 LOADN                            R25 0
      150 LOADN                            R26 10
      151 CALL                             R24 2 1
      152 SETTABLEKS                       R24 R23 K22 ["PaddingLeft"]
      154 GETIMPORT                        R24 K26 [UDim.new]
      156 LOADN                            R25 0
      157 LOADN                            R26 10
      158 CALL                             R24 2 1
      159 SETTABLEKS                       R24 R23 K23 ["PaddingRight"]
      161 CALL                             R21 2 -1
      162 SETLIST                          R18 R19 -1 [1]
      164 CALL                             R15 3 -1
      165 SETLIST                          R12 R13 -1 [1]
      167 CALL                             R9 3 1
      168 MOVE                             R10 R2
      169 LOADK                            R11 K78 ["> #EmptyState"]
      170 NEWTABLE                         R12 0 0
      172 NEWTABLE                         R13 0 2
      174 MOVE                             R14 R2
      175 LOADK                            R15 K28 ["::UIListLayout"]
      176 DUPTABLE                         R16 K33 [{"FillDirection", "HorizontalAlignment", "SortOrder", "Padding"}]
      177 GETIMPORT                        R17 K36 [Enum.FillDirection.Vertical]
      179 SETTABLEKS                       R17 R16 K29 ["FillDirection"]
      181 GETIMPORT                        R17 K38 [Enum.HorizontalAlignment.Center]
      183 SETTABLEKS                       R17 R16 K30 ["HorizontalAlignment"]
      185 GETIMPORT                        R17 K40 [Enum.SortOrder.LayoutOrder]
      187 SETTABLEKS                       R17 R16 K31 ["SortOrder"]
      189 GETIMPORT                        R17 K26 [UDim.new]
      191 LOADN                            R18 0
      192 LOADN                            R19 6
      193 CALL                             R17 2 1
      194 SETTABLEKS                       R17 R16 K32 ["Padding"]
      196 CALL                             R14 2 1
      197 MOVE                             R15 R2
      198 LOADK                            R16 K79 ["> #EmptyImage"]
      199 DUPTABLE                         R17 K81 [{["Image"] = "$NotificationEmptyTrayIcon", ["Size"], ["BackgroundTransparency"] = 1}]
      200 SETTABLEKS                       R3 R17 K15 ["Size"]
      202 CALL                             R15 2 -1
      203 SETLIST                          R13 R14 -1 [1]
      205 CALL                             R10 3 1
      206 MOVE                             R11 R2
      207 LOADK                            R12 K82 [">> .Component-EmptyNotificationTray-Centering"]
      208 DUPTABLE                         R13 K85 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["Position"], ["AnchorPoint"]}]
      209 GETIMPORT                        R14 K87 [UDim2.fromScale]
      211 LOADN                            R15 1
      212 LOADN                            R16 0
      213 CALL                             R14 2 1
      214 SETTABLEKS                       R14 R13 K15 ["Size"]
      216 GETIMPORT                        R14 K89 [Enum.AutomaticSize.Y]
      218 SETTABLEKS                       R14 R13 K46 ["AutomaticSize"]
      220 GETIMPORT                        R14 K87 [UDim2.fromScale]
      222 LOADK                            R15 K90 [0.5]
      223 LOADK                            R16 K90 [0.5]
      224 CALL                             R14 2 1
      225 SETTABLEKS                       R14 R13 K83 ["Position"]
      227 GETIMPORT                        R14 K92 [Vector2.new]
      229 LOADK                            R15 K90 [0.5]
      230 LOADK                            R16 K90 [0.5]
      231 CALL                             R14 2 1
      232 SETTABLEKS                       R14 R13 K84 ["AnchorPoint"]
      234 CALL                             R11 2 1
      235 MOVE                             R12 R2
      236 LOADK                            R13 K93 [">> .Component-EmptyNotificationTray-MainText"]
      237 DUPTABLE                         R14 K95 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextColor3"] = "$TextPrimary", ["TextSize"] = 18, ["TextWrapped"] = True, ["Font"]}]
      238 GETIMPORT                        R15 K87 [UDim2.fromScale]
      240 LOADN                            R16 1
      241 LOADN                            R17 0
      242 CALL                             R15 2 1
      243 SETTABLEKS                       R15 R14 K15 ["Size"]
      245 GETIMPORT                        R15 K89 [Enum.AutomaticSize.Y]
      247 SETTABLEKS                       R15 R14 K46 ["AutomaticSize"]
      249 GETIMPORT                        R15 K60 [Enum.Font.SourceSansSemibold]
      251 SETTABLEKS                       R15 R14 K55 ["Font"]
      253 CALL                             R12 2 1
      254 MOVE                             R13 R2
      255 LOADK                            R14 K96 [">> .Component-EmptyNotificationTray-SubText"]
      256 DUPTABLE                         R15 K95 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["TextColor3"] = "$TextPrimary", ["TextSize"] = 18, ["TextWrapped"] = True, ["Font"]}]
      257 GETIMPORT                        R16 K87 [UDim2.fromScale]
      259 LOADN                            R17 1
      260 LOADN                            R18 0
      261 CALL                             R16 2 1
      262 SETTABLEKS                       R16 R15 K15 ["Size"]
      264 GETIMPORT                        R16 K89 [Enum.AutomaticSize.Y]
      266 SETTABLEKS                       R16 R15 K46 ["AutomaticSize"]
      268 GETIMPORT                        R16 K60 [Enum.Font.SourceSansSemibold]
      270 SETTABLEKS                       R16 R15 K55 ["Font"]
      272 CALL                             R13 2 -1
      273 SETLIST                          R7 R8 -1 [1]
      275 CALL                             R4 3 -1
      276 RETURN                           R4 -1
