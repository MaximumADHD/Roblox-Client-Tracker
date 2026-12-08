PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/generate-scene", ["operationId"] = "WorkflowEndpoint_GenerateScene", ["security"]}]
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
       53 LOADK                            R3 K23 ["textPrompts"]
       54 GETTABLEKS                       R4 R0 K23 ["textPrompts"]
       56 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       58 CALL                             R1 3 1
       59 LOADK                            R3 K25 ["images"]
       60 GETTABLEKS                       R4 R0 K25 ["images"]
       62 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       64 CALL                             R1 3 1
       65 LOADK                            R3 K26 ["sceneSize"]
       66 GETTABLEKS                       R5 R0 K26 ["sceneSize"]
       68 JUMPIFEQKNIL                     R5 ; [+8]
       70 GETUPVAL                         R4 3
       71 GETTABLEKS                       R4 R4 K27 ["toRequest"]
       73 GETTABLEKS                       R5 R0 K26 ["sceneSize"]
       75 CALL                             R4 1 1
       76 JUMP                             ; [+1]
       77 LOADNIL                          R4
       78 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       80 CALL                             R1 3 1
       81 LOADK                            R3 K28 ["originWorldCoordinate"]
       82 GETTABLEKS                       R5 R0 K28 ["originWorldCoordinate"]
       84 JUMPIFEQKNIL                     R5 ; [+8]
       86 GETUPVAL                         R4 4
       87 GETTABLEKS                       R4 R4 K27 ["toRequest"]
       89 GETTABLEKS                       R5 R0 K28 ["originWorldCoordinate"]
       91 CALL                             R4 1 1
       92 JUMP                             ; [+1]
       93 LOADNIL                          R4
       94 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       96 CALL                             R1 3 1
       97 LOADK                            R3 K29 ["useMeshGen"]
       98 GETTABLEKS                       R4 R0 K29 ["useMeshGen"]
      100 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      102 CALL                             R1 3 1
      103 LOADK                            R3 K30 ["imageAssetIds"]
      104 GETTABLEKS                       R4 R0 K30 ["imageAssetIds"]
      106 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      108 CALL                             R1 3 1
      109 LOADK                            R3 K30 ["imageAssetIds"]
      110 GETTABLEKS                       R4 R0 K30 ["imageAssetIds"]
      112 GETUPVAL                         R5 5
      113 GETTABLEKS                       R5 R5 K31 ["constrain"]
      115 GETUPVAL                         R6 5
      116 GETTABLEKS                       R6 R6 K32 ["arrayOf"]
      118 GETUPVAL                         R7 5
      119 GETTABLEKS                       R7 R7 K33 ["Integer"]
      121 CALL                             R6 1 1
      122 DUPTABLE                         R7 K36 [{["maxItems"] = 4}]
      123 CALL                             R5 2 -1
      124 NAMECALL                         R1 R1 K37 ["validate"]
      126 CALL                             R1 -1 1
      127 LOADK                            R3 K38 ["adminOptions"]
      128 GETTABLEKS                       R4 R0 K38 ["adminOptions"]
      130 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      132 CALL                             R1 3 1
      133 GETUPVAL                         R3 6
      134 NEWTABLE                         R4 16 0
      136 GETUPVAL                         R5 7
      137 SETTABLEKS                       R5 R4 K39 ["400"]
      139 GETUPVAL                         R5 7
      140 SETTABLEKS                       R5 R4 K40 ["403"]
      142 GETUPVAL                         R5 7
      143 SETTABLEKS                       R5 R4 K41 ["409"]
      145 GETUPVAL                         R5 7
      146 SETTABLEKS                       R5 R4 K42 ["415"]
      148 GETUPVAL                         R5 7
      149 SETTABLEKS                       R5 R4 K43 ["422"]
      151 GETUPVAL                         R5 7
      152 SETTABLEKS                       R5 R4 K44 ["429"]
      154 GETUPVAL                         R5 7
      155 SETTABLEKS                       R5 R4 K45 ["500"]
      157 GETUPVAL                         R5 7
      158 SETTABLEKS                       R5 R4 K46 ["503"]
      160 GETUPVAL                         R5 7
      161 SETTABLEKS                       R5 R4 K47 ["504"]
      163 NAMECALL                         R1 R1 K48 ["returns"]
      165 CALL                             R1 3 -1
      166 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/generate-scene/{id}", ["operationId"] = "WorkflowEndpoint_GetSceneGenerationStatus", ["security"]}]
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
        9 CAPTURE                          UPVAL U5
       10 CAPTURE                          UPVAL U6
       11 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateScene"]
       13 NEWCLOSURE                       R2 P1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U6
       19 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetSceneGenerationStatus"]
       21 GETIMPORT                        R2 K4 [table.freeze]
       23 MOVE                             R3 R1
       24 CALL                             R2 1 -1
       25 RETURN                           R2 -1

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
       13 LOADK                            R4 K5 ["../Models/PostWorkflowEndpointGenerateModelSuggestedSize"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K1 [require]
       17 LOADK                            R5 K6 ["../Models/PostWorkflowEndpointGenerateSceneSceneSize"]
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
       31 NEWTABLE                         R8 1 0
       33 DUPCLOSURE                       R9 K10 [PROTO_2]
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R4
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R1
       39 CAPTURE                          VAL R6
       40 CAPTURE                          VAL R5
       41 CAPTURE                          VAL R7
       42 SETTABLEKS                       R9 R8 K11 ["new"]
       44 GETIMPORT                        R9 K14 [table.freeze]
       46 MOVE                             R10 R8
       47 CALL                             R9 1 -1
       48 RETURN                           R9 -1
