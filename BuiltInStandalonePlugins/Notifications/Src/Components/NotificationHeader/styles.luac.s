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
       22 MOVE                             R3 R2
       23 LOADK                            R4 K9 [".Component-NotificationHeader"]
       24 DUPTABLE                         R5 K16 [{["Size"] = "$HeaderSize", ["BackgroundColor3"] = "$BackgroundPaper", ["BorderSizePixel"] = 0}]
       25 NEWTABLE                         R6 0 3
       27 MOVE                             R7 R2
       28 LOADK                            R8 K17 ["::UIPadding"]
       29 DUPTABLE                         R9 K24 [{["PaddingLeft"] = "$HeaderLeftMargin", ["PaddingRight"] = "$Margin", ["PaddingTop"] = "$Margin", ["PaddingBottom"] = "$Margin"}]
       30 CALL                             R7 2 1
       31 MOVE                             R8 R2
       32 LOADK                            R9 K25 ["> #Title"]
       33 DUPTABLE                         R10 K36 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["TextColor3"] = "$TextPrimary", ["TextSize"] = "$HeaderTitleTextSize", ["BorderSizePixel"] = 0, ["Font"], ["TextXAlignment"], ["TextYAlignment"]}]
       34 GETIMPORT                        R11 K39 [UDim2.fromScale]
       36 LOADN                            R12 1
       37 LOADN                            R13 1
       38 CALL                             R11 2 1
       39 SETTABLEKS                       R11 R10 K10 ["Size"]
       41 GETIMPORT                        R11 K41 [UDim2.new]
       43 LOADN                            R12 0
       44 LOADN                            R13 0
       45 LOADN                            R14 0
       46 LOADN                            R15 0
       47 CALL                             R11 4 1
       48 SETTABLEKS                       R11 R10 K26 ["Position"]
       50 GETIMPORT                        R11 K44 [Enum.Font.SourceSansSemibold]
       52 SETTABLEKS                       R11 R10 K33 ["Font"]
       54 GETIMPORT                        R11 K46 [Enum.TextXAlignment.Left]
       56 SETTABLEKS                       R11 R10 K34 ["TextXAlignment"]
       58 GETIMPORT                        R11 K48 [Enum.TextYAlignment.Center]
       60 SETTABLEKS                       R11 R10 K35 ["TextYAlignment"]
       62 NEWTABLE                         R11 0 1
       64 MOVE                             R12 R2
       65 LOADK                            R13 K17 ["::UIPadding"]
       66 NEWTABLE                         R14 0 0
       68 CALL                             R12 2 -1
       69 SETLIST                          R11 R12 -1 [1]
       71 CALL                             R8 3 1
       72 MOVE                             R9 R2
       73 LOADK                            R10 K49 ["> #MoreOptionsFrame"]
       74 DUPTABLE                         R11 K53 [{["BackgroundTransparency"] = 1, ["AutomaticSize"], ["SortOrder"], ["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0}]
       75 GETIMPORT                        R12 K55 [Enum.AutomaticSize.XY]
       77 SETTABLEKS                       R12 R11 K50 ["AutomaticSize"]
       79 GETIMPORT                        R12 K57 [Enum.SortOrder.LayoutOrder]
       81 SETTABLEKS                       R12 R11 K51 ["SortOrder"]
       83 GETIMPORT                        R12 K39 [UDim2.fromScale]
       85 LOADN                            R13 1
       86 LOADN                            R14 0
       87 CALL                             R12 2 1
       88 SETTABLEKS                       R12 R11 K26 ["Position"]
       90 GETIMPORT                        R12 K59 [Vector2.new]
       92 LOADN                            R13 1
       93 LOADN                            R14 0
       94 CALL                             R12 2 1
       95 SETTABLEKS                       R12 R11 K52 ["AnchorPoint"]
       97 NEWTABLE                         R12 0 3
       99 MOVE                             R13 R2
      100 LOADK                            R14 K60 ["::UIListLayout"]
      101 DUPTABLE                         R15 K65 [{["HorizontalAlignment"], ["FillDirection"], ["VerticalAlignment"], ["Padding"] = "$Margin"}]
      102 GETIMPORT                        R16 K67 [Enum.HorizontalAlignment.Right]
      104 SETTABLEKS                       R16 R15 K61 ["HorizontalAlignment"]
      106 GETIMPORT                        R16 K69 [Enum.FillDirection.Horizontal]
      108 SETTABLEKS                       R16 R15 K62 ["FillDirection"]
      110 GETIMPORT                        R16 K70 [Enum.VerticalAlignment.Center]
      112 SETTABLEKS                       R16 R15 K63 ["VerticalAlignment"]
      114 CALL                             R13 2 1
      115 MOVE                             R14 R2
      116 LOADK                            R15 K71 ["> #MoreOptionsButton"]
      117 DUPTABLE                         R16 K73 [{["Size"] = "$HeaderIconSize", ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
      118 NEWTABLE                         R17 0 3
      120 MOVE                             R18 R2
      121 LOADK                            R19 K74 [":hover"]
      122 DUPTABLE                         R20 K76 [{["BackgroundColor3"] = "$ActionHover", ["BackgroundTransparency"] = 0}]
      123 CALL                             R18 2 1
      124 MOVE                             R19 R2
      125 LOADK                            R20 K77 [":press"]
      126 DUPTABLE                         R21 K79 [{["BackgroundColor3"] = "$ActionActivated", ["BackgroundTransparency"] = 0}]
      127 CALL                             R19 2 1
      128 MOVE                             R20 R2
      129 LOADK                            R21 K80 ["::UICorner"]
      130 DUPTABLE                         R22 K83 [{["CornerRadius"] = "$ButtonBorderRadius"}]
      131 CALL                             R20 2 -1
      132 SETLIST                          R17 R18 -1 [1]
      134 CALL                             R14 3 1
      135 MOVE                             R15 R2
      136 LOADK                            R16 K84 ["> #MarkAllAsRead"]
      137 DUPTABLE                         R17 K86 [{["Size"], ["AutomaticSize"], ["TextColor3"] = "$TextPrimary", ["BackgroundTransparency"] = 1, ["TextSize"] = "$HeaderSubtitleTextSize", ["Font"], ["BorderSizePixel"] = 0}]
      138 GETIMPORT                        R18 K39 [UDim2.fromScale]
      140 LOADN                            R19 0
      141 LOADN                            R20 1
      142 CALL                             R18 2 1
      143 SETTABLEKS                       R18 R17 K10 ["Size"]
      145 GETIMPORT                        R18 K88 [Enum.AutomaticSize.X]
      147 SETTABLEKS                       R18 R17 K50 ["AutomaticSize"]
      149 GETIMPORT                        R18 K90 [Enum.Font.SourceSansBold]
      151 SETTABLEKS                       R18 R17 K33 ["Font"]
      153 NEWTABLE                         R18 0 3
      155 MOVE                             R19 R2
      156 LOADK                            R20 K74 [":hover"]
      157 DUPTABLE                         R21 K76 [{["BackgroundColor3"] = "$ActionHover", ["BackgroundTransparency"] = 0}]
      158 CALL                             R19 2 1
      159 MOVE                             R20 R2
      160 LOADK                            R21 K77 [":press"]
      161 DUPTABLE                         R22 K79 [{["BackgroundColor3"] = "$ActionActivated", ["BackgroundTransparency"] = 0}]
      162 CALL                             R20 2 1
      163 MOVE                             R21 R2
      164 LOADK                            R22 K80 ["::UICorner"]
      165 DUPTABLE                         R23 K83 [{["CornerRadius"] = "$ButtonBorderRadius"}]
      166 CALL                             R21 2 -1
      167 SETLIST                          R18 R19 -1 [1]
      169 CALL                             R15 3 -1
      170 SETLIST                          R12 R13 -1 [1]
      172 CALL                             R9 3 -1
      173 SETLIST                          R6 R7 -1 [1]
      175 CALL                             R3 3 -1
      176 RETURN                           R3 -1
