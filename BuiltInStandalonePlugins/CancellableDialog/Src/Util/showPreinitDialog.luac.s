PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["GetPreinitPayload"]
        2 CALL                             R2 1 1
        3 JUMPIFNOT                        R2 ; [+33]
        4 GETTABLEKS                       R3 R2 K1 ["connections"]
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 NAMECALL                         R8 R7 K2 ["Disconnect"]
       11 CALL                             R8 1 0
       12 FORGLOOP                         R3 2 ; [-4]
       14 GETTABLEKS                       R3 R2 K3 ["title"]
       16 SETTABLEKS                       R3 R1 K3 ["title"]
       18 GETTABLEKS                       R3 R2 K4 ["subtitle"]
       20 SETTABLEKS                       R3 R1 K4 ["subtitle"]
       22 GETTABLEKS                       R3 R2 K5 ["status"]
       24 SETTABLEKS                       R3 R1 K5 ["status"]
       26 GETTABLEKS                       R3 R2 K6 ["cancelButtonEnabled"]
       28 SETTABLEKS                       R3 R1 K6 ["cancelButtonEnabled"]
       30 GETTABLEKS                       R3 R2 K7 ["imageRbxId"]
       32 SETTABLEKS                       R3 R1 K7 ["imageRbxId"]
       34 LOADB                            R3 1
       35 SETTABLEKS                       R3 R1 K8 ["enabled"]
       37 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 RETURN                           R0 1
