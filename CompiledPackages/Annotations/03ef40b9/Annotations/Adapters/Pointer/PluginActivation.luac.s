PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+4]
        7 GETUPVAL                         R1 1
        8 NAMECALL                         R1 R1 K0 ["Disconnect"]
       10 CALL                             R1 1 0
       11 GETUPVAL                         R1 2
       12 GETUPVAL                         R2 3
       13 SETTABLEKS                       R2 R1 K1 ["Icon"]
       15 GETUPVAL                         R1 4
       16 NAMECALL                         R1 R1 K2 ["IsActivatedWithExclusiveMouse"]
       18 CALL                             R1 1 1
       19 JUMPIFNOT                        R1 ; [+18]
       20 JUMPIFNOTEQKB                    R0 FALSE ; [+13]
       22 GETUPVAL                         R1 4
       23 GETIMPORT                        R3 K6 [Enum.RibbonTool.None]
       25 GETIMPORT                        R4 K9 [UDim2.fromOffset]
       27 LOADN                            R5 0
       28 LOADN                            R6 0
       29 CALL                             R4 2 -1
       30 NAMECALL                         R1 R1 K10 ["SelectRibbonTool"]
       32 CALL                             R1 -1 0
       33 RETURN                           R0 0
       34 GETUPVAL                         R1 4
       35 NAMECALL                         R1 R1 K11 ["Deactivate"]
       37 CALL                             R1 1 0
       38 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 JUMPIFNOT                        R0 ; [+4]
        3 GETUPVAL                         R0 1
        4 NAMECALL                         R0 R0 K0 ["IsActivatedWithExclusiveMouse"]
        6 CALL                             R0 1 1
        7 RETURN                           R0 1

PROTO_2:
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

PROTO_3:
        0 NAMECALL                         R3 R0 K0 ["GetMouse"]
        2 CALL                             R3 1 1
        3 GETTABLEKS                       R4 R3 K1 ["Icon"]
        5 LOADB                            R5 0
        6 LOADNIL                          R6
        7 NEWCLOSURE                       R7 P0
        8 CAPTURE                          REF R5
        9 CAPTURE                          REF R6
       10 CAPTURE                          VAL R3
       11 CAPTURE                          VAL R4
       12 CAPTURE                          VAL R0
       13 NEWCLOSURE                       R8 P1
       14 CAPTURE                          REF R5
       15 CAPTURE                          VAL R0
       16 LOADB                            R11 1
       17 NAMECALL                         R9 R0 K2 ["Activate"]
       19 CALL                             R9 2 0
       20 SETTABLEKS                       R1 R3 K1 ["Icon"]
       22 GETTABLEKS                       R9 R0 K3 ["Deactivation"]
       24 NEWCLOSURE                       R11 P2
       25 CAPTURE                          REF R5
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R7
       28 CAPTURE                          VAL R2
       29 NAMECALL                         R9 R9 K4 ["Connect"]
       31 CALL                             R9 2 1
       32 MOVE                             R6 R9
       33 DUPTABLE                         R9 K7 [{"ownsInput", "release"}]
       34 SETTABLEKS                       R8 R9 K5 ["ownsInput"]
       36 SETTABLEKS                       R7 R9 K6 ["release"]
       38 CLOSEUPVALS                      R5
       39 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_3]
        2 DUPTABLE                         R1 K2 [{"acquire"}]
        3 SETTABLEKS                       R0 R1 K1 ["acquire"]
        5 RETURN                           R1 1
