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
       51 DUPTABLE                         R4 K13 [{"requestId", "sessionId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl"}]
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
       89 JUMPIFEQKS                       R3 K14 [""] ; [+3]
       91 MOVE                             R5 R3
       92 JUMP                             ; [+1]
       93 LOADNIL                          R5
       94 SETTABLEKS                       R5 R4 K11 ["referenceImageUrl"]
       96 RETURN                           R4 1

PROTO_1:
        0 DUPTABLE                         R2 K6 [{"textPrompt", "size", "maxTriangles", "generateTextures", "parts", "imageUrl"}]
        1 GETTABLEKS                       R3 R0 K7 ["prompt"]
        3 SETTABLEKS                       R3 R2 K0 ["textPrompt"]
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R3 R1 K8 ["Size"]
        8 JUMP                             ; [+5]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K9 ["MeshGenConstants"]
       12 GETTABLEKS                       R3 R3 K10 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       14 SETTABLEKS                       R3 R2 K1 ["size"]
       16 GETTABLEKS                       R3 R0 K2 ["maxTriangles"]
       18 SETTABLEKS                       R3 R2 K2 ["maxTriangles"]
       20 GETTABLEKS                       R4 R0 K11 ["output"]
       22 JUMPIFEQKS                       R4 K12 ["meshAndTexture"] ; [+2]
       24 LOADB                            R3 0 +1
       25 LOADB                            R3 1
       26 SETTABLEKS                       R3 R2 K3 ["generateTextures"]
       28 GETTABLEKS                       R3 R0 K4 ["parts"]
       30 SETTABLEKS                       R3 R2 K4 ["parts"]
       32 GETTABLEKS                       R3 R0 K13 ["referenceImageUrl"]
       34 SETTABLEKS                       R3 R2 K5 ["imageUrl"]
       36 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isCurrent"]
        3 CALL                             R3 0 1
        4 JUMPIF                           R3 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 GETUPVAL                         R5 2
        8 GETTABLEKS                       R5 R5 K1 ["MeshGenStatusChanged"]
       10 LOADNIL                          R6
       11 DUPTABLE                         R7 K6 [{"requestId", "status", "generationId", "errorMessage"}]
       12 GETUPVAL                         R8 3
       13 SETTABLEKS                       R8 R7 K2 ["requestId"]
       15 SETTABLEKS                       R0 R7 K3 ["status"]
       17 SETTABLEKS                       R1 R7 K4 ["generationId"]
       19 SETTABLEKS                       R2 R7 K5 ["errorMessage"]
       21 NAMECALL                         R3 R3 K7 ["FireGuest"]
       23 CALL                             R3 4 0
       24 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["publishModelAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["keep"]
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K2 ["insertAssetAsync"]
       11 DUPTABLE                         R3 K7 [{"assetId", "name", "generationId", "cframe"}]
       12 SETTABLEKS                       R0 R3 K3 ["assetId"]
       14 GETUPVAL                         R4 3
       15 GETTABLEKS                       R4 R4 K8 ["prompt"]
       17 SETTABLEKS                       R4 R3 K4 ["name"]
       19 GETUPVAL                         R4 1
       20 SETTABLEKS                       R4 R3 K5 ["generationId"]
       22 GETUPVAL                         R5 4
       23 JUMPIFNOT                        R5 ; [+8]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K9 ["Parent"]
       27 JUMPIFNOT                        R5 ; [+4]
       28 GETUPVAL                         R4 4
       29 GETTABLEKS                       R4 R4 K10 ["CFrame"]
       31 JUMP                             ; [+1]
       32 LOADNIL                          R4
       33 SETTABLEKS                       R4 R3 K6 ["cframe"]
       35 CALL                             R2 1 -1
       36 CALL                             R1 -1 0
       37 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["requestId"]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R2
        7 GETTABLEKS                       R4 R1 K1 ["box"]
        9 GETUPVAL                         R6 2
       10 GETTABLEKS                       R6 R6 K2 ["generateModelAsync"]
       12 DUPTABLE                         R7 K9 [{"textPrompt", "size", "maxTriangles", "generateTextures", "parts", "imageUrl"}]
       13 GETTABLEKS                       R8 R0 K10 ["prompt"]
       15 SETTABLEKS                       R8 R7 K3 ["textPrompt"]
       17 JUMPIFNOT                        R4 ; [+3]
       18 GETTABLEKS                       R8 R4 K11 ["Size"]
       20 JUMP                             ; [+5]
       21 GETUPVAL                         R8 3
       22 GETTABLEKS                       R8 R8 K12 ["MeshGenConstants"]
       24 GETTABLEKS                       R8 R8 K13 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       26 SETTABLEKS                       R8 R7 K4 ["size"]
       28 GETTABLEKS                       R8 R0 K5 ["maxTriangles"]
       30 SETTABLEKS                       R8 R7 K5 ["maxTriangles"]
       32 GETTABLEKS                       R9 R0 K14 ["output"]
       34 JUMPIFEQKS                       R9 K15 ["meshAndTexture"] ; [+2]
       36 LOADB                            R8 0 +1
       37 LOADB                            R8 1
       38 SETTABLEKS                       R8 R7 K6 ["generateTextures"]
       40 GETTABLEKS                       R8 R0 K7 ["parts"]
       42 SETTABLEKS                       R8 R7 K7 ["parts"]
       44 GETTABLEKS                       R8 R0 K16 ["referenceImageUrl"]
       46 SETTABLEKS                       R8 R7 K8 ["imageUrl"]
       48 FASTPCALL                        pcall 2 ; [+2]
       49 GETIMPORT                        R5 K18 [pcall]
       51 CALL                             R5 2 2
       52 JUMPIF                           R5 ; [+29]
       53 GETUPVAL                         R7 4
       54 GETTABLEKS                       R7 R7 K19 ["GenerationFailed"]
       56 FASTCALL1                        TOSTRING R6 ; [+3]
       57 MOVE                             R9 R6
       58 GETIMPORT                        R8 K21 [tostring]
       60 CALL                             R8 1 1
       61 GETTABLEKS                       R9 R1 K22 ["isCurrent"]
       63 CALL                             R9 0 1
       64 JUMPIF                           R9 ; [+1]
       65 RETURN                           R0 0
       66 GETUPVAL                         R9 0
       67 GETUPVAL                         R11 1
       68 GETTABLEKS                       R11 R11 K23 ["MeshGenStatusChanged"]
       70 LOADNIL                          R12
       71 DUPTABLE                         R13 K28 [{[1], ["status"], ["generationId"] = , ["errorMessage"]}]
       72 SETTABLEKS                       R2 R13 K0 ["requestId"]
       74 SETTABLEKS                       R7 R13 K24 ["status"]
       76 SETTABLEKS                       R8 R13 K27 ["errorMessage"]
       78 NAMECALL                         R9 R9 K29 ["FireGuest"]
       80 CALL                             R9 4 0
       81 RETURN                           R0 0
       82 GETUPVAL                         R7 4
       83 GETTABLEKS                       R7 R7 K30 ["Materializing"]
       85 GETTABLEKS                       R8 R1 K22 ["isCurrent"]
       87 CALL                             R8 0 1
       88 JUMPIF                           R8 ; [+1]
       89 JUMP                             ; [+15]
       90 GETUPVAL                         R8 0
       91 GETUPVAL                         R10 1
       92 GETTABLEKS                       R10 R10 K23 ["MeshGenStatusChanged"]
       94 LOADNIL                          R11
       95 DUPTABLE                         R12 K31 [{[1], ["status"], ["generationId"], ["errorMessage"] = }]
       96 SETTABLEKS                       R2 R12 K0 ["requestId"]
       98 SETTABLEKS                       R7 R12 K24 ["status"]
      100 SETTABLEKS                       R6 R12 K25 ["generationId"]
      102 NAMECALL                         R8 R8 K29 ["FireGuest"]
      104 CALL                             R8 4 0
      105 NEWCLOSURE                       R8 P1
      106 CAPTURE                          UPVAL U2
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R1
      109 CAPTURE                          VAL R0
      110 CAPTURE                          VAL R4
      111 FASTPCALL                        pcall 1 ; [+2]
      112 GETIMPORT                        R7 K18 [pcall]
      114 CALL                             R7 1 2
      115 JUMPIFNOT                        R7 ; [+24]
      116 GETUPVAL                         R9 4
      117 GETTABLEKS                       R9 R9 K32 ["Materialized"]
      119 GETTABLEKS                       R10 R1 K22 ["isCurrent"]
      121 CALL                             R10 0 1
      122 JUMPIF                           R10 ; [+1]
      123 RETURN                           R0 0
      124 GETUPVAL                         R10 0
      125 GETUPVAL                         R12 1
      126 GETTABLEKS                       R12 R12 K23 ["MeshGenStatusChanged"]
      128 LOADNIL                          R13
      129 DUPTABLE                         R14 K31 [{[1], ["status"], ["generationId"], ["errorMessage"] = }]
      130 SETTABLEKS                       R2 R14 K0 ["requestId"]
      132 SETTABLEKS                       R9 R14 K24 ["status"]
      134 SETTABLEKS                       R6 R14 K25 ["generationId"]
      136 NAMECALL                         R10 R10 K29 ["FireGuest"]
      138 CALL                             R10 4 0
      139 RETURN                           R0 0
      140 GETUPVAL                         R9 4
      141 GETTABLEKS                       R9 R9 K33 ["MaterializeFailed"]
      143 FASTCALL1                        TOSTRING R8 ; [+3]
      144 MOVE                             R11 R8
      145 GETIMPORT                        R10 K21 [tostring]
      147 CALL                             R10 1 1
      148 GETTABLEKS                       R11 R1 K22 ["isCurrent"]
      150 CALL                             R11 0 1
      151 JUMPIF                           R11 ; [+1]
      152 RETURN                           R0 0
      153 GETUPVAL                         R11 0
      154 GETUPVAL                         R13 1
      155 GETTABLEKS                       R13 R13 K23 ["MeshGenStatusChanged"]
      157 LOADNIL                          R14
      158 DUPTABLE                         R15 K34 [{"requestId", "status", "generationId", "errorMessage"}]
      159 SETTABLEKS                       R2 R15 K0 ["requestId"]
      161 SETTABLEKS                       R9 R15 K24 ["status"]
      163 SETTABLEKS                       R6 R15 K25 ["generationId"]
      165 SETTABLEKS                       R10 R15 K27 ["errorMessage"]
      167 NAMECALL                         R11 R11 K29 ["FireGuest"]
      169 CALL                             R11 4 0
      170 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 0
        4 RETURN                           R0 0

PROTO_6:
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

PROTO_7:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+15]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+7]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K5 ["stop"]
       18 GETTABLEKS                       R3 R1 K3 ["requestId"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_8:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+15]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+7]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K5 ["revert"]
       18 GETTABLEKS                       R3 R1 K3 ["requestId"]
       20 CALL                             R2 1 0
       21 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroy"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 0
        8 GETUPVAL                         R0 2
        9 JUMPIFNOT                        R0 ; [+2]
       10 GETUPVAL                         R0 2
       11 CALL                             R0 0 0
       12 GETUPVAL                         R0 3
       13 JUMPIFNOT                        R0 ; [+2]
       14 GETUPVAL                         R0 3
       15 CALL                             R0 0 0
       16 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R2
        2 LOADK                            R5 K0 ["Revert AI Generated Mesh"]
        3 CALL                             R3 2 1
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          VAL R1
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 GETUPVAL                         R7 1
       11 GETTABLEKS                       R7 R7 K1 ["MeshGenGenerate"]
       13 NEWCLOSURE                       R8 P1
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          VAL R3
       16 CAPTURE                          VAL R4
       17 NAMECALL                         R5 R0 K2 ["OnHostEvent"]
       19 CALL                             R5 3 2
       20 GETUPVAL                         R9 1
       21 GETTABLEKS                       R9 R9 K3 ["MeshGenCancel"]
       23 NEWCLOSURE                       R10 P2
       24 CAPTURE                          VAL R3
       25 NAMECALL                         R7 R0 K2 ["OnHostEvent"]
       27 CALL                             R7 3 2
       28 GETUPVAL                         R11 1
       29 GETTABLEKS                       R11 R11 K4 ["MeshGenRevert"]
       31 NEWCLOSURE                       R12 P3
       32 CAPTURE                          VAL R3
       33 NAMECALL                         R9 R0 K2 ["OnHostEvent"]
       35 CALL                             R9 3 2
       36 NEWCLOSURE                       R11 P4
       37 CAPTURE                          VAL R3
       38 CAPTURE                          VAL R6
       39 CAPTURE                          VAL R8
       40 CAPTURE                          VAL R10
       41 DUPTABLE                         R12 K6 [{"destroy"}]
       42 SETTABLEKS                       R11 R12 K5 ["destroy"]
       44 RETURN                           R12 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["DMNetworking"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Gen3dCore"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Networking"]
       27 GETTABLEKS                       R4 R4 K11 ["Events"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K12 ["Util"]
       36 GETTABLEKS                       R5 R5 K13 ["MeshGenViewModel"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Src"]
       43 GETTABLEKS                       R6 R6 K14 ["Host"]
       45 GETTABLEKS                       R6 R6 K15 ["createBoxRuns"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K9 ["Src"]
       52 GETTABLEKS                       R7 R7 K14 ["Host"]
       54 GETTABLEKS                       R7 R7 K16 ["Services"]
       56 GETTABLEKS                       R7 R7 K17 ["createMeshGenerationServices"]
       58 CALL                             R6 1 1
       59 GETTABLEKS                       R7 R2 K18 ["Gen3dTypes"]
       61 GETTABLEKS                       R7 R7 K19 ["Enums"]
       63 GETTABLEKS                       R7 R7 K20 ["PreviewState"]
       65 DUPCLOSURE                       R8 K21 [PROTO_0]
       66 CAPTURE                          VAL R4
       67 DUPCLOSURE                       R9 K22 [PROTO_1]
       68 CAPTURE                          VAL R2
       69 DUPCLOSURE                       R10 K23 [PROTO_10]
       70 CAPTURE                          VAL R5
       71 CAPTURE                          VAL R3
       72 CAPTURE                          VAL R2
       73 CAPTURE                          VAL R7
       74 CAPTURE                          VAL R8
       75 RETURN                           R10 1
