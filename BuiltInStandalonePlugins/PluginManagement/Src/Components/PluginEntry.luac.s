PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+14]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["state"]
        6 GETTABLEKS                       R1 R1 K1 ["permissionOverviewHeight"]
        8 JUMPIFEQ                         R1 R0 ; [+8]
       10 GETUPVAL                         R1 1
       11 DUPTABLE                         R3 K2 [{"permissionOverviewHeight"}]
       12 SETTABLEKS                       R0 R3 K1 ["permissionOverviewHeight"]
       14 NAMECALL                         R1 R1 K3 ["setState"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Localization"]
        5 NEWTABLE                         R1 0 2
        7 DUPTABLE                         R2 K5 [{["Key"] = "Details", ["Text"]}]
        8 LOADK                            R5 K6 ["EntrySeeMore"]
        9 LOADK                            R6 K7 ["DetailsButton"]
       10 NAMECALL                         R3 R0 K8 ["getText"]
       12 CALL                             R3 3 1
       13 SETTABLEKS                       R3 R2 K4 ["Text"]
       15 DUPTABLE                         R3 K10 [{["Key"] = "Remove", ["Text"]}]
       16 LOADK                            R6 K6 ["EntrySeeMore"]
       17 LOADK                            R7 K11 ["RemoveButton"]
       18 NAMECALL                         R4 R0 K8 ["getText"]
       20 CALL                             R4 3 1
       21 SETTABLEKS                       R4 R3 K4 ["Text"]
       23 SETLIST                          R1 R2 2 [1]
       25 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["PluginManagementApi"]
        5 GETTABLEKS                       R2 R0 K2 ["onPluginSetEnabledState"]
        7 MOVE                             R3 R1
        8 GETTABLEKS                       R4 R0 K3 ["data"]
       10 LOADB                            R5 1
       11 CALL                             R2 3 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["PluginManagementApi"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["props"]
        8 GETTABLEKS                       R2 R2 K2 ["onPluginSetEnabledState"]
       10 MOVE                             R3 R1
       11 GETTABLEKS                       R4 R0 K3 ["data"]
       13 LOADB                            R5 0
       14 CALL                             R2 3 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["data"]
        5 GETTABLEKS                       R0 R0 K2 ["assetId"]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K3 ["BaseUrl"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["props"]
       13 GETTABLEKS                       R3 R3 K5 ["PluginManagementApi"]
       15 LOADK                            R5 K6 ["Toolbox"]
       16 NAMECALL                         R3 R3 K7 ["GetPluginPolicy"]
       18 CALL                             R3 2 1
       19 GETTABLEKS                       R2 R3 K4 ["CreatorMarketplaceWebUrl"]
       21 JUMPIFNOT                        R2 ; [+11]
       22 GETIMPORT                        R3 K10 [string.format]
       24 LOADK                            R4 K11 ["%sasset/%s"]
       25 MOVE                             R5 R2
       26 GETUPVAL                         R6 2
       27 MOVE                             R8 R0
       28 NAMECALL                         R6 R6 K12 ["UrlEncode"]
       30 CALL                             R6 2 -1
       31 CALL                             R3 -1 1
       32 JUMP                             ; [+10]
       33 GETIMPORT                        R3 K10 [string.format]
       35 LOADK                            R4 K13 ["%s/library/%s/asset"]
       36 MOVE                             R5 R1
       37 GETUPVAL                         R6 2
       38 MOVE                             R8 R0
       39 NAMECALL                         R6 R6 K12 ["UrlEncode"]
       41 CALL                             R6 2 -1
       42 CALL                             R3 -1 1
       43 GETUPVAL                         R4 3
       44 JUMPIFNOT                        R4 ; [+10]
       45 GETUPVAL                         R4 0
       46 GETTABLEKS                       R4 R4 K0 ["props"]
       48 GETTABLEKS                       R4 R4 K5 ["PluginManagementApi"]
       50 MOVE                             R6 R3
       51 NAMECALL                         R4 R4 K14 ["OpenInBrowser_DONOTUSE"]
       53 CALL                             R4 2 0
       54 RETURN                           R0 0
       55 GETUPVAL                         R4 4
       56 MOVE                             R6 R3
       57 NAMECALL                         R4 R4 K15 ["OpenBrowserWindow"]
       59 CALL                             R4 2 0
       60 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["removePluginData"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["data"]
       10 GETTABLEKS                       R1 R1 K3 ["assetId"]
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K0 ["props"]
       16 GETTABLEKS                       R0 R0 K4 ["PluginManagementApi"]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K0 ["props"]
       21 GETTABLEKS                       R2 R2 K2 ["data"]
       23 GETTABLEKS                       R2 R2 K3 ["assetId"]
       25 NAMECALL                         R0 R0 K5 ["UninstallPlugin"]
       27 CALL                             R0 2 0
       28 GETIMPORT                        R0 K7 [wait]
       30 CALL                             R0 0 0
       31 GETUPVAL                         R0 0
       32 GETTABLEKS                       R0 R0 K0 ["props"]
       34 GETTABLEKS                       R0 R0 K8 ["onPluginUninstalled"]
       36 CALL                             R0 0 0
       37 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = True}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["hideShowMore"]
        3 CALL                             R1 0 0
        4 GETTABLEKS                       R1 R0 K1 ["Key"]
        6 JUMPIFNOTEQKS                    R1 K2 ["Details"] ; [+6]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K3 ["showDetails"]
       11 CALL                             R1 0 0
       12 RETURN                           R0 0
       13 GETTABLEKS                       R1 R0 K1 ["Key"]
       15 JUMPIFNOTEQKS                    R1 K4 ["Remove"] ; [+5]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K5 ["uninstallPlugin"]
       20 CALL                             R1 0 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R1 R0 K1 ["PluginManagementApi"]
        5 GETTABLEKS                       R2 R0 K2 ["Analytics"]
        7 LOADK                            R4 K3 ["TryUpdatePlugin"]
        8 GETTABLEKS                       R5 R0 K4 ["data"]
       10 GETTABLEKS                       R5 R5 K5 ["assetId"]
       12 NAMECALL                         R2 R2 K6 ["report"]
       14 CALL                             R2 3 0
       15 GETTABLEKS                       R2 R0 K7 ["UpdatePlugin"]
       17 MOVE                             R3 R1
       18 GETTABLEKS                       R4 R0 K4 ["data"]
       20 GETTABLEKS                       R5 R0 K2 ["Analytics"]
       22 CALL                             R2 3 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["data"]
        5 GETTABLEKS                       R1 R0 K2 ["creator"]
        7 JUMPIFNOT                        R1 ; [+4]
        8 GETTABLEKS                       R1 R0 K2 ["creator"]
       10 GETTABLEKS                       R1 R1 K3 ["Id"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K4 ["BaseUrl"]
       15 GETIMPORT                        R3 K7 [string.format]
       17 LOADK                            R4 K8 ["%susers/%d/profile"]
       18 MOVE                             R5 R2
       19 GETUPVAL                         R6 2
       20 MOVE                             R8 R1
       21 NAMECALL                         R6 R6 K9 ["UrlEncode"]
       23 CALL                             R6 2 -1
       24 CALL                             R3 -1 1
       25 GETUPVAL                         R4 3
       26 JUMPIFNOT                        R4 ; [+10]
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K0 ["props"]
       30 GETTABLEKS                       R4 R4 K10 ["PluginManagementApi"]
       32 MOVE                             R6 R3
       33 NAMECALL                         R4 R4 K11 ["OpenInBrowser_DONOTUSE"]
       35 CALL                             R4 2 0
       36 RETURN                           R0 0
       37 GETUPVAL                         R4 4
       38 MOVE                             R6 R3
       39 NAMECALL                         R4 R4 K12 ["OpenBrowserWindow"]
       41 CALL                             R4 2 0
       42 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["Navigation"]
        5 NAMECALL                         R0 R0 K2 ["get"]
        7 CALL                             R0 1 1
        8 GETTABLEKS                       R1 R0 K3 ["navigation"]
       10 GETTABLEKS                       R1 R1 K4 ["navigate"]
       12 DUPTABLE                         R2 K7 [{"routeName", "params"}]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K8 ["APP_PAGE"]
       16 GETTABLEKS                       R3 R3 K9 ["Detail"]
       18 SETTABLEKS                       R3 R2 K5 ["routeName"]
       20 DUPTABLE                         R3 K11 [{"assetId"}]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K0 ["props"]
       24 GETTABLEKS                       R4 R4 K12 ["data"]
       26 GETTABLEKS                       R4 R4 K10 ["assetId"]
       28 SETTABLEKS                       R4 R3 K10 ["assetId"]
       30 SETTABLEKS                       R3 R2 K6 ["params"]
       32 CALL                             R1 1 0
       33 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["data"]
        5 GETTABLEKS                       R1 R0 K2 ["isModerated"]
        7 NOT                              R2 R1
        8 JUMPIFNOT                        R2 ; [+2]
        9 GETTABLEKS                       R2 R0 K3 ["enabled"]
       11 JUMPIFNOT                        R2 ; [+5]
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K4 ["onPluginDisabled"]
       15 CALL                             R3 0 0
       16 RETURN                           R0 0
       17 JUMPIF                           R1 ; [+4]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K5 ["onPluginEnabled"]
       21 CALL                             R3 0 0
       22 RETURN                           R0 0

PROTO_13:
        0 DUPTABLE                         R1 K4 [{[1], ["showSuccessMessage"] = False, ["showMore"] = False}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K5 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
        4 SETTABLEKS                       R2 R1 K0 ["permissionOverviewHeight"]
        6 SETTABLEKS                       R1 R0 K6 ["state"]
        8 NEWCLOSURE                       R1 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K7 ["onPermissionOverviewHeightChanged"]
       13 NEWCLOSURE                       R1 P1
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R1 R0 K8 ["getMoreItems"]
       17 NEWCLOSURE                       R1 P2
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R1 R0 K9 ["onPluginEnabled"]
       21 NEWCLOSURE                       R1 P3
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R1 R0 K10 ["onPluginDisabled"]
       25 NEWCLOSURE                       R1 P4
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          UPVAL U5
       31 SETTABLEKS                       R1 R0 K11 ["showDetails"]
       33 NEWCLOSURE                       R1 P5
       34 CAPTURE                          VAL R0
       35 SETTABLEKS                       R1 R0 K12 ["uninstallPlugin"]
       37 NEWCLOSURE                       R1 P6
       38 CAPTURE                          VAL R0
       39 SETTABLEKS                       R1 R0 K13 ["onShowMoreActivated"]
       41 NEWCLOSURE                       R1 P7
       42 CAPTURE                          VAL R0
       43 SETTABLEKS                       R1 R0 K14 ["hideShowMore"]
       45 NEWCLOSURE                       R1 P8
       46 CAPTURE                          VAL R0
       47 SETTABLEKS                       R1 R0 K15 ["moreItemClicked"]
       49 NEWCLOSURE                       R1 P9
       50 CAPTURE                          VAL R0
       51 SETTABLEKS                       R1 R0 K16 ["updatePlugin"]
       53 NEWCLOSURE                       R1 P10
       54 CAPTURE                          VAL R0
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          UPVAL U3
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          UPVAL U5
       59 SETTABLEKS                       R1 R0 K17 ["openCreatorProfile"]
       61 NEWCLOSURE                       R1 P11
       62 CAPTURE                          VAL R0
       63 CAPTURE                          UPVAL U0
       64 SETTABLEKS                       R1 R0 K18 ["openPluginDetails"]
       66 NEWCLOSURE                       R1 P12
       67 CAPTURE                          VAL R0
       68 SETTABLEKS                       R1 R0 K19 ["onToggleClick"]
       70 RETURN                           R0 0

PROTO_14:
        0 GETTABLEKS                       R2 R0 K0 ["data"]
        2 GETTABLEKS                       R2 R2 K1 ["status"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["Success"]
        7 JUMPIFNOTEQ                      R2 R3 ; [+3]
        9 DUPTABLE                         R2 K5 [{["showSuccessMessage"] = True}]
       10 RETURN                           R2 1
       11 GETTABLEKS                       R2 R0 K6 ["isUpdated"]
       13 JUMPIF                           R2 ; [+2]
       14 DUPTABLE                         R2 K8 [{["showSuccessMessage"] = False}]
       15 RETURN                           R2 1
       16 LOADNIL                          R2
       17 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["createElement"]
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K4 [{"Size", "LayoutOrder", "OnClick"}]
        5 GETIMPORT                        R6 K7 [UDim2.new]
        7 LOADN                            R7 1
        8 LOADN                            R8 0
        9 LOADN                            R9 0
       10 LOADN                            R10 40
       11 CALL                             R6 4 1
       12 SETTABLEKS                       R6 R5 K1 ["Size"]
       14 SETTABLEKS                       R1 R5 K2 ["LayoutOrder"]
       16 SETTABLEKS                       R2 R5 K3 ["OnClick"]
       18 DUPTABLE                         R6 K9 [{"Label"}]
       19 GETUPVAL                         R7 0
       20 GETTABLEKS                       R7 R7 K0 ["createElement"]
       22 GETUPVAL                         R8 2
       23 DUPTABLE                         R9 K14 [{["Size"], ["TextSize"] = 18, ["Text"], ["TextXAlignment"]}]
       24 GETIMPORT                        R10 K16 [UDim2.fromScale]
       26 LOADN                            R11 1
       27 LOADN                            R12 1
       28 CALL                             R10 2 1
       29 SETTABLEKS                       R10 R9 K1 ["Size"]
       31 GETTABLEKS                       R10 R0 K12 ["Text"]
       33 SETTABLEKS                       R10 R9 K12 ["Text"]
       35 GETIMPORT                        R10 K19 [Enum.TextXAlignment.Left]
       37 SETTABLEKS                       R10 R9 K13 ["TextXAlignment"]
       39 DUPTABLE                         R10 K21 [{"Padding"}]
       40 GETUPVAL                         R11 0
       41 GETTABLEKS                       R11 R11 K0 ["createElement"]
       43 LOADK                            R12 K22 ["UIPadding"]
       44 DUPTABLE                         R13 K24 [{"PaddingLeft"}]
       45 GETIMPORT                        R14 K26 [UDim.new]
       47 LOADN                            R15 0
       48 LOADN                            R16 10
       49 CALL                             R14 2 1
       50 SETTABLEKS                       R14 R13 K23 ["PaddingLeft"]
       52 CALL                             R11 2 1
       53 SETTABLEKS                       R11 R10 K20 ["Padding"]
       55 CALL                             R7 3 1
       56 SETTABLEKS                       R7 R6 K8 ["Label"]
       58 CALL                             R3 3 -1
       59 RETURN                           R3 -1

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["data"]
        6 GETTABLEKS                       R4 R2 K3 ["showMore"]
        8 GETTABLEKS                       R5 R1 K4 ["Localization"]
       10 GETTABLEKS                       R6 R1 K5 ["Stylizer"]
       12 GETTABLEKS                       R7 R1 K6 ["API"]
       14 NAMECALL                         R7 R7 K7 ["get"]
       16 CALL                             R7 1 1
       17 GETTABLEKS                       R8 R1 K8 ["LayoutOrder"]
       19 GETTABLEKS                       R9 R1 K9 ["isUpdated"]
       21 GETTABLEKS                       R10 R3 K10 ["isModerated"]
       23 GETTABLEKS                       R11 R3 K11 ["status"]
       25 GETTABLEKS                       R12 R3 K12 ["assetId"]
       27 NOT                              R13 R10
       28 JUMPIFNOT                        R13 ; [+2]
       29 GETTABLEKS                       R13 R3 K13 ["enabled"]
       31 GETTABLEKS                       R15 R3 K15 ["name"]
       33 ORK                              R14 R15 K14 [""]
       34 GETTABLEKS                       R16 R3 K16 ["description"]
       36 ORK                              R15 R16 K14 [""]
       37 GETTABLEKS                       R17 R3 K17 ["creator"]
       39 JUMPIFNOT                        R17 ; [+5]
       40 GETTABLEKS                       R16 R3 K17 ["creator"]
       42 GETTABLEKS                       R16 R16 K18 ["Name"]
       44 JUMPIF                           R16 ; [+1]
       45 LOADK                            R16 K14 [""]
       46 GETTABLEKS                       R17 R7 K19 ["AssetGame"]
       48 GETTABLEKS                       R17 R17 K20 ["AssetThumbnail"]
       50 GETTABLEKS                       R17 R17 K21 ["image"]
       52 MOVE                             R18 R12
       53 CALL                             R17 1 1
       54 NAMECALL                         R17 R17 K22 ["getUrl"]
       56 CALL                             R17 1 1
       57 NOT                              R18 R10
       58 JUMPIFNOT                        R18 ; [+9]
       59 NOT                              R18 R9
       60 JUMPIFNOT                        R18 ; [+7]
       61 GETUPVAL                         R19 0
       62 GETTABLEKS                       R19 R19 K23 ["Updating"]
       64 JUMPIFNOTEQ                      R11 R19 ; [+2]
       66 LOADB                            R18 0 +1
       67 LOADB                            R18 1
       68 GETIMPORT                        R19 K26 [UDim2.new]
       70 LOADN                            R20 1
       71 GETUPVAL                         R24 1
       72 GETTABLEKS                       R24 R24 K28 ["PLUGIN_HORIZONTAL_PADDING"]
       74 MULK                             R23 R24 K27 [-3]
       75 GETUPVAL                         R24 1
       76 GETTABLEKS                       R24 R24 K29 ["PLUGIN_ENABLE_WIDTH"]
       78 SUB                              R22 R23 R24
       79 GETUPVAL                         R23 1
       80 GETTABLEKS                       R23 R23 K30 ["PLUGIN_CONTEXT_WIDTH"]
       82 SUB                              R21 R22 R23
       83 LOADK                            R22 K31 [0.5]
       84 LOADN                            R23 0
       85 CALL                             R19 4 1
       86 GETUPVAL                         R21 1
       87 GETTABLEKS                       R21 R21 K32 ["THUMBNAIL_SIZE"]
       89 LOADN                            R23 2
       90 GETUPVAL                         R24 1
       91 GETTABLEKS                       R24 R24 K28 ["PLUGIN_HORIZONTAL_PADDING"]
       93 MUL                              R22 R23 R24
       94 ADD                              R20 R21 R22
       95 GETUPVAL                         R23 1
       96 GETTABLEKS                       R23 R23 K29 ["PLUGIN_ENABLE_WIDTH"]
       98 GETUPVAL                         R24 1
       99 GETTABLEKS                       R24 R24 K30 ["PLUGIN_CONTEXT_WIDTH"]
      101 ADD                              R22 R23 R24
      102 LOADN                            R24 3
      103 GETUPVAL                         R25 1
      104 GETTABLEKS                       R25 R25 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      106 MUL                              R23 R24 R25
      107 ADD                              R21 R22 R23
      108 LOADN                            R22 0
      109 JUMPIFNOT                        R18 ; [+8]
      110 GETUPVAL                         R23 1
      111 GETTABLEKS                       R23 R23 K33 ["HEADER_UPDATE_WIDTH"]
      113 GETUPVAL                         R24 1
      114 GETTABLEKS                       R24 R24 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      116 ADD                              R22 R23 R24
      117 JUMP                             ; [+8]
      118 JUMPIFNOT                        R10 ; [+7]
      119 GETUPVAL                         R23 1
      120 GETTABLEKS                       R23 R23 K34 ["MODERATED_WARNING_WIDTH"]
      122 GETUPVAL                         R24 1
      123 GETTABLEKS                       R24 R24 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      125 ADD                              R22 R23 R24
      126 ADD                              R24 R20 R22
      127 ADD                              R23 R24 R21
      128 GETUPVAL                         R25 2
      129 CALL                             R25 0 1
      130 JUMPIFNOT                        R25 ; [+11]
      131 GETUPVAL                         R26 1
      132 GETTABLEKS                       R26 R26 K35 ["PLUGIN_ENTRY_HEIGHT"]
      134 GETUPVAL                         R27 1
      135 GETTABLEKS                       R27 R27 K36 ["PLUGIN_HTTP_REQUEST_OVERVIEW_HEIGHT"]
      137 SUB                              R25 R26 R27
      138 GETTABLEKS                       R26 R2 K37 ["permissionOverviewHeight"]
      140 ADD                              R24 R25 R26
      141 JUMP                             ; [+3]
      142 GETUPVAL                         R24 1
      143 GETTABLEKS                       R24 R24 K35 ["PLUGIN_ENTRY_HEIGHT"]
      145 GETUPVAL                         R25 3
      146 GETTABLEKS                       R25 R25 K38 ["createElement"]
      148 LOADK                            R26 K39 ["Frame"]
      149 DUPTABLE                         R27 K44 [{["BackgroundColor3"], ["BorderSizePixel"] = 0, ["LayoutOrder"], ["Size"]}]
      150 GETTABLEKS                       R28 R6 K45 ["BackgroundColor"]
      152 SETTABLEKS                       R28 R27 K40 ["BackgroundColor3"]
      154 SETTABLEKS                       R8 R27 K8 ["LayoutOrder"]
      156 GETIMPORT                        R28 K26 [UDim2.new]
      158 LOADN                            R29 1
      159 GETUPVAL                         R30 1
      160 GETTABLEKS                       R30 R30 K46 ["SCROLLBAR_WIDTH_ADJUSTMENT"]
      162 LOADN                            R31 0
      163 MOVE                             R32 R24
      164 CALL                             R28 4 1
      165 SETTABLEKS                       R28 R27 K43 ["Size"]
      167 DUPTABLE                         R28 K56 [{"Padding", "Thumbnail", "Contents", "ModeratedWarning", "UpdateButton", "ProgressIndicator", "SuccessLabel", "ToggleButton", "ShowMoreButton"}]
      168 GETUPVAL                         R29 3
      169 GETTABLEKS                       R29 R29 K38 ["createElement"]
      171 LOADK                            R30 K57 ["UIPadding"]
      172 DUPTABLE                         R31 K60 [{"PaddingTop", "PaddingBottom"}]
      173 GETIMPORT                        R32 K62 [UDim.new]
      175 LOADN                            R33 0
      176 GETUPVAL                         R34 1
      177 GETTABLEKS                       R34 R34 K63 ["PLUGIN_ENTRY_PADDING"]
      179 CALL                             R32 2 1
      180 SETTABLEKS                       R32 R31 K58 ["PaddingTop"]
      182 GETIMPORT                        R32 K62 [UDim.new]
      184 LOADN                            R33 0
      185 GETUPVAL                         R34 1
      186 GETTABLEKS                       R34 R34 K63 ["PLUGIN_ENTRY_PADDING"]
      188 CALL                             R32 2 1
      189 SETTABLEKS                       R32 R31 K59 ["PaddingBottom"]
      191 CALL                             R29 2 1
      192 SETTABLEKS                       R29 R28 K47 ["Padding"]
      194 GETUPVAL                         R29 3
      195 GETTABLEKS                       R29 R29 K38 ["createElement"]
      197 LOADK                            R30 K64 ["ImageLabel"]
      198 DUPTABLE                         R31 K69 [{["Size"], ["Position"], ["Image"], ["BackgroundTransparency"] = 1}]
      199 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      201 GETUPVAL                         R33 1
      202 GETTABLEKS                       R33 R33 K32 ["THUMBNAIL_SIZE"]
      204 GETUPVAL                         R34 1
      205 GETTABLEKS                       R34 R34 K32 ["THUMBNAIL_SIZE"]
      207 CALL                             R32 2 1
      208 SETTABLEKS                       R32 R31 K43 ["Size"]
      210 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      212 GETUPVAL                         R33 1
      213 GETTABLEKS                       R33 R33 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      215 GETUPVAL                         R34 1
      216 GETTABLEKS                       R34 R34 K72 ["PLUGIN_VERTICAL_PADDING"]
      218 CALL                             R32 2 1
      219 SETTABLEKS                       R32 R31 K65 ["Position"]
      221 SETTABLEKS                       R17 R31 K66 ["Image"]
      223 CALL                             R29 2 1
      224 SETTABLEKS                       R29 R28 K48 ["Thumbnail"]
      226 GETUPVAL                         R29 3
      227 GETTABLEKS                       R29 R29 K38 ["createElement"]
      229 LOADK                            R30 K39 ["Frame"]
      230 DUPTABLE                         R31 K73 [{["BackgroundTransparency"] = 1, ["Position"], ["Size"]}]
      231 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      233 GETUPVAL                         R34 1
      234 GETTABLEKS                       R34 R34 K32 ["THUMBNAIL_SIZE"]
      236 GETUPVAL                         R36 1
      237 GETTABLEKS                       R36 R36 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      239 MULK                             R35 R36 K74 [2]
      240 ADD                              R33 R34 R35
      241 LOADN                            R34 0
      242 CALL                             R32 2 1
      243 SETTABLEKS                       R32 R31 K65 ["Position"]
      245 GETIMPORT                        R32 K26 [UDim2.new]
      247 LOADN                            R33 1
      248 MINUS                            R34 R23
      249 LOADN                            R35 1
      250 LOADN                            R36 0
      251 CALL                             R32 4 1
      252 SETTABLEKS                       R32 R31 K43 ["Size"]
      254 DUPTABLE                         R32 K80 [{"Layout", "Name", "Creator", "Description", "HttpRequestOverview", "UpdateOverview"}]
      255 GETUPVAL                         R33 3
      256 GETTABLEKS                       R33 R33 K38 ["createElement"]
      258 LOADK                            R34 K81 ["UIListLayout"]
      259 DUPTABLE                         R35 K84 [{"SortOrder", "FillDirection", "Padding"}]
      260 GETIMPORT                        R36 K86 [Enum.SortOrder.LayoutOrder]
      262 SETTABLEKS                       R36 R35 K82 ["SortOrder"]
      264 GETIMPORT                        R36 K88 [Enum.FillDirection.Vertical]
      266 SETTABLEKS                       R36 R35 K83 ["FillDirection"]
      268 GETIMPORT                        R36 K62 [UDim.new]
      270 LOADN                            R37 0
      271 GETUPVAL                         R38 1
      272 GETTABLEKS                       R38 R38 K89 ["PLUGIN_ENTRY_INNER_VERTICAL_PADDING"]
      274 CALL                             R36 2 1
      275 SETTABLEKS                       R36 R35 K47 ["Padding"]
      277 CALL                             R33 2 1
      278 SETTABLEKS                       R33 R32 K75 ["Layout"]
      280 GETUPVAL                         R33 3
      281 GETTABLEKS                       R33 R33 K38 ["createElement"]
      283 LOADK                            R34 K90 ["TextLabel"]
      284 DUPTABLE                         R35 K99 [{["LayoutOrder"] = 0, ["TextWrapped"] = True, ["TextSize"] = 22, ["Size"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["Text"], ["TextColor3"], ["Font"]}]
      285 GETIMPORT                        R36 K26 [UDim2.new]
      287 LOADN                            R37 1
      288 LOADN                            R38 0
      289 LOADN                            R39 0
      290 GETUPVAL                         R40 1
      291 GETTABLEKS                       R40 R40 K100 ["PLUGIN_NAME_HEIGHT"]
      293 CALL                             R36 4 1
      294 SETTABLEKS                       R36 R35 K43 ["Size"]
      296 GETIMPORT                        R36 K102 [Enum.TextXAlignment.Left]
      298 SETTABLEKS                       R36 R35 K95 ["TextXAlignment"]
      300 SETTABLEKS                       R14 R35 K96 ["Text"]
      302 GETTABLEKS                       R36 R6 K103 ["EmphasisTextColor"]
      304 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      306 GETIMPORT                        R36 K105 [Enum.Font.SourceSans]
      308 SETTABLEKS                       R36 R35 K98 ["Font"]
      310 CALL                             R33 2 1
      311 SETTABLEKS                       R33 R32 K18 ["Name"]
      313 GETUPVAL                         R33 3
      314 GETTABLEKS                       R33 R33 K38 ["createElement"]
      316 LOADK                            R34 K106 ["TextButton"]
      317 NEWTABLE                         R35 16 0
      319 LOADN                            R36 1
      320 SETTABLEKS                       R36 R35 K8 ["LayoutOrder"]
      322 LOADB                            R36 1
      323 SETTABLEKS                       R36 R35 K91 ["TextWrapped"]
      325 GETIMPORT                        R36 K26 [UDim2.new]
      327 LOADN                            R37 1
      328 LOADN                            R38 0
      329 LOADN                            R39 0
      330 GETUPVAL                         R40 1
      331 GETTABLEKS                       R40 R40 K107 ["PLUGIN_CREATOR_HEIGHT"]
      333 CALL                             R36 4 1
      334 SETTABLEKS                       R36 R35 K43 ["Size"]
      336 LOADN                            R36 1
      337 SETTABLEKS                       R36 R35 K67 ["BackgroundTransparency"]
      339 GETIMPORT                        R36 K102 [Enum.TextXAlignment.Left]
      341 SETTABLEKS                       R36 R35 K95 ["TextXAlignment"]
      343 SETTABLEKS                       R16 R35 K96 ["Text"]
      345 GETIMPORT                        R36 K109 [Enum.Font.SourceSansLight]
      347 SETTABLEKS                       R36 R35 K98 ["Font"]
      349 GETTABLEKS                       R36 R6 K110 ["LinkColor"]
      351 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      353 LOADN                            R36 16
      354 SETTABLEKS                       R36 R35 K93 ["TextSize"]
      356 LOADN                            R36 1
      357 SETTABLEKS                       R36 R35 K41 ["BorderSizePixel"]
      359 GETUPVAL                         R36 3
      360 GETTABLEKS                       R36 R36 K111 ["Event"]
      362 GETTABLEKS                       R36 R36 K112 ["Activated"]
      364 GETTABLEKS                       R37 R0 K113 ["openCreatorProfile"]
      366 SETTABLE                         R37 R35 R36
      367 CALL                             R33 2 1
      368 SETTABLEKS                       R33 R32 K76 ["Creator"]
      370 GETUPVAL                         R33 3
      371 GETTABLEKS                       R33 R33 K38 ["createElement"]
      373 LOADK                            R34 K90 ["TextLabel"]
      374 DUPTABLE                         R35 K118 [{["ClipsDescendants"] = True, ["LayoutOrder"] = 2, ["TextWrapped"] = True, ["Size"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["Text"], ["TextColor3"], ["TextTruncate"], ["Font"], ["TextSize"] = 16}]
      375 GETIMPORT                        R36 K26 [UDim2.new]
      377 LOADN                            R37 1
      378 LOADN                            R38 0
      379 LOADN                            R39 0
      380 GETUPVAL                         R40 1
      381 GETTABLEKS                       R40 R40 K119 ["PLUGIN_DESCRIPTION_HEIGHT"]
      383 CALL                             R36 4 1
      384 SETTABLEKS                       R36 R35 K43 ["Size"]
      386 GETIMPORT                        R36 K102 [Enum.TextXAlignment.Left]
      388 SETTABLEKS                       R36 R35 K95 ["TextXAlignment"]
      390 GETIMPORT                        R36 K121 [Enum.TextYAlignment.Top]
      392 SETTABLEKS                       R36 R35 K115 ["TextYAlignment"]
      394 SETTABLEKS                       R15 R35 K96 ["Text"]
      396 GETTABLEKS                       R36 R6 K122 ["TextColor"]
      398 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      400 GETIMPORT                        R36 K124 [Enum.TextTruncate.AtEnd]
      402 SETTABLEKS                       R36 R35 K116 ["TextTruncate"]
      404 GETIMPORT                        R36 K105 [Enum.Font.SourceSans]
      406 SETTABLEKS                       R36 R35 K98 ["Font"]
      408 CALL                             R33 2 1
      409 SETTABLEKS                       R33 R32 K77 ["Description"]
      411 GETUPVAL                         R33 3
      412 GETTABLEKS                       R33 R33 K38 ["createElement"]
      414 GETUPVAL                         R34 4
      415 DUPTABLE                         R35 K127 [{["assetId"], ["LayoutOrder"] = 3, ["onHeightChanged"]}]
      416 GETTABLEKS                       R36 R3 K12 ["assetId"]
      418 SETTABLEKS                       R36 R35 K12 ["assetId"]
      420 GETUPVAL                         R37 2
      421 CALL                             R37 0 1
      422 JUMPIFNOT                        R37 ; [+3]
      423 GETTABLEKS                       R36 R0 K128 ["onPermissionOverviewHeightChanged"]
      425 JUMP                             ; [+1]
      426 LOADNIL                          R36
      427 SETTABLEKS                       R36 R35 K126 ["onHeightChanged"]
      429 CALL                             R33 2 1
      430 SETTABLEKS                       R33 R32 K78 ["HttpRequestOverview"]
      432 GETUPVAL                         R33 3
      433 GETTABLEKS                       R33 R33 K38 ["createElement"]
      435 GETUPVAL                         R34 5
      436 DUPTABLE                         R35 K131 [{["data"], ["LayoutOrder"] = 4, ["updateAvailable"]}]
      437 SETTABLEKS                       R3 R35 K2 ["data"]
      439 SETTABLEKS                       R18 R35 K130 ["updateAvailable"]
      441 CALL                             R33 2 1
      442 SETTABLEKS                       R33 R32 K79 ["UpdateOverview"]
      444 CALL                             R29 3 1
      445 SETTABLEKS                       R29 R28 K49 ["Contents"]
      447 MOVE                             R29 R10
      448 JUMPIFNOT                        R29 ; [+49]
      449 GETUPVAL                         R29 3
      450 GETTABLEKS                       R29 R29 K38 ["createElement"]
      452 LOADK                            R30 K90 ["TextLabel"]
      453 DUPTABLE                         R31 K134 [{["AnchorPoint"], ["Size"], ["Position"], ["BackgroundTransparency"] = 1, ["TextXAlignment"], ["TextYAlignment"], ["TextSize"] = 14, ["TextWrapped"] = True, ["Font"], ["TextColor3"], ["Text"]}]
      454 GETIMPORT                        R32 K136 [Vector2.new]
      456 LOADN                            R33 1
      457 LOADK                            R34 K31 [0.5]
      458 CALL                             R32 2 1
      459 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      461 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      463 GETUPVAL                         R33 1
      464 GETTABLEKS                       R33 R33 K34 ["MODERATED_WARNING_WIDTH"]
      466 GETUPVAL                         R34 1
      467 GETTABLEKS                       R34 R34 K137 ["HEADER_BUTTON_SIZE"]
      469 CALL                             R32 2 1
      470 SETTABLEKS                       R32 R31 K43 ["Size"]
      472 SETTABLEKS                       R19 R31 K65 ["Position"]
      474 GETIMPORT                        R32 K139 [Enum.TextXAlignment.Right]
      476 SETTABLEKS                       R32 R31 K95 ["TextXAlignment"]
      478 GETIMPORT                        R32 K121 [Enum.TextYAlignment.Top]
      480 SETTABLEKS                       R32 R31 K115 ["TextYAlignment"]
      482 GETIMPORT                        R32 K105 [Enum.Font.SourceSans]
      484 SETTABLEKS                       R32 R31 K98 ["Font"]
      486 GETTABLEKS                       R32 R6 K122 ["TextColor"]
      488 SETTABLEKS                       R32 R31 K97 ["TextColor3"]
      490 LOADK                            R34 K140 ["Entry"]
      491 LOADK                            R35 K50 ["ModeratedWarning"]
      492 NAMECALL                         R32 R5 K141 ["getText"]
      494 CALL                             R32 3 1
      495 SETTABLEKS                       R32 R31 K96 ["Text"]
      497 CALL                             R29 2 1
      498 SETTABLEKS                       R29 R28 K50 ["ModeratedWarning"]
      500 MOVE                             R29 R18
      501 JUMPIFNOT                        R29 ; [+160]
      502 GETUPVAL                         R29 3
      503 GETTABLEKS                       R29 R29 K38 ["createElement"]
      505 GETUPVAL                         R30 6
      506 DUPTABLE                         R31 K145 [{["AnchorPoint"], ["Size"], ["Position"], ["Style"] = "Round", ["OnClick"]}]
      507 GETIMPORT                        R32 K136 [Vector2.new]
      509 LOADN                            R33 1
      510 LOADK                            R34 K31 [0.5]
      511 CALL                             R32 2 1
      512 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      514 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      516 GETUPVAL                         R33 1
      517 GETTABLEKS                       R33 R33 K33 ["HEADER_UPDATE_WIDTH"]
      519 GETUPVAL                         R34 1
      520 GETTABLEKS                       R34 R34 K137 ["HEADER_BUTTON_SIZE"]
      522 CALL                             R32 2 1
      523 SETTABLEKS                       R32 R31 K43 ["Size"]
      525 SETTABLEKS                       R19 R31 K65 ["Position"]
      527 GETTABLEKS                       R32 R0 K146 ["updatePlugin"]
      529 SETTABLEKS                       R32 R31 K144 ["OnClick"]
      531 DUPTABLE                         R32 K150 [{"Label", "DateLabel", "ErrorLabel"}]
      532 GETUPVAL                         R33 3
      533 GETTABLEKS                       R33 R33 K38 ["createElement"]
      535 LOADK                            R34 K90 ["TextLabel"]
      536 DUPTABLE                         R35 K152 [{["Size"], ["Text"], ["TextColor3"], ["Font"], ["TextSize"] = 18, ["BackgroundTransparency"] = 1}]
      537 GETIMPORT                        R36 K154 [UDim2.fromScale]
      539 LOADN                            R37 1
      540 LOADN                            R38 1
      541 CALL                             R36 2 1
      542 SETTABLEKS                       R36 R35 K43 ["Size"]
      544 LOADK                            R38 K140 ["Entry"]
      545 LOADK                            R39 K51 ["UpdateButton"]
      546 NAMECALL                         R36 R5 K141 ["getText"]
      548 CALL                             R36 3 1
      549 SETTABLEKS                       R36 R35 K96 ["Text"]
      551 GETTABLEKS                       R36 R6 K122 ["TextColor"]
      553 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      555 GETIMPORT                        R36 K105 [Enum.Font.SourceSans]
      557 SETTABLEKS                       R36 R35 K98 ["Font"]
      559 CALL                             R33 2 1
      560 SETTABLEKS                       R33 R32 K147 ["Label"]
      562 LOADB                            R33 0
      563 GETUPVAL                         R34 0
      564 GETTABLEKS                       R34 R34 K155 ["Error"]
      566 JUMPIFEQ                         R11 R34 ; [+45]
      568 GETUPVAL                         R33 3
      569 GETTABLEKS                       R33 R33 K38 ["createElement"]
      571 LOADK                            R34 K90 ["TextLabel"]
      572 DUPTABLE                         R35 K157 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["TextSize"] = 14, ["Font"], ["TextColor3"], ["TextTransparency"] = 0, ["Text"]}]
      573 GETIMPORT                        R36 K26 [UDim2.new]
      575 LOADN                            R37 1
      576 LOADN                            R38 0
      577 LOADN                            R39 0
      578 LOADN                            R40 14
      579 CALL                             R36 4 1
      580 SETTABLEKS                       R36 R35 K43 ["Size"]
      582 GETIMPORT                        R36 K26 [UDim2.new]
      584 LOADN                            R37 0
      585 LOADN                            R38 0
      586 LOADN                            R39 1
      587 LOADN                            R40 3
      588 CALL                             R36 4 1
      589 SETTABLEKS                       R36 R35 K65 ["Position"]
      591 GETIMPORT                        R36 K105 [Enum.Font.SourceSans]
      593 SETTABLEKS                       R36 R35 K98 ["Font"]
      595 GETTABLEKS                       R36 R6 K122 ["TextColor"]
      597 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      599 LOADK                            R38 K140 ["Entry"]
      600 LOADK                            R39 K158 ["LastUpdatedDate"]
      601 DUPTABLE                         R40 K160 [{"date"}]
      602 GETTABLEKS                       R41 R3 K161 ["updated"]
      604 SETTABLEKS                       R41 R40 K159 ["date"]
      606 NAMECALL                         R36 R5 K141 ["getText"]
      608 CALL                             R36 4 1
      609 SETTABLEKS                       R36 R35 K96 ["Text"]
      611 CALL                             R33 2 1
      612 SETTABLEKS                       R33 R32 K148 ["DateLabel"]
      614 LOADB                            R33 0
      615 GETUPVAL                         R34 0
      616 GETTABLEKS                       R34 R34 K155 ["Error"]
      618 JUMPIFNOTEQ                      R11 R34 ; [+40]
      620 GETUPVAL                         R33 3
      621 GETTABLEKS                       R33 R33 K38 ["createElement"]
      623 LOADK                            R34 K90 ["TextLabel"]
      624 DUPTABLE                         R35 K162 [{["BackgroundTransparency"] = 1, ["Size"], ["Position"], ["TextSize"] = 14, ["Font"], ["TextColor3"], ["Text"]}]
      625 GETIMPORT                        R36 K26 [UDim2.new]
      627 LOADN                            R37 1
      628 LOADN                            R38 0
      629 LOADN                            R39 0
      630 LOADN                            R40 14
      631 CALL                             R36 4 1
      632 SETTABLEKS                       R36 R35 K43 ["Size"]
      634 GETIMPORT                        R36 K26 [UDim2.new]
      636 LOADN                            R37 0
      637 LOADN                            R38 0
      638 LOADN                            R39 1
      639 LOADN                            R40 3
      640 CALL                             R36 4 1
      641 SETTABLEKS                       R36 R35 K65 ["Position"]
      643 GETIMPORT                        R36 K105 [Enum.Font.SourceSans]
      645 SETTABLEKS                       R36 R35 K98 ["Font"]
      647 GETTABLEKS                       R36 R6 K163 ["ErrorColor"]
      649 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      651 LOADK                            R38 K140 ["Entry"]
      652 LOADK                            R39 K164 ["UpdateError"]
      653 NAMECALL                         R36 R5 K141 ["getText"]
      655 CALL                             R36 3 1
      656 SETTABLEKS                       R36 R35 K96 ["Text"]
      658 CALL                             R33 2 1
      659 SETTABLEKS                       R33 R32 K149 ["ErrorLabel"]
      661 CALL                             R29 3 1
      662 SETTABLEKS                       R29 R28 K51 ["UpdateButton"]
      664 NOT                              R29 R9
      665 JUMPIFNOT                        R29 ; [+24]
      666 LOADB                            R29 0
      667 GETUPVAL                         R30 0
      668 GETTABLEKS                       R30 R30 K23 ["Updating"]
      670 JUMPIFNOTEQ                      R11 R30 ; [+19]
      672 GETUPVAL                         R29 3
      673 GETTABLEKS                       R29 R29 K38 ["createElement"]
      675 GETUPVAL                         R30 7
      676 DUPTABLE                         R31 K166 [{["AnchorPoint"], ["Position"], ["Size"], ["LoadingTime"] = 0.5}]
      677 GETIMPORT                        R32 K136 [Vector2.new]
      679 LOADN                            R33 1
      680 LOADK                            R34 K31 [0.5]
      681 CALL                             R32 2 1
      682 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      684 SETTABLEKS                       R19 R31 K65 ["Position"]
      686 GETUPVAL                         R32 8
      687 SETTABLEKS                       R32 R31 K43 ["Size"]
      689 CALL                             R29 2 1
      690 SETTABLEKS                       R29 R28 K52 ["ProgressIndicator"]
      692 MOVE                             R29 R9
      693 JUMPIFNOT                        R29 ; [+46]
      694 GETTABLEKS                       R29 R2 K167 ["showSuccessMessage"]
      696 JUMPIFNOT                        R29 ; [+43]
      697 GETUPVAL                         R29 3
      698 GETTABLEKS                       R29 R29 K38 ["createElement"]
      700 LOADK                            R30 K90 ["TextLabel"]
      701 DUPTABLE                         R31 K168 [{["BackgroundTransparency"] = 1, ["Size"], ["AnchorPoint"], ["Position"], ["TextSize"] = 14, ["Font"], ["TextColor3"], ["TextXAlignment"], ["Text"]}]
      702 GETIMPORT                        R32 K26 [UDim2.new]
      704 LOADN                            R33 1
      705 LOADN                            R34 0
      706 LOADN                            R35 0
      707 LOADN                            R36 14
      708 CALL                             R32 4 1
      709 SETTABLEKS                       R32 R31 K43 ["Size"]
      711 GETIMPORT                        R32 K136 [Vector2.new]
      713 LOADN                            R33 1
      714 LOADK                            R34 K31 [0.5]
      715 CALL                             R32 2 1
      716 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      718 SETTABLEKS                       R19 R31 K65 ["Position"]
      720 GETIMPORT                        R32 K105 [Enum.Font.SourceSans]
      722 SETTABLEKS                       R32 R31 K98 ["Font"]
      724 GETTABLEKS                       R32 R6 K169 ["Green"]
      726 SETTABLEKS                       R32 R31 K97 ["TextColor3"]
      728 GETIMPORT                        R32 K139 [Enum.TextXAlignment.Right]
      730 SETTABLEKS                       R32 R31 K95 ["TextXAlignment"]
      732 LOADK                            R34 K140 ["Entry"]
      733 LOADK                            R35 K170 ["UpdateSuccess"]
      734 NAMECALL                         R32 R5 K141 ["getText"]
      736 CALL                             R32 3 1
      737 SETTABLEKS                       R32 R31 K96 ["Text"]
      739 CALL                             R29 2 1
      740 SETTABLEKS                       R29 R28 K53 ["SuccessLabel"]
      742 GETUPVAL                         R29 3
      743 GETTABLEKS                       R29 R29 K38 ["createElement"]
      745 GETUPVAL                         R30 9
      746 DUPTABLE                         R31 K174 [{["Disabled"] = False, ["Selected"], ["OnClick"], ["AnchorPoint"], ["Size"], ["Position"]}]
      747 SETTABLEKS                       R13 R31 K173 ["Selected"]
      749 GETTABLEKS                       R32 R0 K175 ["onToggleClick"]
      751 SETTABLEKS                       R32 R31 K144 ["OnClick"]
      753 GETIMPORT                        R32 K136 [Vector2.new]
      755 LOADN                            R33 0
      756 LOADK                            R34 K31 [0.5]
      757 CALL                             R32 2 1
      758 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      760 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      762 GETUPVAL                         R33 1
      763 GETTABLEKS                       R33 R33 K29 ["PLUGIN_ENABLE_WIDTH"]
      765 LOADN                            R34 24
      766 CALL                             R32 2 1
      767 SETTABLEKS                       R32 R31 K43 ["Size"]
      769 GETIMPORT                        R32 K26 [UDim2.new]
      771 LOADN                            R33 1
      772 GETUPVAL                         R37 1
      773 GETTABLEKS                       R37 R37 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      775 MULK                             R36 R37 K176 [-2]
      776 GETUPVAL                         R37 1
      777 GETTABLEKS                       R37 R37 K29 ["PLUGIN_ENABLE_WIDTH"]
      779 SUB                              R35 R36 R37
      780 GETUPVAL                         R36 1
      781 GETTABLEKS                       R36 R36 K30 ["PLUGIN_CONTEXT_WIDTH"]
      783 SUB                              R34 R35 R36
      784 LOADK                            R35 K31 [0.5]
      785 LOADN                            R36 0
      786 CALL                             R32 4 1
      787 SETTABLEKS                       R32 R31 K65 ["Position"]
      789 CALL                             R29 2 1
      790 SETTABLEKS                       R29 R28 K54 ["ToggleButton"]
      792 GETUPVAL                         R29 3
      793 GETTABLEKS                       R29 R29 K38 ["createElement"]
      795 GETUPVAL                         R30 6
      796 DUPTABLE                         R31 K145 [{["AnchorPoint"], ["Size"], ["Position"], ["Style"] = "Round", ["OnClick"]}]
      797 GETIMPORT                        R32 K136 [Vector2.new]
      799 LOADN                            R33 0
      800 LOADK                            R34 K31 [0.5]
      801 CALL                             R32 2 1
      802 SETTABLEKS                       R32 R31 K132 ["AnchorPoint"]
      804 GETIMPORT                        R32 K71 [UDim2.fromOffset]
      806 GETUPVAL                         R33 1
      807 GETTABLEKS                       R33 R33 K137 ["HEADER_BUTTON_SIZE"]
      809 GETUPVAL                         R34 1
      810 GETTABLEKS                       R34 R34 K137 ["HEADER_BUTTON_SIZE"]
      812 CALL                             R32 2 1
      813 SETTABLEKS                       R32 R31 K43 ["Size"]
      815 GETIMPORT                        R32 K26 [UDim2.new]
      817 LOADN                            R33 1
      818 LOADN                            R35 -1
      819 GETUPVAL                         R37 1
      820 GETTABLEKS                       R37 R37 K28 ["PLUGIN_HORIZONTAL_PADDING"]
      822 GETUPVAL                         R38 1
      823 GETTABLEKS                       R38 R38 K30 ["PLUGIN_CONTEXT_WIDTH"]
      825 ADD                              R36 R37 R38
      826 MUL                              R34 R35 R36
      827 LOADK                            R35 K31 [0.5]
      828 LOADN                            R36 0
      829 CALL                             R32 4 1
      830 SETTABLEKS                       R32 R31 K65 ["Position"]
      832 GETTABLEKS                       R32 R0 K177 ["onShowMoreActivated"]
      834 SETTABLEKS                       R32 R31 K144 ["OnClick"]
      836 DUPTABLE                         R32 K180 [{"Dots", "Dropdown"}]
      837 GETUPVAL                         R33 3
      838 GETTABLEKS                       R33 R33 K38 ["createElement"]
      840 LOADK                            R34 K90 ["TextLabel"]
      841 DUPTABLE                         R35 K182 [{["AnchorPoint"], ["Position"], ["Size"], ["Text"] = "...", ["TextColor3"], ["Font"], ["TextSize"] = 18, ["BackgroundTransparency"] = 1}]
      842 GETIMPORT                        R36 K136 [Vector2.new]
      844 LOADK                            R37 K31 [0.5]
      845 LOADK                            R38 K31 [0.5]
      846 CALL                             R36 2 1
      847 SETTABLEKS                       R36 R35 K132 ["AnchorPoint"]
      849 GETIMPORT                        R36 K26 [UDim2.new]
      851 LOADK                            R37 K31 [0.5]
      852 LOADN                            R38 0
      853 LOADK                            R39 K31 [0.5]
      854 LOADN                            R40 -4
      855 CALL                             R36 4 1
      856 SETTABLEKS                       R36 R35 K65 ["Position"]
      858 GETIMPORT                        R36 K71 [UDim2.fromOffset]
      860 LOADN                            R37 16
      861 LOADN                            R38 16
      862 CALL                             R36 2 1
      863 SETTABLEKS                       R36 R35 K43 ["Size"]
      865 GETTABLEKS                       R36 R6 K122 ["TextColor"]
      867 SETTABLEKS                       R36 R35 K97 ["TextColor3"]
      869 GETIMPORT                        R36 K184 [Enum.Font.SourceSansBold]
      871 SETTABLEKS                       R36 R35 K98 ["Font"]
      873 CALL                             R33 2 1
      874 SETTABLEKS                       R33 R32 K178 ["Dots"]
      876 GETUPVAL                         R33 3
      877 GETTABLEKS                       R33 R33 K38 ["createElement"]
      879 GETUPVAL                         R34 10
      880 DUPTABLE                         R35 K190 [{"Hide", "Size", "Items", "OnRenderItem", "OnItemActivated", "OnFocusLost"}]
      881 NOT                              R36 R4
      882 SETTABLEKS                       R36 R35 K185 ["Hide"]
      884 GETIMPORT                        R36 K71 [UDim2.fromOffset]
      886 LOADN                            R37 90
      887 GETTABLEKS                       R40 R0 K192 ["getMoreItems"]
      889 CALL                             R40 0 1
      890 LENGTH                           R39 R40
      891 MULK                             R38 R39 K191 [40]
      892 CALL                             R36 2 1
      893 SETTABLEKS                       R36 R35 K43 ["Size"]
      895 GETTABLEKS                       R36 R0 K192 ["getMoreItems"]
      897 CALL                             R36 0 1
      898 SETTABLEKS                       R36 R35 K186 ["Items"]
      900 DUPCLOSURE                       R36 K193 [PROTO_15]
      901 CAPTURE                          UPVAL U3
      902 CAPTURE                          UPVAL U6
      903 CAPTURE                          UPVAL U11
      904 SETTABLEKS                       R36 R35 K187 ["OnRenderItem"]
      906 GETTABLEKS                       R36 R0 K194 ["moreItemClicked"]
      908 SETTABLEKS                       R36 R35 K188 ["OnItemActivated"]
      910 GETTABLEKS                       R36 R0 K195 ["hideShowMore"]
      912 SETTABLEKS                       R36 R35 K189 ["OnFocusLost"]
      914 CALL                             R33 2 1
      915 SETTABLEKS                       R33 R32 K179 ["Dropdown"]
      917 CALL                             R29 3 1
      918 SETTABLEKS                       R29 R28 K55 ["ShowMoreButton"]
      920 CALL                             R25 3 -1
      921 RETURN                           R25 -1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 MOVE                             R5 R0
        3 MOVE                             R6 R1
        4 MOVE                             R7 R2
        5 CALL                             R4 3 -1
        6 CALL                             R3 -1 0
        7 RETURN                           R0 0

PROTO_20:
        0 DUPTABLE                         R1 K3 [{"removePluginData", "onPluginSetEnabledState", "UpdatePlugin"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["removePluginData"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["onPluginSetEnabledState"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["UpdatePlugin"]
       16 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["EnableStudioServiceOpenBrowser"]
        4 NAMECALL                         R0 R0 K3 ["GetFastFlag"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETIMPORT                        R2 K5 [script]
       17 LOADK                            R4 K7 ["PluginManagement"]
       18 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       20 CALL                             R2 2 1
       21 GETIMPORT                        R3 K1 [game]
       23 LOADK                            R5 K9 ["ContentProvider"]
       24 NAMECALL                         R3 R3 K10 ["GetService"]
       26 CALL                             R3 2 1
       27 GETIMPORT                        R4 K1 [game]
       29 LOADK                            R6 K11 ["GuiService"]
       30 NAMECALL                         R4 R4 K10 ["GetService"]
       32 CALL                             R4 2 1
       33 GETIMPORT                        R5 K1 [game]
       35 LOADK                            R7 K12 ["HttpService"]
       36 NAMECALL                         R5 R5 K10 ["GetService"]
       38 CALL                             R5 2 1
       39 GETIMPORT                        R6 K14 [require]
       41 GETTABLEKS                       R7 R1 K15 ["Packages"]
       43 GETTABLEKS                       R7 R7 K16 ["Roact"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K14 [require]
       48 GETTABLEKS                       R8 R1 K15 ["Packages"]
       50 GETTABLEKS                       R8 R8 K17 ["RoactRodux"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K14 [require]
       55 GETTABLEKS                       R9 R1 K18 ["Src"]
       57 GETTABLEKS                       R9 R9 K19 ["Util"]
       59 GETTABLEKS                       R9 R9 K20 ["Constants"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K14 [require]
       64 GETTABLEKS                       R10 R1 K18 ["Src"]
       66 GETTABLEKS                       R10 R10 K19 ["Util"]
       68 GETTABLEKS                       R10 R10 K21 ["UpdateStatus"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K14 [require]
       73 GETTABLEKS                       R11 R1 K15 ["Packages"]
       75 GETTABLEKS                       R11 R11 K22 ["Framework"]
       77 CALL                             R10 1 1
       78 GETTABLEKS                       R10 R10 K23 ["ContextServices"]
       80 GETTABLEKS                       R11 R10 K24 ["withContext"]
       82 GETIMPORT                        R12 K14 [require]
       84 GETTABLEKS                       R13 R1 K18 ["Src"]
       86 GETTABLEKS                       R13 R13 K23 ["ContextServices"]
       88 GETTABLEKS                       R13 R13 K25 ["Navigation"]
       90 CALL                             R12 1 1
       91 GETIMPORT                        R13 K14 [require]
       93 GETTABLEKS                       R14 R1 K18 ["Src"]
       95 GETTABLEKS                       R14 R14 K26 ["Thunks"]
       97 GETTABLEKS                       R14 R14 K27 ["SetPluginEnabledState"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K14 [require]
      102 GETTABLEKS                       R15 R1 K18 ["Src"]
      104 GETTABLEKS                       R15 R15 K26 ["Thunks"]
      106 GETTABLEKS                       R15 R15 K28 ["UpdatePlugin"]
      108 CALL                             R14 1 1
      109 GETIMPORT                        R15 K14 [require]
      111 GETTABLEKS                       R16 R2 K18 ["Src"]
      113 GETTABLEKS                       R16 R16 K29 ["Flags"]
      115 GETTABLEKS                       R16 R16 K30 ["getFFlagVirtualFileSystem"]
      117 CALL                             R15 1 1
      118 GETIMPORT                        R16 K14 [require]
      120 GETTABLEKS                       R17 R1 K15 ["Packages"]
      122 GETTABLEKS                       R17 R17 K22 ["Framework"]
      124 CALL                             R16 1 1
      125 GETTABLEKS                       R17 R16 K31 ["UI"]
      127 GETTABLEKS                       R18 R17 K32 ["Button"]
      129 GETTABLEKS                       R19 R17 K33 ["TextLabel"]
      131 GETTABLEKS                       R20 R17 K34 ["DropdownMenu"]
      133 GETTABLEKS                       R21 R17 K35 ["ToggleButton"]
      135 GETTABLEKS                       R22 R17 K36 ["FakeLoadingBar"]
      137 GETIMPORT                        R23 K14 [require]
      139 GETTABLEKS                       R24 R1 K18 ["Src"]
      141 GETTABLEKS                       R24 R24 K37 ["Actions"]
      143 GETTABLEKS                       R24 R24 K38 ["RemovePluginData"]
      145 CALL                             R23 1 1
      146 GETIMPORT                        R24 K14 [require]
      148 GETTABLEKS                       R25 R1 K18 ["Src"]
      150 GETTABLEKS                       R25 R25 K39 ["Components"]
      152 GETTABLEKS                       R25 R25 K40 ["HttpRequestOverview"]
      154 CALL                             R24 1 1
      155 GETIMPORT                        R25 K14 [require]
      157 GETTABLEKS                       R26 R1 K18 ["Src"]
      159 GETTABLEKS                       R26 R26 K39 ["Components"]
      161 GETTABLEKS                       R26 R26 K41 ["UpdateOverview"]
      163 CALL                             R25 1 1
      164 GETIMPORT                        R26 K14 [require]
      166 GETTABLEKS                       R27 R1 K18 ["Src"]
      168 GETTABLEKS                       R27 R27 K19 ["Util"]
      170 GETTABLEKS                       R27 R27 K42 ["PluginManagementApi"]
      172 CALL                             R26 1 1
      173 GETIMPORT                        R27 K45 [UDim2.fromOffset]
      175 LOADN                            R28 120
      176 LOADN                            R29 8
      177 CALL                             R27 2 1
      178 GETTABLEKS                       R28 R6 K46 ["Component"]
      180 LOADK                            R30 K47 ["PluginEntry"]
      181 NAMECALL                         R28 R28 K48 ["extend"]
      183 CALL                             R28 2 1
      184 DUPCLOSURE                       R29 K49 [PROTO_13]
      185 CAPTURE                          VAL R8
      186 CAPTURE                          VAL R15
      187 CAPTURE                          VAL R3
      188 CAPTURE                          VAL R5
      189 CAPTURE                          VAL R0
      190 CAPTURE                          VAL R4
      191 SETTABLEKS                       R29 R28 K50 ["init"]
      193 DUPCLOSURE                       R29 K51 [PROTO_14]
      194 CAPTURE                          VAL R9
      195 SETTABLEKS                       R29 R28 K52 ["getDerivedStateFromProps"]
      197 DUPCLOSURE                       R29 K53 [PROTO_16]
      198 CAPTURE                          VAL R9
      199 CAPTURE                          VAL R8
      200 CAPTURE                          VAL R15
      201 CAPTURE                          VAL R6
      202 CAPTURE                          VAL R24
      203 CAPTURE                          VAL R25
      204 CAPTURE                          VAL R18
      205 CAPTURE                          VAL R22
      206 CAPTURE                          VAL R27
      207 CAPTURE                          VAL R21
      208 CAPTURE                          VAL R20
      209 CAPTURE                          VAL R19
      210 SETTABLEKS                       R29 R28 K54 ["render"]
      212 MOVE                             R29 R11
      213 DUPTABLE                         R30 K59 [{"Navigation", "Localization", "Stylizer", "API", "Analytics", "PluginManagementApi"}]
      214 SETTABLEKS                       R12 R30 K25 ["Navigation"]
      216 GETTABLEKS                       R31 R10 K55 ["Localization"]
      218 SETTABLEKS                       R31 R30 K55 ["Localization"]
      220 GETTABLEKS                       R31 R10 K56 ["Stylizer"]
      222 SETTABLEKS                       R31 R30 K56 ["Stylizer"]
      224 GETTABLEKS                       R31 R10 K57 ["API"]
      226 SETTABLEKS                       R31 R30 K57 ["API"]
      228 GETTABLEKS                       R31 R10 K58 ["Analytics"]
      230 SETTABLEKS                       R31 R30 K58 ["Analytics"]
      232 SETTABLEKS                       R26 R30 K42 ["PluginManagementApi"]
      234 CALL                             R29 1 1
      235 MOVE                             R30 R28
      236 CALL                             R29 1 1
      237 MOVE                             R28 R29
      238 DUPCLOSURE                       R29 K60 [PROTO_20]
      239 CAPTURE                          VAL R23
      240 CAPTURE                          VAL R13
      241 CAPTURE                          VAL R14
      242 GETTABLEKS                       R30 R7 K61 ["connect"]
      244 LOADNIL                          R31
      245 MOVE                             R32 R29
      246 CALL                             R30 2 1
      247 MOVE                             R31 R28
      248 CALL                             R30 1 -1
      249 RETURN                           R30 -1
