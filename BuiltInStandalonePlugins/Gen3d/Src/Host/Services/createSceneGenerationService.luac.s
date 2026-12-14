PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["httpDetails"]
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["httpDetails"]
        5 GETTABLEKS                       R1 R1 K1 ["statusCode"]
        7 JUMP                             ; [+1]
        8 LOADNIL                          R1
        9 GETUPVAL                         R2 0
       10 GETIMPORT                        R3 K3 [select]
       12 LOADN                            R4 2
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K4 ["throwError"]
       16 MOVE                             R7 R0
       17 FASTPCALL                        pcall 2 ; [+2]
       18 GETIMPORT                        R5 K6 [pcall]
       20 CALL                             R5 2 -1
       21 CALL                             R3 -1 1
       22 LOADK                            R4 K7 ["Scene generation"]
       23 CALL                             R2 2 1
       24 RETURN                           R1 2

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["postWorkflowEndpointGenerateScene"]
        3 DUPTABLE                         R1 K2 [{"body"}]
        4 DUPTABLE                         R2 K9 [{"textPrompts", "imageAssetIds", "sceneSize", "originWorldCoordinate", "useMeshGen", "adminOptions"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["textPrompts"]
        8 SETTABLEKS                       R3 R2 K3 ["textPrompts"]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K4 ["imageAssetIds"]
       13 SETTABLEKS                       R3 R2 K4 ["imageAssetIds"]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K5 ["sceneSize"]
       18 JUMPIFNOT                        R4 ; [+8]
       19 GETUPVAL                         R3 2
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K5 ["sceneSize"]
       23 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       25 CALL                             R3 2 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R3
       28 SETTABLEKS                       R3 R2 K5 ["sceneSize"]
       30 GETUPVAL                         R4 1
       31 GETTABLEKS                       R4 R4 K6 ["originWorldCoordinate"]
       33 JUMPIFNOT                        R4 ; [+8]
       34 GETUPVAL                         R3 2
       35 GETUPVAL                         R5 1
       36 GETTABLEKS                       R5 R5 K6 ["originWorldCoordinate"]
       38 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       40 CALL                             R3 2 1
       41 JUMP                             ; [+1]
       42 LOADNIL                          R3
       43 SETTABLEKS                       R3 R2 K6 ["originWorldCoordinate"]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R3 R3 K7 ["useMeshGen"]
       48 SETTABLEKS                       R3 R2 K7 ["useMeshGen"]
       50 GETUPVAL                         R4 1
       51 GETTABLEKS                       R4 R4 K8 ["adminOptions"]
       53 JUMPIFNOT                        R4 ; [+8]
       54 GETUPVAL                         R3 2
       55 GETUPVAL                         R5 1
       56 GETTABLEKS                       R5 R5 K8 ["adminOptions"]
       58 NAMECALL                         R3 R3 K10 ["JSONDecode"]
       60 CALL                             R3 2 1
       61 JUMP                             ; [+1]
       62 LOADNIL                          R3
       63 SETTABLEKS                       R3 R2 K8 ["adminOptions"]
       65 SETTABLEKS                       R2 R1 K1 ["body"]
       67 CALL                             R0 1 1
       68 NAMECALL                         R0 R0 K11 ["sendAsync"]
       70 CALL                             R0 1 -1
       71 RETURN                           R0 -1

PROTO_2:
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
       22 JUMPIFNOT                        R1 ; [+11]
       23 DUPTABLE                         R2 K6 [{["ok"] = False, ["errorMessage"]}]
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K7 ["Constants"]
       27 GETTABLEKS                       R3 R3 K8 ["AssetRequiredErrors"]
       29 GETTABLEKS                       R3 R3 K9 ["SceneReferenceImages"]
       31 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       33 RETURN                           R2 1
       34 GETUPVAL                         R2 1
       35 GETTABLEKS                       R2 R2 K10 ["callWithOptions"]
       37 NEWCLOSURE                       R3 P0
       38 CAPTURE                          UPVAL U2
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U3
       41 NEWTABLE                         R4 0 0
       43 CALL                             R2 2 1
       44 GETTABLEKS                       R3 R2 K11 ["success"]
       46 JUMPIF                           R3 ; [+32]
       47 GETTABLEKS                       R6 R2 K12 ["httpDetails"]
       49 JUMPIFNOT                        R6 ; [+5]
       50 GETTABLEKS                       R5 R2 K12 ["httpDetails"]
       52 GETTABLEKS                       R5 R5 K13 ["statusCode"]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R5
       56 GETUPVAL                         R6 4
       57 GETIMPORT                        R7 K15 [select]
       59 LOADN                            R8 2
       60 GETUPVAL                         R10 1
       61 GETTABLEKS                       R10 R10 K16 ["throwError"]
       63 MOVE                             R11 R2
       64 FASTPCALL                        pcall 2 ; [+2]
       65 GETIMPORT                        R9 K18 [pcall]
       67 CALL                             R9 2 -1
       68 CALL                             R7 -1 1
       69 LOADK                            R8 K19 ["Scene generation"]
       70 CALL                             R6 2 1
       71 MOVE                             R3 R5
       72 MOVE                             R4 R6
       73 DUPTABLE                         R5 K20 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       74 SETTABLEKS                       R3 R5 K13 ["statusCode"]
       76 SETTABLEKS                       R4 R5 K5 ["errorMessage"]
       78 RETURN                           R5 1
       79 DUPTABLE                         R3 K23 [{["ok"] = True, ["statusCode"], ["jobId"]}]
       80 GETTABLEKS                       R4 R2 K12 ["httpDetails"]
       82 GETTABLEKS                       R4 R4 K13 ["statusCode"]
       84 SETTABLEKS                       R4 R3 K13 ["statusCode"]
       86 GETTABLEKS                       R4 R2 K24 ["data"]
       88 GETTABLEKS                       R4 R4 K22 ["jobId"]
       90 SETTABLEKS                       R4 R3 K22 ["jobId"]
       92 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getWorkflowEndpointGetSceneGenerationStatus"]
        3 DUPTABLE                         R1 K2 [{"id"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["id"]
        7 CALL                             R0 1 1
        8 NAMECALL                         R0 R0 K3 ["sendAsync"]
       10 CALL                             R0 1 -1
       11 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["callWithOptions"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 NEWTABLE                         R3 0 0
        8 CALL                             R1 2 1
        9 GETTABLEKS                       R2 R1 K1 ["success"]
       11 JUMPIF                           R2 ; [+32]
       12 GETTABLEKS                       R5 R1 K2 ["httpDetails"]
       14 JUMPIFNOT                        R5 ; [+5]
       15 GETTABLEKS                       R4 R1 K2 ["httpDetails"]
       17 GETTABLEKS                       R4 R4 K3 ["statusCode"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R4
       21 GETUPVAL                         R5 2
       22 GETIMPORT                        R6 K5 [select]
       24 LOADN                            R7 2
       25 GETUPVAL                         R9 0
       26 GETTABLEKS                       R9 R9 K6 ["throwError"]
       28 MOVE                             R10 R1
       29 FASTPCALL                        pcall 2 ; [+2]
       30 GETIMPORT                        R8 K8 [pcall]
       32 CALL                             R8 2 -1
       33 CALL                             R6 -1 1
       34 LOADK                            R7 K9 ["Scene generation"]
       35 CALL                             R5 2 1
       36 MOVE                             R2 R4
       37 MOVE                             R3 R5
       38 DUPTABLE                         R4 K13 [{["ok"] = False, ["statusCode"], ["errorMessage"]}]
       39 SETTABLEKS                       R2 R4 K3 ["statusCode"]
       41 SETTABLEKS                       R3 R4 K12 ["errorMessage"]
       43 RETURN                           R4 1
       44 GETTABLEKS                       R2 R1 K14 ["data"]
       46 GETTABLEKS                       R5 R2 K15 ["result"]
       48 FASTCALL1                        TYPEOF R5 ; [+2]
       49 GETIMPORT                        R4 K17 [typeof]
       51 CALL                             R4 1 1
       52 JUMPIFNOTEQKS                    R4 K18 ["table"] ; [+4]
       54 GETTABLEKS                       R3 R2 K15 ["result"]
       56 JUMP                             ; [+1]
       57 LOADNIL                          R3
       58 JUMPIFNOT                        R3 ; [+3]
       59 GETTABLEKS                       R4 R3 K19 ["scriptUrl"]
       61 JUMP                             ; [+2]
       62 GETTABLEKS                       R4 R2 K19 ["scriptUrl"]
       64 DUPTABLE                         R5 K23 [{["ok"] = True, ["statusCode"], ["status"], ["currentStage"], ["scriptUrl"], ["errorMessage"]}]
       65 GETTABLEKS                       R6 R1 K2 ["httpDetails"]
       67 GETTABLEKS                       R6 R6 K3 ["statusCode"]
       69 SETTABLEKS                       R6 R5 K3 ["statusCode"]
       71 GETUPVAL                         R6 3
       72 GETTABLEKS                       R6 R6 K24 ["LayoutGenOps"]
       74 GETTABLEKS                       R6 R6 K25 ["normalizeSceneStatus"]
       76 GETTABLEKS                       R7 R2 K21 ["status"]
       78 MOVE                             R8 R4
       79 CALL                             R6 2 1
       80 SETTABLEKS                       R6 R5 K21 ["status"]
       82 GETTABLEKS                       R6 R2 K22 ["currentStage"]
       84 JUMPIF                           R6 ; [+5]
       85 GETTABLEKS                       R6 R2 K26 ["step"]
       87 JUMPIF                           R6 ; [+2]
       88 GETTABLEKS                       R6 R2 K27 ["stage"]
       90 SETTABLEKS                       R6 R5 K22 ["currentStage"]
       92 SETTABLEKS                       R4 R5 K19 ["scriptUrl"]
       94 GETTABLEKS                       R6 R2 K28 ["error"]
       96 SETTABLEKS                       R6 R5 K12 ["errorMessage"]
       98 RETURN                           R5 1

PROTO_5:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+4]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 GETTABLEKS                       R1 R1 K0 ["SceneGeneration"]
        6 DUPCLOSURE                       R2 K1 [PROTO_0]
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 DUPTABLE                         R3 K4 [{"startAsync", "getStatusAsync"}]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U1
       16 SETTABLEKS                       R4 R3 K2 ["startAsync"]
       18 NEWCLOSURE                       R4 P2
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R1
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U3
       23 SETTABLEKS                       R4 R3 K3 ["getStatusAsync"]
       25 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Gen3dCore"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Util"]
       26 GETTABLEKS                       R4 R4 K14 ["StudioEndpointUtil"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K13 ["Util"]
       35 GETTABLEKS                       R5 R5 K15 ["createGatewayClient"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K12 ["Src"]
       42 GETTABLEKS                       R6 R6 K13 ["Util"]
       44 GETTABLEKS                       R6 R6 K16 ["formatBackendError"]
       46 CALL                             R5 1 1
       47 DUPCLOSURE                       R6 K17 [PROTO_5]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R0
       53 RETURN                           R6 1
