PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R0 K0 ["props"]
        6 GETTABLEKS                       R2 R2 K2 ["DraftsServiceEnabled"]
        8 GETTABLEKS                       R3 R0 K0 ["props"]
       10 GETTABLEKS                       R3 R3 K3 ["DraftsServiceError"]
       12 JUMPIFEQKNIL                     R2 ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 LOADNIL                          R5
       17 JUMPIFNOT                        R4 ; [+25]
       18 DUPTABLE                         R6 K5 [{"LoadingIndicator"}]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K6 ["createElement"]
       22 GETUPVAL                         R8 1
       23 DUPTABLE                         R9 K9 [{"Position", "AnchorPoint"}]
       24 GETIMPORT                        R10 K12 [UDim2.fromScale]
       26 LOADK                            R11 K13 [0.5]
       27 LOADK                            R12 K13 [0.5]
       28 CALL                             R10 2 1
       29 SETTABLEKS                       R10 R9 K7 ["Position"]
       31 GETIMPORT                        R10 K16 [Vector2.new]
       33 LOADK                            R11 K13 [0.5]
       34 LOADK                            R12 K13 [0.5]
       35 CALL                             R10 2 1
       36 SETTABLEKS                       R10 R9 K8 ["AnchorPoint"]
       38 CALL                             R7 2 1
       39 SETTABLEKS                       R7 R6 K4 ["LoadingIndicator"]
       41 MOVE                             R5 R6
       42 JUMP                             ; [+23]
       43 JUMPIF                           R2 ; [+13]
       44 DUPTABLE                         R6 K18 [{"FeatureDisabledPage"}]
       45 GETUPVAL                         R7 0
       46 GETTABLEKS                       R7 R7 K6 ["createElement"]
       48 GETUPVAL                         R8 2
       49 DUPTABLE                         R9 K20 [{"Text"}]
       50 SETTABLEKS                       R3 R9 K19 ["Text"]
       52 CALL                             R7 2 1
       53 SETTABLEKS                       R7 R6 K17 ["FeatureDisabledPage"]
       55 MOVE                             R5 R6
       56 JUMP                             ; [+9]
       57 DUPTABLE                         R6 K22 [{"ScriptList"}]
       58 GETUPVAL                         R7 0
       59 GETTABLEKS                       R7 R7 K6 ["createElement"]
       61 GETUPVAL                         R8 3
       62 CALL                             R7 1 1
       63 SETTABLEKS                       R7 R6 K21 ["ScriptList"]
       65 MOVE                             R5 R6
       66 GETUPVAL                         R6 0
       67 GETTABLEKS                       R6 R6 K6 ["createElement"]
       69 LOADK                            R7 K23 ["Frame"]
       70 DUPTABLE                         R8 K26 [{"BackgroundColor3", "Size"}]
       71 GETTABLEKS                       R9 R1 K27 ["backgroundColor"]
       73 SETTABLEKS                       R9 R8 K24 ["BackgroundColor3"]
       75 GETIMPORT                        R9 K12 [UDim2.fromScale]
       77 LOADN                            R10 1
       78 LOADN                            R11 1
       79 CALL                             R9 2 1
       80 SETTABLEKS                       R9 R8 K25 ["Size"]
       82 MOVE                             R9 R5
       83 CALL                             R6 3 -1
       84 RETURN                           R6 -1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["DraftsServiceStatus"]
        2 DUPTABLE                         R3 K3 [{"DraftsServiceEnabled", "DraftsServiceError"}]
        3 GETTABLEKS                       R4 R2 K4 ["Enabled"]
        5 SETTABLEKS                       R4 R3 K1 ["DraftsServiceEnabled"]
        7 GETTABLEKS                       R4 R2 K5 ["Error"]
        9 SETTABLEKS                       R4 R3 K2 ["DraftsServiceError"]
       11 RETURN                           R3 1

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
       20 GETTABLEKS                       R3 R3 K7 ["RoactRodux"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["Framework"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K9 ["ContextServices"]
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETIMPORT                        R6 K4 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K12 ["Components"]
       40 GETTABLEKS                       R7 R7 K13 ["DraftListView"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K4 [require]
       45 GETTABLEKS                       R8 R0 K11 ["Src"]
       47 GETTABLEKS                       R8 R8 K12 ["Components"]
       49 GETTABLEKS                       R8 R8 K14 ["FeatureDisabledPage"]
       51 CALL                             R7 1 1
       52 GETTABLEKS                       R8 R3 K15 ["UI"]
       54 GETTABLEKS                       R9 R8 K16 ["LoadingIndicator"]
       56 GETTABLEKS                       R10 R1 K17 ["Component"]
       58 LOADK                            R12 K18 ["MainView"]
       59 NAMECALL                         R10 R10 K19 ["extend"]
       61 CALL                             R10 2 1
       62 DUPCLOSURE                       R11 K20 [PROTO_0]
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R9
       65 CAPTURE                          VAL R7
       66 CAPTURE                          VAL R6
       67 SETTABLEKS                       R11 R10 K21 ["render"]
       69 MOVE                             R11 R5
       70 DUPTABLE                         R12 K23 [{"Stylizer"}]
       71 GETTABLEKS                       R13 R4 K22 ["Stylizer"]
       73 SETTABLEKS                       R13 R12 K22 ["Stylizer"]
       75 CALL                             R11 1 1
       76 MOVE                             R12 R10
       77 CALL                             R11 1 1
       78 MOVE                             R10 R11
       79 DUPCLOSURE                       R11 K24 [PROTO_1]
       80 GETTABLEKS                       R12 R2 K25 ["connect"]
       82 MOVE                             R13 R11
       83 CALL                             R12 1 1
       84 MOVE                             R13 R10
       85 CALL                             R12 1 -1
       86 RETURN                           R12 -1
