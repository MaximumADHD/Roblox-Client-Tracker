PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["Clone"]
        2 CALL                             R2 1 1
        3 JUMPIFEQKNIL                     R1 ; [+27]
        5 LOADK                            R5 K1 ["BodyColors"]
        6 NAMECALL                         R3 R2 K2 ["FindFirstChildWhichIsA"]
        8 CALL                             R3 2 1
        9 JUMPIFNOT                        R3 ; [+2]
       10 MOVE                             R4 R3
       11 JUMP                             ; [+4]
       12 GETIMPORT                        R4 K5 [Instance.new]
       14 LOADK                            R5 K1 ["BodyColors"]
       15 CALL                             R4 1 1
       16 JUMPIF                           R3 ; [+2]
       17 SETTABLEKS                       R2 R4 K6 ["Parent"]
       19 SETTABLEKS                       R1 R4 K7 ["HeadColor3"]
       21 SETTABLEKS                       R1 R4 K8 ["TorsoColor3"]
       23 SETTABLEKS                       R1 R4 K9 ["LeftArmColor3"]
       25 SETTABLEKS                       R1 R4 K10 ["RightArmColor3"]
       27 SETTABLEKS                       R1 R4 K11 ["LeftLegColor3"]
       29 SETTABLEKS                       R1 R4 K12 ["RightLegColor3"]
       31 GETIMPORT                        R3 K5 [Instance.new]
       33 LOADK                            R4 K13 ["WorldModel"]
       34 CALL                             R3 1 1
       35 LOADK                            R4 K14 ["Dummy"]
       36 SETTABLEKS                       R4 R2 K15 ["Name"]
       38 SETTABLEKS                       R3 R2 K6 ["Parent"]
       40 GETTABLEKS                       R4 R2 K16 ["PrimaryPart"]
       42 JUMPIFEQKNIL                     R4 ; [+5]
       44 GETTABLEKS                       R4 R2 K16 ["PrimaryPart"]
       46 SETTABLEKS                       R4 R3 K16 ["PrimaryPart"]
       48 GETIMPORT                        R6 K18 [CFrame.new]
       50 CALL                             R6 0 -1
       51 NAMECALL                         R4 R3 K19 ["PivotTo"]
       53 CALL                             R4 -1 0
       54 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 0
        6 GETUPVAL                         R2 2
        7 CALL                             R0 2 1
        8 GETUPVAL                         R1 3
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          VAL R0
       13 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["bodyColor"]
        2 GETTABLEKS                       R2 R0 K1 ["bodyProportions"]
        4 GETTABLEKS                       R3 R0 K2 ["dummy"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useState"]
        9 LOADNIL                          R5
       10 CALL                             R4 1 2
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K4 ["useEffect"]
       14 NEWCLOSURE                       R7 P0
       15 CAPTURE                          VAL R3
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R5
       19 NEWTABLE                         R8 0 3
       21 MOVE                             R9 R3
       22 MOVE                             R10 R1
       23 MOVE                             R11 R2
       24 SETLIST                          R8 R9 3 [1]
       26 CALL                             R6 2 0
       27 JUMPIFEQKNIL                     R4 ; [+67]
       29 GETTABLEKS                       R6 R4 K5 ["PrimaryPart"]
       31 JUMPIFEQKNIL                     R6 ; [+63]
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K6 ["createElement"]
       36 GETUPVAL                         R7 2
       37 DUPTABLE                         R8 K11 [{["tag"] = "stroke-default radius-medium clip bg-surface-200", ["Size"], ["LayoutOrder"]}]
       38 GETIMPORT                        R9 K14 [UDim2.fromOffset]
       40 LOADN                            R10 150
       41 LOADN                            R11 150
       42 CALL                             R9 2 1
       43 SETTABLEKS                       R9 R8 K9 ["Size"]
       45 GETTABLEKS                       R9 R0 K10 ["LayoutOrder"]
       47 SETTABLEKS                       R9 R8 K10 ["LayoutOrder"]
       49 DUPTABLE                         R9 K16 [{"AvatarPreview"}]
       50 GETUPVAL                         R10 0
       51 GETTABLEKS                       R10 R10 K6 ["createElement"]
       53 GETUPVAL                         R11 3
       54 DUPTABLE                         R12 K26 [{["FocusDirection"], ["Model"], ["Static"] = True, ["ShouldClone"] = False, ["Ambient"], ["LightColor"], ["LightDirection"]}]
       55 GETTABLEKS                       R13 R4 K5 ["PrimaryPart"]
       57 GETTABLEKS                       R13 R13 K27 ["CFrame"]
       59 GETTABLEKS                       R13 R13 K28 ["LookVector"]
       61 SETTABLEKS                       R13 R12 K17 ["FocusDirection"]
       63 SETTABLEKS                       R4 R12 K18 ["Model"]
       65 GETIMPORT                        R13 K31 [Color3.new]
       67 LOADK                            R14 K32 [0.5]
       68 LOADK                            R15 K32 [0.5]
       69 LOADK                            R16 K32 [0.5]
       70 CALL                             R13 3 1
       71 SETTABLEKS                       R13 R12 K23 ["Ambient"]
       73 GETIMPORT                        R13 K31 [Color3.new]
       75 LOADN                            R14 1
       76 LOADN                            R15 1
       77 LOADN                            R16 1
       78 CALL                             R13 3 1
       79 SETTABLEKS                       R13 R12 K24 ["LightColor"]
       81 GETTABLEKS                       R14 R4 K5 ["PrimaryPart"]
       83 GETTABLEKS                       R14 R14 K27 ["CFrame"]
       85 GETTABLEKS                       R14 R14 K28 ["LookVector"]
       87 MINUS                            R13 R14
       88 SETTABLEKS                       R13 R12 K25 ["LightDirection"]
       90 CALL                             R10 2 1
       91 SETTABLEKS                       R10 R9 K15 ["AvatarPreview"]
       93 CALL                             R6 3 -1
       94 RETURN                           R6 -1
       95 GETUPVAL                         R6 0
       96 GETTABLEKS                       R6 R6 K6 ["createElement"]
       98 GETUPVAL                         R7 2
       99 DUPTABLE                         R8 K34 [{["tag"] = "stroke-default radius-medium bg-surface-200", ["Size"], ["LayoutOrder"]}]
      100 GETIMPORT                        R9 K14 [UDim2.fromOffset]
      102 LOADN                            R10 150
      103 LOADN                            R11 150
      104 CALL                             R9 2 1
      105 SETTABLEKS                       R9 R8 K9 ["Size"]
      107 GETTABLEKS                       R9 R0 K10 ["LayoutOrder"]
      109 SETTABLEKS                       R9 R8 K10 ["LayoutOrder"]
      111 CALL                             R6 2 -1
      112 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R0 K6 ["Packages"]
       27 GETTABLEKS                       R5 R5 K10 ["Framework"]
       29 CALL                             R4 1 1
       30 GETTABLEKS                       R5 R4 K11 ["UI"]
       32 GETTABLEKS                       R6 R5 K12 ["AssetRenderModel"]
       34 GETIMPORT                        R7 K5 [require]
       36 GETTABLEKS                       R8 R0 K13 ["Src"]
       38 GETTABLEKS                       R8 R8 K14 ["Types"]
       40 CALL                             R7 1 1
       41 DUPCLOSURE                       R8 K15 [PROTO_0]
       42 DUPCLOSURE                       R9 K16 [PROTO_3]
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R8
       45 CAPTURE                          VAL R3
       46 CAPTURE                          VAL R6
       47 RETURN                           R9 1
