PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["postWorkflowEndpointStartAssetUpload"]
        3 DUPTABLE                         R2 K3 [{"robloxctxAuthenticatedUserid", "body"}]
        4 GETTABLEKS                       R3 R0 K1 ["robloxctxAuthenticatedUserid"]
        6 SETTABLEKS                       R3 R2 K1 ["robloxctxAuthenticatedUserid"]
        8 GETTABLEKS                       R3 R0 K2 ["body"]
       10 SETTABLEKS                       R3 R2 K2 ["body"]
       12 CALL                             R1 1 1
       13 NAMECALL                         R1 R1 K4 ["sendAsync"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K5 ["success"]
       18 JUMPIF                           R2 ; [+1]
       19 RETURN                           R1 1
       20 DUPTABLE                         R2 K9 [{["success"] = True, ["httpDetails"], ["data"]}]
       21 GETTABLEKS                       R3 R1 K7 ["httpDetails"]
       23 SETTABLEKS                       R3 R2 K7 ["httpDetails"]
       25 DUPTABLE                         R3 K11 [{"uploadId"}]
       26 GETTABLEKS                       R4 R1 K8 ["data"]
       28 GETTABLEKS                       R4 R4 K12 ["jobId"]
       30 SETTABLEKS                       R4 R3 K10 ["uploadId"]
       32 SETTABLEKS                       R3 R2 K8 ["data"]
       34 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getWorkflowEndpointGetAssetUploadStatus"]
        3 DUPTABLE                         R2 K3 [{"robloxctxAuthenticatedUserid", "id"}]
        4 GETTABLEKS                       R3 R0 K1 ["robloxctxAuthenticatedUserid"]
        6 SETTABLEKS                       R3 R2 K1 ["robloxctxAuthenticatedUserid"]
        8 GETTABLEKS                       R3 R0 K4 ["uploadId"]
       10 SETTABLEKS                       R3 R2 K2 ["id"]
       12 CALL                             R1 1 1
       13 NAMECALL                         R1 R1 K5 ["sendAsync"]
       15 CALL                             R1 1 -1
       16 RETURN                           R1 -1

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
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["createGatewayClient"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K11 [PROTO_2]
       24 CAPTURE                          VAL R2
       25 RETURN                           R3 1
