PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["AbsolutePosition"]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 DIVK                             R3 R4 K1 [2]
        5 ADD                              R1 R2 R3
        6 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R2 K2 [Vector2.new]
        2 GETTABLEKS                       R5 R0 K3 ["AbsolutePosition"]
        4 GETTABLEKS                       R5 R5 K4 ["X"]
        6 GETTABLEKS                       R7 R0 K5 ["AbsoluteSize"]
        8 GETTABLEKS                       R7 R7 K4 ["X"]
       10 GETTABLEKS                       R8 R1 K4 ["X"]
       12 GETTABLEKS                       R8 R8 K6 ["Scale"]
       14 MUL                              R6 R7 R8
       15 ADD                              R4 R5 R6
       16 GETTABLEKS                       R5 R1 K4 ["X"]
       18 GETTABLEKS                       R5 R5 K7 ["Offset"]
       20 ADD                              R3 R4 R5
       21 GETTABLEKS                       R6 R0 K3 ["AbsolutePosition"]
       23 GETTABLEKS                       R6 R6 K8 ["Y"]
       25 GETTABLEKS                       R8 R0 K5 ["AbsoluteSize"]
       27 GETTABLEKS                       R8 R8 K8 ["Y"]
       29 GETTABLEKS                       R9 R1 K8 ["Y"]
       31 GETTABLEKS                       R9 R9 K6 ["Scale"]
       33 MUL                              R7 R8 R9
       34 ADD                              R5 R6 R7
       35 GETTABLEKS                       R6 R1 K8 ["Y"]
       37 GETTABLEKS                       R6 R6 K7 ["Offset"]
       39 ADD                              R4 R5 R6
       40 CALL                             R2 2 -1
       41 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetGuiInset"]
        3 CALL                             R1 1 1
        4 ADD                              R2 R0 R1
        5 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 NEWTABLE                         R1 4 0
        9 DUPCLOSURE                       R2 K4 [PROTO_0]
       10 SETTABLEKS                       R2 R1 K5 ["getCenter"]
       12 DUPCLOSURE                       R2 K6 [PROTO_1]
       13 SETTABLEKS                       R2 R1 K7 ["getPositionIn"]
       15 DUPCLOSURE                       R2 K8 [PROTO_2]
       16 CAPTURE                          VAL R0
       17 SETTABLEKS                       R2 R1 K9 ["withInset"]
       19 RETURN                           R1 1
