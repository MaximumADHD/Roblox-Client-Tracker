PROTO_0:
        0 GETUPVAL                         R2 0
        1 NAMECALL                         R2 R2 K0 ["GetUserId"]
        3 CALL                             R2 1 1
        4 GETUPVAL                         R3 1
        5 MOVE                             R5 R0
        6 DUPTABLE                         R6 K13 [{["AssetType"] = "Image", ["AssetName"], ["Description"], ["AssetId"] = , ["CreatorId"], ["CreatorType"], ["ContentType"] = "", ["Token"] = "", ["AdditionalParameters"]}]
        7 LOADK                            R7 K14 ["Gen3dReferenceImage_%*_%*"]
        8 MOVE                             R9 R2
        9 GETIMPORT                        R10 K17 [os.time]
       11 CALL                             R10 0 1
       12 NAMECALL                         R7 R7 K18 ["format"]
       14 CALL                             R7 3 1
       15 SETTABLEKS                       R7 R6 K3 ["AssetName"]
       17 SETTABLEKS                       R1 R6 K4 ["Description"]
       19 SETTABLEKS                       R2 R6 K7 ["CreatorId"]
       21 GETIMPORT                        R7 K22 [Enum.AssetCreatorType.User]
       23 SETTABLEKS                       R7 R6 K8 ["CreatorType"]
       25 DUPTABLE                         R7 K25 [{["PublishAsPackage"] = False}]
       26 SETTABLEKS                       R7 R6 K12 ["AdditionalParameters"]
       28 NAMECALL                         R3 R3 K26 ["CreateAssetOrAssetVersionAndPollAssetWithTelemetryAsyncWithAddParamErrorJson"]
       30 CALL                             R3 3 1
       31 GETTABLEKS                       R4 R3 K5 ["AssetId"]
       33 RETURN                           R4 1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 NEWTABLE                         R1 0 0
        6 MOVE                             R2 R0
        7 LOADNIL                          R3
        8 LOADNIL                          R4
        9 FORGPREP                         R2
       10 GETTABLEKS                       R9 R6 K0 ["content"]
       12 FASTCALL2                        TABLE_INSERT R1 R9 ; [+4]
       14 MOVE                             R8 R1
       15 GETIMPORT                        R7 K3 [table.insert]
       17 CALL                             R7 2 0
       18 FORGLOOP                         R2 2 ; [-9]
       20 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R4 0
        1 GETTABLE                         R3 R4 R0
        2 JUMPIFNOT                        R3 ; [+35]
        3 GETTABLEKS                       R4 R3 K0 ["done"]
        5 JUMPIF                           R4 ; [+11]
        6 GETIMPORT                        R4 K3 [coroutine.status]
        8 GETTABLEKS                       R5 R3 K4 ["owner"]
       10 CALL                             R4 1 1
       11 JUMPIFEQKS                       R4 K5 ["dead"] ; [+5]
       13 GETIMPORT                        R4 K8 [task.wait]
       15 CALL                             R4 0 0
       16 JUMPBACK                         ; [-14]
       17 GETTABLEKS                       R4 R3 K0 ["done"]
       19 JUMPIFNOT                        R4 ; [+5]
       20 GETTABLEKS                       R4 R3 K9 ["ok"]
       22 GETTABLEKS                       R5 R3 K10 ["value"]
       24 RETURN                           R4 2
       25 GETUPVAL                         R5 0
       26 GETTABLE                         R4 R5 R0
       27 JUMPIFNOTEQ                      R4 R3 ; [+4]
       29 GETUPVAL                         R4 0
       30 LOADNIL                          R5
       31 SETTABLE                         R5 R4 R0
       32 GETUPVAL                         R4 1
       33 MOVE                             R5 R0
       34 MOVE                             R6 R1
       35 MOVE                             R7 R2
       36 CALL                             R4 3 -1
       37 RETURN                           R4 -1
       38 DUPTABLE                         R4 K13 [{[1] = False, ["ok"] = False, ["value"] = , ["owner"]}]
       39 GETIMPORT                        R5 K15 [coroutine.running]
       41 CALL                             R5 0 1
       42 SETTABLEKS                       R5 R4 K4 ["owner"]
       44 GETUPVAL                         R5 0
       45 SETTABLE                         R4 R5 R0
       46 MOVE                             R6 R2
       47 GETIMPORT                        R7 K18 [buffer.tostring]
       49 MOVE                             R8 R0
       50 CALL                             R7 1 1
       51 MOVE                             R8 R1
       52 FASTPCALL                        pcall 3 ; [+2]
       53 GETIMPORT                        R5 K20 [pcall]
       55 CALL                             R5 3 2
       56 JUMPIFNOT                        R5 ; [+9]
       57 FASTCALL1                        TYPEOF R6 ; [+3]
       58 MOVE                             R8 R6
       59 GETIMPORT                        R7 K22 [typeof]
       61 CALL                             R7 1 1
       62 JUMPIFEQKS                       R7 K23 ["number"] ; [+3]
       64 LOADB                            R5 0
       65 LOADK                            R6 K24 ["publish returned no AssetId"]
       66 LOADB                            R7 1
       67 SETTABLEKS                       R5 R4 K9 ["ok"]
       69 SETTABLEKS                       R6 R4 K10 ["value"]
       71 SETTABLEKS                       R7 R4 K0 ["done"]
       73 JUMPIF                           R5 ; [+3]
       74 GETUPVAL                         R7 0
       75 LOADNIL                          R8
       76 SETTABLE                         R8 R7 R0
       77 RETURN                           R5 2

PROTO_3:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 LENGTH                           R3 R0
        3 JUMPIFNOTEQKN                    R3 K0 [0] ; [+3]
        5 LOADNIL                          R3
        6 RETURN                           R3 1
        7 LENGTH                           R3 R0
        8 LOADN                            R4 4
        9 JUMPIFNOTLT                      R4 R3 ; [+13]
       11 GETIMPORT                        R3 K2 [warn]
       13 LOADK                            R4 K3 ["[Gen3d] %*: %* images exceed the %* allowed as assets"]
       14 MOVE                             R6 R1
       15 LENGTH                           R7 R0
       16 LOADN                            R8 4
       17 NAMECALL                         R4 R4 K4 ["format"]
       19 CALL                             R4 4 1
       20 CALL                             R3 1 0
       21 LOADNIL                          R3
       22 RETURN                           R3 1
       23 MOVE                             R3 R2
       24 JUMPIF                           R3 ; [+1]
       25 GETUPVAL                         R3 0
       26 NEWTABLE                         R4 0 0
       28 MOVE                             R5 R0
       29 LOADNIL                          R6
       30 LOADNIL                          R7
       31 FORGPREP                         R5
       32 GETUPVAL                         R10 1
       33 MOVE                             R11 R9
       34 MOVE                             R12 R1
       35 MOVE                             R13 R3
       36 CALL                             R10 3 2
       37 JUMPIF                           R10 ; [+11]
       38 GETIMPORT                        R12 K2 [warn]
       40 LOADK                            R13 K5 ["[Gen3d] %* upload failed: %*"]
       41 MOVE                             R15 R1
       42 MOVE                             R16 R11
       43 NAMECALL                         R13 R13 K4 ["format"]
       45 CALL                             R13 3 1
       46 CALL                             R12 1 0
       47 LOADNIL                          R12
       48 RETURN                           R12 1
       49 FASTCALL2                        TABLE_INSERT R4 R11 ; [+5]
       51 MOVE                             R13 R4
       52 MOVE                             R14 R11
       53 GETIMPORT                        R12 K8 [table.insert]
       55 CALL                             R12 2 0
       56 FORGLOOP                         R5 2 ; [-25]
       58 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["PublishService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 DUPCLOSURE                       R2 K5 [PROTO_0]
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R0
       16 DUPCLOSURE                       R3 K6 [PROTO_1]
       17 NEWTABLE                         R5 0 0
       19 DUPTABLE                         R6 K9 [{["__mode"] = "k"}]
       20 FASTCALL2                        SETMETATABLE R5 R6 ; [+3]
       22 GETIMPORT                        R4 K11 [setmetatable]
       24 CALL                             R4 2 1
       25 DUPCLOSURE                       R5 K12 [PROTO_2]
       26 CAPTURE                          VAL R4
       27 CAPTURE                          VAL R5
       28 DUPCLOSURE                       R6 K13 [PROTO_3]
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R5
       31 DUPTABLE                         R7 K17 [{"publishImageAsync", "contentsOf", "publishImageAssets"}]
       32 SETTABLEKS                       R2 R7 K14 ["publishImageAsync"]
       34 SETTABLEKS                       R3 R7 K15 ["contentsOf"]
       36 SETTABLEKS                       R6 R7 K16 ["publishImageAssets"]
       38 RETURN                           R7 1
