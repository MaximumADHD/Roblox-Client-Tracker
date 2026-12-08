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
       53 LOADK                            R3 K23 ["textPrompt"]
       54 GETTABLEKS                       R4 R0 K23 ["textPrompt"]
       56 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       58 CALL                             R1 3 1
       59 LOADK                            R3 K23 ["textPrompt"]
       60 GETTABLEKS                       R4 R0 K23 ["textPrompt"]
       62 GETUPVAL                         R5 3
       63 GETTABLEKS                       R5 R5 K25 ["constrain"]
       65 GETUPVAL                         R6 3
       66 GETTABLEKS                       R6 R6 K26 ["String"]
       68 DUPTABLE                         R7 K29 [{["minLength"] = 1}]
       69 CALL                             R5 2 -1
       70 NAMECALL                         R1 R1 K30 ["validate"]
       72 CALL                             R1 -1 1
       73 LOADK                            R3 K31 ["model"]
       74 GETTABLEKS                       R5 R0 K31 ["model"]
       76 JUMPIFEQKNIL                     R5 ; [+8]
       78 GETUPVAL                         R4 4
       79 GETTABLEKS                       R4 R4 K32 ["toRequest"]
       81 GETTABLEKS                       R5 R0 K31 ["model"]
       83 CALL                             R4 1 1
       84 JUMP                             ; [+1]
       85 LOADNIL                          R4
       86 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       88 CALL                             R1 3 1
       89 LOADK                            R3 K31 ["model"]
       90 GETTABLEKS                       R4 R0 K31 ["model"]
       92 GETUPVAL                         R5 3
       93 GETTABLEKS                       R5 R5 K25 ["constrain"]
       95 GETUPVAL                         R6 4
       96 DUPTABLE                         R7 K29 [{["minLength"] = 1}]
       97 CALL                             R5 2 -1
       98 NAMECALL                         R1 R1 K30 ["validate"]
      100 CALL                             R1 -1 1
      101 LOADK                            R3 K33 ["aspectRatio"]
      102 GETTABLEKS                       R5 R0 K33 ["aspectRatio"]
      104 JUMPIFEQKNIL                     R5 ; [+8]
      106 GETUPVAL                         R4 5
      107 GETTABLEKS                       R4 R4 K32 ["toRequest"]
      109 GETTABLEKS                       R5 R0 K33 ["aspectRatio"]
      111 CALL                             R4 1 1
      112 JUMP                             ; [+1]
      113 LOADNIL                          R4
      114 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      116 CALL                             R1 3 1
      117 LOADK                            R3 K34 ["resolution"]
      118 GETTABLEKS                       R5 R0 K34 ["resolution"]
      120 JUMPIFEQKNIL                     R5 ; [+8]
      122 GETUPVAL                         R4 6
      123 GETTABLEKS                       R4 R4 K32 ["toRequest"]
      125 GETTABLEKS                       R5 R0 K34 ["resolution"]
      127 CALL                             R4 1 1
      128 JUMP                             ; [+1]
      129 LOADNIL                          R4
      130 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      132 CALL                             R1 3 1
      133 LOADK                            R3 K35 ["images"]
      134 GETTABLEKS                       R4 R0 K35 ["images"]
      136 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      138 CALL                             R1 3 1
      139 LOADK                            R3 K36 ["imageAssetIds"]
      140 GETTABLEKS                       R4 R0 K36 ["imageAssetIds"]
      142 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      144 CALL                             R1 3 1
      145 LOADK                            R3 K36 ["imageAssetIds"]
      146 GETTABLEKS                       R4 R0 K36 ["imageAssetIds"]
      148 GETUPVAL                         R5 3
      149 GETTABLEKS                       R5 R5 K25 ["constrain"]
      151 GETUPVAL                         R6 3
      152 GETTABLEKS                       R6 R6 K37 ["arrayOf"]
      154 GETUPVAL                         R7 3
      155 GETTABLEKS                       R7 R7 K38 ["Integer"]
      157 CALL                             R6 1 1
      158 DUPTABLE                         R7 K41 [{["maxItems"] = 4}]
      159 CALL                             R5 2 -1
      160 NAMECALL                         R1 R1 K30 ["validate"]
      162 CALL                             R1 -1 1
      163 LOADK                            R3 K42 ["removeBackground"]
      164 GETTABLEKS                       R4 R0 K42 ["removeBackground"]
      166 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      168 CALL                             R1 3 1
      169 LOADK                            R3 K43 ["seed"]
      170 GETTABLEKS                       R4 R0 K43 ["seed"]
      172 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      174 CALL                             R1 3 1
      175 LOADK                            R3 K43 ["seed"]
      176 GETTABLEKS                       R4 R0 K43 ["seed"]
      178 GETUPVAL                         R5 3
      179 GETTABLEKS                       R5 R5 K25 ["constrain"]
      181 GETUPVAL                         R6 3
      182 GETTABLEKS                       R6 R6 K38 ["Integer"]
      184 DUPTABLE                         R7 K48 [{["maximum"] = 2147483647, ["minimum"] = 0}]
      185 CALL                             R5 2 -1
      186 NAMECALL                         R1 R1 K30 ["validate"]
      188 CALL                             R1 -1 1
      189 LOADK                            R3 K49 ["adminOptions"]
      190 GETTABLEKS                       R4 R0 K49 ["adminOptions"]
      192 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      194 CALL                             R1 3 1
      195 GETUPVAL                         R3 7
      196 NEWTABLE                         R4 16 0
      198 GETUPVAL                         R5 8
      199 SETTABLEKS                       R5 R4 K50 ["400"]
      201 GETUPVAL                         R5 8
      202 SETTABLEKS                       R5 R4 K51 ["403"]
      204 GETUPVAL                         R5 8
      205 SETTABLEKS                       R5 R4 K52 ["409"]
      207 GETUPVAL                         R5 8
      208 SETTABLEKS                       R5 R4 K53 ["415"]
      210 GETUPVAL                         R5 8
      211 SETTABLEKS                       R5 R4 K54 ["422"]
      213 GETUPVAL                         R5 8
      214 SETTABLEKS                       R5 R4 K55 ["429"]
      216 GETUPVAL                         R5 8
      217 SETTABLEKS                       R5 R4 K56 ["500"]
      219 GETUPVAL                         R5 8
      220 SETTABLEKS                       R5 R4 K57 ["503"]
      222 GETUPVAL                         R5 8
      223 SETTABLEKS                       R5 R4 K58 ["504"]
      225 NAMECALL                         R1 R1 K59 ["returns"]
      227 CALL                             R1 3 -1
      228 RETURN                           R1 -1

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
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 CAPTURE                          UPVAL U7
       12 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateImage"]
       14 NEWCLOSURE                       R2 P1
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          UPVAL U1
       18 CAPTURE                          UPVAL U8
       19 CAPTURE                          UPVAL U7
       20 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetImageGenerationStatus"]
       22 NEWCLOSURE                       R2 P2
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          VAL R0
       25 CAPTURE                          UPVAL U1
       26 CAPTURE                          UPVAL U9
       27 CAPTURE                          UPVAL U10
       28 CAPTURE                          UPVAL U7
       29 SETTABLEKS                       R2 R1 K2 ["postWorkflowEndpointUploadImageGenerationAsset"]
       31 GETIMPORT                        R2 K5 [table.freeze]
       33 MOVE                             R3 R1
       34 CALL                             R2 1 -1
       35 RETURN                           R2 -1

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
       13 LOADK                            R4 K5 ["../Models/PostWorkflowEndpointGenerateImageAspectRatio"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/PostWorkflowEndpointGenerateImageModel"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/PostWorkflowEndpointGenerateImageResolution"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/PostWorkflowEndpointUploadImageGenerationAssetRequest"]
       26 CALL                             R6 1 1
       27 GETIMPORT                        R7 K1 [require]
       29 LOADK                            R8 K9 ["../Models/WorkflowErrorResponse"]
       30 CALL                             R7 1 1
       31 GETIMPORT                        R8 K1 [require]
       33 LOADK                            R9 K10 ["../Models/WorkflowStartResponse"]
       34 CALL                             R8 1 1
       35 GETIMPORT                        R9 K1 [require]
       37 LOADK                            R10 K11 ["../Models/WorkflowStatusWithProgressResponse"]
       38 CALL                             R9 1 1
       39 GETIMPORT                        R10 K1 [require]
       41 LOADK                            R11 K12 ["../Models/WorkflowUploadResponse"]
       42 CALL                             R10 1 1
       43 NEWTABLE                         R11 1 0
       45 DUPCLOSURE                       R12 K13 [PROTO_3]
       46 CAPTURE                          VAL R0
       47 CAPTURE                          VAL R2
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R5
       52 CAPTURE                          VAL R8
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R9
       55 CAPTURE                          VAL R6
       56 CAPTURE                          VAL R10
       57 SETTABLEKS                       R12 R11 K14 ["new"]
       59 GETIMPORT                        R12 K17 [table.freeze]
       61 MOVE                             R13 R11
       62 CALL                             R12 1 -1
       63 RETURN                           R12 -1
