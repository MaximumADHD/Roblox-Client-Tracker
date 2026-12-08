PROTO_0:
        0 GETIMPORT                        R3 K2 [string.lower]
        2 GETTABLEKS                       R4 R0 K3 ["RealPath"]
        4 CALL                             R3 1 1
        5 GETIMPORT                        R4 K2 [string.lower]
        7 GETTABLEKS                       R5 R1 K3 ["RealPath"]
        9 CALL                             R4 1 1
       10 JUMPIFLT                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R1 K0 ["grants"]
        4 LOADNIL                          R4
        5 LOADNIL                          R5
        6 FORGPREP                         R3
        7 GETTABLEKS                       R9 R7 K1 ["AssetId"]
        9 FASTCALL1                        TONUMBER R9 ; [+2]
       10 GETIMPORT                        R8 K3 [tonumber]
       12 CALL                             R8 1 1
       13 LOADNIL                          R9
       14 GETUPVAL                         R10 0
       15 GETTABLEKS                       R10 R10 K4 ["LOCAL_PLUGIN_ASSET_ID"]
       17 JUMPIFNOTEQ                      R8 R10 ; [+4]
       19 GETTABLEKS                       R9 R7 K5 ["PluginId"]
       21 JUMP                             ; [+13]
       22 LOADK                            R12 K6 ["Expected a numeric asset ID for plugin %*"]
       23 GETTABLEKS                       R14 R7 K5 ["PluginId"]
       25 NAMECALL                         R12 R12 K7 ["format"]
       27 CALL                             R12 2 1
       28 FASTCALL2                        ASSERT R8 R12 ; [+4]
       30 MOVE                             R11 R8
       31 GETIMPORT                        R10 K9 [assert]
       33 CALL                             R10 2 0
       34 MOVE                             R9 R8
       35 GETTABLE                         R10 R2 R9
       36 JUMPIF                           R10 ; [+2]
       37 NEWTABLE                         R10 0 0
       39 SETTABLE                         R10 R2 R9
       40 GETTABLE                         R11 R2 R9
       41 FASTCALL2                        TABLE_INSERT R11 R7 ; [+4]
       43 MOVE                             R12 R7
       44 GETIMPORT                        R10 K12 [table.insert]
       46 CALL                             R10 2 0
       47 FORGLOOP                         R3 2 ; [-41]
       49 MOVE                             R3 R2
       50 LOADNIL                          R4
       51 LOADNIL                          R5
       52 FORGPREP                         R3
       53 GETIMPORT                        R8 K14 [table.sort]
       55 MOVE                             R9 R7
       56 DUPCLOSURE                       R10 K15 [PROTO_0]
       57 CALL                             R8 2 0
       58 FORGLOOP                         R3 2 ; [-6]
       60 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Rodux"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Actions"]
       22 GETTABLEKS                       R3 R3 K9 ["SetAllFileAccessGrants"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K7 ["Src"]
       29 GETTABLEKS                       R4 R4 K10 ["Util"]
       31 GETTABLEKS                       R4 R4 K11 ["Constants"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K4 [require]
       36 GETTABLEKS                       R5 R0 K7 ["Src"]
       38 GETTABLEKS                       R5 R5 K10 ["Util"]
       40 GETTABLEKS                       R5 R5 K12 ["Types"]
       42 CALL                             R4 1 1
       43 GETTABLEKS                       R5 R1 K13 ["createReducer"]
       45 NEWTABLE                         R6 0 0
       47 DUPTABLE                         R7 K14 [{"SetAllFileAccessGrants"}]
       48 DUPCLOSURE                       R8 K15 [PROTO_1]
       49 CAPTURE                          VAL R3
       50 SETTABLEKS                       R8 R7 K9 ["SetAllFileAccessGrants"]
       52 CALL                             R5 2 -1
       53 RETURN                           R5 -1
