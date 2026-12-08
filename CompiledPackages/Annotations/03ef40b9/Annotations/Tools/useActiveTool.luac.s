PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKS                    R1 K0 ["select"] ; [+5]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["clear"]
        6 CALL                             R1 0 0
        7 GETUPVAL                         R1 0
        8 JUMPIFNOTEQ                      R0 R1 ; [+5]
       10 GETUPVAL                         R1 2
       11 LOADK                            R2 K2 ["none"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 2
       15 MOVE                             R2 R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 LOADK                            R1 K1 ["none"]
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K2 ["useCallback"]
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R1
       12 NEWTABLE                         R4 0 1
       14 MOVE                             R5 R0
       15 SETLIST                          R4 R5 1 [1]
       17 CALL                             R2 2 1
       18 DUPTABLE                         R3 K5 [{"activeTool", "onToolChanged"}]
       19 SETTABLEKS                       R0 R3 K3 ["activeTool"]
       21 SETTABLEKS                       R2 R3 K4 ["onToolChanged"]
       23 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Adapters"]
       25 GETTABLEKS                       R4 R4 K11 ["Studio"]
       27 GETTABLEKS                       R4 R4 K12 ["Selection"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K13 [PROTO_1]
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 RETURN                           R4 1
