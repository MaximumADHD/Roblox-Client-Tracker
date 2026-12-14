PROTO_0:
        0 NEWTABLE                         R2 8 0
        2 GETUPVAL                         R3 0
        3 SETTABLEKS                       R3 R2 K0 ["Background"]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K1 ["Dictionary"]
        8 GETTABLEKS                       R3 R3 K2 ["join"]
       10 GETUPVAL                         R4 2
       11 DUPTABLE                         R5 K4 [{"Color"}]
       12 GETUPVAL                         R6 3
       13 GETTABLEKS                       R6 R6 K5 ["ImageButtonBackground"]
       15 SETTABLEKS                       R6 R5 K3 ["Color"]
       17 CALL                             R3 2 1
       18 SETTABLEKS                       R3 R2 K6 ["BackgroundStyle"]
       20 GETUPVAL                         R3 4
       21 SETTABLEKS                       R3 R2 K7 ["Foreground"]
       23 GETIMPORT                        R3 K10 [UDim2.fromOffset]
       25 LOADN                            R4 28
       26 LOADN                            R5 28
       27 CALL                             R3 2 1
       28 SETTABLEKS                       R3 R2 K11 ["Size"]
       30 DUPTABLE                         R3 K19 [{["Size"], ["AnchorPoint"], ["Position"], ["Rotation"], ["BackgroundTransparency"] = 1, ["Image"] = "rbxasset://textures/DeveloperFramework/Votes/rating_up_white.png"}]
       31 GETIMPORT                        R4 K10 [UDim2.fromOffset]
       33 LOADN                            R5 12
       34 LOADN                            R6 15
       35 CALL                             R4 2 1
       36 SETTABLEKS                       R4 R3 K11 ["Size"]
       38 GETIMPORT                        R4 K22 [Vector2.new]
       40 LOADK                            R5 K23 [0.5]
       41 LOADK                            R6 K23 [0.5]
       42 CALL                             R4 2 1
       43 SETTABLEKS                       R4 R3 K12 ["AnchorPoint"]
       45 GETIMPORT                        R4 K25 [UDim2.fromScale]
       47 LOADK                            R5 K23 [0.5]
       48 LOADK                            R6 K23 [0.5]
       49 CALL                             R4 2 1
       50 SETTABLEKS                       R4 R3 K13 ["Position"]
       52 SETTABLEKS                       R1 R3 K14 ["Rotation"]
       54 SETTABLEKS                       R3 R2 K26 ["ThumbStyle"]
       56 GETUPVAL                         R3 5
       57 GETTABLEKS                       R3 R3 K27 ["Disabled"]
       59 DUPTABLE                         R4 K28 [{"BackgroundStyle"}]
       60 GETUPVAL                         R5 1
       61 GETTABLEKS                       R5 R5 K1 ["Dictionary"]
       63 GETTABLEKS                       R5 R5 K2 ["join"]
       65 GETUPVAL                         R6 2
       66 DUPTABLE                         R7 K4 [{"Color"}]
       67 GETUPVAL                         R8 3
       68 GETTABLEKS                       R8 R8 K29 ["ButtonDisabled"]
       70 SETTABLEKS                       R8 R7 K3 ["Color"]
       72 CALL                             R5 2 1
       73 SETTABLEKS                       R5 R4 K6 ["BackgroundStyle"]
       75 SETTABLE                         R4 R2 R3
       76 GETUPVAL                         R3 5
       77 GETTABLEKS                       R3 R3 K30 ["Selected"]
       79 DUPTABLE                         R4 K28 [{"BackgroundStyle"}]
       80 GETUPVAL                         R5 1
       81 GETTABLEKS                       R5 R5 K1 ["Dictionary"]
       83 GETTABLEKS                       R5 R5 K2 ["join"]
       85 GETUPVAL                         R6 2
       86 DUPTABLE                         R7 K4 [{"Color"}]
       87 SETTABLEKS                       R0 R7 K3 ["Color"]
       89 CALL                             R5 2 1
       90 SETTABLEKS                       R5 R4 K6 ["BackgroundStyle"]
       92 SETTABLE                         R4 R2 R3
       93 GETUPVAL                         R3 1
       94 GETTABLEKS                       R3 R3 K1 ["Dictionary"]
       96 GETTABLEKS                       R3 R3 K2 ["join"]
       98 MOVE                             R4 R2
       99 DUPTABLE                         R5 K32 [{"CanVote"}]
      100 GETUPVAL                         R6 1
      101 GETTABLEKS                       R6 R6 K1 ["Dictionary"]
      103 GETTABLEKS                       R6 R6 K2 ["join"]
      105 MOVE                             R7 R2
      106 NEWTABLE                         R8 1 0
      108 GETUPVAL                         R9 5
      109 GETTABLEKS                       R9 R9 K33 ["Hover"]
      111 DUPTABLE                         R10 K28 [{"BackgroundStyle"}]
      112 GETUPVAL                         R11 1
      113 GETTABLEKS                       R11 R11 K1 ["Dictionary"]
      115 GETTABLEKS                       R11 R11 K2 ["join"]
      117 GETUPVAL                         R12 2
      118 DUPTABLE                         R13 K4 [{"Color"}]
      119 GETUPVAL                         R14 3
      120 GETTABLEKS                       R14 R14 K34 ["ImageButtonHover"]
      122 SETTABLEKS                       R14 R13 K3 ["Color"]
      124 CALL                             R11 2 1
      125 SETTABLEKS                       R11 R10 K6 ["BackgroundStyle"]
      127 SETTABLE                         R10 R8 R9
      128 CALL                             R6 2 1
      129 SETTABLEKS                       R6 R5 K31 ["CanVote"]
      131 CALL                             R3 2 -1
      132 RETURN                           R3 -1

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
       71 MOVE                             R10 R5
       72 MOVE                             R11 R9
       73 CALL                             R10 1 1
       74 DUPCLOSURE                       R11 K18 [PROTO_0]
       75 CAPTURE                          VAL R1
       76 CAPTURE                          VAL R4
       77 CAPTURE                          VAL R10
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R2
       80 CAPTURE                          VAL R6
       81 NEWTABLE                         R12 2 0
       83 MOVE                             R13 R11
       84 GETTABLEKS                       R14 R7 K19 ["SuccessMain"]
       86 LOADN                            R15 0
       87 CALL                             R13 2 1
       88 SETTABLEKS                       R13 R12 K20 ["&UpVote"]
       90 MOVE                             R13 R11
       91 GETTABLEKS                       R14 R7 K21 ["ErrorMain"]
       93 LOADN                            R15 180
       94 CALL                             R13 2 1
       95 SETTABLEKS                       R13 R12 K22 ["&DownVote"]
       97 RETURN                           R12 1
