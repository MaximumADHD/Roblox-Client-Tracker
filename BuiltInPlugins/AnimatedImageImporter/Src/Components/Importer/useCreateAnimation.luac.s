PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R1 2
        4 GETTABLEKS                       R1 R1 K0 ["uploadVersionedAssetFromContentAsync"]
        6 GETIMPORT                        R2 K3 [buffer.tostring]
        8 MOVE                             R3 R0
        9 CALL                             R2 1 1
       10 DUPTABLE                         R3 K8 [{"assetName", "targetType", "creatorId", "creatorType"}]
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K9 ["title"]
       14 SETTABLEKS                       R4 R3 K4 ["assetName"]
       16 GETIMPORT                        R4 K13 [Enum.AssetType.AnimatedImage]
       18 SETTABLEKS                       R4 R3 K5 ["targetType"]
       20 GETIMPORT                        R5 K15 [game]
       22 GETTABLEKS                       R5 R5 K16 ["CreatorType"]
       24 GETIMPORT                        R6 K18 [Enum.CreatorType.Group]
       26 JUMPIFNOTEQ                      R5 R6 ; [+6]
       28 GETIMPORT                        R4 K15 [game]
       30 GETTABLEKS                       R4 R4 K19 ["CreatorId"]
       32 JUMP                             ; [+4]
       33 GETUPVAL                         R4 3
       34 NAMECALL                         R4 R4 K20 ["GetUserId"]
       36 CALL                             R4 1 1
       37 SETTABLEKS                       R4 R3 K6 ["creatorId"]
       39 GETIMPORT                        R5 K15 [game]
       41 GETTABLEKS                       R5 R5 K16 ["CreatorType"]
       43 GETIMPORT                        R6 K18 [Enum.CreatorType.Group]
       45 JUMPIFNOTEQ                      R5 R6 ; [+4]
       47 GETIMPORT                        R4 K22 [Enum.AssetCreatorType.Group]
       49 JUMP                             ; [+2]
       50 GETIMPORT                        R4 K24 [Enum.AssetCreatorType.User]
       52 SETTABLEKS                       R4 R3 K7 ["creatorType"]
       54 CALL                             R1 2 -1
       55 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADB                            R1 0
        5 RETURN                           R1 1
        6 GETUPVAL                         R1 1
        7 LOADB                            R2 1
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 0
       10 LOADB                            R2 1
       11 SETTABLEKS                       R2 R1 K0 ["current"]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 FASTPCALL                        pcall 1 ; [+2]
       19 GETIMPORT                        R1 K2 [pcall]
       21 CALL                             R1 1 2
       22 GETUPVAL                         R3 1
       23 LOADB                            R4 0
       24 CALL                             R3 1 0
       25 GETUPVAL                         R3 0
       26 LOADB                            R4 0
       27 SETTABLEKS                       R4 R3 K0 ["current"]
       29 JUMPIF                           R1 ; [+13]
       30 GETIMPORT                        R3 K4 [warn]
       32 LOADK                            R4 K5 ["Couldn't upload animated image file: %*"]
       33 MOVE                             R6 R2
       34 NAMECALL                         R4 R4 K6 ["format"]
       36 CALL                             R4 2 1
       37 CALL                             R3 1 0
       38 GETUPVAL                         R3 5
       39 DUPTABLE                         R4 K9 [{["type"] = "uploadFailed"}]
       40 CALL                             R3 1 0
       41 LOADB                            R3 0
       42 RETURN                           R3 1
       43 GETTABLEKS                       R3 R2 K7 ["type"]
       45 JUMPIFNOTEQKS                    R3 K10 ["error"] ; [+19]
       47 GETIMPORT                        R3 K4 [warn]
       49 LOADK                            R4 K5 ["Couldn't upload animated image file: %*"]
       50 GETTABLEKS                       R6 R2 K11 ["problem"]
       52 NAMECALL                         R4 R4 K6 ["format"]
       54 CALL                             R4 2 1
       55 CALL                             R3 1 0
       56 GETUPVAL                         R3 5
       57 DUPTABLE                         R4 K12 [{["type"] = "uploadFailed", ["problem"]}]
       58 GETTABLEKS                       R5 R2 K11 ["problem"]
       60 SETTABLEKS                       R5 R4 K11 ["problem"]
       62 CALL                             R3 1 0
       63 LOADB                            R3 0
       64 RETURN                           R3 1
       65 GETUPVAL                         R3 6
       66 GETTABLEKS                       R4 R2 K13 ["assetId"]
       68 CALL                             R3 1 0
       69 GETUPVAL                         R3 7
       70 CALL                             R3 0 0
       71 LOADB                            R3 1
       72 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useContext"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Context"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["useState"]
       10 LOADB                            R4 0
       11 CALL                             R3 1 2
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K3 ["useRef"]
       15 LOADB                            R6 0
       16 CALL                             R5 1 1
       17 GETUPVAL                         R6 2
       18 GETTABLEKS                       R6 R6 K4 ["useEventCallback"]
       20 NEWCLOSURE                       R7 P0
       21 CAPTURE                          VAL R5
       22 CAPTURE                          VAL R4
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          VAL R2
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U5
       28 CAPTURE                          VAL R0
       29 CALL                             R6 1 1
       30 MOVE                             R7 R3
       31 MOVE                             R8 R6
       32 RETURN                           R7 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["StudioService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimatedImageImporter"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Src"]
       17 GETTABLEKS                       R3 R3 K11 ["Components"]
       19 GETTABLEKS                       R3 R3 K12 ["ImportContext"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R1 K13 ["Packages"]
       26 GETTABLEKS                       R4 R4 K14 ["React"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K13 ["Packages"]
       33 GETTABLEKS                       R5 R5 K15 ["ReactUtils"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K10 ["Src"]
       40 GETTABLEKS                       R6 R6 K16 ["Types"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETIMPORT                        R7 K5 [script]
       47 GETTABLEKS                       R7 R7 K17 ["Parent"]
       49 GETTABLEKS                       R7 R7 K18 ["createAsepriteBufferFromImporterStateAsync"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K9 [require]
       54 GETTABLEKS                       R8 R1 K10 ["Src"]
       56 GETTABLEKS                       R8 R8 K19 ["Libraries"]
       58 GETTABLEKS                       R8 R8 K20 ["notifyAnimatedImageUploaded"]
       60 CALL                             R7 1 1
       61 DUPCLOSURE                       R8 K21 [PROTO_2]
       62 CAPTURE                          VAL R3
       63 CAPTURE                          VAL R2
       64 CAPTURE                          VAL R4
       65 CAPTURE                          VAL R6
       66 CAPTURE                          VAL R0
       67 CAPTURE                          VAL R7
       68 RETURN                           R8 1
