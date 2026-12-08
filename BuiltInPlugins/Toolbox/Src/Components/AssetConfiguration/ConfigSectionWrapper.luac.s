PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 CALL                             R2 0 1
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["createElement"]
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K3 ["View"]
       12 DUPTABLE                         R5 K9 [{["tag"] = "row align-x-left align-y-top auto-y", ["LayoutOrder"], ["Size"], ["ref"]}]
       13 GETTABLEKS                       R6 R1 K6 ["LayoutOrder"]
       15 SETTABLEKS                       R6 R5 K6 ["LayoutOrder"]
       17 GETTABLEKS                       R6 R1 K7 ["Size"]
       19 SETTABLEKS                       R6 R5 K7 ["Size"]
       21 GETTABLEKS                       R6 R1 K10 ["ForwardRef"]
       23 SETTABLEKS                       R6 R5 K8 ["ref"]
       25 DUPTABLE                         R6 K13 [{"Title", "Contents"}]
       26 GETUPVAL                         R7 1
       27 GETTABLEKS                       R7 R7 K2 ["createElement"]
       29 GETUPVAL                         R8 2
       30 GETTABLEKS                       R8 R8 K14 ["Text"]
       32 DUPTABLE                         R9 K18 [{["tag"] = "auto-y text-title-small text-align-x-left text-align-y-top content-emphasis", ["Text"], ["TextWrapped"] = True, ["LayoutOrder"], ["Size"]}]
       33 GETTABLEKS                       R10 R1 K11 ["Title"]
       35 SETTABLEKS                       R10 R9 K14 ["Text"]
       37 NAMECALL                         R10 R2 K19 ["getNextOrder"]
       39 CALL                             R10 1 1
       40 SETTABLEKS                       R10 R9 K6 ["LayoutOrder"]
       42 GETIMPORT                        R10 K22 [UDim2.fromOffset]
       44 GETUPVAL                         R11 3
       45 GETTABLEKS                       R11 R11 K23 ["TITLE_GUTTER_WIDTH"]
       47 LOADN                            R12 0
       48 CALL                             R10 2 1
       49 SETTABLEKS                       R10 R9 K7 ["Size"]
       51 CALL                             R7 2 1
       52 SETTABLEKS                       R7 R6 K11 ["Title"]
       54 GETUPVAL                         R7 1
       55 GETTABLEKS                       R7 R7 K2 ["createElement"]
       57 GETUPVAL                         R8 2
       58 GETTABLEKS                       R8 R8 K3 ["View"]
       60 DUPTABLE                         R9 K25 [{["tag"] = "auto-y", ["LayoutOrder"], ["Size"]}]
       61 NAMECALL                         R10 R2 K19 ["getNextOrder"]
       63 CALL                             R10 1 1
       64 SETTABLEKS                       R10 R9 K6 ["LayoutOrder"]
       66 GETIMPORT                        R10 K26 [UDim2.new]
       68 LOADN                            R11 1
       69 GETUPVAL                         R13 3
       70 GETTABLEKS                       R13 R13 K23 ["TITLE_GUTTER_WIDTH"]
       72 MINUS                            R12 R13
       73 LOADN                            R13 0
       74 LOADN                            R14 0
       75 CALL                             R10 4 1
       76 SETTABLEKS                       R10 R9 K7 ["Size"]
       78 GETUPVAL                         R11 4
       79 GETTABLEKS                       R11 R11 K27 ["Children"]
       81 GETTABLE                         R10 R1 R11
       82 CALL                             R7 3 1
       83 SETTABLEKS                       R7 R6 K12 ["Contents"]
       85 CALL                             R3 3 -1
       86 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["React"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Roact"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["Framework"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R1 K9 ["Foundation"]
       32 CALL                             R5 1 1
       33 GETTABLEKS                       R6 R0 K10 ["Src"]
       35 GETTABLEKS                       R6 R6 K11 ["Util"]
       37 GETIMPORT                        R7 K5 [require]
       39 GETTABLEKS                       R8 R6 K12 ["AssetConfigConstants"]
       41 CALL                             R7 1 1
       42 GETTABLEKS                       R8 R4 K11 ["Util"]
       44 GETTABLEKS                       R8 R8 K13 ["LayoutOrderIterator"]
       46 GETTABLEKS                       R9 R4 K14 ["ContextServices"]
       48 GETTABLEKS                       R10 R9 K15 ["withContext"]
       50 GETTABLEKS                       R11 R4 K16 ["Wrappers"]
       52 GETTABLEKS                       R11 R11 K17 ["withForwardRef"]
       54 GETTABLEKS                       R12 R3 K18 ["PureComponent"]
       56 LOADK                            R14 K19 ["ConfigureSectionWrapper"]
       57 NAMECALL                         R12 R12 K20 ["extend"]
       59 CALL                             R12 2 1
       60 DUPTABLE                         R13 K22 [{"Size"}]
       61 GETIMPORT                        R14 K25 [UDim2.fromScale]
       63 LOADN                            R15 1
       64 LOADN                            R16 0
       65 CALL                             R14 2 1
       66 SETTABLEKS                       R14 R13 K21 ["Size"]
       68 SETTABLEKS                       R13 R12 K26 ["defaultProps"]
       70 DUPCLOSURE                       R13 K27 [PROTO_0]
       71 CAPTURE                          VAL R8
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R3
       76 SETTABLEKS                       R13 R12 K28 ["render"]
       78 MOVE                             R13 R10
       79 DUPTABLE                         R14 K30 [{"Stylizer"}]
       80 GETTABLEKS                       R15 R9 K29 ["Stylizer"]
       82 SETTABLEKS                       R15 R14 K29 ["Stylizer"]
       84 CALL                             R13 1 1
       85 MOVE                             R14 R12
       86 CALL                             R13 1 1
       87 MOVE                             R12 R13
       88 MOVE                             R13 R11
       89 MOVE                             R14 R12
       90 CALL                             R13 1 1
       91 MOVE                             R12 R13
       92 RETURN                           R12 1
