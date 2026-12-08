PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/primitive-generations", ["operationId"] = "WorkflowEndpoint_GeneratePrimitive", ["security"]}]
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
       59 LOADK                            R3 K25 ["image"]
       60 GETTABLEKS                       R4 R0 K25 ["image"]
       62 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       64 CALL                             R1 3 1
       65 LOADK                            R3 K26 ["previousJobId"]
       66 GETTABLEKS                       R4 R0 K26 ["previousJobId"]
       68 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       70 CALL                             R1 3 1
       71 LOADK                            R3 K27 ["schemaDefinition"]
       72 GETTABLEKS                       R4 R0 K27 ["schemaDefinition"]
       74 NAMECALL                         R1 R1 K24 ["addFormParameter"]
       76 CALL                             R1 3 1
       77 LOADK                            R3 K27 ["schemaDefinition"]
       78 GETTABLEKS                       R4 R0 K27 ["schemaDefinition"]
       80 GETUPVAL                         R5 3
       81 GETTABLEKS                       R5 R5 K28 ["constrain"]
       83 GETUPVAL                         R6 3
       84 GETTABLEKS                       R6 R6 K29 ["arrayOf"]
       86 GETUPVAL                         R7 3
       87 GETTABLEKS                       R7 R7 K30 ["String"]
       89 CALL                             R6 1 1
       90 DUPTABLE                         R7 K33 [{["maxItems"] = 8}]
       91 CALL                             R5 2 -1
       92 NAMECALL                         R1 R1 K34 ["validate"]
       94 CALL                             R1 -1 1
       95 LOADK                            R3 K35 ["suggestedSize"]
       96 GETTABLEKS                       R5 R0 K35 ["suggestedSize"]
       98 JUMPIFEQKNIL                     R5 ; [+8]
      100 GETUPVAL                         R4 4
      101 GETTABLEKS                       R4 R4 K36 ["toRequest"]
      103 GETTABLEKS                       R5 R0 K35 ["suggestedSize"]
      105 CALL                             R4 1 1
      106 JUMP                             ; [+1]
      107 LOADNIL                          R4
      108 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      110 CALL                             R1 3 1
      111 LOADK                            R3 K37 ["maxPartCount"]
      112 GETTABLEKS                       R4 R0 K37 ["maxPartCount"]
      114 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      116 CALL                             R1 3 1
      117 LOADK                            R3 K37 ["maxPartCount"]
      118 GETTABLEKS                       R4 R0 K37 ["maxPartCount"]
      120 GETUPVAL                         R5 3
      121 GETTABLEKS                       R5 R5 K28 ["constrain"]
      123 GETUPVAL                         R6 3
      124 GETTABLEKS                       R6 R6 K38 ["Integer"]
      126 DUPTABLE                         R7 K42 [{["maximum"] = 8, ["minimum"] = 1}]
      127 CALL                             R5 2 -1
      128 NAMECALL                         R1 R1 K34 ["validate"]
      130 CALL                             R1 -1 1
      131 LOADK                            R3 K43 ["imageAssetId"]
      132 GETTABLEKS                       R4 R0 K43 ["imageAssetId"]
      134 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      136 CALL                             R1 3 1
      137 LOADK                            R3 K43 ["imageAssetId"]
      138 GETTABLEKS                       R4 R0 K43 ["imageAssetId"]
      140 GETUPVAL                         R5 3
      141 GETTABLEKS                       R5 R5 K28 ["constrain"]
      143 GETUPVAL                         R6 3
      144 GETTABLEKS                       R6 R6 K38 ["Integer"]
      146 DUPTABLE                         R7 K44 [{["minimum"] = 1}]
      147 CALL                             R5 2 -1
      148 NAMECALL                         R1 R1 K34 ["validate"]
      150 CALL                             R1 -1 1
      151 LOADK                            R3 K45 ["adminOptions"]
      152 GETTABLEKS                       R4 R0 K45 ["adminOptions"]
      154 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      156 CALL                             R1 3 1
      157 GETUPVAL                         R3 5
      158 NEWTABLE                         R4 16 0
      160 GETUPVAL                         R5 6
      161 SETTABLEKS                       R5 R4 K46 ["400"]
      163 GETUPVAL                         R5 6
      164 SETTABLEKS                       R5 R4 K47 ["403"]
      166 GETUPVAL                         R5 6
      167 SETTABLEKS                       R5 R4 K48 ["409"]
      169 GETUPVAL                         R5 6
      170 SETTABLEKS                       R5 R4 K49 ["415"]
      172 GETUPVAL                         R5 6
      173 SETTABLEKS                       R5 R4 K50 ["422"]
      175 GETUPVAL                         R5 6
      176 SETTABLEKS                       R5 R4 K51 ["429"]
      178 GETUPVAL                         R5 6
      179 SETTABLEKS                       R5 R4 K52 ["500"]
      181 GETUPVAL                         R5 6
      182 SETTABLEKS                       R5 R4 K53 ["503"]
      184 GETUPVAL                         R5 6
      185 SETTABLEKS                       R5 R4 K54 ["504"]
      187 NAMECALL                         R1 R1 K55 ["returns"]
      189 CALL                             R1 3 -1
      190 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/primitive-generations/{id}", ["operationId"] = "WorkflowEndpoint_GetPrimitiveGenerationStatus", ["security"]}]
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
       10 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGeneratePrimitive"]
       12 NEWCLOSURE                       R2 P1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U5
       18 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetPrimitiveGenerationStatus"]
       20 GETIMPORT                        R2 K4 [table.freeze]
       22 MOVE                             R3 R1
       23 CALL                             R2 1 -1
       24 RETURN                           R2 -1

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
       17 LOADK                            R5 K6 ["../Models/WorkflowErrorResponse"]
       18 CALL                             R4 1 1
       19 GETIMPORT                        R5 K1 [require]
       21 LOADK                            R6 K7 ["../Models/WorkflowStartResponse"]
       22 CALL                             R5 1 1
       23 GETIMPORT                        R6 K1 [require]
       25 LOADK                            R7 K8 ["../Models/WorkflowStatusWithProgressResponse"]
       26 CALL                             R6 1 1
       27 NEWTABLE                         R7 1 0
       29 DUPCLOSURE                       R8 K9 [PROTO_2]
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R5
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R6
       37 SETTABLEKS                       R8 R7 K10 ["new"]
       39 GETIMPORT                        R8 K13 [table.freeze]
       41 MOVE                             R9 R7
       42 CALL                             R8 1 -1
       43 RETURN                           R8 -1
