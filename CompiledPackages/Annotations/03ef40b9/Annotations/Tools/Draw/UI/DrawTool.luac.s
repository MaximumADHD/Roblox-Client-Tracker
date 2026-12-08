PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToolChanged"]
        3 LOADK                            R1 K1 ["draw"]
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
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K2 ["createElement"]
       15 GETUPVAL                         R3 1
       16 DUPTABLE                         R4 K11 [{["title"] = "Draw", ["icon"], ["isActive"], ["onActivated"], ["layoutOrder"], ["testId"] = "AnnotationsDrawTool"}]
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R5 R5 K12 ["Enums"]
       20 GETTABLEKS                       R5 R5 K13 ["IconName"]
       22 GETTABLEKS                       R5 R5 K14 ["Pencil"]
       24 SETTABLEKS                       R5 R4 K5 ["icon"]
       26 GETTABLEKS                       R6 R0 K15 ["activeTool"]
       28 JUMPIFEQKS                       R6 K16 ["draw"] ; [+2]
       30 LOADB                            R5 0 +1
       31 LOADB                            R5 1
       32 SETTABLEKS                       R5 R4 K6 ["isActive"]
       34 SETTABLEKS                       R1 R4 K7 ["onActivated"]
       36 GETTABLEKS                       R5 R0 K8 ["layoutOrder"]
       38 SETTABLEKS                       R5 R4 K8 ["layoutOrder"]
       40 CALL                             R2 2 -1
       41 RETURN                           R2 -1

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
       37 DUPCLOSURE                       R5 K13 [PROTO_1]
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R1
       41 RETURN                           R5 1
