PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ImageSelectionOps"]
        3 GETTABLEKS                       R1 R1 K1 ["createOrchestrator"]
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 DUPTABLE                         R3 K7 [{"slotCount", "textPrompt", "extraImages", "model", "onSlotChanged"}]
        8 GETTABLEKS                       R4 R0 K2 ["slotCount"]
       10 SETTABLEKS                       R4 R3 K2 ["slotCount"]
       12 GETTABLEKS                       R4 R0 K3 ["textPrompt"]
       14 SETTABLEKS                       R4 R3 K3 ["textPrompt"]
       16 GETTABLEKS                       R4 R0 K4 ["extraImages"]
       18 SETTABLEKS                       R4 R3 K4 ["extraImages"]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K8 ["getFStringAssistantMeshGenImageGenModelOverride"]
       23 CALL                             R4 0 1
       24 SETTABLEKS                       R4 R3 K5 ["model"]
       26 GETTABLEKS                       R4 R0 K6 ["onSlotChanged"]
       28 SETTABLEKS                       R4 R3 K6 ["onSlotChanged"]
       30 CALL                             R1 2 -1
       31 RETURN                           R1 -1

PROTO_1:
        0 DUPTABLE                         R1 K3 [{"status", "thumbnailContent", "errorMessage"}]
        1 GETTABLEKS                       R2 R0 K0 ["status"]
        3 SETTABLEKS                       R2 R1 K0 ["status"]
        5 GETTABLEKS                       R2 R0 K4 ["thumbnailTempId"]
        7 SETTABLEKS                       R2 R1 K1 ["thumbnailContent"]
        9 GETTABLEKS                       R2 R0 K2 ["errorMessage"]
       11 SETTABLEKS                       R2 R1 K2 ["errorMessage"]
       13 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["current"]
        5 CALL                             R2 1 1
        6 SETTABLEKS                       R2 R1 K0 ["current"]
        8 GETUPVAL                         R1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["current"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 LOADNIL                          R2
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETTABLEKS                       R1 R0 K1 ["cancel"]
       10 CALL                             R1 0 0
       11 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 LOADNIL                          R2
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 JUMPIFNOT                        R0 ; [+13]
        8 GETUPVAL                         R1 1
        9 JUMPIFNOT                        R1 ; [+11]
       10 GETUPVAL                         R1 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K1 ["MeshGenCancel"]
       14 LOADNIL                          R4
       15 DUPTABLE                         R5 K3 [{"requestId"}]
       16 SETTABLEKS                       R0 R5 K2 ["requestId"]
       18 NAMECALL                         R1 R1 K4 ["FireHost"]
       20 CALL                             R1 4 0
       21 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 SETTABLEKS                       R1 R0 K0 ["current"]
        6 GETUPVAL                         R0 2
        7 DUPCLOSURE                       R1 K1 [PROTO_6]
        8 CAPTURE                          UPVAL U3
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 4
       11 LOADNIL                          R1
       12 CALL                             R0 1 0
       13 GETUPVAL                         R0 5
       14 LOADNIL                          R1
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_9:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_10:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 DUPTABLE                         R1 K6 [{"status", "startTime", "referenceImage", "maxTriangles", "generationId", "errorMessage"}]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["status"]
        8 SETTABLEKS                       R2 R1 K0 ["status"]
       10 GETTABLEKS                       R2 R0 K1 ["startTime"]
       12 SETTABLEKS                       R2 R1 K1 ["startTime"]
       14 GETTABLEKS                       R2 R0 K2 ["referenceImage"]
       16 SETTABLEKS                       R2 R1 K2 ["referenceImage"]
       18 GETTABLEKS                       R2 R0 K3 ["maxTriangles"]
       20 SETTABLEKS                       R2 R1 K3 ["maxTriangles"]
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K4 ["generationId"]
       25 SETTABLEKS                       R2 R1 K4 ["generationId"]
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K5 ["errorMessage"]
       30 SETTABLEKS                       R2 R1 K5 ["errorMessage"]
       32 RETURN                           R1 1

PROTO_11:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+12]
        7 GETTABLEKS                       R2 R1 K3 ["requestId"]
        9 JUMPIFEQKNIL                     R2 ; [+8]
       11 GETTABLEKS                       R2 R1 K3 ["requestId"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K4 ["current"]
       16 JUMPIFEQ                         R2 R3 ; [+2]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R2 R1 K5 ["status"]
       21 GETUPVAL                         R3 1
       22 GETTABLEKS                       R3 R3 K6 ["Materializing"]
       24 JUMPIFEQ                         R2 R3 ; [+5]
       26 GETUPVAL                         R2 0
       27 LOADNIL                          R3
       28 SETTABLEKS                       R3 R2 K4 ["current"]
       30 GETUPVAL                         R2 2
       31 NEWCLOSURE                       R3 P0
       32 CAPTURE                          VAL R1
       33 CALL                             R2 1 0
       34 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["MeshGenStatusChanged"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       13 CALL                             R0 3 2
       14 NEWCLOSURE                       R2 P1
       15 CAPTURE                          VAL R1
       16 RETURN                           R2 1

PROTO_14:
        0 DUPTABLE                         R0 K8 [{"visible", "prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation", "editSessionId"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["visible"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["prompt"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K9 ["state"]
       10 SETTABLEKS                       R1 R0 K2 ["promptImages"]
       12 GETUPVAL                         R1 3
       13 SETTABLEKS                       R1 R0 K3 ["options"]
       15 GETUPVAL                         R1 4
       16 SETTABLEKS                       R1 R0 K4 ["referenceSlots"]
       18 GETUPVAL                         R1 5
       19 SETTABLEKS                       R1 R0 K5 ["selectedReferenceIndex"]
       21 GETUPVAL                         R1 6
       22 SETTABLEKS                       R1 R0 K6 ["generation"]
       24 GETUPVAL                         R1 7
       25 SETTABLEKS                       R1 R0 K7 ["editSessionId"]
       27 GETUPVAL                         R1 8
       28 GETTABLEKS                       R1 R1 K10 ["Model"]
       30 GETTABLEKS                       R1 R1 K11 ["publish"]
       32 GETUPVAL                         R2 9
       33 MOVE                             R3 R0
       34 CALL                             R1 2 0
       35 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_18:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETUPVAL                         R3 1
        6 SETTABLE                         R3 R1 R2
        7 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETUPVAL                         R3 1
        4 JUMPIFEQ                         R2 R3 ; [+2]
        6 RETURN                           R0 0
        7 DUPTABLE                         R2 K4 [{"status", "thumbnailContent", "errorMessage"}]
        8 GETTABLEKS                       R3 R1 K1 ["status"]
       10 SETTABLEKS                       R3 R2 K1 ["status"]
       12 GETTABLEKS                       R3 R1 K5 ["thumbnailTempId"]
       14 SETTABLEKS                       R3 R2 K2 ["thumbnailContent"]
       16 GETTABLEKS                       R3 R1 K3 ["errorMessage"]
       18 SETTABLEKS                       R3 R2 K3 ["errorMessage"]
       20 GETUPVAL                         R3 2
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R2
       24 CALL                             R3 1 0
       25 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFEQKS                       R0 K1 [""] ; [+7]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 GETTABLEKS                       R0 R0 K2 ["isLoading"]
       10 JUMPIFNOT                        R0 ; [+1]
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 2
       13 CALL                             R0 0 0
       14 GETUPVAL                         R0 3
       15 DUPCLOSURE                       R1 K3 [PROTO_17]
       16 CAPTURE                          UPVAL U4
       17 CALL                             R0 1 0
       18 GETUPVAL                         R0 5
       19 LOADNIL                          R1
       20 CALL                             R0 1 0
       21 GETUPVAL                         R0 6
       22 CALL                             R0 0 1
       23 LOADNIL                          R1
       24 GETUPVAL                         R2 7
       25 DUPTABLE                         R3 K8 [{"slotCount", "textPrompt", "extraImages", "onSlotChanged"}]
       26 GETUPVAL                         R4 8
       27 GETTABLEKS                       R4 R4 K9 ["REFERENCE_COUNT"]
       29 SETTABLEKS                       R4 R3 K4 ["slotCount"]
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K0 ["current"]
       34 SETTABLEKS                       R4 R3 K5 ["textPrompt"]
       36 LENGTH                           R5 R0
       37 LOADN                            R6 0
       38 JUMPIFNOTLT                      R6 R5 ; [+5]
       40 GETUPVAL                         R4 9
       41 MOVE                             R5 R0
       42 CALL                             R4 1 1
       43 JUMP                             ; [+1]
       44 LOADNIL                          R4
       45 SETTABLEKS                       R4 R3 K6 ["extraImages"]
       47 NEWCLOSURE                       R4 P1
       48 CAPTURE                          UPVAL U10
       49 CAPTURE                          REF R1
       50 CAPTURE                          UPVAL U3
       51 SETTABLEKS                       R4 R3 K7 ["onSlotChanged"]
       53 CALL                             R2 1 1
       54 MOVE                             R1 R2
       55 GETUPVAL                         R2 10
       56 SETTABLEKS                       R1 R2 K0 ["current"]
       58 GETTABLEKS                       R2 R1 K10 ["start"]
       60 CALL                             R2 0 0
       61 CLOSEUPVALS                      R1
       62 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+7]
        5 GETTABLEKS                       R2 R1 K1 ["status"]
        7 JUMPIFNOTEQKS                    R2 K2 ["Ready"] ; [+4]
        9 GETUPVAL                         R2 1
       10 MOVE                             R3 R0
       11 CALL                             R2 1 0
       12 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K0 ["current"]
        9 JUMPIFNOT                        R0 ; [+6]
       10 JUMPIFNOT                        R1 ; [+5]
       11 GETTABLEKS                       R2 R0 K1 ["getSlot"]
       13 MOVE                             R3 R1
       14 CALL                             R2 1 1
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 JUMPIFNOT                        R0 ; [+3]
       18 GETTABLEKS                       R3 R0 K2 ["cancel"]
       20 CALL                             R3 0 0
       21 GETUPVAL                         R3 3
       22 LOADB                            R5 0
       23 NAMECALL                         R3 R3 K3 ["GenerateGUID"]
       25 CALL                             R3 2 1
       26 GETUPVAL                         R4 4
       27 SETTABLEKS                       R3 R4 K0 ["current"]
       29 GETUPVAL                         R4 5
       30 DUPTABLE                         R5 K8 [{"status", "startTime", "referenceImage", "maxTriangles"}]
       31 GETUPVAL                         R6 6
       32 GETTABLEKS                       R6 R6 K9 ["Generating"]
       34 SETTABLEKS                       R6 R5 K4 ["status"]
       36 GETIMPORT                        R6 K12 [os.clock]
       38 CALL                             R6 0 1
       39 SETTABLEKS                       R6 R5 K5 ["startTime"]
       41 JUMPIFNOT                        R2 ; [+3]
       42 GETTABLEKS                       R6 R2 K13 ["thumbnailTempId"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R6
       46 SETTABLEKS                       R6 R5 K6 ["referenceImage"]
       48 GETUPVAL                         R6 7
       49 GETTABLEKS                       R6 R6 K0 ["current"]
       51 GETTABLEKS                       R6 R6 K7 ["maxTriangles"]
       53 SETTABLEKS                       R6 R5 K7 ["maxTriangles"]
       55 CALL                             R4 1 0
       56 GETUPVAL                         R4 0
       57 GETUPVAL                         R6 8
       58 GETTABLEKS                       R6 R6 K14 ["MeshGenGenerate"]
       60 LOADNIL                          R7
       61 DUPTABLE                         R8 K20 [{"requestId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl"}]
       62 SETTABLEKS                       R3 R8 K15 ["requestId"]
       64 GETUPVAL                         R9 9
       65 GETTABLEKS                       R9 R9 K0 ["current"]
       67 SETTABLEKS                       R9 R8 K16 ["prompt"]
       69 GETUPVAL                         R9 7
       70 GETTABLEKS                       R9 R9 K0 ["current"]
       72 GETTABLEKS                       R9 R9 K17 ["output"]
       74 SETTABLEKS                       R9 R8 K17 ["output"]
       76 GETUPVAL                         R9 7
       77 GETTABLEKS                       R9 R9 K0 ["current"]
       79 GETTABLEKS                       R9 R9 K18 ["parts"]
       81 SETTABLEKS                       R9 R8 K18 ["parts"]
       83 GETUPVAL                         R9 7
       84 GETTABLEKS                       R9 R9 K0 ["current"]
       86 GETTABLEKS                       R9 R9 K7 ["maxTriangles"]
       88 SETTABLEKS                       R9 R8 K7 ["maxTriangles"]
       90 JUMPIFNOT                        R2 ; [+3]
       91 GETTABLEKS                       R9 R2 K21 ["presignedUrl"]
       93 JUMP                             ; [+1]
       94 LOADNIL                          R9
       95 SETTABLEKS                       R9 R8 K19 ["referenceImageUrl"]
       97 NAMECALL                         R4 R4 K22 ["FireHost"]
       99 CALL                             R4 4 0
      100 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_25:
        0 NEWTABLE                         R0 0 8
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["SetPrompt"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CALL                             R1 3 1
       11 GETUPVAL                         R2 0
       12 GETUPVAL                         R3 1
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K1 ["AddPromptImage"]
       16 GETUPVAL                         R5 5
       17 CALL                             R2 3 1
       18 GETUPVAL                         R3 0
       19 GETUPVAL                         R4 1
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K2 ["RemovePromptImage"]
       23 GETUPVAL                         R6 6
       24 CALL                             R3 3 1
       25 GETUPVAL                         R4 0
       26 GETUPVAL                         R5 1
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K3 ["SetOptions"]
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          UPVAL U8
       33 CALL                             R4 3 1
       34 GETUPVAL                         R5 0
       35 GETUPVAL                         R6 1
       36 GETUPVAL                         R7 2
       37 GETTABLEKS                       R7 R7 K4 ["GenerateReferences"]
       39 NEWCLOSURE                       R8 P2
       40 CAPTURE                          UPVAL U3
       41 CAPTURE                          UPVAL U9
       42 CAPTURE                          UPVAL U10
       43 CAPTURE                          UPVAL U11
       44 CAPTURE                          UPVAL U12
       45 CAPTURE                          UPVAL U13
       46 CAPTURE                          UPVAL U14
       47 CAPTURE                          UPVAL U15
       48 CAPTURE                          UPVAL U16
       49 CAPTURE                          UPVAL U17
       50 CAPTURE                          UPVAL U18
       51 CALL                             R5 3 1
       52 GETUPVAL                         R6 0
       53 GETUPVAL                         R7 1
       54 GETUPVAL                         R8 2
       55 GETTABLEKS                       R8 R8 K5 ["SelectReference"]
       57 NEWCLOSURE                       R9 P3
       58 CAPTURE                          UPVAL U19
       59 CAPTURE                          UPVAL U13
       60 CALL                             R6 3 1
       61 GETUPVAL                         R7 0
       62 GETUPVAL                         R8 1
       63 GETUPVAL                         R9 2
       64 GETTABLEKS                       R9 R9 K6 ["Generate"]
       66 NEWCLOSURE                       R10 P4
       67 CAPTURE                          UPVAL U20
       68 CAPTURE                          UPVAL U18
       69 CAPTURE                          UPVAL U21
       70 CAPTURE                          UPVAL U22
       71 CAPTURE                          UPVAL U23
       72 CAPTURE                          UPVAL U24
       73 CAPTURE                          UPVAL U25
       74 CAPTURE                          UPVAL U7
       75 CAPTURE                          UPVAL U26
       76 CAPTURE                          UPVAL U3
       77 CALL                             R7 3 1
       78 GETUPVAL                         R8 0
       79 GETUPVAL                         R9 1
       80 GETUPVAL                         R10 2
       81 GETTABLEKS                       R10 R10 K7 ["Cancel"]
       83 NEWCLOSURE                       R11 P5
       84 CAPTURE                          UPVAL U27
       85 CAPTURE                          UPVAL U24
       86 CALL                             R8 3 -1
       87 SETLIST                          R0 R1 -1 [1]
       89 NEWCLOSURE                       R1 P6
       90 CAPTURE                          VAL R0
       91 RETURN                           R1 1

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETTABLEKS                       R2 R0 K1 ["Networking"]
        4 GETTABLEKS                       R3 R0 K2 ["Visible"]
        6 GETTABLEKS                       R4 R0 K3 ["EditSessionId"]
        8 GETUPVAL                         R5 0
        9 GETTABLEKS                       R5 R5 K4 ["useState"]
       11 LOADK                            R6 K5 [""]
       12 CALL                             R5 1 2
       13 GETUPVAL                         R7 1
       14 GETTABLEKS                       R8 R0 K6 ["PromptImageServices"]
       16 DUPTABLE                         R9 K8 [{"maxCount"}]
       17 GETUPVAL                         R10 2
       18 GETTABLEKS                       R10 R10 K9 ["MAX_PROMPT_IMAGES"]
       20 SETTABLEKS                       R10 R9 K7 ["maxCount"]
       22 CALL                             R7 2 1
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K4 ["useState"]
       26 GETUPVAL                         R9 2
       27 GETTABLEKS                       R9 R9 K10 ["DEFAULT_OPTIONS"]
       29 CALL                             R8 1 2
       30 GETUPVAL                         R10 0
       31 GETTABLEKS                       R10 R10 K4 ["useState"]
       33 GETUPVAL                         R11 3
       34 CALL                             R10 1 2
       35 GETUPVAL                         R12 0
       36 GETTABLEKS                       R12 R12 K4 ["useState"]
       38 LOADNIL                          R13
       39 CALL                             R12 1 2
       40 GETUPVAL                         R14 0
       41 GETTABLEKS                       R14 R14 K4 ["useState"]
       43 LOADNIL                          R15
       44 CALL                             R14 1 2
       45 GETUPVAL                         R16 0
       46 GETTABLEKS                       R16 R16 K11 ["useRef"]
       48 MOVE                             R17 R5
       49 CALL                             R16 1 1
       50 GETUPVAL                         R17 0
       51 GETTABLEKS                       R17 R17 K11 ["useRef"]
       53 MOVE                             R18 R8
       54 CALL                             R17 1 1
       55 GETUPVAL                         R18 0
       56 GETTABLEKS                       R18 R18 K11 ["useRef"]
       58 MOVE                             R19 R10
       59 CALL                             R18 1 1
       60 GETUPVAL                         R19 0
       61 GETTABLEKS                       R19 R19 K11 ["useRef"]
       63 MOVE                             R20 R12
       64 CALL                             R19 1 1
       65 GETUPVAL                         R20 0
       66 GETTABLEKS                       R20 R20 K11 ["useRef"]
       68 LOADNIL                          R21
       69 CALL                             R20 1 1
       70 GETUPVAL                         R21 0
       71 GETTABLEKS                       R21 R21 K11 ["useRef"]
       73 LOADNIL                          R22
       74 CALL                             R21 1 1
       75 GETUPVAL                         R22 0
       76 GETTABLEKS                       R22 R22 K11 ["useRef"]
       78 GETTABLEKS                       R23 R7 K12 ["state"]
       80 CALL                             R22 1 1
       81 GETTABLEKS                       R23 R7 K12 ["state"]
       83 SETTABLEKS                       R23 R22 K13 ["current"]
       85 GETTABLEKS                       R23 R0 K14 ["CreateReferenceOrchestrator"]
       87 JUMPIF                           R23 ; [+1]
       88 GETUPVAL                         R23 4
       89 GETTABLEKS                       R24 R7 K15 ["pick"]
       91 GETTABLEKS                       R25 R7 K16 ["remove"]
       93 GETTABLEKS                       R26 R7 K17 ["getContents"]
       95 GETUPVAL                         R27 0
       96 GETTABLEKS                       R27 R27 K18 ["useCallback"]
       98 NEWCLOSURE                       R28 P0
       99 CAPTURE                          VAL R18
      100 CAPTURE                          VAL R11
      101 NEWTABLE                         R29 0 0
      103 CALL                             R27 2 1
      104 GETUPVAL                         R28 0
      105 GETTABLEKS                       R28 R28 K18 ["useCallback"]
      107 NEWCLOSURE                       R29 P1
      108 CAPTURE                          VAL R19
      109 CAPTURE                          VAL R13
      110 NEWTABLE                         R30 0 0
      112 CALL                             R28 2 1
      113 GETUPVAL                         R29 0
      114 GETTABLEKS                       R29 R29 K18 ["useCallback"]
      116 NEWCLOSURE                       R30 P2
      117 CAPTURE                          VAL R20
      118 NEWTABLE                         R31 0 0
      120 CALL                             R29 2 1
      121 GETUPVAL                         R30 0
      122 GETTABLEKS                       R30 R30 K18 ["useCallback"]
      124 NEWCLOSURE                       R31 P3
      125 CAPTURE                          VAL R21
      126 CAPTURE                          VAL R2
      127 CAPTURE                          UPVAL U5
      128 NEWTABLE                         R32 0 1
      130 MOVE                             R33 R2
      131 SETLIST                          R32 R33 1 [1]
      133 CALL                             R30 2 1
      134 GETUPVAL                         R31 0
      135 GETTABLEKS                       R31 R31 K19 ["useEffect"]
      137 NEWCLOSURE                       R32 P4
      138 CAPTURE                          VAL R29
      139 CAPTURE                          VAL R21
      140 CAPTURE                          VAL R27
      141 CAPTURE                          UPVAL U3
      142 CAPTURE                          VAL R28
      143 CAPTURE                          VAL R15
      144 NEWTABLE                         R33 0 1
      146 MOVE                             R34 R4
      147 SETLIST                          R33 R34 1 [1]
      149 CALL                             R31 2 0
      150 GETUPVAL                         R31 0
      151 GETTABLEKS                       R31 R31 K19 ["useEffect"]
      153 NEWCLOSURE                       R32 P5
      154 CAPTURE                          VAL R29
      155 CAPTURE                          VAL R30
      156 NEWTABLE                         R33 0 2
      158 MOVE                             R34 R29
      159 MOVE                             R35 R30
      160 SETLIST                          R33 R34 2 [1]
      162 CALL                             R31 2 0
      163 GETUPVAL                         R31 0
      164 GETTABLEKS                       R31 R31 K19 ["useEffect"]
      166 NEWCLOSURE                       R32 P6
      167 CAPTURE                          VAL R2
      168 CAPTURE                          UPVAL U5
      169 CAPTURE                          VAL R21
      170 CAPTURE                          UPVAL U6
      171 CAPTURE                          VAL R15
      172 NEWTABLE                         R33 0 1
      174 MOVE                             R34 R2
      175 SETLIST                          R33 R34 1 [1]
      177 CALL                             R31 2 0
      178 GETUPVAL                         R31 0
      179 GETTABLEKS                       R31 R31 K19 ["useEffect"]
      181 NEWCLOSURE                       R32 P7
      182 CAPTURE                          VAL R3
      183 CAPTURE                          VAL R5
      184 CAPTURE                          VAL R7
      185 CAPTURE                          VAL R8
      186 CAPTURE                          VAL R10
      187 CAPTURE                          VAL R12
      188 CAPTURE                          VAL R14
      189 CAPTURE                          VAL R4
      190 CAPTURE                          UPVAL U2
      191 CAPTURE                          VAL R1
      192 NEWTABLE                         R33 0 9
      194 MOVE                             R34 R1
      195 MOVE                             R35 R3
      196 MOVE                             R36 R5
      197 GETTABLEKS                       R37 R7 K12 ["state"]
      199 MOVE                             R38 R8
      200 MOVE                             R39 R10
      201 MOVE                             R40 R12
      202 MOVE                             R41 R14
      203 MOVE                             R42 R4
      204 SETLIST                          R33 R34 9 [1]
      206 CALL                             R31 2 0
      207 GETUPVAL                         R31 0
      208 GETTABLEKS                       R31 R31 K19 ["useEffect"]
      210 NEWCLOSURE                       R32 P8
      211 CAPTURE                          UPVAL U7
      212 CAPTURE                          VAL R1
      213 CAPTURE                          UPVAL U8
      214 CAPTURE                          VAL R16
      215 CAPTURE                          VAL R6
      216 CAPTURE                          VAL R24
      217 CAPTURE                          VAL R25
      218 CAPTURE                          VAL R17
      219 CAPTURE                          VAL R9
      220 CAPTURE                          VAL R22
      221 CAPTURE                          VAL R29
      222 CAPTURE                          VAL R27
      223 CAPTURE                          UPVAL U3
      224 CAPTURE                          VAL R28
      225 CAPTURE                          VAL R26
      226 CAPTURE                          VAL R23
      227 CAPTURE                          UPVAL U2
      228 CAPTURE                          UPVAL U9
      229 CAPTURE                          VAL R20
      230 CAPTURE                          VAL R18
      231 CAPTURE                          VAL R2
      232 CAPTURE                          VAL R19
      233 CAPTURE                          UPVAL U10
      234 CAPTURE                          VAL R21
      235 CAPTURE                          VAL R15
      236 CAPTURE                          UPVAL U6
      237 CAPTURE                          UPVAL U5
      238 CAPTURE                          VAL R30
      239 NEWTABLE                         R33 0 10
      241 MOVE                             R34 R1
      242 MOVE                             R35 R2
      243 MOVE                             R36 R23
      244 MOVE                             R37 R29
      245 MOVE                             R38 R30
      246 MOVE                             R39 R27
      247 MOVE                             R40 R28
      248 MOVE                             R41 R24
      249 MOVE                             R42 R25
      250 MOVE                             R43 R26
      251 SETLIST                          R33 R34 10 [1]
      253 CALL                             R31 2 0
      254 LOADNIL                          R31
      255 RETURN                           R31 1

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["PromptImageServices"]
        3 JUMPIF                           R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R1 2
        6 CALL                             R0 1 1
        7 RETURN                           R0 1

PROTO_28:
        0 NOT                              R1 R0
        1 RETURN                           R1 1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_28]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["Close"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U3
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_32:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["useState"]
        7 LOADB                            R4 0
        8 CALL                             R3 1 2
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K2 ["useMemo"]
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R1
       16 NEWTABLE                         R7 0 2
       18 MOVE                             R8 R1
       19 GETTABLEKS                       R9 R0 K3 ["PromptImageServices"]
       21 SETLIST                          R7 R8 2 [1]
       23 CALL                             R5 2 1
       24 GETUPVAL                         R6 3
       25 GETTABLEKS                       R6 R6 K4 ["useEventConnection"]
       27 GETTABLEKS                       R7 R0 K5 ["MeshGenActionTriggered"]
       29 NEWCLOSURE                       R8 P1
       30 CAPTURE                          VAL R4
       31 NEWTABLE                         R9 0 0
       33 CALL                             R6 3 0
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K6 ["useEffect"]
       37 NEWCLOSURE                       R7 P2
       38 CAPTURE                          UPVAL U4
       39 CAPTURE                          VAL R1
       40 CAPTURE                          UPVAL U5
       41 CAPTURE                          VAL R4
       42 NEWTABLE                         R8 0 1
       44 MOVE                             R9 R1
       45 SETLIST                          R8 R9 1 [1]
       47 CALL                             R6 2 0
       48 GETUPVAL                         R6 1
       49 GETTABLEKS                       R6 R6 K7 ["createElement"]
       51 GETUPVAL                         R7 1
       52 GETTABLEKS                       R7 R7 K8 ["Fragment"]
       54 LOADNIL                          R8
       55 NEWTABLE                         R9 1 0
       57 JUMPIFNOT                        R3 ; [+2]
       58 LOADK                            R10 K9 ["Open"]
       59 JUMP                             ; [+1]
       60 LOADK                            R10 K10 ["Closed"]
       61 GETUPVAL                         R11 6
       62 GETUPVAL                         R12 1
       63 GETTABLEKS                       R12 R12 K7 ["createElement"]
       65 GETUPVAL                         R13 7
       66 DUPTABLE                         R14 K15 [{"Plugin", "Networking", "CreateReferenceOrchestrator", "PromptImageServices", "Visible", "EditSessionId"}]
       67 SETTABLEKS                       R1 R14 K0 ["Plugin"]
       69 GETTABLEKS                       R15 R0 K11 ["Networking"]
       71 SETTABLEKS                       R15 R14 K11 ["Networking"]
       73 GETTABLEKS                       R15 R0 K12 ["CreateReferenceOrchestrator"]
       75 SETTABLEKS                       R15 R14 K12 ["CreateReferenceOrchestrator"]
       77 SETTABLEKS                       R5 R14 K3 ["PromptImageServices"]
       79 SETTABLEKS                       R3 R14 K13 ["Visible"]
       81 SETTABLEKS                       R2 R14 K14 ["EditSessionId"]
       83 CALL                             R12 2 -1
       84 CALL                             R11 -1 1
       85 SETTABLE                         R11 R9 R10
       86 CALL                             R6 3 -1
       87 RETURN                           R6 -1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Provider"]
        6 DUPTABLE                         R3 K3 [{"value"}]
        7 GETTABLEKS                       R4 R0 K4 ["Networking"]
        9 SETTABLEKS                       R4 R3 K2 ["value"]
       11 DUPTABLE                         R4 K6 [{"Inner"}]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K0 ["createElement"]
       15 GETUPVAL                         R6 2
       16 MOVE                             R7 R0
       17 CALL                             R5 2 1
       18 SETTABLEKS                       R5 R4 K5 ["Inner"]
       20 CALL                             R1 3 -1
       21 RETURN                           R1 -1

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
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["ReactUtils"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Networking"]
       40 GETTABLEKS                       R6 R6 K16 ["Events"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K14 ["Src"]
       47 GETTABLEKS                       R7 R7 K17 ["Util"]
       49 GETTABLEKS                       R7 R7 K18 ["MeshGenViewModel"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K9 [require]
       54 GETTABLEKS                       R8 R1 K14 ["Src"]
       56 GETTABLEKS                       R8 R8 K17 ["Util"]
       58 GETTABLEKS                       R8 R8 K19 ["as"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R1 K14 ["Src"]
       65 GETTABLEKS                       R9 R9 K20 ["Contexts"]
       67 GETTABLEKS                       R9 R9 K21 ["NetworkingContext"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K9 [require]
       72 GETTABLEKS                       R10 R1 K14 ["Src"]
       74 GETTABLEKS                       R10 R10 K22 ["Guest"]
       76 GETTABLEKS                       R10 R10 K23 ["buildImageSelectionServices"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K9 [require]
       81 GETTABLEKS                       R11 R1 K14 ["Src"]
       83 GETTABLEKS                       R11 R11 K22 ["Guest"]
       85 GETTABLEKS                       R11 R11 K24 ["createReferenceImageService"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K9 [require]
       90 GETTABLEKS                       R12 R1 K25 ["Bin"]
       92 GETTABLEKS                       R12 R12 K26 ["Common"]
       94 GETTABLEKS                       R12 R12 K27 ["defineLuaFlags"]
       96 CALL                             R11 1 1
       97 GETIMPORT                        R12 K9 [require]
       99 GETTABLEKS                       R13 R1 K14 ["Src"]
      101 GETTABLEKS                       R13 R13 K28 ["Hooks"]
      103 GETTABLEKS                       R13 R13 K29 ["useHostSessionId"]
      105 CALL                             R12 1 1
      106 GETTABLEKS                       R13 R6 K30 ["Intents"]
      108 GETTABLEKS                       R14 R2 K31 ["Gen3dTypes"]
      110 GETTABLEKS                       R14 R14 K32 ["Enums"]
      112 GETTABLEKS                       R14 R14 K33 ["PreviewState"]
      114 GETTABLEKS                       R15 R6 K34 ["Model"]
      116 GETTABLEKS                       R15 R15 K35 ["onIntent"]
      118 GETTABLEKS                       R16 R2 K36 ["ImageAttachmentOps"]
      120 GETTABLEKS                       R16 R16 K37 ["toImageEntries"]
      122 GETTABLEKS                       R17 R2 K28 ["Hooks"]
      124 GETTABLEKS                       R17 R17 K38 ["useImageAttachments"]
      126 GETIMPORT                        R18 K41 [table.freeze]
      128 NEWTABLE                         R19 0 0
      130 CALL                             R18 1 1
      131 DUPCLOSURE                       R19 K42 [PROTO_0]
      132 CAPTURE                          VAL R2
      133 CAPTURE                          VAL R9
      134 CAPTURE                          VAL R11
      135 DUPCLOSURE                       R20 K43 [PROTO_1]
      136 DUPCLOSURE                       R21 K44 [PROTO_26]
      137 CAPTURE                          VAL R3
      138 CAPTURE                          VAL R17
      139 CAPTURE                          VAL R6
      140 CAPTURE                          VAL R18
      141 CAPTURE                          VAL R19
      142 CAPTURE                          VAL R5
      143 CAPTURE                          VAL R14
      144 CAPTURE                          VAL R15
      145 CAPTURE                          VAL R13
      146 CAPTURE                          VAL R16
      147 CAPTURE                          VAL R0
      148 DUPCLOSURE                       R22 K45 [PROTO_32]
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R3
      151 CAPTURE                          VAL R10
      152 CAPTURE                          VAL R4
      153 CAPTURE                          VAL R15
      154 CAPTURE                          VAL R13
      155 CAPTURE                          VAL R7
      156 CAPTURE                          VAL R21
      157 DUPCLOSURE                       R23 K46 [PROTO_33]
      158 CAPTURE                          VAL R3
      159 CAPTURE                          VAL R8
      160 CAPTURE                          VAL R22
      161 RETURN                           R23 1
