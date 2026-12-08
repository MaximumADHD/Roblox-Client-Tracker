PROTO_0:
        0 GETTABLEKS                       R2 R0 K1 ["Text"]
        2 ORK                              R1 R2 K0 [""]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K2 ["FONT_SIZE_SMALL"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K3 ["FONT"]
        9 GETUPVAL                         R4 1
       10 MOVE                             R5 R1
       11 MOVE                             R6 R2
       12 MOVE                             R7 R3
       13 GETIMPORT                        R8 K6 [Vector2.new]
       15 LOADN                            R9 0
       16 LOADN                            R10 0
       17 CALL                             R8 2 -1
       18 CALL                             R4 -1 1
       19 LOADN                            R7 12
       20 GETTABLEKS                       R8 R4 K8 ["x"]
       22 ADD                              R6 R7 R8
       23 ADDK                             R5 R6 K7 [12]
       24 LOADN                            R8 8
       25 GETTABLEKS                       R9 R4 K10 ["y"]
       27 ADD                              R7 R8 R9
       28 ADDK                             R6 R7 K9 [8]
       29 GETUPVAL                         R7 2
       30 GETTABLEKS                       R7 R7 K11 ["createElement"]
       32 GETUPVAL                         R8 3
       33 DUPTABLE                         R9 K20 [{["AnchorPoint"], ["Position"], ["Size"], ["ZIndex"] = 10, ["BackgroundColor3"], ["BackgroundTransparency"] = 0.2}]
       34 GETIMPORT                        R10 K6 [Vector2.new]
       36 LOADK                            R11 K21 [0.5]
       37 LOADN                            R12 1
       38 CALL                             R10 2 1
       39 SETTABLEKS                       R10 R9 K12 ["AnchorPoint"]
       41 GETIMPORT                        R10 K23 [UDim2.new]
       43 LOADK                            R11 K21 [0.5]
       44 LOADN                            R12 0
       45 LOADN                            R13 1
       46 LOADN                            R14 -16
       47 CALL                             R10 4 1
       48 SETTABLEKS                       R10 R9 K13 ["Position"]
       50 GETIMPORT                        R10 K25 [UDim2.fromOffset]
       52 MOVE                             R11 R5
       53 MOVE                             R12 R6
       54 CALL                             R10 2 1
       55 SETTABLEKS                       R10 R9 K14 ["Size"]
       57 GETUPVAL                         R10 4
       58 GETTABLEKS                       R10 R10 K26 ["GRAY_2"]
       60 SETTABLEKS                       R10 R9 K17 ["BackgroundColor3"]
       62 DUPTABLE                         R10 K28 [{"TextLabel"}]
       63 GETUPVAL                         R11 2
       64 GETTABLEKS                       R11 R11 K11 ["createElement"]
       66 LOADK                            R12 K27 ["TextLabel"]
       67 DUPTABLE                         R13 K33 [{["Position"], ["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextSize"], ["TextColor3"]}]
       68 GETIMPORT                        R14 K25 [UDim2.fromOffset]
       70 LOADN                            R15 0
       71 LOADN                            R16 -1
       72 CALL                             R14 2 1
       73 SETTABLEKS                       R14 R13 K13 ["Position"]
       75 GETIMPORT                        R14 K35 [UDim2.fromScale]
       77 LOADN                            R15 1
       78 LOADN                            R16 1
       79 CALL                             R14 2 1
       80 SETTABLEKS                       R14 R13 K14 ["Size"]
       82 SETTABLEKS                       R1 R13 K1 ["Text"]
       84 GETUPVAL                         R14 0
       85 GETTABLEKS                       R14 R14 K3 ["FONT"]
       87 SETTABLEKS                       R14 R13 K30 ["Font"]
       89 GETUPVAL                         R14 0
       90 GETTABLEKS                       R14 R14 K2 ["FONT_SIZE_SMALL"]
       92 SETTABLEKS                       R14 R13 K31 ["TextSize"]
       94 GETUPVAL                         R14 4
       95 GETTABLEKS                       R14 R14 K36 ["GRAY_6"]
       97 SETTABLEKS                       R14 R13 K32 ["TextColor3"]
       99 CALL                             R11 2 1
      100 SETTABLEKS                       R11 R10 K27 ["TextLabel"]
      102 CALL                             R7 3 -1
      103 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["Roact"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R1 K7 ["Framework"]
       20 CALL                             R3 1 1
       21 GETTABLEKS                       R4 R3 K8 ["Util"]
       23 GETTABLEKS                       R4 R4 K9 ["GetTextSize"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K10 ["Src"]
       29 GETTABLEKS                       R6 R6 K8 ["Util"]
       31 GETTABLEKS                       R6 R6 K11 ["Colors"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K10 ["Src"]
       38 GETTABLEKS                       R7 R7 K8 ["Util"]
       40 GETTABLEKS                       R7 R7 K12 ["Constants"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K10 ["Src"]
       47 GETTABLEKS                       R8 R8 K13 ["Components"]
       49 GETTABLEKS                       R8 R8 K14 ["RoundFrame"]
       51 CALL                             R7 1 1
       52 DUPCLOSURE                       R8 K15 [PROTO_0]
       53 CAPTURE                          VAL R6
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R2
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R5
       58 RETURN                           R8 1
