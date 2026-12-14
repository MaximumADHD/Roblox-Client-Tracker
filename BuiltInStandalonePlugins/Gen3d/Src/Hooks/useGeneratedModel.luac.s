PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETIMPORT                        R0 K2 [task.spawn]
        7 GETUPVAL                         R1 1
        8 GETUPVAL                         R2 0
        9 CALL                             R0 2 0
       10 NEWCLOSURE                       R0 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U0
       13 RETURN                           R0 1

PROTO_2:
        0 DUPTABLE                         R0 K1 [{"model"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["model"]
        4 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R1 K2 ["loadGeneratedModelAsync"]
        9 GETTABLEKS                       R3 R1 K3 ["releaseGeneratedModel"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["useEffect"]
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R3
       18 NEWTABLE                         R6 0 3
       20 MOVE                             R7 R0
       21 MOVE                             R8 R2
       22 MOVE                             R9 R3
       23 SETLIST                          R6 R7 3 [1]
       25 CALL                             R4 2 0
       26 JUMPIFNOT                        R0 ; [+4]
       27 GETTABLEKS                       R5 R1 K5 ["generatedModels"]
       29 GETTABLE                         R4 R5 R0
       30 JUMP                             ; [+1]
       31 LOADNIL                          R4
       32 GETUPVAL                         R5 0
       33 GETTABLEKS                       R5 R5 K6 ["useMemo"]
       35 NEWCLOSURE                       R6 P1
       36 CAPTURE                          VAL R4
       37 NEWTABLE                         R7 0 1
       39 MOVE                             R8 R4
       40 SETLIST                          R7 R8 1 [1]
       42 CALL                             R5 2 -1
       43 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Contexts"]
       13 GETTABLEKS                       R2 R2 K8 ["GeneratedModelContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Packages"]
       20 GETTABLEKS                       R3 R3 K10 ["React"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_3]
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R1
       26 RETURN                           R3 1
