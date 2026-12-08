PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["_onInstalledPluginsChanged"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R5 K9 [{[1], ["_pluginManagementService"], ["_permissionsService"], ["_marketplaceService"], ["_pluginPolicyService"], ["_installedPluginData"] = "{}", ["_installedPlugins"], ["_installedPluginIds"]}]
        1 SETTABLEKS                       R0 R5 K0 ["_studioService"]
        3 SETTABLEKS                       R1 R5 K1 ["_pluginManagementService"]
        5 SETTABLEKS                       R2 R5 K2 ["_permissionsService"]
        7 SETTABLEKS                       R3 R5 K3 ["_marketplaceService"]
        9 SETTABLEKS                       R4 R5 K4 ["_pluginPolicyService"]
       11 NEWTABLE                         R6 0 0
       13 SETTABLEKS                       R6 R5 K7 ["_installedPlugins"]
       15 NEWTABLE                         R6 0 0
       17 SETTABLEKS                       R6 R5 K8 ["_installedPluginIds"]
       19 GETTABLEKS                       R6 R5 K0 ["_studioService"]
       21 GETTABLEKS                       R6 R6 K10 ["OnPluginInstalledFromToolbox"]
       23 SETTABLEKS                       R6 R5 K10 ["OnPluginInstalledFromToolbox"]
       25 GETUPVAL                         R6 0
       26 CALL                             R6 0 1
       27 JUMPIFNOT                        R6 ; [+6]
       28 GETTABLEKS                       R6 R5 K2 ["_permissionsService"]
       30 GETTABLEKS                       R6 R6 K11 ["PermissionsChanged"]
       32 SETTABLEKS                       R6 R5 K11 ["PermissionsChanged"]
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K12 ["new"]
       37 CALL                             R6 0 1
       38 SETTABLEKS                       R6 R5 K13 ["InstalledPluginsChanged"]
       40 GETUPVAL                         R8 2
       41 FASTCALL2                        SETMETATABLE R5 R8 ; [+4]
       43 MOVE                             R7 R5
       44 GETIMPORT                        R6 K15 [setmetatable]
       46 CALL                             R6 2 1
       47 MOVE                             R5 R6
       48 GETTABLEKS                       R6 R5 K0 ["_studioService"]
       50 LOADK                            R8 K16 ["InstalledPluginData"]
       51 NAMECALL                         R6 R6 K17 ["GetPropertyChangedSignal"]
       53 CALL                             R6 2 1
       54 NEWCLOSURE                       R8 P0
       55 CAPTURE                          REF R5
       56 NAMECALL                         R6 R6 K18 ["Connect"]
       58 CALL                             R6 2 1
       59 SETTABLEKS                       R6 R5 K19 ["_installedPluginDataChangedConnection"]
       61 NAMECALL                         R6 R5 K20 ["_onInstalledPluginsChanged"]
       63 CALL                             R6 1 0
       64 CLOSEUPVALS                      R5
       65 RETURN                           R5 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["_installedPluginDataChangedConnection"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["_installedPluginDataChangedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["_installedPluginDataChangedConnection"]
       11 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["_installedPlugins"]
        2 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["_installedPluginIds"]
        2 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["_studioService"]
        2 GETTABLEKS                       R1 R1 K1 ["InstalledPluginData"]
        4 SETTABLEKS                       R1 R0 K2 ["_installedPluginData"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R3 R0 K2 ["_installedPluginData"]
        9 NAMECALL                         R1 R1 K3 ["JSONDecode"]
       11 CALL                             R1 2 1
       12 NEWTABLE                         R2 0 0
       14 NEWTABLE                         R3 0 0
       16 MOVE                             R4 R1
       17 LOADNIL                          R5
       18 LOADNIL                          R6
       19 FORGPREP                         R4
       20 FASTCALL1                        TONUMBER R7 ; [+3]
       21 MOVE                             R10 R7
       22 GETIMPORT                        R9 K5 [tonumber]
       24 CALL                             R9 1 1
       25 LOADK                            R12 K6 ["PluginManagement received invalid plugin id %*"]
       26 MOVE                             R14 R7
       27 NAMECALL                         R12 R12 K7 ["format"]
       29 CALL                             R12 2 1
       30 FASTCALL2                        ASSERT R9 R12 ; [+4]
       32 MOVE                             R11 R9
       33 GETIMPORT                        R10 K9 [assert]
       35 CALL                             R10 2 0
       36 NEWTABLE                         R10 8 0
       38 SETTABLEKS                       R9 R10 K10 ["assetId"]
       40 GETTABLEKS                       R11 R8 K11 ["Enabled"]
       42 SETTABLEKS                       R11 R10 K12 ["enabled"]
       44 GETTABLEKS                       R11 R8 K13 ["AssetVersion"]
       46 SETTABLEKS                       R11 R10 K14 ["installedVersion"]
       48 GETTABLEKS                       R11 R8 K15 ["Moderated"]
       50 SETTABLEKS                       R11 R10 K16 ["isModerated"]
       52 GETTABLEKS                       R11 R8 K17 ["AutoUpdate"]
       54 SETTABLEKS                       R11 R10 K18 ["autoUpdateEnabled"]
       56 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
       58 MOVE                             R12 R2
       59 MOVE                             R13 R10
       60 GETIMPORT                        R11 K21 [table.insert]
       62 CALL                             R11 2 0
       63 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       65 MOVE                             R12 R3
       66 MOVE                             R13 R9
       67 GETIMPORT                        R11 K21 [table.insert]
       69 CALL                             R11 2 0
       70 FORGLOOP                         R4 2 ; [-51]
       72 SETTABLEKS                       R2 R0 K22 ["_installedPlugins"]
       74 SETTABLEKS                       R3 R0 K23 ["_installedPluginIds"]
       76 GETTABLEKS                       R4 R0 K24 ["InstalledPluginsChanged"]
       78 NAMECALL                         R4 R4 K25 ["Fire"]
       80 CALL                             R4 1 0
       81 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R3 R0 K0 ["_studioService"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["TryInstallPlugin"]
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["_studioService"]
        2 MOVE                             R4 R1
        3 NAMECALL                         R2 R2 K1 ["UninstallPlugin"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["_studioService"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["IsPluginUpToDate"]
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1

PROTO_9:
        0 GETTABLEKS                       R3 R0 K0 ["_studioService"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["SetPluginEnabled"]
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1

PROTO_10:
        0 GETTABLEKS                       R3 R0 K0 ["_pluginManagementService"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["SetAutoUpdate"]
        6 CALL                             R3 3 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R2 R0 K0 ["_studioService"]
        2 MOVE                             R4 R1
        3 NAMECALL                         R2 R2 K1 ["OpenInBrowser_DONOTUSE"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["_permissionsService"]
        2 MOVE                             R4 R1
        3 NAMECALL                         R2 R2 K1 ["GetPermissions"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_13:
        0 GETTABLEKS                       R3 R0 K0 ["_permissionsService"]
        2 MOVE                             R5 R1
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R3 K1 ["SetPermissions"]
        6 CALL                             R3 3 -1
        7 RETURN                           R3 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+3]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1
        6 GETTABLEKS                       R1 R0 K0 ["_permissionsService"]
        8 NAMECALL                         R1 R1 K1 ["GetFileAccessGrantsAsync"]
       10 CALL                             R1 1 -1
       11 RETURN                           R1 -1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIF                           R3 ; [+2]
        3 LOADB                            R3 0
        4 RETURN                           R3 1
        5 GETTABLEKS                       R3 R0 K0 ["_permissionsService"]
        7 MOVE                             R5 R1
        8 MOVE                             R6 R2
        9 NAMECALL                         R3 R3 K1 ["RemoveFileAccessGrantAsync"]
       11 CALL                             R3 3 -1
       12 RETURN                           R3 -1

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["_marketplaceService"]
        2 MOVE                             R4 R1
        3 NAMECALL                         R2 R2 K1 ["GetProductInfoAsync"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

PROTO_17:
        0 GETTABLEKS                       R2 R0 K0 ["_pluginPolicyService"]
        2 MOVE                             R4 R1
        3 NAMECALL                         R2 R2 K1 ["GetPluginPolicy"]
        5 CALL                             R2 2 -1
        6 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K1 [script]
       11 LOADK                            R3 K3 ["PluginManagement"]
       12 NAMECALL                         R1 R1 K4 ["FindFirstAncestor"]
       14 CALL                             R1 2 1
       15 GETIMPORT                        R2 K6 [require]
       17 GETTABLEKS                       R3 R0 K7 ["Packages"]
       19 GETTABLEKS                       R3 R3 K8 ["Signal"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K6 [require]
       24 GETTABLEKS                       R4 R0 K7 ["Packages"]
       26 GETTABLEKS                       R4 R4 K9 ["Framework"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R3 K10 ["ContextServices"]
       31 GETTABLEKS                       R4 R4 K11 ["ContextItem"]
       33 GETIMPORT                        R5 K6 [require]
       35 GETTABLEKS                       R6 R0 K12 ["Src"]
       37 GETTABLEKS                       R6 R6 K13 ["Util"]
       39 GETTABLEKS                       R6 R6 K14 ["Types"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K6 [require]
       44 GETTABLEKS                       R7 R1 K12 ["Src"]
       46 GETTABLEKS                       R7 R7 K15 ["Flags"]
       48 GETTABLEKS                       R7 R7 K16 ["getFFlagVirtualFileSystem"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K18 [game]
       53 LOADK                            R9 K19 ["HttpService"]
       54 NAMECALL                         R7 R7 K20 ["GetService"]
       56 CALL                             R7 2 1
       57 LOADK                            R10 K21 ["PluginManagementApi"]
       58 NAMECALL                         R8 R4 K22 ["extend"]
       60 CALL                             R8 2 1
       61 DUPCLOSURE                       R9 K23 [PROTO_1]
       62 CAPTURE                          VAL R6
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R8
       65 SETTABLEKS                       R9 R8 K24 ["new"]
       67 DUPCLOSURE                       R9 K25 [PROTO_2]
       68 SETTABLEKS                       R9 R8 K26 ["Destroy"]
       70 DUPCLOSURE                       R9 K27 [PROTO_3]
       71 SETTABLEKS                       R9 R8 K28 ["GetInstalledPlugins"]
       73 DUPCLOSURE                       R9 K29 [PROTO_4]
       74 SETTABLEKS                       R9 R8 K30 ["GetInstalledPluginIds"]
       76 DUPCLOSURE                       R9 K31 [PROTO_5]
       77 CAPTURE                          VAL R7
       78 SETTABLEKS                       R9 R8 K32 ["_onInstalledPluginsChanged"]
       80 DUPCLOSURE                       R9 K33 [PROTO_6]
       81 SETTABLEKS                       R9 R8 K34 ["TryInstallPlugin"]
       83 DUPCLOSURE                       R9 K35 [PROTO_7]
       84 SETTABLEKS                       R9 R8 K36 ["UninstallPlugin"]
       86 DUPCLOSURE                       R9 K37 [PROTO_8]
       87 SETTABLEKS                       R9 R8 K38 ["IsPluginUpToDate"]
       89 DUPCLOSURE                       R9 K39 [PROTO_9]
       90 SETTABLEKS                       R9 R8 K40 ["SetPluginEnabled"]
       92 DUPCLOSURE                       R9 K41 [PROTO_10]
       93 SETTABLEKS                       R9 R8 K42 ["SetAutoUpdate"]
       95 DUPCLOSURE                       R9 K43 [PROTO_11]
       96 SETTABLEKS                       R9 R8 K44 ["OpenInBrowser_DONOTUSE"]
       98 DUPCLOSURE                       R9 K45 [PROTO_12]
       99 SETTABLEKS                       R9 R8 K46 ["GetPermissions"]
      101 DUPCLOSURE                       R9 K47 [PROTO_13]
      102 SETTABLEKS                       R9 R8 K48 ["SetPermissions"]
      104 DUPCLOSURE                       R9 K49 [PROTO_14]
      105 CAPTURE                          VAL R6
      106 SETTABLEKS                       R9 R8 K50 ["GetFileAccessGrantsAsync"]
      108 DUPCLOSURE                       R9 K51 [PROTO_15]
      109 CAPTURE                          VAL R6
      110 SETTABLEKS                       R9 R8 K52 ["RemoveFileAccessGrantAsync"]
      112 DUPCLOSURE                       R9 K53 [PROTO_16]
      113 SETTABLEKS                       R9 R8 K54 ["GetProductInfoAsync"]
      115 DUPCLOSURE                       R9 K55 [PROTO_17]
      116 SETTABLEKS                       R9 R8 K56 ["GetPluginPolicy"]
      118 RETURN                           R8 1
