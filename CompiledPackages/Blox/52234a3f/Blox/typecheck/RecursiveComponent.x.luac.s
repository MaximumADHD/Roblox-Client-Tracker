PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K1 [{"depth"}]
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["depth"]
        6 SUBK                             R3 R4 K2 [1]
        7 SETTABLEKS                       R3 R2 K0 ["depth"]
        9 CALL                             R1 1 -1
       10 CALL                             R0 -1 -1
       11 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Frame"]
        3 NEWTABLE                         R2 0 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K1 ["If"]
        8 DUPTABLE                         R4 K4 [{"when", "Then"}]
        9 GETTABLEKS                       R6 R0 K5 ["depth"]
       11 LOADN                            R7 0
       12 JUMPIFLT                         R7 R6 ; [+2]
       14 LOADB                            R5 0 +1
       15 LOADB                            R5 1
       16 SETTABLEKS                       R5 R4 K2 ["when"]
       18 NEWCLOSURE                       R5 P0
       19 CAPTURE                          UPVAL U0
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          VAL R0
       22 SETTABLEKS                       R5 R4 K3 ["Then"]
       24 CALL                             R3 1 -1
       25 SETLIST                          R2 R3 -1 [1]
       27 CALL                             R1 1 -1
       28 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["X"]
       13 DUPCLOSURE                       R3 K7 [PROTO_1]
       14 CAPTURE                          VAL R2
       15 CAPTURE                          VAL R3
       16 RETURN                           R3 1
