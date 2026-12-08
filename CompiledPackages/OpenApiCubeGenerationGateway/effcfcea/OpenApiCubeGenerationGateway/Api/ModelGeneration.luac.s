PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/model-generations", ["operationId"] = "WorkflowEndpoint_GenerateModel", ["security"]}]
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
       53 LOADK                            R3 K23 ["textPrompt"]
       54 GETTABLEKS                       R4 R0 K23 ["textPrompt"]
       56 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       58 CALL                             R1 3 1
       59 LOADK                            R3 K25 ["schema"]
       60 GETTABLEKS                       R5 R0 K25 ["schema"]
       62 JUMPIFEQKNIL                     R5 ; [+8]
       64 GETUPVAL                         R4 3
       65 GETTABLEKS                       R4 R4 K26 ["toRequest"]
       67 GETTABLEKS                       R5 R0 K25 ["schema"]
       69 CALL                             R4 1 1
       70 JUMP                             ; [+1]
       71 LOADNIL                          R4
       72 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       74 CALL                             R1 3 1
       75 LOADK                            R3 K27 ["predefinedSchema"]
       76 GETTABLEKS                       R4 R0 K27 ["predefinedSchema"]
       78 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       80 CALL                             R1 3 1
       81 LOADK                            R3 K28 ["schemaDefinition"]
       82 GETTABLEKS                       R4 R0 K28 ["schemaDefinition"]
       84 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       86 CALL                             R1 3 1
       87 LOADK                            R3 K28 ["schemaDefinition"]
       88 GETTABLEKS                       R4 R0 K28 ["schemaDefinition"]
       90 GETUPVAL                         R5 4
       91 GETTABLEKS                       R5 R5 K29 ["constrain"]
       93 GETUPVAL                         R6 4
       94 GETTABLEKS                       R6 R6 K30 ["arrayOf"]
       96 GETUPVAL                         R7 4
       97 GETTABLEKS                       R7 R7 K31 ["String"]
       99 CALL                             R6 1 1
      100 DUPTABLE                         R7 K34 [{["maxItems"] = 8}]
      101 CALL                             R5 2 -1
      102 NAMECALL                         R1 R1 K35 ["validate"]
      104 CALL                             R1 -1 1
      105 LOADK                            R3 K36 ["imageS3Url"]
      106 GETTABLEKS                       R4 R0 K36 ["imageS3Url"]
      108 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      110 CALL                             R1 3 1
      111 LOADK                            R3 K37 ["imageAssetId"]
      112 GETTABLEKS                       R4 R0 K37 ["imageAssetId"]
      114 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      116 CALL                             R1 3 1
      117 LOADK                            R3 K37 ["imageAssetId"]
      118 GETTABLEKS                       R4 R0 K37 ["imageAssetId"]
      120 GETUPVAL                         R5 4
      121 GETTABLEKS                       R5 R5 K29 ["constrain"]
      123 GETUPVAL                         R6 4
      124 GETTABLEKS                       R6 R6 K38 ["Integer"]
      126 DUPTABLE                         R7 K41 [{["minimum"] = 1}]
      127 CALL                             R5 2 -1
      128 NAMECALL                         R1 R1 K35 ["validate"]
      130 CALL                             R1 -1 1
      131 LOADK                            R3 K42 ["image"]
      132 GETTABLEKS                       R4 R0 K42 ["image"]
      134 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      136 CALL                             R1 3 1
      137 LOADK                            R3 K43 ["suggestedSize"]
      138 GETTABLEKS                       R5 R0 K43 ["suggestedSize"]
      140 JUMPIFEQKNIL                     R5 ; [+8]
      142 GETUPVAL                         R4 5
      143 GETTABLEKS                       R4 R4 K26 ["toRequest"]
      145 GETTABLEKS                       R5 R0 K43 ["suggestedSize"]
      147 CALL                             R4 1 1
      148 JUMP                             ; [+1]
      149 LOADNIL                          R4
      150 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      152 CALL                             R1 3 1
      153 LOADK                            R3 K44 ["maxTriangleCount"]
      154 GETTABLEKS                       R4 R0 K44 ["maxTriangleCount"]
      156 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      158 CALL                             R1 3 1
      159 LOADK                            R3 K44 ["maxTriangleCount"]
      160 GETTABLEKS                       R4 R0 K44 ["maxTriangleCount"]
      162 GETUPVAL                         R5 4
      163 GETTABLEKS                       R5 R5 K29 ["constrain"]
      165 GETUPVAL                         R6 4
      166 GETTABLEKS                       R6 R6 K38 ["Integer"]
      168 DUPTABLE                         R7 K47 [{["maximum"] = 20000}]
      169 CALL                             R5 2 -1
      170 NAMECALL                         R1 R1 K35 ["validate"]
      172 CALL                             R1 -1 1
      173 LOADK                            R3 K48 ["shouldGenerateTexture"]
      174 GETTABLEKS                       R4 R0 K48 ["shouldGenerateTexture"]
      176 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      178 CALL                             R1 3 1
      179 LOADK                            R3 K49 ["adminOptions"]
      180 GETTABLEKS                       R4 R0 K49 ["adminOptions"]
      182 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      184 CALL                             R1 3 1
      185 GETUPVAL                         R3 6
      186 NEWTABLE                         R4 16 0
      188 GETUPVAL                         R5 7
      189 SETTABLEKS                       R5 R4 K50 ["400"]
      191 GETUPVAL                         R5 7
      192 SETTABLEKS                       R5 R4 K51 ["403"]
      194 GETUPVAL                         R5 7
      195 SETTABLEKS                       R5 R4 K52 ["409"]
      197 GETUPVAL                         R5 7
      198 SETTABLEKS                       R5 R4 K53 ["415"]
      200 GETUPVAL                         R5 7
      201 SETTABLEKS                       R5 R4 K54 ["422"]
      203 GETUPVAL                         R5 7
      204 SETTABLEKS                       R5 R4 K55 ["429"]
      206 GETUPVAL                         R5 7
      207 SETTABLEKS                       R5 R4 K56 ["500"]
      209 GETUPVAL                         R5 7
      210 SETTABLEKS                       R5 R4 K57 ["503"]
      212 GETUPVAL                         R5 7
      213 SETTABLEKS                       R5 R4 K58 ["504"]
      215 NAMECALL                         R1 R1 K59 ["returns"]
      217 CALL                             R1 3 -1
      218 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/model-generations/{id}", ["operationId"] = "WorkflowEndpoint_GetModelGenerationStatus", ["security"]}]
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
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/model-generations/{id}/upload-asset", ["operationId"] = "WorkflowEndpoint_UploadAsset", ["security"]}]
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
       10 CAPTURE                          UPVAL U6
       11 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateModel"]
       13 NEWCLOSURE                       R2 P1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U6
       19 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetModelGenerationStatus"]
       21 NEWCLOSURE                       R2 P2
       22 CAPTURE                          UPVAL U0
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U1
       25 CAPTURE                          UPVAL U8
       26 CAPTURE                          UPVAL U9
       27 CAPTURE                          UPVAL U6
       28 SETTABLEKS                       R2 R1 K2 ["postWorkflowEndpointUploadAsset"]
       30 GETIMPORT                        R2 K5 [table.freeze]
       32 MOVE                             R3 R1
       33 CALL                             R2 1 -1
       34 RETURN                           R2 -1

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
       13 LOADK                            R4 K5 ["../Models/PostWorkflowEndpointGenerateModelSchema"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/PostWorkflowEndpointGenerateModelSuggestedSize"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/UploadAssetRequest"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/WorkflowErrorResponse"]
       26 CALL                             R6 1 1
       27 GETIMPORT                        R7 K1 [require]
       29 LOADK                            R8 K9 ["../Models/WorkflowStartResponse"]
       30 CALL                             R7 1 1
       31 GETIMPORT                        R8 K1 [require]
       33 LOADK                            R9 K10 ["../Models/WorkflowStatusResponse"]
       34 CALL                             R8 1 1
       35 GETIMPORT                        R9 K1 [require]
       37 LOADK                            R10 K11 ["../Models/WorkflowUploadResponse"]
       38 CALL                             R9 1 1
       39 NEWTABLE                         R10 1 0
       41 DUPCLOSURE                       R11 K12 [PROTO_3]
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R2
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R1
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R7
       48 CAPTURE                          VAL R6
       49 CAPTURE                          VAL R8
       50 CAPTURE                          VAL R5
       51 CAPTURE                          VAL R9
       52 SETTABLEKS                       R11 R10 K13 ["new"]
       54 GETIMPORT                        R11 K16 [table.freeze]
       56 MOVE                             R12 R10
       57 CALL                             R11 1 -1
       58 RETURN                           R11 -1
