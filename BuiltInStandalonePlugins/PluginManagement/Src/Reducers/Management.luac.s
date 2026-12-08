PROTO_0:
        0 NEWTABLE                         R3 0 0
        2 GETIMPORT                        R4 K1 [pairs]
        4 GETTABLEKS                       R5 R0 K2 ["plugins"]
        6 CALL                             R4 1 3
        7 FORGPREP_NEXT                    R4
        8 JUMPIFNOTEQ                      R7 R1 ; [+10]
       10 GETUPVAL                         R9 0
       11 GETTABLEKS                       R9 R9 K3 ["Dictionary"]
       13 GETTABLEKS                       R9 R9 K4 ["join"]
       15 MOVE                             R10 R8
       16 MOVE                             R11 R2
       17 CALL                             R9 2 1
       18 SETTABLE                         R9 R3 R7
       19 FORGLOOP                         R4 2 ; [-12]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K3 ["Dictionary"]
       24 GETTABLEKS                       R4 R4 K4 ["join"]
       26 MOVE                             R5 R0
       27 DUPTABLE                         R6 K5 [{"plugins"}]
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K3 ["Dictionary"]
       31 GETTABLEKS                       R7 R7 K4 ["join"]
       33 GETTABLEKS                       R8 R0 K2 ["plugins"]
       35 MOVE                             R9 R3
       36 CALL                             R7 2 1
       37 SETTABLEKS                       R7 R6 K2 ["plugins"]
       39 CALL                             R4 2 -1
       40 RETURN                           R4 -1

PROTO_1:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 MOVE                             R3 R1
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 GETUPVAL                         R8 0
        9 GETTABLEKS                       R8 R8 K3 ["Dictionary"]
       11 GETTABLEKS                       R8 R8 K4 ["join"]
       13 GETTABLE                         R9 R2 R6
       14 JUMPIF                           R9 ; [+2]
       15 NEWTABLE                         R9 0 0
       17 MOVE                             R10 R7
       18 CALL                             R8 2 1
       19 SETTABLE                         R8 R2 R6
       20 FORGLOOP                         R3 2 ; [-13]
       22 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        3 GETTABLEKS                       R2 R2 K1 ["join"]
        5 MOVE                             R3 R0
        6 DUPTABLE                         R4 K3 [{"plugins"}]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K4 ["None"]
       10 SETTABLEKS                       R5 R4 K2 ["plugins"]
       12 CALL                             R2 2 -1
       13 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        3 GETTABLEKS                       R2 R2 K1 ["join"]
        5 MOVE                             R3 R0
        6 DUPTABLE                         R4 K3 [{"plugins"}]
        7 GETUPVAL                         R5 0
        8 GETTABLEKS                       R5 R5 K0 ["Dictionary"]
       10 GETTABLEKS                       R5 R5 K1 ["join"]
       12 GETTABLEKS                       R6 R0 K2 ["plugins"]
       14 JUMPIF                           R6 ; [+2]
       15 NEWTABLE                         R6 0 0
       17 NEWTABLE                         R7 1 0
       19 GETTABLEKS                       R8 R1 K4 ["pluginId"]
       21 GETUPVAL                         R9 0
       22 GETTABLEKS                       R9 R9 K5 ["None"]
       24 SETTABLE                         R9 R7 R8
       25 CALL                             R5 2 1
       26 SETTABLEKS                       R5 R4 K2 ["plugins"]
       28 CALL                             R2 2 -1
       29 RETURN                           R2 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        3 GETTABLEKS                       R2 R2 K1 ["join"]
        5 MOVE                             R3 R0
        6 DUPTABLE                         R4 K3 [{"plugins"}]
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R6 R0 K2 ["plugins"]
       10 JUMPIF                           R6 ; [+2]
       11 NEWTABLE                         R6 0 0
       13 GETTABLEKS                       R7 R1 K4 ["pluginData"]
       15 CALL                             R5 2 1
       16 SETTABLEKS                       R5 R4 K2 ["plugins"]
       18 CALL                             R2 2 -1
       19 RETURN                           R2 -1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["Dictionary"]
        7 GETTABLEKS                       R2 R2 K1 ["join"]
        9 MOVE                             R3 R0
       10 DUPTABLE                         R4 K3 [{"localPlugins"}]
       11 GETTABLEKS                       R5 R1 K4 ["pluginData"]
       13 SETTABLEKS                       R5 R4 K2 ["localPlugins"]
       15 CALL                             R2 2 -1
       16 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETTABLEKS                       R4 R1 K0 ["assetId"]
        4 DUPTABLE                         R5 K2 [{"enabled"}]
        5 GETTABLEKS                       R6 R1 K1 ["enabled"]
        7 SETTABLEKS                       R6 R5 K1 ["enabled"]
        9 CALL                             R2 3 -1
       10 RETURN                           R2 -1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETTABLEKS                       R4 R1 K0 ["assetId"]
        4 DUPTABLE                         R5 K2 [{"status"}]
        5 GETTABLEKS                       R6 R1 K1 ["status"]
        7 JUMPIF                           R6 ; [+3]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K3 ["None"]
       11 SETTABLEKS                       R6 R5 K1 ["status"]
       13 CALL                             R2 3 -1
       14 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PluginManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Cryo"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Rodux"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Flags"]
       27 GETTABLEKS                       R4 R4 K11 ["getFFlagVirtualFileSystem"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Actions"]
       36 GETTABLEKS                       R5 R5 K13 ["ClearAllPluginData"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K12 ["Actions"]
       45 GETTABLEKS                       R6 R6 K14 ["RemovePluginData"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K9 ["Src"]
       52 GETTABLEKS                       R7 R7 K12 ["Actions"]
       54 GETTABLEKS                       R7 R7 K15 ["SetLoadedPluginData"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K9 ["Src"]
       61 GETTABLEKS                       R8 R8 K12 ["Actions"]
       63 GETTABLEKS                       R8 R8 K16 ["SetPluginEnabledState"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K9 ["Src"]
       70 GETTABLEKS                       R9 R9 K12 ["Actions"]
       72 GETTABLEKS                       R9 R9 K17 ["SetPluginUpdateStatus"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K9 ["Src"]
       79 GETTABLEKS                       R10 R10 K18 ["Util"]
       81 GETTABLEKS                       R10 R10 K19 ["Types"]
       83 CALL                             R9 1 1
       84 DUPCLOSURE                       R10 K20 [PROTO_0]
       85 CAPTURE                          VAL R1
       86 DUPCLOSURE                       R11 K21 [PROTO_1]
       87 CAPTURE                          VAL R1
       88 GETTABLEKS                       R12 R2 K22 ["createReducer"]
       90 DUPTABLE                         R13 K26 [{["plugins"] = , ["localPlugins"] = }]
       91 DUPTABLE                         R14 K28 [{"ClearAllPluginData", "RemovePluginData", "SetLoadedPluginData", "SetLoadedLocalPluginData", "SetPluginEnabledState", "SetPluginUpdateStatus"}]
       92 DUPCLOSURE                       R15 K29 [PROTO_2]
       93 CAPTURE                          VAL R1
       94 SETTABLEKS                       R15 R14 K13 ["ClearAllPluginData"]
       96 DUPCLOSURE                       R15 K30 [PROTO_3]
       97 CAPTURE                          VAL R1
       98 SETTABLEKS                       R15 R14 K14 ["RemovePluginData"]
      100 DUPCLOSURE                       R15 K31 [PROTO_4]
      101 CAPTURE                          VAL R1
      102 CAPTURE                          VAL R11
      103 SETTABLEKS                       R15 R14 K15 ["SetLoadedPluginData"]
      105 DUPCLOSURE                       R15 K32 [PROTO_5]
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R1
      108 SETTABLEKS                       R15 R14 K27 ["SetLoadedLocalPluginData"]
      110 DUPCLOSURE                       R15 K33 [PROTO_6]
      111 CAPTURE                          VAL R10
      112 SETTABLEKS                       R15 R14 K16 ["SetPluginEnabledState"]
      114 DUPCLOSURE                       R15 K34 [PROTO_7]
      115 CAPTURE                          VAL R10
      116 CAPTURE                          VAL R1
      117 SETTABLEKS                       R15 R14 K17 ["SetPluginUpdateStatus"]
      119 CALL                             R12 2 -1
      120 RETURN                           R12 -1
