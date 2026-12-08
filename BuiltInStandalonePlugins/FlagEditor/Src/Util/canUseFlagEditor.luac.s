PROTO_0:
        0 GETIMPORT                        R1 K2 [settings]
        2 CALL                             R1 0 1
        3 GETTABLEKS                       R1 R1 K3 ["Studio"]
        5 GETTABLEKS                       R0 R1 K0 ["Enable Flag Editor"]
        7 RETURN                           R0 1

PROTO_1:
        0 DUPCLOSURE                       R1 K0 [PROTO_0]
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K2 [pcall]
        4 CALL                             R0 1 2
        5 MOVE                             R2 R0
        6 JUMPIFNOT                        R2 ; [+4]
        7 JUMPIFEQKB                       R1 TRUE ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["HasInternalPermission"]
        3 CALL                             R0 1 1
        4 JUMPIF                           R0 ; [+16]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["getFFlagDebugStudioAllowFlagEditor"]
        8 CALL                             R0 0 1
        9 JUMPIF                           R0 ; [+11]
       10 DUPCLOSURE                       R2 K2 [PROTO_0]
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R1 K4 [pcall]
       14 CALL                             R1 1 2
       15 MOVE                             R0 R1
       16 JUMPIFNOT                        R0 ; [+4]
       17 JUMPIFEQKB                       R2 TRUE ; [+2]
       19 LOADB                            R0 0 +1
       20 LOADB                            R0 1
       21 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["StudioService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Bin"]
       17 GETTABLEKS                       R3 R3 K11 ["Common"]
       19 GETTABLEKS                       R3 R3 K12 ["defineLuaFlags"]
       21 CALL                             R2 1 1
       22 DUPCLOSURE                       R3 K13 [PROTO_1]
       23 DUPCLOSURE                       R4 K14 [PROTO_2]
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R2
       26 RETURN                           R4 1
