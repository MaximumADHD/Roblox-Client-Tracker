PROTO_0:
        0 DUPTABLE                         R0 K13 [{[1] = "Idle", ["requestId"] = "", ["prompt"] = "", ["model"] = "", ["autoSelectView"] = True, ["slots"], ["pickedSlotIndex"] = , ["errorMessage"] = , ["failureReason"] = }]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K8 ["slots"]
        5 RETURN                           R0 1

PROTO_1:
        0 NEWTABLE                         R0 0 0
        2 LOADN                            R3 1
        3 LOADN                            R1 3
        4 LOADN                            R2 1
        5 FORNPREP                         R1
        6 DUPTABLE                         R6 K3 [{[1], ["status"] = "Pending"}]
        7 SETTABLEKS                       R3 R6 K0 ["index"]
        9 FASTCALL2                        TABLE_INSERT R0 R6 ; [+4]
       11 MOVE                             R5 R0
       12 GETIMPORT                        R4 K6 [table.insert]
       14 CALL                             R4 2 0
       15 FORNLOOP                         R1
       16 RETURN                           R0 1

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["Ready"] ; [+3]
        2 LOADK                            R1 K0 ["Ready"]
        3 RETURN                           R1 1
        4 JUMPIFEQKS                       R0 K1 ["Failed"] ; [+3]
        6 JUMPIFNOTEQKS                    R0 K2 ["Cancelled"] ; [+3]
        8 LOADK                            R1 K1 ["Failed"]
        9 RETURN                           R1 1
       10 JUMPIFNOTEQKS                    R0 K3 ["Generating"] ; [+3]
       12 LOADK                            R1 K4 ["Downloading"]
       13 RETURN                           R1 1
       14 LOADK                            R1 K5 ["Pending"]
       15 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["thumbnailTempId"]
        2 GETTABLEKS                       R2 R0 K1 ["thumbnailBase64"]
        4 DUPTABLE                         R3 K14 [{["index"], ["status"], ["presignedUrl"], ["imageId"], ["imageBase64"], ["mimeType"] = "image/png", ["errorMessage"], ["failureReason"], ["cameraExtrinsic"], ["cameraIntrinsic"], ["texturePreviewReference"]}]
        5 GETTABLEKS                       R4 R0 K2 ["index"]
        7 SETTABLEKS                       R4 R3 K2 ["index"]
        9 GETTABLEKS                       R5 R0 K3 ["status"]
       11 JUMPIFNOTEQKS                    R5 K15 ["Ready"] ; [+3]
       13 LOADK                            R4 K15 ["Ready"]
       14 JUMP                             ; [+11]
       15 JUMPIFEQKS                       R5 K16 ["Failed"] ; [+3]
       17 JUMPIFNOTEQKS                    R5 K17 ["Cancelled"] ; [+3]
       19 LOADK                            R4 K16 ["Failed"]
       20 JUMP                             ; [+5]
       21 JUMPIFNOTEQKS                    R5 K18 ["Generating"] ; [+3]
       23 LOADK                            R4 K19 ["Downloading"]
       24 JUMP                             ; [+1]
       25 LOADK                            R4 K20 ["Pending"]
       26 SETTABLEKS                       R4 R3 K3 ["status"]
       28 GETTABLEKS                       R4 R0 K4 ["presignedUrl"]
       30 SETTABLEKS                       R4 R3 K4 ["presignedUrl"]
       32 SETTABLEKS                       R1 R3 K5 ["imageId"]
       34 SETTABLEKS                       R2 R3 K6 ["imageBase64"]
       36 GETTABLEKS                       R4 R0 K9 ["errorMessage"]
       38 SETTABLEKS                       R4 R3 K9 ["errorMessage"]
       40 GETTABLEKS                       R5 R0 K3 ["status"]
       42 JUMPIFNOTEQKS                    R5 K16 ["Failed"] ; [+10]
       44 GETUPVAL                         R4 0
       45 GETTABLEKS                       R4 R4 K21 ["GenerationUtils"]
       47 GETTABLEKS                       R4 R4 K22 ["classifyFailureReason"]
       49 GETTABLEKS                       R5 R0 K9 ["errorMessage"]
       51 CALL                             R4 1 1
       52 JUMP                             ; [+1]
       53 LOADNIL                          R4
       54 SETTABLEKS                       R4 R3 K10 ["failureReason"]
       56 GETTABLEKS                       R4 R0 K11 ["cameraExtrinsic"]
       58 SETTABLEKS                       R4 R3 K11 ["cameraExtrinsic"]
       60 GETTABLEKS                       R4 R0 K12 ["cameraIntrinsic"]
       62 SETTABLEKS                       R4 R3 K12 ["cameraIntrinsic"]
       64 GETTABLEKS                       R4 R0 K13 ["texturePreviewReference"]
       66 SETTABLEKS                       R4 R3 K13 ["texturePreviewReference"]
       68 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["requestId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFEQ                         R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["current"]
        3 GETTABLE                         R2 R3 R0
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 GETUPVAL                         R3 1
        7 MOVE                             R4 R2
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R1
       11 CALL                             R3 2 0
       12 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 LOADNIL                          R1
        4 LOADNIL                          R2
        5 FORGPREP                         R0
        6 GETTABLEKS                       R5 R4 K1 ["cancel"]
        8 CALL                             R5 0 0
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K0 ["current"]
       12 LOADNIL                          R6
       13 SETTABLE                         R6 R5 R3
       14 FORGLOOP                         R0 2 ; [-9]
       16 RETURN                           R0 0

PROTO_8:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ok"]
        3 JUMPIFNOT                        R1 ; [+14]
        4 GETIMPORT                        R1 K3 [table.clone]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 LOADK                            R2 K4 ["Inserting"]
        9 SETTABLEKS                       R2 R1 K5 ["stage"]
       11 LOADNIL                          R2
       12 SETTABLEKS                       R2 R1 K6 ["errorMessage"]
       14 LOADNIL                          R2
       15 SETTABLEKS                       R2 R1 K7 ["failureReason"]
       17 RETURN                           R1 1
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K6 ["errorMessage"]
       21 ORK                              R1 R2 K8 ["Texture generation failed"]
       22 DUPTABLE                         R2 K17 [{["stage"] = "Failed", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"], ["errorMessage"], ["failureReason"]}]
       23 GETTABLEKS                       R3 R0 K10 ["requestId"]
       25 SETTABLEKS                       R3 R2 K10 ["requestId"]
       27 GETTABLEKS                       R3 R0 K11 ["prompt"]
       29 SETTABLEKS                       R3 R2 K11 ["prompt"]
       31 GETTABLEKS                       R3 R0 K12 ["model"]
       33 SETTABLEKS                       R3 R2 K12 ["model"]
       35 GETTABLEKS                       R3 R0 K13 ["autoSelectView"]
       37 SETTABLEKS                       R3 R2 K13 ["autoSelectView"]
       39 GETTABLEKS                       R3 R0 K14 ["keepExistingUv"]
       41 SETTABLEKS                       R3 R2 K14 ["keepExistingUv"]
       43 GETTABLEKS                       R3 R0 K15 ["slots"]
       45 SETTABLEKS                       R3 R2 K15 ["slots"]
       47 GETTABLEKS                       R3 R0 K16 ["pickedSlotIndex"]
       49 SETTABLEKS                       R3 R2 K16 ["pickedSlotIndex"]
       51 SETTABLEKS                       R1 R2 K6 ["errorMessage"]
       53 GETUPVAL                         R3 1
       54 GETTABLEKS                       R3 R3 K18 ["GenerationUtils"]
       56 GETTABLEKS                       R3 R3 K19 ["classifyFailureReason"]
       58 MOVE                             R4 R1
       59 CALL                             R3 1 1
       60 SETTABLEKS                       R3 R2 K7 ["failureReason"]
       62 RETURN                           R2 1

PROTO_10:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R1 K3 ["requestId"]
       18 GETTABLEKS                       R3 R1 K5 ["ok"]
       20 JUMPIFNOT                        R3 ; [+16]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K6 ["current"]
       24 GETTABLE                         R3 R4 R2
       25 JUMPIFNOT                        R3 ; [+11]
       26 GETUPVAL                         R3 1
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K7 ["InsertTexturedModel"]
       30 LOADNIL                          R6
       31 DUPTABLE                         R7 K8 [{"requestId"}]
       32 SETTABLEKS                       R2 R7 K3 ["requestId"]
       34 NAMECALL                         R3 R3 K9 ["FireHost"]
       36 CALL                             R3 4 0
       37 NEWCLOSURE                       R3 P0
       38 CAPTURE                          VAL R1
       39 CAPTURE                          UPVAL U3
       40 GETUPVAL                         R5 0
       41 GETTABLEKS                       R5 R5 K6 ["current"]
       43 GETTABLE                         R4 R5 R2
       44 JUMPIF                           R4 ; [+1]
       45 RETURN                           R0 0
       46 GETUPVAL                         R5 4
       47 MOVE                             R6 R4
       48 NEWCLOSURE                       R7 P1
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R3
       51 CALL                             R5 2 0
       52 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ok"]
        3 JUMPIFNOT                        R1 ; [+3]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 1
        6 RETURN                           R1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["errorMessage"]
       10 ORK                              R1 R2 K1 ["Insertion failed"]
       11 DUPTABLE                         R2 K13 [{["stage"] = "Failed", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"], ["errorMessage"], ["failureReason"]}]
       12 GETTABLEKS                       R3 R0 K5 ["requestId"]
       14 SETTABLEKS                       R3 R2 K5 ["requestId"]
       16 GETTABLEKS                       R3 R0 K6 ["prompt"]
       18 SETTABLEKS                       R3 R2 K6 ["prompt"]
       20 GETTABLEKS                       R3 R0 K7 ["model"]
       22 SETTABLEKS                       R3 R2 K7 ["model"]
       24 GETTABLEKS                       R3 R0 K8 ["autoSelectView"]
       26 SETTABLEKS                       R3 R2 K8 ["autoSelectView"]
       28 GETTABLEKS                       R3 R0 K9 ["keepExistingUv"]
       30 SETTABLEKS                       R3 R2 K9 ["keepExistingUv"]
       32 GETTABLEKS                       R3 R0 K10 ["slots"]
       34 SETTABLEKS                       R3 R2 K10 ["slots"]
       36 GETTABLEKS                       R3 R0 K11 ["pickedSlotIndex"]
       38 SETTABLEKS                       R3 R2 K11 ["pickedSlotIndex"]
       40 SETTABLEKS                       R1 R2 K2 ["errorMessage"]
       42 GETUPVAL                         R3 2
       43 GETTABLEKS                       R3 R3 K14 ["GenerationUtils"]
       45 GETTABLEKS                       R3 R3 K15 ["classifyFailureReason"]
       47 MOVE                             R4 R1
       48 CALL                             R3 1 1
       49 SETTABLEKS                       R3 R2 K12 ["failureReason"]
       51 RETURN                           R2 1

PROTO_12:
        0 FASTCALL1                        TYPEOF R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [typeof]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R1 K3 ["requestId"]
        9 FASTCALL1                        TYPEOF R3 ; [+2]
       10 GETIMPORT                        R2 K1 [typeof]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       15 RETURN                           R0 0
       16 GETTABLEKS                       R2 R1 K3 ["requestId"]
       18 NEWCLOSURE                       R3 P0
       19 CAPTURE                          VAL R1
       20 CAPTURE                          UPVAL U0
       21 CAPTURE                          UPVAL U1
       22 GETUPVAL                         R5 2
       23 GETTABLEKS                       R5 R5 K5 ["current"]
       25 GETTABLE                         R4 R5 R2
       26 JUMPIF                           R4 ; [+1]
       27 JUMP                             ; [+6]
       28 GETUPVAL                         R5 3
       29 MOVE                             R6 R4
       30 NEWCLOSURE                       R7 P1
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R3
       33 CALL                             R5 2 0
       34 GETUPVAL                         R3 2
       35 GETTABLEKS                       R3 R3 K5 ["current"]
       37 LOADNIL                          R4
       38 SETTABLE                         R4 R3 R2
       39 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["stage"]
        2 JUMPIFEQKS                       R1 K1 ["GeneratingTexture"] ; [+2]
        4 RETURN                           R0 1
        5 GETIMPORT                        R1 K4 [table.clone]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K5 ["textureGenerationId"]
       12 SETTABLEKS                       R2 R1 K5 ["textureGenerationId"]
       14 RETURN                           R1 1

PROTO_14:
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
       15 GETTABLEKS                       R3 R1 K5 ["textureGenerationId"]
       17 FASTCALL1                        TYPEOF R3 ; [+2]
       18 GETIMPORT                        R2 K1 [typeof]
       20 CALL                             R2 1 1
       21 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       23 RETURN                           R0 0
       24 GETTABLEKS                       R2 R1 K3 ["requestId"]
       26 NEWCLOSURE                       R3 P0
       27 CAPTURE                          VAL R1
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K6 ["current"]
       31 GETTABLE                         R4 R5 R2
       32 JUMPIF                           R4 ; [+1]
       33 RETURN                           R0 0
       34 GETUPVAL                         R5 1
       35 MOVE                             R6 R4
       36 NEWCLOSURE                       R7 P1
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R3
       39 CALL                             R5 2 0
       40 RETURN                           R0 0

PROTO_15:
        0 DUPTABLE                         R1 K13 [{[1] = "GeneratingTexture", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"] = , ["texturingStartTime"], ["errorMessage"] = , ["failureReason"] = }]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K2 ["requestId"]
        4 GETTABLEKS                       R2 R0 K3 ["prompt"]
        6 SETTABLEKS                       R2 R1 K3 ["prompt"]
        8 GETTABLEKS                       R2 R0 K4 ["model"]
       10 SETTABLEKS                       R2 R1 K4 ["model"]
       12 GETTABLEKS                       R2 R0 K5 ["autoSelectView"]
       14 SETTABLEKS                       R2 R1 K5 ["autoSelectView"]
       16 GETTABLEKS                       R2 R0 K6 ["keepExistingUv"]
       18 SETTABLEKS                       R2 R1 K6 ["keepExistingUv"]
       20 NEWTABLE                         R2 0 0
       22 SETTABLEKS                       R2 R1 K7 ["slots"]
       24 GETIMPORT                        R2 K16 [os.clock]
       26 CALL                             R2 0 1
       27 SETTABLEKS                       R2 R1 K10 ["texturingStartTime"]
       29 RETURN                           R1 1

PROTO_16:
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
       15 GETTABLEKS                       R3 R1 K5 ["selectedUniqueId"]
       17 FASTCALL1                        TYPEOF R3 ; [+2]
       18 GETIMPORT                        R2 K1 [typeof]
       20 CALL                             R2 1 1
       21 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       23 RETURN                           R0 0
       24 GETTABLEKS                       R2 R1 K3 ["requestId"]
       26 GETTABLEKS                       R3 R1 K5 ["selectedUniqueId"]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K6 ["current"]
       31 SETTABLE                         R3 R4 R2
       32 GETUPVAL                         R4 1
       33 MOVE                             R5 R3
       34 NEWCLOSURE                       R6 P0
       35 CAPTURE                          VAL R2
       36 CALL                             R4 2 0
       37 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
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

PROTO_18:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["TextureGenerationComplete"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       15 CALL                             R0 3 2
       16 GETUPVAL                         R2 0
       17 GETUPVAL                         R4 1
       18 GETTABLEKS                       R4 R4 K2 ["InsertComplete"]
       20 NEWCLOSURE                       R5 P1
       21 CAPTURE                          UPVAL U5
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U4
       25 NAMECALL                         R2 R2 K1 ["OnGuestEvent"]
       27 CALL                             R2 3 2
       28 GETUPVAL                         R4 0
       29 GETUPVAL                         R6 1
       30 GETTABLEKS                       R6 R6 K3 ["TextureGenerationStarted"]
       32 NEWCLOSURE                       R7 P2
       33 CAPTURE                          UPVAL U2
       34 CAPTURE                          UPVAL U4
       35 NAMECALL                         R4 R4 K1 ["OnGuestEvent"]
       37 CALL                             R4 3 2
       38 GETUPVAL                         R6 0
       39 GETUPVAL                         R8 1
       40 GETTABLEKS                       R8 R8 K4 ["TextureUpgradeStarted"]
       42 NEWCLOSURE                       R9 P3
       43 CAPTURE                          UPVAL U2
       44 CAPTURE                          UPVAL U4
       45 NAMECALL                         R6 R6 K1 ["OnGuestEvent"]
       47 CALL                             R6 3 2
       48 NEWCLOSURE                       R8 P4
       49 CAPTURE                          VAL R1
       50 CAPTURE                          VAL R3
       51 CAPTURE                          VAL R5
       52 CAPTURE                          VAL R7
       53 RETURN                           R8 1

PROTO_19:
        0 GETTABLEKS                       R1 R0 K0 ["texturePreviewId"]
        2 GETUPVAL                         R2 0
        3 JUMPIFNOTEQ                      R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K3 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 0
       11 SETTABLEKS                       R2 R1 K0 ["texturePreviewId"]
       13 RETURN                           R1 1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 GETUPVAL                         R4 1
        4 GETTABLEKS                       R4 R4 K0 ["current"]
        6 GETTABLE                         R3 R4 R1
        7 JUMPIF                           R3 ; [+1]
        8 RETURN                           R0 0
        9 GETUPVAL                         R4 2
       10 MOVE                             R5 R3
       11 NEWCLOSURE                       R6 P1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R2
       14 CALL                             R4 2 0
       15 RETURN                           R0 0

PROTO_21:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETTABLEKS                       R2 R0 K3 ["slots"]
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETUPVAL                         R3 1
        7 SETTABLE                         R3 R1 R2
        8 GETTABLEKS                       R2 R0 K4 ["stage"]
       10 GETTABLEKS                       R3 R0 K4 ["stage"]
       12 JUMPIFNOTEQKS                    R3 K5 ["GeneratingImages"] ; [+7]
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K6 ["status"]
       17 JUMPIFNOTEQKS                    R3 K7 ["Ready"] ; [+2]
       19 LOADK                            R2 K8 ["PickingImage"]
       20 GETIMPORT                        R3 K2 [table.clone]
       22 MOVE                             R4 R0
       23 CALL                             R3 1 1
       24 SETTABLEKS                       R2 R3 K4 ["stage"]
       26 SETTABLEKS                       R1 R3 K3 ["slots"]
       28 RETURN                           R3 1

PROTO_22:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R4 R2 K0 ["status"]
        6 SETTABLE                         R4 R3 R0
        7 GETUPVAL                         R3 2
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R1
       12 GETUPVAL                         R6 3
       13 GETTABLEKS                       R6 R6 K1 ["current"]
       15 GETTABLE                         R5 R6 R3
       16 JUMPIF                           R5 ; [+1]
       17 JUMP                             ; [+6]
       18 GETUPVAL                         R6 4
       19 MOVE                             R7 R5
       20 NEWCLOSURE                       R8 P1
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R4
       23 CALL                             R6 2 0
       24 GETUPVAL                         R3 5
       25 JUMPIFNOT                        R3 ; [+1]
       26 RETURN                           R0 0
       27 LOADB                            R3 1
       28 LOADB                            R4 0
       29 GETUPVAL                         R5 1
       30 LOADNIL                          R6
       31 LOADNIL                          R7
       32 FORGPREP                         R5
       33 JUMPIFNOTEQKS                    R9 K2 ["Ready"] ; [+3]
       35 LOADB                            R4 1
       36 JUMP                             ; [+3]
       37 JUMPIFEQKS                       R9 K3 ["Failed"] ; [+2]
       39 LOADB                            R3 0
       40 FORGLOOP                         R5 2 ; [-8]
       42 GETUPVAL                         R7 6
       43 GETTABLEKS                       R7 R7 K1 ["current"]
       45 GETUPVAL                         R8 7
       46 GETTABLE                         R6 R7 R8
       47 GETUPVAL                         R7 8
       48 JUMPIFEQ                         R6 R7 ; [+2]
       50 LOADB                            R5 0 +1
       51 LOADB                            R5 1
       52 JUMPIF                           R4 ; [+1]
       53 JUMPIFNOT                        R3 ; [+17]
       54 JUMPIFNOT                        R5 ; [+16]
       55 LOADB                            R6 1
       56 SETUPVAL                         R6 5
       57 GETUPVAL                         R6 9
       58 GETUPVAL                         R8 10
       59 GETTABLEKS                       R8 R8 K4 ["ImagePreviewGenerationComplete"]
       61 LOADNIL                          R9
       62 DUPTABLE                         R10 K7 [{"uniqueId", "hasUsableImages"}]
       63 GETUPVAL                         R11 7
       64 SETTABLEKS                       R11 R10 K5 ["uniqueId"]
       66 SETTABLEKS                       R4 R10 K6 ["hasUsableImages"]
       68 NAMECALL                         R6 R6 K8 ["FireHost"]
       70 CALL                             R6 4 0
       71 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R4 0
        1 JUMPIF                           R4 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R5 1
        4 GETTABLEKS                       R5 R5 K0 ["getFFlagTextureGenImageGenPromptTemplateEnabled"]
        6 CALL                             R5 0 1
        7 JUMPIFNOT                        R5 ; [+12]
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["PromptTemplate"]
       11 GETTABLEKS                       R4 R4 K2 ["apply"]
       13 GETUPVAL                         R5 1
       14 GETTABLEKS                       R5 R5 K3 ["getFStringTextureGenImageGenPromptTemplate"]
       16 CALL                             R5 0 1
       17 MOVE                             R6 R2
       18 CALL                             R4 2 1
       19 JUMP                             ; [+1]
       20 MOVE                             R4 R2
       21 NEWTABLE                         R5 0 0
       23 LOADK                            R6 K4 ["Pending"]
       24 SETTABLEN                        R6 R5 1
       25 LOADK                            R6 K4 ["Pending"]
       26 SETTABLEN                        R6 R5 2
       27 LOADK                            R6 K4 ["Pending"]
       28 SETTABLEN                        R6 R5 3
       29 LOADB                            R6 0
       30 LOADNIL                          R7
       31 GETUPVAL                         R8 3
       32 GETTABLEKS                       R8 R8 K5 ["createOrchestrator"]
       34 GETUPVAL                         R9 4
       35 CALL                             R9 0 1
       36 DUPTABLE                         R10 K22 [{["slotCount"] = 3, ["textPrompt"], ["model"], ["seedImage"], ["extraImages"], ["timeoutSeconds"] = 180, ["glb"], ["assetId"], ["texturePreviewId"], ["autoSelectView"], ["cameraExtrinsic"], ["cameraIntrinsic"], ["onTexturePreviewStarted"], ["onSlotChanged"]}]
       37 SETTABLEKS                       R4 R10 K8 ["textPrompt"]
       39 GETUPVAL                         R11 1
       40 GETTABLEKS                       R11 R11 K23 ["getFStringAssistantTextureGenImageGenModelOverride"]
       42 CALL                             R11 0 1
       43 SETTABLEKS                       R11 R10 K9 ["model"]
       45 GETTABLEKS                       R11 R3 K10 ["seedImage"]
       47 SETTABLEKS                       R11 R10 K10 ["seedImage"]
       49 GETTABLEKS                       R11 R3 K11 ["extraImages"]
       51 SETTABLEKS                       R11 R10 K11 ["extraImages"]
       53 GETTABLEKS                       R11 R3 K14 ["glb"]
       55 SETTABLEKS                       R11 R10 K14 ["glb"]
       57 GETTABLEKS                       R11 R3 K15 ["assetId"]
       59 SETTABLEKS                       R11 R10 K15 ["assetId"]
       61 GETTABLEKS                       R11 R3 K16 ["texturePreviewId"]
       63 SETTABLEKS                       R11 R10 K16 ["texturePreviewId"]
       65 GETTABLEKS                       R11 R3 K17 ["autoSelectView"]
       67 SETTABLEKS                       R11 R10 K17 ["autoSelectView"]
       69 GETTABLEKS                       R11 R3 K18 ["cameraExtrinsic"]
       71 SETTABLEKS                       R11 R10 K18 ["cameraExtrinsic"]
       73 GETTABLEKS                       R11 R3 K19 ["cameraIntrinsic"]
       75 SETTABLEKS                       R11 R10 K19 ["cameraIntrinsic"]
       77 NEWCLOSURE                       R11 P0
       78 CAPTURE                          VAL R0
       79 CAPTURE                          UPVAL U5
       80 CAPTURE                          UPVAL U6
       81 SETTABLEKS                       R11 R10 K20 ["onTexturePreviewStarted"]
       83 NEWCLOSURE                       R11 P1
       84 CAPTURE                          UPVAL U7
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R0
       87 CAPTURE                          UPVAL U5
       88 CAPTURE                          UPVAL U6
       89 CAPTURE                          REF R6
       90 CAPTURE                          UPVAL U8
       91 CAPTURE                          VAL R1
       92 CAPTURE                          REF R7
       93 CAPTURE                          UPVAL U0
       94 CAPTURE                          UPVAL U9
       95 SETTABLEKS                       R11 R10 K21 ["onSlotChanged"]
       97 CALL                             R8 2 1
       98 MOVE                             R7 R8
       99 GETUPVAL                         R8 8
      100 GETTABLEKS                       R8 R8 K24 ["current"]
      102 SETTABLE                         R7 R8 R1
      103 GETTABLEKS                       R8 R7 K25 ["start"]
      105 CALL                             R8 0 0
      106 CLOSEUPVALS                      R6
      107 RETURN                           R0 0

PROTO_24:
        0 DUPTABLE                         R0 K12 [{[1] = "GeneratingImages", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"] = , ["errorMessage"] = , ["failureReason"] = }]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K2 ["requestId"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K3 ["prompt"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K4 ["model"]
       10 GETUPVAL                         R1 3
       11 SETTABLEKS                       R1 R0 K5 ["autoSelectView"]
       13 GETUPVAL                         R1 4
       14 SETTABLEKS                       R1 R0 K6 ["keepExistingUv"]
       16 GETUPVAL                         R1 5
       17 CALL                             R1 0 1
       18 SETTABLEKS                       R1 R0 K7 ["slots"]
       20 RETURN                           R0 1

PROTO_25:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["PrepareGeneration"]
        4 LOADNIL                          R3
        5 GETUPVAL                         R4 2
        6 GETUPVAL                         R5 3
        7 NAMECALL                         R0 R0 K1 ["InvokeHostAsync"]
        9 CALL                             R0 5 -1
       10 RETURN                           R0 -1

PROTO_26:
        0 DUPTABLE                         R1 K11 [{[1] = "Failed", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"], ["errorMessage"], ["failureReason"]}]
        1 GETTABLEKS                       R2 R0 K2 ["requestId"]
        3 SETTABLEKS                       R2 R1 K2 ["requestId"]
        5 GETTABLEKS                       R2 R0 K3 ["prompt"]
        7 SETTABLEKS                       R2 R1 K3 ["prompt"]
        9 GETTABLEKS                       R2 R0 K4 ["model"]
       11 SETTABLEKS                       R2 R1 K4 ["model"]
       13 GETTABLEKS                       R2 R0 K5 ["autoSelectView"]
       15 SETTABLEKS                       R2 R1 K5 ["autoSelectView"]
       17 GETTABLEKS                       R2 R0 K6 ["keepExistingUv"]
       19 SETTABLEKS                       R2 R1 K6 ["keepExistingUv"]
       21 GETTABLEKS                       R2 R0 K7 ["slots"]
       23 SETTABLEKS                       R2 R1 K7 ["slots"]
       25 GETTABLEKS                       R2 R0 K8 ["pickedSlotIndex"]
       27 SETTABLEKS                       R2 R1 K8 ["pickedSlotIndex"]
       29 GETUPVAL                         R2 0
       30 SETTABLEKS                       R2 R1 K9 ["errorMessage"]
       32 GETUPVAL                         R2 1
       33 GETTABLEKS                       R2 R2 K12 ["GenerationUtils"]
       35 GETTABLEKS                       R2 R2 K13 ["classifyFailureReason"]
       37 GETUPVAL                         R3 0
       38 CALL                             R2 1 1
       39 SETTABLEKS                       R2 R1 K10 ["failureReason"]
       41 RETURN                           R1 1

PROTO_27:
        0 DUPTABLE                         R1 K12 [{[1] = "Failed", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"], ["errorMessage"] = "Host PrepareGeneration response missing fields", ["failureReason"]}]
        1 GETTABLEKS                       R2 R0 K2 ["requestId"]
        3 SETTABLEKS                       R2 R1 K2 ["requestId"]
        5 GETTABLEKS                       R2 R0 K3 ["prompt"]
        7 SETTABLEKS                       R2 R1 K3 ["prompt"]
        9 GETTABLEKS                       R2 R0 K4 ["model"]
       11 SETTABLEKS                       R2 R1 K4 ["model"]
       13 GETTABLEKS                       R2 R0 K5 ["autoSelectView"]
       15 SETTABLEKS                       R2 R1 K5 ["autoSelectView"]
       17 GETTABLEKS                       R2 R0 K6 ["keepExistingUv"]
       19 SETTABLEKS                       R2 R1 K6 ["keepExistingUv"]
       21 GETTABLEKS                       R2 R0 K7 ["slots"]
       23 SETTABLEKS                       R2 R1 K7 ["slots"]
       25 GETTABLEKS                       R2 R0 K8 ["pickedSlotIndex"]
       27 SETTABLEKS                       R2 R1 K8 ["pickedSlotIndex"]
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K13 ["GenerationUtils"]
       32 GETTABLEKS                       R2 R2 K14 ["classifyFailureReason"]
       34 LOADK                            R3 K10 ["Host PrepareGeneration response missing fields"]
       35 CALL                             R2 1 1
       36 SETTABLEKS                       R2 R1 K11 ["failureReason"]
       38 RETURN                           R1 1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R0 R2
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R2 R1 K0 ["requestId"]
        5 GETUPVAL                         R3 1
        6 JUMPIFEQ                         R2 R3 ; [+2]
        8 RETURN                           R0 1
        9 GETIMPORT                        R2 K3 [table.clone]
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 0
       14 LOADNIL                          R4
       15 SETTABLE                         R4 R2 R3
       16 GETUPVAL                         R3 2
       17 SETTABLE                         R1 R2 R3
       18 RETURN                           R2 1

PROTO_29:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 2
        9 JUMPIFNOT                        R0 ; [+10]
       10 FASTCALL1                        TYPEOF R1 ; [+3]
       11 MOVE                             R3 R1
       12 GETIMPORT                        R2 K3 [typeof]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+4]
       17 GETTABLEKS                       R2 R1 K5 ["ok"]
       19 JUMPIF                           R2 ; [+33]
       20 FASTCALL1                        TYPEOF R1 ; [+3]
       21 MOVE                             R4 R1
       22 GETIMPORT                        R3 K3 [typeof]
       24 CALL                             R3 1 1
       25 JUMPIFNOTEQKS                    R3 K4 ["table"] ; [+5]
       27 GETTABLEKS                       R3 R1 K7 ["errorMessage"]
       29 ORK                              R2 R3 K6 ["Host seed capture failed"]
       30 JUMP                             ; [+5]
       31 FASTCALL1                        TOSTRING R1 ; [+3]
       32 MOVE                             R3 R1
       33 GETIMPORT                        R2 K9 [tostring]
       35 CALL                             R2 1 1
       36 GETUPVAL                         R3 4
       37 NEWCLOSURE                       R4 P1
       38 CAPTURE                          VAL R2
       39 CAPTURE                          UPVAL U5
       40 GETUPVAL                         R6 6
       41 GETTABLEKS                       R6 R6 K10 ["current"]
       43 GETTABLE                         R5 R6 R3
       44 JUMPIF                           R5 ; [+1]
       45 RETURN                           R0 0
       46 GETUPVAL                         R6 7
       47 MOVE                             R7 R5
       48 NEWCLOSURE                       R8 P2
       49 CAPTURE                          VAL R3
       50 CAPTURE                          VAL R4
       51 CALL                             R6 2 0
       52 RETURN                           R0 0
       53 GETTABLEKS                       R2 R1 K11 ["seedImageBase64"]
       55 GETTABLEKS                       R3 R1 K12 ["selectedUniqueId"]
       57 FASTCALL1                        TYPEOF R2 ; [+3]
       58 MOVE                             R5 R2
       59 GETIMPORT                        R4 K3 [typeof]
       61 CALL                             R4 1 1
       62 JUMPIFNOTEQKS                    R4 K13 ["string"] ; [+8]
       64 FASTCALL1                        TYPEOF R3 ; [+3]
       65 MOVE                             R5 R3
       66 GETIMPORT                        R4 K3 [typeof]
       68 CALL                             R4 1 1
       69 JUMPIFEQKS                       R4 K13 ["string"] ; [+17]
       71 GETUPVAL                         R4 4
       72 DUPCLOSURE                       R5 K14 [PROTO_27]
       73 CAPTURE                          UPVAL U5
       74 GETUPVAL                         R7 6
       75 GETTABLEKS                       R7 R7 K10 ["current"]
       77 GETTABLE                         R6 R7 R4
       78 JUMPIF                           R6 ; [+1]
       79 RETURN                           R0 0
       80 GETUPVAL                         R7 7
       81 MOVE                             R8 R6
       82 NEWCLOSURE                       R9 P2
       83 CAPTURE                          VAL R4
       84 CAPTURE                          VAL R5
       85 CALL                             R7 2 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R4 8
       88 JUMPIFEQ                         R3 R4 ; [+28]
       90 GETUPVAL                         R4 9
       91 NEWCLOSURE                       R5 P4
       92 CAPTURE                          UPVAL U8
       93 CAPTURE                          UPVAL U4
       94 CAPTURE                          VAL R3
       95 CALL                             R4 1 0
       96 GETUPVAL                         R5 10
       97 GETTABLEKS                       R5 R5 K10 ["current"]
       99 GETUPVAL                         R6 8
      100 GETTABLE                         R4 R5 R6
      101 JUMPIFNOT                        R4 ; [+10]
      102 GETUPVAL                         R5 10
      103 GETTABLEKS                       R5 R5 K10 ["current"]
      105 GETUPVAL                         R6 8
      106 LOADNIL                          R7
      107 SETTABLE                         R7 R5 R6
      108 GETUPVAL                         R5 10
      109 GETTABLEKS                       R5 R5 K10 ["current"]
      111 SETTABLE                         R4 R5 R3
      112 GETUPVAL                         R5 6
      113 GETTABLEKS                       R5 R5 K10 ["current"]
      115 GETUPVAL                         R6 4
      116 SETTABLE                         R3 R5 R6
      117 GETUPVAL                         R4 11
      118 GETIMPORT                        R6 K17 [buffer.fromstring]
      120 MOVE                             R7 R2
      121 CALL                             R6 1 -1
      122 NAMECALL                         R4 R4 K18 ["Base64Decode"]
      124 CALL                             R4 -1 1
      125 GETTABLEKS                       R5 R1 K19 ["glbBase64"]
      127 LOADNIL                          R6
      128 FASTCALL1                        TYPEOF R5 ; [+3]
      129 MOVE                             R8 R5
      130 GETIMPORT                        R7 K3 [typeof]
      132 CALL                             R7 1 1
      133 JUMPIFNOTEQKS                    R7 K13 ["string"] ; [+15]
      135 JUMPIFEQKS                       R5 K20 [""] ; [+13]
      137 GETIMPORT                        R7 K21 [buffer.tostring]
      139 GETUPVAL                         R8 11
      140 GETIMPORT                        R10 K17 [buffer.fromstring]
      142 MOVE                             R11 R5
      143 CALL                             R10 1 -1
      144 NAMECALL                         R8 R8 K18 ["Base64Decode"]
      146 CALL                             R8 -1 -1
      147 CALL                             R7 -1 1
      148 MOVE                             R6 R7
      149 GETTABLEKS                       R9 R1 K22 ["assetId"]
      151 FASTCALL1                        TYPEOF R9 ; [+2]
      152 GETIMPORT                        R8 K3 [typeof]
      154 CALL                             R8 1 1
      155 JUMPIFNOTEQKS                    R8 K23 ["number"] ; [+4]
      157 GETTABLEKS                       R7 R1 K22 ["assetId"]
      159 JUMP                             ; [+1]
      160 LOADNIL                          R7
      161 GETUPVAL                         R8 12
      162 GETTABLEKS                       R8 R8 K24 ["getFFlagDebugLogAssistantUI"]
      164 CALL                             R8 0 1
      165 JUMPIFNOT                        R8 ; [+23]
      166 GETIMPORT                        R8 K26 [print]
      168 LOADK                            R9 K27 ["[useGeneration] model=%* sourceUpload=%*"]
      169 GETUPVAL                         R11 13
      170 JUMPIFNOT                        R7 ; [+6]
      171 LOADK                            R12 K28 ["assetId=%*"]
      172 MOVE                             R14 R7
      173 NAMECALL                         R12 R12 K29 ["format"]
      175 CALL                             R12 2 1
      176 JUMP                             ; [+8]
      177 LOADK                            R12 K30 ["glb=%*"]
      178 JUMPIFNOT                        R6 ; [+2]
      179 LOADK                            R14 K31 ["set"]
      180 JUMP                             ; [+1]
      181 LOADK                            R14 K32 ["nil"]
      182 NAMECALL                         R12 R12 K29 ["format"]
      184 CALL                             R12 2 1
      185 NAMECALL                         R9 R9 K29 ["format"]
      187 CALL                             R9 3 1
      188 CALL                             R8 1 0
      189 GETUPVAL                         R8 14
      190 GETUPVAL                         R9 4
      191 MOVE                             R10 R3
      192 GETUPVAL                         R11 2
      193 DUPTABLE                         R12 K39 [{"seedImage", "extraImages", "glb", "assetId", "autoSelectView", "cameraExtrinsic", "cameraIntrinsic"}]
      194 SETTABLEKS                       R4 R12 K33 ["seedImage"]
      196 GETUPVAL                         R13 15
      197 SETTABLEKS                       R13 R12 K34 ["extraImages"]
      199 SETTABLEKS                       R6 R12 K35 ["glb"]
      201 SETTABLEKS                       R7 R12 K22 ["assetId"]
      203 GETUPVAL                         R13 3
      204 SETTABLEKS                       R13 R12 K36 ["autoSelectView"]
      206 GETTABLEKS                       R13 R1 K37 ["cameraExtrinsic"]
      208 SETTABLEKS                       R13 R12 K37 ["cameraExtrinsic"]
      210 GETTABLEKS                       R13 R1 K38 ["cameraIntrinsic"]
      212 SETTABLEKS                       R13 R12 K38 ["cameraIntrinsic"]
      214 CALL                             R8 4 0
      215 RETURN                           R0 0

PROTO_30:
        0 MOVE                             R5 R1
        1 JUMPIF                           R5 ; [+1]
        2 GETUPVAL                         R5 0
        3 JUMPIFEQKB                       R3 TRUE ; [+2]
        5 LOADB                            R6 0 +1
        6 LOADB                            R6 1
        7 GETUPVAL                         R7 1
        8 GETTABLEKS                       R7 R7 K0 ["toImageGenEntries"]
       10 MOVE                             R8 R2
       11 CALL                             R7 1 1
       12 GETUPVAL                         R8 2
       13 JUMPIFNOT                        R8 ; [+4]
       14 JUMPIFNOTEQKS                    R0 K1 [""] ; [+4]
       16 JUMPIFNOTEQKNIL                  R2 ; [+2]
       18 RETURN                           R0 0
       19 GETUPVAL                         R8 3
       20 LOADB                            R10 0
       21 NAMECALL                         R8 R8 K2 ["GenerateGUID"]
       23 CALL                             R8 2 1
       24 GETUPVAL                         R9 1
       25 GETTABLEKS                       R9 R9 K3 ["resolveWirePrompt"]
       27 MOVE                             R10 R0
       28 CALL                             R9 1 1
       29 GETUPVAL                         R11 4
       30 GETTABLEKS                       R11 R11 K4 ["current"]
       32 JUMPIFEQKS                       R11 K1 [""] ; [+5]
       34 GETUPVAL                         R10 4
       35 GETTABLEKS                       R10 R10 K4 ["current"]
       37 JUMP                             ; [+1]
       38 MOVE                             R10 R8
       39 GETUPVAL                         R11 5
       40 GETTABLEKS                       R11 R11 K4 ["current"]
       42 SETTABLE                         R10 R11 R8
       43 GETUPVAL                         R12 6
       44 GETTABLEKS                       R12 R12 K4 ["current"]
       46 GETTABLE                         R11 R12 R10
       47 JUMPIFNOT                        R11 ; [+8]
       48 GETTABLEKS                       R12 R11 K5 ["cancel"]
       50 CALL                             R12 0 0
       51 GETUPVAL                         R12 6
       52 GETTABLEKS                       R12 R12 K4 ["current"]
       54 LOADNIL                          R13
       55 SETTABLE                         R13 R12 R10
       56 GETUPVAL                         R12 7
       57 MOVE                             R13 R10
       58 NEWCLOSURE                       R14 P0
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R0
       61 CAPTURE                          VAL R5
       62 CAPTURE                          VAL R6
       63 CAPTURE                          VAL R4
       64 CAPTURE                          UPVAL U8
       65 CALL                             R12 2 0
       66 GETIMPORT                        R12 K8 [task.spawn]
       68 NEWCLOSURE                       R13 P1
       69 CAPTURE                          UPVAL U2
       70 CAPTURE                          UPVAL U9
       71 CAPTURE                          VAL R9
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R8
       74 CAPTURE                          UPVAL U10
       75 CAPTURE                          UPVAL U5
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          VAL R10
       78 CAPTURE                          UPVAL U11
       79 CAPTURE                          UPVAL U6
       80 CAPTURE                          UPVAL U12
       81 CAPTURE                          UPVAL U13
       82 CAPTURE                          VAL R5
       83 CAPTURE                          UPVAL U14
       84 CAPTURE                          VAL R7
       85 CALL                             R12 1 0
       86 RETURN                           R0 0

PROTO_31:
        0 DUPTABLE                         R0 K9 [{[1] = "GeneratingImages", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["texturePreviewId"]}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K2 ["requestId"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["prompt"]
        7 SETTABLEKS                       R1 R0 K3 ["prompt"]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K4 ["model"]
       12 JUMPIFEQKS                       R2 K10 [""] ; [+5]
       14 GETUPVAL                         R1 1
       15 GETTABLEKS                       R1 R1 K4 ["model"]
       17 JUMP                             ; [+1]
       18 GETUPVAL                         R1 2
       19 SETTABLEKS                       R1 R0 K4 ["model"]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K5 ["autoSelectView"]
       24 SETTABLEKS                       R1 R0 K5 ["autoSelectView"]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R1 R1 K6 ["keepExistingUv"]
       29 SETTABLEKS                       R1 R0 K6 ["keepExistingUv"]
       31 GETUPVAL                         R1 3
       32 CALL                             R1 0 1
       33 SETTABLEKS                       R1 R0 K7 ["slots"]
       35 GETUPVAL                         R1 4
       36 SETTABLEKS                       R1 R0 K8 ["texturePreviewId"]
       38 RETURN                           R0 1

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 GETTABLEKS                       R3 R3 K0 ["resolveWirePrompt"]
        6 GETUPVAL                         R4 4
        7 GETTABLEKS                       R4 R4 K1 ["prompt"]
        9 CALL                             R3 1 1
       10 DUPTABLE                         R4 K4 [{"texturePreviewId", "autoSelectView"}]
       11 GETUPVAL                         R5 5
       12 SETTABLEKS                       R5 R4 K2 ["texturePreviewId"]
       14 GETUPVAL                         R5 4
       15 GETTABLEKS                       R5 R5 K3 ["autoSelectView"]
       17 SETTABLEKS                       R5 R4 K3 ["autoSelectView"]
       19 CALL                             R0 4 0
       20 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 1
        4 LOADB                            R5 0
        5 NAMECALL                         R3 R3 K0 ["GenerateGUID"]
        7 CALL                             R3 2 1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["current"]
       11 SETTABLE                         R0 R4 R3
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K1 ["current"]
       15 GETTABLE                         R4 R5 R0
       16 JUMPIFNOT                        R4 ; [+8]
       17 GETTABLEKS                       R5 R4 K2 ["cancel"]
       19 CALL                             R5 0 0
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K1 ["current"]
       23 LOADNIL                          R6
       24 SETTABLE                         R6 R5 R0
       25 GETUPVAL                         R5 4
       26 MOVE                             R6 R0
       27 NEWCLOSURE                       R7 P0
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R2
       30 CAPTURE                          UPVAL U5
       31 CAPTURE                          UPVAL U6
       32 CAPTURE                          VAL R1
       33 CALL                             R5 2 0
       34 GETIMPORT                        R5 K5 [task.spawn]
       36 NEWCLOSURE                       R6 P1
       37 CAPTURE                          UPVAL U7
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R0
       40 CAPTURE                          UPVAL U8
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 CALL                             R5 1 0
       44 RETURN                           R0 0

PROTO_34:
        0 DUPTABLE                         R0 K12 [{[1] = "GeneratingTexture", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["texturingStartTime"], ["textureGenerationId"], ["texturePreviewId"], ["texturePreviewImageIndex"]}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K2 ["requestId"]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K3 ["prompt"]
        7 SETTABLEKS                       R1 R0 K3 ["prompt"]
        9 GETUPVAL                         R1 2
       10 SETTABLEKS                       R1 R0 K4 ["model"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K5 ["autoSelectView"]
       15 SETTABLEKS                       R1 R0 K5 ["autoSelectView"]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K6 ["keepExistingUv"]
       20 SETTABLEKS                       R1 R0 K6 ["keepExistingUv"]
       22 NEWTABLE                         R1 0 0
       24 SETTABLEKS                       R1 R0 K7 ["slots"]
       26 GETIMPORT                        R1 K15 [os.clock]
       28 CALL                             R1 0 1
       29 SETTABLEKS                       R1 R0 K8 ["texturingStartTime"]
       31 GETUPVAL                         R1 3
       32 SETTABLEKS                       R1 R0 K9 ["textureGenerationId"]
       34 GETUPVAL                         R1 1
       35 GETTABLEKS                       R1 R1 K10 ["texturePreviewId"]
       37 SETTABLEKS                       R1 R0 K10 ["texturePreviewId"]
       39 GETUPVAL                         R1 1
       40 GETTABLEKS                       R1 R1 K11 ["texturePreviewImageIndex"]
       42 SETTABLEKS                       R1 R0 K11 ["texturePreviewImageIndex"]
       44 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R3 0
        1 JUMPIF                           R3 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 1
        4 LOADB                            R5 0
        5 NAMECALL                         R3 R3 K0 ["GenerateGUID"]
        7 CALL                             R3 2 1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K1 ["current"]
       11 SETTABLE                         R0 R4 R3
       12 GETTABLEKS                       R5 R2 K2 ["model"]
       14 JUMPIFEQKS                       R5 K3 [""] ; [+4]
       16 GETTABLEKS                       R4 R2 K2 ["model"]
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R4 3
       20 GETUPVAL                         R5 4
       21 MOVE                             R6 R0
       22 NEWCLOSURE                       R7 P0
       23 CAPTURE                          VAL R3
       24 CAPTURE                          VAL R2
       25 CAPTURE                          VAL R4
       26 CAPTURE                          VAL R1
       27 CALL                             R5 2 0
       28 GETTABLEKS                       R5 R2 K4 ["texturePreviewId"]
       30 GETTABLEKS                       R6 R2 K5 ["texturePreviewImageIndex"]
       32 GETUPVAL                         R7 0
       33 GETUPVAL                         R9 5
       34 GETTABLEKS                       R9 R9 K6 ["ResumeTextureGeneration"]
       36 LOADNIL                          R10
       37 DUPTABLE                         R11 K14 [{"texturePreviewReference", "requestId", "selectedUniqueId", "textureGenerationId", "prompt", "model", "autoSelectView", "keepExistingUv"}]
       38 JUMPIFNOT                        R5 ; [+7]
       39 JUMPIFNOT                        R6 ; [+6]
       40 DUPTABLE                         R12 K16 [{"texturePreviewId", "imageIndex"}]
       41 SETTABLEKS                       R5 R12 K4 ["texturePreviewId"]
       43 SETTABLEKS                       R6 R12 K15 ["imageIndex"]
       45 JUMP                             ; [+1]
       46 LOADNIL                          R12
       47 SETTABLEKS                       R12 R11 K7 ["texturePreviewReference"]
       49 SETTABLEKS                       R3 R11 K8 ["requestId"]
       51 SETTABLEKS                       R0 R11 K9 ["selectedUniqueId"]
       53 SETTABLEKS                       R1 R11 K10 ["textureGenerationId"]
       55 GETUPVAL                         R12 6
       56 GETTABLEKS                       R12 R12 K17 ["resolveWirePrompt"]
       58 GETTABLEKS                       R13 R2 K11 ["prompt"]
       60 CALL                             R12 1 1
       61 SETTABLEKS                       R12 R11 K11 ["prompt"]
       63 SETTABLEKS                       R4 R11 K2 ["model"]
       65 GETTABLEKS                       R12 R2 K12 ["autoSelectView"]
       67 SETTABLEKS                       R12 R11 K12 ["autoSelectView"]
       69 GETTABLEKS                       R12 R2 K13 ["keepExistingUv"]
       71 SETTABLEKS                       R12 R11 K13 ["keepExistingUv"]
       73 NAMECALL                         R7 R7 K18 ["FireHost"]
       75 CALL                             R7 4 0
       76 RETURN                           R0 0

PROTO_36:
        0 DUPTABLE                         R0 K13 [{[1] = "GeneratingTexture", ["requestId"], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"], ["texturingStartTime"], ["errorMessage"] = , ["failureReason"] = }]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K2 ["requestId"]
        4 SETTABLEKS                       R1 R0 K2 ["requestId"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K3 ["prompt"]
        9 SETTABLEKS                       R1 R0 K3 ["prompt"]
       11 GETUPVAL                         R1 0
       12 GETTABLEKS                       R1 R1 K4 ["model"]
       14 SETTABLEKS                       R1 R0 K4 ["model"]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K5 ["autoSelectView"]
       19 SETTABLEKS                       R1 R0 K5 ["autoSelectView"]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K6 ["keepExistingUv"]
       24 SETTABLEKS                       R1 R0 K6 ["keepExistingUv"]
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K7 ["slots"]
       29 SETTABLEKS                       R1 R0 K7 ["slots"]
       31 GETUPVAL                         R1 1
       32 SETTABLEKS                       R1 R0 K8 ["pickedSlotIndex"]
       34 GETIMPORT                        R1 K16 [os.clock]
       36 CALL                             R1 0 1
       37 SETTABLEKS                       R1 R0 K9 ["texturingStartTime"]
       39 RETURN                           R0 1

PROTO_37:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 JUMPIFNOTEQKS                    R1 K1 [""] ; [+2]
        8 RETURN                           R0 0
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K0 ["current"]
       12 GETTABLE                         R2 R3 R1
       13 JUMPIFNOT                        R2 ; [+4]
       14 GETTABLEKS                       R3 R2 K2 ["stage"]
       16 JUMPIFEQKS                       R3 K3 ["PickingImage"] ; [+2]
       18 RETURN                           R0 0
       19 GETTABLEKS                       R4 R2 K4 ["slots"]
       21 GETTABLE                         R3 R4 R0
       22 JUMPIFNOT                        R3 ; [+4]
       23 GETTABLEKS                       R4 R3 K5 ["status"]
       25 JUMPIFEQKS                       R4 K6 ["Ready"] ; [+2]
       27 RETURN                           R0 0
       28 GETTABLEKS                       R5 R3 K7 ["imageBase64"]
       30 FASTCALL1                        TYPEOF R5 ; [+2]
       31 GETIMPORT                        R4 K9 [typeof]
       33 CALL                             R4 1 1
       34 JUMPIFNOTEQKS                    R4 K10 ["string"] ; [+5]
       36 GETTABLEKS                       R4 R3 K7 ["imageBase64"]
       38 JUMPIFNOTEQKS                    R4 K1 [""] ; [+2]
       40 RETURN                           R0 0
       41 GETUPVAL                         R5 3
       42 GETTABLEKS                       R5 R5 K0 ["current"]
       44 GETTABLE                         R4 R5 R1
       45 JUMPIFNOT                        R4 ; [+8]
       46 GETTABLEKS                       R5 R4 K11 ["cancel"]
       48 CALL                             R5 0 0
       49 GETUPVAL                         R5 3
       50 GETTABLEKS                       R5 R5 K0 ["current"]
       52 LOADNIL                          R6
       53 SETTABLE                         R6 R5 R1
       54 GETUPVAL                         R5 4
       55 MOVE                             R6 R1
       56 NEWCLOSURE                       R7 P0
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R0
       59 CALL                             R5 2 0
       60 GETUPVAL                         R5 0
       61 GETUPVAL                         R7 5
       62 GETTABLEKS                       R7 R7 K12 ["PickImageAndGenerateTexture"]
       64 LOADNIL                          R8
       65 DUPTABLE                         R9 K24 [{"requestId", "slotIndex", "imageBase64", "mimeType", "prompt", "selectedUniqueId", "model", "cameraExtrinsic", "cameraIntrinsic", "texturePreviewReference", "autoSelectView", "keepExistingUv"}]
       66 GETTABLEKS                       R10 R2 K13 ["requestId"]
       68 SETTABLEKS                       R10 R9 K13 ["requestId"]
       70 SETTABLEKS                       R0 R9 K14 ["slotIndex"]
       72 GETTABLEKS                       R10 R3 K7 ["imageBase64"]
       74 SETTABLEKS                       R10 R9 K7 ["imageBase64"]
       76 GETTABLEKS                       R11 R3 K15 ["mimeType"]
       78 ORK                              R10 R11 K25 ["image/png"]
       79 SETTABLEKS                       R10 R9 K15 ["mimeType"]
       81 GETUPVAL                         R10 6
       82 GETTABLEKS                       R10 R10 K26 ["resolveWirePrompt"]
       84 GETTABLEKS                       R11 R2 K16 ["prompt"]
       86 CALL                             R10 1 1
       87 SETTABLEKS                       R10 R9 K16 ["prompt"]
       89 SETTABLEKS                       R1 R9 K17 ["selectedUniqueId"]
       91 GETTABLEKS                       R10 R2 K18 ["model"]
       93 SETTABLEKS                       R10 R9 K18 ["model"]
       95 GETTABLEKS                       R10 R3 K19 ["cameraExtrinsic"]
       97 SETTABLEKS                       R10 R9 K19 ["cameraExtrinsic"]
       99 GETTABLEKS                       R10 R3 K20 ["cameraIntrinsic"]
      101 SETTABLEKS                       R10 R9 K20 ["cameraIntrinsic"]
      103 GETTABLEKS                       R10 R3 K21 ["texturePreviewReference"]
      105 SETTABLEKS                       R10 R9 K21 ["texturePreviewReference"]
      107 GETTABLEKS                       R10 R2 K22 ["autoSelectView"]
      109 SETTABLEKS                       R10 R9 K22 ["autoSelectView"]
      111 GETTABLEKS                       R10 R2 K23 ["keepExistingUv"]
      113 SETTABLEKS                       R10 R9 K23 ["keepExistingUv"]
      115 NAMECALL                         R5 R5 K27 ["FireHost"]
      117 CALL                             R5 4 0
      118 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["prompt"]
        4 SETTABLEKS                       R2 R1 K0 ["prompt"]
        6 GETTABLEKS                       R2 R0 K1 ["model"]
        8 SETTABLEKS                       R2 R1 K1 ["model"]
       10 GETTABLEKS                       R2 R0 K2 ["autoSelectView"]
       12 SETTABLEKS                       R2 R1 K2 ["autoSelectView"]
       14 GETTABLEKS                       R2 R0 K3 ["keepExistingUv"]
       16 SETTABLEKS                       R2 R1 K3 ["keepExistingUv"]
       18 RETURN                           R1 1

PROTO_39:
        0 JUMPIFNOTEQKS                    R0 K0 [""] ; [+2]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["current"]
        6 GETTABLE                         R2 R3 R0
        7 JUMPIFNOT                        R2 ; [+8]
        8 GETTABLEKS                       R3 R2 K2 ["cancel"]
       10 CALL                             R3 0 0
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K1 ["current"]
       14 LOADNIL                          R4
       15 SETTABLE                         R4 R3 R0
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K1 ["current"]
       19 GETTABLE                         R3 R4 R0
       20 JUMPIFNOT                        R3 ; [+22]
       21 GETTABLEKS                       R4 R3 K3 ["requestId"]
       23 JUMPIFEQKS                       R4 K0 [""] ; [+19]
       25 GETTABLEKS                       R4 R3 K3 ["requestId"]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K1 ["current"]
       30 GETTABLE                         R5 R6 R4
       31 JUMPIFNOT                        R5 ; [+6]
       32 GETUPVAL                         R5 2
       33 GETTABLEKS                       R5 R5 K1 ["current"]
       35 LOADNIL                          R6
       36 SETTABLE                         R6 R5 R4
       37 JUMP                             ; [+5]
       38 GETUPVAL                         R5 3
       39 GETTABLEKS                       R5 R5 K4 ["cancelledRequestIds"]
       41 LOADB                            R6 1
       42 SETTABLE                         R6 R5 R4
       43 GETUPVAL                         R4 4
       44 JUMPIFNOT                        R4 ; [+21]
       45 GETUPVAL                         R4 4
       46 GETUPVAL                         R6 5
       47 GETTABLEKS                       R6 R6 K5 ["CancelGeneration"]
       49 LOADNIL                          R7
       50 DUPTABLE                         R8 K8 [{"requestId", "selectedUniqueId", "settlesOffer"}]
       51 JUMPIFNOT                        R3 ; [+3]
       52 GETTABLEKS                       R9 R3 K3 ["requestId"]
       54 JUMP                             ; [+1]
       55 LOADNIL                          R9
       56 SETTABLEKS                       R9 R8 K3 ["requestId"]
       58 SETTABLEKS                       R0 R8 K6 ["selectedUniqueId"]
       60 NOT                              R9 R1
       61 SETTABLEKS                       R9 R8 K7 ["settlesOffer"]
       63 NAMECALL                         R4 R4 K9 ["FireHost"]
       65 CALL                             R4 4 0
       66 GETUPVAL                         R4 6
       67 MOVE                             R5 R0
       68 DUPCLOSURE                       R6 K10 [PROTO_38]
       69 CAPTURE                          UPVAL U7
       70 CALL                             R4 2 0
       71 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_41:
        0 GETTABLEKS                       R1 R0 K0 ["stage"]
        2 JUMPIFEQKS                       R1 K1 ["Idle"] ; [+6]
        4 GETTABLEKS                       R1 R0 K0 ["stage"]
        6 JUMPIFEQKS                       R1 K2 ["Failed"] ; [+2]
        8 RETURN                           R0 1
        9 GETTABLEKS                       R1 R0 K3 ["prompt"]
       11 GETUPVAL                         R2 0
       12 JUMPIFNOTEQ                      R1 R2 ; [+2]
       14 RETURN                           R0 1
       15 GETIMPORT                        R1 K6 [table.clone]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 GETUPVAL                         R2 0
       20 SETTABLEKS                       R2 R1 K3 ["prompt"]
       22 DUPTABLE                         R2 K9 [{["kind"] = "Prompt"}]
       23 SETTABLEKS                       R2 R1 K10 ["formEdit"]
       25 RETURN                           R1 1

PROTO_42:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_43:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["stage"]
        3 JUMPIFEQKS                       R2 K1 ["GeneratingImages"] ; [+7]
        5 GETTABLEKS                       R2 R0 K0 ["stage"]
        7 JUMPIFEQKS                       R2 K2 ["PickingImage"] ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 GETTABLEKS                       R2 R0 K0 ["stage"]
       13 JUMPIFEQKS                       R2 K3 ["Idle"] ; [+7]
       15 GETTABLEKS                       R2 R0 K0 ["stage"]
       17 JUMPIFEQKS                       R2 K4 ["Failed"] ; [+3]
       19 JUMPIF                           R1 ; [+1]
       20 RETURN                           R0 1
       21 GETTABLEKS                       R2 R0 K5 ["model"]
       23 GETUPVAL                         R3 0
       24 JUMPIFNOTEQ                      R2 R3 ; [+2]
       26 RETURN                           R0 1
       27 GETIMPORT                        R2 K8 [table.clone]
       29 MOVE                             R3 R0
       30 CALL                             R2 1 1
       31 GETUPVAL                         R3 0
       32 SETTABLEKS                       R3 R2 K5 ["model"]
       34 DUPTABLE                         R3 K11 [{["kind"] = "Options"}]
       35 SETTABLEKS                       R3 R2 K12 ["formEdit"]
       37 RETURN                           R2 1

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_45:
        0 GETTABLEKS                       R1 R0 K0 ["stage"]
        2 JUMPIFEQKS                       R1 K1 ["Idle"] ; [+6]
        4 GETTABLEKS                       R1 R0 K0 ["stage"]
        6 JUMPIFEQKS                       R1 K2 ["Failed"] ; [+2]
        8 RETURN                           R0 1
        9 GETTABLEKS                       R1 R0 K3 ["autoSelectView"]
       11 GETUPVAL                         R2 0
       12 JUMPIFNOTEQ                      R1 R2 ; [+2]
       14 RETURN                           R0 1
       15 GETIMPORT                        R1 K6 [table.clone]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 GETUPVAL                         R2 0
       20 SETTABLEKS                       R2 R1 K3 ["autoSelectView"]
       22 DUPTABLE                         R2 K9 [{["kind"] = "Options"}]
       23 SETTABLEKS                       R2 R1 K10 ["formEdit"]
       25 RETURN                           R1 1

PROTO_46:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_47:
        0 GETTABLEKS                       R1 R0 K0 ["stage"]
        2 JUMPIFEQKS                       R1 K1 ["Idle"] ; [+6]
        4 GETTABLEKS                       R1 R0 K0 ["stage"]
        6 JUMPIFEQKS                       R1 K2 ["Failed"] ; [+2]
        8 RETURN                           R0 1
        9 GETTABLEKS                       R1 R0 K3 ["keepExistingUv"]
       11 GETUPVAL                         R2 0
       12 JUMPIFNOTEQ                      R1 R2 ; [+2]
       14 RETURN                           R0 1
       15 GETIMPORT                        R1 K6 [table.clone]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 GETUPVAL                         R2 0
       20 SETTABLEKS                       R2 R1 K3 ["keepExistingUv"]
       22 DUPTABLE                         R2 K9 [{["kind"] = "Options"}]
       23 SETTABLEKS                       R2 R1 K10 ["formEdit"]
       25 RETURN                           R1 1

PROTO_48:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_49:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["stage"]
        8 JUMPIFEQKS                       R7 K1 ["Idle"] ; [+6]
       10 GETTABLEKS                       R7 R6 K0 ["stage"]
       12 JUMPIFEQKS                       R7 K2 ["Failed"] ; [+2]
       14 SETTABLE                         R6 R1 R5
       15 FORGLOOP                         R2 2 ; [-10]
       17 RETURN                           R1 1

PROTO_50:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["current"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R6 R5 K1 ["stage"]
       10 JUMPIFEQKS                       R6 K2 ["Idle"] ; [+7]
       12 GETTABLEKS                       R6 R5 K1 ["stage"]
       14 JUMPIFEQKS                       R6 K3 ["Failed"] ; [+3]
       16 LOADB                            R6 1
       17 SETTABLE                         R6 R0 R4
       18 FORGLOOP                         R1 2 ; [-11]
       20 GETUPVAL                         R1 1
       21 DUPCLOSURE                       R2 K4 [PROTO_49]
       22 CALL                             R1 1 0
       23 RETURN                           R0 1

PROTO_51:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useContext"]
        3 GETUPVAL                         R3 1
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 2
        6 CALL                             R3 0 1
        7 OR                               R4 R1 R3
        8 GETTABLEKS                       R5 R4 K1 ["sessions"]
       10 GETTABLEKS                       R6 R4 K2 ["setSessions"]
       12 GETTABLEKS                       R7 R4 K3 ["sessionsRef"]
       14 GETTABLEKS                       R8 R4 K4 ["updateSession"]
       16 GETUPVAL                         R9 0
       17 GETTABLEKS                       R9 R9 K5 ["useRef"]
       19 MOVE                             R10 R0
       20 CALL                             R9 1 1
       21 GETUPVAL                         R10 0
       22 GETTABLEKS                       R10 R10 K6 ["useEffect"]
       24 NEWCLOSURE                       R11 P0
       25 CAPTURE                          VAL R9
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R12 0 1
       29 MOVE                             R13 R0
       30 SETLIST                          R12 R13 1 [1]
       32 CALL                             R10 2 0
       33 GETUPVAL                         R10 0
       34 GETTABLEKS                       R10 R10 K5 ["useRef"]
       36 NEWTABLE                         R11 0 0
       38 CALL                             R10 1 1
       39 NEWCLOSURE                       R11 P1
       40 CAPTURE                          VAL R10
       41 CAPTURE                          VAL R8
       42 GETUPVAL                         R12 0
       43 GETTABLEKS                       R12 R12 K5 ["useRef"]
       45 NEWTABLE                         R13 0 0
       47 CALL                             R12 1 1
       48 GETUPVAL                         R13 0
       49 GETTABLEKS                       R13 R13 K6 ["useEffect"]
       51 NEWCLOSURE                       R14 P2
       52 CAPTURE                          VAL R12
       53 NEWTABLE                         R15 0 0
       55 CALL                             R13 2 0
       56 GETUPVAL                         R13 0
       57 GETTABLEKS                       R13 R13 K6 ["useEffect"]
       59 NEWCLOSURE                       R14 P3
       60 CAPTURE                          VAL R2
       61 CAPTURE                          UPVAL U3
       62 CAPTURE                          VAL R10
       63 CAPTURE                          UPVAL U4
       64 CAPTURE                          VAL R8
       65 CAPTURE                          UPVAL U5
       66 NEWTABLE                         R15 0 1
       68 MOVE                             R16 R2
       69 SETLIST                          R15 R16 1 [1]
       71 CALL                             R13 2 0
       72 NEWCLOSURE                       R13 P4
       73 CAPTURE                          VAL R2
       74 CAPTURE                          UPVAL U6
       75 CAPTURE                          UPVAL U4
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          UPVAL U8
       78 CAPTURE                          VAL R10
       79 CAPTURE                          VAL R8
       80 CAPTURE                          UPVAL U9
       81 CAPTURE                          VAL R12
       82 CAPTURE                          UPVAL U3
       83 NEWCLOSURE                       R14 P5
       84 CAPTURE                          UPVAL U10
       85 CAPTURE                          UPVAL U11
       86 CAPTURE                          VAL R2
       87 CAPTURE                          UPVAL U12
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R8
       92 CAPTURE                          UPVAL U13
       93 CAPTURE                          UPVAL U3
       94 CAPTURE                          UPVAL U4
       95 CAPTURE                          VAL R6
       96 CAPTURE                          UPVAL U14
       97 CAPTURE                          UPVAL U6
       98 CAPTURE                          VAL R13
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R15 R15 K7 ["useCallback"]
      102 MOVE                             R16 R14
      103 NEWTABLE                         R17 0 1
      105 MOVE                             R18 R2
      106 SETLIST                          R17 R18 1 [1]
      108 CALL                             R15 2 1
      109 GETUPVAL                         R16 0
      110 GETTABLEKS                       R16 R16 K7 ["useCallback"]
      112 NEWCLOSURE                       R17 P6
      113 CAPTURE                          VAL R2
      114 CAPTURE                          UPVAL U12
      115 CAPTURE                          VAL R10
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R8
      118 CAPTURE                          UPVAL U10
      119 CAPTURE                          UPVAL U13
      120 CAPTURE                          VAL R13
      121 CAPTURE                          UPVAL U11
      122 NEWTABLE                         R18 0 1
      124 MOVE                             R19 R2
      125 SETLIST                          R18 R19 1 [1]
      127 CALL                             R16 2 1
      128 GETUPVAL                         R17 0
      129 GETTABLEKS                       R17 R17 K7 ["useCallback"]
      131 NEWCLOSURE                       R18 P7
      132 CAPTURE                          VAL R2
      133 CAPTURE                          UPVAL U12
      134 CAPTURE                          VAL R10
      135 CAPTURE                          UPVAL U10
      136 CAPTURE                          VAL R8
      137 CAPTURE                          UPVAL U3
      138 CAPTURE                          UPVAL U11
      139 NEWTABLE                         R19 0 1
      141 MOVE                             R20 R2
      142 SETLIST                          R19 R20 1 [1]
      144 CALL                             R17 2 1
      145 GETUPVAL                         R18 0
      146 GETTABLEKS                       R18 R18 K7 ["useCallback"]
      148 NEWCLOSURE                       R19 P8
      149 CAPTURE                          VAL R2
      150 CAPTURE                          VAL R9
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R12
      153 CAPTURE                          VAL R8
      154 CAPTURE                          UPVAL U3
      155 CAPTURE                          UPVAL U11
      156 NEWTABLE                         R20 0 1
      158 MOVE                             R21 R2
      159 SETLIST                          R20 R21 1 [1]
      161 CALL                             R18 2 1
      162 GETUPVAL                         R19 0
      163 GETTABLEKS                       R19 R19 K7 ["useCallback"]
      165 NEWCLOSURE                       R20 P9
      166 CAPTURE                          VAL R12
      167 CAPTURE                          VAL R7
      168 CAPTURE                          VAL R10
      169 CAPTURE                          VAL R4
      170 CAPTURE                          VAL R2
      171 CAPTURE                          UPVAL U3
      172 CAPTURE                          VAL R8
      173 CAPTURE                          UPVAL U5
      174 NEWTABLE                         R21 0 1
      176 MOVE                             R22 R2
      177 SETLIST                          R21 R22 1 [1]
      179 CALL                             R19 2 1
      180 GETUPVAL                         R20 0
      181 GETTABLEKS                       R20 R20 K7 ["useCallback"]
      183 NEWCLOSURE                       R21 P10
      184 CAPTURE                          VAL R19
      185 CAPTURE                          VAL R9
      186 NEWTABLE                         R22 0 1
      188 MOVE                             R23 R19
      189 SETLIST                          R22 R23 1 [1]
      191 CALL                             R20 2 1
      192 GETUPVAL                         R21 0
      193 GETTABLEKS                       R21 R21 K7 ["useCallback"]
      195 NEWCLOSURE                       R22 P11
      196 CAPTURE                          VAL R8
      197 CAPTURE                          VAL R9
      198 NEWTABLE                         R23 0 0
      200 CALL                             R21 2 1
      201 GETUPVAL                         R22 0
      202 GETTABLEKS                       R22 R22 K7 ["useCallback"]
      204 NEWCLOSURE                       R23 P12
      205 CAPTURE                          VAL R8
      206 CAPTURE                          VAL R9
      207 NEWTABLE                         R24 0 0
      209 CALL                             R22 2 1
      210 GETUPVAL                         R23 0
      211 GETTABLEKS                       R23 R23 K7 ["useCallback"]
      213 NEWCLOSURE                       R24 P13
      214 CAPTURE                          VAL R8
      215 CAPTURE                          VAL R9
      216 NEWTABLE                         R25 0 0
      218 CALL                             R23 2 1
      219 GETUPVAL                         R24 0
      220 GETTABLEKS                       R24 R24 K7 ["useCallback"]
      222 NEWCLOSURE                       R25 P14
      223 CAPTURE                          VAL R8
      224 CAPTURE                          VAL R9
      225 NEWTABLE                         R26 0 0
      227 CALL                             R24 2 1
      228 GETUPVAL                         R25 0
      229 GETTABLEKS                       R25 R25 K7 ["useCallback"]
      231 NEWCLOSURE                       R26 P15
      232 CAPTURE                          VAL R7
      233 CAPTURE                          VAL R6
      234 NEWTABLE                         R27 0 0
      236 CALL                             R25 2 1
      237 GETTABLE                         R26 R5 R0
      238 JUMPIF                           R26 ; [+2]
      239 GETUPVAL                         R26 5
      240 CALL                             R26 0 1
      241 DUPTABLE                         R27 K20 [{"state", "startGeneration", "resumePreviews", "resumeTexture", "setPrompt", "setModel", "setAutoSelectView", "setKeepExistingUv", "discardParkedSessions", "pickSlot", "cancel", "cancelFor"}]
      242 SETTABLEKS                       R26 R27 K8 ["state"]
      244 SETTABLEKS                       R15 R27 K9 ["startGeneration"]
      246 SETTABLEKS                       R16 R27 K10 ["resumePreviews"]
      248 SETTABLEKS                       R17 R27 K11 ["resumeTexture"]
      250 SETTABLEKS                       R21 R27 K12 ["setPrompt"]
      252 SETTABLEKS                       R22 R27 K13 ["setModel"]
      254 SETTABLEKS                       R23 R27 K14 ["setAutoSelectView"]
      256 SETTABLEKS                       R24 R27 K15 ["setKeepExistingUv"]
      258 SETTABLEKS                       R25 R27 K16 ["discardParkedSessions"]
      260 SETTABLEKS                       R18 R27 K17 ["pickSlot"]
      262 SETTABLEKS                       R20 R27 K18 ["cancel"]
      264 SETTABLEKS                       R19 R27 K19 ["cancelFor"]
      266 RETURN                           R27 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K9 [game]
       16 LOADK                            R4 K10 ["HttpService"]
       17 NAMECALL                         R2 R2 K11 ["GetService"]
       19 CALL                             R2 2 1
       20 GETIMPORT                        R3 K9 [game]
       22 LOADK                            R5 K12 ["EncodingService"]
       23 NAMECALL                         R3 R3 K11 ["GetService"]
       25 CALL                             R3 2 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K13 ["Src"]
       30 GETTABLEKS                       R5 R5 K14 ["Types"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K13 ["Src"]
       37 GETTABLEKS                       R6 R6 K15 ["Contexts"]
       39 GETTABLEKS                       R6 R6 K16 ["NetworkingContext"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K13 ["Src"]
       46 GETTABLEKS                       R7 R7 K17 ["Networking"]
       48 GETTABLEKS                       R7 R7 K18 ["Events"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K13 ["Src"]
       55 GETTABLEKS                       R8 R8 K19 ["Util"]
       57 GETTABLEKS                       R8 R8 K20 ["ReferenceImageUtil"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K13 ["Src"]
       64 GETTABLEKS                       R9 R9 K21 ["Hooks"]
       66 GETTABLEKS                       R9 R9 K22 ["useGenerationSessions"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K23 ["Bin"]
       73 GETTABLEKS                       R10 R10 K24 ["Common"]
       75 GETTABLEKS                       R10 R10 K25 ["defineLuaFlags"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K5 [require]
       80 GETTABLEKS                       R11 R0 K6 ["Packages"]
       82 GETTABLEKS                       R11 R11 K26 ["Gen3dCore"]
       84 CALL                             R10 1 1
       85 GETIMPORT                        R11 K5 [require]
       87 GETTABLEKS                       R12 R0 K13 ["Src"]
       89 GETTABLEKS                       R12 R12 K27 ["Guest"]
       91 GETTABLEKS                       R12 R12 K28 ["buildImageSelectionServices"]
       93 CALL                             R11 1 1
       94 GETTABLEKS                       R12 R10 K29 ["Constants"]
       96 GETTABLEKS                       R12 R12 K30 ["DEFAULT_TEXTURE_GEN_MODEL"]
       98 GETTABLEKS                       R13 R10 K31 ["ImageSelectionOps"]
      100 DUPCLOSURE                       R14 K32 [PROTO_0]
      101 DUPCLOSURE                       R15 K33 [PROTO_1]
      102 DUPCLOSURE                       R16 K34 [PROTO_2]
      103 DUPCLOSURE                       R17 K35 [PROTO_3]
      104 CAPTURE                          VAL R10
      105 DUPCLOSURE                       R18 K36 [PROTO_51]
      106 CAPTURE                          VAL R1
      107 CAPTURE                          VAL R5
      108 CAPTURE                          VAL R8
      109 CAPTURE                          VAL R6
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R14
      112 CAPTURE                          VAL R9
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R11
      115 CAPTURE                          VAL R17
      116 CAPTURE                          VAL R12
      117 CAPTURE                          VAL R7
      118 CAPTURE                          VAL R2
      119 CAPTURE                          VAL R15
      120 CAPTURE                          VAL R3
      121 RETURN                           R18 1
