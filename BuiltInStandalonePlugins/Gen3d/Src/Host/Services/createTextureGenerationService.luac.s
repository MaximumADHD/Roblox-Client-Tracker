PROTO_0:
        0 NEWTABLE                         R1 2 0
        2 FASTCALL1                        TYPEOF R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K1 [typeof]
        6 CALL                             R2 1 1
        7 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+21]
        9 GETTABLEKS                       R3 R0 K3 ["result"]
       11 FASTCALL1                        TYPEOF R3 ; [+2]
       12 GETIMPORT                        R2 K1 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+13]
       17 GETTABLEKS                       R2 R0 K3 ["result"]
       19 GETTABLEKS                       R2 R2 K4 ["modelGlbUrl"]
       21 SETTABLEKS                       R2 R1 K4 ["modelGlbUrl"]
       23 GETTABLEKS                       R2 R0 K3 ["result"]
       25 GETTABLEKS                       R2 R2 K5 ["modelRbxmUrl"]
       27 SETTABLEKS                       R2 R1 K5 ["modelRbxmUrl"]
       29 RETURN                           R1 1

PROTO_1:
        0 GETIMPORT                        R1 K1 [error]
        2 GETUPVAL                         R2 0
        3 GETIMPORT                        R3 K3 [select]
        5 LOADN                            R4 2
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K4 ["throwError"]
        9 MOVE                             R7 R0
       10 FASTPCALL                        pcall 2 ; [+2]
       11 GETIMPORT                        R5 K6 [pcall]
       13 CALL                             R5 2 -1
       14 CALL                             R3 -1 1
       15 LOADK                            R4 K7 ["Texture publish"]
       16 CALL                             R2 2 1
       17 LOADN                            R3 0
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateTexture"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K13 [{"assetId", "imageAssetId", "textPrompt", "model", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewId", "imageIndex", "keepExistingUv", "rotateMesh"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["assetId"]
        8 SETTABLEKS                       R3 R2 K3 ["assetId"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["imageAssetId"]
       13 SETTABLEKS                       R3 R2 K4 ["imageAssetId"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K5 ["textPrompt"]
       18 SETTABLEKS                       R3 R2 K5 ["textPrompt"]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K6 ["model"]
       23 SETTABLEKS                       R3 R2 K6 ["model"]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K7 ["cameraExtrinsic"]
       28 SETTABLEKS                       R3 R2 K7 ["cameraExtrinsic"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K8 ["cameraIntrinsic"]
       33 SETTABLEKS                       R3 R2 K8 ["cameraIntrinsic"]
       35 GETUPVAL                         R3 1
       36 GETTABLEKS                       R3 R3 K9 ["texturePreviewId"]
       38 SETTABLEKS                       R3 R2 K9 ["texturePreviewId"]
       40 GETUPVAL                         R3 1
       41 GETTABLEKS                       R3 R3 K10 ["imageIndex"]
       43 SETTABLEKS                       R3 R2 K10 ["imageIndex"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K11 ["keepExistingUv"]
       48 SETTABLEKS                       R3 R2 K11 ["keepExistingUv"]
       50 GETUPVAL                         R4 2
       51 GETTABLEKS                       R4 R4 K14 ["getFFlagGen3dRotateMeshServerSide"]
       53 CALL                             R4 0 1
       54 JUMPIFNOT                        R4 ; [+2]
       55 LOADB                            R3 1
       56 JUMP                             ; [+1]
       57 LOADNIL                          R3
       58 SETTABLEKS                       R3 R2 K12 ["rotateMesh"]
       60 SETTABLEKS                       R2 R1 K1 ["body"]
       62 CALL                             R0 1 1
       63 NAMECALL                         R0 R0 K15 ["sendAsync"]
       65 CALL                             R0 1 -1
       66 RETURN                           R0 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFEQKNIL                     R1 ; [+12]
        4 GETTABLEKS                       R1 R0 K1 ["imageAssetId"]
        6 JUMPIFNOTEQKNIL                  R1 ; [+8]
        8 DUPTABLE                         R1 K5 [{["ok"] = False, ["errorMessage"]}]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K6 ["TextureGenerationHintImage"]
       12 SETTABLEKS                       R2 R1 K4 ["errorMessage"]
       14 RETURN                           R1 1
       15 GETTABLEKS                       R1 R0 K7 ["glb"]
       17 JUMPIFEQKNIL                     R1 ; [+12]
       19 GETTABLEKS                       R1 R0 K8 ["assetId"]
       21 JUMPIFNOTEQKNIL                  R1 ; [+8]
       23 DUPTABLE                         R1 K5 [{["ok"] = False, ["errorMessage"]}]
       24 GETUPVAL                         R2 0
       25 GETTABLEKS                       R2 R2 K9 ["TextureGenerationMesh"]
       27 SETTABLEKS                       R2 R1 K4 ["errorMessage"]
       29 RETURN                           R1 1
       30 GETUPVAL                         R1 1
       31 GETTABLEKS                       R1 R1 K10 ["callWithOptions"]
       33 NEWCLOSURE                       R2 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 CAPTURE                          UPVAL U3
       37 NEWTABLE                         R3 0 0
       39 CALL                             R1 2 1
       40 GETTABLEKS                       R2 R1 K11 ["success"]
       42 JUMPIF                           R2 ; [+30]
       43 GETTABLEKS                       R3 R1 K12 ["httpDetails"]
       45 JUMPIFNOT                        R3 ; [+5]
       46 GETTABLEKS                       R2 R1 K12 ["httpDetails"]
       48 GETTABLEKS                       R2 R2 K13 ["statusCode"]
       50 JUMP                             ; [+1]
       51 LOADNIL                          R2
       52 DUPTABLE                         R3 K14 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       53 SETTABLEKS                       R2 R3 K13 ["statusCode"]
       55 GETUPVAL                         R4 4
       56 GETIMPORT                        R5 K16 [select]
       58 LOADN                            R6 2
       59 GETUPVAL                         R8 1
       60 GETTABLEKS                       R8 R8 K17 ["throwError"]
       62 MOVE                             R9 R1
       63 FASTPCALL                        pcall 2 ; [+2]
       64 GETIMPORT                        R7 K19 [pcall]
       66 CALL                             R7 2 -1
       67 CALL                             R5 -1 1
       68 LOADK                            R6 K20 ["Texture generation"]
       69 CALL                             R4 2 1
       70 SETTABLEKS                       R4 R3 K4 ["errorMessage"]
       72 RETURN                           R3 1
       73 DUPTABLE                         R2 K23 [{["ok"] = True, ["statusCode"], ["textureGenerationId"]}]
       74 GETTABLEKS                       R3 R1 K12 ["httpDetails"]
       76 GETTABLEKS                       R3 R3 K13 ["statusCode"]
       78 SETTABLEKS                       R3 R2 K13 ["statusCode"]
       80 GETTABLEKS                       R3 R1 K24 ["data"]
       82 GETTABLEKS                       R3 R3 K25 ["jobId"]
       84 SETTABLEKS                       R3 R2 K22 ["textureGenerationId"]
       86 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetTextureGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+30]
       12 GETTABLEKS                       R3 R1 K2 ["httpDetails"]
       14 JUMPIFNOT                        R3 ; [+5]
       15 GETTABLEKS                       R2 R1 K2 ["httpDetails"]
       17 GETTABLEKS                       R2 R2 K3 ["statusCode"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 DUPTABLE                         R3 K7 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       22 SETTABLEKS                       R2 R3 K3 ["statusCode"]
       24 GETUPVAL                         R4 2
       25 GETIMPORT                        R5 K9 [select]
       27 LOADN                            R6 2
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K10 ["throwError"]
       31 MOVE                             R9 R1
       32 FASTPCALL                        pcall 2 ; [+2]
       33 GETIMPORT                        R7 K12 [pcall]
       35 CALL                             R7 2 -1
       36 CALL                             R5 -1 1
       37 LOADK                            R6 K13 ["Texture generation"]
       38 CALL                             R4 2 1
       39 SETTABLEKS                       R4 R3 K6 ["errorMessage"]
       41 RETURN                           R3 1
       42 GETTABLEKS                       R3 R1 K14 ["data"]
       44 NEWTABLE                         R2 2 0
       46 FASTCALL1                        TYPEOF R3 ; [+3]
       47 MOVE                             R5 R3
       48 GETIMPORT                        R4 K16 [typeof]
       50 CALL                             R4 1 1
       51 JUMPIFNOTEQKS                    R4 K17 ["table"] ; [+21]
       53 GETTABLEKS                       R5 R3 K18 ["result"]
       55 FASTCALL1                        TYPEOF R5 ; [+2]
       56 GETIMPORT                        R4 K16 [typeof]
       58 CALL                             R4 1 1
       59 JUMPIFNOTEQKS                    R4 K17 ["table"] ; [+13]
       61 GETTABLEKS                       R4 R3 K18 ["result"]
       63 GETTABLEKS                       R4 R4 K19 ["modelGlbUrl"]
       65 SETTABLEKS                       R4 R2 K19 ["modelGlbUrl"]
       67 GETTABLEKS                       R4 R3 K18 ["result"]
       69 GETTABLEKS                       R4 R4 K20 ["modelRbxmUrl"]
       71 SETTABLEKS                       R4 R2 K20 ["modelRbxmUrl"]
       73 DUPTABLE                         R3 K23 [{["ok"] = True, ["statusCode"], ["status"], ["modelGlbUrl"], ["modelRbxmUrl"]}]
       74 GETTABLEKS                       R4 R1 K2 ["httpDetails"]
       76 GETTABLEKS                       R4 R4 K3 ["statusCode"]
       78 SETTABLEKS                       R4 R3 K3 ["statusCode"]
       80 GETTABLEKS                       R4 R1 K14 ["data"]
       82 GETTABLEKS                       R4 R4 K22 ["status"]
       84 SETTABLEKS                       R4 R3 K22 ["status"]
       86 GETTABLEKS                       R4 R2 K19 ["modelGlbUrl"]
       88 SETTABLEKS                       R4 R3 K19 ["modelGlbUrl"]
       90 GETTABLEKS                       R4 R2 K20 ["modelRbxmUrl"]
       92 SETTABLEKS                       R4 R3 K20 ["modelRbxmUrl"]
       94 RETURN                           R3 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointUploadTextureAsset"]
        3 DUPTABLE                         R1 K3 [{"id", "body"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 GETUPVAL                         R2 2
        8 SETTABLEKS                       R2 R1 K2 ["body"]
       10 CALL                             R0 1 1
       11 NAMECALL                         R0 R0 K4 ["sendAsync"]
       13 CALL                             R0 1 -1
       14 RETURN                           R0 -1

PROTO_7:
        0 GETIMPORT                        R1 K1 [game]
        2 GETTABLEKS                       R1 R1 K2 ["GameId"]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["getFFlagTextureGenAsyncAssetUpload"]
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+29]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K4 ["AssetUploadOps"]
       12 GETTABLEKS                       R2 R2 K5 ["publishAsync"]
       14 GETUPVAL                         R3 2
       15 DUPTABLE                         R4 K8 [{"generationId", "universeId"}]
       16 SETTABLEKS                       R0 R4 K6 ["generationId"]
       18 LOADN                            R6 0
       19 JUMPIFNOTLT                      R6 R1 ; [+3]
       21 MOVE                             R5 R1
       22 JUMP                             ; [+1]
       23 LOADNIL                          R5
       24 SETTABLEKS                       R5 R4 K7 ["universeId"]
       26 DUPTABLE                         R5 K11 [{"throwError", "debugLog"}]
       27 GETUPVAL                         R6 3
       28 SETTABLEKS                       R6 R5 K9 ["throwError"]
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K12 ["getFFlagTextureGenDebugLog"]
       33 CALL                             R6 0 1
       34 SETTABLEKS                       R6 R5 K10 ["debugLog"]
       36 CALL                             R2 3 -1
       37 RETURN                           R2 -1
       38 LOADN                            R3 0
       39 JUMPIFNOTLT                      R3 R1 ; [+5]
       41 DUPTABLE                         R2 K13 [{"universeId"}]
       42 SETTABLEKS                       R1 R2 K7 ["universeId"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R2
       46 GETUPVAL                         R3 4
       47 GETTABLEKS                       R3 R3 K14 ["callWithOptions"]
       49 NEWCLOSURE                       R4 P0
       50 CAPTURE                          UPVAL U5
       51 CAPTURE                          VAL R0
       52 CAPTURE                          VAL R2
       53 NEWTABLE                         R5 0 0
       55 CALL                             R3 2 1
       56 GETTABLEKS                       R4 R3 K15 ["success"]
       58 JUMPIF                           R4 ; [+6]
       59 GETUPVAL                         R4 4
       60 GETTABLEKS                       R4 R4 K9 ["throwError"]
       62 MOVE                             R5 R3
       63 CALL                             R4 1 -1
       64 RETURN                           R4 -1
       65 GETTABLEKS                       R4 R3 K16 ["data"]
       67 GETTABLEKS                       R4 R4 K17 ["assetId"]
       69 FASTCALL2K                       ASSERT R4 K18 ; [+5]
       71 MOVE                             R6 R4
       72 LOADK                            R7 K18 ["Expected assetId in response from postUploadTextureAssetAsync"]
       73 GETIMPORT                        R5 K20 [assert]
       75 CALL                             R5 2 0
       76 DUPTABLE                         R5 K21 [{"assetId", "generationId"}]
       77 SETTABLEKS                       R4 R5 K17 ["assetId"]
       79 SETTABLEKS                       R0 R5 K6 ["generationId"]
       81 RETURN                           R5 1

PROTO_8:
        0 GETIMPORT                        R1 K1 [game]
        2 LOADK                            R3 K2 ["rbxassetid://%*"]
        3 MOVE                             R5 R0
        4 NAMECALL                         R3 R3 K3 ["format"]
        6 CALL                             R3 2 1
        7 NAMECALL                         R1 R1 K4 ["GetObjectsAsync"]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETTABLEKS                       R0 R0 K0 ["TextureGeneration"]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 1
        6 DUPTABLE                         R2 K5 [{"startAsync", "getStatusAsync", "publishAssetAsync", "loadAssetAsync"}]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 SETTABLEKS                       R3 R2 K1 ["startAsync"]
       15 NEWCLOSURE                       R3 P1
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U5
       19 SETTABLEKS                       R3 R2 K2 ["getStatusAsync"]
       21 NEWCLOSURE                       R3 P2
       22 CAPTURE                          UPVAL U6
       23 CAPTURE                          UPVAL U4
       24 CAPTURE                          VAL R1
       25 CAPTURE                          UPVAL U7
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          VAL R0
       28 SETTABLEKS                       R3 R2 K3 ["publishAssetAsync"]
       30 DUPCLOSURE                       R3 K6 [PROTO_8]
       31 SETTABLEKS                       R3 R2 K4 ["loadAssetAsync"]
       33 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["OpenApiCubeGenerationGateway"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["StudioEndpointUtil"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Host"]
       36 GETTABLEKS                       R5 R5 K13 ["Services"]
       38 GETTABLEKS                       R5 R5 K14 ["createAssetUploadApi"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K9 ["Src"]
       45 GETTABLEKS                       R6 R6 K10 ["Util"]
       47 GETTABLEKS                       R6 R6 K15 ["createGatewayClient"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K16 ["Bin"]
       54 GETTABLEKS                       R7 R7 K17 ["Common"]
       56 GETTABLEKS                       R7 R7 K18 ["defineLuaFlags"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K9 ["Src"]
       63 GETTABLEKS                       R8 R8 K10 ["Util"]
       65 GETTABLEKS                       R8 R8 K19 ["formatBackendError"]
       67 CALL                             R7 1 1
       68 GETTABLEKS                       R8 R1 K20 ["Constants"]
       70 GETTABLEKS                       R8 R8 K21 ["AssetRequiredErrors"]
       72 DUPCLOSURE                       R9 K22 [PROTO_0]
       73 DUPCLOSURE                       R10 K23 [PROTO_1]
       74 CAPTURE                          VAL R7
       75 CAPTURE                          VAL R3
       76 DUPCLOSURE                       R11 K24 [PROTO_9]
       77 CAPTURE                          VAL R5
       78 CAPTURE                          VAL R4
       79 CAPTURE                          VAL R8
       80 CAPTURE                          VAL R3
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R6
       84 CAPTURE                          VAL R10
       85 RETURN                           R11 1
