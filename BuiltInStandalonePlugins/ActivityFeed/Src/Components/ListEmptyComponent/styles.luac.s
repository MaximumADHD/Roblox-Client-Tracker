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
       22 GETIMPORT                        R3 K4 [require]
       24 GETTABLEKS                       R4 R0 K9 ["Src"]
       26 GETTABLEKS                       R4 R4 K10 ["Resources"]
       28 GETTABLEKS                       R4 R4 K11 ["StyleTips"]
       30 CALL                             R3 1 1
       31 GETTABLEKS                       R4 R3 K12 ["buttonPaddingHorizontal"]
       33 GETTABLEKS                       R5 R3 K13 ["buttonPaddingVertical"]
       35 GETTABLEKS                       R6 R3 K14 ["buttonCornerRadius"]
       37 GETTABLEKS                       R7 R3 K15 ["largeIconSize"]
       39 GETTABLEKS                       R8 R3 K16 ["emptyScreenContentPaddingPercentage"]
       41 GETIMPORT                        R9 K18 [game]
       43 LOADK                            R11 K19 ["ActivityHistoryCompactUI"]
       44 NAMECALL                         R9 R9 K20 ["GetFastFlag"]
       46 CALL                             R9 2 1
       47 MOVE                             R10 R2
       48 LOADK                            R11 K21 [".Component-ListEmptyComponent"]
       49 DUPTABLE                         R12 K24 [{"Size", "BackgroundColor3"}]
       50 GETIMPORT                        R13 K27 [UDim2.fromScale]
       52 LOADN                            R14 1
       53 LOADN                            R15 1
       54 CALL                             R13 2 1
       55 SETTABLEKS                       R13 R12 K22 ["Size"]
       57 JUMPIFNOT                        R9 ; [+2]
       58 LOADK                            R13 K28 ["$FoundationColorsBackgroundPaper"]
       59 JUMP                             ; [+1]
       60 LOADK                            R13 K29 ["$BackgroundPaper"]
       61 SETTABLEKS                       R13 R12 K23 ["BackgroundColor3"]
       63 NEWTABLE                         R13 0 5
       65 MOVE                             R14 R2
       66 LOADK                            R15 K30 ["::UIPadding"]
       67 DUPTABLE                         R16 K32 [{"PaddingTopPercentage"}]
       68 GETIMPORT                        R17 K35 [UDim.new]
       70 MOVE                             R18 R8
       71 LOADN                            R19 2
       72 CALL                             R17 2 1
       73 SETTABLEKS                       R17 R16 K31 ["PaddingTopPercentage"]
       75 CALL                             R14 2 1
       76 MOVE                             R15 R2
       77 LOADK                            R16 K36 ["::UIListLayout"]
       78 DUPTABLE                         R17 K38 [{"Padding"}]
       79 GETIMPORT                        R18 K35 [UDim.new]
       81 LOADN                            R19 0
       82 LOADN                            R20 8
       83 CALL                             R18 2 1
       84 SETTABLEKS                       R18 R17 K37 ["Padding"]
       86 CALL                             R15 2 1
       87 MOVE                             R16 R2
       88 LOADK                            R17 K39 ["> #NoFilterResultsIcon"]
       89 DUPTABLE                         R18 K44 [{["Size"], ["Image"] = "$nofilterresults", ["BackgroundTransparency"] = 1}]
       90 GETIMPORT                        R19 K46 [UDim2.fromOffset]
       92 MOVE                             R20 R7
       93 MOVE                             R21 R7
       94 CALL                             R19 2 1
       95 SETTABLEKS                       R19 R18 K22 ["Size"]
       97 CALL                             R16 2 1
       98 MOVE                             R17 R2
       99 LOADK                            R18 K47 ["> #Description"]
      100 DUPTABLE                         R19 K52 [{"TextXAlignment", "TextColor3", "TextSize", "Font"}]
      101 GETIMPORT                        R20 K55 [Enum.TextXAlignment.Center]
      103 SETTABLEKS                       R20 R19 K48 ["TextXAlignment"]
      105 JUMPIFNOT                        R9 ; [+2]
      106 LOADK                            R20 K56 ["$FoundationColorsContentEmphasis"]
      107 JUMP                             ; [+1]
      108 LOADK                            R20 K57 ["$TextPrimary"]
      109 SETTABLEKS                       R20 R19 K49 ["TextColor3"]
      111 GETTABLEKS                       R20 R3 K58 ["normalFontSize"]
      113 SETTABLEKS                       R20 R19 K50 ["TextSize"]
      115 GETTABLEKS                       R20 R3 K59 ["boldedFont"]
      117 SETTABLEKS                       R20 R19 K51 ["Font"]
      119 CALL                             R17 2 1
      120 MOVE                             R18 R2
      121 LOADK                            R19 K60 ["> #Edit"]
      122 DUPTABLE                         R20 K64 [{["AutoButtonColor"] = False, ["TextColor3"], ["BackgroundColor3"] = "$SecondaryMain"}]
      123 JUMPIFNOT                        R9 ; [+2]
      124 LOADK                            R21 K56 ["$FoundationColorsContentEmphasis"]
      125 JUMP                             ; [+1]
      126 LOADK                            R21 K57 ["$TextPrimary"]
      127 SETTABLEKS                       R21 R20 K49 ["TextColor3"]
      129 NEWTABLE                         R21 0 3
      131 MOVE                             R22 R2
      132 LOADK                            R23 K65 ["::UICorner"]
      133 DUPTABLE                         R24 K67 [{"CornerRadius"}]
      134 GETIMPORT                        R25 K35 [UDim.new]
      136 LOADN                            R26 0
      137 MOVE                             R27 R6
      138 CALL                             R25 2 1
      139 SETTABLEKS                       R25 R24 K66 ["CornerRadius"]
      141 CALL                             R22 2 1
      142 MOVE                             R23 R2
      143 LOADK                            R24 K30 ["::UIPadding"]
      144 DUPTABLE                         R25 K72 [{"PaddingRight", "PaddingLeft", "PaddingTop", "PaddingBottom"}]
      145 GETIMPORT                        R26 K35 [UDim.new]
      147 LOADN                            R27 0
      148 MOVE                             R28 R4
      149 CALL                             R26 2 1
      150 SETTABLEKS                       R26 R25 K68 ["PaddingRight"]
      152 GETIMPORT                        R26 K35 [UDim.new]
      154 LOADN                            R27 0
      155 MOVE                             R28 R4
      156 CALL                             R26 2 1
      157 SETTABLEKS                       R26 R25 K69 ["PaddingLeft"]
      159 GETIMPORT                        R26 K35 [UDim.new]
      161 LOADN                            R27 0
      162 MOVE                             R28 R5
      163 CALL                             R26 2 1
      164 SETTABLEKS                       R26 R25 K70 ["PaddingTop"]
      166 GETIMPORT                        R26 K35 [UDim.new]
      168 LOADN                            R27 0
      169 MOVE                             R28 R5
      170 CALL                             R26 2 1
      171 SETTABLEKS                       R26 R25 K71 ["PaddingBottom"]
      173 CALL                             R23 2 1
      174 MOVE                             R24 R2
      175 LOADK                            R25 K73 [":hover"]
      176 DUPTABLE                         R26 K75 [{["BackgroundColor3"] = "$SecondaryHoverBackground"}]
      177 CALL                             R24 2 -1
      178 SETLIST                          R21 R22 -1 [1]
      180 CALL                             R18 3 -1
      181 SETLIST                          R13 R14 -1 [1]
      183 CALL                             R10 3 -1
      184 RETURN                           R10 -1
