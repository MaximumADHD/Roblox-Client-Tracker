MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K7 ["Style"]
       13 GETTABLEKS                       R2 R2 K8 ["StyleKey"]
       15 CALL                             R1 1 1
       16 DUPTABLE                         R2 K22 [{["Size"], ["Padding"] = 10, ["Spacing"] = 16, ["BodySize"], ["BodySpacing"] = 8, ["PickerSize"], ["ColorPropertiesPanel"], ["ColorPickerTopControls"], ["ColorValueSlider"], ["HueSaturationPicker"]}]
       17 GETIMPORT                        R3 K25 [UDim2.fromScale]
       19 LOADN                            R4 1
       20 LOADN                            R5 1
       21 CALL                             R3 2 1
       22 SETTABLEKS                       R3 R2 K9 ["Size"]
       24 GETIMPORT                        R3 K27 [UDim2.new]
       26 LOADN                            R4 1
       27 LOADN                            R5 0
       28 LOADN                            R6 1
       29 LOADN                            R7 -32
       30 CALL                             R3 4 1
       31 SETTABLEKS                       R3 R2 K14 ["BodySize"]
       33 GETIMPORT                        R3 K25 [UDim2.fromScale]
       35 LOADK                            R4 K28 [0.5]
       36 LOADN                            R5 1
       37 CALL                             R3 2 1
       38 SETTABLEKS                       R3 R2 K17 ["PickerSize"]
       40 DUPTABLE                         R3 K36 [{["Size"], ["Spacing"] = 7, ["TextInputSize"], ["ColorPreviewSize"], ["TextSize"] = 18, ["TextColor"], ["ColorPreviewPaneStyle"]}]
       41 GETIMPORT                        R4 K38 [UDim2.fromOffset]
       43 LOADN                            R5 104
       44 LOADN                            R6 96
       45 CALL                             R4 2 1
       46 SETTABLEKS                       R4 R3 K9 ["Size"]
       48 GETIMPORT                        R4 K27 [UDim2.new]
       50 LOADN                            R5 1
       51 LOADN                            R6 0
       52 LOADN                            R7 0
       53 LOADN                            R8 24
       54 CALL                             R4 4 1
       55 SETTABLEKS                       R4 R3 K30 ["TextInputSize"]
       57 GETIMPORT                        R4 K27 [UDim2.new]
       59 LOADN                            R5 1
       60 LOADN                            R6 0
       61 LOADN                            R7 0
       62 LOADN                            R8 46
       63 CALL                             R4 4 1
       64 SETTABLEKS                       R4 R3 K31 ["ColorPreviewSize"]
       66 GETTABLEKS                       R4 R1 K39 ["DimmedText"]
       68 SETTABLEKS                       R4 R3 K34 ["TextColor"]
       70 DUPTABLE                         R4 K45 [{["Background"], ["Image"] = "rbxasset://textures/StudioToolbox/RoundedBackground.png", ["SliceCenter"], ["Border"]}]
       71 GETTABLEKS                       R5 R1 K46 ["MainBackground"]
       73 SETTABLEKS                       R5 R4 K40 ["Background"]
       75 GETIMPORT                        R5 K48 [Rect.new]
       77 LOADN                            R6 3
       78 LOADN                            R7 3
       79 LOADN                            R8 13
       80 LOADN                            R9 13
       81 CALL                             R5 4 1
       82 SETTABLEKS                       R5 R4 K43 ["SliceCenter"]
       84 DUPTABLE                         R5 K50 [{["Background"], ["Image"] = "rbxasset://textures/StudioToolbox/RoundedBorder.png", ["SliceCenter"]}]
       85 GETTABLEKS                       R6 R1 K51 ["InputFieldBorder"]
       87 SETTABLEKS                       R6 R5 K40 ["Background"]
       89 GETIMPORT                        R6 K48 [Rect.new]
       91 LOADN                            R7 3
       92 LOADN                            R8 3
       93 LOADN                            R9 13
       94 LOADN                            R10 13
       95 CALL                             R6 4 1
       96 SETTABLEKS                       R6 R5 K43 ["SliceCenter"]
       98 SETTABLEKS                       R5 R4 K44 ["Border"]
      100 SETTABLEKS                       R4 R3 K35 ["ColorPreviewPaneStyle"]
      102 SETTABLEKS                       R3 R2 K18 ["ColorPropertiesPanel"]
      104 DUPTABLE                         R3 K59 [{["Size"], ["Spacing"] = 5, ["TitleTextSize"], ["ColorPaneSize"], ["ColorPaneSpacing"] = 10, ["ColorPanePadding"] = 2, ["ColorPreviewSize"], ["PreviewTitleSize"]}]
      105 GETIMPORT                        R4 K27 [UDim2.new]
      107 LOADN                            R5 1
      108 LOADN                            R6 0
      109 LOADN                            R7 0
      110 LOADN                            R8 24
      111 CALL                             R4 4 1
      112 SETTABLEKS                       R4 R3 K9 ["Size"]
      114 GETIMPORT                        R4 K27 [UDim2.new]
      116 LOADN                            R5 1
      117 LOADN                            R6 -48
      118 LOADN                            R7 0
      119 LOADN                            R8 24
      120 CALL                             R4 4 1
      121 SETTABLEKS                       R4 R3 K53 ["TitleTextSize"]
      123 GETIMPORT                        R4 K27 [UDim2.new]
      125 LOADN                            R5 1
      126 LOADN                            R6 0
      127 LOADN                            R7 0
      128 LOADN                            R8 26
      129 CALL                             R4 4 1
      130 SETTABLEKS                       R4 R3 K54 ["ColorPaneSize"]
      132 GETIMPORT                        R4 K27 [UDim2.new]
      134 LOADK                            R5 K28 [0.5]
      135 LOADN                            R6 2
      136 LOADN                            R7 0
      137 LOADN                            R8 24
      138 CALL                             R4 4 1
      139 SETTABLEKS                       R4 R3 K31 ["ColorPreviewSize"]
      141 GETIMPORT                        R4 K38 [UDim2.fromOffset]
      143 LOADN                            R5 104
      144 LOADN                            R6 24
      145 CALL                             R4 2 1
      146 SETTABLEKS                       R4 R3 K58 ["PreviewTitleSize"]
      148 SETTABLEKS                       R3 R2 K19 ["ColorPickerTopControls"]
      150 DUPTABLE                         R3 K68 [{["Size"], ["Black"], ["White"], ["GradientImage"] = "rbxasset://textures/TagEditor/lineargradient.png", ["PositionIndicatorSize"], ["PositionIndicatorAnchor"], ["PositionIndicatorImage"] = "rbxasset://textures/TagEditor/trianglesmall.png"}]
      151 GETIMPORT                        R4 K27 [UDim2.new]
      153 LOADN                            R5 1
      154 LOADN                            R6 -4
      155 LOADN                            R7 0
      156 LOADN                            R8 25
      157 CALL                             R4 4 1
      158 SETTABLEKS                       R4 R3 K9 ["Size"]
      160 GETIMPORT                        R4 K71 [Color3.fromRGB]
      162 LOADN                            R5 0
      163 LOADN                            R6 0
      164 LOADN                            R7 0
      165 CALL                             R4 3 1
      166 SETTABLEKS                       R4 R3 K60 ["Black"]
      168 GETIMPORT                        R4 K71 [Color3.fromRGB]
      170 LOADN                            R5 1
      171 LOADN                            R6 1
      172 LOADN                            R7 1
      173 CALL                             R4 3 1
      174 SETTABLEKS                       R4 R3 K61 ["White"]
      176 GETIMPORT                        R4 K38 [UDim2.fromOffset]
      178 LOADN                            R5 8
      179 LOADN                            R6 5
      180 CALL                             R4 2 1
      181 SETTABLEKS                       R4 R3 K64 ["PositionIndicatorSize"]
      183 GETIMPORT                        R4 K73 [Vector2.new]
      185 LOADK                            R5 K28 [0.5]
      186 LOADN                            R6 0
      187 CALL                             R4 2 1
      188 SETTABLEKS                       R4 R3 K65 ["PositionIndicatorAnchor"]
      190 SETTABLEKS                       R3 R2 K20 ["ColorValueSlider"]
      192 DUPTABLE                         R3 K75 [{["Size"], ["Black"], ["GradientImage"] = "rbxasset://textures/TagEditor/huesatgradient.png", ["PositionIndicatorSize"], ["PositionIndicatorAnchor"], ["PositionIndicatorImage"] = "rbxasset://textures/TagEditor/trianglesmall.png"}]
      193 GETIMPORT                        R4 K27 [UDim2.new]
      195 LOADN                            R5 1
      196 LOADN                            R6 -4
      197 LOADN                            R7 1
      198 LOADN                            R8 -50
      199 CALL                             R4 4 1
      200 SETTABLEKS                       R4 R3 K9 ["Size"]
      202 GETIMPORT                        R4 K71 [Color3.fromRGB]
      204 LOADN                            R5 1
      205 LOADN                            R6 1
      206 LOADN                            R7 1
      207 CALL                             R4 3 1
      208 SETTABLEKS                       R4 R3 K60 ["Black"]
      210 GETIMPORT                        R4 K38 [UDim2.fromOffset]
      212 LOADN                            R5 8
      213 LOADN                            R6 5
      214 CALL                             R4 2 1
      215 SETTABLEKS                       R4 R3 K64 ["PositionIndicatorSize"]
      217 GETIMPORT                        R4 K73 [Vector2.new]
      219 LOADK                            R5 K28 [0.5]
      220 LOADN                            R6 1
      221 CALL                             R4 2 1
      222 SETTABLEKS                       R4 R3 K65 ["PositionIndicatorAnchor"]
      224 SETTABLEKS                       R3 R2 K21 ["HueSaturationPicker"]
      226 RETURN                           R2 1
