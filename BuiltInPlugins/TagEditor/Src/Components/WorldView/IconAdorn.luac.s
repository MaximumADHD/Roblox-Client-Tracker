PROTO_0:
        0 NEWTABLE                         R1 1 0
        2 GETTABLEKS                       R3 R0 K0 ["Icon"]
        4 LENGTH                           R2 R3
        5 LOADN                            R3 1
        6 JUMPIFNOTLT                      R3 R2 ; [+20]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K1 ["createElement"]
       11 LOADK                            R3 K2 ["UIListLayout"]
       12 DUPTABLE                         R4 K5 [{"FillDirection", "Padding"}]
       13 GETIMPORT                        R5 K8 [Enum.FillDirection.Horizontal]
       15 SETTABLEKS                       R5 R4 K3 ["FillDirection"]
       17 GETIMPORT                        R5 K11 [UDim.new]
       19 LOADK                            R6 K12 [0.125]
       20 LOADN                            R7 0
       21 CALL                             R5 2 1
       22 SETTABLEKS                       R5 R4 K4 ["Padding"]
       24 CALL                             R2 2 1
       25 SETTABLEKS                       R2 R1 K2 ["UIListLayout"]
       27 LOADN                            R4 1
       28 GETTABLEKS                       R5 R0 K0 ["Icon"]
       30 LENGTH                           R2 R5
       31 LOADN                            R3 1
       32 FORNPREP                         R2
       33 GETTABLEKS                       R6 R0 K0 ["Icon"]
       35 GETTABLE                         R5 R6 R4
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K1 ["createElement"]
       39 GETUPVAL                         R7 1
       40 DUPTABLE                         R8 K19 [{["Name"], ["Size"], ["Style"] = "WorldView", ["TextScaled"] = True}]
       41 SETTABLEKS                       R5 R8 K13 ["Name"]
       43 GETIMPORT                        R9 K22 [UDim2.fromScale]
       45 GETTABLEKS                       R12 R0 K0 ["Icon"]
       47 LENGTH                           R11 R12
       48 DIVRK                            R10 K23 [1] R11
       49 LOADN                            R11 1
       50 CALL                             R9 2 1
       51 SETTABLEKS                       R9 R8 K14 ["Size"]
       53 CALL                             R6 2 1
       54 SETTABLE                         R6 R1 R4
       55 FORNLOOP                         R2
       56 GETUPVAL                         R2 0
       57 GETTABLEKS                       R2 R2 K1 ["createElement"]
       59 LOADK                            R3 K24 ["BillboardGui"]
       60 DUPTABLE                         R4 K30 [{["Adornee"], ["Size"], ["SizeOffset"], ["ExtentsOffsetWorldSpace"] = {1, 1, 1}, ["AlwaysOnTop"]}]
       61 GETTABLEKS                       R5 R0 K25 ["Adornee"]
       63 SETTABLEKS                       R5 R4 K25 ["Adornee"]
       65 GETIMPORT                        R5 K22 [UDim2.fromScale]
       67 GETTABLEKS                       R7 R0 K0 ["Icon"]
       69 LENGTH                           R6 R7
       70 LOADN                            R7 1
       71 CALL                             R5 2 1
       72 SETTABLEKS                       R5 R4 K14 ["Size"]
       74 GETIMPORT                        R5 K32 [Vector2.new]
       76 LOADK                            R6 K33 [0.5]
       77 LOADK                            R7 K33 [0.5]
       78 CALL                             R5 2 1
       79 SETTABLEKS                       R5 R4 K26 ["SizeOffset"]
       81 GETTABLEKS                       R5 R0 K29 ["AlwaysOnTop"]
       83 SETTABLEKS                       R5 R4 K29 ["AlwaysOnTop"]
       85 MOVE                             R5 R1
       86 CALL                             R2 3 -1
       87 RETURN                           R2 -1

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
       22 GETTABLEKS                       R3 R3 K8 ["Components"]
       24 GETTABLEKS                       R3 R3 K9 ["Icon"]
       26 CALL                             R2 1 1
       27 DUPCLOSURE                       R3 K10 [PROTO_0]
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 RETURN                           R3 1
