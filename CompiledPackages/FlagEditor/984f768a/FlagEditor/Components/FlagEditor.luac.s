PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["reloadToken"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["createElement"]
        7 GETUPVAL                         R3 2
        8 DUPTABLE                         R4 K9 [{"flags", "overrides", "saveOverrides", "onApply", "onSaved", "onCancel", "Size"}]
        9 GETTABLEKS                       R5 R1 K2 ["flags"]
       11 SETTABLEKS                       R5 R4 K2 ["flags"]
       13 GETTABLEKS                       R5 R1 K3 ["overrides"]
       15 SETTABLEKS                       R5 R4 K3 ["overrides"]
       17 GETTABLEKS                       R5 R1 K4 ["saveOverrides"]
       19 SETTABLEKS                       R5 R4 K4 ["saveOverrides"]
       21 GETTABLEKS                       R5 R0 K5 ["onApply"]
       23 SETTABLEKS                       R5 R4 K5 ["onApply"]
       25 GETTABLEKS                       R5 R0 K6 ["onSaved"]
       27 SETTABLEKS                       R5 R4 K6 ["onSaved"]
       29 GETTABLEKS                       R5 R0 K7 ["onCancel"]
       31 SETTABLEKS                       R5 R4 K7 ["onCancel"]
       33 GETTABLEKS                       R5 R0 K8 ["Size"]
       35 SETTABLEKS                       R5 R4 K8 ["Size"]
       37 CALL                             R2 2 -1
       38 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETIMPORT                        R4 K1 [script]
       18 GETTABLEKS                       R4 R4 K4 ["Parent"]
       20 GETTABLEKS                       R4 R4 K8 ["FlagEditorView"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K6 [require]
       25 GETTABLEKS                       R5 R0 K9 ["Hooks"]
       27 GETTABLEKS                       R5 R5 K10 ["useFlags"]
       29 CALL                             R4 1 1
       30 DUPCLOSURE                       R5 K11 [PROTO_0]
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R2
       33 CAPTURE                          VAL R3
       34 RETURN                           R5 1
