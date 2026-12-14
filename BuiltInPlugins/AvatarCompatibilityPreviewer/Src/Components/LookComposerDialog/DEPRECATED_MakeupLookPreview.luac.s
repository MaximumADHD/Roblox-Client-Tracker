PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+2]
        2 LOADNIL                          R0
        3 RETURN                           R0 1
        4 GETUPVAL                         R0 0
        5 LOADK                            R2 K0 ["Model"]
        6 NAMECALL                         R0 R0 K1 ["FindFirstChildWhichIsA"]
        8 CALL                             R0 2 1
        9 JUMPIF                           R0 ; [+2]
       10 LOADNIL                          R1
       11 RETURN                           R1 1
       12 NAMECALL                         R1 R0 K2 ["Clone"]
       14 CALL                             R1 1 1
       15 LOADK                            R4 K3 ["Head"]
       16 NAMECALL                         R2 R1 K4 ["FindFirstChild"]
       18 CALL                             R2 2 1
       19 JUMPIFNOT                        R2 ; [+5]
       20 LOADK                            R5 K5 ["BasePart"]
       21 NAMECALL                         R3 R2 K6 ["IsA"]
       23 CALL                             R3 2 1
       24 JUMPIF                           R3 ; [+2]
       25 LOADNIL                          R3
       26 RETURN                           R3 1
       27 SETTABLEKS                       R2 R1 K7 ["PrimaryPart"]
       29 GETUPVAL                         R3 1
       30 SETTABLEKS                       R3 R2 K8 ["Color"]
       32 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createFaceCamera"]
        3 CALL                             R0 0 1
        4 JUMPIF                           R0 ; [+4]
        5 GETIMPORT                        R0 K3 [Instance.new]
        7 LOADK                            R1 K4 ["Camera"]
        8 CALL                             R0 1 1
        9 RETURN                           R0 1

PROTO_2:
        0 LOADK                            R3 K0 ["Head"]
        1 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        3 CALL                             R1 2 1
        4 GETTABLEKS                       R2 R1 K2 ["Position"]
        6 DUPTABLE                         R3 K6 [{"focus", "cframe", "fov"}]
        7 GETIMPORT                        R4 K9 [CFrame.new]
        9 MOVE                             R5 R2
       10 CALL                             R4 1 1
       11 SETTABLEKS                       R4 R3 K3 ["focus"]
       13 GETIMPORT                        R5 K9 [CFrame.new]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R7 R7 K7 ["CFrame"]
       18 GETTABLEKS                       R7 R7 K2 ["Position"]
       20 ADD                              R6 R2 R7
       21 CALL                             R5 1 1
       22 GETUPVAL                         R6 0
       23 GETTABLEKS                       R6 R6 K7 ["CFrame"]
       25 GETTABLEKS                       R6 R6 K10 ["Rotation"]
       27 MUL                              R4 R5 R6
       28 SETTABLEKS                       R4 R3 K4 ["cframe"]
       30 GETUPVAL                         R4 0
       31 GETTABLEKS                       R4 R4 K11 ["FieldOfView"]
       33 SETTABLEKS                       R4 R3 K5 ["fov"]
       35 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 LOADK                            R2 K0 ["Head"]
        5 NAMECALL                         R0 R0 K1 ["FindFirstChild"]
        7 CALL                             R0 2 1
        8 JUMPIFNOT                        R0 ; [+8]
        9 LOADK                            R3 K2 ["BasePart"]
       10 NAMECALL                         R1 R0 K3 ["IsA"]
       12 CALL                             R1 2 1
       13 JUMPIFNOT                        R1 ; [+3]
       14 GETUPVAL                         R1 1
       15 SETTABLEKS                       R1 R0 K4 ["Color"]
       17 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["worldModel"]
        2 GETTABLEKS                       R2 R0 K1 ["skinColor"]
        4 JUMPIF                           R2 ; [+3]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["DEFAULT_SKIN_COLOR"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K3 ["useMemo"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R2
       14 NEWTABLE                         R5 0 1
       16 MOVE                             R6 R1
       17 SETLIST                          R5 R6 1 [1]
       19 CALL                             R3 2 1
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K4 ["useState"]
       23 DUPCLOSURE                       R5 K5 [PROTO_1]
       24 CAPTURE                          UPVAL U2
       25 CALL                             R4 1 2
       26 GETUPVAL                         R6 1
       27 GETTABLEKS                       R6 R6 K6 ["useCallback"]
       29 NEWCLOSURE                       R7 P2
       30 CAPTURE                          VAL R4
       31 NEWTABLE                         R8 0 1
       33 MOVE                             R9 R4
       34 SETLIST                          R8 R9 1 [1]
       36 CALL                             R6 2 1
       37 GETUPVAL                         R7 1
       38 GETTABLEKS                       R7 R7 K7 ["useEffect"]
       40 NEWCLOSURE                       R8 P3
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R2
       43 NEWTABLE                         R9 0 2
       45 MOVE                             R10 R2
       46 MOVE                             R11 R3
       47 SETLIST                          R9 R10 2 [1]
       49 CALL                             R7 2 0
       50 GETUPVAL                         R7 1
       51 GETTABLEKS                       R7 R7 K8 ["createElement"]
       53 GETUPVAL                         R8 3
       54 DUPTABLE                         R9 K13 [{["tag"] = "stroke-default radius-medium bg-surface-200", ["Size"], ["LayoutOrder"]}]
       55 GETIMPORT                        R10 K16 [UDim2.fromOffset]
       57 LOADN                            R11 150
       58 LOADN                            R12 150
       59 CALL                             R10 2 1
       60 SETTABLEKS                       R10 R9 K11 ["Size"]
       62 GETTABLEKS                       R10 R0 K12 ["LayoutOrder"]
       64 SETTABLEKS                       R10 R9 K12 ["LayoutOrder"]
       66 DUPTABLE                         R10 K19 [{"Preview", "LoadingOverlay"}]
       67 JUMPIFNOT                        R3 ; [+11]
       68 GETUPVAL                         R11 1
       69 GETTABLEKS                       R11 R11 K8 ["createElement"]
       71 GETUPVAL                         R12 4
       72 DUPTABLE                         R13 K24 [{["Model"], ["GetCameraModifications"], ["Static"] = True}]
       73 SETTABLEKS                       R3 R13 K20 ["Model"]
       75 SETTABLEKS                       R6 R13 K21 ["GetCameraModifications"]
       77 CALL                             R11 2 1
       78 JUMP                             ; [+1]
       79 LOADNIL                          R11
       80 SETTABLEKS                       R11 R10 K17 ["Preview"]
       82 JUMPIF                           R3 ; [+39]
       83 GETUPVAL                         R11 1
       84 GETTABLEKS                       R11 R11 K8 ["createElement"]
       86 GETUPVAL                         R12 3
       87 DUPTABLE                         R13 K28 [{["tag"] = "size-full bg-surface-200", ["ZIndex"] = 10}]
       88 DUPTABLE                         R14 K30 [{"LoadingIndicator"}]
       89 GETUPVAL                         R15 1
       90 GETTABLEKS                       R15 R15 K8 ["createElement"]
       92 GETUPVAL                         R16 5
       93 GETTABLEKS                       R16 R16 K29 ["LoadingIndicator"]
       95 DUPTABLE                         R17 K33 [{"Size", "AnchorPoint", "Position"}]
       96 GETIMPORT                        R18 K16 [UDim2.fromOffset]
       98 LOADN                            R19 32
       99 LOADN                            R20 32
      100 CALL                             R18 2 1
      101 SETTABLEKS                       R18 R17 K11 ["Size"]
      103 GETIMPORT                        R18 K36 [Vector2.new]
      105 LOADK                            R19 K37 [0.5]
      106 LOADK                            R20 K37 [0.5]
      107 CALL                             R18 2 1
      108 SETTABLEKS                       R18 R17 K31 ["AnchorPoint"]
      110 GETIMPORT                        R18 K39 [UDim2.fromScale]
      112 LOADK                            R19 K37 [0.5]
      113 LOADK                            R20 K37 [0.5]
      114 CALL                             R18 2 1
      115 SETTABLEKS                       R18 R17 K32 ["Position"]
      117 CALL                             R15 2 1
      118 SETTABLEKS                       R15 R14 K29 ["LoadingIndicator"]
      120 CALL                             R11 3 1
      121 JUMP                             ; [+1]
      122 LOADNIL                          R11
      123 SETTABLEKS                       R11 R10 K18 ["LoadingOverlay"]
      125 CALL                             R7 3 -1
      126 RETURN                           R7 -1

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
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K12 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Util"]
       38 GETTABLEKS                       R7 R7 K14 ["Constants"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K5 [require]
       43 GETTABLEKS                       R8 R0 K12 ["Src"]
       45 GETTABLEKS                       R8 R8 K15 ["Types"]
       47 CALL                             R7 1 1
       48 GETIMPORT                        R8 K5 [require]
       50 GETTABLEKS                       R9 R0 K12 ["Src"]
       52 GETTABLEKS                       R9 R9 K16 ["Components"]
       54 GETTABLEKS                       R9 R9 K17 ["ModelPreview"]
       56 CALL                             R8 1 1
       57 GETIMPORT                        R9 K5 [require]
       59 GETTABLEKS                       R10 R0 K12 ["Src"]
       61 GETTABLEKS                       R10 R10 K13 ["Util"]
       63 GETTABLEKS                       R10 R10 K18 ["DEPRECATED_MakeupLookPreviewUtils"]
       65 CALL                             R9 1 1
       66 DUPCLOSURE                       R10 K19 [PROTO_4]
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R1
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R3
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R5
       73 RETURN                           R10 1
