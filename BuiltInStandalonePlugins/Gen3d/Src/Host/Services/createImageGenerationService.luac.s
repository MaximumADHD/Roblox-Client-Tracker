PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateImage"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K9 [{"textPrompt", "model", "aspectRatio", "imageAssetIds", "removeBackground", "seed"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["textPrompt"]
        8 SETTABLEKS                       R3 R2 K3 ["textPrompt"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["model"]
       13 SETTABLEKS                       R3 R2 K4 ["model"]
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K5 ["aspectRatio"]
       18 SETTABLEKS                       R3 R2 K5 ["aspectRatio"]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K6 ["imageAssetIds"]
       23 SETTABLEKS                       R3 R2 K6 ["imageAssetIds"]
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K7 ["removeBackground"]
       28 SETTABLEKS                       R3 R2 K7 ["removeBackground"]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K8 ["seed"]
       33 SETTABLEKS                       R3 R2 K8 ["seed"]
       35 SETTABLEKS                       R2 R1 K1 ["body"]
       37 CALL                             R0 1 1
       38 NAMECALL                         R0 R0 K10 ["sendAsync"]
       40 CALL                             R0 1 -1
       41 RETURN                           R0 -1

PROTO_1:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["images"]
        3 JUMPIFEQKNIL                     R2 ; [+18]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R3 R0 K0 ["images"]
        8 LENGTH                           R2 R3
        9 LOADN                            R3 0
       10 JUMPIFNOTLT                      R3 R2 ; [+11]
       12 GETTABLEKS                       R3 R0 K1 ["imageAssetIds"]
       14 JUMPIF                           R3 ; [+2]
       15 NEWTABLE                         R3 0 0
       17 LENGTH                           R2 R3
       18 JUMPIFEQKN                       R2 K2 [0] ; [+2]
       20 LOADB                            R1 0 +1
       21 LOADB                            R1 1
       22 JUMPIFNOT                        R1 ; [+7]
       23 DUPTABLE                         R2 K6 [{["ok"] = False, ["errorMessage"]}]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K7 ["ImageGenerationReferenceImages"]
       27 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       29 RETURN                           R2 1
       30 GETUPVAL                         R2 1
       31 GETTABLEKS                       R2 R2 K8 ["callWithOptions"]
       33 NEWCLOSURE                       R3 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 NEWTABLE                         R4 0 0
       38 CALL                             R2 2 1
       39 GETTABLEKS                       R3 R2 K9 ["success"]
       41 JUMPIF                           R3 ; [+30]
       42 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       44 JUMPIFNOT                        R4 ; [+5]
       45 GETTABLEKS                       R3 R2 K10 ["httpDetails"]
       47 GETTABLEKS                       R3 R3 K11 ["statusCode"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R3
       51 DUPTABLE                         R4 K12 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       52 SETTABLEKS                       R3 R4 K11 ["statusCode"]
       54 GETUPVAL                         R5 3
       55 GETIMPORT                        R6 K14 [select]
       57 LOADN                            R7 2
       58 GETUPVAL                         R9 1
       59 GETTABLEKS                       R9 R9 K15 ["throwError"]
       61 MOVE                             R10 R2
       62 FASTPCALL                        pcall 2 ; [+2]
       63 GETIMPORT                        R8 K17 [pcall]
       65 CALL                             R8 2 -1
       66 CALL                             R6 -1 1
       67 LOADK                            R7 K18 ["Image generation"]
       68 CALL                             R5 2 1
       69 SETTABLEKS                       R5 R4 K5 ["errorMessage"]
       71 RETURN                           R4 1
       72 DUPTABLE                         R3 K21 [{["ok"] = True, ["statusCode"], ["imageGenerationId"]}]
       73 GETTABLEKS                       R4 R2 K10 ["httpDetails"]
       75 GETTABLEKS                       R4 R4 K11 ["statusCode"]
       77 SETTABLEKS                       R4 R3 K11 ["statusCode"]
       79 GETTABLEKS                       R4 R2 K22 ["data"]
       81 GETTABLEKS                       R4 R4 K23 ["jobId"]
       83 SETTABLEKS                       R4 R3 K20 ["imageGenerationId"]
       85 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetImageGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADK                            R3 K0 ["Image generation"]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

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
       12 GETTABLEKS                       R3 R1 K2 ["httpDetails"]
       14 JUMPIFNOT                        R3 ; [+5]
       15 GETTABLEKS                       R2 R1 K2 ["httpDetails"]
       17 GETTABLEKS                       R2 R2 K3 ["statusCode"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 DUPTABLE                         R3 K7 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       22 SETTABLEKS                       R2 R3 K3 ["statusCode"]
       24 GETUPVAL                         R4 2
       25 GETIMPORT                        R5 K9 [select]
       27 LOADN                            R6 2
       28 GETUPVAL                         R8 0
       29 GETTABLEKS                       R8 R8 K10 ["throwError"]
       31 MOVE                             R9 R1
       32 FASTPCALL                        pcall 2 ; [+2]
       33 GETIMPORT                        R7 K12 [pcall]
       35 CALL                             R7 2 -1
       36 CALL                             R5 -1 1
       37 LOADK                            R6 K13 ["Image generation"]
       38 CALL                             R4 2 1
       39 SETTABLEKS                       R4 R3 K6 ["errorMessage"]
       41 RETURN                           R3 1
       42 GETTABLEKS                       R2 R1 K14 ["data"]
       44 GETUPVAL                         R3 3
       45 GETTABLEKS                       R3 R3 K15 ["toGetStatusResult"]
       47 LOADB                            R4 1
       48 GETTABLEKS                       R5 R1 K2 ["httpDetails"]
       50 GETTABLEKS                       R5 R5 K3 ["statusCode"]
       52 MOVE                             R6 R2
       53 GETUPVAL                         R7 3
       54 GETTABLEKS                       R7 R7 K16 ["extractFailureMessage"]
       56 MOVE                             R8 R2
       57 DUPCLOSURE                       R9 K17 [PROTO_3]
       58 CAPTURE                          UPVAL U2
       59 CALL                             R7 2 -1
       60 CALL                             R3 -1 1
       61 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETTABLEKS                       R0 R0 K0 ["ImageGeneration"]
        4 DUPTABLE                         R1 K3 [{"startAsync", "getStatusAsync"}]
        5 NEWCLOSURE                       R2 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U3
       10 SETTABLEKS                       R2 R1 K1 ["startAsync"]
       12 NEWCLOSURE                       R2 P1
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          UPVAL U4
       17 SETTABLEKS                       R2 R1 K2 ["getStatusAsync"]
       19 RETURN                           R1 1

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
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["OpenApiCubeGenerationGateway"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["StudioEndpointUtil"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["createGatewayClient"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K10 ["Util"]
       45 GETTABLEKS                       R6 R6 K13 ["formatBackendError"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R6 R1 K14 ["ImageGenerationResponseOps"]
       50 GETTABLEKS                       R7 R1 K15 ["Constants"]
       52 GETTABLEKS                       R7 R7 K16 ["AssetRequiredErrors"]
       54 DUPCLOSURE                       R8 K17 [PROTO_5]
       55 CAPTURE                          VAL R4
       56 CAPTURE                          VAL R7
       57 CAPTURE                          VAL R3
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R6
       60 RETURN                           R8 1
