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
        8 GETUPVAL                         R2 1
        9 JUMPIF                           R2 ; [+9]
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K1 ["keyOf"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K2 ["PLUGIN_AUTHORING_FEATURE_PERMISSION"]
       16 CALL                             R2 1 1
       17 LOADB                            R3 1
       18 SETTABLE                         R3 R1 R2
       19 DUPTABLE                         R2 K10 [{"available", "presets", "account", "assets", "accountOther", "universe", "accountLevelKeys"}]
       20 NEWTABLE                         R3 0 0
       22 SETTABLEKS                       R3 R2 K3 ["available"]
       24 DUPTABLE                         R3 K14 [{"readonly", "balanced", "permissive"}]
       25 NEWTABLE                         R4 0 0
       27 SETTABLEKS                       R4 R3 K11 ["readonly"]
       29 NEWTABLE                         R4 0 0
       31 SETTABLEKS                       R4 R3 K12 ["balanced"]
       33 NEWTABLE                         R4 0 0
       35 SETTABLEKS                       R4 R3 K13 ["permissive"]
       37 SETTABLEKS                       R3 R2 K4 ["presets"]
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K15 ["ACCOUNT"]
       42 SETTABLEKS                       R3 R2 K5 ["account"]
       44 GETUPVAL                         R3 2
       45 GETTABLEKS                       R3 R3 K16 ["ASSETS"]
       47 SETTABLEKS                       R3 R2 K6 ["assets"]
       49 NEWTABLE                         R3 0 0
       51 SETTABLEKS                       R3 R2 K7 ["accountOther"]
       53 GETIMPORT                        R3 K19 [table.clone]
       55 GETUPVAL                         R4 2
       56 GETTABLEKS                       R4 R4 K20 ["UNIVERSE"]
       58 CALL                             R3 1 1
       59 SETTABLEKS                       R3 R2 K8 ["universe"]
       61 NEWTABLE                         R3 0 0
       63 SETTABLEKS                       R3 R2 K9 ["accountLevelKeys"]
       65 NEWTABLE                         R3 0 4
       67 GETUPVAL                         R6 2
       68 GETTABLEKS                       R6 R6 K15 ["ACCOUNT"]
       70 GETUPVAL                         R7 2
       71 GETTABLEKS                       R7 R7 K16 ["ASSETS"]
       73 GETUPVAL                         R8 2
       74 GETTABLEKS                       R8 R8 K20 ["UNIVERSE"]
       76 GETUPVAL                         R9 2
       77 GETTABLEKS                       R9 R9 K21 ["FEATURE_PERMISSIONS"]
       79 SETLIST                          R3 R6 4 [1]
       81 LOADNIL                          R4
       82 LOADNIL                          R5
       83 FORGPREP                         R3
       84 MOVE                             R8 R7
       85 LOADNIL                          R9
       86 LOADNIL                          R10
       87 FORGPREP                         R8
       88 GETUPVAL                         R13 0
       89 GETTABLEKS                       R13 R13 K22 ["rowKeys"]
       91 MOVE                             R14 R12
       92 CALL                             R13 1 3
       93 FORGPREP                         R13
       94 GETTABLE                         R18 R1 R17
       95 JUMPIF                           R18 ; [+4]
       96 GETTABLEKS                       R18 R2 K3 ["available"]
       98 LOADB                            R19 1
       99 SETTABLE                         R19 R18 R17
      100 FORGLOOP                         R13 2 ; [-7]
      102 GETUPVAL                         R13 2
      103 GETTABLEKS                       R13 R13 K23 ["LEVELS"]
      105 LOADNIL                          R14
      106 LOADNIL                          R15
      107 FORGPREP                         R13
      108 GETUPVAL                         R18 3
      109 MOVE                             R19 R17
      110 MOVE                             R20 R12
      111 CALL                             R18 2 3
      112 FORGPREP                         R18
      113 GETUPVAL                         R23 0
      114 GETTABLEKS                       R23 R23 K1 ["keyOf"]
      116 MOVE                             R24 R22
      117 CALL                             R23 1 1
      118 GETTABLEKS                       R25 R2 K3 ["available"]
      120 GETTABLE                         R24 R25 R23
      121 JUMPIFNOT                        R24 ; [+5]
      122 GETTABLEKS                       R25 R2 K4 ["presets"]
      124 GETTABLE                         R24 R25 R17
      125 LOADB                            R25 1
      126 SETTABLE                         R25 R24 R23
      127 FORGLOOP                         R18 2 ; [-15]
      129 FORGLOOP                         R13 2 ; [-22]
      131 FORGLOOP                         R8 2 ; [-44]
      133 FORGLOOP                         R3 2 ; [-50]
      135 NEWTABLE                         R3 0 0
      137 GETTABLEKS                       R4 R2 K3 ["available"]
      139 LOADNIL                          R5
      140 LOADNIL                          R6
      141 FORGPREP                         R4
      142 DUPTABLE                         R11 K25 [{"key"}]
      143 SETTABLEKS                       R7 R11 K24 ["key"]
      145 FASTCALL2                        TABLE_INSERT R3 R11 ; [+4]
      147 MOVE                             R10 R3
      148 GETIMPORT                        R9 K27 [table.insert]
      150 CALL                             R9 2 0
      151 FORGLOOP                         R4 1 ; [-10]
      153 GETUPVAL                         R4 0
      154 GETTABLEKS                       R4 R4 K28 ["uncataloguedItems"]
      156 MOVE                             R5 R3
      157 CALL                             R4 1 3
      158 FORGPREP                         R4
      159 GETTABLEKS                       R10 R2 K8 ["universe"]
      161 FASTCALL2                        TABLE_INSERT R10 R8 ; [+4]
      163 MOVE                             R11 R8
      164 GETIMPORT                        R9 K27 [table.insert]
      166 CALL                             R9 2 0
      167 FORGLOOP                         R4 2 ; [-9]
      169 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["SharedFlags"]
       13 GETTABLEKS                       R2 R2 K8 ["getEngineFeatureStudioAssistantPermissionsForFeatures"]
       15 CALL                             R1 1 1
       16 CALL                             R1 0 1
       17 GETIMPORT                        R2 K5 [require]
       19 GETIMPORT                        R3 K1 [script]
       21 GETTABLEKS                       R3 R3 K9 ["Parent"]
       23 GETTABLEKS                       R3 R3 K10 ["PermissionCatalog"]
       25 CALL                             R2 1 1
       26 GETIMPORT                        R3 K5 [require]
       28 GETIMPORT                        R4 K1 [script]
       30 GETTABLEKS                       R4 R4 K9 ["Parent"]
       32 GETTABLEKS                       R4 R4 K11 ["PermissionKeys"]
       34 CALL                             R3 1 1
       35 GETIMPORT                        R4 K5 [require]
       37 GETIMPORT                        R5 K1 [script]
       39 GETTABLEKS                       R5 R5 K9 ["Parent"]
       41 GETTABLEKS                       R5 R5 K12 ["PermissionsDraft"]
       43 CALL                             R4 1 1
       44 NEWTABLE                         R5 16 0
       46 LOADB                            R6 1
       47 SETTABLEKS                       R6 R5 K13 ["ad.billing:read"]
       49 LOADB                            R6 1
       50 SETTABLEKS                       R6 R5 K14 ["ad.campaign:write"]
       52 LOADB                            R6 1
       53 SETTABLEKS                       R6 R5 K15 ["asset-permissions:write"]
       55 LOADB                            R6 1
       56 SETTABLEKS                       R6 R5 K16 ["creator-store-product:write"]
       58 LOADB                            R6 1
       59 SETTABLEKS                       R6 R5 K17 ["universe:write"]
       61 LOADB                            R6 1
       62 SETTABLEKS                       R6 R5 K18 ["universe-places:write"]
       64 LOADB                            R6 1
       65 SETTABLEKS                       R6 R5 K19 ["user.user-notification:write"]
       67 LOADB                            R6 1
       68 SETTABLEKS                       R6 R5 K20 ["developer-product:write"]
       70 LOADB                            R6 1
       71 SETTABLEKS                       R6 R5 K21 ["game-pass:write"]
       73 LOADB                            R6 1
       74 SETTABLEKS                       R6 R5 K22 ["universe.user-restriction:write"]
       76 LOADB                            R6 1
       77 SETTABLEKS                       R6 R5 K23 ["universe.secret:write"]
       79 LOADB                            R6 1
       80 SETTABLEKS                       R6 R5 K24 ["universe.place.luau-execution-session:write"]
       82 GETTABLEKS                       R6 R2 K25 ["PLUGIN_AUTHORING_FEATURE_PERMISSION"]
       84 LOADB                            R7 1
       85 SETTABLE                         R7 R5 R6
       86 DUPCLOSURE                       R6 K26 [PROTO_0]
       87 CAPTURE                          VAL R5
       88 DUPCLOSURE                       R7 K27 [PROTO_1]
       89 CAPTURE                          VAL R5
       90 CAPTURE                          VAL R2
       91 DUPCLOSURE                       R8 K28 [PROTO_2]
       92 CAPTURE                          VAL R3
       93 CAPTURE                          VAL R1
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R7
       96 RETURN                           R8 1
