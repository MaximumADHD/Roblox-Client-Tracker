PROTO_0:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETUPVAL                         R3 0
        5 LOADB                            R5 1
        6 MOVE                             R6 R0
        7 LOADB                            R7 0
        8 GETTABLEKS                       R8 R2 K0 ["window"]
       10 NAMECALL                         R3 R3 K1 ["SendKeyEvent"]
       12 CALL                             R3 5 0
       13 GETUPVAL                         R3 0
       14 NAMECALL                         R3 R3 K2 ["WaitForInputEventsProcessed"]
       16 CALL                             R3 1 0
       17 RETURN                           R0 0

PROTO_1:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETUPVAL                         R3 0
        5 LOADB                            R5 0
        6 MOVE                             R6 R0
        7 LOADB                            R7 0
        8 GETTABLEKS                       R8 R2 K0 ["window"]
       10 NAMECALL                         R3 R3 K1 ["SendKeyEvent"]
       12 CALL                             R3 5 0
       13 GETUPVAL                         R3 0
       14 NAMECALL                         R3 R3 K2 ["WaitForInputEventsProcessed"]
       16 CALL                             R3 1 0
       17 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["pressKey"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 CALL                             R2 2 0
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["releaseKey"]
        9 MOVE                             R3 R0
       10 MOVE                             R4 R1
       11 CALL                             R2 2 0
       12 RETURN                           R0 0

PROTO_3:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETUPVAL                         R3 0
        5 MOVE                             R5 R0
        6 GETTABLEKS                       R6 R2 K0 ["window"]
        8 NAMECALL                         R3 R3 K1 ["SendTextInputCharacterEvent"]
       10 CALL                             R3 3 0
       11 GETUPVAL                         R3 0
       12 NAMECALL                         R3 R3 K2 ["WaitForInputEventsProcessed"]
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K7 [script]
       11 GETTABLEKS                       R2 R2 K8 ["Parent"]
       13 GETTABLEKS                       R2 R2 K9 ["types"]
       15 CALL                             R1 1 1
       16 NEWTABLE                         R2 4 0
       18 DUPCLOSURE                       R3 K10 [PROTO_0]
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R3 R2 K11 ["pressKey"]
       22 DUPCLOSURE                       R3 K12 [PROTO_1]
       23 CAPTURE                          VAL R0
       24 SETTABLEKS                       R3 R2 K13 ["releaseKey"]
       26 DUPCLOSURE                       R3 K14 [PROTO_2]
       27 CAPTURE                          VAL R2
       28 SETTABLEKS                       R3 R2 K15 ["hitKey"]
       30 DUPCLOSURE                       R3 K16 [PROTO_3]
       31 CAPTURE                          VAL R0
       32 SETTABLEKS                       R3 R2 K17 ["sendText"]
       34 RETURN                           R2 1
