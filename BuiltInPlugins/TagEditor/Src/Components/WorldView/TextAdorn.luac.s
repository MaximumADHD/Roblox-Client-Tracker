PROTO_0:
        0 NEWTABLE                         R1 1 0
        2 GETTABLEKS                       R3 R0 K0 ["TagName"]
        4 LENGTH                           R2 R3
        5 LOADN                            R3 1
        6 JUMPIFNOTLT                      R3 R2 ; [+13]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["createElement"]
       11 LOADK                            R3 K2 ["UIListLayout"]
       12 DUPTABLE                         R4 K4 [{"SortOrder"}]
       13 GETIMPORT                        R5 K7 [Enum.SortOrder.LayoutOrder]
       15 SETTABLEKS                       R5 R4 K3 ["SortOrder"]
       17 CALL                             R2 2 1
       18 SETTABLEKS                       R2 R1 K2 ["UIListLayout"]
       20 LOADN                            R4 1
       21 GETTABLEKS                       R5 R0 K0 ["TagName"]
       23 LENGTH                           R2 R5
       24 LOADN                            R3 1
       25 FORNPREP                         R2
       26 GETTABLEKS                       R6 R0 K0 ["TagName"]
       28 GETTABLE                         R5 R6 R4
       29 GETUPVAL                         R6 0
       30 GETTABLEKS                       R6 R6 K1 ["createElement"]
       32 LOADK                            R7 K8 ["TextLabel"]
       33 DUPTABLE                         R8 K23 [{["LayoutOrder"], ["Size"], ["Text"], ["TextScaled"] = True, ["TextSize"] = 20, ["Font"], ["TextColor3"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["TextStrokeTransparency"] = 0}]
       34 SETTABLEKS                       R4 R8 K6 ["LayoutOrder"]
       36 GETIMPORT                        R9 K26 [UDim2.fromScale]
       38 LOADN                            R10 1
       39 GETTABLEKS                       R13 R0 K0 ["TagName"]
       41 LENGTH                           R12 R13
       42 DIVRK                            R11 K18 [1] R12
       43 CALL                             R9 2 1
       44 SETTABLEKS                       R9 R8 K9 ["Size"]
       46 SETTABLEKS                       R5 R8 K10 ["Text"]
       48 GETIMPORT                        R9 K28 [Enum.Font.SourceSansBold]
       50 SETTABLEKS                       R9 R8 K15 ["Font"]
       52 GETUPVAL                         R9 1
       53 GETTABLEKS                       R9 R9 K29 ["White"]
       55 SETTABLEKS                       R9 R8 K16 ["TextColor3"]
       57 GETIMPORT                        R9 K31 [Enum.TextXAlignment.Left]
       59 SETTABLEKS                       R9 R8 K19 ["TextXAlignment"]
       61 GETIMPORT                        R9 K33 [Enum.TextYAlignment.Bottom]
       63 SETTABLEKS                       R9 R8 K20 ["TextYAlignment"]
       65 CALL                             R6 2 1
       66 SETTABLE                         R6 R1 R5
       67 FORNLOOP                         R2
       68 GETUPVAL                         R2 0
       69 GETTABLEKS                       R2 R2 K1 ["createElement"]
       71 LOADK                            R3 K34 ["BillboardGui"]
       72 DUPTABLE                         R4 K40 [{["Adornee"], ["Size"], ["SizeOffset"], ["ExtentsOffsetWorldSpace"] = {1, 1, 1}, ["AlwaysOnTop"]}]
       73 GETTABLEKS                       R5 R0 K35 ["Adornee"]
       75 SETTABLEKS                       R5 R4 K35 ["Adornee"]
       77 GETIMPORT                        R5 K26 [UDim2.fromScale]
       79 LOADN                            R6 10
       80 GETTABLEKS                       R8 R0 K0 ["TagName"]
       82 LENGTH                           R7 R8
       83 CALL                             R5 2 1
       84 SETTABLEKS                       R5 R4 K9 ["Size"]
       86 GETIMPORT                        R5 K43 [Vector2.new]
       88 LOADK                            R6 K44 [0.5]
       89 LOADK                            R7 K44 [0.5]
       90 CALL                             R5 2 1
       91 SETTABLEKS                       R5 R4 K36 ["SizeOffset"]
       93 GETTABLEKS                       R5 R0 K39 ["AlwaysOnTop"]
       95 SETTABLEKS                       R5 R4 K39 ["AlwaysOnTop"]
       97 MOVE                             R5 R1
       98 CALL                             R2 3 -1
       99 RETURN                           R2 -1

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
       20 GETTABLEKS                       R3 R0 K7 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Constants"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K9 [PROTO_0]
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R2
       28 RETURN                           R3 1
