PROTO_0:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 NAMECALL                         R0 R0 K2 ["GetFFlags"]
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K3 ["JSONDecode"]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_1:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 NAMECALL                         R0 R0 K2 ["GetFFlagOverrides"]
        5 CALL                             R0 1 1
        6 GETUPVAL                         R1 0
        7 MOVE                             R3 R0
        8 NAMECALL                         R1 R1 K3 ["JSONDecode"]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_2:
        0 GETIMPORT                        R0 K1 [settings]
        2 CALL                             R0 0 1
        3 GETUPVAL                         R2 0
        4 LOADB                            R3 1
        5 NAMECALL                         R0 R0 K2 ["SetFFlagOverrides"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_3:
        0 JUMPIFNOT                        R1 ; [+15]
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R2 K1 [pcall]
        6 CALL                             R2 1 2
        7 JUMPIFNOT                        R2 ; [+3]
        8 MOVE                             R4 R3
        9 MOVE                             R5 R3
       10 RETURN                           R4 2
       11 GETIMPORT                        R4 K3 [warn]
       13 LOADK                            R5 K4 ["Flag Editor could not apply the overrides to the running session:"]
       14 MOVE                             R6 R3
       15 CALL                             R4 2 0
       16 GETIMPORT                        R2 K6 [settings]
       18 CALL                             R2 0 1
       19 MOVE                             R4 R0
       20 NAMECALL                         R2 R2 K7 ["SetFFlagOverrides"]
       22 CALL                             R2 2 1
       23 LOADB                            R3 0
       24 RETURN                           R2 2

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETIMPORT                        R0 K1 [Enum]
        6 GETTABLEKS                       R0 R0 K2 ["EngineFolder"]
        8 GETTABLEKS                       R0 R0 K3 ["ClientSettings"]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K4 ["RevealFileInFolder"]
       13 GETUPVAL                         R3 0
       14 MOVE                             R4 R0
       15 LOADK                            R5 K5 ["ClientAppSettings.json"]
       16 FASTPCALL                        pcall 4 ; [+2]
       17 GETIMPORT                        R1 K7 [pcall]
       19 CALL                             R1 4 1
       20 JUMPIF                           R1 ; [+5]
       21 GETUPVAL                         R1 0
       22 MOVE                             R3 R0
       23 NAMECALL                         R1 R1 K8 ["OpenFolder"]
       25 CALL                             R1 2 0
       26 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R2 K1 [game]
        9 GETTABLEKS                       R2 R2 K3 ["GetService"]
       11 GETIMPORT                        R3 K1 [game]
       13 LOADK                            R4 K4 ["FileManagerService"]
       14 FASTPCALL                        pcall 3 ; [+2]
       15 GETIMPORT                        R1 K6 [pcall]
       17 CALL                             R1 3 2
       18 JUMPIFNOT                        R1 ; [+2]
       19 MOVE                             R3 R2
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 DUPTABLE                         R4 K12 [{"GetFFlags", "GetFFlagOverrides", "SetFFlagOverrides", "CanOpenOverridesFile", "OpenFFlagOverridesFile"}]
       23 DUPCLOSURE                       R5 K13 [PROTO_0]
       24 CAPTURE                          VAL R0
       25 SETTABLEKS                       R5 R4 K7 ["GetFFlags"]
       27 DUPCLOSURE                       R5 K14 [PROTO_1]
       28 CAPTURE                          VAL R0
       29 SETTABLEKS                       R5 R4 K8 ["GetFFlagOverrides"]
       31 DUPCLOSURE                       R5 K15 [PROTO_3]
       32 SETTABLEKS                       R5 R4 K9 ["SetFFlagOverrides"]
       34 JUMPIFNOTEQKNIL                  R3 ; [+2]
       36 LOADB                            R5 0 +1
       37 LOADB                            R5 1
       38 SETTABLEKS                       R5 R4 K10 ["CanOpenOverridesFile"]
       40 DUPCLOSURE                       R5 K16 [PROTO_4]
       41 CAPTURE                          VAL R3
       42 SETTABLEKS                       R5 R4 K11 ["OpenFFlagOverridesFile"]
       44 RETURN                           R4 1
