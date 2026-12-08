PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["keyframeTheme"]
        6 GETTABLEKS                       R4 R1 K3 ["Position"]
        8 GETTABLEKS                       R5 R1 K4 ["Size"]
       10 GETTABLEKS                       R6 R1 K5 ["ZIndex"]
       12 GETIMPORT                        R7 K8 [UDim2.fromOffset]
       14 GETTABLEKS                       R9 R5 K10 ["Y"]
       16 GETTABLEKS                       R9 R9 K11 ["Offset"]
       18 SUBK                             R8 R9 K9 [4]
       19 GETTABLEKS                       R10 R5 K10 ["Y"]
       21 GETTABLEKS                       R10 R10 K11 ["Offset"]
       23 SUBK                             R9 R10 K9 [4]
       24 CALL                             R7 2 1
       25 GETTABLEKS                       R8 R1 K12 ["Primary"]
       27 JUMPIFNOT                        R8 ; [+3]
       28 GETTABLEKS                       R9 R3 K13 ["primaryClusterColor"]
       30 JUMPIF                           R9 ; [+2]
       31 GETTABLEKS                       R9 R3 K14 ["clusterColor"]
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K15 ["createElement"]
       36 LOADK                            R11 K16 ["Frame"]
       37 DUPTABLE                         R12 K21 [{["BackgroundColor3"], ["ZIndex"], ["Position"], ["AnchorPoint"], ["BorderSizePixel"] = 0, ["Size"]}]
       38 SETTABLEKS                       R9 R12 K17 ["BackgroundColor3"]
       40 SETTABLEKS                       R6 R12 K5 ["ZIndex"]
       42 SETTABLEKS                       R4 R12 K3 ["Position"]
       44 GETIMPORT                        R13 K24 [Vector2.new]
       46 LOADN                            R14 0
       47 LOADK                            R15 K25 [0.5]
       48 CALL                             R13 2 1
       49 SETTABLEKS                       R13 R12 K18 ["AnchorPoint"]
       51 SETTABLEKS                       R5 R12 K4 ["Size"]
       53 DUPTABLE                         R13 K28 [{"LeftDiamond", "RightDiamond"}]
       54 GETUPVAL                         R14 0
       55 GETTABLEKS                       R14 R14 K15 ["createElement"]
       57 LOADK                            R15 K16 ["Frame"]
       58 DUPTABLE                         R16 K31 [{["BackgroundColor3"], ["Position"], ["ZIndex"], ["Size"], ["BorderSizePixel"] = 0, ["AnchorPoint"], ["Rotation"] = 45}]
       59 SETTABLEKS                       R9 R16 K17 ["BackgroundColor3"]
       61 GETIMPORT                        R17 K33 [UDim2.fromScale]
       63 LOADN                            R18 0
       64 LOADK                            R19 K25 [0.5]
       65 CALL                             R17 2 1
       66 SETTABLEKS                       R17 R16 K3 ["Position"]
       68 SETTABLEKS                       R6 R16 K5 ["ZIndex"]
       70 SETTABLEKS                       R7 R16 K4 ["Size"]
       72 GETIMPORT                        R17 K24 [Vector2.new]
       74 LOADK                            R18 K25 [0.5]
       75 LOADK                            R19 K25 [0.5]
       76 CALL                             R17 2 1
       77 SETTABLEKS                       R17 R16 K18 ["AnchorPoint"]
       79 CALL                             R14 2 1
       80 SETTABLEKS                       R14 R13 K26 ["LeftDiamond"]
       82 GETUPVAL                         R14 0
       83 GETTABLEKS                       R14 R14 K15 ["createElement"]
       85 LOADK                            R15 K16 ["Frame"]
       86 DUPTABLE                         R16 K31 [{["BackgroundColor3"], ["Position"], ["ZIndex"], ["Size"], ["BorderSizePixel"] = 0, ["AnchorPoint"], ["Rotation"] = 45}]
       87 SETTABLEKS                       R9 R16 K17 ["BackgroundColor3"]
       89 GETIMPORT                        R17 K33 [UDim2.fromScale]
       91 LOADN                            R18 1
       92 LOADK                            R19 K25 [0.5]
       93 CALL                             R17 2 1
       94 SETTABLEKS                       R17 R16 K3 ["Position"]
       96 SETTABLEKS                       R6 R16 K5 ["ZIndex"]
       98 SETTABLEKS                       R7 R16 K4 ["Size"]
      100 GETIMPORT                        R17 K24 [Vector2.new]
      102 LOADK                            R18 K25 [0.5]
      103 LOADK                            R19 K25 [0.5]
      104 CALL                             R17 2 1
      105 SETTABLEKS                       R17 R16 K18 ["AnchorPoint"]
      107 CALL                             R14 2 1
      108 SETTABLEKS                       R14 R13 K27 ["RightDiamond"]
      110 CALL                             R10 3 -1
      111 RETURN                           R10 -1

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
       27 LOADK                            R7 K12 ["KeyframeCluster"]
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
