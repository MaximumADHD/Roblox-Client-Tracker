PROTO_0:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 LENGTH                           R1 R0
       10 JUMPIFNOTEQKN                    R1 K3 [0] ; [+3]
       12 LOADNIL                          R1
       13 RETURN                           R1 1
       14 GETIMPORT                        R1 K5 [table.create]
       16 LENGTH                           R2 R0
       17 CALL                             R1 1 1
       18 MOVE                             R2 R0
       19 LOADNIL                          R3
       20 LOADNIL                          R4
       21 FORGPREP                         R2
       22 FASTCALL1                        TYPEOF R6 ; [+3]
       23 MOVE                             R8 R6
       24 GETIMPORT                        R7 K1 [typeof]
       26 CALL                             R7 1 1
       27 JUMPIFEQKS                       R7 K6 ["string"] ; [+3]
       29 LOADNIL                          R7
       30 RETURN                           R7 1
       31 SETTABLE                         R6 R1 R5
       32 FORGLOOP                         R2 2 ; [-11]
       34 RETURN                           R1 1

PROTO_1:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFEQKS                       R1 K2 ["table"] ; [+3]
        7 LOADNIL                          R1
        8 RETURN                           R1 1
        9 GETTABLEKS                       R1 R0 K3 ["type"]
       11 JUMPIFNOTEQKS                    R1 K4 ["auto"] ; [+3]
       13 DUPTABLE                         R1 K5 [{["type"] = "auto"}]
       14 RETURN                           R1 1
       15 GETTABLEKS                       R1 R0 K3 ["type"]
       17 JUMPIFNOTEQKS                    R1 K6 ["one"] ; [+3]
       19 DUPTABLE                         R1 K7 [{["type"] = "one"}]
       20 RETURN                           R1 1
       21 GETTABLEKS                       R1 R0 K3 ["type"]
       23 JUMPIFNOTEQKS                    R1 K8 ["number"] ; [+26]
       25 GETTABLEKS                       R1 R0 K9 ["count"]
       27 FASTCALL1                        TYPEOF R1 ; [+3]
       28 MOVE                             R3 R1
       29 GETIMPORT                        R2 K1 [typeof]
       31 CALL                             R2 1 1
       32 JUMPIFNOTEQKS                    R2 K8 ["number"] ; [+11]
       34 LOADN                            R2 2
       35 JUMPIFLT                         R1 R2 ; [+8]
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K10 ["MeshGenConstants"]
       40 GETTABLEKS                       R2 R2 K11 ["MAX_PARTS"]
       42 JUMPIFNOTLT                      R2 R1 ; [+3]
       44 LOADNIL                          R2
       45 RETURN                           R2 1
       46 DUPTABLE                         R2 K12 [{["type"] = "number", ["count"]}]
       47 SETTABLEKS                       R1 R2 K9 ["count"]
       49 RETURN                           R2 1
       50 GETTABLEKS                       R1 R0 K3 ["type"]
       52 JUMPIFNOTEQKS                    R1 K13 ["custom"] ; [+12]
       54 GETUPVAL                         R1 1
       55 GETTABLEKS                       R2 R0 K14 ["names"]
       57 CALL                             R1 1 1
       58 JUMPIFNOT                        R1 ; [+4]
       59 DUPTABLE                         R2 K15 [{["type"] = "custom", ["names"]}]
       60 SETTABLEKS                       R1 R2 K14 ["names"]
       62 RETURN                           R2 1
       63 LOADNIL                          R2
       64 RETURN                           R2 1
       65 LOADNIL                          R1
       66 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [typeof]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["number"] ; [+18]
        7 MODK                             R1 R0 K3 [1]
        8 JUMPIFNOTEQKN                    R1 K4 [0] ; [+15]
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["MeshGenConstants"]
       13 GETTABLEKS                       R1 R1 K6 ["MAX_TRIANGLES_LOWER_BOUND"]
       15 JUMPIFLT                         R0 R1 ; [+8]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K5 ["MeshGenConstants"]
       20 GETTABLEKS                       R1 R1 K7 ["MAX_TRIANGLES_UPPER_BOUND"]
       22 JUMPIFNOTLT                      R1 R0 ; [+3]
       24 LOADNIL                          R1
       25 RETURN                           R1 1
       26 RETURN                           R0 1

PROTO_3:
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
       34 GETTABLEKS                       R2 R0 K7 ["parts"]
       36 CALL                             R1 1 1
       37 GETTABLEKS                       R3 R0 K8 ["maxTriangles"]
       39 FASTCALL1                        TYPEOF R3 ; [+3]
       40 MOVE                             R5 R3
       41 GETIMPORT                        R4 K1 [typeof]
       43 CALL                             R4 1 1
       44 JUMPIFNOTEQKS                    R4 K9 ["number"] ; [+18]
       46 MODK                             R4 R3 K10 [1]
       47 JUMPIFNOTEQKN                    R4 K11 [0] ; [+15]
       49 GETUPVAL                         R4 1
       50 GETTABLEKS                       R4 R4 K12 ["MeshGenConstants"]
       52 GETTABLEKS                       R4 R4 K13 ["MAX_TRIANGLES_LOWER_BOUND"]
       54 JUMPIFLT                         R3 R4 ; [+8]
       56 GETUPVAL                         R4 1
       57 GETTABLEKS                       R4 R4 K12 ["MeshGenConstants"]
       59 GETTABLEKS                       R4 R4 K14 ["MAX_TRIANGLES_UPPER_BOUND"]
       61 JUMPIFNOTLT                      R4 R3 ; [+3]
       63 LOADNIL                          R2
       64 JUMP                             ; [+1]
       65 MOVE                             R2 R3
       66 JUMPIFNOT                        R1 ; [+1]
       67 JUMPIF                           R2 ; [+2]
       68 LOADNIL                          R3
       69 RETURN                           R3 1
       70 GETTABLEKS                       R3 R0 K15 ["referenceImageUrl"]
       72 DUPTABLE                         R4 K16 [{"requestId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl"}]
       73 GETTABLEKS                       R5 R0 K3 ["requestId"]
       75 SETTABLEKS                       R5 R4 K3 ["requestId"]
       77 GETTABLEKS                       R5 R0 K5 ["prompt"]
       79 SETTABLEKS                       R5 R4 K5 ["prompt"]
       81 GETTABLEKS                       R5 R0 K6 ["output"]
       83 SETTABLEKS                       R5 R4 K6 ["output"]
       85 SETTABLEKS                       R1 R4 K7 ["parts"]
       87 SETTABLEKS                       R2 R4 K8 ["maxTriangles"]
       89 FASTCALL1                        TYPEOF R3 ; [+3]
       90 MOVE                             R7 R3
       91 GETIMPORT                        R6 K1 [typeof]
       93 CALL                             R6 1 1
       94 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+5]
       96 JUMPIFEQKS                       R3 K17 [""] ; [+3]
       98 MOVE                             R5 R3
       99 JUMP                             ; [+1]
      100 LOADNIL                          R5
      101 SETTABLEKS                       R5 R4 K15 ["referenceImageUrl"]
      103 RETURN                           R4 1

PROTO_4:
        0 DUPTABLE                         R1 K6 [{"textPrompt", "size", "maxTriangles", "generateTextures", "parts", "imageUrl"}]
        1 GETTABLEKS                       R2 R0 K7 ["prompt"]
        3 SETTABLEKS                       R2 R1 K0 ["textPrompt"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K8 ["MeshGenConstants"]
        8 GETTABLEKS                       R2 R2 K9 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       10 SETTABLEKS                       R2 R1 K1 ["size"]
       12 GETTABLEKS                       R2 R0 K2 ["maxTriangles"]
       14 SETTABLEKS                       R2 R1 K2 ["maxTriangles"]
       16 GETTABLEKS                       R3 R0 K10 ["output"]
       18 JUMPIFEQKS                       R3 K11 ["meshAndTexture"] ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 SETTABLEKS                       R2 R1 K3 ["generateTextures"]
       24 GETTABLEKS                       R2 R0 K4 ["parts"]
       26 SETTABLEKS                       R2 R1 K4 ["parts"]
       28 GETTABLEKS                       R2 R0 K12 ["referenceImageUrl"]
       30 SETTABLEKS                       R2 R1 K5 ["imageUrl"]
       32 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETUPVAL                         R1 1
        3 LOADNIL                          R1
        4 SETUPVAL                         R1 0
        5 JUMPIFNOT                        R0 ; [+10]
        6 GETIMPORT                        R1 K2 [coroutine.status]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 JUMPIFEQKS                       R1 K3 ["dead"] ; [+5]
       12 GETIMPORT                        R1 K6 [task.cancel]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 JUMPIFEQ                         R3 R4 ; [+2]
        4 RETURN                           R0 0
        5 GETUPVAL                         R3 2
        6 GETUPVAL                         R5 3
        7 GETTABLEKS                       R5 R5 K0 ["MeshGenStatusChanged"]
        9 LOADNIL                          R6
       10 DUPTABLE                         R7 K5 [{"requestId", "status", "generationId", "errorMessage"}]
       11 GETUPVAL                         R8 1
       12 SETTABLEKS                       R8 R7 K1 ["requestId"]
       14 SETTABLEKS                       R0 R7 K2 ["status"]
       16 SETTABLEKS                       R1 R7 K3 ["generationId"]
       18 SETTABLEKS                       R2 R7 K4 ["errorMessage"]
       20 NAMECALL                         R3 R3 K6 ["FireGuest"]
       22 CALL                             R3 4 0
       23 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["publishModelAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["insertAssetAsync"]
        8 DUPTABLE                         R2 K5 [{"assetId", "name", "generationId"}]
        9 SETTABLEKS                       R0 R2 K2 ["assetId"]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K6 ["prompt"]
       14 SETTABLEKS                       R3 R2 K3 ["name"]
       16 GETUPVAL                         R3 1
       17 SETTABLEKS                       R3 R2 K4 ["generationId"]
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["requestId"]
        2 NEWCLOSURE                       R2 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          VAL R1
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 GETUPVAL                         R4 3
        8 GETTABLEKS                       R4 R4 K1 ["generateModelAsync"]
       10 DUPTABLE                         R5 K8 [{"textPrompt", "size", "maxTriangles", "generateTextures", "parts", "imageUrl"}]
       11 GETTABLEKS                       R6 R0 K9 ["prompt"]
       13 SETTABLEKS                       R6 R5 K2 ["textPrompt"]
       15 GETUPVAL                         R6 4
       16 GETTABLEKS                       R6 R6 K10 ["MeshGenConstants"]
       18 GETTABLEKS                       R6 R6 K11 ["VIEWPORT_BOUNDING_BOX_SIZE"]
       20 SETTABLEKS                       R6 R5 K3 ["size"]
       22 GETTABLEKS                       R6 R0 K4 ["maxTriangles"]
       24 SETTABLEKS                       R6 R5 K4 ["maxTriangles"]
       26 GETTABLEKS                       R7 R0 K12 ["output"]
       28 JUMPIFEQKS                       R7 K13 ["meshAndTexture"] ; [+2]
       30 LOADB                            R6 0 +1
       31 LOADB                            R6 1
       32 SETTABLEKS                       R6 R5 K5 ["generateTextures"]
       34 GETTABLEKS                       R6 R0 K6 ["parts"]
       36 SETTABLEKS                       R6 R5 K6 ["parts"]
       38 GETTABLEKS                       R6 R0 K14 ["referenceImageUrl"]
       40 SETTABLEKS                       R6 R5 K7 ["imageUrl"]
       42 FASTPCALL                        pcall 2 ; [+2]
       43 GETIMPORT                        R3 K16 [pcall]
       45 CALL                             R3 2 2
       46 JUMPIF                           R3 ; [+28]
       47 GETUPVAL                         R5 5
       48 GETTABLEKS                       R5 R5 K17 ["GenerationFailed"]
       50 FASTCALL1                        TOSTRING R4 ; [+3]
       51 MOVE                             R7 R4
       52 GETIMPORT                        R6 K19 [tostring]
       54 CALL                             R6 1 1
       55 GETUPVAL                         R7 0
       56 JUMPIFEQ                         R7 R1 ; [+2]
       58 RETURN                           R0 0
       59 GETUPVAL                         R7 1
       60 GETUPVAL                         R9 2
       61 GETTABLEKS                       R9 R9 K20 ["MeshGenStatusChanged"]
       63 LOADNIL                          R10
       64 DUPTABLE                         R11 K25 [{[1], ["status"], ["generationId"] = , ["errorMessage"]}]
       65 SETTABLEKS                       R1 R11 K0 ["requestId"]
       67 SETTABLEKS                       R5 R11 K21 ["status"]
       69 SETTABLEKS                       R6 R11 K24 ["errorMessage"]
       71 NAMECALL                         R7 R7 K26 ["FireGuest"]
       73 CALL                             R7 4 0
       74 RETURN                           R0 0
       75 GETUPVAL                         R5 5
       76 GETTABLEKS                       R5 R5 K27 ["Materializing"]
       78 GETUPVAL                         R6 0
       79 JUMPIFEQ                         R6 R1 ; [+2]
       81 JUMP                             ; [+15]
       82 GETUPVAL                         R6 1
       83 GETUPVAL                         R8 2
       84 GETTABLEKS                       R8 R8 K20 ["MeshGenStatusChanged"]
       86 LOADNIL                          R9
       87 DUPTABLE                         R10 K28 [{[1], ["status"], ["generationId"], ["errorMessage"] = }]
       88 SETTABLEKS                       R1 R10 K0 ["requestId"]
       90 SETTABLEKS                       R5 R10 K21 ["status"]
       92 SETTABLEKS                       R4 R10 K22 ["generationId"]
       94 NAMECALL                         R6 R6 K26 ["FireGuest"]
       96 CALL                             R6 4 0
       97 NEWCLOSURE                       R6 P1
       98 CAPTURE                          UPVAL U3
       99 CAPTURE                          VAL R4
      100 CAPTURE                          VAL R0
      101 FASTPCALL                        pcall 1 ; [+2]
      102 GETIMPORT                        R5 K16 [pcall]
      104 CALL                             R5 1 2
      105 JUMPIFNOT                        R5 ; [+23]
      106 GETUPVAL                         R7 5
      107 GETTABLEKS                       R7 R7 K29 ["Materialized"]
      109 GETUPVAL                         R8 0
      110 JUMPIFEQ                         R8 R1 ; [+2]
      112 RETURN                           R0 0
      113 GETUPVAL                         R8 1
      114 GETUPVAL                         R10 2
      115 GETTABLEKS                       R10 R10 K20 ["MeshGenStatusChanged"]
      117 LOADNIL                          R11
      118 DUPTABLE                         R12 K28 [{[1], ["status"], ["generationId"], ["errorMessage"] = }]
      119 SETTABLEKS                       R1 R12 K0 ["requestId"]
      121 SETTABLEKS                       R7 R12 K21 ["status"]
      123 SETTABLEKS                       R4 R12 K22 ["generationId"]
      125 NAMECALL                         R8 R8 K26 ["FireGuest"]
      127 CALL                             R8 4 0
      128 RETURN                           R0 0
      129 GETUPVAL                         R7 5
      130 GETTABLEKS                       R7 R7 K30 ["MaterializeFailed"]
      132 FASTCALL1                        TOSTRING R6 ; [+3]
      133 MOVE                             R9 R6
      134 GETIMPORT                        R8 K19 [tostring]
      136 CALL                             R8 1 1
      137 GETUPVAL                         R9 0
      138 JUMPIFEQ                         R9 R1 ; [+2]
      140 RETURN                           R0 0
      141 GETUPVAL                         R9 1
      142 GETUPVAL                         R11 2
      143 GETTABLEKS                       R11 R11 K20 ["MeshGenStatusChanged"]
      145 LOADNIL                          R12
      146 DUPTABLE                         R13 K31 [{"requestId", "status", "generationId", "errorMessage"}]
      147 SETTABLEKS                       R1 R13 K0 ["requestId"]
      149 SETTABLEKS                       R7 R13 K21 ["status"]
      151 SETTABLEKS                       R4 R13 K22 ["generationId"]
      153 SETTABLEKS                       R8 R13 K24 ["errorMessage"]
      155 NAMECALL                         R9 R9 K26 ["FireGuest"]
      157 CALL                             R9 4 0
      158 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 LOADNIL                          R4
        8 SETUPVAL                         R4 2
        9 LOADNIL                          R4
       10 SETUPVAL                         R4 1
       11 JUMPIFNOT                        R3 ; [+10]
       12 GETIMPORT                        R4 K2 [coroutine.status]
       14 MOVE                             R5 R3
       15 CALL                             R4 1 1
       16 JUMPIFEQKS                       R4 K3 ["dead"] ; [+5]
       18 GETIMPORT                        R4 K6 [task.cancel]
       20 MOVE                             R5 R3
       21 CALL                             R4 1 0
       22 GETTABLEKS                       R3 R2 K7 ["requestId"]
       24 SETUPVAL                         R3 2
       25 GETIMPORT                        R3 K9 [task.spawn]
       27 GETUPVAL                         R4 3
       28 MOVE                             R5 R2
       29 CALL                             R3 2 1
       30 SETUPVAL                         R3 1
       31 RETURN                           R0 0

PROTO_10:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+22]
        7 GETTABLEKS                       R2 R1 K3 ["requestId"]
        9 GETUPVAL                         R3 0
       10 JUMPIFNOTEQ                      R2 R3 ; [+17]
       12 GETUPVAL                         R2 1
       13 LOADNIL                          R3
       14 SETUPVAL                         R3 0
       15 LOADNIL                          R3
       16 SETUPVAL                         R3 1
       17 JUMPIFNOT                        R2 ; [+10]
       18 GETIMPORT                        R3 K6 [coroutine.status]
       20 MOVE                             R4 R2
       21 CALL                             R3 1 1
       22 JUMPIFEQKS                       R3 K7 ["dead"] ; [+5]
       24 GETIMPORT                        R3 K10 [task.cancel]
       26 MOVE                             R4 R2
       27 CALL                             R3 1 0
       28 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETUPVAL                         R1 1
        3 LOADNIL                          R1
        4 SETUPVAL                         R1 0
        5 JUMPIFNOT                        R0 ; [+10]
        6 GETIMPORT                        R1 K2 [coroutine.status]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 JUMPIFEQKS                       R1 K3 ["dead"] ; [+5]
       12 GETIMPORT                        R1 K6 [task.cancel]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 GETUPVAL                         R0 2
       17 JUMPIFNOT                        R0 ; [+2]
       18 GETUPVAL                         R0 2
       19 CALL                             R0 0 0
       20 GETUPVAL                         R0 3
       21 JUMPIFNOT                        R0 ; [+2]
       22 GETUPVAL                         R0 3
       23 CALL                             R0 0 0
       24 RETURN                           R0 0

PROTO_12:
        0 LOADNIL                          R2
        1 LOADNIL                          R3
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          REF R3
        4 CAPTURE                          REF R2
        5 NEWCLOSURE                       R5 P1
        6 CAPTURE                          REF R2
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 GETUPVAL                         R8 0
       13 GETTABLEKS                       R8 R8 K0 ["MeshGenGenerate"]
       15 NEWCLOSURE                       R9 P2
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          REF R3
       18 CAPTURE                          REF R2
       19 CAPTURE                          VAL R5
       20 NAMECALL                         R6 R0 K1 ["OnHostEvent"]
       22 CALL                             R6 3 2
       23 GETUPVAL                         R10 0
       24 GETTABLEKS                       R10 R10 K2 ["MeshGenCancel"]
       26 NEWCLOSURE                       R11 P3
       27 CAPTURE                          REF R2
       28 CAPTURE                          REF R3
       29 NAMECALL                         R8 R0 K1 ["OnHostEvent"]
       31 CALL                             R8 3 2
       32 NEWCLOSURE                       R10 P4
       33 CAPTURE                          REF R3
       34 CAPTURE                          REF R2
       35 CAPTURE                          VAL R7
       36 CAPTURE                          VAL R9
       37 DUPTABLE                         R11 K4 [{"destroy"}]
       38 SETTABLEKS                       R10 R11 K3 ["destroy"]
       40 CLOSEUPVALS                      R2
       41 RETURN                           R11 1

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
       45 GETTABLEKS                       R6 R6 K15 ["Services"]
       47 GETTABLEKS                       R6 R6 K16 ["createMeshGenerationServices"]
       49 CALL                             R5 1 1
       50 GETTABLEKS                       R6 R2 K17 ["Gen3dTypes"]
       52 GETTABLEKS                       R6 R6 K18 ["Enums"]
       54 GETTABLEKS                       R6 R6 K19 ["PreviewState"]
       56 DUPCLOSURE                       R7 K20 [PROTO_0]
       57 DUPCLOSURE                       R8 K21 [PROTO_1]
       58 CAPTURE                          VAL R2
       59 CAPTURE                          VAL R7
       60 DUPCLOSURE                       R9 K22 [PROTO_2]
       61 CAPTURE                          VAL R2
       62 DUPCLOSURE                       R10 K23 [PROTO_3]
       63 CAPTURE                          VAL R8
       64 CAPTURE                          VAL R2
       65 DUPCLOSURE                       R11 K24 [PROTO_4]
       66 CAPTURE                          VAL R2
       67 DUPCLOSURE                       R12 K25 [PROTO_12]
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R2
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R10
       72 RETURN                           R12 1
