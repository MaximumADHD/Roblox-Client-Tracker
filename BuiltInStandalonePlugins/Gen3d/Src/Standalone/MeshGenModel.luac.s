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
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_8:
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

PROTO_9:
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
       19 GETUPVAL                         R2 1
       20 NEWCLOSURE                       R3 P0
       21 CAPTURE                          VAL R1
       22 CALL                             R2 1 0
       23 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["MeshGenStatusChanged"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       12 CALL                             R0 3 2
       13 NEWCLOSURE                       R2 P1
       14 CAPTURE                          VAL R1
       15 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isFinished"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["current"]
        6 CALL                             R1 1 1
        7 JUMPIF                           R1 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 2
       10 GETTABLEKS                       R1 R1 K1 ["current"]
       12 GETUPVAL                         R2 3
       13 GETTABLEKS                       R2 R2 K2 ["Revert"]
       15 JUMPIFNOTEQ                      R0 R2 ; [+27]
       17 JUMPIFNOT                        R1 ; [+25]
       18 GETUPVAL                         R2 4
       19 JUMPIFNOT                        R2 ; [+23]
       20 GETUPVAL                         R2 2
       21 LOADNIL                          R3
       22 SETTABLEKS                       R3 R2 K1 ["current"]
       24 GETUPVAL                         R2 4
       25 GETUPVAL                         R4 5
       26 GETTABLEKS                       R4 R4 K3 ["MeshGenRevert"]
       28 LOADNIL                          R5
       29 DUPTABLE                         R6 K5 [{"requestId"}]
       30 SETTABLEKS                       R1 R6 K4 ["requestId"]
       32 NAMECALL                         R2 R2 K6 ["FireHost"]
       34 CALL                             R2 4 0
       35 GETUPVAL                         R2 1
       36 LOADNIL                          R3
       37 SETTABLEKS                       R3 R2 K1 ["current"]
       39 GETUPVAL                         R2 6
       40 LOADNIL                          R3
       41 CALL                             R2 1 0
       42 RETURN                           R0 0
       43 GETUPVAL                         R2 3
       44 GETTABLEKS                       R2 R2 K7 ["Accept"]
       46 JUMPIFNOTEQ                      R0 R2 ; [+3]
       48 GETUPVAL                         R2 7
       49 CALL                             R2 0 0
       50 RETURN                           R0 0

PROTO_13:
        0 DUPTABLE                         R0 K6 [{"prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["prompt"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K7 ["state"]
        7 SETTABLEKS                       R1 R0 K1 ["promptImages"]
        9 GETUPVAL                         R1 2
       10 SETTABLEKS                       R1 R0 K2 ["options"]
       12 GETUPVAL                         R1 3
       13 SETTABLEKS                       R1 R0 K3 ["referenceSlots"]
       15 GETUPVAL                         R1 4
       16 SETTABLEKS                       R1 R0 K4 ["selectedReferenceIndex"]
       18 GETUPVAL                         R1 5
       19 SETTABLEKS                       R1 R0 K5 ["generation"]
       21 GETUPVAL                         R1 6
       22 DUPTABLE                         R2 K12 [{"box", "attributes", "panel", "onAction"}]
       23 GETUPVAL                         R3 7
       24 GETTABLEKS                       R3 R3 K13 ["getBoxState"]
       26 MOVE                             R4 R0
       27 CALL                             R3 1 1
       28 SETTABLEKS                       R3 R2 K8 ["box"]
       30 GETUPVAL                         R3 7
       31 GETTABLEKS                       R3 R3 K14 ["toAttributes"]
       33 GETUPVAL                         R4 0
       34 GETUPVAL                         R5 2
       35 CALL                             R3 2 1
       36 SETTABLEKS                       R3 R2 K9 ["attributes"]
       38 SETTABLEKS                       R0 R2 K10 ["panel"]
       40 GETUPVAL                         R3 8
       41 SETTABLEKS                       R3 R2 K11 ["onAction"]
       43 CALL                             R1 1 0
       44 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Model"]
        3 GETTABLEKS                       R2 R2 K1 ["onSessionIntent"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 CALL                             R2 4 -1
       10 RETURN                           R2 -1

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
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R1
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLEKS                       R7 R6 K3 ["status"]
       10 JUMPIFEQKS                       R7 K4 ["Pending"] ; [+5]
       12 GETTABLEKS                       R7 R6 K3 ["status"]
       14 JUMPIFNOTEQKS                    R7 K5 ["Generating"] ; [+3]
       16 DUPTABLE                         R7 K7 [{["status"] = "Cancelled"}]
       17 SETTABLE                         R7 R1 R5
       18 FORGLOOP                         R2 2 ; [-11]
       20 RETURN                           R1 1

PROTO_23:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R1 R1 K0 ["current"]
       11 JUMPIFNOT                        R0 ; [+6]
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETTABLEKS                       R2 R0 K1 ["getSlot"]
       15 MOVE                             R3 R1
       16 CALL                             R2 1 1
       17 JUMP                             ; [+1]
       18 LOADNIL                          R2
       19 JUMPIFNOT                        R0 ; [+6]
       20 GETTABLEKS                       R3 R0 K2 ["cancel"]
       22 CALL                             R3 0 0
       23 GETUPVAL                         R3 4
       24 DUPCLOSURE                       R4 K3 [PROTO_22]
       25 CALL                             R3 1 0
       26 GETUPVAL                         R3 5
       27 LOADB                            R5 0
       28 NAMECALL                         R3 R3 K4 ["GenerateGUID"]
       30 CALL                             R3 2 1
       31 GETUPVAL                         R4 6
       32 SETTABLEKS                       R3 R4 K0 ["current"]
       34 GETUPVAL                         R4 7
       35 DUPTABLE                         R5 K9 [{"status", "startTime", "referenceImage", "maxTriangles"}]
       36 GETUPVAL                         R6 8
       37 GETTABLEKS                       R6 R6 K10 ["Generating"]
       39 SETTABLEKS                       R6 R5 K5 ["status"]
       41 GETIMPORT                        R6 K13 [os.clock]
       43 CALL                             R6 0 1
       44 SETTABLEKS                       R6 R5 K6 ["startTime"]
       46 JUMPIFNOT                        R2 ; [+3]
       47 GETTABLEKS                       R6 R2 K14 ["thumbnailTempId"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R6
       51 SETTABLEKS                       R6 R5 K7 ["referenceImage"]
       53 GETUPVAL                         R6 9
       54 GETTABLEKS                       R6 R6 K0 ["current"]
       56 GETTABLEKS                       R6 R6 K8 ["maxTriangles"]
       58 SETTABLEKS                       R6 R5 K8 ["maxTriangles"]
       60 CALL                             R4 1 0
       61 GETUPVAL                         R4 0
       62 GETUPVAL                         R6 10
       63 GETTABLEKS                       R6 R6 K15 ["MeshGenGenerate"]
       65 LOADNIL                          R7
       66 DUPTABLE                         R8 K22 [{"requestId", "sessionId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl"}]
       67 SETTABLEKS                       R3 R8 K16 ["requestId"]
       69 GETUPVAL                         R9 11
       70 SETTABLEKS                       R9 R8 K17 ["sessionId"]
       72 GETUPVAL                         R9 12
       73 GETTABLEKS                       R9 R9 K0 ["current"]
       75 SETTABLEKS                       R9 R8 K18 ["prompt"]
       77 GETUPVAL                         R9 9
       78 GETTABLEKS                       R9 R9 K0 ["current"]
       80 GETTABLEKS                       R9 R9 K19 ["output"]
       82 SETTABLEKS                       R9 R8 K19 ["output"]
       84 GETUPVAL                         R9 9
       85 GETTABLEKS                       R9 R9 K0 ["current"]
       87 GETTABLEKS                       R9 R9 K20 ["parts"]
       89 SETTABLEKS                       R9 R8 K20 ["parts"]
       91 GETUPVAL                         R9 9
       92 GETTABLEKS                       R9 R9 K0 ["current"]
       94 GETTABLEKS                       R9 R9 K8 ["maxTriangles"]
       96 SETTABLEKS                       R9 R8 K8 ["maxTriangles"]
       98 JUMPIFNOT                        R2 ; [+3]
       99 GETTABLEKS                       R9 R2 K23 ["presignedUrl"]
      101 JUMP                             ; [+1]
      102 LOADNIL                          R9
      103 SETTABLEKS                       R9 R8 K21 ["referenceImageUrl"]
      105 NAMECALL                         R4 R4 K24 ["FireHost"]
      107 CALL                             R4 4 0
      108 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["isFinished"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["current"]
        6 CALL                             R0 1 1
        7 JUMPIFNOT                        R0 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R0 2
       10 CALL                             R0 0 0
       11 GETUPVAL                         R0 3
       12 LOADNIL                          R1
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_25:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_26:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NEWTABLE                         R1 0 10
        6 GETUPVAL                         R3 3
        7 GETTABLEKS                       R3 R3 K0 ["SetPrompt"]
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K1 ["Model"]
       15 GETTABLEKS                       R5 R5 K2 ["onSessionIntent"]
       17 GETUPVAL                         R6 1
       18 GETUPVAL                         R7 2
       19 MOVE                             R8 R3
       20 MOVE                             R9 R4
       21 CALL                             R5 4 1
       22 MOVE                             R2 R5
       23 GETUPVAL                         R4 3
       24 GETTABLEKS                       R4 R4 K3 ["AddPromptImage"]
       26 GETUPVAL                         R5 6
       27 GETUPVAL                         R6 0
       28 GETTABLEKS                       R6 R6 K1 ["Model"]
       30 GETTABLEKS                       R6 R6 K2 ["onSessionIntent"]
       32 GETUPVAL                         R7 1
       33 GETUPVAL                         R8 2
       34 MOVE                             R9 R4
       35 MOVE                             R10 R5
       36 CALL                             R6 4 1
       37 MOVE                             R3 R6
       38 GETUPVAL                         R5 3
       39 GETTABLEKS                       R5 R5 K4 ["RemovePromptImage"]
       41 GETUPVAL                         R6 7
       42 GETUPVAL                         R7 0
       43 GETTABLEKS                       R7 R7 K1 ["Model"]
       45 GETTABLEKS                       R7 R7 K2 ["onSessionIntent"]
       47 GETUPVAL                         R8 1
       48 GETUPVAL                         R9 2
       49 MOVE                             R10 R5
       50 MOVE                             R11 R6
       51 CALL                             R7 4 1
       52 MOVE                             R4 R7
       53 GETUPVAL                         R6 3
       54 GETTABLEKS                       R6 R6 K5 ["SetOptions"]
       56 NEWCLOSURE                       R7 P2
       57 CAPTURE                          UPVAL U8
       58 CAPTURE                          UPVAL U9
       59 GETUPVAL                         R8 0
       60 GETTABLEKS                       R8 R8 K1 ["Model"]
       62 GETTABLEKS                       R8 R8 K2 ["onSessionIntent"]
       64 GETUPVAL                         R9 1
       65 GETUPVAL                         R10 2
       66 MOVE                             R11 R6
       67 MOVE                             R12 R7
       68 CALL                             R8 4 1
       69 MOVE                             R5 R8
       70 GETUPVAL                         R7 3
       71 GETTABLEKS                       R7 R7 K6 ["GenerateReferences"]
       73 NEWCLOSURE                       R8 P3
       74 CAPTURE                          UPVAL U4
       75 CAPTURE                          UPVAL U10
       76 CAPTURE                          UPVAL U11
       77 CAPTURE                          UPVAL U12
       78 CAPTURE                          UPVAL U13
       79 CAPTURE                          UPVAL U14
       80 CAPTURE                          UPVAL U15
       81 CAPTURE                          UPVAL U16
       82 CAPTURE                          UPVAL U0
       83 CAPTURE                          UPVAL U17
       84 CAPTURE                          UPVAL U18
       85 GETUPVAL                         R9 0
       86 GETTABLEKS                       R9 R9 K1 ["Model"]
       88 GETTABLEKS                       R9 R9 K2 ["onSessionIntent"]
       90 GETUPVAL                         R10 1
       91 GETUPVAL                         R11 2
       92 MOVE                             R12 R7
       93 MOVE                             R13 R8
       94 CALL                             R9 4 1
       95 MOVE                             R6 R9
       96 GETUPVAL                         R8 3
       97 GETTABLEKS                       R8 R8 K7 ["SelectReference"]
       99 NEWCLOSURE                       R9 P4
      100 CAPTURE                          UPVAL U19
      101 CAPTURE                          UPVAL U14
      102 GETUPVAL                         R10 0
      103 GETTABLEKS                       R10 R10 K1 ["Model"]
      105 GETTABLEKS                       R10 R10 K2 ["onSessionIntent"]
      107 GETUPVAL                         R11 1
      108 GETUPVAL                         R12 2
      109 MOVE                             R13 R8
      110 MOVE                             R14 R9
      111 CALL                             R10 4 1
      112 MOVE                             R7 R10
      113 GETUPVAL                         R9 3
      114 GETTABLEKS                       R9 R9 K8 ["Generate"]
      116 NEWCLOSURE                       R10 P5
      117 CAPTURE                          UPVAL U20
      118 CAPTURE                          UPVAL U21
      119 CAPTURE                          UPVAL U18
      120 CAPTURE                          UPVAL U22
      121 CAPTURE                          UPVAL U12
      122 CAPTURE                          UPVAL U23
      123 CAPTURE                          UPVAL U24
      124 CAPTURE                          UPVAL U25
      125 CAPTURE                          UPVAL U26
      126 CAPTURE                          UPVAL U8
      127 CAPTURE                          UPVAL U27
      128 CAPTURE                          UPVAL U2
      129 CAPTURE                          UPVAL U4
      130 GETUPVAL                         R11 0
      131 GETTABLEKS                       R11 R11 K1 ["Model"]
      133 GETTABLEKS                       R11 R11 K2 ["onSessionIntent"]
      135 GETUPVAL                         R12 1
      136 GETUPVAL                         R13 2
      137 MOVE                             R14 R9
      138 MOVE                             R15 R10
      139 CALL                             R11 4 1
      140 MOVE                             R8 R11
      141 GETUPVAL                         R10 3
      142 GETTABLEKS                       R10 R10 K9 ["Cancel"]
      144 NEWCLOSURE                       R11 P6
      145 CAPTURE                          UPVAL U0
      146 CAPTURE                          UPVAL U28
      147 CAPTURE                          UPVAL U21
      148 CAPTURE                          UPVAL U25
      149 GETUPVAL                         R12 0
      150 GETTABLEKS                       R12 R12 K1 ["Model"]
      152 GETTABLEKS                       R12 R12 K2 ["onSessionIntent"]
      154 GETUPVAL                         R13 1
      155 GETUPVAL                         R14 2
      156 MOVE                             R15 R10
      157 MOVE                             R16 R11
      158 CALL                             R12 4 1
      159 MOVE                             R9 R12
      160 GETUPVAL                         R11 3
      161 GETTABLEKS                       R11 R11 K10 ["Discard"]
      163 GETUPVAL                         R12 29
      164 GETUPVAL                         R13 0
      165 GETTABLEKS                       R13 R13 K1 ["Model"]
      167 GETTABLEKS                       R13 R13 K2 ["onSessionIntent"]
      169 GETUPVAL                         R14 1
      170 GETUPVAL                         R15 2
      171 MOVE                             R16 R11
      172 MOVE                             R17 R12
      173 CALL                             R13 4 1
      174 MOVE                             R10 R13
      175 MOVE                             R11 R0
      176 GETUPVAL                         R12 3
      177 GETTABLEKS                       R12 R12 K11 ["Close"]
      179 GETUPVAL                         R13 30
      180 CALL                             R11 2 -1
      181 SETLIST                          R1 R2 -1 [1]
      183 NEWCLOSURE                       R2 P7
      184 CAPTURE                          VAL R1
      185 RETURN                           R2 1

PROTO_27:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        7 MOVE                             R3 R1
        8 LOADK                            R4 K1 ["A mesh generation session needs its reference images"]
        9 GETIMPORT                        R2 K3 [assert]
       11 CALL                             R2 2 0
       12 GETTABLEKS                       R2 R1 K4 ["plugin"]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 2
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R0 K5 ["sessionId"]
       21 GETTABLEKS                       R5 R0 K6 ["report"]
       23 GETTABLEKS                       R6 R0 K7 ["remove"]
       25 GETTABLEKS                       R7 R0 K8 ["close"]
       27 GETUPVAL                         R8 3
       28 GETTABLEKS                       R8 R8 K9 ["fromAttributes"]
       30 GETTABLEKS                       R9 R0 K10 ["attributes"]
       32 CALL                             R8 1 2
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K11 ["useState"]
       36 MOVE                             R11 R8
       37 CALL                             R10 1 2
       38 GETUPVAL                         R12 4
       39 GETTABLEKS                       R13 R1 K12 ["promptImageServices"]
       41 DUPTABLE                         R14 K14 [{"maxCount"}]
       42 GETUPVAL                         R15 3
       43 GETTABLEKS                       R15 R15 K15 ["MAX_PROMPT_IMAGES"]
       45 SETTABLEKS                       R15 R14 K13 ["maxCount"]
       47 CALL                             R12 2 1
       48 GETUPVAL                         R13 0
       49 GETTABLEKS                       R13 R13 K11 ["useState"]
       51 MOVE                             R14 R9
       52 CALL                             R13 1 2
       53 GETUPVAL                         R15 0
       54 GETTABLEKS                       R15 R15 K11 ["useState"]
       56 GETUPVAL                         R16 5
       57 CALL                             R15 1 2
       58 GETUPVAL                         R17 0
       59 GETTABLEKS                       R17 R17 K11 ["useState"]
       61 LOADNIL                          R18
       62 CALL                             R17 1 2
       63 GETUPVAL                         R19 0
       64 GETTABLEKS                       R19 R19 K11 ["useState"]
       66 LOADNIL                          R20
       67 CALL                             R19 1 2
       68 GETUPVAL                         R21 0
       69 GETTABLEKS                       R21 R21 K16 ["useRef"]
       71 MOVE                             R22 R10
       72 CALL                             R21 1 1
       73 GETUPVAL                         R22 0
       74 GETTABLEKS                       R22 R22 K16 ["useRef"]
       76 MOVE                             R23 R13
       77 CALL                             R22 1 1
       78 GETUPVAL                         R23 0
       79 GETTABLEKS                       R23 R23 K16 ["useRef"]
       81 MOVE                             R24 R15
       82 CALL                             R23 1 1
       83 GETUPVAL                         R24 0
       84 GETTABLEKS                       R24 R24 K16 ["useRef"]
       86 MOVE                             R25 R17
       87 CALL                             R24 1 1
       88 GETUPVAL                         R25 0
       89 GETTABLEKS                       R25 R25 K16 ["useRef"]
       91 LOADNIL                          R26
       92 CALL                             R25 1 1
       93 GETUPVAL                         R26 0
       94 GETTABLEKS                       R26 R26 K16 ["useRef"]
       96 LOADNIL                          R27
       97 CALL                             R26 1 1
       98 GETUPVAL                         R27 0
       99 GETTABLEKS                       R27 R27 K16 ["useRef"]
      101 GETTABLEKS                       R28 R12 K17 ["state"]
      103 CALL                             R27 1 1
      104 GETTABLEKS                       R28 R12 K17 ["state"]
      106 SETTABLEKS                       R28 R27 K18 ["current"]
      108 GETUPVAL                         R28 0
      109 GETTABLEKS                       R28 R28 K16 ["useRef"]
      111 MOVE                             R29 R19
      112 CALL                             R28 1 1
      113 SETTABLEKS                       R19 R28 K18 ["current"]
      115 GETTABLEKS                       R29 R1 K19 ["createOrchestrator"]
      117 GETTABLEKS                       R30 R12 K20 ["pick"]
      119 GETTABLEKS                       R31 R12 K7 ["remove"]
      121 GETTABLEKS                       R32 R12 K21 ["getContents"]
      123 GETUPVAL                         R33 0
      124 GETTABLEKS                       R33 R33 K22 ["useCallback"]
      126 NEWCLOSURE                       R34 P0
      127 CAPTURE                          VAL R23
      128 CAPTURE                          VAL R16
      129 NEWTABLE                         R35 0 0
      131 CALL                             R33 2 1
      132 GETUPVAL                         R34 0
      133 GETTABLEKS                       R34 R34 K22 ["useCallback"]
      135 NEWCLOSURE                       R35 P1
      136 CAPTURE                          VAL R24
      137 CAPTURE                          VAL R18
      138 NEWTABLE                         R36 0 0
      140 CALL                             R34 2 1
      141 GETUPVAL                         R35 0
      142 GETTABLEKS                       R35 R35 K22 ["useCallback"]
      144 NEWCLOSURE                       R36 P2
      145 CAPTURE                          VAL R25
      146 NEWTABLE                         R37 0 0
      148 CALL                             R35 2 1
      149 GETUPVAL                         R36 0
      150 GETTABLEKS                       R36 R36 K22 ["useCallback"]
      152 NEWCLOSURE                       R37 P3
      153 CAPTURE                          VAL R26
      154 CAPTURE                          VAL R3
      155 CAPTURE                          UPVAL U6
      156 NEWTABLE                         R38 0 1
      158 MOVE                             R39 R3
      159 SETLIST                          R38 R39 1 [1]
      161 CALL                             R36 2 1
      162 GETUPVAL                         R37 0
      163 GETTABLEKS                       R37 R37 K23 ["useEffect"]
      165 NEWCLOSURE                       R38 P4
      166 CAPTURE                          VAL R35
      167 CAPTURE                          VAL R36
      168 NEWTABLE                         R39 0 2
      170 MOVE                             R40 R35
      171 MOVE                             R41 R36
      172 SETLIST                          R39 R40 2 [1]
      174 CALL                             R37 2 0
      175 GETUPVAL                         R37 0
      176 GETTABLEKS                       R37 R37 K23 ["useEffect"]
      178 NEWCLOSURE                       R38 P5
      179 CAPTURE                          VAL R3
      180 CAPTURE                          UPVAL U6
      181 CAPTURE                          VAL R26
      182 CAPTURE                          VAL R20
      183 NEWTABLE                         R39 0 1
      185 MOVE                             R40 R3
      186 SETLIST                          R39 R40 1 [1]
      188 CALL                             R37 2 0
      189 GETUPVAL                         R37 0
      190 GETTABLEKS                       R37 R37 K22 ["useCallback"]
      192 NEWCLOSURE                       R38 P6
      193 CAPTURE                          UPVAL U3
      194 CAPTURE                          VAL R28
      195 CAPTURE                          VAL R26
      196 CAPTURE                          UPVAL U7
      197 CAPTURE                          VAL R3
      198 CAPTURE                          UPVAL U6
      199 CAPTURE                          VAL R20
      200 CAPTURE                          VAL R6
      201 NEWTABLE                         R39 0 2
      203 MOVE                             R40 R3
      204 MOVE                             R41 R6
      205 SETLIST                          R39 R40 2 [1]
      207 CALL                             R37 2 1
      208 GETUPVAL                         R38 0
      209 GETTABLEKS                       R38 R38 K23 ["useEffect"]
      211 NEWCLOSURE                       R39 P7
      212 CAPTURE                          VAL R10
      213 CAPTURE                          VAL R12
      214 CAPTURE                          VAL R13
      215 CAPTURE                          VAL R15
      216 CAPTURE                          VAL R17
      217 CAPTURE                          VAL R19
      218 CAPTURE                          VAL R5
      219 CAPTURE                          UPVAL U3
      220 CAPTURE                          VAL R37
      221 NEWTABLE                         R40 0 8
      223 MOVE                             R41 R5
      224 MOVE                             R42 R37
      225 MOVE                             R43 R10
      226 GETTABLEKS                       R44 R12 K17 ["state"]
      228 MOVE                             R45 R13
      229 MOVE                             R46 R15
      230 MOVE                             R47 R17
      231 MOVE                             R48 R19
      232 SETLIST                          R40 R41 8 [1]
      234 CALL                             R38 2 0
      235 GETUPVAL                         R38 0
      236 GETTABLEKS                       R38 R38 K23 ["useEffect"]
      238 NEWCLOSURE                       R39 P8
      239 CAPTURE                          UPVAL U3
      240 CAPTURE                          VAL R2
      241 CAPTURE                          VAL R4
      242 CAPTURE                          UPVAL U8
      243 CAPTURE                          VAL R21
      244 CAPTURE                          VAL R11
      245 CAPTURE                          VAL R30
      246 CAPTURE                          VAL R31
      247 CAPTURE                          VAL R22
      248 CAPTURE                          VAL R14
      249 CAPTURE                          VAL R27
      250 CAPTURE                          VAL R35
      251 CAPTURE                          VAL R33
      252 CAPTURE                          UPVAL U5
      253 CAPTURE                          VAL R34
      254 CAPTURE                          VAL R32
      255 CAPTURE                          VAL R29
      256 CAPTURE                          UPVAL U9
      257 CAPTURE                          VAL R25
      258 CAPTURE                          VAL R23
      259 CAPTURE                          VAL R3
      260 CAPTURE                          VAL R36
      261 CAPTURE                          VAL R24
      262 CAPTURE                          UPVAL U10
      263 CAPTURE                          VAL R26
      264 CAPTURE                          VAL R20
      265 CAPTURE                          UPVAL U11
      266 CAPTURE                          UPVAL U6
      267 CAPTURE                          VAL R28
      268 CAPTURE                          VAL R6
      269 CAPTURE                          VAL R7
      270 NEWTABLE                         R40 0 13
      272 MOVE                             R41 R2
      273 MOVE                             R42 R4
      274 MOVE                             R43 R3
      275 MOVE                             R44 R7
      276 MOVE                             R45 R6
      277 MOVE                             R46 R29
      278 MOVE                             R47 R35
      279 MOVE                             R48 R36
      280 MOVE                             R49 R33
      281 MOVE                             R50 R34
      282 MOVE                             R51 R30
      283 MOVE                             R52 R31
      284 MOVE                             R53 R32
      285 SETLIST                          R40 R41 13 [1]
      287 CALL                             R38 2 0
      288 LOADNIL                          R38
      289 RETURN                           R38 1

PROTO_28:
        0 DUPTABLE                         R0 K3 [{"plugin", "createOrchestrator", "promptImageServices"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["plugin"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["createOrchestrator"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K4 ["PromptImageServices"]
       10 JUMPIF                           R1 ; [+3]
       11 GETUPVAL                         R1 3
       12 GETUPVAL                         R2 0
       13 CALL                             R1 1 1
       14 SETTABLEKS                       R1 R0 K2 ["promptImageServices"]
       16 RETURN                           R0 1

PROTO_29:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Model"]
        3 GETTABLEKS                       R2 R2 K1 ["publishPopup"]
        5 GETUPVAL                         R3 1
        6 DUPTABLE                         R4 K5 [{"sessionId", "panel", "editSessionId"}]
        7 SETTABLEKS                       R0 R4 K2 ["sessionId"]
        9 SETTABLEKS                       R1 R4 K3 ["panel"]
       11 GETUPVAL                         R5 2
       12 SETTABLEKS                       R5 R4 K4 ["editSessionId"]
       14 CALL                             R2 2 0
       15 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R3 R0 K1 ["CreateReferenceOrchestrator"]
        6 JUMPIF                           R3 ; [+1]
        7 GETUPVAL                         R3 1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K2 ["useMemo"]
       11 NEWCLOSURE                       R5 P0
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R3
       14 CAPTURE                          VAL R0
       15 CAPTURE                          UPVAL U3
       16 NEWTABLE                         R6 0 3
       18 MOVE                             R7 R1
       19 MOVE                             R8 R3
       20 GETTABLEKS                       R9 R0 K3 ["PromptImageServices"]
       22 SETLIST                          R6 R7 3 [1]
       24 CALL                             R4 2 1
       25 GETUPVAL                         R5 2
       26 GETTABLEKS                       R5 R5 K4 ["useCallback"]
       28 NEWCLOSURE                       R6 P1
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R2
       32 NEWTABLE                         R7 0 2
       34 MOVE                             R8 R1
       35 MOVE                             R9 R2
       36 SETLIST                          R7 R8 2 [1]
       38 CALL                             R5 2 1
       39 GETUPVAL                         R6 2
       40 GETTABLEKS                       R6 R6 K5 ["createElement"]
       42 GETUPVAL                         R7 5
       43 GETTABLEKS                       R7 R7 K6 ["Provider"]
       45 DUPTABLE                         R8 K8 [{"value"}]
       46 SETTABLEKS                       R4 R8 K7 ["value"]
       48 DUPTABLE                         R9 K10 [{"Sessions"}]
       49 GETUPVAL                         R10 2
       50 GETTABLEKS                       R10 R10 K5 ["createElement"]
       52 GETUPVAL                         R11 6
       53 DUPTABLE                         R12 K17 [{"Plugin", "Channel", "EditSessionId", "StartTriggered", "NewAttributes", "Session", "PublishPanel"}]
       54 SETTABLEKS                       R1 R12 K0 ["Plugin"]
       56 GETUPVAL                         R13 4
       57 GETTABLEKS                       R13 R13 K18 ["BoxSessions"]
       59 SETTABLEKS                       R13 R12 K11 ["Channel"]
       61 SETTABLEKS                       R2 R12 K12 ["EditSessionId"]
       63 GETTABLEKS                       R13 R0 K19 ["MeshGenActionTriggered"]
       65 SETTABLEKS                       R13 R12 K13 ["StartTriggered"]
       67 GETUPVAL                         R13 7
       68 SETTABLEKS                       R13 R12 K14 ["NewAttributes"]
       70 GETUPVAL                         R13 8
       71 SETTABLEKS                       R13 R12 K15 ["Session"]
       73 SETTABLEKS                       R5 R12 K16 ["PublishPanel"]
       75 CALL                             R10 2 1
       76 SETTABLEKS                       R10 R9 K9 ["Sessions"]
       78 CALL                             R6 3 -1
       79 RETURN                           R6 -1

PROTO_31:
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
       29 GETTABLEKS                       R5 R1 K13 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Util"]
       33 GETTABLEKS                       R5 R5 K15 ["BoxSessionsViewModel"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K13 ["Src"]
       40 GETTABLEKS                       R6 R6 K16 ["Networking"]
       42 GETTABLEKS                       R6 R6 K17 ["Events"]
       44 CALL                             R5 1 1
       45 GETIMPORT                        R6 K9 [require]
       47 GETTABLEKS                       R7 R1 K13 ["Src"]
       49 GETTABLEKS                       R7 R7 K14 ["Util"]
       51 GETTABLEKS                       R7 R7 K18 ["MeshGenViewModel"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K9 [require]
       56 GETTABLEKS                       R8 R1 K13 ["Src"]
       58 GETTABLEKS                       R8 R8 K19 ["Contexts"]
       60 GETTABLEKS                       R8 R8 K20 ["NetworkingContext"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R1 K13 ["Src"]
       67 GETTABLEKS                       R9 R9 K19 ["Contexts"]
       69 GETTABLEKS                       R9 R9 K21 ["ReferenceImageContext"]
       71 CALL                             R8 1 1
       72 GETIMPORT                        R9 K9 [require]
       74 GETTABLEKS                       R10 R1 K13 ["Src"]
       76 GETTABLEKS                       R10 R10 K22 ["Guest"]
       78 GETTABLEKS                       R10 R10 K23 ["buildImageSelectionServices"]
       80 CALL                             R9 1 1
       81 GETIMPORT                        R10 K9 [require]
       83 GETTABLEKS                       R11 R1 K13 ["Src"]
       85 GETTABLEKS                       R11 R11 K22 ["Guest"]
       87 GETTABLEKS                       R11 R11 K24 ["createReferenceImageService"]
       89 CALL                             R10 1 1
       90 GETIMPORT                        R11 K9 [require]
       92 GETTABLEKS                       R12 R1 K25 ["Bin"]
       94 GETTABLEKS                       R12 R12 K26 ["Common"]
       96 GETTABLEKS                       R12 R12 K27 ["defineLuaFlags"]
       98 CALL                             R11 1 1
       99 GETIMPORT                        R12 K9 [require]
      101 GETTABLEKS                       R13 R1 K13 ["Src"]
      103 GETTABLEKS                       R13 R13 K28 ["Hooks"]
      105 GETTABLEKS                       R13 R13 K29 ["useHostSessionId"]
      107 CALL                             R12 1 1
      108 GETIMPORT                        R13 K9 [require]
      110 GETTABLEKS                       R14 R1 K13 ["Src"]
      112 GETTABLEKS                       R14 R14 K30 ["Standalone"]
      114 GETTABLEKS                       R14 R14 K31 ["BoxSessions"]
      116 CALL                             R13 1 1
      117 GETTABLEKS                       R14 R6 K32 ["Intents"]
      119 GETTABLEKS                       R15 R2 K33 ["Gen3dTypes"]
      121 GETTABLEKS                       R15 R15 K34 ["Enums"]
      123 GETTABLEKS                       R15 R15 K35 ["PreviewState"]
      125 GETTABLEKS                       R16 R4 K36 ["ResultActions"]
      127 GETTABLEKS                       R17 R2 K37 ["ImageAttachmentOps"]
      129 GETTABLEKS                       R17 R17 K38 ["toImageEntries"]
      131 GETTABLEKS                       R18 R2 K28 ["Hooks"]
      133 GETTABLEKS                       R18 R18 K39 ["useImageAttachments"]
      135 GETIMPORT                        R19 K42 [table.freeze]
      137 NEWTABLE                         R20 0 0
      139 CALL                             R19 1 1
      140 GETIMPORT                        R20 K42 [table.freeze]
      142 GETTABLEKS                       R21 R6 K43 ["toAttributes"]
      144 LOADK                            R22 K44 [""]
      145 GETTABLEKS                       R23 R6 K45 ["DEFAULT_OPTIONS"]
      147 CALL                             R21 2 -1
      148 CALL                             R20 -1 1
      149 DUPCLOSURE                       R21 K46 [PROTO_0]
      150 CAPTURE                          VAL R2
      151 CAPTURE                          VAL R9
      152 CAPTURE                          VAL R11
      153 DUPCLOSURE                       R22 K47 [PROTO_1]
      154 DUPCLOSURE                       R23 K48 [PROTO_27]
      155 CAPTURE                          VAL R3
      156 CAPTURE                          VAL R8
      157 CAPTURE                          VAL R7
      158 CAPTURE                          VAL R6
      159 CAPTURE                          VAL R18
      160 CAPTURE                          VAL R19
      161 CAPTURE                          VAL R5
      162 CAPTURE                          VAL R16
      163 CAPTURE                          VAL R14
      164 CAPTURE                          VAL R17
      165 CAPTURE                          VAL R0
      166 CAPTURE                          VAL R15
      167 DUPCLOSURE                       R24 K49 [PROTO_30]
      168 CAPTURE                          VAL R12
      169 CAPTURE                          VAL R21
      170 CAPTURE                          VAL R3
      171 CAPTURE                          VAL R10
      172 CAPTURE                          VAL R6
      173 CAPTURE                          VAL R8
      174 CAPTURE                          VAL R13
      175 CAPTURE                          VAL R20
      176 CAPTURE                          VAL R23
      177 DUPCLOSURE                       R25 K50 [PROTO_31]
      178 CAPTURE                          VAL R3
      179 CAPTURE                          VAL R7
      180 CAPTURE                          VAL R24
      181 RETURN                           R25 1
