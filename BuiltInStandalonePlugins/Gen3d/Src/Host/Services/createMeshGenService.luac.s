PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["CreatorType"]
        4 GETIMPORT                        R1 K5 [Enum.CreatorType.Group]
        6 JUMPIFNOTEQ                      R0 R1 ; [+15]
        8 GETIMPORT                        R0 K1 [game]
       10 GETTABLEKS                       R0 R0 K6 ["CreatorId"]
       12 LOADN                            R1 0
       13 JUMPIFNOTLT                      R1 R0 ; [+8]
       15 GETIMPORT                        R0 K8 [Enum.AssetCreatorType.Group]
       17 GETIMPORT                        R1 K1 [game]
       19 GETTABLEKS                       R1 R1 K6 ["CreatorId"]
       21 RETURN                           R0 2
       22 GETIMPORT                        R0 K10 [Enum.AssetCreatorType.User]
       24 GETUPVAL                         R1 0
       25 NAMECALL                         R1 R1 K11 ["GetUserId"]
       27 CALL                             R1 1 -1
       28 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["PostAsyncFullUrl"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETTABLEKS                       R1 R1 K1 ["APIS_URL"]
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["AssetPermissionOps"]
       10 GETTABLEKS                       R2 R2 K3 ["createChecker"]
       12 MOVE                             R3 R1
       13 GETUPVAL                         R4 2
       14 GETUPVAL                         R5 3
       15 NAMECALL                         R5 R5 K4 ["GetUserId"]
       17 CALL                             R5 1 1
       18 GETIMPORT                        R6 K6 [game]
       20 GETTABLEKS                       R6 R6 K7 ["GameId"]
       22 CALL                             R2 4 1
       23 MOVE                             R3 R2
       24 MOVE                             R4 R0
       25 CALL                             R3 1 -1
       26 RETURN                           R3 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 NAMECALL                         R4 R4 K0 ["GetUserId"]
        5 CALL                             R4 1 -1
        6 NAMECALL                         R1 R1 K1 ["ExportInstanceToGlbAsync"]
        8 CALL                             R1 -1 -1
        9 RETURN                           R1 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["ExportMeshToGlbAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["LoadModelFromUrlAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_6:
        0 GETIMPORT                        R3 K1 [game]
        2 GETTABLEKS                       R3 R3 K2 ["CreatorType"]
        4 GETIMPORT                        R4 K5 [Enum.CreatorType.Group]
        6 JUMPIFNOTEQ                      R3 R4 ; [+15]
        8 GETIMPORT                        R3 K1 [game]
       10 GETTABLEKS                       R3 R3 K6 ["CreatorId"]
       12 LOADN                            R4 0
       13 JUMPIFNOTLT                      R4 R3 ; [+8]
       15 GETIMPORT                        R1 K8 [Enum.AssetCreatorType.Group]
       17 GETIMPORT                        R2 K1 [game]
       19 GETTABLEKS                       R2 R2 K6 ["CreatorId"]
       21 JUMP                             ; [+6]
       22 GETIMPORT                        R1 K10 [Enum.AssetCreatorType.User]
       24 GETUPVAL                         R2 0
       25 NAMECALL                         R2 R2 K11 ["GetUserId"]
       27 CALL                             R2 1 1
       28 GETUPVAL                         R3 1
       29 GETTABLEKS                       R3 R3 K12 ["GenerationUtils"]
       31 GETTABLEKS                       R3 R3 K13 ["cloneAsArchivable"]
       33 MOVE                             R4 R0
       34 CALL                             R3 1 1
       35 FASTCALL2K                       ASSERT R3 K14 ; [+5]
       37 MOVE                             R5 R3
       38 LOADK                            R6 K14 ["Failed to clone instance for asset publish"]
       39 GETIMPORT                        R4 K16 [assert]
       41 CALL                             R4 2 0
       42 GETUPVAL                         R4 2
       43 NEWTABLE                         R6 0 1
       45 MOVE                             R7 R3
       46 SETLIST                          R6 R7 1 [1]
       48 NAMECALL                         R4 R4 K17 ["SerializeInstances"]
       50 CALL                             R4 2 1
       51 NAMECALL                         R5 R3 K18 ["Destroy"]
       53 CALL                             R5 1 0
       54 GETUPVAL                         R5 3
       55 MOVE                             R7 R4
       56 DUPTABLE                         R8 K31 [{["AssetType"] = "Model", ["AssetName"] = "Gen3d texture source", ["Description"] = "Gen3d texture source", ["AssetId"] = 0, ["CreatorId"], ["CreatorType"], ["ContentType"] = "model/x-rbxm", ["Token"] = "", ["AdditionalParameters"]}]
       57 SETTABLEKS                       R2 R8 K6 ["CreatorId"]
       59 SETTABLEKS                       R1 R8 K2 ["CreatorType"]
       61 DUPTABLE                         R9 K34 [{["PublishAsPackage"] = False}]
       62 SETTABLEKS                       R9 R8 K30 ["AdditionalParameters"]
       64 NAMECALL                         R5 R5 K35 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParam"]
       66 CALL                             R5 3 1
       67 GETUPVAL                         R6 4
       68 GETTABLEKS                       R6 R6 K36 ["getFFlagTextureGenDebugLog"]
       70 CALL                             R6 0 1
       71 JUMPIFNOT                        R6 ; [+6]
       72 GETIMPORT                        R6 K38 [print]
       74 LOADK                            R7 K39 ["[Gen3d] publishInstanceAsAssetAsync AssetId:"]
       75 GETTABLEKS                       R8 R5 K24 ["AssetId"]
       77 CALL                             R6 2 0
       78 GETTABLEKS                       R6 R5 K24 ["AssetId"]
       80 RETURN                           R6 1

PROTO_7:
        0 DUPTABLE                         R0 K5 [{"checkAssetPermissionsAsync", "exportInstanceToGlbAsync", "exportMeshToGlbAsync", "loadModelFromUrlAsync", "publishInstanceAsAssetAsync"}]
        1 DUPCLOSURE                       R1 K6 [PROTO_2]
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 SETTABLEKS                       R1 R0 K0 ["checkAssetPermissionsAsync"]
        8 DUPCLOSURE                       R1 K7 [PROTO_3]
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U3
       11 SETTABLEKS                       R1 R0 K1 ["exportInstanceToGlbAsync"]
       13 DUPCLOSURE                       R1 K8 [PROTO_4]
       14 CAPTURE                          UPVAL U4
       15 SETTABLEKS                       R1 R0 K2 ["exportMeshToGlbAsync"]
       17 DUPCLOSURE                       R1 K9 [PROTO_5]
       18 CAPTURE                          UPVAL U4
       19 SETTABLEKS                       R1 R0 K3 ["loadModelFromUrlAsync"]
       21 DUPCLOSURE                       R1 K10 [PROTO_6]
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U5
       25 CAPTURE                          UPVAL U6
       26 CAPTURE                          UPVAL U7
       27 SETTABLEKS                       R1 R0 K4 ["publishInstanceAsAssetAsync"]
       29 RETURN                           R0 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["GenerationService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K1 [game]
       15 LOADK                            R4 K5 ["PublishService"]
       16 NAMECALL                         R2 R2 K3 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K1 [game]
       21 LOADK                            R5 K6 ["StudioAssetService"]
       22 NAMECALL                         R3 R3 K3 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K1 [game]
       27 LOADK                            R6 K7 ["HttpRbxApiService"]
       28 NAMECALL                         R4 R4 K3 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K9 [script]
       33 LOADK                            R7 K10 ["Gen3d"]
       34 NAMECALL                         R5 R5 K11 ["FindFirstAncestor"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K13 [require]
       39 GETTABLEKS                       R7 R5 K14 ["Packages"]
       41 GETTABLEKS                       R7 R7 K15 ["Framework"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K13 [require]
       46 GETTABLEKS                       R8 R5 K14 ["Packages"]
       48 GETTABLEKS                       R8 R8 K16 ["Gen3dCore"]
       50 CALL                             R7 1 1
       51 GETIMPORT                        R8 K13 [require]
       53 GETTABLEKS                       R9 R5 K17 ["Bin"]
       55 GETTABLEKS                       R9 R9 K18 ["Common"]
       57 GETTABLEKS                       R9 R9 K19 ["defineLuaFlags"]
       59 CALL                             R8 1 1
       60 GETTABLEKS                       R9 R6 K20 ["Url"]
       62 DUPCLOSURE                       R10 K21 [PROTO_0]
       63 CAPTURE                          VAL R1
       64 DUPCLOSURE                       R11 K22 [PROTO_1]
       65 CAPTURE                          VAL R4
       66 DUPCLOSURE                       R12 K23 [PROTO_7]
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R7
       69 CAPTURE                          VAL R11
       70 CAPTURE                          VAL R1
       71 CAPTURE                          VAL R0
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R8
       75 RETURN                           R12 1
