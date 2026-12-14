PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["ClassName"]
        2 GETTABLEKS                       R2 R0 K1 ["IsA"]
        4 JUMPIFNOT                        R2 ; [+15]
        5 LOADK                            R4 K2 ["JointInstance"]
        6 NAMECALL                         R2 R0 K1 ["IsA"]
        8 CALL                             R2 2 1
        9 JUMPIFNOT                        R2 ; [+2]
       10 JUMPIFEQKS                       R1 K3 ["ManualWeld"] ; [+3]
       12 JUMPIFNOTEQKS                    R1 K4 ["ManualGlue"] ; [+7]
       14 GETUPVAL                         R2 0
       15 LOADK                            R4 K2 ["JointInstance"]
       16 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1
       20 GETUPVAL                         R2 0
       21 MOVE                             R4 R1
       22 NAMECALL                         R2 R2 K5 ["GetClassIcon"]
       24 CALL                             R2 2 -1
       25 RETURN                           R2 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Instance"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["getClassIcon"]
        7 MOVE                             R4 R2
        8 CALL                             R3 1 1
        9 GETTABLEKS                       R4 R1 K3 ["Position"]
       11 GETTABLEKS                       R5 R1 K4 ["Size"]
       13 GETTABLEKS                       R6 R1 K5 ["AnchorPoint"]
       15 GETTABLEKS                       R7 R1 K6 ["IconSize"]
       17 JUMPIF                           R7 ; [+5]
       18 GETIMPORT                        R7 K9 [UDim2.fromScale]
       20 LOADK                            R8 K10 [0.25]
       21 LOADK                            R9 K10 [0.25]
       22 CALL                             R7 2 1
       23 GETUPVAL                         R8 1
       24 GETTABLEKS                       R8 R8 K11 ["createElement"]
       26 GETUPVAL                         R9 2
       27 DUPTABLE                         R10 K12 [{"AnchorPoint", "Position", "Size"}]
       28 SETTABLEKS                       R6 R10 K5 ["AnchorPoint"]
       30 SETTABLEKS                       R4 R10 K3 ["Position"]
       32 SETTABLEKS                       R5 R10 K4 ["Size"]
       34 DUPTABLE                         R11 K16 [{"Layout", "InstanceIcon", "InstanceName"}]
       35 GETUPVAL                         R12 1
       36 GETTABLEKS                       R12 R12 K11 ["createElement"]
       38 LOADK                            R13 K17 ["UIListLayout"]
       39 DUPTABLE                         R14 K22 [{"SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment"}]
       40 GETIMPORT                        R15 K25 [Enum.SortOrder.LayoutOrder]
       42 SETTABLEKS                       R15 R14 K18 ["SortOrder"]
       44 GETIMPORT                        R15 K27 [Enum.FillDirection.Vertical]
       46 SETTABLEKS                       R15 R14 K19 ["FillDirection"]
       48 GETIMPORT                        R15 K29 [Enum.HorizontalAlignment.Center]
       50 SETTABLEKS                       R15 R14 K20 ["HorizontalAlignment"]
       52 GETIMPORT                        R15 K30 [Enum.VerticalAlignment.Center]
       54 SETTABLEKS                       R15 R14 K21 ["VerticalAlignment"]
       56 CALL                             R12 2 1
       57 SETTABLEKS                       R12 R11 K13 ["Layout"]
       59 GETUPVAL                         R12 1
       60 GETTABLEKS                       R12 R12 K11 ["createElement"]
       62 GETUPVAL                         R13 3
       63 DUPTABLE                         R14 K34 [{["LayoutOrder"] = 1, ["SizeConstraint"], ["Style"]}]
       64 GETIMPORT                        R15 K36 [Enum.SizeConstraint.RelativeYY]
       66 SETTABLEKS                       R15 R14 K32 ["SizeConstraint"]
       68 DUPTABLE                         R15 K40 [{"Size", "Image", "ImageRectSize", "ImageRectOffset"}]
       69 SETTABLEKS                       R7 R15 K4 ["Size"]
       71 GETTABLEKS                       R16 R3 K37 ["Image"]
       73 SETTABLEKS                       R16 R15 K37 ["Image"]
       75 GETTABLEKS                       R16 R3 K38 ["ImageRectSize"]
       77 SETTABLEKS                       R16 R15 K38 ["ImageRectSize"]
       79 GETTABLEKS                       R16 R3 K39 ["ImageRectOffset"]
       81 SETTABLEKS                       R16 R15 K39 ["ImageRectOffset"]
       83 SETTABLEKS                       R15 R14 K33 ["Style"]
       85 CALL                             R12 2 1
       86 SETTABLEKS                       R12 R11 K14 ["InstanceIcon"]
       88 GETUPVAL                         R12 1
       89 GETTABLEKS                       R12 R12 K11 ["createElement"]
       91 GETUPVAL                         R13 4
       92 DUPTABLE                         R14 K45 [{["LayoutOrder"] = 2, ["Size"], ["TextXAlignment"], ["Text"], ["TextTruncate"]}]
       93 GETIMPORT                        R15 K9 [UDim2.fromScale]
       95 LOADN                            R16 1
       96 GETTABLEKS                       R18 R7 K46 ["Y"]
       98 GETTABLEKS                       R18 R18 K47 ["Scale"]
      100 SUBRK                            R17 K31 [1] R18
      101 CALL                             R15 2 1
      102 SETTABLEKS                       R15 R14 K4 ["Size"]
      104 GETIMPORT                        R15 K48 [Enum.TextXAlignment.Center]
      106 SETTABLEKS                       R15 R14 K42 ["TextXAlignment"]
      108 GETTABLEKS                       R16 R2 K50 ["Name"]
      110 ORK                              R15 R16 K49 [""]
      111 SETTABLEKS                       R15 R14 K43 ["Text"]
      113 GETIMPORT                        R15 K52 [Enum.TextTruncate.AtEnd]
      115 SETTABLEKS                       R15 R14 K44 ["TextTruncate"]
      117 CALL                             R12 2 1
      118 SETTABLEKS                       R12 R11 K15 ["InstanceName"]
      120 CALL                             R8 3 -1
      121 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["UI"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R1 R1 K8 ["Parent"]
       15 GETIMPORT                        R2 K10 [require]
       17 GETTABLEKS                       R3 R1 K8 ["Parent"]
       19 GETTABLEKS                       R3 R3 K11 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K10 [require]
       24 GETTABLEKS                       R4 R1 K6 ["UI"]
       26 GETTABLEKS                       R4 R4 K12 ["ContextServices"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K13 ["withContext"]
       31 GETIMPORT                        R5 K10 [require]
       33 GETTABLEKS                       R6 R1 K6 ["UI"]
       35 GETTABLEKS                       R6 R6 K14 ["Components"]
       37 GETTABLEKS                       R6 R6 K15 ["Container"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K10 [require]
       42 GETTABLEKS                       R7 R1 K6 ["UI"]
       44 GETTABLEKS                       R7 R7 K14 ["Components"]
       46 GETTABLEKS                       R7 R7 K16 ["Image"]
       48 CALL                             R6 1 1
       49 GETIMPORT                        R7 K10 [require]
       51 GETTABLEKS                       R8 R1 K6 ["UI"]
       53 GETTABLEKS                       R8 R8 K14 ["Components"]
       55 GETTABLEKS                       R8 R8 K17 ["TextLabel"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K10 [require]
       60 GETTABLEKS                       R9 R1 K18 ["Util"]
       62 GETTABLEKS                       R9 R9 K19 ["Typecheck"]
       64 CALL                             R8 1 1
       65 GETTABLEKS                       R9 R2 K20 ["PureComponent"]
       67 LOADK                            R11 K21 ["AssetRenderThumbnail"]
       68 NAMECALL                         R9 R9 K22 ["extend"]
       70 CALL                             R9 2 1
       71 GETTABLEKS                       R10 R8 K23 ["wrap"]
       73 MOVE                             R11 R9
       74 GETIMPORT                        R12 K5 [script]
       76 CALL                             R10 2 0
       77 DUPCLOSURE                       R10 K24 [PROTO_0]
       78 CAPTURE                          VAL R0
       79 SETTABLEKS                       R10 R9 K25 ["getClassIcon"]
       81 NEWCLOSURE                       R10 P1
       82 CAPTURE                          REF R9
       83 CAPTURE                          VAL R2
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R7
       87 SETTABLEKS                       R10 R9 K26 ["render"]
       89 MOVE                             R10 R4
       90 DUPTABLE                         R11 K28 [{"Stylizer"}]
       91 GETTABLEKS                       R12 R3 K27 ["Stylizer"]
       93 SETTABLEKS                       R12 R11 K27 ["Stylizer"]
       95 CALL                             R10 1 1
       96 MOVE                             R11 R9
       97 CALL                             R10 1 1
       98 MOVE                             R9 R10
       99 CLOSEUPVALS                      R9
      100 RETURN                           R9 1
