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
       33 GETTABLEKS                       R5 R3 K13 ["detailFontSize"]
       35 DIVRK                            R6 K14 [16] R5
       36 GETIMPORT                        R7 K16 [game]
       38 LOADK                            R9 K17 ["ActivityHistoryCompactUI"]
       39 NAMECALL                         R7 R7 K18 ["GetFastFlag"]
       41 CALL                             R7 2 1
       42 MOVE                             R8 R2
       43 LOADK                            R9 K19 [".Component-Tooltip"]
       44 DUPTABLE                         R10 K27 [{["BackgroundColor3"], ["BorderSizePixel"] = 1, ["BorderColor3"], ["Position"], ["Size"], ["AutomaticSize"]}]
       45 JUMPIFNOT                        R7 ; [+2]
       46 LOADK                            R11 K28 ["$FoundationColorsShift100"]
       47 JUMP                             ; [+1]
       48 LOADK                            R11 K29 ["$ForegroundContrast"]
       49 SETTABLEKS                       R11 R10 K20 ["BackgroundColor3"]
       51 JUMPIFNOT                        R7 ; [+2]
       52 LOADK                            R11 K30 ["$FoundationColorsShift300"]
       53 JUMP                             ; [+1]
       54 LOADK                            R11 K31 ["$Divider"]
       55 SETTABLEKS                       R11 R10 K23 ["BorderColor3"]
       57 GETIMPORT                        R11 K34 [UDim2.fromScale]
       59 LOADN                            R12 0
       60 LOADN                            R13 1
       61 CALL                             R11 2 1
       62 SETTABLEKS                       R11 R10 K24 ["Position"]
       64 GETIMPORT                        R11 K34 [UDim2.fromScale]
       66 LOADK                            R12 K35 [0.5]
       67 LOADN                            R13 0
       68 CALL                             R11 2 1
       69 SETTABLEKS                       R11 R10 K25 ["Size"]
       71 GETIMPORT                        R11 K38 [Enum.AutomaticSize.Y]
       73 SETTABLEKS                       R11 R10 K26 ["AutomaticSize"]
       75 NEWTABLE                         R11 0 3
       77 MOVE                             R12 R2
       78 LOADK                            R13 K39 ["::UIPadding"]
       79 DUPTABLE                         R14 K44 [{"PaddingTop", "PaddingBottom", "PaddingLeft", "PaddingRight"}]
       80 GETIMPORT                        R15 K47 [UDim.new]
       82 LOADN                            R16 0
       83 MOVE                             R17 R4
       84 CALL                             R15 2 1
       85 SETTABLEKS                       R15 R14 K40 ["PaddingTop"]
       87 GETIMPORT                        R15 K47 [UDim.new]
       89 LOADN                            R16 0
       90 MOVE                             R17 R4
       91 CALL                             R15 2 1
       92 SETTABLEKS                       R15 R14 K41 ["PaddingBottom"]
       94 GETIMPORT                        R15 K47 [UDim.new]
       96 LOADN                            R16 0
       97 MOVE                             R17 R4
       98 CALL                             R15 2 1
       99 SETTABLEKS                       R15 R14 K42 ["PaddingLeft"]
      101 GETIMPORT                        R15 K47 [UDim.new]
      103 LOADN                            R16 0
      104 MOVE                             R17 R4
      105 CALL                             R15 2 1
      106 SETTABLEKS                       R15 R14 K43 ["PaddingRight"]
      108 CALL                             R12 2 1
      109 MOVE                             R13 R2
      110 LOADK                            R14 K48 ["::UIListLayout"]
      111 DUPTABLE                         R15 K50 [{"Padding"}]
      112 GETIMPORT                        R16 K47 [UDim.new]
      114 LOADN                            R17 0
      115 MOVE                             R18 R4
      116 CALL                             R16 2 1
      117 SETTABLEKS                       R16 R15 K49 ["Padding"]
      119 CALL                             R13 2 1
      120 MOVE                             R14 R2
      121 LOADK                            R15 K51 ["> TextLabel"]
      122 DUPTABLE                         R16 K59 [{["TextColor3"], ["TextXAlignment"], ["TextYAlignment"], ["TextSize"], ["TextWrapped"] = True, ["LineHeight"]}]
      123 JUMPIFNOT                        R7 ; [+2]
      124 LOADK                            R17 K60 ["$FoundationColorsContentEmphasis"]
      125 JUMP                             ; [+1]
      126 LOADK                            R17 K61 ["$TextPrimary"]
      127 SETTABLEKS                       R17 R16 K52 ["TextColor3"]
      129 GETIMPORT                        R17 K63 [Enum.TextXAlignment.Left]
      131 SETTABLEKS                       R17 R16 K53 ["TextXAlignment"]
      133 GETIMPORT                        R17 K65 [Enum.TextYAlignment.Center]
      135 SETTABLEKS                       R17 R16 K54 ["TextYAlignment"]
      137 SETTABLEKS                       R5 R16 K55 ["TextSize"]
      139 SETTABLEKS                       R6 R16 K58 ["LineHeight"]
      141 CALL                             R14 2 -1
      142 SETLIST                          R11 R12 -1 [1]
      144 CALL                             R8 3 -1
      145 RETURN                           R8 -1
