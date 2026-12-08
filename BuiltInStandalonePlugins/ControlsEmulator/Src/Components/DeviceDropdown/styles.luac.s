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
       24 GETTABLEKS                       R3 R3 K9 ["StyleConstants"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R1 K10 ["Styling"]
       29 GETTABLEKS                       R3 R3 K11 ["createStyleRule"]
       31 GETTABLEKS                       R4 R2 K12 ["deviceHeaderHeight"]
       33 MOVE                             R5 R3
       34 LOADK                            R6 K13 [".Component-DeviceDropdown"]
       35 DUPTABLE                         R7 K22 [{["Size"], ["Position"], ["BorderSizePixel"] = 1, ["BorderColor3"] = "$BackgroundDefault", ["BackgroundColor3"] = "$BackgroundPaper"}]
       36 GETIMPORT                        R8 K25 [UDim2.fromOffset]
       38 LOADN                            R9 200
       39 SUBK                             R10 R4 K26 [10]
       40 CALL                             R8 2 1
       41 SETTABLEKS                       R8 R7 K14 ["Size"]
       43 GETIMPORT                        R8 K28 [UDim2.new]
       45 LOADN                            R9 0
       46 LOADN                            R10 0
       47 LOADN                            R11 0
       48 LOADN                            R12 0
       49 CALL                             R8 4 1
       50 SETTABLEKS                       R8 R7 K15 ["Position"]
       52 NEWTABLE                         R8 0 6
       54 MOVE                             R9 R3
       55 LOADK                            R10 K29 ["::UICorner"]
       56 DUPTABLE                         R11 K31 [{"CornerRadius"}]
       57 GETIMPORT                        R12 K33 [UDim.new]
       59 LOADN                            R13 0
       60 GETTABLEKS                       R14 R2 K34 ["deviceSelectorCornerRadius"]
       62 CALL                             R12 2 1
       63 SETTABLEKS                       R12 R11 K30 ["CornerRadius"]
       65 CALL                             R9 2 1
       66 MOVE                             R10 R3
       67 LOADK                            R11 K35 [":hover"]
       68 DUPTABLE                         R12 K37 [{["BackgroundColor3"] = "$ActionHover"}]
       69 CALL                             R10 2 1
       70 MOVE                             R11 R3
       71 LOADK                            R12 K38 ["::UIPadding"]
       72 DUPTABLE                         R13 K40 [{"PaddingLeft"}]
       73 GETIMPORT                        R14 K33 [UDim.new]
       75 LOADN                            R15 0
       76 LOADN                            R16 8
       77 CALL                             R14 2 1
       78 SETTABLEKS                       R14 R13 K39 ["PaddingLeft"]
       80 CALL                             R11 2 1
       81 MOVE                             R12 R3
       82 LOADK                            R13 K41 ["> #Selected"]
       83 DUPTABLE                         R14 K46 [{["TextColor3"] = "$TextPrimary", ["TextSize"], ["TextXAlignment"]}]
       84 GETTABLEKS                       R15 R2 K47 ["normalFontSize"]
       86 SETTABLEKS                       R15 R14 K44 ["TextSize"]
       88 GETIMPORT                        R15 K50 [Enum.TextXAlignment.Left]
       90 SETTABLEKS                       R15 R14 K45 ["TextXAlignment"]
       92 CALL                             R12 2 1
       93 MOVE                             R13 R3
       94 LOADK                            R14 K51 ["> #Menu"]
       95 DUPTABLE                         R15 K52 [{["TextColor3"] = "$TextPrimary", ["TextSize"]}]
       96 GETTABLEKS                       R16 R2 K47 ["normalFontSize"]
       98 SETTABLEKS                       R16 R15 K44 ["TextSize"]
      100 CALL                             R13 2 1
      101 MOVE                             R14 R3
      102 LOADK                            R15 K53 ["> #ButtonContainer"]
      103 DUPTABLE                         R16 K54 [{"Position", "Size"}]
      104 GETIMPORT                        R17 K28 [UDim2.new]
      106 LOADN                            R18 1
      107 LOADN                            R19 -16
      108 LOADN                            R20 0
      109 LOADN                            R21 0
      110 CALL                             R17 4 1
      111 SETTABLEKS                       R17 R16 K15 ["Position"]
      113 GETIMPORT                        R17 K28 [UDim2.new]
      115 LOADN                            R18 0
      116 LOADN                            R19 16
      117 LOADN                            R20 1
      118 LOADN                            R21 0
      119 CALL                             R17 4 1
      120 SETTABLEKS                       R17 R16 K14 ["Size"]
      122 NEWTABLE                         R17 0 1
      124 MOVE                             R18 R3
      125 LOADK                            R19 K55 ["> #OpenSelectorButton"]
      126 DUPTABLE                         R20 K59 [{["Size"], ["AnchorPoint"], ["Position"], ["BorderSizePixel"] = 0, ["BackgroundTransparency"] = 1}]
      127 GETIMPORT                        R21 K25 [UDim2.fromOffset]
      129 LOADN                            R22 16
      130 LOADN                            R23 16
      131 CALL                             R21 2 1
      132 SETTABLEKS                       R21 R20 K14 ["Size"]
      134 GETIMPORT                        R21 K61 [Vector2.new]
      136 LOADK                            R22 K62 [0.5]
      137 LOADK                            R23 K62 [0.5]
      138 CALL                             R21 2 1
      139 SETTABLEKS                       R21 R20 K56 ["AnchorPoint"]
      141 GETIMPORT                        R21 K64 [UDim2.fromScale]
      143 LOADK                            R22 K62 [0.5]
      144 LOADK                            R23 K62 [0.5]
      145 CALL                             R21 2 1
      146 SETTABLEKS                       R21 R20 K15 ["Position"]
      148 NEWTABLE                         R21 0 2
      150 MOVE                             R22 R3
      151 LOADK                            R23 K65 [".Open"]
      152 DUPTABLE                         R24 K68 [{["Image"] = "$DownArrow"}]
      153 CALL                             R22 2 1
      154 MOVE                             R23 R3
      155 LOADK                            R24 K69 [".Close"]
      156 DUPTABLE                         R25 K71 [{["Image"] = "$RightArrow"}]
      157 CALL                             R23 2 -1
      158 SETLIST                          R21 R22 -1 [1]
      160 CALL                             R18 3 -1
      161 SETLIST                          R17 R18 -1 [1]
      163 CALL                             R14 3 -1
      164 SETLIST                          R8 R9 -1 [1]
      166 CALL                             R5 3 -1
      167 RETURN                           R5 -1
