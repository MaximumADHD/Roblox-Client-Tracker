PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["postWorkflowEndpointStartAssetUpload"]
        3 DUPTABLE                         R2 K2 [{"body"}]
        4 GETTABLEKS                       R3 R0 K1 ["body"]
        6 SETTABLEKS                       R3 R2 K1 ["body"]
        8 CALL                             R1 1 1
        9 NAMECALL                         R1 R1 K3 ["sendAsync"]
       11 CALL                             R1 1 1
       12 GETTABLEKS                       R2 R1 K4 ["success"]
       14 JUMPIF                           R2 ; [+1]
       15 RETURN                           R1 1
       16 DUPTABLE                         R2 K8 [{["success"] = True, ["httpDetails"], ["data"]}]
       17 GETTABLEKS                       R3 R1 K6 ["httpDetails"]
       19 SETTABLEKS                       R3 R2 K6 ["httpDetails"]
       21 DUPTABLE                         R3 K10 [{"uploadId"}]
       22 GETTABLEKS                       R4 R1 K7 ["data"]
       24 GETTABLEKS                       R4 R4 K11 ["jobId"]
       26 SETTABLEKS                       R4 R3 K9 ["uploadId"]
       28 SETTABLEKS                       R3 R2 K7 ["data"]
       30 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getWorkflowEndpointGetAssetUploadStatus"]
        3 DUPTABLE                         R2 K2 [{"id"}]
        4 GETTABLEKS                       R3 R0 K3 ["uploadId"]
        6 SETTABLEKS                       R3 R2 K1 ["id"]
        8 CALL                             R1 1 1
        9 NAMECALL                         R1 R1 K4 ["sendAsync"]
       11 CALL                             R1 1 -1
       12 RETURN                           R1 -1

PROTO_2:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K0 ["Upload"]
        6 DUPTABLE                         R2 K3 [{"postStartAssetUploadAsync", "getAssetUploadStatusAsync"}]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R1
        9 SETTABLEKS                       R3 R2 K1 ["postStartAssetUploadAsync"]
       11 NEWCLOSURE                       R3 P1
       12 CAPTURE                          VAL R1
       13 SETTABLEKS                       R3 R2 K2 ["getAssetUploadStatusAsync"]
       15 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["OpenApiCubeGenerationGateway"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["StudioOpenApi"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["createGatewayClient"]
       29 CALL                             R3 1 1
       30 DUPCLOSURE                       R4 K12 [PROTO_2]
       31 CAPTURE                          VAL R3
       32 RETURN                           R4 1
