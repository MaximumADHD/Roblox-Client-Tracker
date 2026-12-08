PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/texture-generations", ["operationId"] = "WorkflowEndpoint_GenerateTexture", ["security"]}]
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
       53 LOADK                            R3 K23 ["glb"]
       54 GETTABLEKS                       R4 R0 K23 ["glb"]
       56 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       58 CALL                             R1 3 1
       59 LOADK                            R3 K25 ["assetId"]
       60 GETTABLEKS                       R4 R0 K25 ["assetId"]
       62 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       64 CALL                             R1 3 1
       65 LOADK                            R3 K25 ["assetId"]
       66 GETTABLEKS                       R4 R0 K25 ["assetId"]
       68 GETUPVAL                         R5 3
       69 GETTABLEKS                       R5 R5 K26 ["constrain"]
       71 GETUPVAL                         R6 3
       72 GETTABLEKS                       R6 R6 K27 ["Integer"]
       74 DUPTABLE                         R7 K30 [{["minimum"] = 1}]
       75 CALL                             R5 2 -1
       76 NAMECALL                         R1 R1 K31 ["validate"]
       78 CALL                             R1 -1 1
       79 LOADK                            R3 K32 ["image"]
       80 GETTABLEKS                       R4 R0 K32 ["image"]
       82 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       84 CALL                             R1 3 1
       85 LOADK                            R3 K33 ["textPrompt"]
       86 GETTABLEKS                       R4 R0 K33 ["textPrompt"]
       88 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       90 CALL                             R1 3 1
       91 LOADK                            R3 K34 ["model"]
       92 GETTABLEKS                       R5 R0 K34 ["model"]
       94 JUMPIFEQKNIL                     R5 ; [+8]
       96 GETUPVAL                         R4 4
       97 GETTABLEKS                       R4 R4 K35 ["toRequest"]
       99 GETTABLEKS                       R5 R0 K34 ["model"]
      101 CALL                             R4 1 1
      102 JUMP                             ; [+1]
      103 LOADNIL                          R4
      104 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      106 CALL                             R1 3 1
      107 LOADK                            R3 K36 ["cameraExtrinsic"]
      108 GETTABLEKS                       R4 R0 K36 ["cameraExtrinsic"]
      110 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      112 CALL                             R1 3 1
      113 LOADK                            R3 K36 ["cameraExtrinsic"]
      114 GETTABLEKS                       R4 R0 K36 ["cameraExtrinsic"]
      116 GETUPVAL                         R5 3
      117 GETTABLEKS                       R5 R5 K26 ["constrain"]
      119 GETUPVAL                         R6 3
      120 GETTABLEKS                       R6 R6 K37 ["arrayOf"]
      122 GETUPVAL                         R7 3
      123 GETTABLEKS                       R7 R7 K38 ["Number"]
      125 CALL                             R6 1 1
      126 DUPTABLE                         R7 K42 [{["maxItems"] = 16, ["minItems"] = 16}]
      127 CALL                             R5 2 -1
      128 NAMECALL                         R1 R1 K31 ["validate"]
      130 CALL                             R1 -1 1
      131 LOADK                            R3 K43 ["cameraIntrinsic"]
      132 GETTABLEKS                       R4 R0 K43 ["cameraIntrinsic"]
      134 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      136 CALL                             R1 3 1
      137 LOADK                            R3 K43 ["cameraIntrinsic"]
      138 GETTABLEKS                       R4 R0 K43 ["cameraIntrinsic"]
      140 GETUPVAL                         R5 3
      141 GETTABLEKS                       R5 R5 K26 ["constrain"]
      143 GETUPVAL                         R6 3
      144 GETTABLEKS                       R6 R6 K37 ["arrayOf"]
      146 GETUPVAL                         R7 3
      147 GETTABLEKS                       R7 R7 K38 ["Number"]
      149 CALL                             R6 1 1
      150 DUPTABLE                         R7 K45 [{["maxItems"] = 9, ["minItems"] = 9}]
      151 CALL                             R5 2 -1
      152 NAMECALL                         R1 R1 K31 ["validate"]
      154 CALL                             R1 -1 1
      155 LOADK                            R3 K46 ["texturePreviewId"]
      156 GETTABLEKS                       R4 R0 K46 ["texturePreviewId"]
      158 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      160 CALL                             R1 3 1
      161 LOADK                            R3 K47 ["imageIndex"]
      162 GETTABLEKS                       R4 R0 K47 ["imageIndex"]
      164 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      166 CALL                             R1 3 1
      167 LOADK                            R3 K47 ["imageIndex"]
      168 GETTABLEKS                       R4 R0 K47 ["imageIndex"]
      170 GETUPVAL                         R5 3
      171 GETTABLEKS                       R5 R5 K26 ["constrain"]
      173 GETUPVAL                         R6 3
      174 GETTABLEKS                       R6 R6 K27 ["Integer"]
      176 DUPTABLE                         R7 K51 [{["maximum"] = 2147483647, ["minimum"] = 0}]
      177 CALL                             R5 2 -1
      178 NAMECALL                         R1 R1 K31 ["validate"]
      180 CALL                             R1 -1 1
      181 LOADK                            R3 K52 ["keepExistingUv"]
      182 GETTABLEKS                       R4 R0 K52 ["keepExistingUv"]
      184 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      186 CALL                             R1 3 1
      187 LOADK                            R3 K53 ["rotateMesh"]
      188 GETTABLEKS                       R4 R0 K53 ["rotateMesh"]
      190 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      192 CALL                             R1 3 1
      193 LOADK                            R3 K54 ["imageAssetId"]
      194 GETTABLEKS                       R4 R0 K54 ["imageAssetId"]
      196 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      198 CALL                             R1 3 1
      199 LOADK                            R3 K54 ["imageAssetId"]
      200 GETTABLEKS                       R4 R0 K54 ["imageAssetId"]
      202 GETUPVAL                         R5 3
      203 GETTABLEKS                       R5 R5 K26 ["constrain"]
      205 GETUPVAL                         R6 3
      206 GETTABLEKS                       R6 R6 K27 ["Integer"]
      208 DUPTABLE                         R7 K30 [{["minimum"] = 1}]
      209 CALL                             R5 2 -1
      210 NAMECALL                         R1 R1 K31 ["validate"]
      212 CALL                             R1 -1 1
      213 LOADK                            R3 K55 ["adminOptions"]
      214 GETTABLEKS                       R4 R0 K55 ["adminOptions"]
      216 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      218 CALL                             R1 3 1
      219 GETUPVAL                         R3 5
      220 NEWTABLE                         R4 16 0
      222 GETUPVAL                         R5 6
      223 SETTABLEKS                       R5 R4 K56 ["400"]
      225 GETUPVAL                         R5 6
      226 SETTABLEKS                       R5 R4 K57 ["403"]
      228 GETUPVAL                         R5 6
      229 SETTABLEKS                       R5 R4 K58 ["409"]
      231 GETUPVAL                         R5 6
      232 SETTABLEKS                       R5 R4 K59 ["415"]
      234 GETUPVAL                         R5 6
      235 SETTABLEKS                       R5 R4 K60 ["422"]
      237 GETUPVAL                         R5 6
      238 SETTABLEKS                       R5 R4 K61 ["429"]
      240 GETUPVAL                         R5 6
      241 SETTABLEKS                       R5 R4 K62 ["500"]
      243 GETUPVAL                         R5 6
      244 SETTABLEKS                       R5 R4 K63 ["503"]
      246 GETUPVAL                         R5 6
      247 SETTABLEKS                       R5 R4 K64 ["504"]
      249 NAMECALL                         R1 R1 K65 ["returns"]
      251 CALL                             R1 3 -1
      252 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/texture-generations/{id}", ["operationId"] = "WorkflowEndpoint_GetTextureGenerationStatus", ["security"]}]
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
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/texture-generations/{id}/upload-asset", ["operationId"] = "WorkflowEndpoint_UploadTextureAsset", ["security"]}]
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
        9 CAPTURE                          UPVAL U5
       10 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateTexture"]
       12 NEWCLOSURE                       R2 P1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U5
       18 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetTextureGenerationStatus"]
       20 NEWCLOSURE                       R2 P2
       21 CAPTURE                          UPVAL U0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U7
       25 CAPTURE                          UPVAL U8
       26 CAPTURE                          UPVAL U5
       27 SETTABLEKS                       R2 R1 K2 ["postWorkflowEndpointUploadTextureAsset"]
       29 GETIMPORT                        R2 K5 [table.freeze]
       31 MOVE                             R3 R1
       32 CALL                             R2 1 -1
       33 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETTABLEKS                       R1 R0 K3 ["Models"]
        7 GETIMPORT                        R2 K1 [require]
        9 LOADK                            R3 K4 ["../Security"]
       10 CALL                             R2 1 1
       11 GETIMPORT                        R3 K1 [require]
       13 LOADK                            R4 K5 ["../Models/PostWorkflowEndpointGenerateTextureModel"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/UploadAssetRequest"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/WorkflowErrorResponse"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/WorkflowStartResponse"]
       26 CALL                             R6 1 1
       27 GETIMPORT                        R7 K1 [require]
       29 LOADK                            R8 K9 ["../Models/WorkflowStatusResponse"]
       30 CALL                             R7 1 1
       31 GETIMPORT                        R8 K1 [require]
       33 LOADK                            R9 K10 ["../Models/WorkflowUploadResponse"]
       34 CALL                             R8 1 1
       35 NEWTABLE                         R9 1 0
       37 DUPCLOSURE                       R10 K11 [PROTO_3]
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R1
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R6
       43 CAPTURE                          VAL R5
       44 CAPTURE                          VAL R7
       45 CAPTURE                          VAL R4
       46 CAPTURE                          VAL R8
       47 SETTABLEKS                       R10 R9 K12 ["new"]
       49 GETIMPORT                        R10 K15 [table.freeze]
       51 MOVE                             R11 R9
       52 CALL                             R10 1 -1
       53 RETURN                           R10 -1
