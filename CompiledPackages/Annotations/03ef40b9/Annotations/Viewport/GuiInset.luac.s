PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetGuiInset"]
        3 CALL                             R0 1 2
        4 RETURN                           R0 1

PROTO_1:
        0 MOVE                             R3 R1
        1 JUMPIF                           R3 ; [+5]
        2 GETUPVAL                         R4 0
        3 NAMECALL                         R4 R4 K0 ["GetGuiInset"]
        5 CALL                             R4 1 2
        6 MOVE                             R3 R4
        7 ADD                              R2 R0 R3
        8 RETURN                           R2 1

PROTO_2:
        0 MOVE                             R3 R1
        1 JUMPIF                           R3 ; [+5]
        2 GETUPVAL                         R4 0
        3 NAMECALL                         R4 R4 K0 ["GetGuiInset"]
        5 CALL                             R4 1 2
        6 MOVE                             R3 R4
        7 SUB                              R2 R0 R3
        8 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GuiService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 DUPCLOSURE                       R1 K4 [PROTO_0]
        8 CAPTURE                          VAL R0
        9 DUPCLOSURE                       R2 K5 [PROTO_1]
       10 CAPTURE                          VAL R0
       11 DUPCLOSURE                       R3 K6 [PROTO_2]
       12 CAPTURE                          VAL R0
       13 DUPTABLE                         R4 K10 [{"topLeft", "toViewport", "toGui"}]
       14 SETTABLEKS                       R1 R4 K7 ["topLeft"]
       16 SETTABLEKS                       R2 R4 K8 ["toViewport"]
       18 SETTABLEKS                       R3 R4 K9 ["toGui"]
       20 RETURN                           R4 1
