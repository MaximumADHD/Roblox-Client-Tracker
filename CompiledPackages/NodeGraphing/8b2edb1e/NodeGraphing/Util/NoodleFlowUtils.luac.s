PROTO_0:
        0 FASTCALL1                        MATH_ABS R2 ; [+3]
        1 MOVE                             R6 R2
        2 GETIMPORT                        R5 K2 [math.abs]
        4 CALL                             R5 1 1
        5 FASTCALL2K                       MATH_MIN R5 K3 ; [+4]
        7 LOADK                            R6 K3 [1]
        8 GETIMPORT                        R4 K5 [math.min]
       10 CALL                             R4 2 1
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K6 ["CROSSING_DURATION"]
       14 DIV                              R3 R4 R5
       15 JUMPIFNOTEQKNIL                  R0 ; [+8]
       17 LOADN                            R5 0
       18 JUMPIFNOTLT                      R5 R3 ; [+3]
       20 LOADN                            R4 0
       21 RETURN                           R4 1
       22 LOADNIL                          R4
       23 RETURN                           R4 1
       24 MUL                              R6 R3 R1
       25 ADD                              R5 R0 R6
       26 MODK                             R4 R5 K3 [1]
       27 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 2 0
        3 LOADK                            R1 K0 [1.5]
        4 SETTABLEKS                       R1 R0 K1 ["CROSSING_DURATION"]
        6 DUPCLOSURE                       R1 K2 [PROTO_0]
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K3 ["advance"]
       10 RETURN                           R0 1
