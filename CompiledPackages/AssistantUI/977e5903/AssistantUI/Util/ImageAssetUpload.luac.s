PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["getUserId"]
        2 CALL                             R4 0 1
        3 GETTABLEKS                       R5 R0 K1 ["tools"]
        5 GETTABLEKS                       R5 R5 K2 ["uploadImage"]
        7 GETTABLEKS                       R5 R5 K3 ["publishAssetAsync"]
        9 MOVE                             R6 R1
       10 DUPTABLE                         R7 K16 [{["AssetType"] = "Image", ["AssetName"], ["Description"], ["AssetId"] = , ["CreatorId"], ["CreatorType"], ["ContentType"] = "", ["Token"] = "", ["AdditionalParameters"]}]
       11 MOVE                             R9 R2
       12 LOADK                            R10 K17 ["_"]
       13 FASTCALL1                        TOSTRING R4 ; [+3]
       14 MOVE                             R12 R4
       15 GETIMPORT                        R11 K19 [tostring]
       17 CALL                             R11 1 1
       18 LOADK                            R12 K17 ["_"]
       19 GETIMPORT                        R14 K22 [os.time]
       21 CALL                             R14 0 -1
       22 FASTCALL                         TOSTRING ; [+2]
       23 GETIMPORT                        R13 K19 [tostring]
       25 CALL                             R13 -1 1
       26 CONCAT                           R8 R9 R13
       27 SETTABLEKS                       R8 R7 K6 ["AssetName"]
       29 SETTABLEKS                       R3 R7 K7 ["Description"]
       31 SETTABLEKS                       R4 R7 K10 ["CreatorId"]
       33 GETIMPORT                        R8 K26 [Enum.AssetCreatorType.User]
       35 SETTABLEKS                       R8 R7 K11 ["CreatorType"]
       37 DUPTABLE                         R8 K29 [{["PublishAsPackage"] = False}]
       38 SETTABLEKS                       R8 R7 K15 ["AdditionalParameters"]
       40 CALL                             R5 2 1
       41 GETTABLEKS                       R6 R5 K8 ["AssetId"]
       43 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Guest"]
       11 GETTABLEKS                       R2 R2 K7 ["Environment"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_0]
       15 RETURN                           R2 1
