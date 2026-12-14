PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["UniverseId"]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K1 ["GameId"]
        5 NAMECALL                         R0 R0 K2 ["SetItem"]
        7 CALL                             R0 3 0
        8 GETUPVAL                         R0 0
        9 LOADK                            R2 K3 ["PlaceId"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K3 ["PlaceId"]
       13 NAMECALL                         R0 R0 K2 ["SetItem"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R3 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 LOADK                            R6 K0 ["UniverseId"]
        4 GETTABLEKS                       R7 R1 K1 ["GameId"]
        6 NAMECALL                         R4 R0 K2 ["SetItem"]
        8 CALL                             R4 3 0
        9 LOADK                            R6 K3 ["PlaceId"]
       10 GETTABLEKS                       R7 R1 K3 ["PlaceId"]
       12 NAMECALL                         R4 R0 K2 ["SetItem"]
       14 CALL                             R4 3 0
       15 JUMPIF                           R2 ; [+3]
       16 NEWTABLE                         R4 0 0
       18 RETURN                           R4 1
       19 NEWTABLE                         R4 0 2
       21 LOADK                            R7 K1 ["GameId"]
       22 NAMECALL                         R5 R1 K4 ["GetPropertyChangedSignal"]
       24 CALL                             R5 2 1
       25 MOVE                             R7 R3
       26 NAMECALL                         R5 R5 K5 ["Connect"]
       28 CALL                             R5 2 1
       29 LOADK                            R8 K3 ["PlaceId"]
       30 NAMECALL                         R6 R1 K4 ["GetPropertyChangedSignal"]
       32 CALL                             R6 2 1
       33 MOVE                             R8 R3
       34 NAMECALL                         R6 R6 K5 ["Connect"]
       36 CALL                             R6 2 -1
       37 SETLIST                          R4 R5 -1 [1]
       39 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_1]
        2 RETURN                           R0 1
