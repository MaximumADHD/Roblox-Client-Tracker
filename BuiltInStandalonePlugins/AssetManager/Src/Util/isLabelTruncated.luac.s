PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["AbsoluteSize"]
        2 LOADB                            R2 0
        3 GETTABLEKS                       R3 R1 K1 ["X"]
        5 LOADN                            R4 0
        6 JUMPIFNOTLT                      R4 R3 ; [+16]
        8 LOADB                            R2 0
        9 GETTABLEKS                       R3 R1 K2 ["Y"]
       11 LOADN                            R4 0
       12 JUMPIFNOTLT                      R4 R3 ; [+10]
       14 GETTABLEKS                       R3 R0 K3 ["TextBounds"]
       16 GETTABLEKS                       R3 R3 K1 ["X"]
       18 LOADN                            R4 0
       19 JUMPIFLT                         R4 R3 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 MOVE                             R3 R2
       24 JUMPIFNOT                        R3 ; [+3]
       25 GETTABLEKS                       R4 R0 K4 ["TextFits"]
       27 NOT                              R3 R4
       28 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
