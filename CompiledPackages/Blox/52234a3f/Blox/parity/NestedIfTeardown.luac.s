PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K2 [Instance.new]
        4 LOADK                            R4 K3 ["Frame"]
        5 CALL                             R3 1 1
        6 SETTABLEKS                       R1 R3 K4 ["LayoutOrder"]
        8 LOADK                            R4 K5 ["NestedChild"]
        9 SETTABLEKS                       R4 R3 K6 ["Name"]
       11 SETTABLEKS                       R0 R3 K7 ["Parent"]
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          VAL R2
       15 NEWTABLE                         R5 0 1
       17 MOVE                             R6 R3
       18 SETLIST                          R5 R6 1 [1]
       20 RETURN                           R4 2

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 DUPTABLE                         R4 K4 [{"when", "thenFn", "parent", "childOrder"}]
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K5 ["inner"]
        7 SETTABLEKS                       R5 R4 K0 ["when"]
        9 DUPCLOSURE                       R5 K6 [PROTO_1]
       10 SETTABLEKS                       R5 R4 K1 ["thenFn"]
       12 SETTABLEKS                       R0 R4 K2 ["parent"]
       14 SETTABLEKS                       R1 R4 K3 ["childOrder"]
       16 GETUPVAL                         R5 2
       17 MOVE                             R6 R2
       18 GETUPVAL                         R7 3
       19 CALL                             R3 4 0
       20 NEWCLOSURE                       R3 P1
       21 CAPTURE                          VAL R2
       22 LOADNIL                          R4
       23 RETURN                           R3 2

PROTO_4:
        0 GETUPVAL                         R6 0
        1 DUPTABLE                         R7 K4 [{"when", "thenFn", "parent", "childOrder"}]
        2 GETTABLEKS                       R8 R0 K5 ["outer"]
        4 SETTABLEKS                       R8 R7 K0 ["when"]
        6 NEWCLOSURE                       R8 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R0
        9 CAPTURE                          VAL R3
       10 CAPTURE                          VAL R5
       11 SETTABLEKS                       R8 R7 K1 ["thenFn"]
       13 SETTABLEKS                       R1 R7 K2 ["parent"]
       15 SETTABLEKS                       R2 R7 K3 ["childOrder"]
       17 MOVE                             R8 R3
       18 MOVE                             R9 R4
       19 MOVE                             R10 R5
       20 CALL                             R6 4 0
       21 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["runtime"]
       13 GETTABLEKS                       R3 R2 K7 ["component"]
       15 GETTABLEKS                       R4 R2 K8 ["runIf"]
       17 MOVE                             R5 R3
       18 DUPCLOSURE                       R6 K9 [PROTO_4]
       19 CAPTURE                          VAL R4
       20 DUPTABLE                         R7 K12 [{["tier"] = 1}]
       21 CALL                             R5 2 1
       22 RETURN                           R5 1
