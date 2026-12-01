PROTO_0:
        0 GETIMPORT                        R5 K3 [Enum.StudioDataModelType.PlayClient]
        2 JUMPIFEQ                         R0 R5 ; [+3]
        4 LOADB                            R5 0
        5 RETURN                           R5 1
        6 JUMPIFNOTEQKNIL                  R3 ; [+3]
        8 LOADB                            R5 0
        9 RETURN                           R5 1
       10 JUMPIFEQKNIL                     R4 ; [+5]
       12 JUMPIFNOTEQ                      R4 R3 ; [+3]
       14 LOADB                            R5 0
       15 RETURN                           R5 1
       16 OR                               R5 R1 R2
       17 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
