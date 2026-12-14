PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R2 K1 [select]
        3 LOADN                            R3 2
        4 GETUPVAL                         R5 1
        5 GETTABLEKS                       R5 R5 K2 ["throwError"]
        7 MOVE                             R6 R0
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R4 K4 [pcall]
       11 CALL                             R4 2 -1
       12 CALL                             R2 -1 1
       13 LOADK                            R3 K5 ["Texture preview"]
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateTexturePreview"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K14 [{"assetId", "imageAssetId", "textPrompt", "n", "temperature", "controlStrength", "resolution", "cameraExtrinsic", "cameraIntrinsic", "partialResults", "previewResolution"}]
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
       21 GETTABLEKS                       R3 R3 K6 ["n"]
       23 SETTABLEKS                       R3 R2 K6 ["n"]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K7 ["temperature"]
       28 SETTABLEKS                       R3 R2 K7 ["temperature"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K8 ["controlStrength"]
       33 SETTABLEKS                       R3 R2 K8 ["controlStrength"]
       35 GETUPVAL                         R3 1
       36 GETTABLEKS                       R3 R3 K9 ["resolution"]
       38 SETTABLEKS                       R3 R2 K9 ["resolution"]
       40 GETUPVAL                         R3 1
       41 GETTABLEKS                       R3 R3 K10 ["cameraExtrinsic"]
       43 SETTABLEKS                       R3 R2 K10 ["cameraExtrinsic"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K11 ["cameraIntrinsic"]
       48 SETTABLEKS                       R3 R2 K11 ["cameraIntrinsic"]
       50 GETUPVAL                         R3 1
       51 GETTABLEKS                       R3 R3 K12 ["partialResults"]
       53 SETTABLEKS                       R3 R2 K12 ["partialResults"]
       55 GETUPVAL                         R3 1
       56 GETTABLEKS                       R3 R3 K13 ["previewResolution"]
       58 SETTABLEKS                       R3 R2 K13 ["previewResolution"]
       60 SETTABLEKS                       R2 R1 K1 ["body"]
       62 CALL                             R0 1 1
       63 NAMECALL                         R0 R0 K15 ["sendAsync"]
       65 CALL                             R0 1 -1
       66 RETURN                           R0 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["image"]
        2 JUMPIFEQKNIL                     R1 ; [+5]
        4 GETTABLEKS                       R1 R0 K1 ["imageAssetId"]
        6 JUMPIFEQKNIL                     R1 ; [+9]
        8 GETTABLEKS                       R1 R0 K2 ["glb"]
       10 JUMPIFEQKNIL                     R1 ; [+12]
       12 GETTABLEKS                       R1 R0 K3 ["assetId"]
       14 JUMPIFNOTEQKNIL                  R1 ; [+8]
       16 DUPTABLE                         R1 K7 [{["ok"] = False, ["errorMessage"]}]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K8 ["TexturePreviewInputs"]
       20 SETTABLEKS                       R2 R1 K6 ["errorMessage"]
       22 RETURN                           R1 1
       23 GETUPVAL                         R1 1
       24 GETTABLEKS                       R1 R1 K9 ["callWithOptions"]
       26 NEWCLOSURE                       R2 P0
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          VAL R0
       29 NEWTABLE                         R3 0 0
       31 CALL                             R1 2 1
       32 GETTABLEKS                       R2 R1 K10 ["success"]
       34 JUMPIF                           R2 ; [+30]
       35 DUPTABLE                         R2 K12 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       36 GETTABLEKS                       R4 R1 K13 ["httpDetails"]
       38 JUMPIFNOT                        R4 ; [+5]
       39 GETTABLEKS                       R3 R1 K13 ["httpDetails"]
       41 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       43 JUMP                             ; [+1]
       44 LOADNIL                          R3
       45 SETTABLEKS                       R3 R2 K11 ["statusCode"]
       47 GETUPVAL                         R3 3
       48 GETIMPORT                        R4 K15 [select]
       50 LOADN                            R5 2
       51 GETUPVAL                         R7 1
       52 GETTABLEKS                       R7 R7 K16 ["throwError"]
       54 MOVE                             R8 R1
       55 FASTPCALL                        pcall 2 ; [+2]
       56 GETIMPORT                        R6 K18 [pcall]
       58 CALL                             R6 2 -1
       59 CALL                             R4 -1 1
       60 LOADK                            R5 K19 ["Texture preview"]
       61 CALL                             R3 2 1
       62 SETTABLEKS                       R3 R2 K6 ["errorMessage"]
       64 RETURN                           R2 1
       65 DUPTABLE                         R2 K22 [{["ok"] = True, ["statusCode"], ["texturePreviewId"]}]
       66 GETTABLEKS                       R3 R1 K13 ["httpDetails"]
       68 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       70 SETTABLEKS                       R3 R2 K11 ["statusCode"]
       72 GETTABLEKS                       R3 R1 K23 ["data"]
       74 GETTABLEKS                       R3 R3 K24 ["jobId"]
       76 SETTABLEKS                       R3 R2 K21 ["texturePreviewId"]
       78 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetTexturePreviewStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+30]
       12 DUPTABLE                         R2 K6 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       13 GETTABLEKS                       R4 R1 K7 ["httpDetails"]
       15 JUMPIFNOT                        R4 ; [+5]
       16 GETTABLEKS                       R3 R1 K7 ["httpDetails"]
       18 GETTABLEKS                       R3 R3 K4 ["statusCode"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K4 ["statusCode"]
       24 GETUPVAL                         R3 2
       25 GETIMPORT                        R4 K9 [select]
       27 LOADN                            R5 2
       28 GETUPVAL                         R7 0
       29 GETTABLEKS                       R7 R7 K10 ["throwError"]
       31 MOVE                             R8 R1
       32 FASTPCALL                        pcall 2 ; [+2]
       33 GETIMPORT                        R6 K12 [pcall]
       35 CALL                             R6 2 -1
       36 CALL                             R4 -1 1
       37 LOADK                            R5 K13 ["Texture preview"]
       38 CALL                             R3 2 1
       39 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       41 RETURN                           R2 1
       42 GETTABLEKS                       R2 R1 K14 ["data"]
       44 GETUPVAL                         R3 3
       45 GETTABLEKS                       R3 R3 K15 ["toGetStatusResult"]
       47 LOADB                            R4 1
       48 GETTABLEKS                       R5 R1 K7 ["httpDetails"]
       50 GETTABLEKS                       R5 R5 K4 ["statusCode"]
       52 MOVE                             R6 R2
       53 LOADNIL                          R7
       54 CALL                             R3 4 -1
       55 RETURN                           R3 -1

PROTO_5:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K0 ["TexturePreview"]
        6 DUPTABLE                         R2 K3 [{"startAsync", "getStatusAsync"}]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          VAL R1
       11 CAPTURE                          UPVAL U3
       12 SETTABLEKS                       R3 R2 K1 ["startAsync"]
       14 NEWCLOSURE                       R3 P1
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R1
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 SETTABLEKS                       R3 R2 K2 ["getStatusAsync"]
       21 RETURN                           R2 1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["StudioEndpointUtil"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K9 ["Util"]
       29 GETTABLEKS                       R4 R4 K11 ["createGatewayClient"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Src"]
       36 GETTABLEKS                       R5 R5 K9 ["Util"]
       38 GETTABLEKS                       R5 R5 K12 ["formatBackendError"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R1 K13 ["TexturePreviewResponseOps"]
       43 GETTABLEKS                       R6 R1 K14 ["Constants"]
       45 GETTABLEKS                       R6 R6 K15 ["AssetRequiredErrors"]
       47 DUPCLOSURE                       R7 K16 [PROTO_0]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R2
       50 DUPCLOSURE                       R8 K17 [PROTO_5]
       51 CAPTURE                          VAL R3
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R2
       54 CAPTURE                          VAL R4
       55 CAPTURE                          VAL R5
       56 RETURN                           R8 1
