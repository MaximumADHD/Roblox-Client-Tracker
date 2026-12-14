PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K5 [{["tag"] = "stroke-default radius-medium bg-surface-200", ["Size"], ["LayoutOrder"]}]
        5 GETIMPORT                        R4 K8 [UDim2.fromOffset]
        7 LOADN                            R5 150
        8 LOADN                            R6 150
        9 CALL                             R4 2 1
       10 SETTABLEKS                       R4 R3 K3 ["Size"]
       12 SETTABLEKS                       R0 R3 K4 ["LayoutOrder"]
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["dialogLookType"]
        2 JUMPIF                           R1 ; [+5]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R3 R0 K1 ["LayoutOrder"]
        6 CALL                             R2 1 -1
        7 RETURN                           R2 -1
        8 JUMPIFEQKS                       R1 K2 ["MakeupLook"] ; [+2]
       10 LOADB                            R2 0 +1
       11 LOADB                            R2 1
       12 JUMPIFEQKS                       R1 K3 ["AvatarLook"] ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 JUMPIFNOT                        R2 ; [+19]
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K4 ["createElement"]
       20 GETUPVAL                         R5 2
       21 DUPTABLE                         R6 K7 [{"LayoutOrder", "worldModel", "skinColor"}]
       22 GETTABLEKS                       R7 R0 K1 ["LayoutOrder"]
       24 SETTABLEKS                       R7 R6 K1 ["LayoutOrder"]
       26 GETTABLEKS                       R7 R0 K8 ["makeupWorldModel"]
       28 SETTABLEKS                       R7 R6 K5 ["worldModel"]
       30 GETTABLEKS                       R7 R0 K9 ["makeupSkinColor"]
       32 SETTABLEKS                       R7 R6 K6 ["skinColor"]
       34 CALL                             R4 2 -1
       35 RETURN                           R4 -1
       36 JUMPIFNOT                        R3 ; [+46]
       37 LOADNIL                          R4
       38 GETTABLEKS                       R5 R0 K10 ["itemsList"]
       40 JUMPIFNOT                        R5 ; [+18]
       41 GETTABLEKS                       R5 R0 K10 ["itemsList"]
       43 LOADNIL                          R6
       44 LOADNIL                          R7
       45 FORGPREP                         R5
       46 GETTABLEKS                       R10 R9 K11 ["itemRowType"]
       48 JUMPIFNOTEQKS                    R10 K12 ["BodyColor"] ; [+8]
       50 GETTABLEKS                       R10 R9 K13 ["rowState"]
       52 JUMPIFNOTEQKS                    R10 K14 ["Selected"] ; [+4]
       54 GETTABLEKS                       R4 R9 K15 ["color"]
       56 JUMP                             ; [+2]
       57 FORGLOOP                         R5 2 ; [-12]
       59 JUMPIF                           R4 ; [+2]
       60 GETTABLEKS                       R4 R0 K9 ["makeupSkinColor"]
       62 GETUPVAL                         R5 1
       63 GETTABLEKS                       R5 R5 K4 ["createElement"]
       65 GETUPVAL                         R6 3
       66 DUPTABLE                         R7 K19 [{"bodyColor", "bodyProportions", "LayoutOrder", "dummy"}]
       67 SETTABLEKS                       R4 R7 K16 ["bodyColor"]
       69 GETTABLEKS                       R8 R0 K17 ["bodyProportions"]
       71 SETTABLEKS                       R8 R7 K17 ["bodyProportions"]
       73 GETTABLEKS                       R8 R0 K1 ["LayoutOrder"]
       75 SETTABLEKS                       R8 R7 K1 ["LayoutOrder"]
       77 GETTABLEKS                       R8 R0 K18 ["dummy"]
       79 SETTABLEKS                       R8 R7 K18 ["dummy"]
       81 CALL                             R5 2 -1
       82 RETURN                           R5 -1
       83 GETUPVAL                         R4 0
       84 GETTABLEKS                       R5 R0 K1 ["LayoutOrder"]
       86 CALL                             R4 1 -1
       87 RETURN                           R4 -1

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
       25 GETTABLEKS                       R5 R0 K10 ["Src"]
       27 GETTABLEKS                       R5 R5 K11 ["Types"]
       29 CALL                             R4 1 1
       30 GETIMPORT                        R5 K5 [require]
       32 GETTABLEKS                       R6 R0 K10 ["Src"]
       34 GETTABLEKS                       R6 R6 K12 ["Components"]
       36 GETTABLEKS                       R6 R6 K13 ["LookComposerDialog"]
       38 GETTABLEKS                       R6 R6 K14 ["DEPRECATED_MakeupLookPreview"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K10 ["Src"]
       45 GETTABLEKS                       R7 R7 K12 ["Components"]
       47 GETTABLEKS                       R7 R7 K13 ["LookComposerDialog"]
       49 GETTABLEKS                       R7 R7 K15 ["DEPRECATED_AvatarLookPreview"]
       51 CALL                             R6 1 1
       52 DUPCLOSURE                       R7 K16 [PROTO_0]
       53 CAPTURE                          VAL R1
       54 CAPTURE                          VAL R3
       55 DUPCLOSURE                       R8 K17 [PROTO_1]
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R6
       60 RETURN                           R8 1
