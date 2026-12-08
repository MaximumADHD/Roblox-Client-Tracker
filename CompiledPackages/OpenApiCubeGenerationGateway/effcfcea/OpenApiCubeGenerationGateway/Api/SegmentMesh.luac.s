PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/segment-mesh", ["operationId"] = "WorkflowEndpoint_GenerateSegmentMesh", ["security"]}]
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
       53 LOADK                            R3 K23 ["mesh"]
       54 GETTABLEKS                       R4 R0 K23 ["mesh"]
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
       79 LOADK                            R3 K32 ["parts"]
       80 GETTABLEKS                       R4 R0 K32 ["parts"]
       82 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       84 CALL                             R1 3 1
       85 LOADK                            R3 K32 ["parts"]
       86 GETTABLEKS                       R4 R0 K32 ["parts"]
       88 GETUPVAL                         R5 3
       89 GETTABLEKS                       R5 R5 K26 ["constrain"]
       91 GETUPVAL                         R6 3
       92 GETTABLEKS                       R6 R6 K33 ["arrayOf"]
       94 GETUPVAL                         R7 3
       95 GETTABLEKS                       R7 R7 K34 ["String"]
       97 CALL                             R6 1 1
       98 DUPTABLE                         R7 K39 [{["maxItems"] = 8, ["minItems"] = 2}]
       99 CALL                             R5 2 -1
      100 NAMECALL                         R1 R1 K31 ["validate"]
      102 CALL                             R1 -1 1
      103 LOADK                            R3 K40 ["rotateMesh"]
      104 GETTABLEKS                       R4 R0 K40 ["rotateMesh"]
      106 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      108 CALL                             R1 3 1
      109 LOADK                            R3 K41 ["adminOptions"]
      110 GETTABLEKS                       R4 R0 K41 ["adminOptions"]
      112 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      114 CALL                             R1 3 1
      115 GETUPVAL                         R3 4
      116 NEWTABLE                         R4 16 0
      118 GETUPVAL                         R5 5
      119 SETTABLEKS                       R5 R4 K42 ["400"]
      121 GETUPVAL                         R5 5
      122 SETTABLEKS                       R5 R4 K43 ["403"]
      124 GETUPVAL                         R5 5
      125 SETTABLEKS                       R5 R4 K44 ["409"]
      127 GETUPVAL                         R5 5
      128 SETTABLEKS                       R5 R4 K45 ["415"]
      130 GETUPVAL                         R5 5
      131 SETTABLEKS                       R5 R4 K46 ["422"]
      133 GETUPVAL                         R5 5
      134 SETTABLEKS                       R5 R4 K47 ["429"]
      136 GETUPVAL                         R5 5
      137 SETTABLEKS                       R5 R4 K48 ["500"]
      139 GETUPVAL                         R5 5
      140 SETTABLEKS                       R5 R4 K49 ["503"]
      142 GETUPVAL                         R5 5
      143 SETTABLEKS                       R5 R4 K50 ["504"]
      145 NAMECALL                         R1 R1 K51 ["returns"]
      147 CALL                             R1 3 -1
      148 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/segment-mesh/{id}", ["operationId"] = "WorkflowEndpoint_GetSegmentMeshStatus", ["security"]}]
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
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/segment-mesh/{id}/upload-asset", ["operationId"] = "WorkflowEndpoint_UploadAsset", ["security"]}]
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
        9 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateSegmentMesh"]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U4
       17 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetSegmentMeshStatus"]
       19 NEWCLOSURE                       R2 P2
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          VAL R0
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U7
       25 CAPTURE                          UPVAL U4
       26 SETTABLEKS                       R2 R1 K2 ["postWorkflowEndpointUploadAsset"]
       28 GETIMPORT                        R2 K5 [table.freeze]
       30 MOVE                             R3 R1
       31 CALL                             R2 1 -1
       32 RETURN                           R2 -1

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
       13 LOADK                            R4 K5 ["../Models/UploadAssetRequest"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/WorkflowErrorResponse"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/WorkflowStartResponse"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/WorkflowStatusResponse"]
       26 CALL                             R6 1 1
       27 GETIMPORT                        R7 K1 [require]
       29 LOADK                            R8 K9 ["../Models/WorkflowUploadResponse"]
       30 CALL                             R7 1 1
       31 NEWTABLE                         R8 1 0
       33 DUPCLOSURE                       R9 K10 [PROTO_3]
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R1
       37 CAPTURE                          VAL R5
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R6
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R7
       42 SETTABLEKS                       R9 R8 K11 ["new"]
       44 GETIMPORT                        R9 K14 [table.freeze]
       46 MOVE                             R10 R8
       47 CALL                             R9 1 -1
       48 RETURN                           R9 -1
