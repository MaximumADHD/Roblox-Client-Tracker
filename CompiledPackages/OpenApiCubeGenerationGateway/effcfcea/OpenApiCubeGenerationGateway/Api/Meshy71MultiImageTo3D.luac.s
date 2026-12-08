PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/meshy-v7-1-multi-image-to-3d", ["operationId"] = "WorkflowEndpoint_GenerateMeshyV71MultiImageTo3d", ["security"]}]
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
       53 LOADK                            R3 K23 ["images"]
       54 GETTABLEKS                       R4 R0 K23 ["images"]
       56 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       58 CALL                             R1 3 1
       59 LOADK                            R3 K25 ["imageAssetIds"]
       60 GETTABLEKS                       R4 R0 K25 ["imageAssetIds"]
       62 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       64 CALL                             R1 3 1
       65 LOADK                            R3 K25 ["imageAssetIds"]
       66 GETTABLEKS                       R4 R0 K25 ["imageAssetIds"]
       68 GETUPVAL                         R5 3
       69 GETTABLEKS                       R5 R5 K26 ["constrain"]
       71 GETUPVAL                         R6 3
       72 GETTABLEKS                       R6 R6 K27 ["arrayOf"]
       74 GETUPVAL                         R7 3
       75 GETTABLEKS                       R7 R7 K28 ["Integer"]
       77 CALL                             R6 1 1
       78 DUPTABLE                         R7 K31 [{["maxItems"] = 4}]
       79 CALL                             R5 2 -1
       80 NAMECALL                         R1 R1 K32 ["validate"]
       82 CALL                             R1 -1 1
       83 LOADK                            R3 K33 ["texture"]
       84 GETTABLEKS                       R4 R0 K33 ["texture"]
       86 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       88 CALL                             R1 3 1
       89 LOADK                            R3 K34 ["adminOptions"]
       90 GETTABLEKS                       R4 R0 K34 ["adminOptions"]
       92 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       94 CALL                             R1 3 1
       95 GETUPVAL                         R3 4
       96 NEWTABLE                         R4 16 0
       98 GETUPVAL                         R5 5
       99 SETTABLEKS                       R5 R4 K35 ["400"]
      101 GETUPVAL                         R5 5
      102 SETTABLEKS                       R5 R4 K36 ["403"]
      104 GETUPVAL                         R5 5
      105 SETTABLEKS                       R5 R4 K37 ["409"]
      107 GETUPVAL                         R5 5
      108 SETTABLEKS                       R5 R4 K38 ["415"]
      110 GETUPVAL                         R5 5
      111 SETTABLEKS                       R5 R4 K39 ["422"]
      113 GETUPVAL                         R5 5
      114 SETTABLEKS                       R5 R4 K40 ["429"]
      116 GETUPVAL                         R5 5
      117 SETTABLEKS                       R5 R4 K41 ["500"]
      119 GETUPVAL                         R5 5
      120 SETTABLEKS                       R5 R4 K42 ["503"]
      122 GETUPVAL                         R5 5
      123 SETTABLEKS                       R5 R4 K43 ["504"]
      125 NAMECALL                         R1 R1 K44 ["returns"]
      127 CALL                             R1 3 -1
      128 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/meshy-v7-1-multi-image-to-3d/{id}", ["operationId"] = "WorkflowEndpoint_GetMeshyV71MultiImageTo3dStatus", ["security"]}]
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
        0 NEWTABLE                         R1 2 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateMeshyV71MultiImageTo3d"]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U4
       17 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetMeshyV71MultiImageTo3dStatus"]
       19 GETIMPORT                        R2 K4 [table.freeze]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1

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
       13 LOADK                            R4 K5 ["../Models/WorkflowErrorResponse"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/WorkflowStartResponse"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/WorkflowStatusResponse"]
       22 CALL                             R5 1 1
       23 NEWTABLE                         R6 1 0
       25 DUPCLOSURE                       R7 K8 [PROTO_2]
       26 CAPTURE                          VAL R0
       27 CAPTURE                          VAL R2
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R5
       32 SETTABLEKS                       R7 R6 K9 ["new"]
       34 GETIMPORT                        R7 K12 [table.freeze]
       36 MOVE                             R8 R6
       37 CALL                             R7 1 -1
       38 RETURN                           R7 -1
