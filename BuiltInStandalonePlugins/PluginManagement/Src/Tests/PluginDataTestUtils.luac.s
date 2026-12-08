PROTO_0:
        0 DUPTABLE                         R2 K7 [{[1], ["CreatorTargetId"], ["Name"], ["CreatorType"] = "User", ["HasVerifiedBadge"] = False}]
        1 SETTABLEKS                       R0 R2 K0 ["Id"]
        3 SETTABLEKS                       R0 R2 K1 ["CreatorTargetId"]
        5 SETTABLEKS                       R1 R2 K2 ["Name"]
        7 RETURN                           R2 1

PROTO_1:
        0 DUPTABLE                         R2 K15 [{[1], ["installedVersion"] = 1, ["latestVersion"] = 1, ["name"] = "", ["description"] = "", ["creator"], ["enabled"] = True, ["isModerated"] = False, ["autoUpdateEnabled"] = False, ["updated"] = "2025-09-01T07:47:46Z"}]
        1 SETTABLEKS                       R0 R2 K0 ["assetId"]
        3 SETTABLEKS                       R1 R2 K7 ["creator"]
        5 RETURN                           R2 1

PROTO_2:
        0 DUPTABLE                         R1 K10 [{[1] = "", ["AssetVersion"] = 1, ["Enabled"] = True, ["Moderated"] = False, ["LatestVersion"] = 1, ["AutoUpdate"] = False}]
        1 RETURN                           R1 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL1                        TOSTRING R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K1 [tostring]
       10 CALL                             R7 1 1
       11 DUPTABLE                         R8 K12 [{["Name"] = "", ["AssetVersion"] = 1, ["Enabled"] = True, ["Moderated"] = False, ["LatestVersion"] = 1, ["AutoUpdate"] = False}]
       12 SETTABLE                         R8 R1 R7
       13 FORGLOOP                         R2 2 ; [-8]
       15 RETURN                           R1 1

PROTO_4:
        0 DUPTABLE                         R5 K7 [{[1], ["AssetId"], ["Path"], ["RealPath"], ["IsDirectory"] = True, ["AccessMode"]}]
        1 SETTABLEKS                       R0 R5 K0 ["PluginId"]
        3 SETTABLEKS                       R1 R5 K1 ["AssetId"]
        5 SETTABLEKS                       R2 R5 K2 ["Path"]
        7 SETTABLEKS                       R3 R5 K3 ["RealPath"]
        9 MOVE                             R6 R4
       10 JUMPIF                           R6 ; [+2]
       11 GETIMPORT                        R6 K11 [Enum.VirtualFileAccessMode.Read]
       13 SETTABLEKS                       R6 R5 K6 ["AccessMode"]
       15 RETURN                           R5 1

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL1                        TONUMBER R5 ; [+3]
        7 MOVE                             R8 R5
        8 GETIMPORT                        R7 K1 [tonumber]
       10 CALL                             R7 1 1
       11 FASTCALL2K                       ASSERT R7 K2 ; [+5]
       13 MOVE                             R9 R7
       14 LOADK                            R10 K2 ["Expected assetId to be valid number"]
       15 GETIMPORT                        R8 K4 [assert]
       17 CALL                             R8 2 0
       18 DUPTABLE                         R8 K18 [{["assetId"], ["installedVersion"], ["latestVersion"], ["name"], ["description"] = "", ["creator"] = , ["enabled"], ["isModerated"], ["autoUpdateEnabled"], ["updated"] = "2025-09-01T07:47:46Z"}]
       19 SETTABLEKS                       R7 R8 K5 ["assetId"]
       21 GETTABLEKS                       R9 R6 K19 ["AssetVersion"]
       23 SETTABLEKS                       R9 R8 K6 ["installedVersion"]
       25 GETTABLEKS                       R9 R6 K20 ["LatestVersion"]
       27 SETTABLEKS                       R9 R8 K7 ["latestVersion"]
       29 GETTABLEKS                       R9 R6 K21 ["Name"]
       31 SETTABLEKS                       R9 R8 K8 ["name"]
       33 GETTABLEKS                       R9 R6 K22 ["Enabled"]
       35 SETTABLEKS                       R9 R8 K13 ["enabled"]
       37 GETTABLEKS                       R9 R6 K23 ["Moderated"]
       39 SETTABLEKS                       R9 R8 K14 ["isModerated"]
       41 GETTABLEKS                       R9 R6 K24 ["AutoUpdate"]
       43 SETTABLEKS                       R9 R8 K15 ["autoUpdateEnabled"]
       45 FASTCALL2                        TABLE_INSERT R1 R8 ; [+5]
       47 MOVE                             R10 R1
       48 MOVE                             R11 R8
       49 GETIMPORT                        R9 K27 [table.insert]
       51 CALL                             R9 2 0
       52 FORGLOOP                         R2 2 ; [-47]
       54 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["mark"]
        3 CALL                             R2 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 GETIMPORT                        R3 K1 [ipairs]
        4 MOVE                             R4 R1
        5 CALL                             R3 1 3
        6 FORGPREP_INEXT                   R3
        7 GETTABLEKS                       R8 R7 K2 ["assetId"]
        9 GETIMPORT                        R9 K5 [table.clone]
       11 MOVE                             R10 R7
       12 CALL                             R9 1 1
       13 SETTABLE                         R9 R2 R8
       14 FORGLOOP                         R3 2 [inext] ; [-8]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K6 ["new"]
       19 CALL                             R3 0 1
       20 GETTABLEKS                       R4 R0 K7 ["changed"]
       22 NEWCLOSURE                       R6 P0
       23 CAPTURE                          VAL R3
       24 NAMECALL                         R4 R4 K8 ["connect"]
       26 CALL                             R4 2 1
       27 GETUPVAL                         R7 1
       28 MOVE                             R8 R2
       29 CALL                             R7 1 -1
       30 NAMECALL                         R5 R0 K9 ["dispatch"]
       32 CALL                             R5 -1 0
       33 NAMECALL                         R5 R3 K10 ["waitAndReset"]
       35 CALL                             R5 1 0
       36 NAMECALL                         R5 R4 K11 ["disconnect"]
       38 CALL                             R5 1 0
       39 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["mark"]
        3 CALL                             R2 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R3 R0 K1 ["changed"]
        6 NEWCLOSURE                       R5 P0
        7 CAPTURE                          VAL R2
        8 NAMECALL                         R3 R3 K2 ["connect"]
       10 CALL                             R3 2 1
       11 GETUPVAL                         R6 1
       12 MOVE                             R7 R1
       13 CALL                             R6 1 -1
       14 NAMECALL                         R4 R0 K3 ["dispatch"]
       16 CALL                             R4 -1 0
       17 NAMECALL                         R4 R2 K4 ["waitAndReset"]
       19 CALL                             R4 1 0
       20 NAMECALL                         R4 R3 K5 ["disconnect"]
       22 CALL                             R4 1 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R1
        2 CALL                             R4 1 -1
        3 NAMECALL                         R2 R0 K0 ["dispatch"]
        5 CALL                             R2 -1 0
        6 NEWTABLE                         R2 0 0
        8 MOVE                             R3 R1
        9 LOADNIL                          R4
       10 LOADNIL                          R5
       11 FORGPREP                         R3
       12 GETTABLEKS                       R9 R7 K1 ["AssetId"]
       14 FASTCALL1                        TONUMBER R9 ; [+2]
       15 GETIMPORT                        R8 K3 [tonumber]
       17 CALL                             R8 1 1
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R9 R9 K4 ["LOCAL_PLUGIN_ASSET_ID"]
       21 JUMPIFNOTEQ                      R8 R9 ; [+17]
       23 GETTABLEKS                       R8 R7 K5 ["PluginId"]
       25 DUPTABLE                         R9 K9 [{"pluginId", "name", "description"}]
       26 GETTABLEKS                       R10 R7 K5 ["PluginId"]
       28 SETTABLEKS                       R10 R9 K6 ["pluginId"]
       30 GETTABLEKS                       R10 R7 K5 ["PluginId"]
       32 SETTABLEKS                       R10 R9 K7 ["name"]
       34 GETTABLEKS                       R10 R7 K5 ["PluginId"]
       36 SETTABLEKS                       R10 R9 K8 ["description"]
       38 SETTABLE                         R9 R2 R8
       39 FORGLOOP                         R3 2 ; [-28]
       41 GETUPVAL                         R5 2
       42 MOVE                             R6 R2
       43 CALL                             R5 1 -1
       44 NAMECALL                         R3 R0 K0 ["dispatch"]
       46 CALL                             R3 -1 0
       47 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R2
        2 CALL                             R3 1 1
        3 GETUPVAL                         R4 1
        4 MOVE                             R5 R0
        5 MOVE                             R6 R3
        6 CALL                             R4 2 0
        7 MOVE                             R6 R2
        8 NAMECALL                         R4 R1 K0 ["setMockData"]
       10 CALL                             R4 2 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R2
        3 CALL                             R3 2 0
        4 MOVE                             R3 R2
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 FORGPREP                         R3
        8 MOVE                             R10 R6
        9 MOVE                             R11 R7
       10 NAMECALL                         R8 R1 K0 ["setMockPermissions"]
       12 CALL                             R8 3 0
       13 FORGLOOP                         R3 2 ; [-6]
       15 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R2 R0 K0 ["Develop"]
        2 GETTABLEKS                       R2 R2 K1 ["V1"]
        4 GETTABLEKS                       R2 R2 K2 ["plugin"]
        6 MOVE                             R3 R1
        7 CALL                             R2 1 1
        8 NAMECALL                         R2 R2 K3 ["getUrl"]
       10 CALL                             R2 1 -1
       11 RETURN                           R2 -1

PROTO_14:
        0 LENGTH                           R3 R0
        1 JUMPIFEQKN                       R3 K0 [1] ; [+2]
        3 LOADB                            R2 0 +1
        4 LOADB                            R2 1
        5 FASTCALL2K                       ASSERT R2 K1 ; [+4]
        7 LOADK                            R3 K1 ["generatePluginInfoBody only supports 1 asset"]
        8 GETIMPORT                        R1 K3 [assert]
       10 CALL                             R1 2 0
       11 GETTABLEN                        R1 R0 1
       12 GETTABLEKS                       R1 R1 K4 ["assetId"]
       14 GETTABLEN                        R2 R0 1
       15 GETTABLEKS                       R2 R2 K5 ["name"]
       17 LOADK                            R3 K6 ["{\n    \"data\": [\n        {\n            \"id\": %d,\n            \"name\": \"%s\",\n            \"description\": \"bar\",\n            \"commentsEnabled\": false,\n            \"versionId\": 1,\n            \"created\": \"2019-03-17T19:28:52.967Z\",\n            \"updated\": \"2025-09-01T07:47:46.463Z\"\n        }\n    ]\n}\n"]
       18 MOVE                             R5 R1
       19 MOVE                             R6 R2
       20 NAMECALL                         R3 R3 K7 ["format"]
       22 CALL                             R3 3 1
       23 RETURN                           R3 1

PROTO_15:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R10 R7 K0 ["assetId"]
        8 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       10 MOVE                             R9 R2
       11 GETIMPORT                        R8 K3 [table.insert]
       13 CALL                             R8 2 0
       14 FORGLOOP                         R3 2 ; [-9]
       16 GETTABLEKS                       R3 R0 K4 ["Develop"]
       18 GETTABLEKS                       R3 R3 K5 ["V1"]
       20 GETTABLEKS                       R3 R3 K6 ["plugin"]
       22 MOVE                             R4 R2
       23 CALL                             R3 1 1
       24 NAMECALL                         R3 R3 K7 ["getUrl"]
       26 CALL                             R3 1 1
       27 LENGTH                           R7 R1
       28 JUMPIFEQKN                       R7 K8 [1] ; [+2]
       30 LOADB                            R6 0 +1
       31 LOADB                            R6 1
       32 FASTCALL2K                       ASSERT R6 K9 ; [+4]
       34 LOADK                            R7 K9 ["generatePluginInfoBody only supports 1 asset"]
       35 GETIMPORT                        R5 K11 [assert]
       37 CALL                             R5 2 0
       38 GETTABLEN                        R5 R1 1
       39 GETTABLEKS                       R5 R5 K0 ["assetId"]
       41 GETTABLEN                        R6 R1 1
       42 GETTABLEKS                       R6 R6 K12 ["name"]
       44 LOADK                            R7 K13 ["{\n    \"data\": [\n        {\n            \"id\": %d,\n            \"name\": \"%s\",\n            \"description\": \"bar\",\n            \"commentsEnabled\": false,\n            \"versionId\": 1,\n            \"created\": \"2019-03-17T19:28:52.967Z\",\n            \"updated\": \"2025-09-01T07:47:46.463Z\"\n        }\n    ]\n}\n"]
       45 MOVE                             R9 R5
       46 MOVE                             R10 R6
       47 NAMECALL                         R7 R7 K14 ["format"]
       49 CALL                             R7 3 1
       50 MOVE                             R4 R7
       51 MOVE                             R5 R3
       52 DUPTABLE                         R6 K22 [{["Body"], ["Success"] = True, ["StatusMessage"] = "OK", ["StatusCode"] = 200}]
       53 SETTABLEKS                       R4 R6 K15 ["Body"]
       55 RETURN                           R5 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Actions"]
       15 GETTABLEKS                       R2 R2 K7 ["SetAllPluginPermissions"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Src"]
       22 GETTABLEKS                       R3 R3 K6 ["Actions"]
       24 GETTABLEKS                       R3 R3 K8 ["SetAllFileAccessGrants"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K6 ["Actions"]
       33 GETTABLEKS                       R4 R4 K9 ["SetLoadedPluginData"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K5 ["Src"]
       40 GETTABLEKS                       R5 R5 K6 ["Actions"]
       42 GETTABLEKS                       R5 R5 K10 ["SetLoadedLocalPluginData"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K5 ["Src"]
       49 GETTABLEKS                       R6 R6 K11 ["Util"]
       51 GETTABLEKS                       R6 R6 K12 ["Constants"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K4 [require]
       56 GETTABLEKS                       R7 R0 K5 ["Src"]
       58 GETTABLEKS                       R7 R7 K11 ["Util"]
       60 GETTABLEKS                       R7 R7 K13 ["Types"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K4 [require]
       65 GETTABLEKS                       R8 R0 K5 ["Src"]
       67 GETTABLEKS                       R8 R8 K14 ["Tests"]
       69 GETTABLEKS                       R8 R8 K15 ["SyncFlag"]
       71 CALL                             R7 1 1
       72 DUPCLOSURE                       R8 K16 [PROTO_0]
       73 DUPCLOSURE                       R9 K17 [PROTO_1]
       74 DUPCLOSURE                       R10 K18 [PROTO_2]
       75 DUPCLOSURE                       R11 K19 [PROTO_3]
       76 DUPCLOSURE                       R12 K20 [PROTO_4]
       77 DUPCLOSURE                       R13 K21 [PROTO_5]
       78 DUPCLOSURE                       R14 K22 [PROTO_7]
       79 CAPTURE                          VAL R7
       80 CAPTURE                          VAL R3
       81 DUPCLOSURE                       R15 K23 [PROTO_9]
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R1
       84 DUPCLOSURE                       R16 K24 [PROTO_10]
       85 CAPTURE                          VAL R2
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R4
       88 DUPCLOSURE                       R17 K25 [PROTO_11]
       89 CAPTURE                          VAL R13
       90 CAPTURE                          VAL R14
       91 DUPCLOSURE                       R18 K26 [PROTO_12]
       92 CAPTURE                          VAL R15
       93 DUPCLOSURE                       R19 K27 [PROTO_13]
       94 DUPCLOSURE                       R20 K28 [PROTO_14]
       95 DUPCLOSURE                       R21 K29 [PROTO_15]
       96 DUPTABLE                         R22 K44 [{"generateCreator", "generatePluginData", "generateInstalledPluginData", "generateInstalledPluginDataMap", "generateFileAccessGrant", "pluginStoreDataFromInstalledPluginData", "loadStoreWithPluginList", "loadStoreWithPermissions", "loadStoreWithFileAccessGrants", "loadMockServiesAndStoreWithInstalledPluginData", "loadMockServicesAndStoreWithPluginPermissions", "generatePluginInfoUrl", "generatePluginInfoBody", "generatePluginInfoNetworkResponse"}]
       97 SETTABLEKS                       R8 R22 K30 ["generateCreator"]
       99 SETTABLEKS                       R9 R22 K31 ["generatePluginData"]
      101 SETTABLEKS                       R10 R22 K32 ["generateInstalledPluginData"]
      103 SETTABLEKS                       R11 R22 K33 ["generateInstalledPluginDataMap"]
      105 SETTABLEKS                       R12 R22 K34 ["generateFileAccessGrant"]
      107 SETTABLEKS                       R13 R22 K35 ["pluginStoreDataFromInstalledPluginData"]
      109 SETTABLEKS                       R14 R22 K36 ["loadStoreWithPluginList"]
      111 SETTABLEKS                       R15 R22 K37 ["loadStoreWithPermissions"]
      113 SETTABLEKS                       R16 R22 K38 ["loadStoreWithFileAccessGrants"]
      115 SETTABLEKS                       R17 R22 K39 ["loadMockServiesAndStoreWithInstalledPluginData"]
      117 SETTABLEKS                       R18 R22 K40 ["loadMockServicesAndStoreWithPluginPermissions"]
      119 SETTABLEKS                       R19 R22 K41 ["generatePluginInfoUrl"]
      121 SETTABLEKS                       R20 R22 K42 ["generatePluginInfoBody"]
      123 SETTABLEKS                       R21 R22 K43 ["generatePluginInfoNetworkResponse"]
      125 RETURN                           R22 1
