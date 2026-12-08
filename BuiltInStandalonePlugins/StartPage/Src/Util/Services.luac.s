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
       14 DUPTABLE                         R5 K21 [{"GetAvailablePermissionsForUniverseAsync", "GetAcceptedPermissionsForUniverseAsync", "GetAllowedHttpDomainsForUniverseAsync", "GetSelectedPresetForUniverseAsync", "GetPresetPermissionsForUniverseAsync", "SavePermissionsForUniverseAsync", "GetAvailablePermissionsForDefaultAsync", "GetAcceptedPermissionsForDefaultAsync", "GetAllowedHttpDomainsForDefaultAsync", "GetSelectedPresetForDefaultAsync", "GetPresetPermissionsForDefaultAsync", "SavePermissionsForDefaultAsync", "HasOwnPermissionsForUniverseAsync", "ResetPermissionsForUniverseAsync", "CanManageUniverseAsync"}]
       15 GETTABLEKS                       R6 R2 K22 ["fn"]
       17 CALL                             R6 0 1
       18 SETTABLEKS                       R6 R5 K6 ["GetAvailablePermissionsForUniverseAsync"]
       20 GETTABLEKS                       R6 R2 K22 ["fn"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K7 ["GetAcceptedPermissionsForUniverseAsync"]
       25 GETTABLEKS                       R6 R2 K22 ["fn"]
       27 CALL                             R6 0 1
       28 SETTABLEKS                       R6 R5 K8 ["GetAllowedHttpDomainsForUniverseAsync"]
       30 GETTABLEKS                       R6 R2 K22 ["fn"]
       32 CALL                             R6 0 1
       33 SETTABLEKS                       R6 R5 K9 ["GetSelectedPresetForUniverseAsync"]
       35 GETTABLEKS                       R6 R2 K22 ["fn"]
       37 CALL                             R6 0 1
       38 SETTABLEKS                       R6 R5 K10 ["GetPresetPermissionsForUniverseAsync"]
       40 GETTABLEKS                       R6 R2 K22 ["fn"]
       42 CALL                             R6 0 1
       43 SETTABLEKS                       R6 R5 K11 ["SavePermissionsForUniverseAsync"]
       45 GETTABLEKS                       R6 R2 K22 ["fn"]
       47 CALL                             R6 0 1
       48 SETTABLEKS                       R6 R5 K12 ["GetAvailablePermissionsForDefaultAsync"]
       50 GETTABLEKS                       R6 R2 K22 ["fn"]
       52 CALL                             R6 0 1
       53 SETTABLEKS                       R6 R5 K13 ["GetAcceptedPermissionsForDefaultAsync"]
       55 GETTABLEKS                       R6 R2 K22 ["fn"]
       57 CALL                             R6 0 1
       58 SETTABLEKS                       R6 R5 K14 ["GetAllowedHttpDomainsForDefaultAsync"]
       60 GETTABLEKS                       R6 R2 K22 ["fn"]
       62 CALL                             R6 0 1
       63 SETTABLEKS                       R6 R5 K15 ["GetSelectedPresetForDefaultAsync"]
       65 GETTABLEKS                       R6 R2 K22 ["fn"]
       67 CALL                             R6 0 1
       68 SETTABLEKS                       R6 R5 K16 ["GetPresetPermissionsForDefaultAsync"]
       70 GETTABLEKS                       R6 R2 K22 ["fn"]
       72 CALL                             R6 0 1
       73 SETTABLEKS                       R6 R5 K17 ["SavePermissionsForDefaultAsync"]
       75 GETTABLEKS                       R6 R2 K22 ["fn"]
       77 CALL                             R6 0 1
       78 SETTABLEKS                       R6 R5 K18 ["HasOwnPermissionsForUniverseAsync"]
       80 GETTABLEKS                       R6 R2 K22 ["fn"]
       82 CALL                             R6 0 1
       83 SETTABLEKS                       R6 R5 K19 ["ResetPermissionsForUniverseAsync"]
       85 GETTABLEKS                       R6 R2 K22 ["fn"]
       87 CALL                             R6 0 1
       88 SETTABLEKS                       R6 R5 K20 ["CanManageUniverseAsync"]
       90 CALL                             R3 2 -1
       91 RETURN                           R3 -1

PROTO_6:
        0 DUPTABLE                         R0 K7 [{[1] = False, ["defaultChannel"] = "", ["defaultLabel"] = "Default (production)", ["entries"]}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K6 ["entries"]
        5 RETURN                           R0 1

PROTO_7:
        0 LOADN                            R0 1
        1 RETURN                           R0 1

PROTO_8:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_10:
        0 SETUPVAL                         R1 0
        1 RETURN                           R0 0

PROTO_11:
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
       33 DUPCLOSURE                       R8 K30 [PROTO_6]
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
       54 DUPCLOSURE                       R8 K31 [PROTO_7]
       55 CALL                             R7 1 1
       56 SETTABLEKS                       R7 R6 K13 ["getDaysSinceFirstUserLogin"]
       58 GETTABLEKS                       R7 R2 K29 ["fn"]
       60 DUPCLOSURE                       R8 K32 [PROTO_8]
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

PROTO_12:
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

PROTO_13:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+2]
        2 LOADB                            R0 1
        3 RETURN                           R0 1
        4 LOADB                            R0 0
        5 RETURN                           R0 1

PROTO_14:
        0 GETIMPORT                        R2 K1 [require]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K2 ["Packages"]
        5 GETTABLEKS                       R3 R3 K3 ["Dev"]
        7 GETTABLEKS                       R3 R3 K4 ["JestGlobals"]
        9 CALL                             R2 1 1
       10 GETTABLEKS                       R3 R2 K5 ["jest"]
       12 GETUPVAL                         R4 1
       13 MOVE                             R5 R0
       14 DUPTABLE                         R6 K8 [{"GetUserId", "HasInternalPermission"}]
       15 GETTABLEKS                       R7 R3 K9 ["fn"]
       17 CALL                             R7 0 1
       18 SETTABLEKS                       R7 R6 K6 ["GetUserId"]
       20 GETTABLEKS                       R7 R3 K9 ["fn"]
       22 NEWCLOSURE                       R8 P0
       23 CAPTURE                          VAL R1
       24 CALL                             R7 1 1
       25 SETTABLEKS                       R7 R6 K7 ["HasInternalPermission"]
       27 CALL                             R4 2 -1
       28 RETURN                           R4 -1

PROTO_15:
        0 LOADN                            R1 -1
        1 RETURN                           R1 1

PROTO_16:
        0 LOADB                            R1 0
        1 RETURN                           R1 1

PROTO_17:
        0 JUMPIFNOT                        R1 ; [+2]
        1 LOADB                            R2 1
        2 JUMP                             ; [+1]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R0 K0 ["IsLoggedIn"]
        6 RETURN                           R0 0

PROTO_18:
        0 NEWTABLE                         R1 0 0
        2 DUPTABLE                         R2 K1 [{"__index"}]
        3 GETUPVAL                         R3 0
        4 SETTABLEKS                       R3 R2 K0 ["__index"]
        6 FASTCALL2                        SETMETATABLE R1 R2 ; [+3]
        8 GETIMPORT                        R0 K3 [setmetatable]
       10 CALL                             R0 2 1
       11 RETURN                           R0 1

PROTO_19:
        0 RETURN                           R1 1

PROTO_20:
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

PROTO_21:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "DELETE", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_22:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "GET", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_23:
        0 DUPTABLE                         R6 K5 [{[1], ["Method"] = "PATCH", ["Headers"], ["Body"]}]
        1 SETTABLEKS                       R1 R6 K0 ["Url"]
        3 SETTABLEKS                       R3 R6 K3 ["Headers"]
        5 SETTABLEKS                       R2 R6 K4 ["Body"]
        7 NAMECALL                         R4 R0 K6 ["request"]
        9 CALL                             R4 2 -1
       10 RETURN                           R4 -1

PROTO_24:
        0 DUPTABLE                         R6 K5 [{[1], ["Method"] = "POST", ["Headers"], ["Body"]}]
        1 SETTABLEKS                       R1 R6 K0 ["Url"]
        3 SETTABLEKS                       R3 R6 K3 ["Headers"]
        5 SETTABLEKS                       R2 R6 K4 ["Body"]
        7 NAMECALL                         R4 R0 K6 ["request"]
        9 CALL                             R4 2 -1
       10 RETURN                           R4 -1

PROTO_25:
        0 DUPTABLE                         R5 K4 [{[1], ["Method"] = "PUT", ["Headers"]}]
        1 SETTABLEKS                       R1 R5 K0 ["Url"]
        3 SETTABLEKS                       R2 R5 K3 ["Headers"]
        5 NAMECALL                         R3 R0 K5 ["request"]
        7 CALL                             R3 2 -1
        8 RETURN                           R3 -1

PROTO_26:
        0 SETTABLEKS                       R1 R0 K0 ["apis"]
        2 RETURN                           R0 0

PROTO_27:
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
       27 GETTABLEKS                       R4 R4 K5 ["StartPageManager"]
       29 CALL                             R3 1 0
       30 GETUPVAL                         R3 7
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K6 ["StudioService"]
       34 MOVE                             R5 R1
       35 CALL                             R3 2 0
       36 GETGLOBAL                        R3 K7 ["resetStudioUserServiceMock"]
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R4 R4 K8 ["StudioUserService"]
       41 MOVE                             R5 R2
       42 CALL                             R3 2 0
       43 GETUPVAL                         R3 1
       44 GETTABLEKS                       R3 R3 K9 ["Networking"]
       46 SETTABLEKS                       R0 R3 K10 ["apis"]
       48 GETUPVAL                         R3 1
       49 GETTABLEKS                       R3 R3 K11 ["DialogManager"]
       51 GETIMPORT                        R4 K13 [require]
       53 GETUPVAL                         R5 8
       54 GETTABLEKS                       R5 R5 K14 ["Packages"]
       56 GETTABLEKS                       R5 R5 K15 ["Dev"]
       58 GETTABLEKS                       R5 R5 K16 ["JestGlobals"]
       60 CALL                             R4 1 1
       61 GETTABLEKS                       R5 R4 K17 ["jest"]
       63 GETUPVAL                         R6 9
       64 MOVE                             R7 R3
       65 DUPTABLE                         R8 K19 [{"ShowDialogAsync"}]
       66 GETTABLEKS                       R9 R5 K20 ["fn"]
       68 CALL                             R9 0 1
       69 SETTABLEKS                       R9 R8 K18 ["ShowDialogAsync"]
       71 CALL                             R6 2 1
       72 RETURN                           R0 0

PROTO_28:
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

PROTO_29:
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

PROTO_30:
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
       16 LOADK                            R3 K4 ["Settings"]
       17 NAMECALL                         R1 R0 K5 ["GetPluginComponent"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_31:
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

PROTO_32:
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
       78 DUPCLOSURE                       R15 K24 [PROTO_11]
       79 CAPTURE                          VAL R0
       80 CAPTURE                          VAL R8
       81 CAPTURE                          VAL R9
       82 DUPCLOSURE                       R16 K25 [PROTO_12]
       83 CAPTURE                          VAL R0
       84 CAPTURE                          VAL R8
       85 DUPCLOSURE                       R17 K26 [PROTO_14]
       86 CAPTURE                          VAL R0
       87 CAPTURE                          VAL R8
       88 NEWTABLE                         R18 2 0
       90 DUPCLOSURE                       R19 K27 [PROTO_15]
       91 SETTABLEKS                       R19 R18 K28 ["GetUserId"]
       93 DUPCLOSURE                       R19 K29 [PROTO_16]
       94 SETTABLEKS                       R19 R18 K30 ["HasInternalPermission"]
       96 DUPTABLE                         R19 K33 [{["IsLoggedIn"] = True}]
       97 DUPCLOSURE                       R20 K34 [PROTO_17]
       98 SETGLOBAL                        R20 K35 ["resetStudioUserServiceMock"]
      100 DUPTABLE                         R20 K37 [{"apis"}]
      101 NEWTABLE                         R21 0 0
      103 SETTABLEKS                       R21 R20 K36 ["apis"]
      105 DUPCLOSURE                       R21 K38 [PROTO_18]
      106 CAPTURE                          VAL R20
      107 SETTABLEKS                       R21 R20 K39 ["new"]
      109 DUPCLOSURE                       R21 K40 [PROTO_19]
      110 SETTABLEKS                       R21 R20 K41 ["parseJson"]
      112 DUPCLOSURE                       R21 K42 [PROTO_20]
      113 CAPTURE                          VAL R4
      114 SETTABLEKS                       R21 R20 K43 ["request"]
      116 DUPCLOSURE                       R21 K44 [PROTO_21]
      117 SETTABLEKS                       R21 R20 K45 ["delete"]
      119 DUPCLOSURE                       R21 K46 [PROTO_22]
      120 SETTABLEKS                       R21 R20 K47 ["get"]
      122 DUPCLOSURE                       R21 K48 [PROTO_23]
      123 SETTABLEKS                       R21 R20 K49 ["patch"]
      125 DUPCLOSURE                       R21 K50 [PROTO_24]
      126 SETTABLEKS                       R21 R20 K51 ["post"]
      128 DUPCLOSURE                       R21 K52 [PROTO_25]
      129 SETTABLEKS                       R21 R20 K53 ["put"]
      131 DUPCLOSURE                       R21 K54 [PROTO_26]
      132 LOADNIL                          R22
      133 DUPTABLE                         R23 K71 [{"Networking", "RbxAnalyticsService", "ActionsBridge", "SettingsBridge", "StartPageBridge", "AssistantPermissionsBridge", "StartPageManager", "StudioService", "StudioUserService", "DialogManager", "mock", "getStartPageBridge", "getAssistantPermissionsBridge", "getSettingsBridge", "getDialogManager", "getActionsBridge"}]
      134 GETTABLEKS                       R25 R3 K72 ["isCli"]
      136 CALL                             R25 0 1
      137 JUMPIFNOT                        R25 ; [+2]
      138 MOVE                             R24 R20
      139 JUMP                             ; [+1]
      140 MOVE                             R24 R5
      141 SETTABLEKS                       R24 R23 K55 ["Networking"]
      143 GETTABLEKS                       R25 R3 K72 ["isCli"]
      145 CALL                             R25 0 1
      146 JUMPIFNOT                        R25 ; [+3]
      147 NEWTABLE                         R24 0 0
      149 JUMP                             ; [+6]
      150 GETIMPORT                        R24 K74 [game]
      152 LOADK                            R26 K56 ["RbxAnalyticsService"]
      153 NAMECALL                         R24 R24 K75 ["GetService"]
      155 CALL                             R24 2 1
      156 SETTABLEKS                       R24 R23 K56 ["RbxAnalyticsService"]
      158 NEWTABLE                         R24 0 0
      160 SETTABLEKS                       R24 R23 K57 ["ActionsBridge"]
      162 NEWTABLE                         R24 0 0
      164 SETTABLEKS                       R24 R23 K58 ["SettingsBridge"]
      166 NEWTABLE                         R24 0 0
      168 SETTABLEKS                       R24 R23 K59 ["StartPageBridge"]
      170 NEWTABLE                         R24 0 0
      172 SETTABLEKS                       R24 R23 K60 ["AssistantPermissionsBridge"]
      174 GETTABLEKS                       R25 R3 K72 ["isCli"]
      176 CALL                             R25 0 1
      177 JUMPIFNOT                        R25 ; [+3]
      178 NEWTABLE                         R24 0 0
      180 JUMP                             ; [+6]
      181 GETIMPORT                        R24 K74 [game]
      183 LOADK                            R26 K76 ["StartPageService"]
      184 NAMECALL                         R24 R24 K75 ["GetService"]
      186 CALL                             R24 2 1
      187 SETTABLEKS                       R24 R23 K61 ["StartPageManager"]
      189 GETTABLEKS                       R25 R3 K72 ["isCli"]
      191 CALL                             R25 0 1
      192 JUMPIFNOT                        R25 ; [+2]
      193 MOVE                             R24 R18
      194 JUMP                             ; [+6]
      195 GETIMPORT                        R24 K74 [game]
      197 LOADK                            R26 K62 ["StudioService"]
      198 NAMECALL                         R24 R24 K75 ["GetService"]
      200 CALL                             R24 2 1
      201 SETTABLEKS                       R24 R23 K62 ["StudioService"]
      203 GETTABLEKS                       R25 R3 K72 ["isCli"]
      205 CALL                             R25 0 1
      206 JUMPIFNOT                        R25 ; [+2]
      207 MOVE                             R24 R19
      208 JUMP                             ; [+6]
      209 GETIMPORT                        R24 K74 [game]
      211 LOADK                            R26 K63 ["StudioUserService"]
      212 NAMECALL                         R24 R24 K75 ["GetService"]
      214 CALL                             R24 2 1
      215 SETTABLEKS                       R24 R23 K63 ["StudioUserService"]
      217 NEWTABLE                         R24 0 0
      219 SETTABLEKS                       R24 R23 K64 ["DialogManager"]
      221 NEWCLOSURE                       R24 P20
      222 CAPTURE                          VAL R10
      223 CAPTURE                          REF R22
      224 CAPTURE                          VAL R11
      225 CAPTURE                          VAL R12
      226 CAPTURE                          VAL R13
      227 CAPTURE                          VAL R14
      228 CAPTURE                          VAL R15
      229 CAPTURE                          VAL R17
      230 CAPTURE                          VAL R0
      231 CAPTURE                          VAL R8
      232 SETTABLEKS                       R24 R23 K65 ["mock"]
      234 NEWCLOSURE                       R24 P21
      235 CAPTURE                          VAL R3
      236 CAPTURE                          REF R22
      237 CAPTURE                          VAL R7
      238 SETTABLEKS                       R24 R23 K66 ["getStartPageBridge"]
      240 NEWCLOSURE                       R24 P22
      241 CAPTURE                          VAL R3
      242 CAPTURE                          REF R22
      243 CAPTURE                          VAL R7
      244 SETTABLEKS                       R24 R23 K67 ["getAssistantPermissionsBridge"]
      246 NEWCLOSURE                       R24 P23
      247 CAPTURE                          VAL R3
      248 CAPTURE                          REF R22
      249 CAPTURE                          VAL R7
      250 SETTABLEKS                       R24 R23 K68 ["getSettingsBridge"]
      252 NEWCLOSURE                       R24 P24
      253 CAPTURE                          VAL R3
      254 CAPTURE                          REF R22
      255 CAPTURE                          VAL R7
      256 SETTABLEKS                       R24 R23 K69 ["getDialogManager"]
      258 NEWCLOSURE                       R24 P25
      259 CAPTURE                          VAL R3
      260 CAPTURE                          REF R22
      261 CAPTURE                          VAL R7
      262 SETTABLEKS                       R24 R23 K70 ["getActionsBridge"]
      264 MOVE                             R22 R23
      265 CLOSEUPVALS                      R22
      266 RETURN                           R22 1
