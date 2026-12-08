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
       23 LOADK                            R4 K9 [".Component-NotificationText"]
       24 DUPTABLE                         R5 K15 [{["AutomaticSize"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0}]
       25 GETIMPORT                        R6 K18 [Enum.AutomaticSize.Y]
       27 SETTABLEKS                       R6 R5 K10 ["AutomaticSize"]
       29 NEWTABLE                         R6 0 3
       31 MOVE                             R7 R2
       32 LOADK                            R8 K19 ["> #Subject"]
       33 DUPTABLE                         R9 K32 [{["RichText"] = True, ["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["TextColor3"] = "$TextPrimary", ["TextSize"] = "$CardSubjectTextSize", ["Font"], ["TextWrapped"] = True, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
       34 GETIMPORT                        R10 K35 [UDim2.fromScale]
       36 LOADN                            R11 1
       37 LOADN                            R12 0
       38 CALL                             R10 2 1
       39 SETTABLEKS                       R10 R9 K22 ["Size"]
       41 GETIMPORT                        R10 K18 [Enum.AutomaticSize.Y]
       43 SETTABLEKS                       R10 R9 K10 ["AutomaticSize"]
       45 GETIMPORT                        R10 K37 [Enum.Font.SourceSans]
       47 SETTABLEKS                       R10 R9 K27 ["Font"]
       49 GETIMPORT                        R10 K39 [Enum.TextTruncate.AtEnd]
       51 SETTABLEKS                       R10 R9 K29 ["TextTruncate"]
       53 GETIMPORT                        R10 K41 [Enum.TextXAlignment.Left]
       55 SETTABLEKS                       R10 R9 K30 ["TextXAlignment"]
       57 GETIMPORT                        R10 K43 [Enum.TextYAlignment.Top]
       59 SETTABLEKS                       R10 R9 K31 ["TextYAlignment"]
       61 NEWTABLE                         R10 0 1
       63 MOVE                             R11 R2
       64 LOADK                            R12 K44 ["::UISizeConstraint"]
       65 DUPTABLE                         R13 K47 [{"MaxSize", "MinSize"}]
       66 GETIMPORT                        R14 K50 [Vector2.new]
       68 LOADK                            R15 K51 [Infinity]
       69 LOADN                            R16 36
       70 CALL                             R14 2 1
       71 SETTABLEKS                       R14 R13 K45 ["MaxSize"]
       73 GETIMPORT                        R14 K50 [Vector2.new]
       75 LOADN                            R15 0
       76 LOADN                            R16 18
       77 CALL                             R14 2 1
       78 SETTABLEKS                       R14 R13 K46 ["MinSize"]
       80 CALL                             R11 2 -1
       81 SETLIST                          R10 R11 -1 [1]
       83 CALL                             R7 3 1
       84 MOVE                             R8 R2
       85 LOADK                            R9 K52 ["> #Subline"]
       86 DUPTABLE                         R10 K55 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["TextColor3"] = "$TextSecondary", ["TextSize"] = 18, ["Font"], ["TextWrapped"] = True, ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
       87 GETIMPORT                        R11 K35 [UDim2.fromScale]
       89 LOADN                            R12 1
       90 LOADN                            R13 0
       91 CALL                             R11 2 1
       92 SETTABLEKS                       R11 R10 K22 ["Size"]
       94 GETIMPORT                        R11 K18 [Enum.AutomaticSize.Y]
       96 SETTABLEKS                       R11 R10 K10 ["AutomaticSize"]
       98 GETIMPORT                        R11 K37 [Enum.Font.SourceSans]
      100 SETTABLEKS                       R11 R10 K27 ["Font"]
      102 GETIMPORT                        R11 K39 [Enum.TextTruncate.AtEnd]
      104 SETTABLEKS                       R11 R10 K29 ["TextTruncate"]
      106 GETIMPORT                        R11 K41 [Enum.TextXAlignment.Left]
      108 SETTABLEKS                       R11 R10 K30 ["TextXAlignment"]
      110 GETIMPORT                        R11 K43 [Enum.TextYAlignment.Top]
      112 SETTABLEKS                       R11 R10 K31 ["TextYAlignment"]
      114 NEWTABLE                         R11 0 1
      116 MOVE                             R12 R2
      117 LOADK                            R13 K44 ["::UISizeConstraint"]
      118 DUPTABLE                         R14 K47 [{"MaxSize", "MinSize"}]
      119 GETIMPORT                        R15 K50 [Vector2.new]
      121 LOADK                            R16 K51 [Infinity]
      122 LOADN                            R17 36
      123 CALL                             R15 2 1
      124 SETTABLEKS                       R15 R14 K45 ["MaxSize"]
      126 GETIMPORT                        R15 K50 [Vector2.new]
      128 LOADN                            R16 0
      129 LOADN                            R17 18
      130 CALL                             R15 2 1
      131 SETTABLEKS                       R15 R14 K46 ["MinSize"]
      133 CALL                             R12 2 -1
      134 SETLIST                          R11 R12 -1 [1]
      136 CALL                             R8 3 1
      137 MOVE                             R9 R2
      138 LOADK                            R10 K56 ["> #ElapsedTime"]
      139 DUPTABLE                         R11 K58 [{["Size"], ["AutomaticSize"], ["BackgroundTransparency"] = 1, ["TextColor3"] = "$TextSecondary", ["TextSize"] = 15, ["Font"], ["TextTruncate"], ["TextXAlignment"], ["TextYAlignment"]}]
      140 GETIMPORT                        R12 K35 [UDim2.fromScale]
      142 LOADN                            R13 1
      143 LOADN                            R14 0
      144 CALL                             R12 2 1
      145 SETTABLEKS                       R12 R11 K22 ["Size"]
      147 GETIMPORT                        R12 K18 [Enum.AutomaticSize.Y]
      149 SETTABLEKS                       R12 R11 K10 ["AutomaticSize"]
      151 GETIMPORT                        R12 K37 [Enum.Font.SourceSans]
      153 SETTABLEKS                       R12 R11 K27 ["Font"]
      155 GETIMPORT                        R12 K39 [Enum.TextTruncate.AtEnd]
      157 SETTABLEKS                       R12 R11 K29 ["TextTruncate"]
      159 GETIMPORT                        R12 K41 [Enum.TextXAlignment.Left]
      161 SETTABLEKS                       R12 R11 K30 ["TextXAlignment"]
      163 GETIMPORT                        R12 K43 [Enum.TextYAlignment.Top]
      165 SETTABLEKS                       R12 R11 K31 ["TextYAlignment"]
      167 CALL                             R9 2 -1
      168 SETLIST                          R6 R7 -1 [1]
      170 CALL                             R3 3 -1
      171 RETURN                           R3 -1
