PROTO_0:
        0 JUMPIF                           R0 ; [+2]
        1 LOADB                            R1 0
        2 RETURN                           R1 1
        3 GETTABLEKS                       R2 R0 K0 ["SmoothVoxelsUpgraded"]
        5 JUMPIFEQKB                       R2 TRUE ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isUpgraded"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+2]
        6 LOADK                            R1 K1 ["Sdf"]
        7 RETURN                           R1 1
        8 LOADK                            R1 K2 ["Legacy"]
        9 RETURN                           R1 1

PROTO_2:
        0 LOADK                            R3 K0 ["SmoothVoxelsUpgraded"]
        1 NAMECALL                         R1 R0 K1 ["GetPropertyChangedSignal"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 DUPTABLE                         R0 K2 [{[1] = "Legacy", ["Sdf"] = "Sdf"}]
        2 DUPCLOSURE                       R1 K3 [PROTO_0]
        3 SETTABLEKS                       R1 R0 K4 ["isUpgraded"]
        5 DUPCLOSURE                       R1 K5 [PROTO_1]
        6 CAPTURE                          VAL R0
        7 SETTABLEKS                       R1 R0 K6 ["get"]
        9 DUPCLOSURE                       R1 K7 [PROTO_2]
       10 SETTABLEKS                       R1 R0 K8 ["getChangedSignal"]
       12 RETURN                           R0 1
