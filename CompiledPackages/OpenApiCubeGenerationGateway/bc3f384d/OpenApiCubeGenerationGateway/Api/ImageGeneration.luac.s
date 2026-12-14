PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/image-generations", ["operationId"] = "WorkflowEndpoint_GenerateImage", ["security"]}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K8 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K9 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 GETUPVAL                         R5 2
       13 GETTABLEN                        R4 R5 1
       14 SETTABLEKS                       R4 R3 K6 ["security"]
       16 CALL                             R1 2 1
       17 LOADK                            R3 K10 ["robloxctx-rcc"]
       18 GETTABLEKS                       R4 R0 K11 ["robloxctxRcc"]
       20 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       22 CALL                             R1 3 1
       23 LOADK                            R3 K13 ["roblox-universe-id"]
       24 GETTABLEKS                       R4 R0 K14 ["robloxUniverseId"]
       26 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       28 CALL                             R1 3 1
       29 LOADK                            R3 K15 ["robloxctx-authenticated-userid"]
       30 GETTABLEKS                       R4 R0 K16 ["robloxctxAuthenticatedUserid"]
       32 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       34 CALL                             R1 3 1
       35 LOADK                            R3 K17 ["roblox-place-id"]
       36 GETTABLEKS                       R4 R0 K18 ["robloxPlaceId"]
       38 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       40 CALL                             R1 3 1
       41 LOADK                            R3 K19 ["roblox-game-id"]
       42 GETTABLEKS                       R4 R0 K20 ["robloxGameId"]
       44 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       46 CALL                             R1 3 1
       47 LOADK                            R3 K21 ["idempotency-key"]
       48 GETTABLEKS                       R4 R0 K22 ["idempotencyKey"]
       50 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       52 CALL                             R1 3 1
       53 GETUPVAL                         R3 3
       54 GETTABLEKS                       R4 R0 K23 ["body"]
       56 NAMECALL                         R1 R1 K24 ["setBody"]
       58 CALL                             R1 3 1
       59 GETUPVAL                         R3 4
       60 NEWTABLE                         R4 16 0
       62 GETUPVAL                         R5 5
       63 SETTABLEKS                       R5 R4 K25 ["400"]
       65 GETUPVAL                         R5 5
       66 SETTABLEKS                       R5 R4 K26 ["403"]
       68 GETUPVAL                         R5 5
       69 SETTABLEKS                       R5 R4 K27 ["409"]
       71 GETUPVAL                         R5 5
       72 SETTABLEKS                       R5 R4 K28 ["415"]
       74 GETUPVAL                         R5 5
       75 SETTABLEKS                       R5 R4 K29 ["422"]
       77 GETUPVAL                         R5 5
       78 SETTABLEKS                       R5 R4 K30 ["429"]
       80 GETUPVAL                         R5 5
       81 SETTABLEKS                       R5 R4 K31 ["500"]
       83 GETUPVAL                         R5 5
       84 SETTABLEKS                       R5 R4 K32 ["503"]
       86 GETUPVAL                         R5 5
       87 SETTABLEKS                       R5 R4 K33 ["504"]
       89 NAMECALL                         R1 R1 K34 ["returns"]
       91 CALL                             R1 3 -1
       92 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/image-generations/{id}", ["operationId"] = "WorkflowEndpoint_GetImageGenerationStatus", ["security"]}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K8 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K9 ["GET"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 GETUPVAL                         R5 2
       13 GETTABLEN                        R4 R5 1
       14 SETTABLEKS                       R4 R3 K6 ["security"]
       16 CALL                             R1 2 1
       17 LOADK                            R3 K10 ["robloxctx-rcc"]
       18 GETTABLEKS                       R4 R0 K11 ["robloxctxRcc"]
       20 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       22 CALL                             R1 3 1
       23 LOADK                            R3 K13 ["roblox-universe-id"]
       24 GETTABLEKS                       R4 R0 K14 ["robloxUniverseId"]
       26 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       28 CALL                             R1 3 1
       29 LOADK                            R3 K15 ["robloxctx-authenticated-userid"]
       30 GETTABLEKS                       R4 R0 K16 ["robloxctxAuthenticatedUserid"]
       32 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       34 CALL                             R1 3 1
       35 LOADK                            R3 K17 ["roblox-place-id"]
       36 GETTABLEKS                       R4 R0 K18 ["robloxPlaceId"]
       38 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       40 CALL                             R1 3 1
       41 LOADK                            R3 K19 ["roblox-game-id"]
       42 GETTABLEKS                       R4 R0 K20 ["robloxGameId"]
       44 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       46 CALL                             R1 3 1
       47 LOADK                            R3 K21 ["{id}"]
       48 GETTABLEKS                       R4 R0 K22 ["id"]
       50 NAMECALL                         R1 R1 K23 ["addPathParameter"]
       52 CALL                             R1 3 1
       53 GETUPVAL                         R3 3
       54 NEWTABLE                         R4 8 0
       56 GETUPVAL                         R5 4
       57 SETTABLEKS                       R5 R4 K24 ["400"]
       59 GETUPVAL                         R5 4
       60 SETTABLEKS                       R5 R4 K25 ["403"]
       62 GETUPVAL                         R5 4
       63 SETTABLEKS                       R5 R4 K26 ["404"]
       65 GETUPVAL                         R5 4
       66 SETTABLEKS                       R5 R4 K27 ["500"]
       68 GETUPVAL                         R5 4
       69 SETTABLEKS                       R5 R4 K28 ["504"]
       71 NAMECALL                         R1 R1 K29 ["returns"]
       73 CALL                             R1 3 -1
       74 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/image-generations/{id}/upload-asset", ["operationId"] = "WorkflowEndpoint_UploadImageGenerationAsset", ["security"]}]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K8 ["HTTP_METHOD"]
        8 GETTABLEKS                       R4 R4 K9 ["POST"]
       10 SETTABLEKS                       R4 R3 K1 ["method"]
       12 GETUPVAL                         R5 2
       13 GETTABLEN                        R4 R5 1
       14 SETTABLEKS                       R4 R3 K6 ["security"]
       16 CALL                             R1 2 1
       17 LOADK                            R3 K10 ["robloxctx-rcc"]
       18 GETTABLEKS                       R4 R0 K11 ["robloxctxRcc"]
       20 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       22 CALL                             R1 3 1
       23 LOADK                            R3 K13 ["roblox-universe-id"]
       24 GETTABLEKS                       R4 R0 K14 ["robloxUniverseId"]
       26 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       28 CALL                             R1 3 1
       29 LOADK                            R3 K15 ["robloxctx-authenticated-userid"]
       30 GETTABLEKS                       R4 R0 K16 ["robloxctxAuthenticatedUserid"]
       32 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       34 CALL                             R1 3 1
       35 LOADK                            R3 K17 ["roblox-place-id"]
       36 GETTABLEKS                       R4 R0 K18 ["robloxPlaceId"]
       38 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       40 CALL                             R1 3 1
       41 LOADK                            R3 K19 ["roblox-game-id"]
       42 GETTABLEKS                       R4 R0 K20 ["robloxGameId"]
       44 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       46 CALL                             R1 3 1
       47 LOADK                            R3 K21 ["idempotency-key"]
       48 GETTABLEKS                       R4 R0 K22 ["idempotencyKey"]
       50 NAMECALL                         R1 R1 K12 ["addHeaderParameter"]
       52 CALL                             R1 3 1
       53 LOADK                            R3 K23 ["{id}"]
       54 GETTABLEKS                       R4 R0 K24 ["id"]
       56 NAMECALL                         R1 R1 K25 ["addPathParameter"]
       58 CALL                             R1 3 1
       59 GETUPVAL                         R3 3
       60 GETTABLEKS                       R4 R0 K26 ["body"]
       62 NAMECALL                         R1 R1 K27 ["setBody"]
       64 CALL                             R1 3 1
       65 GETUPVAL                         R3 4
       66 NEWTABLE                         R4 8 0
       68 GETUPVAL                         R5 5
       69 SETTABLEKS                       R5 R4 K28 ["400"]
       71 GETUPVAL                         R5 5
       72 SETTABLEKS                       R5 R4 K29 ["403"]
       74 GETUPVAL                         R5 5
       75 SETTABLEKS                       R5 R4 K30 ["404"]
       77 GETUPVAL                         R5 5
       78 SETTABLEKS                       R5 R4 K31 ["500"]
       80 GETUPVAL                         R5 5
       81 SETTABLEKS                       R5 R4 K32 ["504"]
       83 NAMECALL                         R1 R1 K33 ["returns"]
       85 CALL                             R1 3 -1
       86 RETURN                           R1 -1

PROTO_3:
        0 NEWTABLE                         R1 4 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateImage"]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U4
       17 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetImageGenerationStatus"]
       19 NEWCLOSURE                       R2 P2
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U7
       25 CAPTURE                          UPVAL U4
       26 SETTABLEKS                       R2 R1 K2 ["postWorkflowEndpointUploadImageGenerationAsset"]
       28 GETIMPORT                        R2 K5 [table.freeze]
       30 MOVE                             R3 R1
       31 CALL                             R2 1 -1
       32 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETIMPORT                        R1 K1 [require]
        7 LOADK                            R2 K3 ["../Security"]
        8 CALL                             R1 1 1
        9 GETIMPORT                        R2 K1 [require]
       11 LOADK                            R3 K4 ["../Models/PostGenerateImageRequest"]
       12 CALL                             R2 1 1
       13 GETIMPORT                        R3 K1 [require]
       15 LOADK                            R4 K5 ["../Models/PostUploadImageGenerationAssetRequest"]
       16 CALL                             R3 1 1
       17 GETIMPORT                        R4 K1 [require]
       19 LOADK                            R5 K6 ["../Models/WorkflowErrorResponse"]
       20 CALL                             R4 1 1
       21 GETIMPORT                        R5 K1 [require]
       23 LOADK                            R6 K7 ["../Models/WorkflowStartResponse"]
       24 CALL                             R5 1 1
       25 GETIMPORT                        R6 K1 [require]
       27 LOADK                            R7 K8 ["../Models/WorkflowStatusWithProgressResponse"]
       28 CALL                             R6 1 1
       29 GETIMPORT                        R7 K1 [require]
       31 LOADK                            R8 K9 ["../Models/WorkflowUploadResponse"]
       32 CALL                             R7 1 1
       33 NEWTABLE                         R8 1 0
       35 DUPCLOSURE                       R9 K10 [PROTO_3]
       36 CAPTURE                          VAL R0
       37 CAPTURE                          VAL R1
       38 CAPTURE                          VAL R2
       39 CAPTURE                          VAL R5
       40 CAPTURE                          VAL R4
       41 CAPTURE                          VAL R6
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R7
       44 SETTABLEKS                       R9 R8 K11 ["new"]
       46 GETIMPORT                        R9 K14 [table.freeze]
       48 MOVE                             R10 R8
       49 CALL                             R9 1 -1
       50 RETURN                           R9 -1
