PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["ImageLabel"]
        4 DUPTABLE                         R3 K6 [{["Name"] = "LoadingPrompt", ["Size"], ["BackgroundColor3"]}]
        5 GETIMPORT                        R4 K9 [UDim2.fromScale]
        7 LOADN                            R5 1
        8 LOADN                            R6 1
        9 CALL                             R4 2 1
       10 SETTABLEKS                       R4 R3 K4 ["Size"]
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K10 ["Theme"]
       15 GETIMPORT                        R6 K14 [Enum.StudioStyleGuideColor.MainBackground]
       17 GETIMPORT                        R7 K17 [Enum.StudioStyleGuideModifier.Default]
       19 NAMECALL                         R4 R4 K18 ["GetColor"]
       21 CALL                             R4 3 1
       22 SETTABLEKS                       R4 R3 K5 ["BackgroundColor3"]
       24 DUPTABLE                         R4 K20 [{"description"}]
       25 GETUPVAL                         R5 0
       26 GETTABLEKS                       R5 R5 K0 ["createElement"]
       28 LOADK                            R6 K21 ["TextLabel"]
       29 DUPTABLE                         R7 K34 [{["AnchorPoint"], ["BackgroundTransparency"] = 1, ["Font"], ["Name"] = "Description", ["Position"], ["Size"], ["Text"] = "Importing Avatar, please wait...", ["TextSize"], ["TextXAlignment"], ["TextYAlignment"], ["TextColor3"]}]
       30 GETIMPORT                        R8 K37 [Vector2.new]
       32 LOADK                            R9 K38 [0.5]
       33 LOADK                            R10 K38 [0.5]
       34 CALL                             R8 2 1
       35 SETTABLEKS                       R8 R7 K22 ["AnchorPoint"]
       37 GETUPVAL                         R8 2
       38 GETTABLEKS                       R8 R8 K39 ["FONT"]
       40 SETTABLEKS                       R8 R7 K25 ["Font"]
       42 GETIMPORT                        R8 K9 [UDim2.fromScale]
       44 LOADK                            R9 K38 [0.5]
       45 LOADK                            R10 K38 [0.5]
       46 CALL                             R8 2 1
       47 SETTABLEKS                       R8 R7 K27 ["Position"]
       49 GETIMPORT                        R8 K9 [UDim2.fromScale]
       51 LOADN                            R9 1
       52 LOADN                            R10 1
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K4 ["Size"]
       56 GETUPVAL                         R8 2
       57 GETTABLEKS                       R8 R8 K40 ["FONT_SIZE_MEDIUM"]
       59 SETTABLEKS                       R8 R7 K30 ["TextSize"]
       61 GETIMPORT                        R8 K42 [Enum.TextXAlignment.Center]
       63 SETTABLEKS                       R8 R7 K31 ["TextXAlignment"]
       65 GETIMPORT                        R8 K43 [Enum.TextYAlignment.Center]
       67 SETTABLEKS                       R8 R7 K32 ["TextYAlignment"]
       69 GETUPVAL                         R8 1
       70 GETTABLEKS                       R8 R8 K10 ["Theme"]
       72 GETIMPORT                        R10 K45 [Enum.StudioStyleGuideColor.MainText]
       74 GETIMPORT                        R11 K17 [Enum.StudioStyleGuideModifier.Default]
       76 NAMECALL                         R8 R8 K18 ["GetColor"]
       78 CALL                             R8 3 1
       79 SETTABLEKS                       R8 R7 K33 ["TextColor3"]
       81 CALL                             R5 2 1
       82 SETTABLEKS                       R5 R4 K19 ["description"]
       84 CALL                             R1 3 -1
       85 RETURN                           R1 -1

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
       16 GETIMPORT                        R2 K8 [settings]
       18 CALL                             R2 0 1
       19 GETTABLEKS                       R2 R2 K9 ["Studio"]
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K10 ["src"]
       25 GETTABLEKS                       R4 R4 K11 ["Constants"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K12 ["Component"]
       30 LOADK                            R6 K13 ["LoadingPrompt"]
       31 NAMECALL                         R4 R4 K14 ["extend"]
       33 CALL                             R4 2 1
       34 DUPCLOSURE                       R5 K15 [PROTO_0]
       35 CAPTURE                          VAL R1
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R3
       38 SETTABLEKS                       R5 R4 K16 ["render"]
       40 RETURN                           R4 1
