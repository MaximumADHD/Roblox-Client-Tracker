PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["Hooks"]
        7 GETTABLEKS                       R2 R2 K2 ["useTokens"]
        9 CALL                             R2 0 1
       10 GETUPVAL                         R3 2
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K3 ["View"]
       14 DUPTABLE                         R5 K12 [{["Position"], ["ref"], ["ZIndex"] = 4, ["testId"] = "AnnotationsToolbar", ["tag"] = "row align-y-center gap-xsmall anchor-bottom-center auto-xy padding-x-small padding-y-xsmall radius-large bg-surface-100"}]
       15 GETIMPORT                        R6 K15 [UDim2.new]
       17 LOADK                            R7 K16 [0.5]
       18 LOADN                            R8 0
       19 LOADN                            R9 1
       20 GETTABLEKS                       R11 R2 K17 ["Gap"]
       22 GETTABLEKS                       R11 R11 K18 ["Medium"]
       24 MINUS                            R10 R11
       25 CALL                             R6 4 1
       26 SETTABLEKS                       R6 R5 K4 ["Position"]
       28 GETTABLEKS                       R6 R0 K19 ["toolbarRef"]
       30 SETTABLEKS                       R6 R5 K5 ["ref"]
       32 DUPTABLE                         R6 K22 [{"Select", "Comment"}]
       33 GETUPVAL                         R7 2
       34 GETUPVAL                         R8 3
       35 DUPTABLE                         R9 K26 [{"activeTool", "onToolChanged", "layoutOrder"}]
       36 GETTABLEKS                       R10 R0 K23 ["activeTool"]
       38 SETTABLEKS                       R10 R9 K23 ["activeTool"]
       40 GETTABLEKS                       R10 R0 K24 ["onToolChanged"]
       42 SETTABLEKS                       R10 R9 K24 ["onToolChanged"]
       44 MOVE                             R10 R1
       45 CALL                             R10 0 1
       46 SETTABLEKS                       R10 R9 K25 ["layoutOrder"]
       48 CALL                             R7 2 1
       49 SETTABLEKS                       R7 R6 K20 ["Select"]
       51 GETUPVAL                         R7 2
       52 GETUPVAL                         R8 4
       53 DUPTABLE                         R9 K26 [{"activeTool", "onToolChanged", "layoutOrder"}]
       54 GETTABLEKS                       R10 R0 K23 ["activeTool"]
       56 SETTABLEKS                       R10 R9 K23 ["activeTool"]
       58 GETTABLEKS                       R10 R0 K24 ["onToolChanged"]
       60 SETTABLEKS                       R10 R9 K24 ["onToolChanged"]
       62 MOVE                             R10 R1
       63 CALL                             R10 0 1
       64 SETTABLEKS                       R10 R9 K25 ["layoutOrder"]
       66 CALL                             R7 2 1
       67 SETTABLEKS                       R7 R6 K21 ["Comment"]
       69 CALL                             R3 3 -1
       70 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Foundation"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ReactUtils"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Tools"]
       28 GETTABLEKS                       R6 R6 K11 ["Comment"]
       30 GETTABLEKS                       R6 R6 K12 ["UI"]
       32 GETTABLEKS                       R6 R6 K13 ["CommentTool"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K10 ["Tools"]
       39 GETTABLEKS                       R7 R7 K14 ["Selection"]
       41 GETTABLEKS                       R7 R7 K12 ["UI"]
       43 GETTABLEKS                       R7 R7 K15 ["SelectTool"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K6 [require]
       48 GETTABLEKS                       R8 R0 K10 ["Tools"]
       50 GETTABLEKS                       R8 R8 K16 ["Types"]
       52 CALL                             R7 1 1
       53 GETTABLEKS                       R8 R3 K17 ["createElement"]
       55 DUPCLOSURE                       R9 K18 [PROTO_0]
       56 CAPTURE                          VAL R4
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R8
       59 CAPTURE                          VAL R6
       60 CAPTURE                          VAL R5
       61 RETURN                           R9 1
