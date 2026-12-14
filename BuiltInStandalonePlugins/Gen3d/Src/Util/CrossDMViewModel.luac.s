PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 GETTABLEKS                       R2 R0 K0 ["slots"]
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 FORGPREP                         R2
        7 DUPTABLE                         R7 K7 [{"index", "status", "imageId", "mimeType", "errorMessage", "failureReason"}]
        8 GETTABLEKS                       R8 R6 K1 ["index"]
       10 SETTABLEKS                       R8 R7 K1 ["index"]
       12 GETTABLEKS                       R8 R6 K2 ["status"]
       14 SETTABLEKS                       R8 R7 K2 ["status"]
       16 GETTABLEKS                       R8 R6 K3 ["imageId"]
       18 SETTABLEKS                       R8 R7 K3 ["imageId"]
       20 GETTABLEKS                       R8 R6 K4 ["mimeType"]
       22 SETTABLEKS                       R8 R7 K4 ["mimeType"]
       24 GETTABLEKS                       R8 R6 K5 ["errorMessage"]
       26 SETTABLEKS                       R8 R7 K5 ["errorMessage"]
       28 GETTABLEKS                       R8 R6 K6 ["failureReason"]
       30 SETTABLEKS                       R8 R7 K6 ["failureReason"]
       32 SETTABLE                         R7 R1 R5
       33 FORGLOOP                         R2 2 ; [-27]
       35 DUPTABLE                         R2 K16 [{"stage", "requestId", "prompt", "model", "autoSelectView", "keepExistingUv", "slots", "pickedSlotIndex", "texturingStartTime", "errorMessage", "failureReason"}]
       36 GETTABLEKS                       R3 R0 K8 ["stage"]
       38 SETTABLEKS                       R3 R2 K8 ["stage"]
       40 GETTABLEKS                       R3 R0 K9 ["requestId"]
       42 SETTABLEKS                       R3 R2 K9 ["requestId"]
       44 GETTABLEKS                       R3 R0 K10 ["prompt"]
       46 SETTABLEKS                       R3 R2 K10 ["prompt"]
       48 GETTABLEKS                       R3 R0 K11 ["model"]
       50 SETTABLEKS                       R3 R2 K11 ["model"]
       52 GETTABLEKS                       R3 R0 K12 ["autoSelectView"]
       54 SETTABLEKS                       R3 R2 K12 ["autoSelectView"]
       56 GETTABLEKS                       R3 R0 K13 ["keepExistingUv"]
       58 SETTABLEKS                       R3 R2 K13 ["keepExistingUv"]
       60 SETTABLEKS                       R1 R2 K0 ["slots"]
       62 GETTABLEKS                       R3 R0 K14 ["pickedSlotIndex"]
       64 SETTABLEKS                       R3 R2 K14 ["pickedSlotIndex"]
       66 GETTABLEKS                       R3 R0 K15 ["texturingStartTime"]
       68 SETTABLEKS                       R3 R2 K15 ["texturingStartTime"]
       70 GETTABLEKS                       R3 R0 K5 ["errorMessage"]
       72 SETTABLEKS                       R3 R2 K5 ["errorMessage"]
       74 GETTABLEKS                       R3 R0 K6 ["failureReason"]
       76 SETTABLEKS                       R3 R2 K6 ["failureReason"]
       78 RETURN                           R2 1

PROTO_1:
        0 LOADK                            R4 K0 ["Gen3dViewModel"]
        1 DUPTABLE                         R5 K7 [{"visible", "selection", "generation", "activeGenerationUniqueIds", "referenceImage", "editSessionId"}]
        2 GETTABLEKS                       R6 R1 K1 ["visible"]
        4 SETTABLEKS                       R6 R5 K1 ["visible"]
        6 GETTABLEKS                       R6 R1 K2 ["selection"]
        8 SETTABLEKS                       R6 R5 K2 ["selection"]
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R7 R1 K3 ["generation"]
       13 CALL                             R6 1 1
       14 SETTABLEKS                       R6 R5 K3 ["generation"]
       16 GETTABLEKS                       R6 R1 K4 ["activeGenerationUniqueIds"]
       18 JUMPIF                           R6 ; [+2]
       19 NEWTABLE                         R6 0 0
       21 SETTABLEKS                       R6 R5 K4 ["activeGenerationUniqueIds"]
       23 GETTABLEKS                       R6 R1 K5 ["referenceImage"]
       25 JUMPIF                           R6 ; [+1]
       26 GETUPVAL                         R6 1
       27 SETTABLEKS                       R6 R5 K5 ["referenceImage"]
       29 GETTABLEKS                       R6 R1 K6 ["editSessionId"]
       31 SETTABLEKS                       R6 R5 K6 ["editSessionId"]
       33 NAMECALL                         R2 R0 K8 ["SetItem"]
       35 CALL                             R2 3 0
       36 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 LOADK                            R6 K0 ["Gen3dIntent:"]
        1 MOVE                             R7 R1
        2 CONCAT                           R5 R6 R7
        3 MOVE                             R6 R2
        4 NAMECALL                         R3 R0 K1 ["OnInvoke"]
        6 CALL                             R3 3 1
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R3
        9 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 LOADK                            R4 K0 ["Gen3dViewModel"]
        1 NAMECALL                         R2 R0 K1 ["GetItem"]
        3 CALL                             R2 2 1
        4 JUMPIFEQKNIL                     R2 ; [+4]
        6 MOVE                             R3 R1
        7 MOVE                             R4 R2
        8 CALL                             R3 1 0
        9 LOADK                            R5 K0 ["Gen3dViewModel"]
       10 MOVE                             R6 R1
       11 NAMECALL                         R3 R0 K2 ["OnSetItem"]
       13 CALL                             R3 3 1
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R3
       16 RETURN                           R4 1

PROTO_6:
        0 PREPVARARGS                      2
        1 LOADK                            R5 K0 ["Gen3dIntent:"]
        2 MOVE                             R6 R1
        3 CONCAT                           R4 R5 R6
        4 GETVARARGS                       R5 -1
        5 NAMECALL                         R2 R0 K1 ["Invoke"]
        7 CALL                             R2 -1 0
        8 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["BoxSessionsViewModel"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Types"]
       22 CALL                             R2 1 1
       23 DUPTABLE                         R3 K36 [{["StartGeneration"] = "startGeneration", ["PickSlot"] = "pickSlot", ["Cancel"] = "cancel", ["StartBatch"] = "startBatch", ["SetPrompt"] = "setPrompt", ["SetModel"] = "setModel", ["SetAutoSelectView"] = "setAutoSelectView", ["SetKeepExistingUv"] = "setKeepExistingUv", ["Open"] = "open", ["Close"] = "close", ["Hide"] = "hide", ["PickReferenceImage"] = "pickReferenceImage", ["ClearReferenceImage"] = "clearReferenceImage"}]
       24 DUPTABLE                         R4 K39 [{["status"] = "None"}]
       25 DUPCLOSURE                       R5 K40 [PROTO_0]
       26 NEWTABLE                         R6 2 0
       28 DUPCLOSURE                       R7 K41 [PROTO_1]
       29 CAPTURE                          VAL R5
       30 CAPTURE                          VAL R4
       31 SETTABLEKS                       R7 R6 K42 ["publish"]
       33 DUPCLOSURE                       R7 K43 [PROTO_3]
       34 SETTABLEKS                       R7 R6 K44 ["onIntent"]
       36 NEWTABLE                         R7 2 0
       38 DUPCLOSURE                       R8 K45 [PROTO_5]
       39 SETTABLEKS                       R8 R7 K46 ["subscribe"]
       41 DUPCLOSURE                       R8 K47 [PROTO_6]
       42 SETTABLEKS                       R8 R7 K48 ["sendIntent"]
       44 DUPTABLE                         R8 K54 [{"Model", "View", "BoxSessions", "Intents", "sanitizeGeneration"}]
       45 SETTABLEKS                       R6 R8 K49 ["Model"]
       47 SETTABLEKS                       R7 R8 K50 ["View"]
       49 GETTABLEKS                       R9 R1 K55 ["create"]
       51 LOADK                            R10 K56 ["TextureGen"]
       52 CALL                             R9 1 1
       53 SETTABLEKS                       R9 R8 K51 ["BoxSessions"]
       55 SETTABLEKS                       R3 R8 K52 ["Intents"]
       57 SETTABLEKS                       R5 R8 K53 ["sanitizeGeneration"]
       59 RETURN                           R8 1
