PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["Text"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["createElement"]
       11 LOADK                            R4 K4 ["Frame"]
       12 DUPTABLE                         R5 K8 [{["BackgroundTransparency"] = 1, ["Size"]}]
       13 GETIMPORT                        R6 K11 [UDim2.fromScale]
       15 LOADN                            R7 1
       16 LOADN                            R8 1
       17 CALL                             R6 2 1
       18 SETTABLEKS                       R6 R5 K7 ["Size"]
       20 DUPTABLE                         R6 K14 [{"UIPadding", "Error"}]
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K3 ["createElement"]
       24 LOADK                            R8 K12 ["UIPadding"]
       25 DUPTABLE                         R9 K19 [{"PaddingBottom", "PaddingTop", "PaddingLeft", "PaddingRight"}]
       26 GETIMPORT                        R10 K22 [UDim.new]
       28 LOADN                            R11 0
       29 LOADN                            R12 16
       30 CALL                             R10 2 1
       31 SETTABLEKS                       R10 R9 K15 ["PaddingBottom"]
       33 GETIMPORT                        R10 K22 [UDim.new]
       35 LOADN                            R11 0
       36 LOADN                            R12 16
       37 CALL                             R10 2 1
       38 SETTABLEKS                       R10 R9 K16 ["PaddingTop"]
       40 GETIMPORT                        R10 K22 [UDim.new]
       42 LOADN                            R11 0
       43 LOADN                            R12 16
       44 CALL                             R10 2 1
       45 SETTABLEKS                       R10 R9 K17 ["PaddingLeft"]
       47 GETIMPORT                        R10 K22 [UDim.new]
       49 LOADN                            R11 0
       50 LOADN                            R12 16
       51 CALL                             R10 2 1
       52 SETTABLEKS                       R10 R9 K18 ["PaddingRight"]
       54 CALL                             R7 2 1
       55 SETTABLEKS                       R7 R6 K12 ["UIPadding"]
       57 GETUPVAL                         R7 0
       58 GETTABLEKS                       R7 R7 K3 ["createElement"]
       60 LOADK                            R8 K23 ["TextLabel"]
       61 DUPTABLE                         R9 K32 [{["Size"], ["BackgroundTransparency"] = 1, ["Text"], ["Font"], ["TextColor3"], ["TextSize"] = 18, ["TextXAlignment"], ["TextYAlignment"], ["TextWrapped"] = True}]
       62 GETIMPORT                        R10 K11 [UDim2.fromScale]
       64 LOADN                            R11 1
       65 LOADN                            R12 1
       66 CALL                             R10 2 1
       67 SETTABLEKS                       R10 R9 K7 ["Size"]
       69 SETTABLEKS                       R2 R9 K2 ["Text"]
       71 GETTABLEKS                       R10 R1 K33 ["labels"]
       73 GETTABLEKS                       R10 R10 K34 ["MainFont"]
       75 SETTABLEKS                       R10 R9 K24 ["Font"]
       77 GETTABLEKS                       R10 R1 K33 ["labels"]
       79 GETTABLEKS                       R10 R10 K35 ["MainText"]
       81 SETTABLEKS                       R10 R9 K25 ["TextColor3"]
       83 GETIMPORT                        R10 K38 [Enum.TextXAlignment.Center]
       85 SETTABLEKS                       R10 R9 K28 ["TextXAlignment"]
       87 GETIMPORT                        R10 K39 [Enum.TextYAlignment.Center]
       89 SETTABLEKS                       R10 R9 K29 ["TextYAlignment"]
       91 CALL                             R7 2 1
       92 SETTABLEKS                       R7 R6 K13 ["Error"]
       94 CALL                             R3 3 -1
       95 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["ContextServices"]
       25 GETTABLEKS                       R4 R3 K9 ["withContext"]
       27 GETTABLEKS                       R5 R1 K10 ["Component"]
       29 LOADK                            R7 K11 ["FeatureDisabledPage"]
       30 NAMECALL                         R5 R5 K12 ["extend"]
       32 CALL                             R5 2 1
       33 DUPCLOSURE                       R6 K13 [PROTO_0]
       34 CAPTURE                          VAL R1
       35 SETTABLEKS                       R6 R5 K14 ["render"]
       37 MOVE                             R6 R4
       38 DUPTABLE                         R7 K16 [{"Stylizer"}]
       39 GETTABLEKS                       R8 R3 K15 ["Stylizer"]
       41 SETTABLEKS                       R8 R7 K15 ["Stylizer"]
       43 CALL                             R6 1 1
       44 MOVE                             R7 R5
       45 CALL                             R6 1 1
       46 MOVE                             R5 R6
       47 RETURN                           R5 1
