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
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K7 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Resources"]
       24 GETTABLEKS                       R3 R3 K9 ["PluginStyles"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R1 K10 ["Styling"]
       29 GETTABLEKS                       R3 R3 K11 ["createStyleRule"]
       31 LOADK                            R6 K12 ["HeaderSize"]
       32 NAMECALL                         R4 R2 K13 ["GetAttribute"]
       34 CALL                             R4 2 1
       35 GETTABLEKS                       R4 R4 K14 ["Height"]
       37 GETTABLEKS                       R4 R4 K15 ["Offset"]
       39 LOADK                            R7 K16 ["Margin"]
       40 NAMECALL                         R5 R2 K13 ["GetAttribute"]
       42 CALL                             R5 2 1
       43 GETTABLEKS                       R5 R5 K15 ["Offset"]
       45 LOADK                            R8 K17 ["ScrollBarWidth"]
       46 NAMECALL                         R6 R2 K13 ["GetAttribute"]
       48 CALL                             R6 2 1
       49 LOADK                            R9 K18 ["ScrollBarGutter"]
       50 NAMECALL                         R7 R2 K13 ["GetAttribute"]
       52 CALL                             R7 2 1
       53 SUB                              R11 R7 R6
       54 SUBK                             R10 R11 K20 [1]
       55 DIVK                             R9 R10 K19 [2]
       56 FASTCALL1                        MATH_FLOOR R9 ; [+2]
       57 GETIMPORT                        R8 K23 [math.floor]
       59 CALL                             R8 1 1
       60 LOADN                            R9 0
       61 JUMPIFNOTLT                      R8 R9 ; [+2]
       63 LOADN                            R8 0
       64 MOVE                             R9 R3
       65 LOADK                            R10 K24 [".Component-NotificationTray"]
       66 DUPTABLE                         R11 K30 [{["Size"], ["BackgroundColor3"] = "$BackgroundPaper", ["BorderSizePixel"] = 0}]
       67 GETIMPORT                        R12 K33 [UDim2.fromScale]
       69 LOADN                            R13 1
       70 LOADN                            R14 1
       71 CALL                             R12 2 1
       72 SETTABLEKS                       R12 R11 K25 ["Size"]
       74 NEWTABLE                         R12 0 2
       76 MOVE                             R13 R3
       77 LOADK                            R14 K34 [">> .Component-NotificationTrayScrollingFrame"]
       78 DUPTABLE                         R15 K43 [{["Size"], ["Position"], ["CanvasSize"], ["AutomaticCanvasSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ScrollBarThickness"], ["ScrollBarImageColor3"] = "$NotificationScrollBarColor", ["ScrollingDirection"]}]
       79 GETIMPORT                        R16 K45 [UDim2.new]
       81 LOADN                            R17 1
       82 MINUS                            R18 R8
       83 LOADN                            R19 1
       84 MINUS                            R20 R4
       85 CALL                             R16 4 1
       86 SETTABLEKS                       R16 R15 K25 ["Size"]
       88 GETIMPORT                        R16 K47 [UDim2.fromOffset]
       90 LOADN                            R17 0
       91 MOVE                             R18 R4
       92 CALL                             R16 2 1
       93 SETTABLEKS                       R16 R15 K35 ["Position"]
       95 GETIMPORT                        R16 K45 [UDim2.new]
       97 LOADN                            R17 1
       98 LOADN                            R18 0
       99 LOADN                            R19 1
      100 MOVE                             R20 R4
      101 CALL                             R16 4 1
      102 SETTABLEKS                       R16 R15 K36 ["CanvasSize"]
      104 GETIMPORT                        R16 K51 [Enum.AutomaticSize.Y]
      106 SETTABLEKS                       R16 R15 K37 ["AutomaticCanvasSize"]
      108 SETTABLEKS                       R6 R15 K39 ["ScrollBarThickness"]
      110 GETIMPORT                        R16 K52 [Enum.ScrollingDirection.Y]
      112 SETTABLEKS                       R16 R15 K42 ["ScrollingDirection"]
      114 NEWTABLE                         R16 0 2
      116 MOVE                             R17 R3
      117 LOADK                            R18 K53 ["::UIListLayout"]
      118 DUPTABLE                         R19 K60 [{["FillDirection"], ["HorizontalAlignment"], ["SortOrder"], ["VerticalAlignment"], ["Padding"] = "$Margin"}]
      119 GETIMPORT                        R20 K62 [Enum.FillDirection.Vertical]
      121 SETTABLEKS                       R20 R19 K54 ["FillDirection"]
      123 GETIMPORT                        R20 K64 [Enum.HorizontalAlignment.Left]
      125 SETTABLEKS                       R20 R19 K55 ["HorizontalAlignment"]
      127 GETIMPORT                        R20 K66 [Enum.SortOrder.LayoutOrder]
      129 SETTABLEKS                       R20 R19 K56 ["SortOrder"]
      131 GETIMPORT                        R20 K68 [Enum.VerticalAlignment.Top]
      133 SETTABLEKS                       R20 R19 K57 ["VerticalAlignment"]
      135 CALL                             R17 2 1
      136 MOVE                             R18 R3
      137 LOADK                            R19 K69 ["::UIPadding"]
      138 DUPTABLE                         R20 K74 [{"PaddingTop", "PaddingLeft", "PaddingBottom", "PaddingRight"}]
      139 GETIMPORT                        R21 K76 [UDim.new]
      141 LOADN                            R22 0
      142 LOADN                            R23 4
      143 CALL                             R21 2 1
      144 SETTABLEKS                       R21 R20 K70 ["PaddingTop"]
      146 GETIMPORT                        R21 K76 [UDim.new]
      148 LOADN                            R22 0
      149 SUBK                             R23 R5 K19 [2]
      150 CALL                             R21 2 1
      151 SETTABLEKS                       R21 R20 K71 ["PaddingLeft"]
      153 GETIMPORT                        R21 K76 [UDim.new]
      155 LOADN                            R22 0
      156 SUBK                             R23 R5 K19 [2]
      157 CALL                             R21 2 1
      158 SETTABLEKS                       R21 R20 K72 ["PaddingBottom"]
      160 GETIMPORT                        R21 K76 [UDim.new]
      162 LOADN                            R22 0
      163 SUBK                             R23 R7 K19 [2]
      164 CALL                             R21 2 1
      165 SETTABLEKS                       R21 R20 K73 ["PaddingRight"]
      167 CALL                             R18 2 -1
      168 SETLIST                          R16 R17 -1 [1]
      170 CALL                             R13 3 1
      171 MOVE                             R14 R3
      172 LOADK                            R15 K77 [">> .Component-NotificationTrayLoading"]
      173 DUPTABLE                         R16 K78 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1}]
      174 GETIMPORT                        R17 K33 [UDim2.fromScale]
      176 LOADN                            R18 1
      177 LOADN                            R19 0
      178 CALL                             R17 2 1
      179 SETTABLEKS                       R17 R16 K25 ["Size"]
      181 GETIMPORT                        R17 K51 [Enum.AutomaticSize.Y]
      183 SETTABLEKS                       R17 R16 K49 ["AutomaticSize"]
      185 NEWTABLE                         R17 0 1
      187 MOVE                             R18 R3
      188 LOADK                            R19 K69 ["::UIPadding"]
      189 DUPTABLE                         R20 K79 [{"PaddingTop", "PaddingBottom"}]
      190 GETIMPORT                        R21 K76 [UDim.new]
      192 LOADN                            R22 0
      193 LOADN                            R23 12
      194 CALL                             R21 2 1
      195 SETTABLEKS                       R21 R20 K70 ["PaddingTop"]
      197 GETIMPORT                        R21 K76 [UDim.new]
      199 LOADN                            R22 0
      200 LOADN                            R23 12
      201 CALL                             R21 2 1
      202 SETTABLEKS                       R21 R20 K72 ["PaddingBottom"]
      204 CALL                             R18 2 -1
      205 SETLIST                          R17 R18 -1 [1]
      207 CALL                             R14 3 -1
      208 SETLIST                          R12 R13 -1 [1]
      210 CALL                             R9 3 -1
      211 RETURN                           R9 -1
