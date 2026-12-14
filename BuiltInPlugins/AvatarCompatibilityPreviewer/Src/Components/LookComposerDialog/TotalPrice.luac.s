PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 CALL                             R2 0 1
        6 GETTABLEKS                       R3 R2 K1 ["Color"]
        8 GETTABLEKS                       R3 R3 K2 ["Content"]
       10 GETTABLEKS                       R3 R3 K3 ["Emphasis"]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K4 ["createElement"]
       15 GETUPVAL                         R5 3
       16 DUPTABLE                         R6 K8 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
       17 GETTABLEKS                       R7 R0 K7 ["LayoutOrder"]
       19 SETTABLEKS                       R7 R6 K7 ["LayoutOrder"]
       21 DUPTABLE                         R7 K11 [{"Title", "PriceRow"}]
       22 GETUPVAL                         R8 2
       23 GETTABLEKS                       R8 R8 K4 ["createElement"]
       25 GETUPVAL                         R9 4
       26 DUPTABLE                         R10 K15 [{["Text"], ["tag"] = "auto-xy text-label-medium content-emphasis", ["LayoutOrder"] = 1}]
       27 LOADK                            R13 K16 ["LookComposerDialog"]
       28 LOADK                            R14 K17 ["TotalPrice"]
       29 NAMECALL                         R11 R1 K18 ["getText"]
       31 CALL                             R11 3 1
       32 SETTABLEKS                       R11 R10 K12 ["Text"]
       34 CALL                             R8 2 1
       35 SETTABLEKS                       R8 R7 K9 ["Title"]
       37 GETUPVAL                         R8 2
       38 GETTABLEKS                       R8 R8 K4 ["createElement"]
       40 GETUPVAL                         R9 3
       41 DUPTABLE                         R10 K21 [{["tag"] = "row align-y-center gap-xsmall auto-xy", ["LayoutOrder"] = 2}]
       42 DUPTABLE                         R11 K24 [{"RobuxIcon", "PriceText"}]
       43 GETUPVAL                         R12 2
       44 GETTABLEKS                       R12 R12 K4 ["createElement"]
       46 GETUPVAL                         R13 5
       47 DUPTABLE                         R14 K29 [{["Image"] = "rbxasset://textures/ui/common/robux_small.png", ["Size"], ["imageStyle"], ["LayoutOrder"] = 1}]
       48 GETIMPORT                        R15 K32 [UDim2.fromOffset]
       50 LOADN                            R16 16
       51 LOADN                            R17 16
       52 CALL                             R15 2 1
       53 SETTABLEKS                       R15 R14 K27 ["Size"]
       55 SETTABLEKS                       R3 R14 K28 ["imageStyle"]
       57 CALL                             R12 2 1
       58 SETTABLEKS                       R12 R11 K22 ["RobuxIcon"]
       60 GETUPVAL                         R12 2
       61 GETTABLEKS                       R12 R12 K4 ["createElement"]
       63 GETUPVAL                         R13 4
       64 DUPTABLE                         R14 K34 [{["Text"], ["tag"] = "auto-xy text-label-medium content-default", ["LayoutOrder"] = 2}]
       65 GETTABLEKS                       R16 R0 K35 ["price"]
       67 FASTCALL1                        TOSTRING R16 ; [+2]
       68 GETIMPORT                        R15 K37 [tostring]
       70 CALL                             R15 1 1
       71 SETTABLEKS                       R15 R14 K12 ["Text"]
       73 CALL                             R12 2 1
       74 SETTABLEKS                       R12 R11 K23 ["PriceText"]
       76 CALL                             R8 3 1
       77 SETTABLEKS                       R8 R7 K10 ["PriceRow"]
       79 CALL                             R4 3 -1
       80 RETURN                           R4 -1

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
       23 GETTABLEKS                       R4 R2 K10 ["Text"]
       25 GETTABLEKS                       R5 R2 K11 ["Image"]
       27 GETTABLEKS                       R6 R2 K12 ["Hooks"]
       29 GETTABLEKS                       R6 R6 K13 ["useTokens"]
       31 GETIMPORT                        R7 K5 [require]
       33 GETTABLEKS                       R8 R0 K6 ["Packages"]
       35 GETTABLEKS                       R8 R8 K14 ["Framework"]
       37 CALL                             R7 1 1
       38 GETTABLEKS                       R8 R7 K15 ["ContextServices"]
       40 GETTABLEKS                       R8 R8 K16 ["Localization"]
       42 DUPCLOSURE                       R9 K17 [PROTO_0]
       43 CAPTURE                          VAL R8
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R5
       49 RETURN                           R9 1
