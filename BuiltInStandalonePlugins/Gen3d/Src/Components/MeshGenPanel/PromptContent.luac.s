PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useContext"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["Context"]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["createElement"]
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K5 ["Component"]
       19 DUPTABLE                         R5 K20 [{["label"] = "", ["text"], ["placeholder"], ["onChanged"], ["onSubmit"], ["numLines"] = 2, ["size"], ["variant"], ["width"], ["testId"] = "MeshGenPrompt", ["LayoutOrder"]}]
       20 GETTABLEKS                       R6 R0 K21 ["prompt"]
       22 SETTABLEKS                       R6 R5 K8 ["text"]
       24 LOADK                            R8 K22 ["MeshGenPanel"]
       25 LOADK                            R9 K23 ["PromptPlaceholder"]
       26 NAMECALL                         R6 R2 K24 ["getText"]
       28 CALL                             R6 3 1
       29 SETTABLEKS                       R6 R5 K9 ["placeholder"]
       31 GETTABLEKS                       R6 R0 K25 ["onPromptChanged"]
       33 SETTABLEKS                       R6 R5 K10 ["onChanged"]
       35 GETUPVAL                         R6 1
       36 GETTABLEKS                       R6 R6 K2 ["useContext"]
       38 GETUPVAL                         R7 4
       39 GETTABLEKS                       R7 R7 K26 ["Components"]
       41 GETTABLEKS                       R7 R7 K27 ["PagePrimaryActionContext"]
       43 CALL                             R6 1 1
       44 SETTABLEKS                       R6 R5 K11 ["onSubmit"]
       46 GETUPVAL                         R6 0
       47 GETTABLEKS                       R6 R6 K28 ["Enums"]
       49 GETTABLEKS                       R6 R6 K29 ["InputSize"]
       51 GETTABLEKS                       R6 R6 K30 ["Small"]
       53 SETTABLEKS                       R6 R5 K14 ["size"]
       55 GETUPVAL                         R6 0
       56 GETTABLEKS                       R6 R6 K28 ["Enums"]
       58 GETTABLEKS                       R6 R6 K31 ["InputVariant"]
       60 GETTABLEKS                       R6 R6 K32 ["Utility"]
       62 SETTABLEKS                       R6 R5 K15 ["variant"]
       64 GETIMPORT                        R6 K35 [UDim.new]
       66 LOADN                            R7 1
       67 GETTABLEKS                       R9 R1 K36 ["Size"]
       69 GETTABLEKS                       R9 R9 K37 ["Size_800"]
       71 MINUS                            R8 R9
       72 CALL                             R6 2 1
       73 SETTABLEKS                       R6 R5 K16 ["width"]
       75 GETTABLEKS                       R6 R0 K19 ["LayoutOrder"]
       77 SETTABLEKS                       R6 R5 K19 ["LayoutOrder"]
       79 CALL                             R3 2 -1
       80 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Gen3dCore"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Components"]
       45 GETTABLEKS                       R6 R6 K15 ["PromptTextArea"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K16 [PROTO_0]
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R2
       54 GETTABLEKS                       R7 R3 K17 ["memo"]
       56 MOVE                             R8 R6
       57 CALL                             R7 1 -1
       58 RETURN                           R7 -1
