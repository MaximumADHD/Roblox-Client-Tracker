PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/workflow-bundle-runs", ["operationId"] = "WorkflowBundleRun_RunWorkflowBundle", ["security"]}]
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
       47 GETUPVAL                         R3 3
       48 GETTABLEKS                       R4 R0 K21 ["body"]
       50 NAMECALL                         R1 R1 K22 ["setBody"]
       52 CALL                             R1 3 1
       53 GETUPVAL                         R3 4
       54 NEWTABLE                         R4 4 0
       56 GETUPVAL                         R5 5
       57 SETTABLEKS                       R5 R4 K23 ["400"]
       59 GETUPVAL                         R5 5
       60 SETTABLEKS                       R5 R4 K24 ["403"]
       62 GETUPVAL                         R5 5
       63 SETTABLEKS                       R5 R4 K25 ["429"]
       65 GETUPVAL                         R5 5
       66 SETTABLEKS                       R5 R4 K26 ["500"]
       68 NAMECALL                         R1 R1 K27 ["returns"]
       70 CALL                             R1 3 -1
       71 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["buildRequest"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K7 [{["method"], ["pathTemplate"] = "/api/v1/workflow-bundle-runs/{runId}", ["operationId"] = "WorkflowBundleRun_GetWorkflowBundleRun", ["security"]}]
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
       47 LOADK                            R3 K21 ["{runId}"]
       48 GETTABLEKS                       R4 R0 K22 ["runId"]
       50 NAMECALL                         R1 R1 K23 ["addPathParameter"]
       52 CALL                             R1 3 1
       53 GETUPVAL                         R3 3
       54 NEWTABLE                         R4 4 0
       56 GETUPVAL                         R5 4
       57 SETTABLEKS                       R5 R4 K24 ["400"]
       59 GETUPVAL                         R5 4
       60 SETTABLEKS                       R5 R4 K25 ["403"]
       62 GETUPVAL                         R5 4
       63 SETTABLEKS                       R5 R4 K26 ["404"]
       65 GETUPVAL                         R5 4
       66 SETTABLEKS                       R5 R4 K27 ["500"]
       68 NAMECALL                         R1 R1 K28 ["returns"]
       70 CALL                             R1 3 -1
       71 RETURN                           R1 -1

PROTO_2:
        0 NEWTABLE                         R1 2 0
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 SETTABLEKS                       R2 R1 K0 ["postRunWorkflowBundle"]
       11 NEWCLOSURE                       R2 P1
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U4
       17 SETTABLEKS                       R2 R1 K1 ["getWorkflowBundleRun"]
       19 GETIMPORT                        R2 K4 [table.freeze]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 LOADK                            R1 K2 ["../../OpenApi"]
        4 CALL                             R0 1 1
        5 GETIMPORT                        R1 K1 [require]
        7 LOADK                            R2 K3 ["../Security"]
        8 CALL                             R1 1 1
        9 GETIMPORT                        R2 K1 [require]
       11 LOADK                            R3 K4 ["../Models/GetWorkflowBundleRunResponse"]
       12 CALL                             R2 1 1
       13 GETIMPORT                        R3 K1 [require]
       15 LOADK                            R4 K5 ["../Models/RunWorkflowBundleRequest"]
       16 CALL                             R3 1 1
       17 GETIMPORT                        R4 K1 [require]
       19 LOADK                            R5 K6 ["../Models/RunWorkflowBundleResponse"]
       20 CALL                             R4 1 1
       21 GETIMPORT                        R5 K1 [require]
       23 LOADK                            R6 K7 ["../Models/WorkflowBundleRunErrorResponse"]
       24 CALL                             R5 1 1
       25 NEWTABLE                         R6 1 0
       27 DUPCLOSURE                       R7 K8 [PROTO_2]
       28 CAPTURE                          VAL R0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R4
       32 CAPTURE                          VAL R5
       33 CAPTURE                          VAL R2
       34 SETTABLEKS                       R7 R6 K9 ["new"]
       36 GETIMPORT                        R7 K12 [table.freeze]
       38 MOVE                             R8 R6
       39 CALL                             R7 1 -1
       40 RETURN                           R7 -1
