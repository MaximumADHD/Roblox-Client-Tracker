PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R0 R0 K0 ["FormatByKey"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R3 K1 [pcall]
        7 CALL                             R3 1 2
        8 JUMPIFNOT                        R3 ; [+3]
        9 JUMPIFEQKS                       R4 K2 [""] ; [+2]
       11 RETURN                           R4 1
       12 LOADNIL                          R5
       13 RETURN                           R5 1

PROTO_2:
        0 GETIMPORT                        R1 K2 [string.lower]
        2 GETIMPORT                        R2 K4 [string.gsub]
        4 MOVE                             R3 R0
        5 LOADK                            R4 K5 ["_"]
        6 LOADK                            R5 K6 ["-"]
        7 CALL                             R2 3 1
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+16]
        2 GETUPVAL                         R3 0
        3 NEWCLOSURE                       R5 P0
        4 CAPTURE                          VAL R3
        5 CAPTURE                          VAL R0
        6 CAPTURE                          VAL R1
        7 FASTPCALL                        pcall 1 ; [+2]
        8 GETIMPORT                        R4 K1 [pcall]
       10 CALL                             R4 1 2
       11 JUMPIFNOT                        R4 ; [+4]
       12 JUMPIFEQKS                       R5 K2 [""] ; [+3]
       14 MOVE                             R2 R5
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 JUMPIF                           R2 ; [+17]
       18 GETUPVAL                         R3 1
       19 NEWCLOSURE                       R5 P0
       20 CAPTURE                          VAL R3
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R1
       23 FASTPCALL                        pcall 1 ; [+2]
       24 GETIMPORT                        R4 K1 [pcall]
       26 CALL                             R4 1 2
       27 JUMPIFNOT                        R4 ; [+4]
       28 JUMPIFEQKS                       R5 K2 [""] ; [+3]
       30 MOVE                             R2 R5
       31 JUMP                             ; [+1]
       32 LOADNIL                          R2
       33 JUMPIF                           R2 ; [+1]
       34 MOVE                             R2 R0
       35 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["normalizeLocaleId"]
        3 MOVE                             R4 R2
        4 CALL                             R3 1 1
        5 LOADK                            R6 K1 ["en-us"]
        6 NAMECALL                         R4 R0 K2 ["GetTranslator"]
        8 CALL                             R4 2 1
        9 JUMPIFEQKS                       R3 K1 ["en-us"] ; [+6]
       11 MOVE                             R7 R3
       12 NAMECALL                         R5 R1 K2 ["GetTranslator"]
       14 CALL                             R5 2 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R5
       17 NEWCLOSURE                       R6 P0
       18 CAPTURE                          VAL R5
       19 CAPTURE                          VAL R4
       20 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 DUPCLOSURE                       R1 K0 [PROTO_1]
        4 DUPCLOSURE                       R2 K1 [PROTO_2]
        5 SETTABLEKS                       R2 R0 K2 ["normalizeLocaleId"]
        7 DUPCLOSURE                       R2 K3 [PROTO_4]
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R2 R0 K4 ["createTranslator"]
       11 RETURN                           R0 1
