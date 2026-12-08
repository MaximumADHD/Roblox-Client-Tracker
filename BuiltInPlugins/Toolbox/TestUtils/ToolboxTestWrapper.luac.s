PROTO_0:
        0 DUPTABLE                         R1 K1 [{"theme"}]
        1 GETUPVAL                         R2 0
        2 CALL                             R2 0 1
        3 SETTABLEKS                       R2 R1 K0 ["theme"]
        5 SETTABLEKS                       R1 R0 K2 ["state"]
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["state"]
        2 GETTABLEKS                       R1 R1 K1 ["theme"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K2 ["createElement"]
        7 GETUPVAL                         R3 1
        8 DUPTABLE                         R4 K7 [{"backgrounds", "suggestions", "Size", "plugin"}]
        9 GETUPVAL                         R5 2
       10 GETTABLEKS                       R5 R5 K8 ["BACKGROUNDS"]
       12 SETTABLEKS                       R5 R4 K3 ["backgrounds"]
       14 GETUPVAL                         R5 3
       15 GETTABLEKS                       R5 R5 K9 ["SUGGESTIONS"]
       17 SETTABLEKS                       R5 R4 K4 ["suggestions"]
       19 GETIMPORT                        R5 K12 [UDim2.new]
       21 LOADN                            R6 0
       22 LOADN                            R7 400
       23 LOADN                            R8 0
       24 LOADN                            R9 400
       25 CALL                             R5 4 1
       26 SETTABLEKS                       R5 R4 K5 ["Size"]
       28 GETTABLEKS                       R5 R0 K13 ["props"]
       30 GETTABLEKS                       R5 R5 K6 ["plugin"]
       32 SETTABLEKS                       R5 R4 K6 ["plugin"]
       34 CALL                             R2 2 -1
       35 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Roact"]
       13 CALL                             R2 1 1
       14 GETTABLEKS                       R3 R0 K8 ["Src"]
       16 GETTABLEKS                       R3 R3 K9 ["Util"]
       18 GETIMPORT                        R4 K6 [require]
       20 GETTABLEKS                       R5 R3 K10 ["makeTheme"]
       22 CALL                             R4 1 1
       23 GETIMPORT                        R5 K6 [require]
       25 GETTABLEKS                       R6 R0 K8 ["Src"]
       27 GETTABLEKS                       R6 R6 K11 ["Components"]
       29 GETTABLEKS                       R6 R6 K2 ["Toolbox"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K6 [require]
       34 GETTABLEKS                       R7 R0 K8 ["Src"]
       36 GETTABLEKS                       R7 R7 K12 ["Types"]
       38 GETTABLEKS                       R7 R7 K13 ["Suggestion"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K6 [require]
       43 GETTABLEKS                       R8 R0 K8 ["Src"]
       45 GETTABLEKS                       R8 R8 K12 ["Types"]
       47 GETTABLEKS                       R8 R8 K14 ["Background"]
       49 CALL                             R7 1 1
       50 GETTABLEKS                       R8 R2 K15 ["PureComponent"]
       52 LOADK                            R10 K16 ["ToolboxTestWrapper"]
       53 NAMECALL                         R8 R8 K17 ["extend"]
       55 CALL                             R8 2 1
       56 DUPCLOSURE                       R9 K18 [PROTO_0]
       57 CAPTURE                          VAL R4
       58 SETTABLEKS                       R9 R8 K19 ["init"]
       60 DUPCLOSURE                       R9 K20 [PROTO_1]
       61 CAPTURE                          VAL R2
       62 CAPTURE                          VAL R5
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R6
       65 SETTABLEKS                       R9 R8 K21 ["render"]
       67 RETURN                           R8 1
