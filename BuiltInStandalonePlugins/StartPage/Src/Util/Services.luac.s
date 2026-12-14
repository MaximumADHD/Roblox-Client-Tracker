PROTO_0:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K8 [{"GetClientId", "GetSessionId"}]
       15 GETTABLEKS                       R6 R2 K9 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["GetClientId"]
       20 GETTABLEKS                       R6 R2 K9 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["GetSessionId"]
       25 CALL                             R3 2 -1
       26 RETURN                           R3 -1

PROTO_1:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K16 [{"ListAsync", "GetAsync", "CreateAsync", "MultiBindToActivatedAsync", "BindToActivatedAsync", "MultiBindToChangedAsync", "BindToChangedAsync", "ActivateAsync", "UpdateAsync", "IsContextManagedAsync"}]
       15 GETTABLEKS                       R6 R2 K17 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["ListAsync"]
       20 GETTABLEKS                       R6 R2 K17 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["GetAsync"]
       25 GETTABLEKS                       R6 R2 K17 ["fn"]
       27 CALL                             R6 0 1
       28 SETTABLEKS                       R6 R5 K8 ["CreateAsync"]
       30 GETTABLEKS                       R6 R2 K17 ["fn"]
       32 CALL                             R6 0 1
       33 SETTABLEKS                       R6 R5 K9 ["MultiBindToActivatedAsync"]
       35 GETTABLEKS                       R6 R2 K17 ["fn"]
       37 CALL                             R6 0 1
       38 SETTABLEKS                       R6 R5 K10 ["BindToActivatedAsync"]
       40 GETTABLEKS                       R6 R2 K17 ["fn"]
       42 CALL                             R6 0 1
       43 SETTABLEKS                       R6 R5 K11 ["MultiBindToChangedAsync"]
       45 GETTABLEKS                       R6 R2 K17 ["fn"]
       47 CALL                             R6 0 1
       48 SETTABLEKS                       R6 R5 K12 ["BindToChangedAsync"]
       50 GETTABLEKS                       R6 R2 K17 ["fn"]
       52 CALL                             R6 0 1
       53 SETTABLEKS                       R6 R5 K13 ["ActivateAsync"]
       55 GETTABLEKS                       R6 R2 K17 ["fn"]
       57 CALL                             R6 0 1
       58 SETTABLEKS                       R6 R5 K14 ["UpdateAsync"]
       60 GETTABLEKS                       R6 R2 K17 ["fn"]
       62 CALL                             R6 0 1
       63 SETTABLEKS                       R6 R5 K15 ["IsContextManagedAsync"]
       65 CALL                             R3 2 -1
       66 RETURN                           R3 -1

PROTO_2:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_3:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K16 [{"BindAsync", "CreateAsync", "DeleteAsync", "GetAsync", "ListAsync", "MultiBindAsync", "SetBoolAsync", "SetNumberAsync", "SetStringAsync", "UpdateAsync"}]
       15 GETTABLEKS                       R6 R2 K17 ["fn"]
       17 DUPCLOSURE                       R7 K18 [PROTO_2]
       18 CALL                             R6 1 1
       19 SETTABLEKS                       R6 R5 K6 ["BindAsync"]
       21 GETTABLEKS                       R6 R2 K17 ["fn"]
       23 CALL                             R6 0 1
       24 SETTABLEKS                       R6 R5 K7 ["CreateAsync"]
       26 GETTABLEKS                       R6 R2 K17 ["fn"]
       28 CALL                             R6 0 1
       29 SETTABLEKS                       R6 R5 K8 ["DeleteAsync"]
       31 GETTABLEKS                       R6 R2 K17 ["fn"]
       33 CALL                             R6 0 1
       34 SETTABLEKS                       R6 R5 K9 ["GetAsync"]
       36 GETTABLEKS                       R6 R2 K17 ["fn"]
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K10 ["ListAsync"]
       41 GETTABLEKS                       R6 R2 K17 ["fn"]
       43 CALL                             R6 0 1
       44 SETTABLEKS                       R6 R5 K11 ["MultiBindAsync"]
       46 GETTABLEKS                       R6 R2 K17 ["fn"]
       48 CALL                             R6 0 1
       49 SETTABLEKS                       R6 R5 K12 ["SetBoolAsync"]
       51 GETTABLEKS                       R6 R2 K17 ["fn"]
       53 CALL                             R6 0 1
       54 SETTABLEKS                       R6 R5 K13 ["SetNumberAsync"]
       56 GETTABLEKS                       R6 R2 K17 ["fn"]
       58 CALL                             R6 0 1
       59 SETTABLEKS                       R6 R5 K14 ["SetStringAsync"]
       61 GETTABLEKS                       R6 R2 K17 ["fn"]
       63 CALL                             R6 0 1
       64 SETTABLEKS                       R6 R5 K15 ["UpdateAsync"]
       66 CALL                             R3 2 -1
       67 RETURN                           R3 -1

PROTO_4:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K11 [{"CloseLoadingPageAsync", "OpenLoadingPageAsync", "SetStartPageFirstRenderTimeAsync", "GetStartPageFirstRenderTimeAsync", "GetLoginTimeAsync"}]
       15 GETTABLEKS                       R6 R2 K12 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["CloseLoadingPageAsync"]
       20 GETTABLEKS                       R6 R2 K12 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["OpenLoadingPageAsync"]
       25 GETTABLEKS                       R6 R2 K12 ["fn"]
       27 CALL                             R6 0 1
       28 SETTABLEKS                       R6 R5 K8 ["SetStartPageFirstRenderTimeAsync"]
       30 GETTABLEKS                       R6 R2 K12 ["fn"]
       32 CALL                             R6 0 1
       33 SETTABLEKS                       R6 R5 K9 ["GetStartPageFirstRenderTimeAsync"]
       35 GETTABLEKS                       R6 R2 K12 ["fn"]
       37 CALL                             R6 0 1
       38 SETTABLEKS                       R6 R5 K10 ["GetLoginTimeAsync"]
       40 CALL                             R3 2 -1
       41 RETURN                           R3 -1

PROTO_5:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K26 [{"GetAvailablePermissionsForUniverseAsync", "GetAcceptedPermissionsForUniverseAsync", "GetAllowedHttpDomainsForUniverseAsync", "GetSelectedPresetForUniverseAsync", "GetPresetPermissionsForUniverseAsync", "SavePermissionsForUniverseAsync", "GetAvailablePermissionsForDefaultAsync", "GetAcceptedPermissionsForDefaultAsync", "GetAllowedHttpDomainsForDefaultAsync", "GetSelectedPresetForDefaultAsync", "GetPresetPermissionsForDefaultAsync", "SavePermissionsForDefaultAsync", "GetAcceptedPermissionsForAccountAsync", "SavePermissionsForAccountAsync", "HasOwnPermissionsForUniverseAsync", "ResetPermissionsForUniverseAsync", "CanManageUniverseAsync", "GetAllowPermissionRequestsAsync", "SetAllowPermissionRequestsAsync", "PermissionsChanged"}]
       15 GETTABLEKS                       R6 R2 K27 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["GetAvailablePermissionsForUniverseAsync"]
       20 GETTABLEKS                       R6 R2 K27 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["GetAcceptedPermissionsForUniverseAsync"]
       25 GETTABLEKS                       R6 R2 K27 ["fn"]
       27 CALL                             R6 0 1
       28 SETTABLEKS                       R6 R5 K8 ["GetAllowedHttpDomainsForUniverseAsync"]
       30 GETTABLEKS                       R6 R2 K27 ["fn"]
       32 CALL                             R6 0 1
       33 SETTABLEKS                       R6 R5 K9 ["GetSelectedPresetForUniverseAsync"]
       35 GETTABLEKS                       R6 R2 K27 ["fn"]
       37 CALL                             R6 0 1
       38 SETTABLEKS                       R6 R5 K10 ["GetPresetPermissionsForUniverseAsync"]
       40 GETTABLEKS                       R6 R2 K27 ["fn"]
       42 CALL                             R6 0 1
       43 SETTABLEKS                       R6 R5 K11 ["SavePermissionsForUniverseAsync"]
       45 GETTABLEKS                       R6 R2 K27 ["fn"]
       47 CALL                             R6 0 1
       48 SETTABLEKS                       R6 R5 K12 ["GetAvailablePermissionsForDefaultAsync"]
       50 GETTABLEKS                       R6 R2 K27 ["fn"]
       52 CALL                             R6 0 1
       53 SETTABLEKS                       R6 R5 K13 ["GetAcceptedPermissionsForDefaultAsync"]
       55 GETTABLEKS                       R6 R2 K27 ["fn"]
       57 CALL                             R6 0 1
       58 SETTABLEKS                       R6 R5 K14 ["GetAllowedHttpDomainsForDefaultAsync"]
       60 GETTABLEKS                       R6 R2 K27 ["fn"]
       62 CALL                             R6 0 1
       63 SETTABLEKS                       R6 R5 K15 ["GetSelectedPresetForDefaultAsync"]
       65 GETTABLEKS                       R6 R2 K27 ["fn"]
       67 CALL                             R6 0 1
       68 SETTABLEKS                       R6 R5 K16 ["GetPresetPermissionsForDefaultAsync"]
       70 GETTABLEKS                       R6 R2 K27 ["fn"]
       72 CALL                             R6 0 1
       73 SETTABLEKS                       R6 R5 K17 ["SavePermissionsForDefaultAsync"]
       75 GETTABLEKS                       R6 R2 K27 ["fn"]
       77 CALL                             R6 0 1
       78 SETTABLEKS                       R6 R5 K18 ["GetAcceptedPermissionsForAccountAsync"]
       80 GETTABLEKS                       R6 R2 K27 ["fn"]
       82 CALL                             R6 0 1
       83 SETTABLEKS                       R6 R5 K19 ["SavePermissionsForAccountAsync"]
       85 GETTABLEKS                       R6 R2 K27 ["fn"]
       87 CALL                             R6 0 1
       88 SETTABLEKS                       R6 R5 K20 ["HasOwnPermissionsForUniverseAsync"]
       90 GETTABLEKS                       R6 R2 K27 ["fn"]
       92 CALL                             R6 0 1
       93 SETTABLEKS                       R6 R5 K21 ["ResetPermissionsForUniverseAsync"]
       95 GETTABLEKS                       R6 R2 K27 ["fn"]
       97 CALL                             R6 0 1
       98 SETTABLEKS                       R6 R5 K22 ["CanManageUniverseAsync"]
      100 GETTABLEKS                       R6 R2 K27 ["fn"]
      102 CALL                             R6 0 1
      103 SETTABLEKS                       R6 R5 K23 ["GetAllowPermissionRequestsAsync"]
      105 GETTABLEKS                       R6 R2 K27 ["fn"]
      107 CALL                             R6 0 1
      108 SETTABLEKS                       R6 R5 K24 ["SetAllowPermissionRequestsAsync"]
      110 GETUPVAL                         R6 2
      111 GETTABLEKS                       R6 R6 K28 ["new"]
      113 CALL                             R6 0 1
      114 SETTABLEKS                       R6 R5 K25 ["PermissionsChanged"]
      116 CALL                             R3 2 -1
      117 RETURN                           R3 -1

PROTO_6:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_7:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K12 [{"SetUpMCPServerAsync", "JsonEncodeAsync", "JsonDecodeAsync", "QuickConnectFileExistsAsync", "QuickConnectReadFileAsync", "QuickConnectModifyFileAsync"}]
       15 GETTABLEKS                       R6 R2 K13 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["SetUpMCPServerAsync"]
       20 GETTABLEKS                       R6 R2 K13 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["JsonEncodeAsync"]
       25 GETTABLEKS                       R6 R2 K13 ["fn"]
       27 CALL                             R6 0 1
       28 SETTABLEKS                       R6 R5 K8 ["JsonDecodeAsync"]
       30 GETTABLEKS                       R6 R2 K13 ["fn"]
       32 DUPCLOSURE                       R7 K14 [PROTO_6]
       33 CALL                             R6 1 1
       34 SETTABLEKS                       R6 R5 K9 ["QuickConnectFileExistsAsync"]
       36 GETTABLEKS                       R6 R2 K13 ["fn"]
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K10 ["QuickConnectReadFileAsync"]
       41 GETTABLEKS                       R6 R2 K13 ["fn"]
       43 CALL                             R6 0 1
       44 SETTABLEKS                       R6 R5 K11 ["QuickConnectModifyFileAsync"]
       46 CALL                             R3 2 -1
       47 RETURN                           R3 -1

PROTO_8:
        0 DUPTABLE                         R0 K7 [{[1] = False, ["defaultChannel"] = "", ["defaultLabel"] = "Default (production)", ["entries"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K6 ["entries"]
        5 RETURN                           R0 1

PROTO_9:
        0 LOADN                            R0 1
        1 RETURN                           R0 1

PROTO_10:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_12:
        0 SETUPVAL                         R1 0
        1 RETURN                           R0 0

PROTO_13:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 LOADB                            R3 0
       13 GETUPVAL                         R4 1
       14 MOVE                             R5 R0
       15 DUPTABLE                         R6 K28 [{"openLink", "openLocalFile", "openLocalFileInChannel", "getChannelSwitcherStateAsync", "openPlace", "getStartPageVersionForUser", "generateTempUrlInContentProvider", "getDaysSinceFirstUserLogin", "isTutorialBannerClosed", "setTutorialBannerClosed", "isTutorialPopupClosed", "setTutorialPopupClosed", "startTutorial", "removeAPIGameFromRegistry", "removeLocalFileFromRegistry", "getRecentAPIGamesFromRegistry", "getLocalGamesFromRegistry", "LocalGamesFromRegistryUpdatedSignal", "RecentApiGamesFromRegistryUpdatedSignal", "ImageImportedSignal", "shouldShowWinOSDeprecationWarning", "shouldShowMacOSDeprecationWarning"}]
       16 GETTABLEKS                       R7 R2 K29 ["fn"]
       18 CALL                             R7 0 1
       19 SETTABLEKS                       R7 R6 K6 ["openLink"]
       21 GETTABLEKS                       R7 R2 K29 ["fn"]
       23 CALL                             R7 0 1
       24 SETTABLEKS                       R7 R6 K7 ["openLocalFile"]
       26 GETTABLEKS                       R7 R2 K29 ["fn"]
       28 CALL                             R7 0 1
       29 SETTABLEKS                       R7 R6 K8 ["openLocalFileInChannel"]
       31 GETTABLEKS                       R7 R2 K29 ["fn"]
       33 DUPCLOSURE                       R8 K30 [PROTO_8]
       34 CALL                             R7 1 1
       35 SETTABLEKS                       R7 R6 K9 ["getChannelSwitcherStateAsync"]
       37 GETTABLEKS                       R7 R2 K29 ["fn"]
       39 CALL                             R7 0 1
       40 SETTABLEKS                       R7 R6 K10 ["openPlace"]
       42 GETTABLEKS                       R7 R2 K29 ["fn"]
       44 CALL                             R7 0 1
       45 SETTABLEKS                       R7 R6 K11 ["getStartPageVersionForUser"]
       47 GETTABLEKS                       R7 R2 K29 ["fn"]
       49 CALL                             R7 0 1
       50 SETTABLEKS                       R7 R6 K12 ["generateTempUrlInContentProvider"]
       52 GETTABLEKS                       R7 R2 K29 ["fn"]
       54 DUPCLOSURE                       R8 K31 [PROTO_9]
       55 CALL                             R7 1 1
       56 SETTABLEKS                       R7 R6 K13 ["getDaysSinceFirstUserLogin"]
       58 GETTABLEKS                       R7 R2 K29 ["fn"]
       60 DUPCLOSURE                       R8 K32 [PROTO_10]
       61 CALL                             R7 1 1
       62 SETTABLEKS                       R7 R6 K14 ["isTutorialBannerClosed"]
       64 GETTABLEKS                       R7 R2 K29 ["fn"]
       66 CALL                             R7 0 1
       67 SETTABLEKS                       R7 R6 K15 ["setTutorialBannerClosed"]
       69 GETTABLEKS                       R7 R2 K29 ["fn"]
       71 NEWCLOSURE                       R8 P3
       72 CAPTURE                          REF R3
       73 CALL                             R7 1 1
       74 SETTABLEKS                       R7 R6 K16 ["isTutorialPopupClosed"]
       76 GETTABLEKS                       R7 R2 K29 ["fn"]
       78 NEWCLOSURE                       R8 P4
       79 CAPTURE                          REF R3
       80 CALL                             R7 1 1
       81 SETTABLEKS                       R7 R6 K17 ["setTutorialPopupClosed"]
       83 GETTABLEKS                       R7 R2 K29 ["fn"]
       85 CALL                             R7 0 1
       86 SETTABLEKS                       R7 R6 K18 ["startTutorial"]
       88 GETTABLEKS                       R7 R2 K29 ["fn"]
       90 CALL                             R7 0 1
       91 SETTABLEKS                       R7 R6 K19 ["removeAPIGameFromRegistry"]
       93 GETTABLEKS                       R7 R2 K29 ["fn"]
       95 CALL                             R7 0 1
       96 SETTABLEKS                       R7 R6 K20 ["removeLocalFileFromRegistry"]
       98 GETTABLEKS                       R7 R2 K29 ["fn"]
      100 CALL                             R7 0 1
      101 SETTABLEKS                       R7 R6 K21 ["getRecentAPIGamesFromRegistry"]
      103 GETTABLEKS                       R7 R2 K29 ["fn"]
      105 CALL                             R7 0 1
      106 SETTABLEKS                       R7 R6 K22 ["getLocalGamesFromRegistry"]
      108 GETUPVAL                         R7 2
      109 GETTABLEKS                       R7 R7 K33 ["new"]
      111 CALL                             R7 0 1
      112 SETTABLEKS                       R7 R6 K23 ["LocalGamesFromRegistryUpdatedSignal"]
      114 GETUPVAL                         R7 2
      115 GETTABLEKS                       R7 R7 K33 ["new"]
      117 CALL                             R7 0 1
      118 SETTABLEKS                       R7 R6 K24 ["RecentApiGamesFromRegistryUpdatedSignal"]
      120 GETUPVAL                         R7 2
      121 GETTABLEKS                       R7 R7 K33 ["new"]
      123 CALL                             R7 0 1
      124 SETTABLEKS                       R7 R6 K25 ["ImageImportedSignal"]
      126 GETTABLEKS                       R7 R2 K29 ["fn"]
      128 CALL                             R7 0 1
      129 SETTABLEKS                       R7 R6 K26 ["shouldShowWinOSDeprecationWarning"]
      131 GETTABLEKS                       R7 R2 K29 ["fn"]
      133 CALL                             R7 0 1
      134 SETTABLEKS                       R7 R6 K27 ["shouldShowMacOSDeprecationWarning"]
      136 CALL                             R4 2 -1
      137 CLOSEUPVALS                      R3
      138 RETURN                           R4 -1

PROTO_14:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K7 [{"ShowDialogAsync"}]
       15 GETTABLEKS                       R6 R2 K8 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["ShowDialogAsync"]
       20 CALL                             R3 2 -1
       21 RETURN                           R3 -1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+2]
        2 LOADB                            R0 1
        3 RETURN                           R0 1
        4 LOADB                            R0 0
        5 RETURN                           R0 1

PROTO_16:
        0 GETIMPORT                        R2 K1 [require]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K2 ["Packages"]
        5 GETTABLEKS                       R3 R3 K3 ["Dev"]
        7 GETTABLEKS                       R3 R3 K4 ["JestGlobals"]
        9 CALL                             R2 1 1
       10 GETTABLEKS                       R3 R2 K5 ["jest"]
       12 GETUPVAL                         R4 1
       13 MOVE                             R5 R0
       14 DUPTABLE                         R6 K11 [{"GetUserId", "HasInternalPermission", "CopyToClipboard", "PromptAccessDirectoryAsync", "PromptAccessFilesAsync"}]
       15 GETTABLEKS                       R7 R3 K12 ["fn"]
       17 CALL                             R7 0 1
       18 SETTABLEKS                       R7 R6 K6 ["GetUserId"]
       20 GETTABLEKS                       R7 R3 K12 ["fn"]
       22 NEWCLOSURE                       R8 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R7 1 1
       25 SETTABLEKS                       R7 R6 K7 ["HasInternalPermission"]
       27 GETTABLEKS                       R7 R3 K12 ["fn"]
       29 CALL                             R7 0 1
       30 SETTABLEKS                       R7 R6 K8 ["CopyToClipboard"]
       32 GETTABLEKS                       R7 R3 K12 ["fn"]
       34 CALL                             R7 0 1
       35 SETTABLEKS                       R7 R6 K9 ["PromptAccessDirectoryAsync"]
       37 GETTABLEKS                       R7 R3 K12 ["fn"]
       39 CALL                             R7 0 1
       40 SETTABLEKS                       R7 R6 K10 ["PromptAccessFilesAsync"]
       42 CALL                             R4 2 -1
       43 RETURN                           R4 -1

PROTO_17:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_18:
        0 LOADB                            R0 1
        1 RETURN                           R0 1

PROTO_19:
        0 GETIMPORT                        R1 K1 [require]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K2 ["Packages"]
        5 GETTABLEKS                       R2 R2 K3 ["Dev"]
        7 GETTABLEKS                       R2 R2 K4 ["JestGlobals"]
        9 CALL                             R1 1 1
       10 GETTABLEKS                       R2 R1 K5 ["jest"]
       12 GETUPVAL                         R3 1
       13 MOVE                             R4 R0
       14 DUPTABLE                         R5 K9 [{"GetAgentFileAccessGrantsAsync", "RemoveFileAccessGrantAsync", "PermissionsChanged"}]
       15 GETTABLEKS                       R6 R2 K10 ["fn"]
       17 DUPCLOSURE                       R7 K11 [PROTO_17]
       18 CALL                             R6 1 1
       19 SETTABLEKS                       R6 R5 K6 ["GetAgentFileAccessGrantsAsync"]
       21 GETTABLEKS                       R6 R2 K10 ["fn"]
       23 DUPCLOSURE                       R7 K12 [PROTO_18]
       24 CALL                             R6 1 1
       25 SETTABLEKS                       R6 R5 K7 ["RemoveFileAccessGrantAsync"]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K13 ["new"]
       30 CALL                             R6 0 1
       31 SETTABLEKS                       R6 R5 K8 ["PermissionsChanged"]
       33 CALL                             R3 2 -1
       34 RETURN                           R3 -1

PROTO_20:
        0 LOADN                            R1 -1
        1 RETURN                           R1 1

PROTO_21:
        0 LOADB                            R1 0
        1 RETURN                           R1 1

PROTO_22:
        0 RETURN                           R0 0

PROTO_23:
        0 JUMPIFNOT                        R1 ; [+2]
        1 LOADB                            R2 1
        2 JUMP                             ; [+1]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R0 K0 ["IsLoggedIn"]
        6 RETURN                           R0 0

PROTO_24:
        0 NEWTABLE                         R1 0 0
        2 DUPTABLE                         R2 K1 [{"__index"}]
        3 GETUPVAL                         R3 0
        4 SETTABLEKS                       R3 R2 K0 ["__index"]
        6 FASTCALL2                        SETMETATABLE R1 R2 ; [+3]
        8 GETIMPORT                        R0 K3 [setmetatable]
       10 CALL                             R0 2 1
       11 RETURN                           R0 1

PROTO_25:
        0 RETURN                           R1 1

PROTO_26:
        0 GETTABLEKS                       R3 R0 K0 ["apis"]
        2 GETTABLEKS                       R4 R1 K1 ["Url"]
        4 GETTABLE                         R2 R3 R4
        5 JUMPIFNOT                        R2 ; [+28]
        6 GETTABLEKS                       R3 R0 K0 ["apis"]
        8 GETTABLEKS                       R4 R1 K1 ["Url"]
       10 GETTABLE                         R2 R3 R4
       11 FASTCALL1                        TYPEOF R2 ; [+3]
       12 MOVE                             R5 R2
       13 GETIMPORT                        R4 K3 [typeof]
       15 CALL                             R4 1 1
       16 JUMPIFNOTEQKS                    R4 K4 ["function"] ; [+6]
       18 MOVE                             R3 R2
       19 GETTABLEKS                       R4 R1 K5 ["Body"]
       21 CALL                             R3 1 1
       22 JUMP                             ; [+1]
       23 MOVE                             R3 R2
       24 GETUPVAL                         R4 0
       25 GETTABLEKS                       R4 R4 K6 ["resolve"]
       27 DUPTABLE                         R5 K9 [{"responseBody", "requestOptions"}]
       28 SETTABLEKS                       R3 R5 K7 ["responseBody"]
       30 SETTABLEKS                       R1 R5 K8 ["requestOptions"]
       32 CALL                             R4 1 -1
       33 RETURN                           R4 -1
       34 GETIMPORT                        R2 K11 [error]
       36 LOADK                            R3 K12 ["Unexpected url: %*"]
       37 GETTABLEKS                       R5 R1 K1 ["Url"]
       39 NAMECALL                         R3 R3 K13 ["format"]
       41 CALL                             R3 2 1
       42 CALL                             R2 1 0
       43 RETURN                           R0 0

PROTO_27:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "DELETE", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_28:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "GET", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_29:
        0 DUPTABLE                         R6 K5 [{[1], ["Method"] = "PATCH", ["Headers"], ["Body"]}]
        1 SETTABLEKS                       R1 R6 K0 ["Url"]
        3 SETTABLEKS                       R3 R6 K3 ["Headers"]
        5 SETTABLEKS                       R2 R6 K4 ["Body"]
        7 NAMECALL                         R4 R0 K6 ["request"]
        9 CALL                             R4 2 -1
       10 RETURN                           R4 -1

PROTO_30:
        0 DUPTABLE                         R6 K5 [{[1], ["Method"] = "POST", ["Headers"], ["Body"]}]
        1 SETTABLEKS                       R1 R6 K0 ["Url"]
        3 SETTABLEKS                       R3 R6 K3 ["Headers"]
        5 SETTABLEKS                       R2 R6 K4 ["Body"]
        7 NAMECALL                         R4 R0 K6 ["request"]
        9 CALL                             R4 2 -1
       10 RETURN                           R4 -1

PROTO_31:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "PUT", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_32:
        0 SETTABLEKS                       R1 R0 K0 ["apis"]
        2 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["RbxAnalyticsService"]
        4 CALL                             R3 1 0
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["ActionsBridge"]
        9 CALL                             R3 1 0
       10 GETUPVAL                         R3 3
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["SettingsBridge"]
       14 CALL                             R3 1 0
       15 GETUPVAL                         R3 4
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K3 ["StartPageBridge"]
       19 CALL                             R3 1 0
       20 GETUPVAL                         R3 5
       21 GETUPVAL                         R4 1
       22 GETTABLEKS                       R4 R4 K4 ["AssistantPermissionsBridge"]
       24 CALL                             R3 1 0
       25 GETUPVAL                         R3 6
       26 GETUPVAL                         R4 1
       27 GETTABLEKS                       R4 R4 K5 ["AssistantApplication"]
       29 CALL                             R3 1 0
       30 GETUPVAL                         R3 7
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K6 ["StartPageManager"]
       34 CALL                             R3 1 0
       35 GETUPVAL                         R3 8
       36 GETUPVAL                         R4 1
       37 GETTABLEKS                       R4 R4 K7 ["StudioService"]
       39 MOVE                             R5 R1
       40 CALL                             R3 2 0
       41 GETGLOBAL                        R3 K8 ["resetStudioUserServiceMock"]
       43 GETUPVAL                         R4 1
       44 GETTABLEKS                       R4 R4 K9 ["StudioUserService"]
       46 MOVE                             R5 R2
       47 CALL                             R3 2 0
       48 GETUPVAL                         R3 9
       49 GETUPVAL                         R4 1
       50 GETTABLEKS                       R4 R4 K10 ["PermissionsService"]
       52 CALL                             R3 1 0
       53 GETUPVAL                         R3 1
       54 GETTABLEKS                       R3 R3 K11 ["Networking"]
       56 SETTABLEKS                       R0 R3 K12 ["apis"]
       58 GETUPVAL                         R3 1
       59 GETTABLEKS                       R3 R3 K13 ["DialogManager"]
       61 GETIMPORT                        R4 K15 [require]
       63 GETUPVAL                         R5 10
       64 GETTABLEKS                       R5 R5 K16 ["Packages"]
       66 GETTABLEKS                       R5 R5 K17 ["Dev"]
       68 GETTABLEKS                       R5 R5 K18 ["JestGlobals"]
       70 CALL                             R4 1 1
       71 GETTABLEKS                       R5 R4 K19 ["jest"]
       73 GETUPVAL                         R6 11
       74 MOVE                             R7 R3
       75 DUPTABLE                         R8 K21 [{"ShowDialogAsync"}]
       76 GETTABLEKS                       R9 R5 K22 ["fn"]
       78 CALL                             R9 0 1
       79 SETTABLEKS                       R9 R8 K20 ["ShowDialogAsync"]
       81 CALL                             R6 2 1
       82 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["StartPageBridge"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 LOADK                            R3 K1 ["StartPageBridge"]
       17 NAMECALL                         R1 R0 K4 ["GetPluginComponent"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["AssistantPermissionsBridge"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 LOADK                            R3 K1 ["AssistantPermissionsBridge"]
       17 NAMECALL                         R1 R0 K4 ["GetPluginComponent"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_36:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["AssistantApplication"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["AssistantApplication"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 GETUPVAL                         R2 3
       17 GETTABLE                         R1 R2 R0
       18 JUMPIFNOTEQKNIL                  R1 ; [+15]
       20 NEWCLOSURE                       R3 P0
       21 CAPTURE                          VAL R0
       22 FASTPCALL                        pcall 1 ; [+2]
       23 GETIMPORT                        R2 K5 [pcall]
       25 CALL                             R2 1 2
       26 JUMPIFNOT                        R2 ; [+4]
       27 JUMPIFEQKNIL                     R3 ; [+3]
       29 MOVE                             R1 R3
       30 JUMP                             ; [+1]
       31 LOADB                            R1 0
       32 GETUPVAL                         R4 3
       33 SETTABLE                         R1 R4 R0
       34 ORK                              R2 R1 K6 []
       35 RETURN                           R2 1

PROTO_38:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["SettingsBridge"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 GETUPVAL                         R2 3
       17 GETTABLE                         R1 R2 R0
       18 JUMPIF                           R1 ; [+7]
       19 LOADK                            R4 K4 ["Settings"]
       20 NAMECALL                         R2 R0 K5 ["GetPluginComponent"]
       22 CALL                             R2 2 1
       23 MOVE                             R1 R2
       24 GETUPVAL                         R2 3
       25 SETTABLE                         R1 R2 R0
       26 RETURN                           R1 1

PROTO_39:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["DialogManager"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 LOADK                            R3 K1 ["DialogManager"]
       17 NAMECALL                         R1 R0 K4 ["GetPluginComponent"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isCli"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+4]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["ActionsBridge"]
        8 RETURN                           R0 1
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K2 ["use"]
       12 CALL                             R0 1 1
       13 NAMECALL                         R0 R0 K3 ["get"]
       15 CALL                             R0 1 1
       16 LOADK                            R3 K4 ["Actions"]
       17 NAMECALL                         R1 R0 K5 ["GetPluginComponent"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["TestLoader"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Util"]
       34 GETTABLEKS                       R5 R5 K12 ["TypedPromise"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Util"]
       43 GETTABLEKS                       R6 R6 K13 ["TypedNetworking"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K10 ["Src"]
       50 GETTABLEKS                       R7 R7 K14 ["Types"]
       52 CALL                             R6 1 1
       53 GETTABLEKS                       R7 R2 K15 ["ContextServices"]
       55 GETTABLEKS                       R7 R7 K16 ["Plugin"]
       57 GETTABLEKS                       R8 R1 K17 ["assign"]
       59 GETTABLEKS                       R9 R2 K11 ["Util"]
       61 GETTABLEKS                       R9 R9 K18 ["Signal"]
       63 DUPCLOSURE                       R10 K19 [PROTO_0]
       64 CAPTURE                          VAL R0
       65 CAPTURE                          VAL R8
       66 DUPCLOSURE                       R11 K20 [PROTO_1]
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R8
       69 DUPCLOSURE                       R12 K21 [PROTO_3]
       70 CAPTURE                          VAL R0
       71 CAPTURE                          VAL R8
       72 DUPCLOSURE                       R13 K22 [PROTO_4]
       73 CAPTURE                          VAL R0
       74 CAPTURE                          VAL R8
       75 DUPCLOSURE                       R14 K23 [PROTO_5]
       76 CAPTURE                          VAL R0
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R9
       79 DUPCLOSURE                       R15 K24 [PROTO_7]
       80 CAPTURE                          VAL R0
       81 CAPTURE                          VAL R8
       82 DUPCLOSURE                       R16 K25 [PROTO_13]
       83 CAPTURE                          VAL R0
       84 CAPTURE                          VAL R8
       85 CAPTURE                          VAL R9
       86 DUPCLOSURE                       R17 K26 [PROTO_14]
       87 CAPTURE                          VAL R0
       88 CAPTURE                          VAL R8
       89 DUPCLOSURE                       R18 K27 [PROTO_16]
       90 CAPTURE                          VAL R0
       91 CAPTURE                          VAL R8
       92 DUPCLOSURE                       R19 K28 [PROTO_19]
       93 CAPTURE                          VAL R0
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R9
       96 NEWTABLE                         R20 4 0
       98 DUPCLOSURE                       R21 K29 [PROTO_20]
       99 SETTABLEKS                       R21 R20 K30 ["GetUserId"]
      101 DUPCLOSURE                       R21 K31 [PROTO_21]
      102 SETTABLEKS                       R21 R20 K32 ["HasInternalPermission"]
      104 DUPCLOSURE                       R21 K33 [PROTO_22]
      105 SETTABLEKS                       R21 R20 K34 ["CopyToClipboard"]
      107 DUPTABLE                         R21 K37 [{["IsLoggedIn"] = True}]
      108 DUPCLOSURE                       R22 K38 [PROTO_23]
      109 SETGLOBAL                        R22 K39 ["resetStudioUserServiceMock"]
      111 DUPTABLE                         R22 K41 [{"apis"}]
      112 NEWTABLE                         R23 0 0
      114 SETTABLEKS                       R23 R22 K40 ["apis"]
      116 DUPCLOSURE                       R23 K42 [PROTO_24]
      117 CAPTURE                          VAL R22
      118 SETTABLEKS                       R23 R22 K43 ["new"]
      120 DUPCLOSURE                       R23 K44 [PROTO_25]
      121 SETTABLEKS                       R23 R22 K45 ["parseJson"]
      123 DUPCLOSURE                       R23 K46 [PROTO_26]
      124 CAPTURE                          VAL R4
      125 SETTABLEKS                       R23 R22 K47 ["request"]
      127 DUPCLOSURE                       R23 K48 [PROTO_27]
      128 SETTABLEKS                       R23 R22 K49 ["delete"]
      130 DUPCLOSURE                       R23 K50 [PROTO_28]
      131 SETTABLEKS                       R23 R22 K51 ["get"]
      133 DUPCLOSURE                       R23 K52 [PROTO_29]
      134 SETTABLEKS                       R23 R22 K53 ["patch"]
      136 DUPCLOSURE                       R23 K54 [PROTO_30]
      137 SETTABLEKS                       R23 R22 K55 ["post"]
      139 DUPCLOSURE                       R23 K56 [PROTO_31]
      140 SETTABLEKS                       R23 R22 K57 ["put"]
      142 DUPCLOSURE                       R23 K58 [PROTO_32]
      143 NEWTABLE                         R25 0 0
      145 DUPTABLE                         R26 K61 [{["__mode"] = "k"}]
      146 FASTCALL2                        SETMETATABLE R25 R26 ; [+3]
      148 GETIMPORT                        R24 K63 [setmetatable]
      150 CALL                             R24 2 1
      151 NEWTABLE                         R26 0 0
      153 DUPTABLE                         R27 K61 [{["__mode"] = "k"}]
      154 FASTCALL2                        SETMETATABLE R26 R27 ; [+3]
      156 GETIMPORT                        R25 K63 [setmetatable]
      158 CALL                             R25 2 1
      159 LOADNIL                          R26
      160 DUPTABLE                         R27 K83 [{"Networking", "RbxAnalyticsService", "ActionsBridge", "SettingsBridge", "StartPageBridge", "AssistantPermissionsBridge", "AssistantApplication", "StartPageManager", "StudioService", "StudioUserService", "PermissionsService", "DialogManager", "mock", "getStartPageBridge", "getAssistantPermissionsBridge", "getAssistantApplication", "getSettingsBridge", "getDialogManager", "getActionsBridge"}]
      161 GETTABLEKS                       R29 R3 K84 ["isCli"]
      163 CALL                             R29 0 1
      164 JUMPIFNOT                        R29 ; [+2]
      165 MOVE                             R28 R22
      166 JUMP                             ; [+1]
      167 MOVE                             R28 R5
      168 SETTABLEKS                       R28 R27 K64 ["Networking"]
      170 GETTABLEKS                       R29 R3 K84 ["isCli"]
      172 CALL                             R29 0 1
      173 JUMPIFNOT                        R29 ; [+3]
      174 NEWTABLE                         R28 0 0
      176 JUMP                             ; [+6]
      177 GETIMPORT                        R28 K86 [game]
      179 LOADK                            R30 K65 ["RbxAnalyticsService"]
      180 NAMECALL                         R28 R28 K87 ["GetService"]
      182 CALL                             R28 2 1
      183 SETTABLEKS                       R28 R27 K65 ["RbxAnalyticsService"]
      185 NEWTABLE                         R28 0 0
      187 SETTABLEKS                       R28 R27 K66 ["ActionsBridge"]
      189 NEWTABLE                         R28 0 0
      191 SETTABLEKS                       R28 R27 K67 ["SettingsBridge"]
      193 NEWTABLE                         R28 0 0
      195 SETTABLEKS                       R28 R27 K68 ["StartPageBridge"]
      197 NEWTABLE                         R28 0 0
      199 SETTABLEKS                       R28 R27 K69 ["AssistantPermissionsBridge"]
      201 NEWTABLE                         R28 0 0
      203 SETTABLEKS                       R28 R27 K70 ["AssistantApplication"]
      205 GETTABLEKS                       R29 R3 K84 ["isCli"]
      207 CALL                             R29 0 1
      208 JUMPIFNOT                        R29 ; [+3]
      209 NEWTABLE                         R28 0 0
      211 JUMP                             ; [+6]
      212 GETIMPORT                        R28 K86 [game]
      214 LOADK                            R30 K88 ["StartPageService"]
      215 NAMECALL                         R28 R28 K87 ["GetService"]
      217 CALL                             R28 2 1
      218 SETTABLEKS                       R28 R27 K71 ["StartPageManager"]
      220 GETTABLEKS                       R29 R3 K84 ["isCli"]
      222 CALL                             R29 0 1
      223 JUMPIFNOT                        R29 ; [+2]
      224 MOVE                             R28 R20
      225 JUMP                             ; [+6]
      226 GETIMPORT                        R28 K86 [game]
      228 LOADK                            R30 K72 ["StudioService"]
      229 NAMECALL                         R28 R28 K87 ["GetService"]
      231 CALL                             R28 2 1
      232 SETTABLEKS                       R28 R27 K72 ["StudioService"]
      234 GETTABLEKS                       R29 R3 K84 ["isCli"]
      236 CALL                             R29 0 1
      237 JUMPIFNOT                        R29 ; [+2]
      238 MOVE                             R28 R21
      239 JUMP                             ; [+6]
      240 GETIMPORT                        R28 K86 [game]
      242 LOADK                            R30 K73 ["StudioUserService"]
      243 NAMECALL                         R28 R28 K87 ["GetService"]
      245 CALL                             R28 2 1
      246 SETTABLEKS                       R28 R27 K73 ["StudioUserService"]
      248 GETTABLEKS                       R29 R3 K84 ["isCli"]
      250 CALL                             R29 0 1
      251 JUMPIFNOT                        R29 ; [+3]
      252 NEWTABLE                         R28 0 0
      254 JUMP                             ; [+6]
      255 GETIMPORT                        R28 K86 [game]
      257 LOADK                            R30 K74 ["PermissionsService"]
      258 NAMECALL                         R28 R28 K87 ["GetService"]
      260 CALL                             R28 2 1
      261 SETTABLEKS                       R28 R27 K74 ["PermissionsService"]
      263 NEWTABLE                         R28 0 0
      265 SETTABLEKS                       R28 R27 K75 ["DialogManager"]
      267 NEWCLOSURE                       R28 P23
      268 CAPTURE                          VAL R10
      269 CAPTURE                          REF R26
      270 CAPTURE                          VAL R11
      271 CAPTURE                          VAL R12
      272 CAPTURE                          VAL R13
      273 CAPTURE                          VAL R14
      274 CAPTURE                          VAL R15
      275 CAPTURE                          VAL R16
      276 CAPTURE                          VAL R18
      277 CAPTURE                          VAL R19
      278 CAPTURE                          VAL R0
      279 CAPTURE                          VAL R8
      280 SETTABLEKS                       R28 R27 K76 ["mock"]
      282 NEWCLOSURE                       R28 P24
      283 CAPTURE                          VAL R3
      284 CAPTURE                          REF R26
      285 CAPTURE                          VAL R7
      286 SETTABLEKS                       R28 R27 K77 ["getStartPageBridge"]
      288 NEWCLOSURE                       R28 P25
      289 CAPTURE                          VAL R3
      290 CAPTURE                          REF R26
      291 CAPTURE                          VAL R7
      292 SETTABLEKS                       R28 R27 K78 ["getAssistantPermissionsBridge"]
      294 NEWCLOSURE                       R28 P26
      295 CAPTURE                          VAL R3
      296 CAPTURE                          REF R26
      297 CAPTURE                          VAL R7
      298 CAPTURE                          VAL R25
      299 SETTABLEKS                       R28 R27 K79 ["getAssistantApplication"]
      301 NEWCLOSURE                       R28 P27
      302 CAPTURE                          VAL R3
      303 CAPTURE                          REF R26
      304 CAPTURE                          VAL R7
      305 CAPTURE                          VAL R24
      306 SETTABLEKS                       R28 R27 K80 ["getSettingsBridge"]
      308 NEWCLOSURE                       R28 P28
      309 CAPTURE                          VAL R3
      310 CAPTURE                          REF R26
      311 CAPTURE                          VAL R7
      312 SETTABLEKS                       R28 R27 K81 ["getDialogManager"]
      314 NEWCLOSURE                       R28 P29
      315 CAPTURE                          VAL R3
      316 CAPTURE                          REF R26
      317 CAPTURE                          VAL R7
      318 SETTABLEKS                       R28 R27 K82 ["getActionsBridge"]
      320 MOVE                             R26 R27
      321 CLOSEUPVALS                      R26
      322 RETURN                           R26 1
