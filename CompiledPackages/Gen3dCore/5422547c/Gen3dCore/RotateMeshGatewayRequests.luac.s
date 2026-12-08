PROTO_0:
        0 GETTABLEKS                       R3 R0 K0 ["buildRequest"]
        2 LOADK                            R4 K1 ["POST"]
        3 LOADK                            R5 K2 ["apis"]
        4 MOVE                             R6 R1
        5 LOADK                            R7 K3 ["cube-generation-gateway"]
        6 LOADNIL                          R8
        7 CALL                             R3 5 1
        8 LOADK                            R5 K4 ["robloxctx-rcc"]
        9 GETTABLEKS                       R6 R2 K5 ["robloxctxRcc"]
       11 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       13 CALL                             R3 3 1
       14 LOADK                            R5 K7 ["roblox-universe-id"]
       15 GETTABLEKS                       R6 R2 K8 ["robloxUniverseId"]
       17 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       19 CALL                             R3 3 1
       20 LOADK                            R5 K9 ["robloxctx-authenticated-userid"]
       21 GETTABLEKS                       R6 R2 K10 ["robloxctxAuthenticatedUserid"]
       23 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       25 CALL                             R3 3 1
       26 LOADK                            R5 K11 ["roblox-place-id"]
       27 GETTABLEKS                       R6 R2 K12 ["robloxPlaceId"]
       29 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       31 CALL                             R3 3 1
       32 LOADK                            R5 K13 ["roblox-game-id"]
       33 GETTABLEKS                       R6 R2 K14 ["robloxGameId"]
       35 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       37 CALL                             R3 3 1
       38 LOADK                            R5 K15 ["Roblox-Api-Key"]
       39 GETTABLEKS                       R6 R2 K16 ["robloxApiKey"]
       41 NAMECALL                         R3 R3 K6 ["addHeaderParameter"]
       43 CALL                             R3 3 -1
       44 RETURN                           R3 -1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 LOADK                            R5 K0 ["/api/v1/texture-generations"]
        3 MOVE                             R6 R1
        4 CALL                             R3 3 1
        5 LOADK                            R5 K1 ["Model"]
        6 GETTABLEKS                       R6 R1 K2 ["model"]
        8 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       10 CALL                             R3 3 1
       11 LOADK                            R5 K4 ["Glb"]
       12 GETTABLEKS                       R6 R1 K5 ["glb"]
       14 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       16 CALL                             R3 3 1
       17 LOADK                            R5 K6 ["AssetId"]
       18 GETTABLEKS                       R6 R1 K7 ["assetId"]
       20 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       22 CALL                             R3 3 1
       23 LOADK                            R5 K8 ["Image"]
       24 GETTABLEKS                       R6 R1 K9 ["image"]
       26 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       28 CALL                             R3 3 1
       29 LOADK                            R5 K10 ["ImageAssetId"]
       30 GETTABLEKS                       R6 R1 K11 ["imageAssetId"]
       32 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       34 CALL                             R3 3 1
       35 LOADK                            R5 K12 ["TextPrompt"]
       36 GETTABLEKS                       R6 R1 K13 ["textPrompt"]
       38 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       40 CALL                             R3 3 1
       41 LOADK                            R5 K14 ["CameraExtrinsic"]
       42 GETTABLEKS                       R6 R1 K15 ["cameraExtrinsic"]
       44 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       46 CALL                             R3 3 1
       47 LOADK                            R5 K16 ["CameraIntrinsic"]
       48 GETTABLEKS                       R6 R1 K17 ["cameraIntrinsic"]
       50 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       52 CALL                             R3 3 1
       53 LOADK                            R5 K18 ["AdminOptions"]
       54 GETTABLEKS                       R6 R1 K19 ["adminOptions"]
       56 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       58 CALL                             R3 3 1
       59 LOADK                            R5 K20 ["TexturePreviewId"]
       60 GETTABLEKS                       R6 R1 K21 ["texturePreviewId"]
       62 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       64 CALL                             R3 3 1
       65 LOADK                            R5 K22 ["ImageIndex"]
       66 GETTABLEKS                       R6 R1 K23 ["imageIndex"]
       68 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       70 CALL                             R3 3 1
       71 LOADK                            R5 K24 ["KeepExistingUv"]
       72 GETTABLEKS                       R6 R1 K25 ["keepExistingUv"]
       74 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       76 CALL                             R3 3 1
       77 LOADK                            R5 K26 ["rotateMesh"]
       78 MOVE                             R6 R2
       79 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       81 CALL                             R3 3 1
       82 GETTABLEKS                       R5 R0 K27 ["makeIdentity"]
       84 CALL                             R5 0 -1
       85 NAMECALL                         R3 R3 K28 ["sendAsync"]
       87 CALL                             R3 -1 -1
       88 RETURN                           R3 -1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 LOADK                            R5 K0 ["/api/v1/segment-mesh"]
        3 MOVE                             R6 R1
        4 CALL                             R3 3 1
        5 LOADK                            R5 K1 ["Mesh"]
        6 GETTABLEKS                       R6 R1 K2 ["mesh"]
        8 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       10 CALL                             R3 3 1
       11 LOADK                            R5 K4 ["AssetId"]
       12 GETTABLEKS                       R6 R1 K5 ["assetId"]
       14 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       16 CALL                             R3 3 1
       17 LOADK                            R5 K6 ["Parts"]
       18 GETTABLEKS                       R6 R1 K7 ["parts"]
       20 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       22 CALL                             R3 3 1
       23 LOADK                            R5 K8 ["PredefinedSchema"]
       24 GETTABLEKS                       R6 R1 K9 ["predefinedSchema"]
       26 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       28 CALL                             R3 3 1
       29 LOADK                            R5 K10 ["AdminOptions"]
       30 GETTABLEKS                       R6 R1 K11 ["adminOptions"]
       32 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       34 CALL                             R3 3 1
       35 LOADK                            R5 K12 ["rotateMesh"]
       36 MOVE                             R6 R2
       37 NAMECALL                         R3 R3 K3 ["addFormParameter"]
       39 CALL                             R3 3 1
       40 GETTABLEKS                       R5 R0 K13 ["makeIdentity"]
       42 CALL                             R5 0 -1
       43 NAMECALL                         R3 R3 K14 ["sendAsync"]
       45 CALL                             R3 -1 -1
       46 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 NEWTABLE                         R1 2 0
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R2 R1 K2 ["postGenerateTextureAsync"]
        8 DUPCLOSURE                       R2 K3 [PROTO_2]
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R2 R1 K4 ["postGenerateSegmentMeshAsync"]
       12 RETURN                           R1 1
