PROTO_0:
        0 MOVE                             R1 R0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 FORGPREP                         R1
        4 GETUPVAL                         R7 0
        5 GETTABLE                         R6 R7 R5
        6 JUMPIFNOT                        R6 ; [+2]
        7 LOADB                            R6 1
        8 RETURN                           R6 1
        9 FORGLOOP                         R1 2 ; [-6]
       11 LOADB                            R1 0
       12 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R5 R1 K0 ["read"]
        2 LENGTH                           R4 R5
        3 LOADN                            R5 0
        4 JUMPIFLT                         R5 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 GETTABLEKS                       R5 R1 K1 ["write"]
       10 LENGTH                           R4 R5
       11 LOADN                            R5 0
       12 JUMPIFLT                         R5 R4 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 JUMPIFEQKS                       R0 K2 ["permissive"] ; [+34]
       18 JUMPIFNOTEQKS                    R0 K3 ["balanced"] ; [+38]
       20 JUMPIFNOT                        R3 ; [+36]
       21 GETTABLEKS                       R5 R1 K1 ["write"]
       23 MOVE                             R6 R5
       24 LOADNIL                          R7
       25 LOADNIL                          R8
       26 FORGPREP                         R6
       27 GETUPVAL                         R12 0
       28 GETTABLE                         R11 R12 R10
       29 JUMPIFNOT                        R11 ; [+2]
       30 LOADB                            R4 1
       31 JUMP                             ; [+3]
       32 FORGLOOP                         R6 2 ; [-6]
       34 LOADB                            R4 0
       35 JUMPIF                           R4 ; [+21]
       36 GETTABLEKS                       R5 R1 K0 ["read"]
       38 MOVE                             R6 R5
       39 LOADNIL                          R7
       40 LOADNIL                          R8
       41 FORGPREP                         R6
       42 GETUPVAL                         R12 0
       43 GETTABLE                         R11 R12 R10
       44 JUMPIFNOT                        R11 ; [+2]
       45 LOADB                            R4 1
       46 JUMP                             ; [+3]
       47 FORGLOOP                         R6 2 ; [-6]
       49 LOADB                            R4 0
       50 JUMPIF                           R4 ; [+6]
       51 GETUPVAL                         R4 1
       52 GETTABLEKS                       R4 R4 K4 ["allScopes"]
       54 MOVE                             R5 R1
       55 CALL                             R4 1 -1
       56 RETURN                           R4 -1
       57 JUMPIFNOT                        R2 ; [+18]
       58 GETTABLEKS                       R5 R1 K0 ["read"]
       60 MOVE                             R6 R5
       61 LOADNIL                          R7
       62 LOADNIL                          R8
       63 FORGPREP                         R6
       64 GETUPVAL                         R12 0
       65 GETTABLE                         R11 R12 R10
       66 JUMPIFNOT                        R11 ; [+2]
       67 LOADB                            R4 1
       68 JUMP                             ; [+3]
       69 FORGLOOP                         R6 2 ; [-6]
       71 LOADB                            R4 0
       72 JUMPIF                           R4 ; [+3]
       73 GETTABLEKS                       R4 R1 K0 ["read"]
       75 RETURN                           R4 1
       76 NEWTABLE                         R4 0 0
       78 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setOf"]
        3 MOVE                             R2 R0
        4 JUMPIF                           R2 ; [+2]
        5 NEWTABLE                         R2 0 0
        7 CALL                             R1 1 1
        8 DUPTABLE                         R2 K4 [{"available", "presets", "universe"}]
        9 NEWTABLE                         R3 0 0
       11 SETTABLEKS                       R3 R2 K1 ["available"]
       13 DUPTABLE                         R3 K8 [{"readonly", "balanced", "permissive"}]
       14 NEWTABLE                         R4 0 0
       16 SETTABLEKS                       R4 R3 K5 ["readonly"]
       18 NEWTABLE                         R4 0 0
       20 SETTABLEKS                       R4 R3 K6 ["balanced"]
       22 NEWTABLE                         R4 0 0
       24 SETTABLEKS                       R4 R3 K7 ["permissive"]
       26 SETTABLEKS                       R3 R2 K2 ["presets"]
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K9 ["UNIVERSE"]
       31 SETTABLEKS                       R3 R2 K3 ["universe"]
       33 NEWTABLE                         R3 0 3
       35 GETUPVAL                         R6 1
       36 GETTABLEKS                       R6 R6 K10 ["ACCOUNT"]
       38 GETUPVAL                         R7 1
       39 GETTABLEKS                       R7 R7 K11 ["ASSETS"]
       41 GETUPVAL                         R8 1
       42 GETTABLEKS                       R8 R8 K9 ["UNIVERSE"]
       44 SETLIST                          R3 R6 3 [1]
       46 LOADNIL                          R4
       47 LOADNIL                          R5
       48 FORGPREP                         R3
       49 MOVE                             R8 R7
       50 LOADNIL                          R9
       51 LOADNIL                          R10
       52 FORGPREP                         R8
       53 GETUPVAL                         R13 0
       54 GETTABLEKS                       R13 R13 K12 ["rowKeys"]
       56 MOVE                             R14 R12
       57 CALL                             R13 1 3
       58 FORGPREP                         R13
       59 GETTABLE                         R18 R1 R17
       60 JUMPIF                           R18 ; [+4]
       61 GETTABLEKS                       R18 R2 K1 ["available"]
       63 LOADB                            R19 1
       64 SETTABLE                         R19 R18 R17
       65 FORGLOOP                         R13 2 ; [-7]
       67 GETUPVAL                         R13 1
       68 GETTABLEKS                       R13 R13 K13 ["LEVELS"]
       70 LOADNIL                          R14
       71 LOADNIL                          R15
       72 FORGPREP                         R13
       73 GETUPVAL                         R18 2
       74 MOVE                             R19 R17
       75 MOVE                             R20 R12
       76 CALL                             R18 2 3
       77 FORGPREP                         R18
       78 GETUPVAL                         R23 0
       79 GETTABLEKS                       R23 R23 K14 ["keyOf"]
       81 MOVE                             R24 R22
       82 CALL                             R23 1 1
       83 GETTABLEKS                       R25 R2 K1 ["available"]
       85 GETTABLE                         R24 R25 R23
       86 JUMPIFNOT                        R24 ; [+5]
       87 GETTABLEKS                       R25 R2 K2 ["presets"]
       89 GETTABLE                         R24 R25 R17
       90 LOADB                            R25 1
       91 SETTABLE                         R25 R24 R23
       92 FORGLOOP                         R18 2 ; [-15]
       94 FORGLOOP                         R13 2 ; [-22]
       96 FORGLOOP                         R8 2 ; [-44]
       98 FORGLOOP                         R3 2 ; [-50]
      100 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["PermissionCatalog"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["PermissionKeys"]
       18 CALL                             R1 1 1
       19 GETIMPORT                        R2 K1 [require]
       21 GETIMPORT                        R3 K3 [script]
       23 GETTABLEKS                       R3 R3 K4 ["Parent"]
       25 GETTABLEKS                       R3 R3 K7 ["PermissionsDraft"]
       27 CALL                             R2 1 1
       28 NEWTABLE                         R3 16 0
       30 LOADB                            R4 1
       31 SETTABLEKS                       R4 R3 K8 ["ad.billing:read"]
       33 LOADB                            R4 1
       34 SETTABLEKS                       R4 R3 K9 ["ad.campaign:write"]
       36 LOADB                            R4 1
       37 SETTABLEKS                       R4 R3 K10 ["asset-permissions:write"]
       39 LOADB                            R4 1
       40 SETTABLEKS                       R4 R3 K11 ["creator-store-product:write"]
       42 LOADB                            R4 1
       43 SETTABLEKS                       R4 R3 K12 ["universe:write"]
       45 LOADB                            R4 1
       46 SETTABLEKS                       R4 R3 K13 ["universe-places:write"]
       48 LOADB                            R4 1
       49 SETTABLEKS                       R4 R3 K14 ["user.user-notification:write"]
       51 LOADB                            R4 1
       52 SETTABLEKS                       R4 R3 K15 ["developer-product:write"]
       54 LOADB                            R4 1
       55 SETTABLEKS                       R4 R3 K16 ["game-pass:write"]
       57 LOADB                            R4 1
       58 SETTABLEKS                       R4 R3 K17 ["universe.user-restriction:write"]
       60 LOADB                            R4 1
       61 SETTABLEKS                       R4 R3 K18 ["universe.secret:write"]
       63 LOADB                            R4 1
       64 SETTABLEKS                       R4 R3 K19 ["universe.place.luau-execution-session:write"]
       66 DUPCLOSURE                       R4 K20 [PROTO_0]
       67 CAPTURE                          VAL R3
       68 DUPCLOSURE                       R5 K21 [PROTO_1]
       69 CAPTURE                          VAL R3
       70 CAPTURE                          VAL R0
       71 DUPCLOSURE                       R6 K22 [PROTO_2]
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R5
       75 RETURN                           R6 1
