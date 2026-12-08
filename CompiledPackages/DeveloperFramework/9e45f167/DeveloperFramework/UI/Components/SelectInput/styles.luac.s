MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Styling"]
       13 GETTABLEKS                       R2 R2 K8 ["createStyleRule"]
       15 CALL                             R1 1 1
       16 MOVE                             R2 R1
       17 LOADK                            R3 K9 [".Component-SelectInput"]
       18 DUPTABLE                         R4 K17 [{["AutoButtonColor"] = False, ["BackgroundTransparency"] = 1, ["Size"], ["Text"] = ""}]
       19 GETIMPORT                        R5 K20 [UDim2.fromOffset]
       21 LOADN                            R6 240
       22 LOADN                            R7 32
       23 CALL                             R5 2 1
       24 SETTABLEKS                       R5 R4 K14 ["Size"]
       26 NEWTABLE                         R5 0 4
       28 MOVE                             R6 R1
       29 LOADK                            R7 K21 ["> TextButton"]
       30 DUPTABLE                         R8 K22 [{["BackgroundTransparency"] = 1, ["Size"]}]
       31 GETIMPORT                        R9 K24 [UDim2.new]
       33 LOADN                            R10 1
       34 LOADN                            R11 0
       35 LOADN                            R12 0
       36 LOADN                            R13 32
       37 CALL                             R9 4 1
       38 SETTABLEKS                       R9 R8 K14 ["Size"]
       40 NEWTABLE                         R9 0 5
       42 MOVE                             R10 R1
       43 LOADK                            R11 K25 ["> #SelectedItemIcon"]
       44 DUPTABLE                         R12 K28 [{"AnchorPoint", "Position"}]
       45 GETIMPORT                        R13 K30 [Vector2.new]
       47 LOADN                            R14 0
       48 LOADK                            R15 K31 [0.5]
       49 CALL                             R13 2 1
       50 SETTABLEKS                       R13 R12 K26 ["AnchorPoint"]
       52 GETIMPORT                        R13 K24 [UDim2.new]
       54 LOADN                            R14 0
       55 LOADN                            R15 10
       56 LOADK                            R16 K31 [0.5]
       57 LOADN                            R17 0
       58 CALL                             R13 4 1
       59 SETTABLEKS                       R13 R12 K27 ["Position"]
       61 CALL                             R10 2 1
       62 MOVE                             R11 R1
       63 LOADK                            R12 K32 ["> #SelectedItemText"]
       64 DUPTABLE                         R13 K33 [{"Position", "Size"}]
       65 GETIMPORT                        R14 K20 [UDim2.fromOffset]
       67 LOADN                            R15 10
       68 LOADN                            R16 0
       69 CALL                             R14 2 1
       70 SETTABLEKS                       R14 R13 K27 ["Position"]
       72 GETIMPORT                        R14 K24 [UDim2.new]
       74 LOADN                            R15 1
       75 LOADN                            R16 -30
       76 LOADN                            R17 1
       77 LOADN                            R18 -2
       78 CALL                             R14 4 1
       79 SETTABLEKS                       R14 R13 K14 ["Size"]
       81 CALL                             R11 2 1
       82 MOVE                             R12 R1
       83 LOADK                            R13 K34 ["> #SelectArrow"]
       84 DUPTABLE                         R14 K35 [{"AnchorPoint", "Size", "Position"}]
       85 GETIMPORT                        R15 K30 [Vector2.new]
       87 LOADN                            R16 1
       88 LOADK                            R17 K31 [0.5]
       89 CALL                             R15 2 1
       90 SETTABLEKS                       R15 R14 K26 ["AnchorPoint"]
       92 GETIMPORT                        R15 K20 [UDim2.fromOffset]
       94 LOADN                            R16 12
       95 LOADN                            R17 12
       96 CALL                             R15 2 1
       97 SETTABLEKS                       R15 R14 K14 ["Size"]
       99 GETIMPORT                        R15 K24 [UDim2.new]
      101 LOADN                            R16 1
      102 LOADN                            R17 -5
      103 LOADK                            R18 K31 [0.5]
      104 LOADN                            R19 0
      105 CALL                             R15 4 1
      106 SETTABLEKS                       R15 R14 K27 ["Position"]
      108 CALL                             R12 2 1
      109 MOVE                             R13 R1
      110 LOADK                            R14 K36 [".Placeholder > #SelectedItemText"]
      111 DUPTABLE                         R15 K39 [{["TextColor"] = "$TextSecondary"}]
      112 CALL                             R13 2 1
      113 MOVE                             R14 R1
      114 LOADK                            R15 K40 [".HasIcon > #SelectedItemText"]
      115 DUPTABLE                         R16 K33 [{"Position", "Size"}]
      116 GETIMPORT                        R17 K20 [UDim2.fromOffset]
      118 LOADN                            R18 36
      119 LOADN                            R19 0
      120 CALL                             R17 2 1
      121 SETTABLEKS                       R17 R16 K27 ["Position"]
      123 GETIMPORT                        R17 K24 [UDim2.new]
      125 LOADN                            R18 1
      126 LOADN                            R19 -46
      127 LOADN                            R20 1
      128 LOADN                            R21 -2
      129 CALL                             R17 4 1
      130 SETTABLEKS                       R17 R16 K14 ["Size"]
      132 CALL                             R14 2 -1
      133 SETLIST                          R9 R10 -1 [1]
      135 CALL                             R6 3 1
      136 MOVE                             R7 R1
      137 LOADK                            R8 K41 [".HasError"]
      138 DUPTABLE                         R9 K42 [{"Size"}]
      139 GETIMPORT                        R10 K20 [UDim2.fromOffset]
      141 LOADN                            R11 240
      142 LOADN                            R12 64
      143 CALL                             R10 2 1
      144 SETTABLEKS                       R10 R9 K14 ["Size"]
      146 CALL                             R7 2 1
      147 MOVE                             R8 R1
      148 LOADK                            R9 K43 ["> ImageButton"]
      149 DUPTABLE                         R10 K46 [{["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/StudioToolbox/ArrowDownIconWhite.png", ["Size"]}]
      150 GETIMPORT                        R11 K48 [UDim2.fromScale]
      152 LOADN                            R12 1
      153 LOADN                            R13 1
      154 CALL                             R11 2 1
      155 SETTABLEKS                       R11 R10 K14 ["Size"]
      157 CALL                             R8 2 1
      158 MOVE                             R9 R1
      159 LOADK                            R10 K49 [".modern"]
      160 NEWTABLE                         R11 0 0
      162 NEWTABLE                         R12 0 2
      164 MOVE                             R13 R1
      165 LOADK                            R14 K50 [">> #SelectedItemText"]
      166 DUPTABLE                         R15 K52 [{"Font"}]
      167 GETIMPORT                        R16 K55 [Enum.Font.BuilderSansBold]
      169 SETTABLEKS                       R16 R15 K51 ["Font"]
      171 CALL                             R13 2 1
      172 MOVE                             R14 R1
      173 LOADK                            R15 K56 [">> .Component-SelectInput-Selection"]
      174 DUPTABLE                         R16 K60 [{["BackgroundColor3"] = "$Gray70", ["BackgroundTransparency"] = 0}]
      175 NEWTABLE                         R17 0 3
      177 MOVE                             R18 R1
      178 LOADK                            R19 K61 ["::UICorner"]
      179 DUPTABLE                         R20 K63 [{"CornerRadius"}]
      180 GETIMPORT                        R21 K65 [UDim.new]
      182 LOADN                            R22 0
      183 LOADN                            R23 8
      184 CALL                             R21 2 1
      185 SETTABLEKS                       R21 R20 K62 ["CornerRadius"]
      187 CALL                             R18 2 1
      188 MOVE                             R19 R1
      189 LOADK                            R20 K66 ["::UIStroke"]
      190 DUPTABLE                         R21 K68 [{["Thickness"] = 0}]
      191 CALL                             R19 2 1
      192 MOVE                             R20 R1
      193 LOADK                            R21 K69 [":hover"]
      194 DUPTABLE                         R22 K71 [{["BackgroundColor3"] = "$SelectInputHoverBackground", ["BackgroundTransparency"] = 0}]
      195 CALL                             R20 2 -1
      196 SETLIST                          R17 R18 -1 [1]
      198 CALL                             R14 3 -1
      199 SETLIST                          R12 R13 -1 [1]
      201 CALL                             R9 3 -1
      202 SETLIST                          R5 R6 -1 [1]
      204 DUPTABLE                         R6 K79 [{["ArrowOffset"] = 22, ["ErrorHeight"] = 32, ["Height"] = 32, ["IconOffset"] = 26}]
      205 CALL                             R2 4 -1
      206 RETURN                           R2 -1
