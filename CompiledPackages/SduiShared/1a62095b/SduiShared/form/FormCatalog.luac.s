PROTO_0:
        0 DUPTABLE                         R3 K4 [{"namespace", "key", "fallback", "args"}]
        1 GETUPVAL                         R4 0
        2 SETTABLEKS                       R4 R3 K0 ["namespace"]
        4 SETTABLEKS                       R0 R3 K1 ["key"]
        6 SETTABLEKS                       R1 R3 K2 ["fallback"]
        8 SETTABLEKS                       R2 R3 K3 ["args"]
       10 RETURN                           R3 1

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R6 K4 [{"value", "label", "labelArgs", "description"}]
        1 SETTABLEKS                       R0 R6 K0 ["value"]
        3 GETUPVAL                         R7 0
        4 MOVE                             R8 R1
        5 MOVE                             R9 R2
        6 CALL                             R7 2 1
        7 SETTABLEKS                       R7 R6 K1 ["label"]
        9 SETTABLEKS                       R5 R6 K2 ["labelArgs"]
       11 JUMPIFEQKNIL                     R3 ; [+8]
       13 JUMPIFEQKNIL                     R4 ; [+6]
       15 GETUPVAL                         R7 0
       16 MOVE                             R8 R3
       17 MOVE                             R9 R4
       18 CALL                             R7 2 1
       19 JUMP                             ; [+1]
       20 LOADNIL                          R7
       21 SETTABLEKS                       R7 R6 K3 ["description"]
       23 RETURN                           R6 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_1]
        2 DUPCLOSURE                       R1 K1 [PROTO_3]
        3 DUPTABLE                         R2 K4 [{"forNamespace", "option"}]
        4 SETTABLEKS                       R0 R2 K2 ["forNamespace"]
        6 SETTABLEKS                       R1 R2 K3 ["option"]
        8 RETURN                           R2 1
