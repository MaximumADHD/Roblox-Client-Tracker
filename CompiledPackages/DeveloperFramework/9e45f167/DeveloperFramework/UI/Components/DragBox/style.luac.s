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
       16 GETIMPORT                        R2 K6 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["StyleModifier"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K6 [require]
       25 GETTABLEKS                       R4 R0 K2 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["Components"]
       29 GETTABLEKS                       R4 R4 K12 ["Image"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K15 [Rect.new]
       34 LOADN                            R5 3
       35 LOADN                            R6 0
       36 LOADN                            R7 4
       37 LOADN                            R8 6
       38 CALL                             R4 4 1
       39 NEWTABLE                         R5 8 0
       41 GETIMPORT                        R6 K17 [Vector2.new]
       43 LOADK                            R7 K18 [0.5]
       44 LOADK                            R8 K18 [0.5]
       45 CALL                             R6 2 1
       46 SETTABLEKS                       R6 R5 K19 ["AnchorPoint"]
       48 GETTABLEKS                       R6 R1 K20 ["SliderKnobColor"]
       50 SETTABLEKS                       R6 R5 K21 ["Color"]
       52 GETTABLEKS                       R6 R1 K22 ["SliderKnobImage"]
       54 SETTABLEKS                       R6 R5 K12 ["Image"]
       56 GETIMPORT                        R6 K25 [UDim2.fromOffset]
       58 LOADN                            R7 18
       59 LOADN                            R8 18
       60 CALL                             R6 2 1
       61 SETTABLEKS                       R6 R5 K26 ["Size"]
       63 GETTABLEKS                       R6 R2 K27 ["Disabled"]
       65 DUPTABLE                         R7 K28 [{"Color"}]
       66 GETTABLEKS                       R8 R1 K29 ["Button"]
       68 SETTABLEKS                       R8 R7 K21 ["Color"]
       70 SETTABLE                         R7 R5 R6
       71 DUPTABLE                         R6 K36 [{"KnobSize", "Background", "BackgroundStyle", "OutlineStyle", "KnobBackground", "KnobBackgroundStyle"}]
       72 GETIMPORT                        R7 K17 [Vector2.new]
       74 LOADN                            R8 18
       75 LOADN                            R9 18
       76 CALL                             R7 2 1
       77 SETTABLEKS                       R7 R6 K30 ["KnobSize"]
       79 SETTABLEKS                       R3 R6 K31 ["Background"]
       81 DUPTABLE                         R7 K43 [{["AnchorPoint"], ["Color"], ["Position"], ["ScaleType"], ["Size"], ["SliceCenter"], ["BackgroundTransparency"] = 1, ["ImageTransparency"] = 1}]
       82 GETIMPORT                        R8 K17 [Vector2.new]
       84 LOADN                            R9 0
       85 LOADK                            R10 K18 [0.5]
       86 CALL                             R8 2 1
       87 SETTABLEKS                       R8 R7 K19 ["AnchorPoint"]
       89 GETTABLEKS                       R8 R1 K44 ["SliderBackground"]
       91 SETTABLEKS                       R8 R7 K21 ["Color"]
       93 GETIMPORT                        R8 K46 [UDim2.fromScale]
       95 LOADN                            R9 0
       96 LOADK                            R10 K18 [0.5]
       97 CALL                             R8 2 1
       98 SETTABLEKS                       R8 R7 K37 ["Position"]
      100 GETIMPORT                        R8 K49 [Enum.ScaleType.Slice]
      102 SETTABLEKS                       R8 R7 K38 ["ScaleType"]
      104 GETIMPORT                        R8 K50 [UDim2.new]
      106 GETIMPORT                        R9 K52 [UDim.new]
      108 LOADN                            R10 1
      109 LOADN                            R11 0
      110 CALL                             R9 2 1
      111 GETIMPORT                        R10 K52 [UDim.new]
      113 LOADN                            R11 0
      114 LOADN                            R12 6
      115 CALL                             R10 2 -1
      116 CALL                             R8 -1 1
      117 SETTABLEKS                       R8 R7 K26 ["Size"]
      119 SETTABLEKS                       R4 R7 K39 ["SliceCenter"]
      121 SETTABLEKS                       R7 R6 K32 ["BackgroundStyle"]
      123 DUPTABLE                         R7 K28 [{"Color"}]
      124 GETIMPORT                        R8 K55 [Color3.fromRGB]
      126 LOADN                            R9 87
      127 LOADN                            R10 87
      128 LOADN                            R11 87
      129 CALL                             R8 3 1
      130 SETTABLEKS                       R8 R7 K21 ["Color"]
      132 SETTABLEKS                       R7 R6 K33 ["OutlineStyle"]
      134 SETTABLEKS                       R3 R6 K34 ["KnobBackground"]
      136 SETTABLEKS                       R5 R6 K35 ["KnobBackgroundStyle"]
      138 RETURN                           R6 1
