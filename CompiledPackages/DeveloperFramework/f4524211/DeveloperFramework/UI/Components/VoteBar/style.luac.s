PROTO_0:
        0 NEWTABLE                         R3 8 0
        2 GETIMPORT                        R4 K2 [UDim2.fromOffset]
        4 LOADN                            R5 28
        5 LOADN                            R6 28
        6 CALL                             R4 2 1
        7 SETTABLEKS                       R4 R3 K3 ["Size"]
        9 GETUPVAL                         R4 0
       10 SETTABLEKS                       R4 R3 K4 ["Foreground"]
       12 DUPTABLE                         R4 K12 [{["Size"], ["AnchorPoint"], ["Position"], ["Rotation"], ["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/DeveloperFramework/Votes/rating_up_white.png"}]
       13 GETIMPORT                        R5 K2 [UDim2.fromOffset]
       15 LOADN                            R6 12
       16 LOADN                            R7 15
       17 CALL                             R5 2 1
       18 SETTABLEKS                       R5 R4 K3 ["Size"]
       20 GETIMPORT                        R5 K15 [Vector2.new]
       22 LOADK                            R6 K16 [0.5]
       23 LOADK                            R7 K16 [0.5]
       24 CALL                             R5 2 1
       25 SETTABLEKS                       R5 R4 K5 ["AnchorPoint"]
       27 GETIMPORT                        R5 K18 [UDim2.fromScale]
       29 LOADK                            R6 K16 [0.5]
       30 LOADK                            R7 K16 [0.5]
       31 CALL                             R5 2 1
       32 SETTABLEKS                       R5 R4 K6 ["Position"]
       34 SETTABLEKS                       R2 R4 K7 ["Rotation"]
       36 SETTABLEKS                       R4 R3 K19 ["ThumbStyle"]
       38 GETUPVAL                         R4 1
       39 SETTABLEKS                       R4 R3 K20 ["Background"]
       41 GETUPVAL                         R4 2
       42 GETTABLEKS                       R4 R4 K21 ["Dictionary"]
       44 GETTABLEKS                       R4 R4 K22 ["join"]
       46 GETUPVAL                         R5 3
       47 DUPTABLE                         R6 K24 [{"Color"}]
       48 GETUPVAL                         R7 4
       49 GETTABLEKS                       R7 R7 K25 ["ButtonDisabled"]
       51 SETTABLEKS                       R7 R6 K23 ["Color"]
       53 CALL                             R4 2 1
       54 SETTABLEKS                       R4 R3 K26 ["BackgroundStyle"]
       56 GETUPVAL                         R4 5
       57 GETTABLEKS                       R4 R4 K27 ["Selected"]
       59 DUPTABLE                         R5 K28 [{"BackgroundStyle"}]
       60 GETUPVAL                         R6 2
       61 GETTABLEKS                       R6 R6 K21 ["Dictionary"]
       63 GETTABLEKS                       R6 R6 K22 ["join"]
       65 GETUPVAL                         R7 3
       66 DUPTABLE                         R8 K24 [{"Color"}]
       67 SETTABLEKS                       R1 R8 K23 ["Color"]
       69 CALL                             R6 2 1
       70 SETTABLEKS                       R6 R5 K26 ["BackgroundStyle"]
       72 SETTABLE                         R5 R3 R4
       73 GETUPVAL                         R4 2
       74 GETTABLEKS                       R4 R4 K21 ["Dictionary"]
       76 GETTABLEKS                       R4 R4 K22 ["join"]
       78 MOVE                             R5 R3
       79 DUPTABLE                         R6 K30 [{"CanVote"}]
       80 GETUPVAL                         R7 2
       81 GETTABLEKS                       R7 R7 K21 ["Dictionary"]
       83 GETTABLEKS                       R7 R7 K22 ["join"]
       85 MOVE                             R8 R3
       86 NEWTABLE                         R9 2 0
       88 GETUPVAL                         R10 2
       89 GETTABLEKS                       R10 R10 K21 ["Dictionary"]
       91 GETTABLEKS                       R10 R10 K22 ["join"]
       93 GETUPVAL                         R11 3
       94 DUPTABLE                         R12 K24 [{"Color"}]
       95 GETUPVAL                         R13 4
       96 GETTABLEKS                       R13 R13 K31 ["ImageButtonBackground"]
       98 SETTABLEKS                       R13 R12 K23 ["Color"]
      100 CALL                             R10 2 1
      101 SETTABLEKS                       R10 R9 K26 ["BackgroundStyle"]
      103 GETUPVAL                         R10 5
      104 GETTABLEKS                       R10 R10 K32 ["Hover"]
      106 DUPTABLE                         R11 K28 [{"BackgroundStyle"}]
      107 GETUPVAL                         R12 2
      108 GETTABLEKS                       R12 R12 K21 ["Dictionary"]
      110 GETTABLEKS                       R12 R12 K22 ["join"]
      112 GETUPVAL                         R13 3
      113 DUPTABLE                         R14 K24 [{"Color"}]
      114 GETUPVAL                         R15 4
      115 GETTABLEKS                       R15 R15 K33 ["ImageButtonHover"]
      117 SETTABLEKS                       R15 R14 K23 ["Color"]
      119 CALL                             R12 2 1
      120 SETTABLEKS                       R12 R11 K26 ["BackgroundStyle"]
      122 SETTABLE                         R11 R9 R10
      123 CALL                             R7 2 1
      124 SETTABLEKS                       R7 R6 K29 ["CanVote"]
      126 CALL                             R4 2 -1
      127 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K2 ["UI"]
       13 GETTABLEKS                       R2 R2 K7 ["Components"]
       15 GETTABLEKS                       R2 R2 K8 ["RoundBox"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K6 [require]
       20 GETTABLEKS                       R3 R0 K2 ["UI"]
       22 GETTABLEKS                       R3 R3 K7 ["Components"]
       24 GETTABLEKS                       R3 R3 K9 ["Image"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K6 [require]
       29 GETTABLEKS                       R4 R0 K10 ["Util"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K6 [require]
       34 GETTABLEKS                       R5 R0 K4 ["Parent"]
       36 GETTABLEKS                       R5 R5 K11 ["Cryo"]
       38 CALL                             R4 1 1
       39 GETTABLEKS                       R5 R3 K12 ["deepCopy"]
       41 GETIMPORT                        R6 K6 [require]
       43 GETTABLEKS                       R7 R0 K10 ["Util"]
       45 GETTABLEKS                       R7 R7 K13 ["StyleModifier"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K6 [require]
       50 GETTABLEKS                       R8 R0 K14 ["Style"]
       52 GETTABLEKS                       R8 R8 K15 ["StyleKey"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K6 [require]
       57 GETTABLEKS                       R9 R0 K2 ["UI"]
       59 GETTABLEKS                       R9 R9 K7 ["Components"]
       61 GETTABLEKS                       R9 R9 K16 ["UIFolderData"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K6 [require]
       66 GETTABLEKS                       R10 R8 K8 ["RoundBox"]
       68 GETTABLEKS                       R10 R10 K17 ["style"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K6 [require]
       73 GETTABLEKS                       R11 R8 K18 ["Votes"]
       75 GETTABLEKS                       R11 R11 K17 ["style"]
       77 CALL                             R10 1 1
       78 MOVE                             R11 R5
       79 MOVE                             R12 R9
       80 CALL                             R11 1 1
       81 MOVE                             R12 R5
       82 MOVE                             R13 R10
       83 CALL                             R12 1 1
       84 DUPCLOSURE                       R13 K19 [PROTO_0]
       85 CAPTURE                          VAL R2
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R4
       88 CAPTURE                          VAL R11
       89 CAPTURE                          VAL R7
       90 CAPTURE                          VAL R6
       91 DUPTABLE                         R14 K26 [{"Background", "BackgroundStyle", "Padding", "Size", "Buttons", "VoteCount", "Votes"}]
       92 SETTABLEKS                       R1 R14 K20 ["Background"]
       94 GETTABLEKS                       R15 R4 K27 ["Dictionary"]
       96 GETTABLEKS                       R15 R15 K28 ["join"]
       98 MOVE                             R16 R11
       99 DUPTABLE                         R17 K32 [{["Color"], ["BorderTransparency"] = 1}]
      100 GETTABLEKS                       R18 R7 K33 ["SubBackground"]
      102 SETTABLEKS                       R18 R17 K29 ["Color"]
      104 CALL                             R15 2 1
      105 SETTABLEKS                       R15 R14 K21 ["BackgroundStyle"]
      107 DUPTABLE                         R15 K40 [{["Top"] = 0, ["Right"] = 10, ["Left"] = 10, ["Bottom"] = 0}]
      108 SETTABLEKS                       R15 R14 K22 ["Padding"]
      110 GETIMPORT                        R15 K43 [UDim2.new]
      112 LOADN                            R16 1
      113 LOADN                            R17 0
      114 LOADN                            R18 0
      115 LOADN                            R19 36
      116 CALL                             R15 4 1
      117 SETTABLEKS                       R15 R14 K23 ["Size"]
      119 DUPTABLE                         R15 K46 [{"VoteUp", "VoteDown"}]
      120 MOVE                             R16 R13
      121 LOADK                            R17 K47 ["rbxasset://textures/DeveloperFramework/Votes/rating_up_white.png"]
      122 GETTABLEKS                       R18 R7 K48 ["SuccessMain"]
      124 LOADN                            R19 0
      125 CALL                             R16 3 1
      126 SETTABLEKS                       R16 R15 K44 ["VoteUp"]
      128 MOVE                             R16 R13
      129 LOADK                            R17 K47 ["rbxasset://textures/DeveloperFramework/Votes/rating_up_white.png"]
      130 GETTABLEKS                       R18 R7 K49 ["ErrorMain"]
      132 LOADN                            R19 180
      133 CALL                             R16 3 1
      134 SETTABLEKS                       R16 R15 K45 ["VoteDown"]
      136 SETTABLEKS                       R15 R14 K24 ["Buttons"]
      138 DUPTABLE                         R15 K54 [{["Font"], ["TextColor"], ["TextSize"] = 14}]
      139 GETIMPORT                        R16 K57 [Enum.Font.SourceSans]
      141 SETTABLEKS                       R16 R15 K50 ["Font"]
      143 GETTABLEKS                       R16 R7 K58 ["MainText"]
      145 SETTABLEKS                       R16 R15 K51 ["TextColor"]
      147 SETTABLEKS                       R15 R14 K25 ["VoteCount"]
      149 GETTABLEKS                       R15 R4 K27 ["Dictionary"]
      151 GETTABLEKS                       R15 R15 K28 ["join"]
      153 MOVE                             R16 R12
      154 DUPTABLE                         R17 K60 [{"Text"}]
      155 GETTABLEKS                       R18 R4 K27 ["Dictionary"]
      157 GETTABLEKS                       R18 R18 K28 ["join"]
      159 GETTABLEKS                       R19 R12 K59 ["Text"]
      161 DUPTABLE                         R20 K62 [{["TextSize"] = 18}]
      162 CALL                             R18 2 1
      163 SETTABLEKS                       R18 R17 K59 ["Text"]
      165 CALL                             R15 2 1
      166 SETTABLEKS                       R15 R14 K18 ["Votes"]
      168 RETURN                           R14 1
