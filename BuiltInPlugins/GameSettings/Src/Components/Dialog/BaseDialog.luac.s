PROTO_0:
        0 GETTABLEN                        R1 R0 2
        1 JUMPIFNOT                        R1 ; [+13]
        2 NEWTABLE                         R1 0 2
        4 DUPTABLE                         R2 K5 [{[1], ["Active"] = True, ["Value"] = False}]
        5 GETTABLEN                        R3 R0 1
        6 SETTABLEKS                       R3 R2 K0 ["Name"]
        8 DUPTABLE                         R3 K7 [{[1], ["Default"] = True, ["Active"] = True, ["Value"] = True}]
        9 GETTABLEN                        R4 R0 2
       10 SETTABLEKS                       R4 R3 K0 ["Name"]
       12 SETLIST                          R1 R2 2 [1]
       14 RETURN                           R1 1
       15 NEWTABLE                         R1 0 1
       17 DUPTABLE                         R2 K7 [{[1], ["Default"] = True, ["Active"] = True, ["Value"] = True}]
       18 GETTABLEN                        R3 R0 1
       19 SETTABLEKS                       R3 R2 K0 ["Name"]
       21 SETLIST                          R1 R2 1 [1]
       23 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Buttons"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["createElement"]
        9 GETUPVAL                         R5 1
       10 DUPTABLE                         R6 K9 [{"Size", "Layout", "AutomaticSize", "BackgroundColor3", "Spacing"}]
       11 GETIMPORT                        R7 K12 [UDim2.fromScale]
       13 LOADN                            R8 1
       14 LOADN                            R9 1
       15 CALL                             R7 2 1
       16 SETTABLEKS                       R7 R6 K4 ["Size"]
       18 GETIMPORT                        R7 K16 [Enum.FillDirection.Vertical]
       20 SETTABLEKS                       R7 R6 K5 ["Layout"]
       22 GETIMPORT                        R7 K18 [Enum.AutomaticSize.Y]
       24 SETTABLEKS                       R7 R6 K6 ["AutomaticSize"]
       26 GETTABLEKS                       R7 R2 K19 ["dialog"]
       28 GETTABLEKS                       R7 R7 K20 ["background"]
       30 SETTABLEKS                       R7 R6 K7 ["BackgroundColor3"]
       32 GETTABLEKS                       R7 R2 K19 ["dialog"]
       34 GETTABLEKS                       R7 R7 K21 ["spacing"]
       36 SETTABLEKS                       R7 R6 K8 ["Spacing"]
       38 GETUPVAL                         R7 2
       39 GETTABLEKS                       R7 R7 K22 ["Dictionary"]
       41 GETTABLEKS                       R7 R7 K23 ["join"]
       43 GETUPVAL                         R9 0
       44 GETTABLEKS                       R9 R9 K24 ["Children"]
       46 GETTABLE                         R8 R1 R9
       47 DUPTABLE                         R9 K25 [{"Buttons"}]
       48 GETUPVAL                         R10 0
       49 GETTABLEKS                       R10 R10 K3 ["createElement"]
       51 GETUPVAL                         R11 3
       52 DUPTABLE                         R12 K32 [{["Position"], ["AnchorPoint"], ["Buttons"], ["LayoutOrder"] = 100, ["HorizontalAlignment"], ["ButtonClicked"]}]
       53 GETIMPORT                        R13 K34 [UDim2.new]
       55 LOADN                            R14 0
       56 LOADN                            R15 0
       57 LOADN                            R16 1
       58 GETTABLEKS                       R17 R2 K35 ["buttonBar"]
       60 GETTABLEKS                       R17 R17 K36 ["offset"]
       62 CALL                             R13 4 1
       63 SETTABLEKS                       R13 R12 K26 ["Position"]
       65 GETIMPORT                        R13 K38 [Vector2.new]
       67 LOADN                            R14 0
       68 LOADN                            R15 1
       69 CALL                             R13 2 1
       70 SETTABLEKS                       R13 R12 K27 ["AnchorPoint"]
       72 GETUPVAL                         R13 4
       73 MOVE                             R14 R3
       74 CALL                             R13 1 1
       75 SETTABLEKS                       R13 R12 K2 ["Buttons"]
       77 GETIMPORT                        R13 K40 [Enum.HorizontalAlignment.Center]
       79 SETTABLEKS                       R13 R12 K30 ["HorizontalAlignment"]
       81 GETTABLEKS                       R13 R1 K41 ["OnResult"]
       83 SETTABLEKS                       R13 R12 K31 ["ButtonClicked"]
       85 CALL                             R10 2 1
       86 SETTABLEKS                       R10 R9 K2 ["Buttons"]
       88 CALL                             R7 2 -1
       89 CALL                             R4 -1 -1
       90 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Roact"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Packages"]
       22 GETTABLEKS                       R3 R3 K7 ["Framework"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Packages"]
       29 GETTABLEKS                       R4 R4 K8 ["Cryo"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R2 K9 ["UI"]
       34 GETTABLEKS                       R4 R4 K10 ["Pane"]
       36 GETTABLEKS                       R5 R2 K11 ["ContextServices"]
       38 GETTABLEKS                       R6 R5 K12 ["withContext"]
       40 GETIMPORT                        R7 K4 [require]
       42 GETTABLEKS                       R8 R0 K13 ["Src"]
       44 GETTABLEKS                       R8 R8 K14 ["Components"]
       46 GETTABLEKS                       R8 R8 K15 ["ButtonBar"]
       48 CALL                             R7 1 1
       49 GETTABLEKS                       R8 R1 K16 ["PureComponent"]
       51 LOADK                            R10 K17 ["BaseDialog"]
       52 NAMECALL                         R8 R8 K18 ["extend"]
       54 CALL                             R8 2 1
       55 DUPCLOSURE                       R9 K19 [PROTO_0]
       56 DUPCLOSURE                       R10 K20 [PROTO_1]
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R4
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R9
       62 SETTABLEKS                       R10 R8 K21 ["render"]
       64 MOVE                             R10 R6
       65 DUPTABLE                         R11 K23 [{"Stylizer"}]
       66 GETTABLEKS                       R12 R5 K22 ["Stylizer"]
       68 SETTABLEKS                       R12 R11 K22 ["Stylizer"]
       70 CALL                             R10 1 1
       71 MOVE                             R11 R8
       72 CALL                             R10 1 1
       73 MOVE                             R8 R10
       74 RETURN                           R8 1
