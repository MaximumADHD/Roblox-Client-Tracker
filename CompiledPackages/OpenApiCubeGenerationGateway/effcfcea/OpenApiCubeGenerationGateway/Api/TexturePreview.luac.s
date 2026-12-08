PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/texture-previews", ["operationId"] = "WorkflowEndpoint_GenerateTexturePreview", ["security"]}]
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
      107 LOADK                            R3 K36 ["n"]
      108 GETTABLEKS                       R4 R0 K36 ["n"]
      110 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      112 CALL                             R1 3 1
      113 LOADK                            R3 K36 ["n"]
      114 GETTABLEKS                       R4 R0 K36 ["n"]
      116 GETUPVAL                         R5 3
      117 GETTABLEKS                       R5 R5 K26 ["constrain"]
      119 GETUPVAL                         R6 3
      120 GETTABLEKS                       R6 R6 K27 ["Integer"]
      122 DUPTABLE                         R7 K39 [{["maximum"] = 8, ["minimum"] = 1}]
      123 CALL                             R5 2 -1
      124 NAMECALL                         R1 R1 K31 ["validate"]
      126 CALL                             R1 -1 1
      127 LOADK                            R3 K40 ["seed"]
      128 GETTABLEKS                       R4 R0 K40 ["seed"]
      130 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      132 CALL                             R1 3 1
      133 LOADK                            R3 K40 ["seed"]
      134 GETTABLEKS                       R4 R0 K40 ["seed"]
      136 GETUPVAL                         R5 3
      137 GETTABLEKS                       R5 R5 K26 ["constrain"]
      139 GETUPVAL                         R6 3
      140 GETTABLEKS                       R6 R6 K27 ["Integer"]
      142 DUPTABLE                         R7 K43 [{["maximum"] = 2147483640, ["minimum"] = 0}]
      143 CALL                             R5 2 -1
      144 NAMECALL                         R1 R1 K31 ["validate"]
      146 CALL                             R1 -1 1
      147 LOADK                            R3 K44 ["temperature"]
      148 GETTABLEKS                       R4 R0 K44 ["temperature"]
      150 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      152 CALL                             R1 3 1
      153 LOADK                            R3 K44 ["temperature"]
      154 GETTABLEKS                       R4 R0 K44 ["temperature"]
      156 GETUPVAL                         R5 3
      157 GETTABLEKS                       R5 R5 K26 ["constrain"]
      159 GETUPVAL                         R6 3
      160 GETTABLEKS                       R6 R6 K45 ["Number"]
      162 DUPTABLE                         R7 K47 [{["maximum"] = 2, ["minimum"] = 0}]
      163 CALL                             R5 2 -1
      164 NAMECALL                         R1 R1 K31 ["validate"]
      166 CALL                             R1 -1 1
      167 LOADK                            R3 K48 ["controlStrength"]
      168 GETTABLEKS                       R4 R0 K48 ["controlStrength"]
      170 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      172 CALL                             R1 3 1
      173 LOADK                            R3 K48 ["controlStrength"]
      174 GETTABLEKS                       R4 R0 K48 ["controlStrength"]
      176 GETUPVAL                         R5 3
      177 GETTABLEKS                       R5 R5 K26 ["constrain"]
      179 GETUPVAL                         R6 3
      180 GETTABLEKS                       R6 R6 K45 ["Number"]
      182 DUPTABLE                         R7 K50 [{["maximum"] = 20}]
      183 CALL                             R5 2 -1
      184 NAMECALL                         R1 R1 K31 ["validate"]
      186 CALL                             R1 -1 1
      187 LOADK                            R3 K51 ["resolution"]
      188 GETTABLEKS                       R4 R0 K51 ["resolution"]
      190 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      192 CALL                             R1 3 1
      193 LOADK                            R3 K51 ["resolution"]
      194 GETTABLEKS                       R4 R0 K51 ["resolution"]
      196 GETUPVAL                         R5 3
      197 GETTABLEKS                       R5 R5 K26 ["constrain"]
      199 GETUPVAL                         R6 3
      200 GETTABLEKS                       R6 R6 K27 ["Integer"]
      202 DUPTABLE                         R7 K54 [{["maximum"] = 1024, ["minimum"] = 256}]
      203 CALL                             R5 2 -1
      204 NAMECALL                         R1 R1 K31 ["validate"]
      206 CALL                             R1 -1 1
      207 LOADK                            R3 K55 ["cameraExtrinsic"]
      208 GETTABLEKS                       R4 R0 K55 ["cameraExtrinsic"]
      210 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      212 CALL                             R1 3 1
      213 LOADK                            R3 K55 ["cameraExtrinsic"]
      214 GETTABLEKS                       R4 R0 K55 ["cameraExtrinsic"]
      216 GETUPVAL                         R5 3
      217 GETTABLEKS                       R5 R5 K26 ["constrain"]
      219 GETUPVAL                         R6 3
      220 GETTABLEKS                       R6 R6 K56 ["arrayOf"]
      222 GETUPVAL                         R7 3
      223 GETTABLEKS                       R7 R7 K45 ["Number"]
      225 CALL                             R6 1 1
      226 DUPTABLE                         R7 K60 [{["maxItems"] = 16, ["minItems"] = 16}]
      227 CALL                             R5 2 -1
      228 NAMECALL                         R1 R1 K31 ["validate"]
      230 CALL                             R1 -1 1
      231 LOADK                            R3 K61 ["cameraIntrinsic"]
      232 GETTABLEKS                       R4 R0 K61 ["cameraIntrinsic"]
      234 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      236 CALL                             R1 3 1
      237 LOADK                            R3 K61 ["cameraIntrinsic"]
      238 GETTABLEKS                       R4 R0 K61 ["cameraIntrinsic"]
      240 GETUPVAL                         R5 3
      241 GETTABLEKS                       R5 R5 K26 ["constrain"]
      243 GETUPVAL                         R6 3
      244 GETTABLEKS                       R6 R6 K56 ["arrayOf"]
      246 GETUPVAL                         R7 3
      247 GETTABLEKS                       R7 R7 K45 ["Number"]
      249 CALL                             R6 1 1
      250 DUPTABLE                         R7 K63 [{["maxItems"] = 9, ["minItems"] = 9}]
      251 CALL                             R5 2 -1
      252 NAMECALL                         R1 R1 K31 ["validate"]
      254 CALL                             R1 -1 1
      255 LOADK                            R3 K64 ["partialResults"]
      256 GETTABLEKS                       R4 R0 K64 ["partialResults"]
      258 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      260 CALL                             R1 3 1
      261 LOADK                            R3 K65 ["previewResolution"]
      262 GETTABLEKS                       R4 R0 K65 ["previewResolution"]
      264 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      266 CALL                             R1 3 1
      267 LOADK                            R3 K65 ["previewResolution"]
      268 GETTABLEKS                       R4 R0 K65 ["previewResolution"]
      270 GETUPVAL                         R5 3
      271 GETTABLEKS                       R5 R5 K26 ["constrain"]
      273 GETUPVAL                         R6 3
      274 GETTABLEKS                       R6 R6 K27 ["Integer"]
      276 DUPTABLE                         R7 K66 [{["maximum"] = 1024, ["minimum"] = 16}]
      277 CALL                             R5 2 -1
      278 NAMECALL                         R1 R1 K31 ["validate"]
      280 CALL                             R1 -1 1
      281 LOADK                            R3 K67 ["imageAssetId"]
      282 GETTABLEKS                       R4 R0 K67 ["imageAssetId"]
      284 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      286 CALL                             R1 3 1
      287 LOADK                            R3 K67 ["imageAssetId"]
      288 GETTABLEKS                       R4 R0 K67 ["imageAssetId"]
      290 GETUPVAL                         R5 3
      291 GETTABLEKS                       R5 R5 K26 ["constrain"]
      293 GETUPVAL                         R6 3
      294 GETTABLEKS                       R6 R6 K27 ["Integer"]
      296 DUPTABLE                         R7 K30 [{["minimum"] = 1}]
      297 CALL                             R5 2 -1
      298 NAMECALL                         R1 R1 K31 ["validate"]
      300 CALL                             R1 -1 1
      301 LOADK                            R3 K68 ["adminOptions"]
      302 GETTABLEKS                       R4 R0 K68 ["adminOptions"]
      304 NAMECALL                         R1 R1 K24 ["addFormParameter"]
      306 CALL                             R1 3 1
      307 GETUPVAL                         R3 5
      308 NEWTABLE                         R4 16 0
      310 GETUPVAL                         R5 6
      311 SETTABLEKS                       R5 R4 K69 ["400"]
      313 GETUPVAL                         R5 6
      314 SETTABLEKS                       R5 R4 K70 ["403"]
      316 GETUPVAL                         R5 6
      317 SETTABLEKS                       R5 R4 K71 ["409"]
      319 GETUPVAL                         R5 6
      320 SETTABLEKS                       R5 R4 K72 ["415"]
      322 GETUPVAL                         R5 6
      323 SETTABLEKS                       R5 R4 K73 ["422"]
      325 GETUPVAL                         R5 6
      326 SETTABLEKS                       R5 R4 K74 ["429"]
      328 GETUPVAL                         R5 6
      329 SETTABLEKS                       R5 R4 K75 ["500"]
      331 GETUPVAL                         R5 6
      332 SETTABLEKS                       R5 R4 K76 ["503"]
      334 GETUPVAL                         R5 6
      335 SETTABLEKS                       R5 R4 K77 ["504"]
      337 NAMECALL                         R1 R1 K78 ["returns"]
      339 CALL                             R1 3 -1
      340 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/texture-previews/{id}", ["operationId"] = "WorkflowEndpoint_GetTexturePreviewStatus", ["security"]}]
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
       10 SETTABLEKS                       R2 R1 K0 ["postWorkflowEndpointGenerateTexturePreview"]
       12 NEWCLOSURE                       R2 P1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U5
       18 SETTABLEKS                       R2 R1 K1 ["getWorkflowEndpointGetTexturePreviewStatus"]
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
       13 LOADK                            R4 K5 ["../Models/PostWorkflowEndpointGenerateTexturePreviewModel"]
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
