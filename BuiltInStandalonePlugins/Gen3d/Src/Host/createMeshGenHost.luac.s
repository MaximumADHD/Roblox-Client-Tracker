PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+25]
        7 GETTABLEKS                       R2 R0 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R2 ; [+2]
       10 GETIMPORT                        R1 K1 [typeof]
       12 CALL                             R1 1 1
       13 JUMPIFNOTEQKS                    R1 K4 ["string"] ; [+17]
       15 GETTABLEKS                       R2 R0 K5 ["prompt"]
       17 FASTCALL1                        TYPEOF R2 ; [+2]
       18 GETIMPORT                        R1 K1 [typeof]
       20 CALL                             R1 1 1
       21 JUMPIFNOTEQKS                    R1 K4 ["string"] ; [+9]
       23 GETTABLEKS                       R2 R0 K6 ["output"]
       25 FASTCALL1                        TYPEOF R2 ; [+2]
       26 GETIMPORT                        R1 K1 [typeof]
       28 CALL                             R1 1 1
       29 JUMPIFEQKS                       R1 K4 ["string"] ; [+3]
       31 LOADNIL                          R1
       32 RETURN                           R1 1
       33 GETUPVAL                         R1 0
       34 GETTABLEKS                       R1 R1 K7 ["readParts"]
       36 GETTABLEKS                       R2 R0 K8 ["parts"]
       38 CALL                             R1 1 1
       39 GETUPVAL                         R2 0
       40 GETTABLEKS                       R2 R2 K9 ["readMaxTriangles"]
       42 GETTABLEKS                       R3 R0 K10 ["maxTriangles"]
       44 CALL                             R2 1 1
       45 JUMPIFNOT                        R1 ; [+1]
       46 JUMPIF                           R2 ; [+2]
       47 LOADNIL                          R3
       48 RETURN                           R3 1
       49 GETTABLEKS                       R3 R0 K11 ["referenceImageUrl"]
       51 DUPTABLE                         R4 K14 [{"requestId", "sessionId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl", "generationId"}]
       52 GETTABLEKS                       R5 R0 K3 ["requestId"]
       54 SETTABLEKS                       R5 R4 K3 ["requestId"]
       56 GETTABLEKS                       R7 R0 K12 ["sessionId"]
       58 FASTCALL1                        TYPEOF R7 ; [+2]
       59 GETIMPORT                        R6 K1 [typeof]
       61 CALL                             R6 1 1
       62 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+4]
       64 GETTABLEKS                       R5 R0 K12 ["sessionId"]
       66 JUMP                             ; [+1]
       67 LOADNIL                          R5
       68 SETTABLEKS                       R5 R4 K12 ["sessionId"]
       70 GETTABLEKS                       R5 R0 K5 ["prompt"]
       72 SETTABLEKS                       R5 R4 K5 ["prompt"]
       74 GETTABLEKS                       R5 R0 K6 ["output"]
       76 SETTABLEKS                       R5 R4 K6 ["output"]
       78 SETTABLEKS                       R1 R4 K8 ["parts"]
       80 SETTABLEKS                       R2 R4 K10 ["maxTriangles"]
       82 FASTCALL1                        TYPEOF R3 ; [+3]
       83 MOVE                             R7 R3
       84 GETIMPORT                        R6 K1 [typeof]
       86 CALL                             R6 1 1
       87 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+5]
       89 JUMPIFEQKS                       R3 K15 [""] ; [+3]
       91 MOVE                             R5 R3
       92 JUMP                             ; [+1]
       93 LOADNIL                          R5
       94 SETTABLEKS                       R5 R4 K11 ["referenceImageUrl"]
       96 GETTABLEKS                       R7 R0 K13 ["generationId"]
       98 FASTCALL1                        TYPEOF R7 ; [+2]
       99 GETIMPORT                        R6 K1 [typeof]
      101 CALL                             R6 1 1
      102 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+4]
      104 GETTABLEKS                       R5 R0 K13 ["generationId"]
      106 JUMP                             ; [+1]
      107 LOADNIL                          R5
      108 SETTABLEKS                       R5 R4 K13 ["generationId"]
      110 RETURN                           R4 1

PROTO_1:
        0 DUPTABLE                         R3 K8 [{"textPrompt", "size", "maxTriangles", "generateTextures", "parts", "imageUrl", "generationId", "onStarted"}]
        1 GETTABLEKS                       R4 R0 K9 ["prompt"]
        3 SETTABLEKS                       R4 R3 K0 ["textPrompt"]
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R4 R1 K10 ["Size"]
        8 JUMP                             ; [+5]
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K11 ["MeshGenConstants"]
       12 GETTABLEKS                       R4 R4 K12 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       14 SETTABLEKS                       R4 R3 K1 ["size"]
       16 GETTABLEKS                       R4 R0 K2 ["maxTriangles"]
       18 SETTABLEKS                       R4 R3 K2 ["maxTriangles"]
       20 GETTABLEKS                       R5 R0 K13 ["output"]
       22 JUMPIFEQKS                       R5 K14 ["meshAndTexture"] ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 SETTABLEKS                       R4 R3 K3 ["generateTextures"]
       28 GETTABLEKS                       R4 R0 K4 ["parts"]
       30 SETTABLEKS                       R4 R3 K4 ["parts"]
       32 GETTABLEKS                       R4 R0 K15 ["referenceImageUrl"]
       34 SETTABLEKS                       R4 R3 K5 ["imageUrl"]
       36 GETTABLEKS                       R4 R0 K6 ["generationId"]
       38 SETTABLEKS                       R4 R3 K6 ["generationId"]
       40 SETTABLEKS                       R2 R3 K7 ["onStarted"]
       42 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+3]
        4 LOADB                            R2 0
        5 RETURN                           R2 1
        6 GETUPVAL                         R2 0
        7 LOADNIL                          R3
        8 SETTABLE                         R3 R2 R0
        9 GETTABLEKS                       R2 R1 K0 ["removedConnection"]
       11 NAMECALL                         R2 R2 K1 ["Disconnect"]
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K2 ["discard"]
       17 MOVE                             R3 R0
       18 CALL                             R2 1 0
       19 LOADB                            R2 1
       20 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["IsDescendantOf"]
        4 CALL                             R0 2 1
        5 JUMPIF                           R0 ; [+10]
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K1 ["isPublishing"]
        9 JUMPIF                           R0 ; [+6]
       10 GETUPVAL                         R1 3
       11 GETUPVAL                         R2 4
       12 GETTABLE                         R0 R1 R2
       13 GETUPVAL                         R1 2
       14 JUMPIFEQ                         R0 R1 ; [+2]
       16 RETURN                           R0 0
       17 GETUPVAL                         R0 5
       18 GETUPVAL                         R1 6
       19 GETTABLEKS                       R1 R1 K2 ["MaterializeFailed"]
       21 GETUPVAL                         R2 7
       22 GETUPVAL                         R3 8
       23 LOADK                            R5 K3 ["MeshGen"]
       24 LOADK                            R6 K4 ["PreviewRemoved"]
       25 NAMECALL                         R3 R3 K5 ["getText"]
       27 CALL                             R3 3 -1
       28 CALL                             R0 -1 0
       29 GETUPVAL                         R0 4
       30 GETUPVAL                         R2 3
       31 GETTABLE                         R1 R2 R0
       32 JUMPIFNOTEQKNIL                  R1 ; [+2]
       34 RETURN                           R0 0
       35 GETUPVAL                         R2 3
       36 LOADNIL                          R3
       37 SETTABLE                         R3 R2 R0
       38 GETTABLEKS                       R2 R1 K6 ["removedConnection"]
       40 NAMECALL                         R2 R2 K7 ["Disconnect"]
       42 CALL                             R2 1 0
       43 GETUPVAL                         R2 9
       44 GETTABLEKS                       R2 R2 K8 ["discard"]
       46 MOVE                             R3 R0
       47 CALL                             R2 1 0
       48 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R5
        1 DUPTABLE                         R6 K8 [{[1], ["prompt"], ["instance"], ["assetId"] = , ["isPublishing"] = False, ["removedConnection"]}]
        2 SETTABLEKS                       R2 R6 K0 ["model"]
        4 SETTABLEKS                       R3 R6 K1 ["prompt"]
        6 SETTABLEKS                       R4 R6 K2 ["instance"]
        8 GETTABLEKS                       R7 R4 K9 ["AncestryChanged"]
       10 NEWCLOSURE                       R9 P0
       11 CAPTURE                          VAL R4
       12 CAPTURE                          UPVAL U0
       13 CAPTURE                          REF R5
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R1
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U4
       21 NAMECALL                         R7 R7 K10 ["Connect"]
       23 CALL                             R7 2 1
       24 SETTABLEKS                       R7 R6 K7 ["removedConnection"]
       26 MOVE                             R5 R6
       27 GETUPVAL                         R6 1
       28 SETTABLE                         R5 R6 R0
       29 CLOSEUPVALS                      R5
       30 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["MeshGenStatusChanged"]
        4 LOADNIL                          R4
        5 DUPTABLE                         R5 K4 [{"requestId", "status", "errorMessage"}]
        6 SETTABLEKS                       R0 R5 K1 ["requestId"]
        8 GETUPVAL                         R6 2
        9 GETTABLEKS                       R6 R6 K5 ["PublishFailed"]
       11 SETTABLEKS                       R6 R5 K2 ["status"]
       13 GETUPVAL                         R6 3
       14 LOADK                            R8 K6 ["Common"]
       15 LOADK                            R9 K7 ["UnknownError"]
       16 NAMECALL                         R6 R6 K8 ["getText"]
       18 CALL                             R6 3 1
       19 SETTABLEKS                       R6 R5 K3 ["errorMessage"]
       21 NAMECALL                         R1 R1 K9 ["FireGuest"]
       23 CALL                             R1 4 0
       24 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isCurrent"]
        3 CALL                             R3 0 1
        4 JUMPIF                           R3 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 GETUPVAL                         R5 2
        8 GETTABLEKS                       R5 R5 K1 ["MeshGenStatusChanged"]
       10 LOADNIL                          R6
       11 DUPTABLE                         R7 K7 [{"requestId", "status", "generationId", "modelRbxmUrl", "errorMessage"}]
       12 GETUPVAL                         R8 3
       13 SETTABLEKS                       R8 R7 K2 ["requestId"]
       15 SETTABLEKS                       R0 R7 K3 ["status"]
       17 JUMPIFNOT                        R1 ; [+3]
       18 GETTABLEKS                       R8 R1 K4 ["generationId"]
       20 JUMP                             ; [+1]
       21 LOADNIL                          R8
       22 SETTABLEKS                       R8 R7 K4 ["generationId"]
       24 JUMPIFNOT                        R1 ; [+3]
       25 GETTABLEKS                       R8 R1 K5 ["modelRbxmUrl"]
       27 JUMP                             ; [+1]
       28 LOADNIL                          R8
       29 SETTABLEKS                       R8 R7 K5 ["modelRbxmUrl"]
       31 SETTABLEKS                       R2 R7 K6 ["errorMessage"]
       33 NAMECALL                         R3 R3 K8 ["FireGuest"]
       35 CALL                             R3 4 0
       36 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R1
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          VAL R0
        5 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isCurrent"]
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+19]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["MeshGenStatusChanged"]
        9 LOADNIL                          R4
       10 DUPTABLE                         R5 K5 [{"requestId", "status", "generationId"}]
       11 GETUPVAL                         R6 3
       12 SETTABLEKS                       R6 R5 K2 ["requestId"]
       14 GETUPVAL                         R6 4
       15 GETTABLEKS                       R6 R6 K6 ["Generating"]
       17 SETTABLEKS                       R6 R5 K3 ["status"]
       19 SETTABLEKS                       R0 R5 K4 ["generationId"]
       21 NAMECALL                         R1 R1 K7 ["FireGuest"]
       23 CALL                             R1 4 0
       24 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["requestId"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R2
        7 GETTABLEKS                       R4 R1 K1 ["box"]
        9 GETUPVAL                         R5 2
       10 MOVE                             R6 R0
       11 MOVE                             R7 R4
       12 NEWCLOSURE                       R8 P1
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U1
       16 CAPTURE                          VAL R2
       17 CAPTURE                          UPVAL U3
       18 CALL                             R5 3 1
       19 GETUPVAL                         R7 4
       20 GETTABLEKS                       R7 R7 K2 ["generateModelAsync"]
       22 MOVE                             R8 R5
       23 FASTPCALL                        pcall 2 ; [+2]
       24 GETIMPORT                        R6 K4 [pcall]
       26 CALL                             R6 2 2
       27 JUMPIF                           R6 ; [+12]
       28 MOVE                             R8 R3
       29 GETUPVAL                         R9 3
       30 GETTABLEKS                       R9 R9 K5 ["GenerationFailed"]
       32 LOADNIL                          R10
       33 FASTCALL1                        TOSTRING R7 ; [+3]
       34 MOVE                             R12 R7
       35 GETIMPORT                        R11 K7 [tostring]
       37 CALL                             R11 1 1
       38 CALL                             R8 3 0
       39 RETURN                           R0 0
       40 MOVE                             R8 R3
       41 GETUPVAL                         R9 3
       42 GETTABLEKS                       R9 R9 K8 ["Materializing"]
       44 MOVE                             R10 R7
       45 CALL                             R8 2 0
       46 GETUPVAL                         R9 4
       47 GETTABLEKS                       R9 R9 K9 ["insertPreviewAsync"]
       49 DUPTABLE                         R10 K14 [{"model", "name", "size", "cframe"}]
       50 SETTABLEKS                       R7 R10 K10 ["model"]
       52 GETTABLEKS                       R11 R0 K15 ["prompt"]
       54 SETTABLEKS                       R11 R10 K11 ["name"]
       56 GETTABLEKS                       R12 R5 K12 ["size"]
       58 LOADK                            R13 K16 [{0.1, 0.1, 0.1}]
       59 SUB                              R11 R12 R13
       60 SETTABLEKS                       R11 R10 K12 ["size"]
       62 JUMPIFNOT                        R4 ; [+6]
       63 GETTABLEKS                       R12 R4 K17 ["Parent"]
       65 JUMPIFNOT                        R12 ; [+3]
       66 GETTABLEKS                       R11 R4 K18 ["CFrame"]
       68 JUMP                             ; [+1]
       69 LOADNIL                          R11
       70 SETTABLEKS                       R11 R10 K13 ["cframe"]
       72 FASTPCALL                        pcall 2 ; [+2]
       73 GETIMPORT                        R8 K4 [pcall]
       75 CALL                             R8 2 2
       76 JUMPIF                           R8 ; [+12]
       77 MOVE                             R10 R3
       78 GETUPVAL                         R11 3
       79 GETTABLEKS                       R11 R11 K19 ["MaterializeFailed"]
       81 MOVE                             R12 R7
       82 FASTCALL1                        TOSTRING R9 ; [+3]
       83 MOVE                             R14 R9
       84 GETIMPORT                        R13 K7 [tostring]
       86 CALL                             R13 1 1
       87 CALL                             R10 3 0
       88 RETURN                           R0 0
       89 GETTABLEKS                       R10 R1 K20 ["isCurrent"]
       91 CALL                             R10 0 1
       92 JUMPIF                           R10 ; [+4]
       93 NAMECALL                         R10 R9 K21 ["Destroy"]
       95 CALL                             R10 1 0
       96 RETURN                           R0 0
       97 GETTABLEKS                       R10 R1 K22 ["keep"]
       99 MOVE                             R11 R9
      100 CALL                             R10 1 0
      101 GETUPVAL                         R10 5
      102 MOVE                             R11 R2
      103 MOVE                             R12 R3
      104 MOVE                             R13 R7
      105 GETTABLEKS                       R14 R0 K15 ["prompt"]
      107 MOVE                             R15 R9
      108 CALL                             R10 5 0
      109 MOVE                             R10 R3
      110 GETUPVAL                         R11 3
      111 GETTABLEKS                       R11 R11 K23 ["Materialized"]
      113 MOVE                             R12 R7
      114 CALL                             R10 2 0
      115 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["assetId"]
        3 JUMPIF                           R0 ; [+5]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["publishModelAsync"]
        7 GETUPVAL                         R1 2
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 0
       10 SETTABLEKS                       R0 R1 K0 ["assetId"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["insertAssetAsync"]
       15 DUPTABLE                         R2 K6 [{"assetId", "name", "generationId", "preview"}]
       16 SETTABLEKS                       R0 R2 K0 ["assetId"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K7 ["instance"]
       21 GETTABLEKS                       R3 R3 K8 ["Name"]
       23 SETTABLEKS                       R3 R2 K3 ["name"]
       25 GETUPVAL                         R3 2
       26 SETTABLEKS                       R3 R2 K4 ["generationId"]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K7 ["instance"]
       31 SETTABLEKS                       R3 R2 K5 ["preview"]
       33 CALL                             R1 1 -1
       34 RETURN                           R1 -1

PROTO_11:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+26]
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R5 2
        6 GETTABLEKS                       R5 R5 K0 ["MeshGenStatusChanged"]
        8 LOADNIL                          R6
        9 DUPTABLE                         R7 K4 [{"requestId", "status", "errorMessage"}]
       10 SETTABLEKS                       R0 R7 K1 ["requestId"]
       12 GETUPVAL                         R8 3
       13 GETTABLEKS                       R8 R8 K5 ["PublishFailed"]
       15 SETTABLEKS                       R8 R7 K2 ["status"]
       17 GETUPVAL                         R8 4
       18 LOADK                            R10 K6 ["Common"]
       19 LOADK                            R11 K7 ["UnknownError"]
       20 NAMECALL                         R8 R8 K8 ["getText"]
       22 CALL                             R8 3 1
       23 SETTABLEKS                       R8 R7 K3 ["errorMessage"]
       25 NAMECALL                         R3 R3 K9 ["FireGuest"]
       27 CALL                             R3 4 0
       28 RETURN                           R0 0
       29 NEWCLOSURE                       R3 P0
       30 CAPTURE                          VAL R1
       31 CAPTURE                          UPVAL U1
       32 CAPTURE                          UPVAL U2
       33 CAPTURE                          VAL R0
       34 GETTABLEKS                       R4 R2 K10 ["model"]
       36 GETTABLEKS                       R5 R4 K11 ["generationId"]
       38 MOVE                             R6 R3
       39 GETUPVAL                         R7 3
       40 GETTABLEKS                       R7 R7 K12 ["Publishing"]
       42 MOVE                             R8 R4
       43 CALL                             R6 2 0
       44 LOADB                            R6 1
       45 SETTABLEKS                       R6 R2 K13 ["isPublishing"]
       47 NEWCLOSURE                       R7 P1
       48 CAPTURE                          VAL R2
       49 CAPTURE                          UPVAL U5
       50 CAPTURE                          VAL R5
       51 FASTPCALL                        pcall 1 ; [+2]
       52 GETIMPORT                        R6 K15 [pcall]
       54 CALL                             R6 1 2
       55 LOADB                            R8 0
       56 SETTABLEKS                       R8 R2 K13 ["isPublishing"]
       58 JUMPIF                           R6 ; [+38]
       59 GETTABLEKS                       R8 R2 K16 ["instance"]
       61 GETUPVAL                         R10 6
       62 NAMECALL                         R8 R8 K17 ["IsDescendantOf"]
       64 CALL                             R8 2 1
       65 JUMPIF                           R8 ; [+31]
       66 MOVE                             R8 R3
       67 GETUPVAL                         R9 7
       68 GETTABLEKS                       R9 R9 K18 ["MaterializeFailed"]
       70 MOVE                             R10 R4
       71 GETUPVAL                         R11 4
       72 LOADK                            R13 K19 ["MeshGen"]
       73 LOADK                            R14 K20 ["PreviewRemoved"]
       74 NAMECALL                         R11 R11 K8 ["getText"]
       76 CALL                             R11 3 -1
       77 CALL                             R8 -1 0
       78 GETUPVAL                         R9 0
       79 GETTABLE                         R8 R9 R0
       80 JUMPIFNOTEQKNIL                  R8 ; [+2]
       82 RETURN                           R0 0
       83 GETUPVAL                         R9 0
       84 LOADNIL                          R10
       85 SETTABLE                         R10 R9 R0
       86 GETTABLEKS                       R9 R8 K21 ["removedConnection"]
       88 NAMECALL                         R9 R9 K22 ["Disconnect"]
       90 CALL                             R9 1 0
       91 GETUPVAL                         R9 8
       92 GETTABLEKS                       R9 R9 K23 ["discard"]
       94 MOVE                             R10 R0
       95 CALL                             R9 1 0
       96 RETURN                           R0 0
       97 JUMPIF                           R6 ; [+12]
       98 MOVE                             R8 R3
       99 GETUPVAL                         R9 3
      100 GETTABLEKS                       R9 R9 K5 ["PublishFailed"]
      102 MOVE                             R10 R4
      103 FASTCALL1                        TOSTRING R7 ; [+3]
      104 MOVE                             R12 R7
      105 GETIMPORT                        R11 K25 [tostring]
      107 CALL                             R11 1 1
      108 CALL                             R8 3 0
      109 RETURN                           R0 0
      110 GETUPVAL                         R8 0
      111 LOADNIL                          R9
      112 SETTABLE                         R9 R8 R0
      113 GETTABLEKS                       R8 R2 K21 ["removedConnection"]
      115 NAMECALL                         R8 R8 K22 ["Disconnect"]
      117 CALL                             R8 1 0
      118 GETTABLEKS                       R8 R1 K26 ["keep"]
      120 MOVE                             R9 R7
      121 CALL                             R8 1 0
      122 MOVE                             R8 R3
      123 GETUPVAL                         R9 3
      124 GETTABLEKS                       R9 R9 K27 ["Published"]
      126 MOVE                             R10 R4
      127 CALL                             R8 2 0
      128 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K0 ["start"]
        9 GETTABLEKS                       R4 R2 K1 ["requestId"]
       11 GETTABLEKS                       R5 R2 K2 ["sessionId"]
       13 NEWCLOSURE                       R6 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R2
       16 CALL                             R3 3 0
       17 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["suggestPartsAsync"]
        3 GETUPVAL                         R2 1
        4 FASTPCALL                        pcall 2 ; [+2]
        5 GETIMPORT                        R0 K2 [pcall]
        7 CALL                             R0 2 2
        8 GETUPVAL                         R2 2
        9 GETUPVAL                         R4 3
       10 GETTABLEKS                       R4 R4 K3 ["MeshGenPartsSuggested"]
       12 LOADNIL                          R5
       13 DUPTABLE                         R6 K8 [{"requestId", "ok", "names", "errorMessage"}]
       14 GETUPVAL                         R7 4
       15 SETTABLEKS                       R7 R6 K4 ["requestId"]
       17 SETTABLEKS                       R0 R6 K5 ["ok"]
       19 JUMPIFNOT                        R0 ; [+5]
       20 MOVE                             R7 R1
       21 JUMPIF                           R7 ; [+4]
       22 NEWTABLE                         R7 0 0
       24 JUMP                             ; [+1]
       25 LOADNIL                          R7
       26 SETTABLEKS                       R7 R6 K6 ["names"]
       28 JUMPIFNOT                        R0 ; [+2]
       29 LOADNIL                          R7
       30 JUMP                             ; [+5]
       31 FASTCALL1                        TOSTRING R1 ; [+3]
       32 MOVE                             R8 R1
       33 GETIMPORT                        R7 K10 [tostring]
       35 CALL                             R7 1 1
       36 SETTABLEKS                       R7 R6 K7 ["errorMessage"]
       38 NAMECALL                         R2 R2 K11 ["FireGuest"]
       40 CALL                             R2 4 0
       41 RETURN                           R0 0

PROTO_15:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+17]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+9]
       15 GETTABLEKS                       R3 R1 K5 ["prompt"]
       17 FASTCALL1                        TYPEOF R3 ; [+2]
       18 GETIMPORT                        R2 K1 [typeof]
       20 CALL                             R2 1 1
       21 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       23 RETURN                           R0 0
       24 GETTABLEKS                       R2 R1 K3 ["requestId"]
       26 GETTABLEKS                       R3 R1 K5 ["prompt"]
       28 GETIMPORT                        R4 K8 [task.spawn]
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          VAL R3
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R2
       36 CALL                             R4 1 0
       37 RETURN                           R0 0

PROTO_16:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+38]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+30]
       15 GETTABLEKS                       R3 R1 K3 ["requestId"]
       17 GETUPVAL                         R5 0
       18 GETTABLE                         R4 R5 R3
       19 JUMPIFNOTEQKNIL                  R4 ; [+3]
       21 LOADB                            R2 0
       22 JUMP                             ; [+14]
       23 GETUPVAL                         R5 0
       24 LOADNIL                          R6
       25 SETTABLE                         R6 R5 R3
       26 GETTABLEKS                       R5 R4 K5 ["removedConnection"]
       28 NAMECALL                         R5 R5 K6 ["Disconnect"]
       30 CALL                             R5 1 0
       31 GETUPVAL                         R5 1
       32 GETTABLEKS                       R5 R5 K7 ["discard"]
       34 MOVE                             R6 R3
       35 CALL                             R5 1 0
       36 LOADB                            R2 1
       37 JUMPIF                           R2 ; [+6]
       38 GETUPVAL                         R2 1
       39 GETTABLEKS                       R2 R2 K8 ["stop"]
       41 GETTABLEKS                       R3 R1 K3 ["requestId"]
       43 CALL                             R2 1 0
       44 RETURN                           R0 0

PROTO_17:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+29]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+21]
       15 GETTABLEKS                       R2 R1 K3 ["requestId"]
       17 GETUPVAL                         R4 0
       18 GETTABLE                         R3 R4 R2
       19 JUMPIFNOTEQKNIL                  R3 ; [+2]
       21 RETURN                           R0 0
       22 GETUPVAL                         R4 0
       23 LOADNIL                          R5
       24 SETTABLE                         R5 R4 R2
       25 GETTABLEKS                       R4 R3 K5 ["removedConnection"]
       27 NAMECALL                         R4 R4 K6 ["Disconnect"]
       29 CALL                             R4 1 0
       30 GETUPVAL                         R4 1
       31 GETTABLEKS                       R4 R4 K7 ["discard"]
       33 MOVE                             R5 R2
       34 CALL                             R4 1 0
       35 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_19:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+48]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+40]
       15 GETTABLEKS                       R2 R1 K3 ["requestId"]
       17 GETUPVAL                         R4 0
       18 GETTABLE                         R3 R4 R2
       19 JUMPIFNOTEQKNIL                  R3 ; [+26]
       21 GETUPVAL                         R3 1
       22 GETUPVAL                         R5 2
       23 GETTABLEKS                       R5 R5 K5 ["MeshGenStatusChanged"]
       25 LOADNIL                          R6
       26 DUPTABLE                         R7 K8 [{"requestId", "status", "errorMessage"}]
       27 SETTABLEKS                       R2 R7 K3 ["requestId"]
       29 GETUPVAL                         R8 3
       30 GETTABLEKS                       R8 R8 K9 ["PublishFailed"]
       32 SETTABLEKS                       R8 R7 K6 ["status"]
       34 GETUPVAL                         R8 4
       35 LOADK                            R10 K10 ["Common"]
       36 LOADK                            R11 K11 ["UnknownError"]
       37 NAMECALL                         R8 R8 K12 ["getText"]
       39 CALL                             R8 3 1
       40 SETTABLEKS                       R8 R7 K7 ["errorMessage"]
       42 NAMECALL                         R3 R3 K13 ["FireGuest"]
       44 CALL                             R3 4 0
       45 RETURN                           R0 0
       46 GETUPVAL                         R3 5
       47 GETTABLEKS                       R3 R3 K14 ["resume"]
       49 MOVE                             R4 R2
       50 NEWCLOSURE                       R5 P0
       51 CAPTURE                          UPVAL U6
       52 CAPTURE                          VAL R2
       53 CALL                             R3 2 0
       54 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R6 0
        5 GETTABLE                         R5 R6 R3
        6 JUMPIFNOTEQKNIL                  R5 ; [+2]
        8 JUMP                             ; [+13]
        9 GETUPVAL                         R6 0
       10 LOADNIL                          R7
       11 SETTABLE                         R7 R6 R3
       12 GETTABLEKS                       R6 R5 K0 ["removedConnection"]
       14 NAMECALL                         R6 R6 K1 ["Disconnect"]
       16 CALL                             R6 1 0
       17 GETUPVAL                         R6 1
       18 GETTABLEKS                       R6 R6 K2 ["discard"]
       20 MOVE                             R7 R3
       21 CALL                             R6 1 0
       22 FORGLOOP                         R0 1 ; [-19]
       24 GETUPVAL                         R0 1
       25 GETTABLEKS                       R0 R0 K3 ["destroy"]
       27 CALL                             R0 0 0
       28 GETUPVAL                         R0 2
       29 JUMPIFNOT                        R0 ; [+2]
       30 GETUPVAL                         R0 2
       31 CALL                             R0 0 0
       32 GETUPVAL                         R0 3
       33 JUMPIFNOT                        R0 ; [+2]
       34 GETUPVAL                         R0 3
       35 CALL                             R0 0 0
       36 GETUPVAL                         R0 4
       37 JUMPIFNOT                        R0 ; [+2]
       38 GETUPVAL                         R0 4
       39 CALL                             R0 0 0
       40 GETUPVAL                         R0 5
       41 JUMPIFNOT                        R0 ; [+2]
       42 GETUPVAL                         R0 5
       43 CALL                             R0 0 0
       44 GETUPVAL                         R0 6
       45 JUMPIFNOT                        R0 ; [+2]
       46 GETUPVAL                         R0 6
       47 CALL                             R0 0 0
       48 RETURN                           R0 0

PROTO_21:
        0 GETTABLEKS                       R3 R1 K0 ["destroyLeftoverPreviews"]
        2 CALL                             R3 0 0
        3 GETUPVAL                         R3 0
        4 CALL                             R3 0 1
        5 GETUPVAL                         R4 1
        6 MOVE                             R5 R2
        7 CALL                             R4 1 1
        8 NEWTABLE                         R5 0 0
       10 NEWCLOSURE                       R6 P0
       11 CAPTURE                          VAL R5
       12 CAPTURE                          VAL R4
       13 NEWCLOSURE                       R7 P1
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R5
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          VAL R3
       18 CAPTURE                          VAL R4
       19 NEWCLOSURE                       R8 P2
       20 CAPTURE                          VAL R0
       21 CAPTURE                          UPVAL U4
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          VAL R3
       24 NEWCLOSURE                       R9 P3
       25 CAPTURE                          VAL R0
       26 CAPTURE                          UPVAL U4
       27 NEWCLOSURE                       R10 P4
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          UPVAL U6
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R7
       34 NEWCLOSURE                       R11 P5
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R0
       37 CAPTURE                          UPVAL U4
       38 CAPTURE                          UPVAL U5
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R1
       41 CAPTURE                          UPVAL U2
       42 CAPTURE                          UPVAL U3
       43 CAPTURE                          VAL R4
       44 GETUPVAL                         R14 4
       45 GETTABLEKS                       R14 R14 K1 ["MeshGenGenerate"]
       47 NEWCLOSURE                       R15 P6
       48 CAPTURE                          UPVAL U7
       49 CAPTURE                          VAL R4
       50 CAPTURE                          VAL R10
       51 NAMECALL                         R12 R0 K2 ["OnHostEvent"]
       53 CALL                             R12 3 2
       54 GETUPVAL                         R16 4
       55 GETTABLEKS                       R16 R16 K3 ["MeshGenSuggestParts"]
       57 NEWCLOSURE                       R17 P7
       58 CAPTURE                          VAL R1
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U4
       61 NAMECALL                         R14 R0 K2 ["OnHostEvent"]
       63 CALL                             R14 3 2
       64 GETUPVAL                         R18 4
       65 GETTABLEKS                       R18 R18 K4 ["MeshGenCancel"]
       67 NEWCLOSURE                       R19 P8
       68 CAPTURE                          VAL R5
       69 CAPTURE                          VAL R4
       70 NAMECALL                         R16 R0 K2 ["OnHostEvent"]
       72 CALL                             R16 3 2
       73 GETUPVAL                         R20 4
       74 GETTABLEKS                       R20 R20 K5 ["MeshGenRevert"]
       76 NEWCLOSURE                       R21 P9
       77 CAPTURE                          VAL R5
       78 CAPTURE                          VAL R4
       79 NAMECALL                         R18 R0 K2 ["OnHostEvent"]
       81 CALL                             R18 3 2
       82 GETUPVAL                         R22 4
       83 GETTABLEKS                       R22 R22 K6 ["MeshGenAccept"]
       85 NEWCLOSURE                       R23 P10
       86 CAPTURE                          VAL R5
       87 CAPTURE                          VAL R0
       88 CAPTURE                          UPVAL U4
       89 CAPTURE                          UPVAL U5
       90 CAPTURE                          VAL R3
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R11
       93 NAMECALL                         R20 R0 K2 ["OnHostEvent"]
       95 CALL                             R20 3 2
       96 NEWCLOSURE                       R22 P11
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R13
      100 CAPTURE                          VAL R15
      101 CAPTURE                          VAL R17
      102 CAPTURE                          VAL R19
      103 CAPTURE                          VAL R21
      104 DUPTABLE                         R23 K8 [{"destroy"}]
      105 SETTABLEKS                       R22 R23 K7 ["destroy"]
      107 RETURN                           R23 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Workspace"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["DMNetworking"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Gen3dCore"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Networking"]
       33 GETTABLEKS                       R5 R5 K15 ["Events"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K13 ["Src"]
       40 GETTABLEKS                       R6 R6 K16 ["Util"]
       42 GETTABLEKS                       R6 R6 K17 ["MeshGenViewModel"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K13 ["Src"]
       49 GETTABLEKS                       R7 R7 K18 ["Host"]
       51 GETTABLEKS                       R7 R7 K19 ["createBoxRuns"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K13 ["Src"]
       58 GETTABLEKS                       R8 R8 K16 ["Util"]
       60 GETTABLEKS                       R8 R8 K20 ["createLocalization"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R1 K13 ["Src"]
       67 GETTABLEKS                       R9 R9 K18 ["Host"]
       69 GETTABLEKS                       R9 R9 K21 ["Services"]
       71 GETTABLEKS                       R9 R9 K22 ["createMeshGenerationServices"]
       73 CALL                             R8 1 1
       74 GETTABLEKS                       R9 R3 K23 ["Gen3dTypes"]
       76 GETTABLEKS                       R9 R9 K24 ["Enums"]
       78 GETTABLEKS                       R9 R9 K25 ["PreviewState"]
       80 GETTABLEKS                       R10 R5 K26 ["PublishState"]
       82 DUPCLOSURE                       R11 K27 [PROTO_0]
       83 CAPTURE                          VAL R5
       84 DUPCLOSURE                       R12 K28 [PROTO_1]
       85 CAPTURE                          VAL R3
       86 DUPCLOSURE                       R13 K29 [PROTO_21]
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R6
       89 CAPTURE                          VAL R0
       90 CAPTURE                          VAL R9
       91 CAPTURE                          VAL R4
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R11
       95 RETURN                           R13 1
