PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToolChanged"]
        3 LOADK                            R1 K1 ["comment"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["onToolChanged"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 GETUPVAL                         R3 2
       14 DUPTABLE                         R4 K10 [{["title"] = "Comment", ["icon"], ["isActive"], ["onActivated"], ["layoutOrder"], ["testId"] = "AnnotationsCommentTool"}]
       15 GETUPVAL                         R5 3
       16 GETTABLEKS                       R5 R5 K11 ["Enums"]
       18 GETTABLEKS                       R5 R5 K12 ["IconName"]
       20 GETTABLEKS                       R5 R5 K13 ["SpeechBubbleAlignCenter"]
       22 SETTABLEKS                       R5 R4 K4 ["icon"]
       24 GETTABLEKS                       R6 R0 K14 ["activeTool"]
       26 JUMPIFEQKS                       R6 K15 ["comment"] ; [+2]
       28 LOADB                            R5 0 +1
       29 LOADB                            R5 1
       30 SETTABLEKS                       R5 R4 K5 ["isActive"]
       32 SETTABLEKS                       R1 R4 K6 ["onActivated"]
       34 GETTABLEKS                       R5 R0 K7 ["layoutOrder"]
       36 SETTABLEKS                       R5 R4 K7 ["layoutOrder"]
       38 CALL                             R2 2 -1
       39 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Tools"]
       25 GETTABLEKS                       R4 R4 K10 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["ToolButton"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Tools"]
       34 GETTABLEKS                       R5 R5 K12 ["Types"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R2 K13 ["createElement"]
       39 DUPCLOSURE                       R6 K14 [PROTO_1]
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R5
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R1
       44 RETURN                           R6 1
