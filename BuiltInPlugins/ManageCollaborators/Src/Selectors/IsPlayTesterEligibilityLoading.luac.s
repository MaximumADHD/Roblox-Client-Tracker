PROTO_0:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["PendingPlayTesters"]
        3 JUMPIFEQKNIL                     R2 ; [+9]
        5 GETTABLEKS                       R2 R0 K0 ["PendingPlayTesters"]
        7 GETTABLEKS                       R2 R2 K1 ["EligibilityPendingLoad"]
        9 JUMPIFNOTEQKNIL                  R2 ; [+2]
       11 LOADB                            R1 0 +1
       12 LOADB                            R1 1
       13 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
