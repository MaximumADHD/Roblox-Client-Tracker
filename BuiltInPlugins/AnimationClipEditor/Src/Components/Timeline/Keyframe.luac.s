PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["KeyframeStyle"]
        6 GETTABLEKS                       R4 R1 K3 ["Selected"]
        8 GETTABLEKS                       R5 R1 K4 ["Named"]
       10 JUMPIFNOT                        R3 ; [+4]
       11 GETTABLEKS                       R7 R2 K5 ["keyframe"]
       13 GETTABLE                         R6 R7 R3
       14 JUMPIF                           R6 ; [+4]
       15 GETTABLEKS                       R6 R2 K5 ["keyframe"]
       17 GETTABLEKS                       R6 R6 K6 ["Default"]
       19 JUMPIFNOT                        R4 ; [+3]
       20 GETTABLEKS                       R7 R6 K7 ["selected"]
       22 JUMPIF                           R7 ; [+1]
       23 MOVE                             R7 R6
       24 GETTABLEKS                       R8 R1 K8 ["Position"]
       26 GETTABLEKS                       R10 R1 K10 ["BorderSizePixel"]
       28 ORK                              R9 R10 K9 [2]
       29 GETTABLEKS                       R11 R1 K12 ["Width"]
       31 ORK                              R10 R11 K11 [10]
       32 GETTABLEKS                       R11 R1 K13 ["ZIndex"]
       34 GETTABLEKS                       R12 R1 K14 ["OnActivated"]
       36 GETTABLEKS                       R13 R1 K15 ["OnRightClick"]
       38 GETTABLEKS                       R14 R1 K16 ["OnInputBegan"]
       40 GETTABLEKS                       R15 R1 K17 ["OnInputEnded"]
       42 GETTABLEKS                       R17 R1 K18 ["Filled"]
       44 JUMPIFNOT                        R17 ; [+3]
       45 GETTABLEKS                       R16 R7 K19 ["backgroundColor"]
       47 JUMPIF                           R16 ; [+2]
       48 GETTABLEKS                       R16 R2 K19 ["backgroundColor"]
       50 GETUPVAL                         R17 0
       51 GETTABLEKS                       R17 R17 K20 ["createElement"]
       53 LOADK                            R18 K21 ["ImageButton"]
       54 NEWTABLE                         R19 16 0
       56 GETIMPORT                        R20 K24 [UDim2.fromOffset]
       58 MOVE                             R21 R10
       59 MOVE                             R22 R10
       60 CALL                             R20 2 1
       61 SETTABLEKS                       R20 R19 K25 ["Size"]
       63 GETIMPORT                        R20 K28 [Vector2.new]
       65 LOADK                            R21 K29 [0.5]
       66 LOADK                            R22 K29 [0.5]
       67 CALL                             R20 2 1
       68 SETTABLEKS                       R20 R19 K30 ["AnchorPoint"]
       70 SETTABLEKS                       R8 R19 K8 ["Position"]
       72 JUMPIFNOT                        R5 ; [+2]
       73 LOADNIL                          R20
       74 JUMP                             ; [+1]
       75 LOADN                            R20 45
       76 SETTABLEKS                       R20 R19 K31 ["Rotation"]
       78 SETTABLEKS                       R11 R19 K13 ["ZIndex"]
       80 LOADN                            R20 1
       81 SETTABLEKS                       R20 R19 K32 ["ImageTransparency"]
       83 LOADN                            R20 0
       84 SETTABLEKS                       R20 R19 K33 ["BackgroundTransparency"]
       86 LOADB                            R20 0
       87 SETTABLEKS                       R20 R19 K34 ["AutoButtonColor"]
       89 SETTABLEKS                       R9 R19 K10 ["BorderSizePixel"]
       91 GETTABLEKS                       R20 R7 K35 ["borderColor"]
       93 SETTABLEKS                       R20 R19 K36 ["BorderColor3"]
       95 SETTABLEKS                       R16 R19 K37 ["BackgroundColor3"]
       97 GETUPVAL                         R20 0
       98 GETTABLEKS                       R20 R20 K38 ["Event"]
      100 GETTABLEKS                       R20 R20 K39 ["Activated"]
      102 SETTABLE                         R12 R19 R20
      103 GETUPVAL                         R20 0
      104 GETTABLEKS                       R20 R20 K38 ["Event"]
      106 GETTABLEKS                       R20 R20 K40 ["MouseButton2Click"]
      108 SETTABLE                         R13 R19 R20
      109 GETUPVAL                         R20 0
      110 GETTABLEKS                       R20 R20 K38 ["Event"]
      112 GETTABLEKS                       R20 R20 K41 ["InputBegan"]
      114 SETTABLE                         R14 R19 R20
      115 GETUPVAL                         R20 0
      116 GETTABLEKS                       R20 R20 K38 ["Event"]
      118 GETTABLEKS                       R20 R20 K42 ["InputEnded"]
      120 SETTABLE                         R15 R19 R20
      121 GETUPVAL                         R21 0
      122 GETTABLEKS                       R21 R21 K43 ["Children"]
      124 GETTABLE                         R20 R1 R21
      125 CALL                             R17 3 -1
      126 RETURN                           R17 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationClipEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Roact"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["ContextServices"]
       23 GETTABLEKS                       R4 R3 K10 ["withContext"]
       25 GETTABLEKS                       R5 R1 K11 ["PureComponent"]
       27 LOADK                            R7 K12 ["Keyframe"]
       28 NAMECALL                         R5 R5 K13 ["extend"]
       30 CALL                             R5 2 1
       31 DUPCLOSURE                       R6 K14 [PROTO_0]
       32 CAPTURE                          VAL R1
       33 SETTABLEKS                       R6 R5 K15 ["render"]
       35 MOVE                             R6 R4
       36 DUPTABLE                         R7 K17 [{"Stylizer"}]
       37 GETTABLEKS                       R8 R3 K16 ["Stylizer"]
       39 SETTABLEKS                       R8 R7 K16 ["Stylizer"]
       41 CALL                             R6 1 1
       42 MOVE                             R7 R5
       43 CALL                             R6 1 1
       44 MOVE                             R5 R6
       45 RETURN                           R5 1
