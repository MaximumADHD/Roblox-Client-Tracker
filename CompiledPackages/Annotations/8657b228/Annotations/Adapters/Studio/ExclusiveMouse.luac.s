PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 1
        6 NAMECALL                         R1 R1 K0 ["Disconnect"]
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 2
       10 JUMPIFNOT                        R1 ; [+4]
       11 GETUPVAL                         R1 2
       12 NAMECALL                         R1 R1 K0 ["Disconnect"]
       14 CALL                             R1 1 0
       15 GETUPVAL                         R1 3
       16 GETUPVAL                         R2 4
       17 SETTABLEKS                       R2 R1 K1 ["Icon"]
       19 GETUPVAL                         R1 5
       20 NAMECALL                         R1 R1 K2 ["IsActivatedWithExclusiveMouse"]
       22 CALL                             R1 1 1
       23 JUMPIFNOT                        R1 ; [+18]
       24 JUMPIFNOTEQKB                    R0 FALSE ; [+13]
       26 GETUPVAL                         R1 5
       27 GETIMPORT                        R3 K6 [Enum.RibbonTool.None]
       29 GETIMPORT                        R4 K9 [UDim2.fromOffset]
       31 LOADN                            R5 0
       32 LOADN                            R6 0
       33 CALL                             R4 2 -1
       34 NAMECALL                         R1 R1 K10 ["SelectRibbonTool"]
       36 CALL                             R1 -1 0
       37 RETURN                           R0 0
       38 GETUPVAL                         R1 5
       39 NAMECALL                         R1 R1 K11 ["Deactivate"]
       41 CALL                             R1 1 0
       42 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+9]
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["IsActivatedWithExclusiveMouse"]
        5 CALL                             R0 1 1
        6 JUMPIF                           R0 ; [+4]
        7 GETUPVAL                         R0 2
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_2:
        0 NAMECALL                         R4 R0 K0 ["GetMouse"]
        2 CALL                             R4 1 1
        3 GETTABLEKS                       R5 R4 K1 ["Button1Down"]
        5 MOVE                             R7 R2
        6 NAMECALL                         R5 R5 K2 ["Connect"]
        8 CALL                             R5 2 1
        9 GETTABLEKS                       R6 R4 K3 ["Icon"]
       11 LOADB                            R7 0
       12 LOADNIL                          R8
       13 NEWCLOSURE                       R9 P0
       14 CAPTURE                          REF R7
       15 CAPTURE                          VAL R5
       16 CAPTURE                          REF R8
       17 CAPTURE                          VAL R4
       18 CAPTURE                          VAL R6
       19 CAPTURE                          VAL R0
       20 LOADB                            R12 1
       21 NAMECALL                         R10 R0 K4 ["Activate"]
       23 CALL                             R10 2 0
       24 SETTABLEKS                       R1 R4 K3 ["Icon"]
       26 GETTABLEKS                       R10 R0 K5 ["Deactivation"]
       28 NEWCLOSURE                       R12 P1
       29 CAPTURE                          REF R7
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R9
       32 CAPTURE                          VAL R3
       33 NAMECALL                         R10 R10 K2 ["Connect"]
       35 CALL                             R10 2 1
       36 MOVE                             R8 R10
       37 CLOSEUPVALS                      R7
       38 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_2]
        2 DUPTABLE                         R1 K2 [{"acquire"}]
        3 SETTABLEKS                       R0 R1 K1 ["acquire"]
        5 RETURN                           R1 1
