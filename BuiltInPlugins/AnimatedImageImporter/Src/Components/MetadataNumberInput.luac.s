PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K3 [{"text", "layoutOrder"}]
        5 GETTABLEKS                       R4 R0 K1 ["text"]
        7 SETTABLEKS                       R4 R3 K1 ["text"]
        9 GETTABLEKS                       R4 R0 K2 ["layoutOrder"]
       11 SETTABLEKS                       R4 R3 K2 ["layoutOrder"]
       13 DUPTABLE                         R4 K5 [{"Input"}]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K0 ["createElement"]
       17 GETUPVAL                         R6 2
       18 DUPTABLE                         R7 K12 [{"value", "historyState", "getNextState", "minimum", "maximum", "suffix"}]
       19 GETTABLEKS                       R8 R0 K6 ["value"]
       21 SETTABLEKS                       R8 R7 K6 ["value"]
       23 GETTABLEKS                       R8 R0 K7 ["historyState"]
       25 SETTABLEKS                       R8 R7 K7 ["historyState"]
       27 GETTABLEKS                       R8 R0 K8 ["getNextState"]
       29 SETTABLEKS                       R8 R7 K8 ["getNextState"]
       31 GETTABLEKS                       R8 R0 K9 ["minimum"]
       33 SETTABLEKS                       R8 R7 K9 ["minimum"]
       35 GETTABLEKS                       R8 R0 K10 ["maximum"]
       37 SETTABLEKS                       R8 R7 K10 ["maximum"]
       39 GETTABLEKS                       R8 R0 K11 ["suffix"]
       41 SETTABLEKS                       R8 R7 K11 ["suffix"]
       43 CALL                             R5 2 1
       44 SETTABLEKS                       R5 R4 K4 ["Input"]
       46 CALL                             R1 3 -1
       47 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["HistoryNumberInput"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Components"]
       29 GETTABLEKS                       R4 R4 K11 ["MetadataRow"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Packages"]
       36 GETTABLEKS                       R5 R5 K12 ["React"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Src"]
       43 GETTABLEKS                       R6 R6 K13 ["Libraries"]
       45 GETTABLEKS                       R6 R6 K14 ["useHistoryState"]
       47 CALL                             R5 1 1
       48 DUPCLOSURE                       R6 K15 [PROTO_0]
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R2
       52 RETURN                           R6 1
