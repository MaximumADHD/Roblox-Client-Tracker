PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["A"]
        4 GETTABLEKS                       R3 R1 K2 ["B"]
        6 GETTABLEKS                       R4 R2 K3 ["X"]
        8 GETTABLEKS                       R5 R3 K3 ["X"]
       10 JUMPIFNOTLT                      R5 R4 ; [+4]
       12 MOVE                             R4 R3
       13 MOVE                             R3 R2
       14 MOVE                             R2 R4
       15 GETIMPORT                        R4 K6 [UDim2.fromOffset]
       17 GETTABLEKS                       R7 R2 K3 ["X"]
       19 GETTABLEKS                       R8 R3 K3 ["X"]
       21 ADD                              R6 R7 R8
       22 DIVK                             R5 R6 K7 [2]
       23 GETTABLEKS                       R8 R2 K8 ["Y"]
       25 GETTABLEKS                       R9 R3 K8 ["Y"]
       27 ADD                              R7 R8 R9
       28 DIVK                             R6 R7 K7 [2]
       29 CALL                             R4 2 1
       30 GETTABLEKS                       R9 R3 K3 ["X"]
       32 GETTABLEKS                       R10 R2 K3 ["X"]
       34 SUB                              R8 R9 R10
       35 GETTABLEKS                       R10 R3 K3 ["X"]
       37 GETTABLEKS                       R11 R2 K3 ["X"]
       39 SUB                              R9 R10 R11
       40 MUL                              R7 R8 R9
       41 GETTABLEKS                       R10 R3 K8 ["Y"]
       43 GETTABLEKS                       R11 R2 K8 ["Y"]
       45 SUB                              R9 R10 R11
       46 GETTABLEKS                       R11 R3 K8 ["Y"]
       48 GETTABLEKS                       R12 R2 K8 ["Y"]
       50 SUB                              R10 R11 R12
       51 MUL                              R8 R9 R10
       52 ADD                              R6 R7 R8
       53 FASTCALL1                        MATH_SQRT R6 ; [+2]
       54 GETIMPORT                        R5 K11 [math.sqrt]
       56 CALL                             R5 1 1
       57 GETIMPORT                        R6 K6 [UDim2.fromOffset]
       59 ADDK                             R7 R5 K12 [1]
       60 GETTABLEKS                       R9 R1 K13 ["Width"]
       62 ORK                              R8 R9 K12 [1]
       63 CALL                             R6 2 1
       64 GETTABLEKS                       R9 R3 K8 ["Y"]
       66 GETTABLEKS                       R10 R2 K8 ["Y"]
       68 SUB                              R8 R9 R10
       69 GETTABLEKS                       R10 R3 K3 ["X"]
       71 GETTABLEKS                       R11 R2 K3 ["X"]
       73 SUB                              R9 R10 R11
       74 FASTCALL2                        MATH_ATAN2 R8 R9 ; [+3]
       76 GETIMPORT                        R7 K15 [math.atan2]
       78 CALL                             R7 2 1
       79 GETUPVAL                         R8 0
       80 GETTABLEKS                       R8 R8 K16 ["createElement"]
       82 LOADK                            R9 K17 ["Frame"]
       83 DUPTABLE                         R10 K28 [{["Position"], ["Size"], ["AnchorPoint"], ["BackgroundTransparency"], ["BackgroundColor3"], ["BorderSizePixel"] = 0, ["BorderColor3"], ["Rotation"], ["ZIndex"]}]
       84 SETTABLEKS                       R4 R10 K18 ["Position"]
       86 SETTABLEKS                       R6 R10 K19 ["Size"]
       88 GETIMPORT                        R11 K31 [Vector2.new]
       90 LOADK                            R12 K32 [0.5]
       91 LOADK                            R13 K32 [0.5]
       92 CALL                             R11 2 1
       93 SETTABLEKS                       R11 R10 K20 ["AnchorPoint"]
       95 GETTABLEKS                       R11 R1 K33 ["Transparency"]
       97 SETTABLEKS                       R11 R10 K21 ["BackgroundTransparency"]
       99 GETTABLEKS                       R11 R1 K34 ["Color"]
      101 SETTABLEKS                       R11 R10 K22 ["BackgroundColor3"]
      103 GETTABLEKS                       R11 R1 K34 ["Color"]
      105 SETTABLEKS                       R11 R10 K25 ["BorderColor3"]
      107 FASTCALL1                        MATH_DEG R7 ; [+3]
      108 MOVE                             R12 R7
      109 GETIMPORT                        R11 K36 [math.deg]
      111 CALL                             R11 1 1
      112 SETTABLEKS                       R11 R10 K26 ["Rotation"]
      114 GETTABLEKS                       R11 R1 K27 ["ZIndex"]
      116 SETTABLEKS                       R11 R10 K27 ["ZIndex"]
      118 CALL                             R8 2 -1
      119 RETURN                           R8 -1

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
       14 GETTABLEKS                       R2 R1 K8 ["PureComponent"]
       16 LOADK                            R4 K9 ["Line"]
       17 NAMECALL                         R2 R2 K10 ["extend"]
       19 CALL                             R2 2 1
       20 DUPCLOSURE                       R3 K11 [PROTO_0]
       21 CAPTURE                          VAL R1
       22 SETTABLEKS                       R3 R2 K12 ["render"]
       24 RETURN                           R2 1
