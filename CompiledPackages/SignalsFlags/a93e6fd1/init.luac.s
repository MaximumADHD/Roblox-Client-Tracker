PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["SignalsReactUseMutableSource"]
        3 LOADB                            R3 0
        4 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        6 CALL                             R0 3 -1
        7 RETURN                           R0 -1

PROTO_1:
        0 LOADB                            R0 1
        1 RETURN                           R0 1

PROTO_2:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["SignalsSchedulerResetStateAfterErrors"]
        3 LOADB                            R3 0
        4 NAMECALL                         R0 R0 K3 ["DefineFastFlag"]
        6 CALL                             R0 3 -1
        7 RETURN                           R0 -1

PROTO_3:
        0 LOADB                            R0 1
        1 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R1 K0 [PROTO_0]
        2 DUPCLOSURE                       R2 K1 [PROTO_1]
        3 FASTPCALL                        xpcall 2 ; [+2]
        4 GETIMPORT                        R0 K3 [xpcall]
        6 CALL                             R0 2 2
        7 DUPCLOSURE                       R3 K4 [PROTO_2]
        8 DUPCLOSURE                       R4 K5 [PROTO_3]
        9 FASTPCALL                        xpcall 2 ; [+2]
       10 GETIMPORT                        R2 K3 [xpcall]
       12 CALL                             R2 2 2
       13 DUPTABLE                         R4 K8 [{"SignalsReactUseMutableSource", "SignalsSchedulerResetStateAfterErrors"}]
       14 SETTABLEKS                       R1 R4 K6 ["SignalsReactUseMutableSource"]
       16 SETTABLEKS                       R3 R4 K7 ["SignalsSchedulerResetStateAfterErrors"]
       18 RETURN                           R4 1
