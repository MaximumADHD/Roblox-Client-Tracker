PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["CFrame"]
        2 GETTABLEKS                       R2 R0 K1 ["Size"]
        4 GETTABLEKS                       R8 R1 K3 ["RightVector"]
        6 GETTABLEKS                       R8 R8 K4 ["Y"]
        8 FASTCALL1                        MATH_ABS R8 ; [+2]
        9 GETIMPORT                        R7 K7 [math.abs]
       11 CALL                             R7 1 1
       12 GETTABLEKS                       R8 R2 K8 ["X"]
       14 MUL                              R6 R7 R8
       15 GETTABLEKS                       R9 R1 K9 ["UpVector"]
       17 GETTABLEKS                       R9 R9 K4 ["Y"]
       19 FASTCALL1                        MATH_ABS R9 ; [+2]
       20 GETIMPORT                        R8 K7 [math.abs]
       22 CALL                             R8 1 1
       23 GETTABLEKS                       R9 R2 K4 ["Y"]
       25 MUL                              R7 R8 R9
       26 ADD                              R5 R6 R7
       27 GETTABLEKS                       R8 R1 K10 ["LookVector"]
       29 GETTABLEKS                       R8 R8 K4 ["Y"]
       31 FASTCALL1                        MATH_ABS R8 ; [+2]
       32 GETIMPORT                        R7 K7 [math.abs]
       34 CALL                             R7 1 1
       35 GETTABLEKS                       R8 R2 K11 ["Z"]
       37 MUL                              R6 R7 R8
       38 ADD                              R4 R5 R6
       39 DIVK                             R3 R4 K2 [2]
       40 GETTABLEKS                       R5 R1 K12 ["Position"]
       42 GETTABLEKS                       R5 R5 K4 ["Y"]
       44 ADD                              R4 R5 R3
       45 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["MeshGenConstants"]
        4 GETTABLEKS                       R4 R4 K1 ["VIEWPORT_BOUNDING_BOX_TAG"]
        6 NAMECALL                         R2 R2 K2 ["GetTagged"]
        8 CALL                             R2 2 1
        9 LENGTH                           R3 R2
       10 JUMPIFNOTEQKN                    R3 K3 [0] ; [+2]
       12 RETURN                           R0 1
       13 GETIMPORT                        R3 K6 [OverlapParams.new]
       15 CALL                             R3 0 1
       16 GETIMPORT                        R4 K10 [Enum.RaycastFilterType.Include]
       18 SETTABLEKS                       R4 R3 K11 ["FilterType"]
       20 SETTABLEKS                       R2 R3 K12 ["FilterDescendantsInstances"]
       22 LOADK                            R5 K13 [{0.02, 0.02, 0.02}]
       23 SUB                              R4 R1 R5
       24 MOVE                             R5 R0
       25 LOADN                            R8 1
       26 LENGTH                           R6 R2
       27 LOADN                            R7 1
       28 FORNPREP                         R6
       29 GETTABLEKS                       R10 R5 K14 ["Position"]
       31 GETTABLEKS                       R10 R10 K15 ["Y"]
       33 GETTABLEKS                       R12 R1 K15 ["Y"]
       35 DIVK                             R11 R12 K16 [2]
       36 SUB                              R9 R10 R11
       37 MOVE                             R10 R9
       38 GETIMPORT                        R11 K18 [workspace]
       40 MOVE                             R13 R5
       41 MOVE                             R14 R4
       42 MOVE                             R15 R3
       43 NAMECALL                         R11 R11 K19 ["GetPartBoundsInBox"]
       45 CALL                             R11 4 3
       46 FORGPREP                         R11
       47 GETTABLEKS                       R19 R15 K20 ["CFrame"]
       49 GETTABLEKS                       R20 R15 K21 ["Size"]
       51 GETTABLEKS                       R26 R19 K22 ["RightVector"]
       53 GETTABLEKS                       R26 R26 K15 ["Y"]
       55 FASTCALL1                        MATH_ABS R26 ; [+2]
       56 GETIMPORT                        R25 K25 [math.abs]
       58 CALL                             R25 1 1
       59 GETTABLEKS                       R26 R20 K26 ["X"]
       61 MUL                              R24 R25 R26
       62 GETTABLEKS                       R27 R19 K27 ["UpVector"]
       64 GETTABLEKS                       R27 R27 K15 ["Y"]
       66 FASTCALL1                        MATH_ABS R27 ; [+2]
       67 GETIMPORT                        R26 K25 [math.abs]
       69 CALL                             R26 1 1
       70 GETTABLEKS                       R27 R20 K15 ["Y"]
       72 MUL                              R25 R26 R27
       73 ADD                              R23 R24 R25
       74 GETTABLEKS                       R26 R19 K28 ["LookVector"]
       76 GETTABLEKS                       R26 R26 K15 ["Y"]
       78 FASTCALL1                        MATH_ABS R26 ; [+2]
       79 GETIMPORT                        R25 K25 [math.abs]
       81 CALL                             R25 1 1
       82 GETTABLEKS                       R26 R20 K29 ["Z"]
       84 MUL                              R24 R25 R26
       85 ADD                              R22 R23 R24
       86 DIVK                             R21 R22 K16 [2]
       87 GETTABLEKS                       R22 R19 K14 ["Position"]
       89 GETTABLEKS                       R22 R22 K15 ["Y"]
       91 ADD                              R18 R22 R21
       92 FASTCALL2                        MATH_MAX R10 R18 ; [+4]
       94 MOVE                             R17 R10
       95 GETIMPORT                        R16 K31 [math.max]
       97 CALL                             R16 2 1
       98 MOVE                             R10 R16
       99 FORGLOOP                         R11 2 ; [-53]
      101 ADDK                             R11 R9 K32 [0.01]
      102 JUMPIFLE                         R10 R11 ; [+6]
      104 LOADK                            R12 K33 [{0, 1, 0}]
      105 SUB                              R13 R10 R9
      106 MUL                              R11 R12 R13
      107 ADD                              R5 R5 R11
      108 FORNLOOP                         R6
      109 RETURN                           R5 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 SETTABLE                         R3 R2 R0
        5 JUMPIFNOT                        R1 ; [+5]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K0 ["destroy"]
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 SETTABLE                         R1 R2 R0
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R4 2
        4 GETTABLEKS                       R4 R4 K0 ["Field"]
        6 GETTABLEKS                       R4 R4 K1 ["Images"]
        8 GETUPVAL                         R5 3
        9 GETUPVAL                         R7 0
       10 NAMECALL                         R5 R5 K2 ["JSONEncode"]
       12 CALL                             R5 2 -1
       13 NAMECALL                         R2 R2 K3 ["Set"]
       15 CALL                             R2 -1 0
       16 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getOrCreate"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Scope"]
        6 MOVE                             R4 R0
        7 CALL                             R2 2 1
        8 GETIMPORT                        R3 K4 [table.create]
       10 GETUPVAL                         R4 2
       11 LOADK                            R5 K5 [""]
       12 CALL                             R3 2 1
       13 GETUPVAL                         R6 1
       14 GETTABLEKS                       R6 R6 K6 ["Field"]
       16 GETTABLEKS                       R6 R6 K7 ["Images"]
       18 GETUPVAL                         R7 3
       19 MOVE                             R9 R3
       20 NAMECALL                         R7 R7 K8 ["JSONEncode"]
       22 CALL                             R7 2 -1
       23 NAMECALL                         R4 R2 K9 ["Set"]
       25 CALL                             R4 -1 0
       26 GETUPVAL                         R4 4
       27 GETTABLEKS                       R4 R4 K10 ["capturePreviewImages"]
       29 MOVE                             R5 R1
       30 NEWCLOSURE                       R6 P0
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R2
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U3
       35 GETUPVAL                         R7 5
       36 CALL                             R4 3 0
       37 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMeshGenSharedPlacement"]
        3 JUMPIF                           R1 ; [+4]
        4 NAMECALL                         R1 R0 K1 ["Clone"]
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETTABLEKS                       R1 R0 K2 ["Archivable"]
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R0 K2 ["Archivable"]
       13 NAMECALL                         R2 R0 K1 ["Clone"]
       15 CALL                             R2 1 1
       16 SETTABLEKS                       R1 R0 K2 ["Archivable"]
       18 RETURN                           R2 1

PROTO_6:
        0 GETTABLEKS                       R3 R0 K0 ["instances"]
        2 GETTABLEKS                       R3 R3 K1 ["getInstanceFromUniqueId"]
        4 MOVE                             R4 R2
        5 CALL                             R3 1 1
        6 GETUPVAL                         R7 0
        7 JUMPIFNOT                        R7 ; [+6]
        8 GETUPVAL                         R6 1
        9 GETTABLEKS                       R6 R6 K2 ["MeshGenConstants"]
       11 GETTABLEKS                       R6 R6 K3 ["NO_SELECTION_ERROR_MESSAGE"]
       13 JUMP                             ; [+3]
       14 GETUPVAL                         R6 2
       15 GETTABLEKS                       R6 R6 K3 ["NO_SELECTION_ERROR_MESSAGE"]
       17 FASTCALL2                        ASSERT R3 R6 ; [+4]
       19 MOVE                             R5 R3
       20 GETIMPORT                        R4 K5 [assert]
       22 CALL                             R4 2 0
       23 GETUPVAL                         R8 0
       24 JUMPIFNOT                        R8 ; [+6]
       25 GETUPVAL                         R7 1
       26 GETTABLEKS                       R7 R7 K2 ["MeshGenConstants"]
       28 GETTABLEKS                       R7 R7 K6 ["BOUNDING_BOX_INSTANCE_TYPE"]
       30 JUMP                             ; [+3]
       31 GETUPVAL                         R7 2
       32 GETTABLEKS                       R7 R7 K6 ["BOUNDING_BOX_INSTANCE_TYPE"]
       34 NAMECALL                         R5 R3 K7 ["IsA"]
       36 CALL                             R5 2 1
       37 GETUPVAL                         R7 0
       38 JUMPIFNOT                        R7 ; [+6]
       39 GETUPVAL                         R6 1
       40 GETTABLEKS                       R6 R6 K2 ["MeshGenConstants"]
       42 GETTABLEKS                       R6 R6 K8 ["INVALID_SELECTION_ERROR_MESSAGE"]
       44 JUMP                             ; [+3]
       45 GETUPVAL                         R6 2
       46 GETTABLEKS                       R6 R6 K8 ["INVALID_SELECTION_ERROR_MESSAGE"]
       48 FASTCALL2                        ASSERT R5 R6 ; [+3]
       50 GETIMPORT                        R4 K5 [assert]
       52 CALL                             R4 2 0
       53 GETUPVAL                         R4 3
       54 GETTABLEKS                       R4 R4 K9 ["getGenerationSession"]
       56 MOVE                             R5 R1
       57 CALL                             R4 1 1
       58 GETTABLEKS                       R5 R4 K10 ["selectedBoundingBox"]
       60 JUMPIFNOT                        R5 ; [+10]
       61 GETTABLEKS                       R6 R5 K11 ["Parent"]
       63 JUMPIFEQKNIL                     R6 ; [+7]
       65 LOADNIL                          R6
       66 SETTABLEKS                       R6 R5 K11 ["Parent"]
       68 LOADNIL                          R6
       69 SETTABLEKS                       R6 R4 K10 ["selectedBoundingBox"]
       71 GETUPVAL                         R7 4
       72 GETTABLEKS                       R7 R7 K12 ["FFlagAssistantMeshGenSharedPlacement"]
       74 JUMPIF                           R7 ; [+4]
       75 NAMECALL                         R6 R3 K13 ["Clone"]
       77 CALL                             R6 1 1
       78 JUMP                             ; [+11]
       79 GETTABLEKS                       R7 R3 K14 ["Archivable"]
       81 LOADB                            R8 1
       82 SETTABLEKS                       R8 R3 K14 ["Archivable"]
       84 NAMECALL                         R8 R3 K13 ["Clone"]
       86 CALL                             R8 1 1
       87 SETTABLEKS                       R7 R3 K14 ["Archivable"]
       89 MOVE                             R6 R8
       90 GETTABLEKS                       R7 R6 K15 ["Size"]
       92 GETTABLEKS                       R8 R3 K16 ["CFrame"]
       94 SETTABLEKS                       R8 R6 K16 ["CFrame"]
       96 SETTABLEKS                       R6 R4 K17 ["boundingBoxCopy"]
       98 SETTABLEKS                       R3 R4 K10 ["selectedBoundingBox"]
      100 GETUPVAL                         R12 0
      101 JUMPIFNOT                        R12 ; [+6]
      102 GETUPVAL                         R11 1
      103 GETTABLEKS                       R11 R11 K2 ["MeshGenConstants"]
      105 GETTABLEKS                       R11 R11 K18 ["VIEWPORT_BOUNDING_BOX_TAG"]
      107 JUMP                             ; [+3]
      108 GETUPVAL                         R11 2
      109 GETTABLEKS                       R11 R11 K18 ["VIEWPORT_BOUNDING_BOX_TAG"]
      111 NAMECALL                         R9 R3 K19 ["HasTag"]
      113 CALL                             R9 2 1
      114 JUMPIFNOT                        R9 ; [+16]
      115 GETUPVAL                         R13 0
      116 JUMPIFNOT                        R13 ; [+6]
      117 GETUPVAL                         R12 1
      118 GETTABLEKS                       R12 R12 K2 ["MeshGenConstants"]
      120 GETTABLEKS                       R12 R12 K20 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
      122 JUMP                             ; [+3]
      123 GETUPVAL                         R12 2
      124 GETTABLEKS                       R12 R12 K20 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
      126 MOVE                             R13 R1
      127 CONCAT                           R11 R12 R13
      128 NAMECALL                         R9 R3 K21 ["AddTag"]
      130 CALL                             R9 2 0
      131 RETURN                           R7 1

PROTO_7:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R3 1
        4 SETUPVAL                         R3 0
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantGen3DTelemetryV2"]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["EventLogger"]
       11 GETTABLEKS                       R4 R4 K2 ["logMeshGenCompleted"]
       13 DUPTABLE                         R5 K12 [{"requestId", "generationId", "success", "errorMessage", "prompt", "modelFlow", "inputFormat", "segmentationEnabled", "finalParts"}]
       14 GETUPVAL                         R6 3
       15 SETTABLEKS                       R6 R5 K3 ["requestId"]
       17 ORK                              R6 R0 K13 [""]
       18 SETTABLEKS                       R6 R5 K4 ["generationId"]
       20 SETTABLEKS                       R1 R5 K5 ["success"]
       22 SETTABLEKS                       R2 R5 K6 ["errorMessage"]
       24 GETUPVAL                         R6 4
       25 SETTABLEKS                       R6 R5 K7 ["prompt"]
       27 JUMPIFNOT                        R3 ; [+2]
       28 LOADK                            R6 K14 ["mesh"]
       29 JUMP                             ; [+1]
       30 LOADNIL                          R6
       31 SETTABLEKS                       R6 R5 K8 ["modelFlow"]
       33 JUMPIFNOT                        R3 ; [+4]
       34 GETUPVAL                         R6 5
       35 GETTABLEKS                       R6 R6 K9 ["inputFormat"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R6
       39 SETTABLEKS                       R6 R5 K9 ["inputFormat"]
       41 JUMPIFNOT                        R3 ; [+12]
       42 LOADB                            R6 0
       43 GETUPVAL                         R7 6
       44 JUMPIFEQKNIL                     R7 ; [+10]
       46 GETUPVAL                         R8 6
       47 LENGTH                           R7 R8
       48 LOADN                            R8 0
       49 JUMPIFLT                         R8 R7 ; [+2]
       51 LOADB                            R6 0 +1
       52 LOADB                            R6 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R6
       55 SETTABLEKS                       R6 R5 K10 ["segmentationEnabled"]
       57 JUMPIFNOT                        R3 ; [+2]
       58 GETUPVAL                         R6 6
       59 JUMP                             ; [+1]
       60 LOADNIL                          R6
       61 SETTABLEKS                       R6 R5 K11 ["finalParts"]
       63 CALL                             R4 1 0
       64 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADB                            R2 0
        3 LOADK                            R3 K0 ["Generation cancelled by user"]
        4 CALL                             R0 3 0
        5 RETURN                           R0 0

PROTO_9:
        0 LOADNIL                          R0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantMeshGenHintImage"]
        4 JUMPIFNOT                        R1 ; [+84]
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+82]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K1 ["getUserId"]
       10 CALL                             R1 0 1
       11 GETIMPORT                        R2 K4 [buffer.tostring]
       13 GETUPVAL                         R3 3
       14 GETIMPORT                        R5 K6 [buffer.fromstring]
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K7 ["data"]
       19 CALL                             R5 1 -1
       20 NAMECALL                         R3 R3 K8 ["Base64Decode"]
       22 CALL                             R3 -1 -1
       23 CALL                             R2 -1 1
       24 DUPTABLE                         R3 K22 [{["AssetType"] = "Image", ["AssetName"], ["Description"] = "Hint image for mesh generation", ["AssetId"] = , ["CreatorId"], ["CreatorType"], ["ContentType"] = "", ["Token"] = "", ["AdditionalParameters"]}]
       25 LOADK                            R5 K23 ["MeshGenHintImage_"]
       26 FASTCALL1                        TOSTRING R1 ; [+3]
       27 MOVE                             R7 R1
       28 GETIMPORT                        R6 K24 [tostring]
       30 CALL                             R6 1 1
       31 LOADK                            R7 K25 ["_"]
       32 GETIMPORT                        R9 K28 [os.time]
       34 CALL                             R9 0 -1
       35 FASTCALL                         TOSTRING ; [+2]
       36 GETIMPORT                        R8 K24 [tostring]
       38 CALL                             R8 -1 1
       39 CONCAT                           R4 R5 R8
       40 SETTABLEKS                       R4 R3 K11 ["AssetName"]
       42 SETTABLEKS                       R1 R3 K16 ["CreatorId"]
       44 GETIMPORT                        R4 K32 [Enum.AssetCreatorType.User]
       46 SETTABLEKS                       R4 R3 K17 ["CreatorType"]
       48 DUPTABLE                         R4 K35 [{["PublishAsPackage"] = False}]
       49 SETTABLEKS                       R4 R3 K21 ["AdditionalParameters"]
       51 GETUPVAL                         R4 2
       52 GETTABLEKS                       R4 R4 K36 ["tools"]
       54 GETTABLEKS                       R4 R4 K37 ["uploadImage"]
       56 GETTABLEKS                       R4 R4 K38 ["publishAssetAsync"]
       58 MOVE                             R5 R2
       59 MOVE                             R6 R3
       60 CALL                             R4 2 1
       61 GETIMPORT                        R5 K41 [Content.fromUri]
       63 LOADK                            R7 K42 ["rbxassetid://"]
       64 GETTABLEKS                       R9 R4 K14 ["AssetId"]
       66 FASTCALL1                        TOSTRING R9 ; [+2]
       67 GETIMPORT                        R8 K24 [tostring]
       69 CALL                             R8 1 1
       70 CONCAT                           R6 R7 R8
       71 CALL                             R5 1 1
       72 MOVE                             R0 R5
       73 GETUPVAL                         R5 0
       74 GETTABLEKS                       R5 R5 K43 ["FFlagDebugLogAssistantUI"]
       76 JUMPIFNOT                        R5 ; [+12]
       77 GETIMPORT                        R5 K45 [warn]
       79 LOADK                            R6 K46 ["[MeshGen] hint image uploaded, assetId:"]
       80 GETTABLEKS                       R7 R4 K14 ["AssetId"]
       82 LOADK                            R8 K47 ["content:"]
       83 FASTCALL1                        TOSTRING R0 ; [+3]
       84 MOVE                             R10 R0
       85 GETIMPORT                        R9 K24 [tostring]
       87 CALL                             R9 1 1
       88 CALL                             R5 4 0
       89 DUPTABLE                         R1 K53 [{["TextPrompt"], ["Size"], ["MaxTriangles"], ["GenerateTextures"] = True, ["Image"]}]
       90 GETUPVAL                         R2 4
       91 SETTABLEKS                       R2 R1 K48 ["TextPrompt"]
       93 GETUPVAL                         R2 5
       94 SETTABLEKS                       R2 R1 K49 ["Size"]
       96 GETUPVAL                         R2 6
       97 SETTABLEKS                       R2 R1 K50 ["MaxTriangles"]
       99 SETTABLEKS                       R0 R1 K10 ["Image"]
      101 GETUPVAL                         R2 0
      102 GETTABLEKS                       R2 R2 K43 ["FFlagDebugLogAssistantUI"]
      104 JUMPIFNOT                        R2 ; [+64]
      105 GETIMPORT                        R2 K45 [warn]
      107 LOADK                            R3 K54 ["[MeshGen] generateModelAsync:"]
      108 GETUPVAL                         R4 7
      109 DUPTABLE                         R6 K58 [{"inputs", "schema", "options"}]
      110 DUPTABLE                         R7 K60 [{"TextPrompt", "Size", "MaxTriangles", "GenerateTextures", "HasImage"}]
      111 GETTABLEKS                       R8 R1 K48 ["TextPrompt"]
      113 SETTABLEKS                       R8 R7 K48 ["TextPrompt"]
      115 GETTABLEKS                       R9 R1 K49 ["Size"]
      117 JUMPIFNOT                        R9 ; [+20]
      118 DUPTABLE                         R8 K64 [{"X", "Y", "Z"}]
      119 GETTABLEKS                       R9 R1 K49 ["Size"]
      121 GETTABLEKS                       R9 R9 K61 ["X"]
      123 SETTABLEKS                       R9 R8 K61 ["X"]
      125 GETTABLEKS                       R9 R1 K49 ["Size"]
      127 GETTABLEKS                       R9 R9 K62 ["Y"]
      129 SETTABLEKS                       R9 R8 K62 ["Y"]
      131 GETTABLEKS                       R9 R1 K49 ["Size"]
      133 GETTABLEKS                       R9 R9 K63 ["Z"]
      135 SETTABLEKS                       R9 R8 K63 ["Z"]
      137 JUMP                             ; [+1]
      138 LOADNIL                          R8
      139 SETTABLEKS                       R8 R7 K49 ["Size"]
      141 GETTABLEKS                       R8 R1 K50 ["MaxTriangles"]
      143 SETTABLEKS                       R8 R7 K50 ["MaxTriangles"]
      145 GETTABLEKS                       R8 R1 K51 ["GenerateTextures"]
      147 SETTABLEKS                       R8 R7 K51 ["GenerateTextures"]
      149 GETTABLEKS                       R9 R1 K10 ["Image"]
      151 JUMPIFNOTEQKNIL                  R9 ; [+2]
      153 LOADB                            R8 0 +1
      154 LOADB                            R8 1
      155 SETTABLEKS                       R8 R7 K59 ["HasImage"]
      157 SETTABLEKS                       R7 R6 K55 ["inputs"]
      159 GETUPVAL                         R7 8
      160 SETTABLEKS                       R7 R6 K56 ["schema"]
      162 GETUPVAL                         R7 9
      163 SETTABLEKS                       R7 R6 K57 ["options"]
      165 NAMECALL                         R4 R4 K65 ["JSONEncode"]
      167 CALL                             R4 2 -1
      168 CALL                             R2 -1 0
      169 GETUPVAL                         R2 2
      170 GETTABLEKS                       R2 R2 K36 ["tools"]
      172 GETTABLEKS                       R2 R2 K66 ["meshGen"]
      174 GETTABLEKS                       R2 R2 K67 ["generateModelAsync"]
      176 MOVE                             R3 R1
      177 GETUPVAL                         R4 8
      178 GETUPVAL                         R5 9
      179 CALL                             R2 3 2
      180 DUPTABLE                         R4 K70 [{"model", "metadata"}]
      181 SETTABLEKS                       R2 R4 K68 ["model"]
      183 SETTABLEKS                       R3 R4 K69 ["metadata"]
      185 RETURN                           R4 1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["toolUseId"]
        2 GETTABLEKS                       R3 R0 K1 ["textPrompt"]
        4 GETTABLEKS                       R4 R0 K2 ["size"]
        6 GETTABLEKS                       R5 R0 K3 ["maxTriangles"]
        8 GETTABLEKS                       R6 R0 K4 ["partNames"]
       10 GETUPVAL                         R8 0
       11 GETTABLEKS                       R8 R8 K5 ["FFlagAssistantMeshGenRemoveAdminOptions"]
       13 JUMPIFNOT                        R8 ; [+2]
       14 LOADNIL                          R7
       15 JUMP                             ; [+2]
       16 GETTABLEKS                       R7 R0 K6 ["adminOptions"]
       18 GETTABLEKS                       R8 R0 K7 ["hintImage"]
       20 GETTABLEKS                       R9 R0 K8 ["selectedUniqueId"]
       22 GETUPVAL                         R10 1
       23 GETTABLEKS                       R10 R10 K9 ["getGenerationSession"]
       25 MOVE                             R11 R2
       26 CALL                             R10 1 1
       27 GETTABLEKS                       R13 R10 K10 ["generationThread"]
       29 JUMPIFEQKNIL                     R13 ; [+2]
       31 LOADB                            R12 0 +1
       32 LOADB                            R12 1
       33 FASTCALL2K                       ASSERT R12 K11 ; [+4]
       35 LOADK                            R13 K11 ["Generation thread already exists for toolUseId"]
       36 GETIMPORT                        R11 K13 [assert]
       38 CALL                             R11 2 0
       39 GETIMPORT                        R11 K16 [coroutine.running]
       41 CALL                             R11 0 1
       42 SETTABLEKS                       R11 R10 K10 ["generationThread"]
       44 LOADB                            R11 0
       45 FASTCALL1                        TYPEOF R3 ; [+3]
       46 MOVE                             R13 R3
       47 GETIMPORT                        R12 K18 [typeof]
       49 CALL                             R12 1 1
       50 JUMPIFNOTEQKS                    R12 K19 ["string"] ; [+7]
       52 LENGTH                           R12 R3
       53 LOADN                            R13 0
       54 JUMPIFLT                         R13 R12 ; [+2]
       56 LOADB                            R11 0 +1
       57 LOADB                            R11 1
       58 JUMPIFNOT                        R11 ; [+4]
       59 JUMPIFEQKNIL                     R8 ; [+3]
       61 LOADK                            R12 K20 ["text+image"]
       62 JUMP                             ; [+5]
       63 JUMPIFEQKNIL                     R8 ; [+3]
       65 LOADK                            R12 K21 ["image"]
       66 JUMP                             ; [+1]
       67 LOADK                            R12 K22 ["text"]
       68 SETTABLEKS                       R12 R10 K23 ["inputFormat"]
       70 JUMPIFNOT                        R9 ; [+21]
       71 GETUPVAL                         R12 2
       72 MOVE                             R13 R1
       73 MOVE                             R14 R2
       74 MOVE                             R15 R9
       75 CALL                             R12 3 1
       76 JUMPIFNOT                        R12 ; [+1]
       77 MOVE                             R4 R12
       78 GETUPVAL                         R13 0
       79 GETTABLEKS                       R13 R13 K24 ["FFlagAssistantMeshGenSharedPlacement"]
       81 JUMPIFNOT                        R13 ; [+18]
       82 GETUPVAL                         R14 3
       83 GETTABLE                         R13 R14 R9
       84 JUMPIFNOT                        R13 ; [+15]
       85 GETUPVAL                         R14 4
       86 GETTABLEKS                       R14 R14 K25 ["setStatus"]
       88 MOVE                             R15 R13
       89 LOADK                            R16 K15 ["running"]
       90 CALL                             R14 2 0
       91 JUMP                             ; [+8]
       92 GETUPVAL                         R12 0
       93 GETTABLEKS                       R12 R12 K26 ["FFlagDebugLogAssistantUI"]
       95 JUMPIFNOT                        R12 ; [+4]
       96 GETIMPORT                        R12 K28 [warn]
       98 LOADK                            R13 K29 ["[MeshGen] generateAssetsAsync: selectedUniqueId is nil, bounding box will not be used"]
       99 CALL                             R12 1 0
      100 JUMPIFEQKNIL                     R6 ; [+11]
      102 DUPTABLE                         R12 K31 [{"SchemaDefinition"}]
      103 NEWTABLE                         R13 1 0
      105 GETUPVAL                         R14 0
      106 GETTABLEKS                       R14 R14 K32 ["DFStringGenerationServiceSchemaDefinitionPartsKey"]
      108 SETTABLE                         R6 R13 R14
      109 SETTABLEKS                       R13 R12 K30 ["SchemaDefinition"]
      111 JUMP                             ; [+16]
      112 DUPTABLE                         R12 K34 [{"PredefinedSchema"}]
      113 GETUPVAL                         R14 5
      114 JUMPIFNOT                        R14 ; [+6]
      115 GETUPVAL                         R13 6
      116 GETTABLEKS                       R13 R13 K35 ["MeshGenConstants"]
      118 GETTABLEKS                       R13 R13 K36 ["PREDEFINED_SCHEMA_BODY"]
      120 JUMP                             ; [+5]
      121 GETUPVAL                         R13 7
      122 GETTABLEKS                       R13 R13 K33 ["PredefinedSchema"]
      124 GETTABLEKS                       R13 R13 K37 ["Body1"]
      126 SETTABLEKS                       R13 R12 K33 ["PredefinedSchema"]
      128 GETUPVAL                         R14 0
      129 GETTABLEKS                       R14 R14 K5 ["FFlagAssistantMeshGenRemoveAdminOptions"]
      131 JUMPIFNOT                        R14 ; [+2]
      132 LOADNIL                          R13
      133 JUMP                             ; [+3]
      134 DUPTABLE                         R13 K38 [{"adminOptions"}]
      135 SETTABLEKS                       R7 R13 K6 ["adminOptions"]
      137 LOADB                            R14 0
      138 NEWCLOSURE                       R15 P0
      139 CAPTURE                          REF R14
      140 CAPTURE                          UPVAL U0
      141 CAPTURE                          VAL R1
      142 CAPTURE                          VAL R2
      143 CAPTURE                          VAL R3
      144 CAPTURE                          VAL R10
      145 CAPTURE                          VAL R6
      146 GETUPVAL                         R16 0
      147 GETTABLEKS                       R16 R16 K39 ["FFlagAssistantGen3dCancelCompletionTelemetry"]
      149 JUMPIFNOT                        R16 ; [+4]
      150 NEWCLOSURE                       R16 P1
      151 CAPTURE                          VAL R15
      152 SETTABLEKS                       R16 R10 K40 ["reportCancelled"]
      154 NEWCLOSURE                       R17 P2
      155 CAPTURE                          UPVAL U0
      156 CAPTURE                          VAL R8
      157 CAPTURE                          VAL R1
      158 CAPTURE                          UPVAL U8
      159 CAPTURE                          VAL R3
      160 CAPTURE                          REF R4
      161 CAPTURE                          VAL R5
      162 CAPTURE                          UPVAL U9
      163 CAPTURE                          VAL R12
      164 CAPTURE                          VAL R13
      165 FASTPCALL                        pcall 1 ; [+2]
      166 GETIMPORT                        R16 K42 [pcall]
      168 CALL                             R16 1 2
      169 JUMPIFNOT                        R9 ; [+16]
      170 GETUPVAL                         R18 0
      171 GETTABLEKS                       R18 R18 K24 ["FFlagAssistantMeshGenSharedPlacement"]
      173 JUMPIFNOT                        R18 ; [+12]
      174 GETUPVAL                         R19 3
      175 GETTABLE                         R18 R19 R9
      176 JUMPIFNOT                        R18 ; [+9]
      177 GETUPVAL                         R19 4
      178 GETTABLEKS                       R19 R19 K25 ["setStatus"]
      180 MOVE                             R20 R18
      181 JUMPIFNOT                        R16 ; [+2]
      182 LOADK                            R21 K43 ["succeeded"]
      183 JUMP                             ; [+1]
      184 LOADK                            R21 K44 ["failed"]
      185 CALL                             R19 2 0
      186 LOADNIL                          R18
      187 SETTABLEKS                       R18 R10 K40 ["reportCancelled"]
      189 JUMPIFNOT                        R16 ; [+6]
      190 JUMPIFNOT                        R17 ; [+5]
      191 GETTABLEKS                       R18 R17 K45 ["metadata"]
      193 GETTABLEKS                       R18 R18 K46 ["UUID"]
      195 JUMP                             ; [+1]
      196 LOADNIL                          R18
      197 MOVE                             R19 R15
      198 MOVE                             R20 R18
      199 MOVE                             R21 R16
      200 JUMPIFNOT                        R16 ; [+2]
      201 LOADK                            R22 K47 [""]
      202 JUMP                             ; [+5]
      203 FASTCALL1                        TOSTRING R17 ; [+3]
      204 MOVE                             R23 R17
      205 GETIMPORT                        R22 K49 [tostring]
      207 CALL                             R22 1 1
      208 CALL                             R19 3 0
      209 JUMPIFNOT                        R16 ; [+1]
      210 JUMPIF                           R17 ; [+5]
      211 GETIMPORT                        R19 K51 [error]
      213 MOVE                             R20 R17
      214 LOADN                            R21 0
      215 CALL                             R19 2 0
      216 GETTABLEKS                       R19 R17 K52 ["model"]
      218 LENGTH                           R20 R3
      219 JUMPIFNOTEQKN                    R20 K53 [0] ; [+10]
      221 GETUPVAL                         R20 10
      222 ADDK                             R20 R20 K54 [1]
      223 SETUPVAL                         R20 10
      224 LOADK                            R21 K55 ["MeshGen"]
      225 GETUPVAL                         R22 10
      226 CONCAT                           R20 R21 R22
      227 SETTABLEKS                       R20 R19 K56 ["Name"]
      229 JUMP                             ; [+2]
      230 SETTABLEKS                       R3 R19 K56 ["Name"]
      232 SETTABLEKS                       R19 R10 K57 ["previewAssets"]
      234 LOADNIL                          R20
      235 SETTABLEKS                       R20 R10 K10 ["generationThread"]
      237 GETUPVAL                         R20 11
      238 MOVE                             R21 R2
      239 MOVE                             R22 R19
      240 CALL                             R20 2 0
      241 DUPTABLE                         R20 K59 [{"generationId"}]
      242 GETTABLEKS                       R21 R17 K45 ["metadata"]
      244 GETTABLEKS                       R21 R21 K46 ["UUID"]
      246 SETTABLEKS                       R21 R20 K58 ["generationId"]
      248 CLOSEUPVALS                      R4
      249 RETURN                           R20 1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["toolUseId"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["getGenerationSession"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 GETTABLEKS                       R3 R2 K2 ["generationThread"]
        9 JUMPIFNOT                        R3 ; [+21]
       10 GETIMPORT                        R4 K5 [coroutine.status]
       12 MOVE                             R5 R3
       13 CALL                             R4 1 1
       14 JUMPIFEQKS                       R4 K6 ["dead"] ; [+13]
       16 GETTABLEKS                       R4 R2 K7 ["reportCancelled"]
       18 JUMPIFNOT                        R4 ; [+5]
       19 LOADNIL                          R5
       20 SETTABLEKS                       R5 R2 K7 ["reportCancelled"]
       22 MOVE                             R5 R4
       23 CALL                             R5 0 0
       24 GETIMPORT                        R5 K10 [task.cancel]
       26 MOVE                             R6 R3
       27 CALL                             R5 1 0
       28 LOADNIL                          R4
       29 SETTABLEKS                       R4 R2 K2 ["generationThread"]
       31 GETUPVAL                         R4 1
       32 GETTABLEKS                       R4 R4 K11 ["find"]
       34 GETUPVAL                         R5 2
       35 GETTABLEKS                       R5 R5 K12 ["Scope"]
       37 MOVE                             R6 R1
       38 CALL                             R4 2 1
       39 JUMPIFNOT                        R4 ; [+3]
       40 NAMECALL                         R5 R4 K13 ["Destroy"]
       42 CALL                             R5 1 0
       43 RETURN                           R0 0

PROTO_12:
        0 GETTABLEKS                       R2 R0 K0 ["tools"]
        2 GETTABLEKS                       R2 R2 K1 ["meshGen"]
        4 GETTABLEKS                       R3 R2 K2 ["loadAssetAsync"]
        6 MOVE                             R4 R1
        7 CALL                             R3 1 1
        8 LENGTH                           R4 R3
        9 JUMPIFNOTEQKN                    R4 K3 [0] ; [+3]
       11 LOADNIL                          R4
       12 RETURN                           R4 1
       13 LOADNIL                          R4
       14 GETTABLEN                        R5 R3 1
       15 LENGTH                           R6 R3
       16 JUMPIFNOTEQKN                    R6 K4 [1] ; [+8]
       18 LOADK                            R8 K5 ["PVInstance"]
       19 NAMECALL                         R6 R5 K6 ["IsA"]
       21 CALL                             R6 2 1
       22 JUMPIFNOT                        R6 ; [+2]
       23 MOVE                             R4 R5
       24 JUMP                             ; [+13]
       25 GETIMPORT                        R6 K9 [Instance.new]
       27 LOADK                            R7 K10 ["Model"]
       28 CALL                             R6 1 1
       29 MOVE                             R4 R6
       30 MOVE                             R6 R3
       31 LOADNIL                          R7
       32 LOADNIL                          R8
       33 FORGPREP                         R6
       34 SETTABLEKS                       R4 R10 K11 ["Parent"]
       36 FORGLOOP                         R6 2 ; [-3]
       38 LOADK                            R8 K10 ["Model"]
       39 NAMECALL                         R6 R4 K6 ["IsA"]
       41 CALL                             R6 2 1
       42 JUMPIFNOT                        R6 ; [+29]
       43 GETUPVAL                         R9 0
       44 JUMPIFNOT                        R9 ; [+6]
       45 GETUPVAL                         R8 1
       46 GETTABLEKS                       R8 R8 K12 ["MeshGenConstants"]
       48 GETTABLEKS                       R8 R8 K13 ["WORLD_CHILD_NAME"]
       50 JUMP                             ; [+1]
       51 LOADK                            R8 K14 ["world"]
       52 NAMECALL                         R6 R4 K15 ["FindFirstChild"]
       54 CALL                             R6 2 1
       55 JUMPIFNOT                        R6 ; [+16]
       56 LOADK                            R9 K10 ["Model"]
       57 NAMECALL                         R7 R6 K6 ["IsA"]
       59 CALL                             R7 2 1
       60 JUMPIFNOT                        R7 ; [+11]
       61 NAMECALL                         R7 R6 K16 ["GetChildren"]
       63 CALL                             R7 1 3
       64 FORGPREP                         R7
       65 SETTABLEKS                       R4 R11 K11 ["Parent"]
       67 FORGLOOP                         R7 2 ; [-3]
       69 NAMECALL                         R7 R6 K17 ["Destroy"]
       71 CALL                             R7 1 0
       72 RETURN                           R4 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["previewAssets"]
        3 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K1 ["PreviewAssets not found"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 LOADK                            R4 K4 ["PVInstance"]
       11 NAMECALL                         R2 R0 K5 ["IsA"]
       13 CALL                             R2 2 1
       14 FASTCALL2K                       ASSERT R2 K6 ; [+4]
       16 LOADK                            R3 K6 ["PreviewAssets is not a PVInstance"]
       17 GETIMPORT                        R1 K3 [assert]
       19 CALL                             R1 2 0
       20 GETUPVAL                         R1 1
       21 GETTABLEKS                       R1 R1 K7 ["tools"]
       23 GETTABLEKS                       R1 R1 K8 ["meshGen"]
       25 GETTABLEKS                       R1 R1 K9 ["publishModelAsync"]
       27 GETUPVAL                         R2 2
       28 CALL                             R1 1 1
       29 GETUPVAL                         R2 3
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R5 R1 K10 ["assetId"]
       33 FASTCALL1                        TOSTRING R5 ; [+2]
       34 GETIMPORT                        R4 K12 [tostring]
       36 CALL                             R4 1 1
       37 CALL                             R2 2 1
       38 FASTCALL2K                       ASSERT R2 K13 ; [+5]
       40 MOVE                             R4 R2
       41 LOADK                            R5 K13 ["No instances were loaded from the published asset"]
       42 GETIMPORT                        R3 K3 [assert]
       44 CALL                             R3 2 0
       45 GETTABLEKS                       R3 R0 K14 ["Name"]
       47 SETTABLEKS                       R3 R2 K14 ["Name"]
       49 GETUPVAL                         R3 4
       50 GETTABLEKS                       R3 R3 K15 ["markAsAIGeneratedAsset"]
       52 MOVE                             R4 R2
       53 GETUPVAL                         R5 2
       54 CALL                             R3 2 0
       55 NEWTABLE                         R3 0 0
       57 NAMECALL                         R4 R2 K16 ["GetDescendants"]
       59 CALL                             R4 1 1
       60 FASTCALL2                        TABLE_INSERT R4 R2 ; [+5]
       62 MOVE                             R6 R4
       63 MOVE                             R7 R2
       64 GETIMPORT                        R5 K19 [table.insert]
       66 CALL                             R5 2 0
       67 MOVE                             R5 R4
       68 LOADNIL                          R6
       69 LOADNIL                          R7
       70 FORGPREP                         R5
       71 LOADK                            R12 K20 ["MeshPart"]
       72 NAMECALL                         R10 R9 K5 ["IsA"]
       74 CALL                             R10 2 1
       75 JUMPIFNOT                        R10 ; [+15]
       76 DUPTABLE                         R12 K23 [{"meshId", "textureId"}]
       77 GETTABLEKS                       R13 R9 K24 ["MeshId"]
       79 SETTABLEKS                       R13 R12 K21 ["meshId"]
       81 GETTABLEKS                       R13 R9 K25 ["TextureID"]
       83 SETTABLEKS                       R13 R12 K22 ["textureId"]
       85 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       87 MOVE                             R11 R3
       88 GETIMPORT                        R10 K19 [table.insert]
       90 CALL                             R10 2 0
       91 FORGLOOP                         R5 2 ; [-21]
       93 GETUPVAL                         R5 5
       94 GETTABLEKS                       R5 R5 K26 ["hasPredeterminedSize"]
       96 JUMPIF                           R5 ; [+5]
       97 GETUPVAL                         R5 4
       98 GETTABLEKS                       R5 R5 K27 ["scaleUpToMinimumSize"]
      100 MOVE                             R6 R2
      101 CALL                             R5 1 0
      102 GETUPVAL                         R5 0
      103 LOADNIL                          R6
      104 SETTABLEKS                       R6 R5 K0 ["previewAssets"]
      106 GETUPVAL                         R5 0
      107 SETTABLEKS                       R2 R5 K28 ["publishedAssets"]
      109 DUPTABLE                         R5 K30 [{"assetId", "assets"}]
      110 GETTABLEKS                       R7 R1 K10 ["assetId"]
      112 FASTCALL1                        TOSTRING R7 ; [+2]
      113 GETIMPORT                        R6 K12 [tostring]
      115 CALL                             R6 1 1
      116 SETTABLEKS                       R6 R5 K10 ["assetId"]
      118 SETTABLEKS                       R3 R5 K29 ["assets"]
      120 RETURN                           R5 1

PROTO_14:
        0 GETTABLEKS                       R2 R0 K0 ["toolUseId"]
        2 GETTABLEKS                       R3 R0 K1 ["generationId"]
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R4 R4 K2 ["getGenerationSession"]
        7 MOVE                             R5 R2
        8 CALL                             R4 1 1
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          VAL R4
       11 CAPTURE                          VAL R1
       12 CAPTURE                          VAL R3
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          VAL R0
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R5 K4 [pcall]
       19 CALL                             R5 1 2
       20 JUMPIF                           R5 ; [+22]
       21 GETTABLEKS                       R7 R1 K5 ["EventLogger"]
       23 GETTABLEKS                       R7 R7 K6 ["logMeshGenPublishedAssets"]
       25 DUPTABLE                         R8 K14 [{["requestId"], ["generationId"], ["success"] = False, ["errorMessage"], ["meshId"] = , ["imageId"] = }]
       26 SETTABLEKS                       R2 R8 K7 ["requestId"]
       28 SETTABLEKS                       R3 R8 K1 ["generationId"]
       30 FASTCALL1                        TOSTRING R6 ; [+3]
       31 MOVE                             R10 R6
       32 GETIMPORT                        R9 K16 [tostring]
       34 CALL                             R9 1 1
       35 SETTABLEKS                       R9 R8 K10 ["errorMessage"]
       37 CALL                             R7 1 0
       38 GETIMPORT                        R7 K18 [error]
       40 MOVE                             R8 R6
       41 LOADN                            R9 0
       42 CALL                             R7 2 0
       43 GETTABLEKS                       R7 R6 K19 ["assets"]
       45 LOADNIL                          R8
       46 LOADNIL                          R9
       47 FORGPREP                         R7
       48 GETTABLEKS                       R12 R1 K5 ["EventLogger"]
       50 GETTABLEKS                       R12 R12 K6 ["logMeshGenPublishedAssets"]
       52 DUPTABLE                         R13 K22 [{["requestId"], ["generationId"], ["success"] = True, ["errorMessage"] = "", ["meshId"], ["imageId"]}]
       53 SETTABLEKS                       R2 R13 K7 ["requestId"]
       55 SETTABLEKS                       R3 R13 K1 ["generationId"]
       57 GETTABLEKS                       R15 R11 K11 ["meshId"]
       59 LOADK                            R17 K23 ["%d+"]
       60 NAMECALL                         R15 R15 K24 ["match"]
       62 CALL                             R15 2 -1
       63 FASTCALL                         TONUMBER ; [+2]
       64 GETIMPORT                        R14 K26 [tonumber]
       66 CALL                             R14 -1 1
       67 SETTABLEKS                       R14 R13 K11 ["meshId"]
       69 GETTABLEKS                       R15 R11 K27 ["textureId"]
       71 LOADK                            R17 K23 ["%d+"]
       72 NAMECALL                         R15 R15 K24 ["match"]
       74 CALL                             R15 2 -1
       75 FASTCALL                         TONUMBER ; [+2]
       76 GETIMPORT                        R14 K26 [tonumber]
       78 CALL                             R14 -1 1
       79 SETTABLEKS                       R14 R13 K13 ["imageId"]
       81 CALL                             R12 1 0
       82 FORGLOOP                         R7 2 ; [-35]
       84 RETURN                           R6 1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+6]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["MeshGenConstants"]
        5 GETTABLEKS                       R2 R2 K1 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
        7 JUMP                             ; [+3]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K1 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
       11 MOVE                             R3 R0
       12 CONCAT                           R1 R2 R3
       13 GETUPVAL                         R2 3
       14 MOVE                             R4 R1
       15 NAMECALL                         R2 R2 K2 ["GetTagged"]
       17 CALL                             R2 2 3
       18 FORGPREP                         R2
       19 NAMECALL                         R7 R6 K3 ["Destroy"]
       21 CALL                             R7 1 0
       22 FORGLOOP                         R2 2 ; [-4]
       24 RETURN                           R0 0

PROTO_16:
        0 GETTABLEKS                       R2 R0 K0 ["toolUseId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["getGenerationSession"]
        5 MOVE                             R4 R2
        6 CALL                             R3 1 1
        7 GETTABLEKS                       R4 R3 K2 ["boundingBoxCopy"]
        9 JUMPIFNOT                        R4 ; [+6]
       10 NAMECALL                         R5 R4 K3 ["Destroy"]
       12 CALL                             R5 1 0
       13 LOADNIL                          R5
       14 SETTABLEKS                       R5 R3 K2 ["boundingBoxCopy"]
       16 GETTABLEKS                       R5 R3 K4 ["selectedBoundingBox"]
       18 JUMPIFNOT                        R5 ; [+43]
       19 GETUPVAL                         R9 1
       20 JUMPIFNOT                        R9 ; [+6]
       21 GETUPVAL                         R8 2
       22 GETTABLEKS                       R8 R8 K5 ["MeshGenConstants"]
       24 GETTABLEKS                       R8 R8 K6 ["VIEWPORT_BOUNDING_BOX_TAG"]
       26 JUMP                             ; [+3]
       27 GETUPVAL                         R8 3
       28 GETTABLEKS                       R8 R8 K6 ["VIEWPORT_BOUNDING_BOX_TAG"]
       30 NAMECALL                         R6 R5 K7 ["HasTag"]
       32 CALL                             R6 2 1
       33 JUMPIFNOT                        R6 ; [+28]
       34 GETTABLEKS                       R7 R5 K8 ["Parent"]
       36 JUMPIFEQKNIL                     R7 ; [+25]
       38 GETUPVAL                         R7 4
       39 GETTABLEKS                       R7 R7 K9 ["FFlagAssistantMeshGenSharedPlacement"]
       41 JUMPIFNOT                        R7 ; [+17]
       42 GETTABLEKS                       R7 R1 K10 ["instances"]
       44 GETTABLEKS                       R7 R7 K11 ["getUniqueId"]
       46 MOVE                             R8 R5
       47 CALL                             R7 1 1
       48 GETUPVAL                         R9 5
       49 GETTABLE                         R8 R9 R7
       50 GETUPVAL                         R9 5
       51 LOADNIL                          R10
       52 SETTABLE                         R10 R9 R7
       53 JUMPIFNOT                        R8 ; [+5]
       54 GETUPVAL                         R9 6
       55 GETTABLEKS                       R9 R9 K12 ["destroy"]
       57 MOVE                             R10 R8
       58 CALL                             R9 1 0
       59 LOADNIL                          R7
       60 SETTABLEKS                       R7 R5 K8 ["Parent"]
       62 LOADNIL                          R6
       63 SETTABLEKS                       R6 R3 K4 ["selectedBoundingBox"]
       65 GETUPVAL                         R8 1
       66 JUMPIFNOT                        R8 ; [+6]
       67 GETUPVAL                         R7 2
       68 GETTABLEKS                       R7 R7 K5 ["MeshGenConstants"]
       70 GETTABLEKS                       R7 R7 K13 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
       72 JUMP                             ; [+3]
       73 GETUPVAL                         R7 3
       74 GETTABLEKS                       R7 R7 K13 ["VIEWPORT_BOUNDING_BOX_REQUEST_TAG_PREFIX"]
       76 MOVE                             R8 R2
       77 CONCAT                           R6 R7 R8
       78 GETUPVAL                         R7 7
       79 MOVE                             R9 R6
       80 NAMECALL                         R7 R7 K14 ["GetTagged"]
       82 CALL                             R7 2 3
       83 FORGPREP                         R7
       84 NAMECALL                         R12 R11 K3 ["Destroy"]
       86 CALL                             R12 1 0
       87 FORGLOOP                         R7 2 ; [-4]
       89 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["publishedAssets"]
        3 FASTCALL2K                       ASSERT R0 K1 ; [+5]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K1 ["PublishedAssets not found"]
        7 GETIMPORT                        R1 K3 [assert]
        9 CALL                             R1 2 0
       10 NAMECALL                         R1 R0 K4 ["Clone"]
       12 CALL                             R1 1 1
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K5 ["getLinkTag"]
       16 GETUPVAL                         R5 2
       17 CALL                             R4 1 -1
       18 NAMECALL                         R2 R1 K6 ["AddTag"]
       20 CALL                             R2 -1 0
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K7 ["boundingBoxCopy"]
       24 GETUPVAL                         R3 3
       25 GETTABLEKS                       R3 R3 K8 ["FFlagDebugLogAssistantUI"]
       27 JUMPIFNOT                        R3 ; [+8]
       28 GETIMPORT                        R3 K10 [warn]
       30 LOADK                            R4 K11 ["[MeshGen] insertAssetsAsync: boundingBoxCopy"]
       31 JUMPIFNOT                        R2 ; [+2]
       32 LOADK                            R5 K12 ["SET"]
       33 JUMP                             ; [+1]
       34 LOADK                            R5 K13 ["NIL"]
       35 CALL                             R3 2 0
       36 JUMPIFNOT                        R2 ; [+92]
       37 GETUPVAL                         R3 0
       38 GETTABLEKS                       R3 R3 K14 ["selectedBoundingBox"]
       40 JUMPIFNOT                        R3 ; [+4]
       41 NAMECALL                         R4 R3 K15 ["GetPivot"]
       43 CALL                             R4 1 1
       44 JUMP                             ; [+3]
       45 NAMECALL                         R4 R2 K15 ["GetPivot"]
       47 CALL                             R4 1 1
       48 MOVE                             R7 R4
       49 NAMECALL                         R5 R1 K16 ["PivotTo"]
       51 CALL                             R5 2 0
       52 JUMPIFNOT                        R3 ; [+68]
       53 GETUPVAL                         R8 4
       54 JUMPIFNOT                        R8 ; [+6]
       55 GETUPVAL                         R7 5
       56 GETTABLEKS                       R7 R7 K17 ["MeshGenConstants"]
       58 GETTABLEKS                       R7 R7 K18 ["VIEWPORT_BOUNDING_BOX_TAG"]
       60 JUMP                             ; [+3]
       61 GETUPVAL                         R7 6
       62 GETTABLEKS                       R7 R7 K18 ["VIEWPORT_BOUNDING_BOX_TAG"]
       64 NAMECALL                         R5 R3 K19 ["HasTag"]
       66 CALL                             R5 2 1
       67 JUMPIFNOT                        R5 ; [+4]
       68 LOADNIL                          R6
       69 SETTABLEKS                       R6 R3 K20 ["Parent"]
       71 JUMP                             ; [+49]
       72 LOADK                            R8 K21 ["Part"]
       73 NAMECALL                         R6 R2 K22 ["IsA"]
       75 CALL                             R6 2 1
       76 JUMPIFNOT                        R6 ; [+44]
       77 LOADK                            R8 K21 ["Part"]
       78 NAMECALL                         R6 R3 K22 ["IsA"]
       80 CALL                             R6 2 1
       81 JUMPIFNOT                        R6 ; [+39]
       82 GETUPVAL                         R7 4
       83 JUMPIFNOT                        R7 ; [+6]
       84 GETUPVAL                         R6 5
       85 GETTABLEKS                       R6 R6 K17 ["MeshGenConstants"]
       87 GETTABLEKS                       R6 R6 K23 ["BOUNDING_BOX_FUZZY_EPSILON"]
       89 JUMP                             ; [+1]
       90 LOADK                            R6 K24 [0.01]
       91 GETTABLEKS                       R7 R3 K25 ["Size"]
       93 GETTABLEKS                       R9 R2 K25 ["Size"]
       95 MOVE                             R10 R6
       96 NAMECALL                         R7 R7 K26 ["FuzzyEq"]
       98 CALL                             R7 3 1
       99 GETTABLEKS                       R8 R3 K27 ["Position"]
      101 GETTABLEKS                       R10 R2 K27 ["Position"]
      103 MOVE                             R11 R6
      104 NAMECALL                         R8 R8 K26 ["FuzzyEq"]
      106 CALL                             R8 3 1
      107 GETTABLEKS                       R9 R3 K28 ["Orientation"]
      109 GETTABLEKS                       R11 R2 K28 ["Orientation"]
      111 MOVE                             R12 R6
      112 NAMECALL                         R9 R9 K26 ["FuzzyEq"]
      114 CALL                             R9 3 1
      115 JUMPIFNOT                        R7 ; [+5]
      116 JUMPIFNOT                        R8 ; [+4]
      117 JUMPIFNOT                        R9 ; [+3]
      118 LOADNIL                          R10
      119 SETTABLEKS                       R10 R3 K20 ["Parent"]
      121 GETUPVAL                         R5 7
      122 DUPTABLE                         R6 K30 [{"toolUseId"}]
      123 GETUPVAL                         R7 2
      124 SETTABLEKS                       R7 R6 K29 ["toolUseId"]
      126 GETUPVAL                         R7 8
      127 CALL                             R5 2 0
      128 JUMP                             ; [+21]
      129 GETUPVAL                         R3 3
      130 GETTABLEKS                       R3 R3 K8 ["FFlagDebugLogAssistantUI"]
      132 JUMPIFNOT                        R3 ; [+4]
      133 GETIMPORT                        R3 K10 [warn]
      135 LOADK                            R4 K31 ["[MeshGen] insertAssetsAsync: no boundingBoxCopy — falling back to setPositionOnGround"]
      136 CALL                             R3 1 0
      137 GETUPVAL                         R3 9
      138 GETTABLEKS                       R3 R3 K32 ["setPositionOnGround"]
      140 MOVE                             R4 R1
      141 LOADB                            R5 1
      142 CALL                             R3 2 0
      143 GETUPVAL                         R3 7
      144 DUPTABLE                         R4 K30 [{"toolUseId"}]
      145 GETUPVAL                         R5 2
      146 SETTABLEKS                       R5 R4 K29 ["toolUseId"]
      148 GETUPVAL                         R5 8
      149 CALL                             R3 2 0
      150 GETIMPORT                        R3 K34 [workspace]
      152 SETTABLEKS                       R3 R1 K20 ["Parent"]
      154 RETURN                           R1 1

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["EventLogger"]
       11 GETTABLEKS                       R0 R0 K2 ["logGen3DInstanceDeleted"]
       13 DUPTABLE                         R1 K8 [{["requestId"], ["generationId"], ["modelFlow"] = "mesh", ["secondsSinceInsertion"]}]
       14 GETUPVAL                         R2 2
       15 SETTABLEKS                       R2 R1 K3 ["requestId"]
       17 GETUPVAL                         R2 3
       18 SETTABLEKS                       R2 R1 K4 ["generationId"]
       20 GETIMPORT                        R3 K11 [os.clock]
       22 CALL                             R3 0 1
       23 GETUPVAL                         R4 4
       24 SUB                              R2 R3 R4
       25 SETTABLEKS                       R2 R1 K7 ["secondsSinceInsertion"]
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_19:
        0 GETTABLEKS                       R2 R0 K0 ["toolUseId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["getGenerationSession"]
        5 MOVE                             R4 R2
        6 CALL                             R3 1 1
        7 GETUPVAL                         R4 1
        8 ADDK                             R4 R4 K2 [1]
        9 SETUPVAL                         R4 1
       10 LOADK                            R4 K3 ["Insert AI Generated MeshPart %*"]
       11 GETUPVAL                         R6 1
       12 NAMECALL                         R4 R4 K4 ["format"]
       14 CALL                             R4 2 1
       15 GETTABLEKS                       R5 R1 K5 ["startRecording"]
       17 MOVE                             R6 R2
       18 MOVE                             R7 R4
       19 CALL                             R5 2 0
       20 NEWCLOSURE                       R6 P0
       21 CAPTURE                          VAL R3
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R2
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U7
       29 CAPTURE                          VAL R1
       30 CAPTURE                          UPVAL U8
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R5 K7 [pcall]
       34 CALL                             R5 1 2
       35 GETTABLEKS                       R7 R1 K8 ["endRecording"]
       37 MOVE                             R8 R2
       38 CALL                             R7 1 0
       39 JUMPIFNOT                        R5 ; [+15]
       40 GETUPVAL                         R10 4
       41 JUMPIFNOT                        R10 ; [+6]
       42 GETUPVAL                         R9 5
       43 GETTABLEKS                       R9 R9 K9 ["Constants"]
       45 GETTABLEKS                       R9 R9 K10 ["ATTRIBUTE_AI_GENERATION_ID"]
       47 JUMP                             ; [+3]
       48 GETUPVAL                         R9 6
       49 GETTABLEKS                       R9 R9 K10 ["ATTRIBUTE_AI_GENERATION_ID"]
       51 NAMECALL                         R7 R6 K11 ["GetAttribute"]
       53 CALL                             R7 2 1
       54 JUMP                             ; [+1]
       55 LOADNIL                          R7
       56 FASTCALL1                        TYPEOF R7 ; [+3]
       57 MOVE                             R10 R7
       58 GETIMPORT                        R9 K13 [typeof]
       60 CALL                             R9 1 1
       61 JUMPIFNOTEQKS                    R9 K14 ["string"] ; [+3]
       63 MOVE                             R8 R7
       64 JUMP                             ; [+1]
       65 LOADK                            R8 K15 [""]
       66 GETTABLEKS                       R9 R1 K16 ["EventLogger"]
       68 GETTABLEKS                       R9 R9 K17 ["logMeshGenMeshInserted"]
       70 DUPTABLE                         R10 K24 [{"requestId", "generationId", "success", "errorMessage", "modelFlow", "inputFormat"}]
       71 SETTABLEKS                       R2 R10 K18 ["requestId"]
       73 SETTABLEKS                       R8 R10 K19 ["generationId"]
       75 SETTABLEKS                       R5 R10 K20 ["success"]
       77 JUMPIFNOT                        R5 ; [+2]
       78 LOADK                            R11 K15 [""]
       79 JUMP                             ; [+5]
       80 FASTCALL1                        TOSTRING R6 ; [+3]
       81 MOVE                             R12 R6
       82 GETIMPORT                        R11 K26 [tostring]
       84 CALL                             R11 1 1
       85 SETTABLEKS                       R11 R10 K21 ["errorMessage"]
       87 GETUPVAL                         R12 3
       88 GETTABLEKS                       R12 R12 K27 ["FFlagAssistantGen3DTelemetryV2"]
       90 JUMPIFNOT                        R12 ; [+2]
       91 LOADK                            R11 K28 ["mesh"]
       92 JUMP                             ; [+1]
       93 LOADNIL                          R11
       94 SETTABLEKS                       R11 R10 K22 ["modelFlow"]
       96 GETUPVAL                         R12 3
       97 GETTABLEKS                       R12 R12 K27 ["FFlagAssistantGen3DTelemetryV2"]
       99 JUMPIFNOT                        R12 ; [+3]
      100 GETTABLEKS                       R11 R3 K23 ["inputFormat"]
      102 JUMP                             ; [+1]
      103 LOADNIL                          R11
      104 SETTABLEKS                       R11 R10 K23 ["inputFormat"]
      106 CALL                             R9 1 0
      107 JUMPIF                           R5 ; [+5]
      108 GETIMPORT                        R9 K30 [error]
      110 MOVE                             R10 R6
      111 LOADN                            R11 0
      112 CALL                             R9 2 0
      113 GETUPVAL                         R9 3
      114 GETTABLEKS                       R9 R9 K27 ["FFlagAssistantGen3DTelemetryV2"]
      116 JUMPIFNOT                        R9 ; [+19]
      117 JUMPIFEQKS                       R8 K15 [""] ; [+18]
      119 GETIMPORT                        R9 K33 [os.clock]
      121 CALL                             R9 0 1
      122 LOADNIL                          R10
      123 GETTABLEKS                       R11 R6 K34 ["Destroying"]
      125 NEWCLOSURE                       R13 P1
      126 CAPTURE                          REF R10
      127 CAPTURE                          VAL R1
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R8
      130 CAPTURE                          VAL R9
      131 NAMECALL                         R11 R11 K35 ["Connect"]
      133 CALL                             R11 2 1
      134 MOVE                             R10 R11
      135 CLOSEUPVALS                      R10
      136 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantSegmentationBridge"]
        3 JUMPIF                           R1 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R1 R0 K1 ["selection"]
        7 GETTABLEKS                       R1 R1 K2 ["get"]
        9 CALL                             R1 0 1
       10 LENGTH                           R2 R1
       11 JUMPIFEQKN                       R2 K3 [1] ; [+2]
       13 RETURN                           R0 0
       14 GETTABLEN                        R2 R1 1
       15 GETUPVAL                         R6 1
       16 JUMPIFNOT                        R6 ; [+6]
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R5 R5 K4 ["MeshGenConstants"]
       20 GETTABLEKS                       R5 R5 K5 ["BOUNDING_BOX_INSTANCE_TYPE"]
       22 JUMP                             ; [+3]
       23 GETUPVAL                         R5 3
       24 GETTABLEKS                       R5 R5 K5 ["BOUNDING_BOX_INSTANCE_TYPE"]
       26 NAMECALL                         R3 R2 K6 ["IsA"]
       28 CALL                             R3 2 1
       29 JUMPIF                           R3 ; [+1]
       30 RETURN                           R0 0
       31 GETTABLEKS                       R3 R0 K7 ["instances"]
       33 GETTABLEKS                       R3 R3 K8 ["getUniqueId"]
       35 MOVE                             R4 R2
       36 CALL                             R3 1 1
       37 DUPTABLE                         R4 K12 [{"uniqueId", "name", "className"}]
       38 SETTABLEKS                       R3 R4 K9 ["uniqueId"]
       40 GETTABLEKS                       R5 R2 K13 ["Name"]
       42 SETTABLEKS                       R5 R4 K10 ["name"]
       44 GETTABLEKS                       R5 R2 K14 ["ClassName"]
       46 SETTABLEKS                       R5 R4 K11 ["className"]
       48 RETURN                           R4 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADNIL                          R2
        3 SETTABLE                         R2 R0 R1
        4 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantSegmentationBridge"]
        3 JUMPIF                           R1 ; [+2]
        4 LOADNIL                          R1
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 JUMPIFNOT                        R1 ; [+43]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["FFlagAssistantMeshGenSharedPlacement"]
       11 JUMPIF                           R1 ; [+39]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K2 ["MeshGenOps"]
       15 GETTABLEKS                       R1 R1 K3 ["createViewportBoundingBox_DEPRECATED"]
       17 DUPTABLE                         R2 K6 [{"setSelection", "activateScaleTool"}]
       18 GETTABLEKS                       R3 R0 K7 ["selection"]
       20 GETTABLEKS                       R3 R3 K8 ["set"]
       22 SETTABLEKS                       R3 R2 K4 ["setSelection"]
       24 GETTABLEKS                       R3 R0 K9 ["tools"]
       26 GETTABLEKS                       R3 R3 K10 ["meshGen"]
       28 GETTABLEKS                       R3 R3 K5 ["activateScaleTool"]
       30 SETTABLEKS                       R3 R2 K5 ["activateScaleTool"]
       32 CALL                             R1 1 1
       33 DUPTABLE                         R2 K14 [{"uniqueId", "name", "className"}]
       34 GETTABLEKS                       R3 R0 K15 ["instances"]
       36 GETTABLEKS                       R3 R3 K16 ["getUniqueId"]
       38 MOVE                             R4 R1
       39 CALL                             R3 1 1
       40 SETTABLEKS                       R3 R2 K11 ["uniqueId"]
       42 GETTABLEKS                       R3 R1 K17 ["Name"]
       44 SETTABLEKS                       R3 R2 K12 ["name"]
       46 GETTABLEKS                       R3 R1 K18 ["ClassName"]
       48 SETTABLEKS                       R3 R2 K13 ["className"]
       50 RETURN                           R2 1
       51 GETUPVAL                         R2 1
       52 JUMPIFNOT                        R2 ; [+6]
       53 GETUPVAL                         R1 2
       54 GETTABLEKS                       R1 R1 K19 ["MeshGenConstants"]
       56 GETTABLEKS                       R1 R1 K20 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       58 JUMP                             ; [+1]
       59 LOADK                            R1 K21 [{6, 3, 6}]
       60 GETIMPORT                        R2 K24 [CFrame.new]
       62 LOADN                            R3 0
       63 GETTABLEKS                       R5 R1 K26 ["Y"]
       65 DIVK                             R4 R5 K25 [2]
       66 LOADN                            R5 0
       67 CALL                             R2 3 1
       68 GETUPVAL                         R3 0
       69 GETTABLEKS                       R3 R3 K1 ["FFlagAssistantMeshGenSharedPlacement"]
       71 JUMPIFNOT                        R3 ; [+30]
       72 GETIMPORT                        R3 K28 [workspace]
       74 GETTABLEKS                       R3 R3 K29 ["CurrentCamera"]
       76 JUMPIFNOT                        R3 ; [+19]
       77 GETUPVAL                         R4 2
       78 GETTABLEKS                       R4 R4 K30 ["PlacementOps"]
       80 GETTABLEKS                       R4 R4 K31 ["computeDropCFrame"]
       82 MOVE                             R5 R3
       83 MOVE                             R6 R1
       84 LOADK                            R7 K32 ["TerrainAndParts"]
       85 GETUPVAL                         R8 3
       86 GETUPVAL                         R10 2
       87 GETTABLEKS                       R10 R10 K19 ["MeshGenConstants"]
       89 GETTABLEKS                       R10 R10 K33 ["VIEWPORT_BOUNDING_BOX_TAG"]
       91 NAMECALL                         R8 R8 K34 ["GetTagged"]
       93 CALL                             R8 2 -1
       94 CALL                             R4 -1 1
       95 MOVE                             R2 R4
       96 GETUPVAL                         R4 4
       97 MOVE                             R5 R2
       98 MOVE                             R6 R1
       99 CALL                             R4 2 1
      100 MOVE                             R2 R4
      101 JUMP                             ; [+41]
      102 GETIMPORT                        R3 K28 [workspace]
      104 GETTABLEKS                       R3 R3 K29 ["CurrentCamera"]
      106 GETUPVAL                         R5 1
      107 JUMPIFNOT                        R5 ; [+6]
      108 GETUPVAL                         R4 2
      109 GETTABLEKS                       R4 R4 K19 ["MeshGenConstants"]
      111 GETTABLEKS                       R4 R4 K35 ["VIEWPORT_BOUNDING_BOX_DISTANCE"]
      113 JUMP                             ; [+1]
      114 LOADN                            R4 10
      115 JUMPIFNOT                        R3 ; [+11]
      116 GETTABLEKS                       R6 R3 K22 ["CFrame"]
      118 GETTABLEKS                       R6 R6 K36 ["Position"]
      120 GETTABLEKS                       R8 R3 K22 ["CFrame"]
      122 GETTABLEKS                       R8 R8 K37 ["LookVector"]
      124 MUL                              R7 R8 R4
      125 ADD                              R5 R6 R7
      126 JUMP                             ; [+1]
      127 LOADK                            R5 K38 [{0, 0, 0}]
      128 GETIMPORT                        R6 K24 [CFrame.new]
      130 GETTABLEKS                       R8 R5 K39 ["X"]
      132 GETTABLEKS                       R10 R1 K26 ["Y"]
      134 DIVK                             R9 R10 K25 [2]
      135 GETTABLEKS                       R10 R5 K40 ["Z"]
      137 FASTCALL                         VECTOR ; [+2]
      138 GETIMPORT                        R7 K42 [Vector3.new]
      140 CALL                             R7 3 1
      141 CALL                             R6 1 1
      142 MOVE                             R2 R6
      143 GETIMPORT                        R3 K44 [Instance.new]
      145 LOADK                            R4 K45 ["Part"]
      146 CALL                             R3 1 1
      147 GETUPVAL                         R4 5
      148 GETTABLEKS                       R4 R4 K46 ["VIEWPORT_BOUNDING_BOX_NAME"]
      150 SETTABLEKS                       R4 R3 K17 ["Name"]
      152 SETTABLEKS                       R1 R3 K47 ["Size"]
      154 SETTABLEKS                       R2 R3 K22 ["CFrame"]
      156 LOADB                            R4 1
      157 SETTABLEKS                       R4 R3 K48 ["Anchored"]
      159 GETUPVAL                         R4 0
      160 GETTABLEKS                       R4 R4 K1 ["FFlagAssistantMeshGenSharedPlacement"]
      162 JUMPIFNOT                        R4 ; [+7]
      163 LOADB                            R4 0
      164 SETTABLEKS                       R4 R3 K49 ["Archivable"]
      166 LOADN                            R4 1
      167 SETTABLEKS                       R4 R3 K50 ["Transparency"]
      169 JUMP                             ; [+15]
      170 LOADK                            R4 K51 [0.6]
      171 SETTABLEKS                       R4 R3 K50 ["Transparency"]
      173 GETIMPORT                        R4 K54 [Color3.fromRGB]
      175 LOADN                            R5 0
      176 LOADN                            R6 170
      177 LOADN                            R7 255
      178 CALL                             R4 3 1
      179 SETTABLEKS                       R4 R3 K55 ["Color"]
      181 GETIMPORT                        R4 K59 [Enum.Material.SmoothPlastic]
      183 SETTABLEKS                       R4 R3 K57 ["Material"]
      185 GETIMPORT                        R4 K28 [workspace]
      187 SETTABLEKS                       R4 R3 K60 ["Parent"]
      189 GETUPVAL                         R7 1
      190 JUMPIFNOT                        R7 ; [+6]
      191 GETUPVAL                         R6 2
      192 GETTABLEKS                       R6 R6 K19 ["MeshGenConstants"]
      194 GETTABLEKS                       R6 R6 K33 ["VIEWPORT_BOUNDING_BOX_TAG"]
      196 JUMP                             ; [+3]
      197 GETUPVAL                         R6 5
      198 GETTABLEKS                       R6 R6 K33 ["VIEWPORT_BOUNDING_BOX_TAG"]
      200 NAMECALL                         R4 R3 K61 ["AddTag"]
      202 CALL                             R4 2 0
      203 GETTABLEKS                       R4 R0 K15 ["instances"]
      205 GETTABLEKS                       R4 R4 K16 ["getUniqueId"]
      207 MOVE                             R5 R3
      208 CALL                             R4 1 1
      209 GETUPVAL                         R5 0
      210 GETTABLEKS                       R5 R5 K1 ["FFlagAssistantMeshGenSharedPlacement"]
      212 JUMPIFNOT                        R5 ; [+16]
      213 GETUPVAL                         R5 6
      214 GETUPVAL                         R6 7
      215 GETTABLEKS                       R6 R6 K62 ["attachToInstance"]
      217 MOVE                             R7 R3
      218 DUPTABLE                         R8 K65 [{["autoDestroyOnSuccess"] = False}]
      219 CALL                             R6 2 1
      220 SETTABLE                         R6 R5 R4
      221 GETTABLEKS                       R5 R3 K66 ["Destroying"]
      223 NEWCLOSURE                       R7 P0
      224 CAPTURE                          UPVAL U6
      225 CAPTURE                          VAL R4
      226 NAMECALL                         R5 R5 K67 ["Once"]
      228 CALL                             R5 2 0
      229 GETTABLEKS                       R5 R0 K7 ["selection"]
      231 GETTABLEKS                       R5 R5 K8 ["set"]
      233 NEWTABLE                         R6 0 1
      235 MOVE                             R7 R3
      236 SETLIST                          R6 R7 1 [1]
      238 CALL                             R5 1 0
      239 GETTABLEKS                       R5 R0 K9 ["tools"]
      241 GETTABLEKS                       R5 R5 K10 ["meshGen"]
      243 GETTABLEKS                       R5 R5 K5 ["activateScaleTool"]
      245 CALL                             R5 0 0
      246 DUPTABLE                         R5 K14 [{"uniqueId", "name", "className"}]
      247 SETTABLEKS                       R4 R5 K11 ["uniqueId"]
      249 GETTABLEKS                       R6 R3 K17 ["Name"]
      251 SETTABLEKS                       R6 R5 K12 ["name"]
      253 GETTABLEKS                       R6 R3 K18 ["ClassName"]
      255 SETTABLEKS                       R6 R5 K13 ["className"]
      257 RETURN                           R5 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantSegmentationBridge"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R2 R0 K1 ["uniqueId"]
        7 JUMPIFNOT                        R2 ; [+29]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["FFlagAssistantMeshGenSharedPlacement"]
       11 JUMPIFNOT                        R2 ; [+13]
       12 GETTABLEKS                       R2 R0 K1 ["uniqueId"]
       14 GETUPVAL                         R4 1
       15 GETTABLE                         R3 R4 R2
       16 GETUPVAL                         R4 1
       17 LOADNIL                          R5
       18 SETTABLE                         R5 R4 R2
       19 JUMPIFNOT                        R3 ; [+5]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K3 ["destroy"]
       23 MOVE                             R5 R3
       24 CALL                             R4 1 0
       25 GETTABLEKS                       R2 R1 K4 ["instances"]
       27 GETTABLEKS                       R2 R2 K5 ["getInstanceFromUniqueId"]
       29 GETTABLEKS                       R3 R0 K1 ["uniqueId"]
       31 CALL                             R2 1 1
       32 JUMPIFNOT                        R2 ; [+4]
       33 NAMECALL                         R3 R2 K6 ["Destroy"]
       35 CALL                             R3 1 0
       36 RETURN                           R0 0
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K7 ["FFlagDebugLogAssistantUI"]
       40 JUMPIFNOT                        R2 ; [+4]
       41 GETIMPORT                        R2 K9 [warn]
       43 LOADK                            R3 K10 ["[MeshGen] destroyViewportBoundingBoxAsync: uniqueId lookup failed, skipping cleanup"]
       44 CALL                             R2 1 0
       45 RETURN                           R0 0

PROTO_24:
        0 GETTABLEKS                       R2 R0 K0 ["toolUseId"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["hasLiveGeneration"]
        5 MOVE                             R4 R2
        6 CALL                             R3 1 1
        7 JUMPIFNOT                        R3 ; [+1]
        8 RETURN                           R0 0
        9 GETTABLEKS                       R3 R0 K2 ["publishedAssetId"]
       11 JUMPIF                           R3 ; [+10]
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K3 ["FFlagDebugLogAssistantUI"]
       15 JUMPIFNOT                        R3 ; [+5]
       16 GETIMPORT                        R3 K5 [warn]
       18 LOADK                            R4 K6 ["[MeshGen] capturePreviewImagesAsync: no channel and no publishedAssetId for"]
       19 MOVE                             R5 R2
       20 CALL                             R3 2 0
       21 RETURN                           R0 0
       22 GETUPVAL                         R3 2
       23 MOVE                             R4 R1
       24 GETTABLEKS                       R5 R0 K2 ["publishedAssetId"]
       26 CALL                             R3 2 1
       27 JUMPIF                           R3 ; [+1]
       28 RETURN                           R0 0
       29 GETUPVAL                         R4 3
       30 MOVE                             R5 R2
       31 MOVE                             R6 R3
       32 CALL                             R4 2 0
       33 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["peekGenerationSession"]
        3 GETTABLEKS                       R2 R0 K1 ["toolUseId"]
        5 CALL                             R1 1 1
        6 LOADB                            R2 0
        7 JUMPIFEQKNIL                     R1 ; [+12]
        9 LOADB                            R2 1
       10 GETTABLEKS                       R3 R1 K2 ["previewAssets"]
       12 JUMPIFNOTEQKNIL                  R3 ; [+7]
       14 GETTABLEKS                       R3 R1 K3 ["publishedAssets"]
       16 JUMPIFNOTEQKNIL                  R3 ; [+2]
       18 LOADB                            R2 0 +1
       19 LOADB                            R2 1
       20 RETURN                           R2 1

PROTO_26:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantMeshGenSharedPlacement"]
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 LOADNIL                          R1
        7 LOADNIL                          R2
        8 FORGPREP                         R0
        9 GETUPVAL                         R6 1
       10 GETTABLE                         R5 R6 R3
       11 GETUPVAL                         R6 1
       12 LOADNIL                          R7
       13 SETTABLE                         R7 R6 R3
       14 JUMPIFNOT                        R5 ; [+5]
       15 GETUPVAL                         R6 2
       16 GETTABLEKS                       R6 R6 K1 ["destroy"]
       18 MOVE                             R7 R5
       19 CALL                             R6 1 0
       20 FORGLOOP                         R0 1 ; [-12]
       22 GETUPVAL                         R0 3
       23 GETUPVAL                         R2 4
       24 GETTABLEKS                       R2 R2 K2 ["MeshGenConstants"]
       26 GETTABLEKS                       R2 R2 K3 ["VIEWPORT_BOUNDING_BOX_TAG"]
       28 NAMECALL                         R0 R0 K4 ["GetTagged"]
       30 CALL                             R0 2 3
       31 FORGPREP                         R0
       32 NAMECALL                         R5 R4 K5 ["Destroy"]
       34 CALL                             R5 1 0
       35 FORGLOOP                         R0 2 ; [-4]
       37 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 1
        4 RETURN                           R0 1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["run"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          UPVAL U2
        7 CALL                             R2 1 -1
        8 RETURN                           R2 -1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["cancel"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CALL                             R2 1 0
        7 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 1
        4 RETURN                           R2 1

PROTO_32:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 -1
        3 RETURN                           R0 -1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 RETURN                           R0 1

PROTO_36:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 GETUPVAL                         R4 1
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["peekGenerationSession"]
        3 GETTABLEKS                       R4 R1 K1 ["toolUseId"]
        5 CALL                             R3 1 1
        6 LOADB                            R2 0
        7 JUMPIFEQKNIL                     R3 ; [+12]
        9 LOADB                            R2 1
       10 GETTABLEKS                       R4 R3 K2 ["previewAssets"]
       12 JUMPIFNOTEQKNIL                  R4 ; [+7]
       14 GETTABLEKS                       R4 R3 K3 ["publishedAssets"]
       16 JUMPIFNOTEQKNIL                  R4 ; [+2]
       18 LOADB                            R2 0 +1
       19 LOADB                            R2 1
       20 RETURN                           R2 1

PROTO_39:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["new"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 1
        6 CALL                             R3 0 1
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K0 ["new"]
       10 CALL                             R4 0 1
       11 GETTABLEKS                       R7 R2 K1 ["generateAssets"]
       13 NEWCLOSURE                       R9 P0
       14 CAPTURE                          VAL R3
       15 CAPTURE                          UPVAL U3
       16 CAPTURE                          VAL R1
       17 NAMECALL                         R7 R7 K2 ["Connect"]
       19 CALL                             R7 2 -1
       20 NAMECALL                         R5 R4 K3 ["Add"]
       22 CALL                             R5 -1 0
       23 GETTABLEKS                       R7 R2 K4 ["cancelGeneration"]
       25 NEWCLOSURE                       R9 P1
       26 CAPTURE                          VAL R3
       27 CAPTURE                          UPVAL U4
       28 NAMECALL                         R7 R7 K2 ["Connect"]
       30 CALL                             R7 2 -1
       31 NAMECALL                         R5 R4 K3 ["Add"]
       33 CALL                             R5 -1 0
       34 GETTABLEKS                       R7 R2 K5 ["publishAssets"]
       36 NEWCLOSURE                       R9 P2
       37 CAPTURE                          UPVAL U5
       38 CAPTURE                          VAL R1
       39 NAMECALL                         R7 R7 K2 ["Connect"]
       41 CALL                             R7 2 -1
       42 NAMECALL                         R5 R4 K3 ["Add"]
       44 CALL                             R5 -1 0
       45 GETTABLEKS                       R7 R2 K6 ["removeSelectedBounds"]
       47 NEWCLOSURE                       R9 P3
       48 CAPTURE                          UPVAL U6
       49 CAPTURE                          VAL R1
       50 NAMECALL                         R7 R7 K2 ["Connect"]
       52 CALL                             R7 2 -1
       53 NAMECALL                         R5 R4 K3 ["Add"]
       55 CALL                             R5 -1 0
       56 GETTABLEKS                       R7 R2 K7 ["insertAssets"]
       58 NEWCLOSURE                       R9 P4
       59 CAPTURE                          UPVAL U7
       60 CAPTURE                          VAL R1
       61 NAMECALL                         R7 R7 K2 ["Connect"]
       63 CALL                             R7 2 -1
       64 NAMECALL                         R5 R4 K3 ["Add"]
       66 CALL                             R5 -1 0
       67 GETTABLEKS                       R7 R2 K8 ["getSelectedBoundingBox"]
       69 NEWCLOSURE                       R9 P5
       70 CAPTURE                          UPVAL U8
       71 CAPTURE                          VAL R1
       72 NAMECALL                         R7 R7 K2 ["Connect"]
       74 CALL                             R7 2 -1
       75 NAMECALL                         R5 R4 K3 ["Add"]
       77 CALL                             R5 -1 0
       78 GETTABLEKS                       R7 R2 K9 ["createViewportBoundingBox"]
       80 NEWCLOSURE                       R9 P6
       81 CAPTURE                          UPVAL U9
       82 CAPTURE                          VAL R1
       83 NAMECALL                         R7 R7 K2 ["Connect"]
       85 CALL                             R7 2 -1
       86 NAMECALL                         R5 R4 K3 ["Add"]
       88 CALL                             R5 -1 0
       89 GETTABLEKS                       R7 R2 K10 ["destroyViewportBoundingBox"]
       91 NEWCLOSURE                       R9 P7
       92 CAPTURE                          UPVAL U10
       93 CAPTURE                          VAL R1
       94 NAMECALL                         R7 R7 K2 ["Connect"]
       96 CALL                             R7 2 -1
       97 NAMECALL                         R5 R4 K3 ["Add"]
       99 CALL                             R5 -1 0
      100 GETTABLEKS                       R7 R2 K11 ["capturePreviewImages"]
      102 NEWCLOSURE                       R9 P8
      103 CAPTURE                          UPVAL U11
      104 CAPTURE                          VAL R1
      105 NAMECALL                         R7 R7 K2 ["Connect"]
      107 CALL                             R7 2 -1
      108 NAMECALL                         R5 R4 K3 ["Add"]
      110 CALL                             R5 -1 0
      111 GETTABLEKS                       R7 R2 K12 ["isGenerationCached"]
      113 DUPCLOSURE                       R9 K13 [PROTO_38]
      114 CAPTURE                          UPVAL U12
      115 NAMECALL                         R7 R7 K2 ["Connect"]
      117 CALL                             R7 2 -1
      118 NAMECALL                         R5 R4 K3 ["Add"]
      120 CALL                             R5 -1 0
      121 GETTABLEKS                       R5 R1 K14 ["Destroying"]
      123 NEWCLOSURE                       R7 P10
      124 CAPTURE                          VAL R4
      125 CAPTURE                          UPVAL U13
      126 NAMECALL                         R5 R5 K15 ["Once"]
      128 CALL                             R5 2 0
      129 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["CollectionService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["EncodingService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["HttpService"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETTABLEKS                       R4 R0 K10 ["Parent"]
       27 GETIMPORT                        R5 K12 [require]
       29 GETTABLEKS                       R6 R4 K13 ["Bin"]
       31 CALL                             R5 1 1
       32 GETIMPORT                        R6 K12 [require]
       34 GETTABLEKS                       R7 R4 K14 ["DMNetworking"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K12 [require]
       39 GETTABLEKS                       R8 R4 K15 ["Gen3dCore"]
       41 CALL                             R7 1 1
       42 GETIMPORT                        R8 K12 [require]
       44 GETTABLEKS                       R9 R0 K16 ["Guest"]
       46 GETTABLEKS                       R9 R9 K17 ["Environment"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K12 [require]
       51 GETTABLEKS                       R10 R0 K18 ["Flags"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K12 [require]
       56 GETTABLEKS                       R11 R0 K19 ["Util"]
       58 GETTABLEKS                       R11 R11 K20 ["InstanceChannel"]
       60 GETTABLEKS                       R11 R11 K20 ["InstanceChannel"]
       62 CALL                             R10 1 1
       63 GETIMPORT                        R11 K12 [require]
       65 GETTABLEKS                       R12 R0 K10 ["Parent"]
       67 GETTABLEKS                       R12 R12 K21 ["LoadingSkeleton3D"]
       69 CALL                             R11 1 1
       70 GETIMPORT                        R12 K12 [require]
       72 GETTABLEKS                       R13 R0 K19 ["Util"]
       74 GETTABLEKS                       R13 R13 K22 ["MeshGen"]
       76 GETTABLEKS                       R13 R13 K23 ["MeshGenAssetManager"]
       78 CALL                             R12 1 1
       79 GETIMPORT                        R13 K12 [require]
       81 GETTABLEKS                       R14 R0 K19 ["Util"]
       83 GETTABLEKS                       R14 R14 K22 ["MeshGen"]
       85 GETTABLEKS                       R14 R14 K24 ["MeshGenChannel"]
       87 CALL                             R13 1 1
       88 GETIMPORT                        R14 K12 [require]
       90 GETTABLEKS                       R15 R0 K19 ["Util"]
       92 GETTABLEKS                       R15 R15 K22 ["MeshGen"]
       94 GETTABLEKS                       R15 R15 K25 ["MeshGenConstants"]
       96 CALL                             R14 1 1
       97 GETIMPORT                        R15 K12 [require]
       99 GETTABLEKS                       R16 R0 K26 ["Remotes"]
      101 GETTABLEKS                       R16 R16 K27 ["MeshGenRemotes"]
      103 CALL                             R15 1 1
      104 GETIMPORT                        R16 K12 [require]
      106 GETTABLEKS                       R17 R0 K19 ["Util"]
      108 GETTABLEKS                       R17 R17 K22 ["MeshGen"]
      110 GETTABLEKS                       R17 R17 K28 ["MeshGenTypes"]
      112 CALL                             R16 1 1
      113 GETIMPORT                        R17 K12 [require]
      115 GETTABLEKS                       R18 R0 K19 ["Util"]
      117 GETTABLEKS                       R18 R18 K29 ["ToolUtils"]
      119 CALL                             R17 1 1
      120 GETIMPORT                        R18 K12 [require]
      122 GETTABLEKS                       R19 R0 K30 ["Types"]
      124 CALL                             R18 1 1
      125 GETIMPORT                        R19 K12 [require]
      127 GETTABLEKS                       R20 R0 K19 ["Util"]
      129 GETTABLEKS                       R20 R20 K31 ["Gen3dUtils"]
      131 GETTABLEKS                       R20 R20 K32 ["ViewportPreviewUtils"]
      133 CALL                             R19 1 1
      134 GETIMPORT                        R20 K12 [require]
      136 GETTABLEKS                       R21 R0 K19 ["Util"]
      138 GETTABLEKS                       R21 R21 K33 ["createCancellableHandlers"]
      140 CALL                             R20 1 1
      141 GETTABLEKS                       R21 R7 K34 ["getFFlagGen3dSharedMeshGenOps"]
      143 CALL                             R21 0 1
      144 GETTABLEKS                       R22 R14 K35 ["Enums"]
      146 GETTABLEKS                       R23 R14 K36 ["PREVIEW_IMAGE_COUNT_CAROUSEL"]
      148 NEWTABLE                         R24 0 0
      150 LOADN                            R27 0
      151 SUBK                             R25 R23 K37 [1]
      152 LOADN                            R26 1
      153 FORNPREP                         R25
      154 DUPTABLE                         R30 K41 [{["azimuth"], ["elevation"] = 30}]
      155 DIVRK                            R33 K43 [360] R23
      156 MUL                              R32 R33 R27
      157 ADDK                             R31 R32 K42 [45]
      158 SETTABLEKS                       R31 R30 K38 ["azimuth"]
      160 FASTCALL2                        TABLE_INSERT R24 R30 ; [+4]
      162 MOVE                             R29 R24
      163 GETIMPORT                        R28 K46 [table.insert]
      165 CALL                             R28 2 0
      166 FORNLOOP                         R25
      167 LOADN                            R25 0
      168 LOADN                            R26 0
      169 NEWTABLE                         R27 0 0
      171 DUPCLOSURE                       R28 K47 [PROTO_0]
      172 DUPCLOSURE                       R29 K48 [PROTO_1]
      173 CAPTURE                          VAL R1
      174 CAPTURE                          VAL R7
      175 DUPCLOSURE                       R30 K49 [PROTO_2]
      176 CAPTURE                          VAL R27
      177 CAPTURE                          VAL R11
      178 DUPCLOSURE                       R31 K50 [PROTO_4]
      179 CAPTURE                          VAL R10
      180 CAPTURE                          VAL R13
      181 CAPTURE                          VAL R23
      182 CAPTURE                          VAL R3
      183 CAPTURE                          VAL R19
      184 CAPTURE                          VAL R24
      185 DUPCLOSURE                       R32 K51 [PROTO_5]
      186 CAPTURE                          VAL R9
      187 DUPCLOSURE                       R33 K52 [PROTO_6]
      188 CAPTURE                          VAL R21
      189 CAPTURE                          VAL R7
      190 CAPTURE                          VAL R14
      191 CAPTURE                          VAL R12
      192 CAPTURE                          VAL R9
      193 NEWCLOSURE                       R34 P6
      194 CAPTURE                          VAL R9
      195 CAPTURE                          VAL R12
      196 CAPTURE                          VAL R33
      197 CAPTURE                          VAL R27
      198 CAPTURE                          VAL R11
      199 CAPTURE                          VAL R21
      200 CAPTURE                          VAL R7
      201 CAPTURE                          VAL R22
      202 CAPTURE                          VAL R2
      203 CAPTURE                          VAL R3
      204 CAPTURE                          REF R26
      205 CAPTURE                          VAL R31
      206 DUPCLOSURE                       R35 K53 [PROTO_11]
      207 CAPTURE                          VAL R12
      208 CAPTURE                          VAL R10
      209 CAPTURE                          VAL R13
      210 DUPCLOSURE                       R36 K54 [PROTO_12]
      211 CAPTURE                          VAL R21
      212 CAPTURE                          VAL R7
      213 DUPCLOSURE                       R37 K55 [PROTO_14]
      214 CAPTURE                          VAL R12
      215 CAPTURE                          VAL R36
      216 DUPCLOSURE                       R38 K56 [PROTO_15]
      217 CAPTURE                          VAL R21
      218 CAPTURE                          VAL R7
      219 CAPTURE                          VAL R14
      220 CAPTURE                          VAL R1
      221 DUPCLOSURE                       R39 K57 [PROTO_16]
      222 CAPTURE                          VAL R12
      223 CAPTURE                          VAL R21
      224 CAPTURE                          VAL R7
      225 CAPTURE                          VAL R14
      226 CAPTURE                          VAL R9
      227 CAPTURE                          VAL R27
      228 CAPTURE                          VAL R11
      229 CAPTURE                          VAL R1
      230 NEWCLOSURE                       R40 P12
      231 CAPTURE                          VAL R12
      232 CAPTURE                          REF R25
      233 CAPTURE                          VAL R16
      234 CAPTURE                          VAL R9
      235 CAPTURE                          VAL R21
      236 CAPTURE                          VAL R7
      237 CAPTURE                          VAL R14
      238 CAPTURE                          VAL R39
      239 CAPTURE                          VAL R17
      240 DUPCLOSURE                       R41 K58 [PROTO_20]
      241 CAPTURE                          VAL R9
      242 CAPTURE                          VAL R21
      243 CAPTURE                          VAL R7
      244 CAPTURE                          VAL R14
      245 DUPCLOSURE                       R42 K59 [PROTO_22]
      246 CAPTURE                          VAL R9
      247 CAPTURE                          VAL R21
      248 CAPTURE                          VAL R7
      249 CAPTURE                          VAL R1
      250 CAPTURE                          VAL R29
      251 CAPTURE                          VAL R14
      252 CAPTURE                          VAL R27
      253 CAPTURE                          VAL R11
      254 DUPCLOSURE                       R43 K60 [PROTO_23]
      255 CAPTURE                          VAL R9
      256 CAPTURE                          VAL R27
      257 CAPTURE                          VAL R11
      258 DUPCLOSURE                       R44 K61 [PROTO_24]
      259 CAPTURE                          VAL R13
      260 CAPTURE                          VAL R9
      261 CAPTURE                          VAL R36
      262 CAPTURE                          VAL R31
      263 DUPCLOSURE                       R45 K62 [PROTO_25]
      264 CAPTURE                          VAL R12
      265 DUPCLOSURE                       R46 K63 [PROTO_26]
      266 CAPTURE                          VAL R9
      267 CAPTURE                          VAL R27
      268 CAPTURE                          VAL R11
      269 CAPTURE                          VAL R1
      270 CAPTURE                          VAL R7
      271 DUPCLOSURE                       R47 K64 [PROTO_40]
      272 CAPTURE                          VAL R15
      273 CAPTURE                          VAL R20
      274 CAPTURE                          VAL R5
      275 CAPTURE                          VAL R34
      276 CAPTURE                          VAL R35
      277 CAPTURE                          VAL R37
      278 CAPTURE                          VAL R39
      279 CAPTURE                          VAL R40
      280 CAPTURE                          VAL R41
      281 CAPTURE                          VAL R42
      282 CAPTURE                          VAL R43
      283 CAPTURE                          VAL R44
      284 CAPTURE                          VAL R12
      285 CAPTURE                          VAL R46
      286 DUPTABLE                         R48 K66 [{"connectRemotes"}]
      287 SETTABLEKS                       R47 R48 K65 ["connectRemotes"]
      289 CLOSEUPVALS                      R25
      290 RETURN                           R48 1
