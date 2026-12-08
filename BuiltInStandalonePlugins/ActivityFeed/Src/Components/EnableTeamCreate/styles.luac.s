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
       31 GETTABLEKS                       R4 R3 K12 ["defaultPadding"]
       33 GETTABLEKS                       R5 R3 K13 ["buttonPaddingVertical"]
       35 GETTABLEKS                       R6 R3 K14 ["buttonPaddingHorizontal"]
       37 GETTABLEKS                       R7 R3 K15 ["largeIconSize"]
       39 GETTABLEKS                       R8 R3 K16 ["normalFontSize"]
       41 GETTABLEKS                       R9 R3 K17 ["boldedFont"]
       43 GETTABLEKS                       R10 R3 K18 ["emptyScreenContentPaddingPercentage"]
       45 GETIMPORT                        R11 K20 [game]
       47 LOADK                            R13 K21 ["ActivityHistoryCompactUI"]
       48 NAMECALL                         R11 R11 K22 ["GetFastFlag"]
       50 CALL                             R11 2 1
       51 MOVE                             R12 R2
       52 LOADK                            R13 K23 [".Component-EnableTeamCreate"]
       53 DUPTABLE                         R14 K26 [{"Size", "BackgroundColor3"}]
       54 GETIMPORT                        R15 K29 [UDim2.fromScale]
       56 LOADN                            R16 1
       57 LOADN                            R17 1
       58 CALL                             R15 2 1
       59 SETTABLEKS                       R15 R14 K24 ["Size"]
       61 JUMPIFNOT                        R11 ; [+2]
       62 LOADK                            R15 K30 ["$FoundationColorsBackgroundPaper"]
       63 JUMP                             ; [+1]
       64 LOADK                            R15 K31 ["$BackgroundPaper"]
       65 SETTABLEKS                       R15 R14 K25 ["BackgroundColor3"]
       67 NEWTABLE                         R15 0 5
       69 MOVE                             R16 R2
       70 LOADK                            R17 K32 ["::UIPadding"]
       71 DUPTABLE                         R18 K34 [{"PaddingTop"}]
       72 GETIMPORT                        R19 K37 [UDim.new]
       74 MOVE                             R20 R10
       75 LOADN                            R21 0
       76 CALL                             R19 2 1
       77 SETTABLEKS                       R19 R18 K33 ["PaddingTop"]
       79 CALL                             R16 2 1
       80 MOVE                             R17 R2
       81 LOADK                            R18 K38 ["::UIListLayout"]
       82 DUPTABLE                         R19 K40 [{"Padding"}]
       83 GETIMPORT                        R20 K37 [UDim.new]
       85 LOADN                            R21 0
       86 MOVE                             R22 R4
       87 CALL                             R20 2 1
       88 SETTABLEKS                       R20 R19 K39 ["Padding"]
       90 CALL                             R17 2 1
       91 MOVE                             R18 R2
       92 LOADK                            R19 K41 ["> #UnsavedExperienceIcon"]
       93 DUPTABLE                         R20 K46 [{["Size"], ["Image"] = "$unsavedexperience", ["BackgroundTransparency"] = 1}]
       94 GETIMPORT                        R21 K48 [UDim2.fromOffset]
       96 MOVE                             R22 R7
       97 MOVE                             R23 R7
       98 CALL                             R21 2 1
       99 SETTABLEKS                       R21 R20 K24 ["Size"]
      101 CALL                             R18 2 1
      102 MOVE                             R19 R2
      103 LOADK                            R20 K49 ["> #Text"]
      104 DUPTABLE                         R21 K54 [{"TextXAlignment", "TextColor3", "TextSize", "Font"}]
      105 GETIMPORT                        R22 K57 [Enum.TextXAlignment.Center]
      107 SETTABLEKS                       R22 R21 K50 ["TextXAlignment"]
      109 JUMPIFNOT                        R11 ; [+2]
      110 LOADK                            R22 K58 ["$FoundationColorsContentEmphasis"]
      111 JUMP                             ; [+1]
      112 LOADK                            R22 K59 ["$TextPrimary"]
      113 SETTABLEKS                       R22 R21 K51 ["TextColor3"]
      115 SETTABLEKS                       R8 R21 K52 ["TextSize"]
      117 SETTABLEKS                       R9 R21 K53 ["Font"]
      119 CALL                             R19 2 1
      120 MOVE                             R20 R2
      121 LOADK                            R21 K60 ["> #Button"]
      122 DUPTABLE                         R22 K63 [{["BackgroundColor3"] = "$PrimaryMain", ["TextColor3"] = "$TextContrast", ["TextSize"]}]
      123 SETTABLEKS                       R8 R22 K52 ["TextSize"]
      125 NEWTABLE                         R23 0 2
      127 MOVE                             R24 R2
      128 LOADK                            R25 K32 ["::UIPadding"]
      129 DUPTABLE                         R26 K67 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
      130 GETIMPORT                        R27 K37 [UDim.new]
      132 LOADN                            R28 0
      133 MOVE                             R29 R5
      134 CALL                             R27 2 1
      135 SETTABLEKS                       R27 R26 K33 ["PaddingTop"]
      137 GETIMPORT                        R27 K37 [UDim.new]
      139 LOADN                            R28 0
      140 MOVE                             R29 R5
      141 CALL                             R27 2 1
      142 SETTABLEKS                       R27 R26 K64 ["PaddingBottom"]
      144 GETIMPORT                        R27 K37 [UDim.new]
      146 LOADN                            R28 0
      147 MOVE                             R29 R6
      148 CALL                             R27 2 1
      149 SETTABLEKS                       R27 R26 K65 ["PaddingLeft"]
      151 GETIMPORT                        R27 K37 [UDim.new]
      153 LOADN                            R28 0
      154 MOVE                             R29 R6
      155 CALL                             R27 2 1
      156 SETTABLEKS                       R27 R26 K66 ["PaddingRight"]
      158 CALL                             R24 2 1
      159 MOVE                             R25 R2
      160 LOADK                            R26 K68 [":hover"]
      161 DUPTABLE                         R27 K70 [{["BackgroundColor3"] = "$PrimaryHoverBackground"}]
      162 CALL                             R25 2 -1
      163 SETLIST                          R23 R24 -1 [1]
      165 CALL                             R20 3 -1
      166 SETLIST                          R15 R16 -1 [1]
      168 CALL                             R12 3 -1
      169 RETURN                           R12 -1
