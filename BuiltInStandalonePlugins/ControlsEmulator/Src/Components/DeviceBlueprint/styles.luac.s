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
       31 MOVE                             R4 R3
       32 LOADK                            R5 K12 [".Component-DeviceBlueprint"]
       33 DUPTABLE                         R6 K19 [{["BorderSizePixel"] = 0, ["BackgroundColor3"] = "$BlueprintBackgroundColor", ["Position"], ["AnchorPoint"]}]
       34 GETIMPORT                        R7 K22 [UDim2.fromScale]
       36 LOADK                            R8 K23 [0.5]
       37 LOADN                            R9 0
       38 CALL                             R7 2 1
       39 SETTABLEKS                       R7 R6 K17 ["Position"]
       41 GETIMPORT                        R7 K26 [Vector2.new]
       43 LOADK                            R8 K23 [0.5]
       44 LOADN                            R9 0
       45 CALL                             R7 2 1
       46 SETTABLEKS                       R7 R6 K18 ["AnchorPoint"]
       48 NEWTABLE                         R7 0 7
       50 MOVE                             R8 R3
       51 LOADK                            R9 K27 ["::UIAspectRatioConstraint"]
       52 DUPTABLE                         R10 K30 [{["AspectRatio"] = 1.5}]
       53 CALL                             R8 2 1
       54 MOVE                             R9 R3
       55 LOADK                            R10 K31 ["::UISizeConstraint"]
       56 DUPTABLE                         R11 K34 [{"MaxSize", "MinSize"}]
       57 GETIMPORT                        R12 K26 [Vector2.new]
       59 LOADN                            R13 10000
       60 LOADN                            R14 420
       61 CALL                             R12 2 1
       62 SETTABLEKS                       R12 R11 K32 ["MaxSize"]
       64 GETIMPORT                        R12 K26 [Vector2.new]
       66 LOADN                            R13 300
       67 LOADN                            R14 200
       68 CALL                             R12 2 1
       69 SETTABLEKS                       R12 R11 K33 ["MinSize"]
       71 CALL                             R9 2 1
       72 MOVE                             R10 R3
       73 LOADK                            R11 K35 ["::UIListLayout"]
       74 DUPTABLE                         R12 K39 [{"SortOrder", "HorizontalAlignment", "FillDirection"}]
       75 GETIMPORT                        R13 K42 [Enum.SortOrder.LayoutOrder]
       77 SETTABLEKS                       R13 R12 K36 ["SortOrder"]
       79 GETIMPORT                        R13 K44 [Enum.HorizontalAlignment.Center]
       81 SETTABLEKS                       R13 R12 K37 ["HorizontalAlignment"]
       83 GETIMPORT                        R13 K46 [Enum.FillDirection.Vertical]
       85 SETTABLEKS                       R13 R12 K38 ["FillDirection"]
       87 CALL                             R10 2 1
       88 MOVE                             R11 R3
       89 LOADK                            R12 K47 ["> #ControllerLayout"]
       90 DUPTABLE                         R13 K48 [{["BackgroundColor3"] = "$BlueprintBackgroundColor"}]
       91 NEWTABLE                         R14 0 1
       93 MOVE                             R15 R3
       94 LOADK                            R16 K49 [".Mappings-Visible::UIPadding"]
       95 DUPTABLE                         R17 K55 [{["PaddingTop"], ["PaddingBottom"], ["PaddingLeft"] = "$BlueprintWithMappingsPadding", ["PaddingRight"] = "$BlueprintWithMappingsPadding"}]
       96 GETIMPORT                        R18 K57 [UDim.new]
       98 LOADN                            R19 0
       99 LOADN                            R20 0
      100 CALL                             R18 2 1
      101 SETTABLEKS                       R18 R17 K50 ["PaddingTop"]
      103 GETIMPORT                        R18 K57 [UDim.new]
      105 LOADN                            R19 0
      106 LOADN                            R20 0
      107 CALL                             R18 2 1
      108 SETTABLEKS                       R18 R17 K51 ["PaddingBottom"]
      110 CALL                             R15 2 -1
      111 SETLIST                          R14 R15 -1 [1]
      113 CALL                             R11 3 1
      114 MOVE                             R12 R3
      115 LOADK                            R13 K58 [">> #GamepadBlueprint"]
      116 DUPTABLE                         R14 K64 [{["AnchorPoint"], ["Position"], ["Size"], ["ZIndex"] = -1, ["BackgroundTransparency"] = 1}]
      117 GETIMPORT                        R15 K26 [Vector2.new]
      119 LOADK                            R16 K23 [0.5]
      120 LOADN                            R17 0
      121 CALL                             R15 2 1
      122 SETTABLEKS                       R15 R14 K18 ["AnchorPoint"]
      124 GETIMPORT                        R15 K22 [UDim2.fromScale]
      126 LOADK                            R16 K23 [0.5]
      127 LOADN                            R17 0
      128 CALL                             R15 2 1
      129 SETTABLEKS                       R15 R14 K17 ["Position"]
      131 GETIMPORT                        R15 K22 [UDim2.fromScale]
      133 LOADN                            R16 1
      134 LOADK                            R17 K65 [0.793]
      135 CALL                             R15 2 1
      136 SETTABLEKS                       R15 R14 K59 ["Size"]
      138 CALL                             R12 2 1
      139 MOVE                             R13 R3
      140 LOADK                            R14 K66 ["> TextLabel"]
      141 DUPTABLE                         R15 K73 [{["TextSize"], ["Font"], ["TextColor3"] = "$TextPrimary", ["Size"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"]}]
      142 GETTABLEKS                       R16 R2 K74 ["normalFontSize"]
      144 SETTABLEKS                       R16 R15 K67 ["TextSize"]
      146 GETTABLEKS                       R16 R2 K75 ["defaultFont"]
      148 SETTABLEKS                       R16 R15 K68 ["Font"]
      150 GETIMPORT                        R16 K76 [UDim2.new]
      152 LOADN                            R17 1
      153 LOADN                            R18 0
      154 LOADN                            R19 0
      155 LOADN                            R20 30
      156 CALL                             R16 4 1
      157 SETTABLEKS                       R16 R15 K59 ["Size"]
      159 GETIMPORT                        R16 K77 [Enum.TextXAlignment.Center]
      161 SETTABLEKS                       R16 R15 K71 ["TextXAlignment"]
      163 GETIMPORT                        R16 K78 [Enum.TextYAlignment.Center]
      165 SETTABLEKS                       R16 R15 K72 ["TextYAlignment"]
      167 CALL                             R13 2 1
      168 MOVE                             R14 R3
      169 LOADK                            R15 K79 ["> TextButton"]
      170 DUPTABLE                         R16 K73 [{["TextSize"], ["Font"], ["TextColor3"] = "$TextPrimary", ["Size"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"]}]
      171 GETTABLEKS                       R17 R2 K74 ["normalFontSize"]
      173 SETTABLEKS                       R17 R16 K67 ["TextSize"]
      175 GETTABLEKS                       R17 R2 K75 ["defaultFont"]
      177 SETTABLEKS                       R17 R16 K68 ["Font"]
      179 GETIMPORT                        R17 K76 [UDim2.new]
      181 LOADN                            R18 1
      182 LOADN                            R19 0
      183 LOADN                            R20 0
      184 LOADN                            R21 60
      185 CALL                             R17 4 1
      186 SETTABLEKS                       R17 R16 K59 ["Size"]
      188 GETIMPORT                        R17 K77 [Enum.TextXAlignment.Center]
      190 SETTABLEKS                       R17 R16 K71 ["TextXAlignment"]
      192 GETIMPORT                        R17 K78 [Enum.TextYAlignment.Center]
      194 SETTABLEKS                       R17 R16 K72 ["TextYAlignment"]
      196 CALL                             R14 2 -1
      197 SETLIST                          R7 R8 -1 [1]
      199 CALL                             R4 3 -1
      200 RETURN                           R4 -1
