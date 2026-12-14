PROTO_0:
        0 DUPTABLE                         R2 K2 [{"percent", "running"}]
        1 SETTABLEKS                       R0 R2 K0 ["percent"]
        3 SETTABLEKS                       R1 R2 K1 ["running"]
        5 SETUPVAL                         R2 0
        6 GETUPVAL                         R2 1
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 MOVE                             R7 R5
       11 GETUPVAL                         R8 0
       12 CALL                             R7 1 0
       13 FORGLOOP                         R2 1 ; [-4]
       15 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 RETURN                           R0 0

PROTO_2:
        0 LOADN                            R1 1
        1 JUMPIFNOTLE                      R1 R0 ; [+14]
        3 GETUPVAL                         R1 0
        4 LOADK                            R3 K0 ["Upgrade Smooth Voxels"]
        5 NAMECALL                         R1 R1 K1 ["SetWaypoint"]
        7 CALL                             R1 2 0
        8 GETUPVAL                         R1 1
        9 JUMPIFNOT                        R1 ; [+6]
       10 GETUPVAL                         R1 1
       11 NAMECALL                         R1 R1 K2 ["Disconnect"]
       13 CALL                             R1 1 0
       14 LOADNIL                          R1
       15 SETUPVAL                         R1 1
       16 LOADN                            R2 1
       17 JUMPIFLT                         R0 R2 ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 DUPTABLE                         R2 K5 [{"percent", "running"}]
       22 SETTABLEKS                       R0 R2 K3 ["percent"]
       24 SETTABLEKS                       R1 R2 K4 ["running"]
       26 SETUPVAL                         R2 2
       27 GETUPVAL                         R2 3
       28 LOADNIL                          R3
       29 LOADNIL                          R4
       30 FORGPREP                         R2
       31 MOVE                             R7 R5
       32 GETUPVAL                         R8 2
       33 CALL                             R7 1 0
       34 FORGLOOP                         R2 1 ; [-4]
       36 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 DUPTABLE                         R0 K5 [{["percent"] = 0, ["running"] = True}]
        9 SETUPVAL                         R0 1
       10 GETUPVAL                         R0 2
       11 LOADNIL                          R1
       12 LOADNIL                          R2
       13 FORGPREP                         R0
       14 MOVE                             R5 R3
       15 GETUPVAL                         R6 1
       16 CALL                             R5 1 0
       17 FORGLOOP                         R0 1 ; [-4]
       19 GETUPVAL                         R0 3
       20 GETTABLEKS                       R0 R0 K6 ["Status"]
       22 NEWCLOSURE                       R2 P0
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          UPVAL U2
       27 NAMECALL                         R0 R0 K7 ["Connect"]
       29 CALL                             R0 2 1
       30 SETUPVAL                         R0 0
       31 GETUPVAL                         R0 3
       32 NAMECALL                         R0 R0 K8 ["Start"]
       34 CALL                             R0 1 0
       35 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Cancel"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+6]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K1 ["Disconnect"]
        9 CALL                             R0 1 0
       10 LOADNIL                          R0
       11 SETUPVAL                         R0 1
       12 DUPTABLE                         R0 K6 [{["percent"] = 0, ["running"] = False}]
       13 SETUPVAL                         R0 2
       14 GETUPVAL                         R0 3
       15 LOADNIL                          R1
       16 LOADNIL                          R2
       17 FORGPREP                         R0
       18 MOVE                             R5 R3
       19 GETUPVAL                         R6 2
       20 CALL                             R5 1 0
       21 FORGLOOP                         R0 1 ; [-4]
       23 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLE                         R2 R1 R0
        3 NEWCLOSURE                       R1 P0
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          VAL R0
        6 RETURN                           R1 1

PROTO_8:
        0 DUPTABLE                         R2 K4 [{[1] = 0, ["running"] = False}]
        1 NEWTABLE                         R3 0 0
        3 LOADNIL                          R4
        4 NEWCLOSURE                       R5 P0
        5 CAPTURE                          REF R2
        6 CAPTURE                          VAL R3
        7 NEWCLOSURE                       R6 P1
        8 CAPTURE                          REF R4
        9 NEWCLOSURE                       R7 P2
       10 CAPTURE                          REF R4
       11 CAPTURE                          REF R2
       12 CAPTURE                          VAL R3
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R1
       15 NEWCLOSURE                       R8 P3
       16 CAPTURE                          VAL R0
       17 CAPTURE                          REF R4
       18 CAPTURE                          REF R2
       19 CAPTURE                          VAL R3
       20 DUPTABLE                         R9 K9 [{"getState", "subscribe", "start", "cancel"}]
       21 NEWCLOSURE                       R10 P4
       22 CAPTURE                          REF R2
       23 SETTABLEKS                       R10 R9 K5 ["getState"]
       25 NEWCLOSURE                       R10 P5
       26 CAPTURE                          VAL R3
       27 SETTABLEKS                       R10 R9 K6 ["subscribe"]
       29 SETTABLEKS                       R7 R9 K7 ["start"]
       31 SETTABLEKS                       R8 R9 K8 ["cancel"]
       33 CLOSEUPVALS                      R2
       34 RETURN                           R9 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 1 0
        3 DUPCLOSURE                       R1 K0 [PROTO_8]
        4 SETTABLEKS                       R1 R0 K1 ["new"]
        6 RETURN                           R0 1
