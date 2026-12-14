PROTO_0:
        0 JUMPIFEQKNIL                     R0 ; [+17]
        2 GETTABLEKS                       R1 R0 K0 ["stage"]
        4 JUMPIFEQKS                       R1 K1 ["GeneratingImages"] ; [+15]
        6 GETTABLEKS                       R1 R0 K0 ["stage"]
        8 JUMPIFEQKS                       R1 K2 ["PickingImage"] ; [+11]
       10 GETTABLEKS                       R1 R0 K0 ["stage"]
       12 JUMPIFEQKS                       R1 K3 ["GeneratingTexture"] ; [+7]
       14 GETTABLEKS                       R1 R0 K0 ["stage"]
       16 JUMPIFEQKS                       R1 K4 ["Inserting"] ; [+3]
       18 LOADNIL                          R1
       19 RETURN                           R1 1
       20 GETTABLEKS                       R1 R0 K5 ["slots"]
       22 LOADNIL                          R2
       23 LOADNIL                          R3
       24 FORGPREP                         R1
       25 GETTABLEKS                       R6 R5 K6 ["texturePreviewReference"]
       27 JUMPIFNOT                        R6 ; [+5]
       28 GETTABLEKS                       R6 R5 K6 ["texturePreviewReference"]
       30 GETTABLEKS                       R6 R6 K7 ["texturePreviewId"]
       32 RETURN                           R6 1
       33 FORGLOOP                         R1 2 ; [-9]
       35 GETTABLEKS                       R1 R0 K7 ["texturePreviewId"]
       37 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["pickedSlotIndex"]
        2 JUMPIFNOT                        R2 ; [+6]
        3 GETTABLEKS                       R2 R0 K1 ["slots"]
        5 GETTABLEKS                       R3 R0 K0 ["pickedSlotIndex"]
        7 GETTABLE                         R1 R2 R3
        8 JUMP                             ; [+1]
        9 LOADNIL                          R1
       10 JUMPIFNOT                        R1 ; [+3]
       11 GETTABLEKS                       R2 R1 K2 ["texturePreviewReference"]
       13 JUMP                             ; [+1]
       14 LOADNIL                          R2
       15 JUMPIFNOT                        R2 ; [+3]
       16 GETTABLEKS                       R3 R2 K3 ["imageIndex"]
       18 RETURN                           R3 1
       19 GETTABLEKS                       R3 R0 K4 ["texturePreviewImageIndex"]
       21 RETURN                           R3 1

PROTO_2:
        0 JUMPIFNOTEQKNIL                  R1 ; [+3]
        2 GETUPVAL                         R2 0
        3 RETURN                           R2 1
        4 NEWTABLE                         R2 2 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K0 ["Prompt"]
        9 GETTABLEKS                       R4 R1 K1 ["prompt"]
       11 SETTABLE                         R4 R2 R3
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K2 ["AutoSelectView"]
       15 GETTABLEKS                       R4 R1 K3 ["autoSelectView"]
       17 SETTABLE                         R4 R2 R3
       18 GETTABLEKS                       R3 R1 K4 ["model"]
       20 JUMPIFEQKS                       R3 K5 [""] ; [+7]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K6 ["Model"]
       25 GETTABLEKS                       R4 R1 K4 ["model"]
       27 SETTABLE                         R4 R2 R3
       28 GETTABLEKS                       R3 R1 K7 ["keepExistingUv"]
       30 JUMPIFEQKNIL                     R3 ; [+7]
       32 GETUPVAL                         R3 1
       33 GETTABLEKS                       R3 R3 K8 ["KeepExistingUv"]
       35 GETTABLEKS                       R4 R1 K7 ["keepExistingUv"]
       37 SETTABLE                         R4 R2 R3
       38 JUMPIFNOTEQKNIL                  R0 ; [+2]
       40 RETURN                           R2 1
       41 GETUPVAL                         R3 2
       42 MOVE                             R4 R0
       43 CALL                             R3 1 1
       44 JUMPIFNOT                        R3 ; [+4]
       45 GETUPVAL                         R4 1
       46 GETTABLEKS                       R4 R4 K9 ["TexturePreviewId"]
       48 SETTABLE                         R3 R2 R4
       49 GETTABLEKS                       R4 R0 K10 ["stage"]
       51 JUMPIFEQKS                       R4 K11 ["GeneratingTexture"] ; [+5]
       53 GETTABLEKS                       R4 R0 K10 ["stage"]
       55 JUMPIFNOTEQKS                    R4 K12 ["Inserting"] ; [+36]
       57 GETTABLEKS                       R4 R0 K13 ["textureGenerationId"]
       59 JUMPIFNOT                        R4 ; [+32]
       60 GETUPVAL                         R4 1
       61 GETTABLEKS                       R4 R4 K14 ["GenerationId"]
       63 GETTABLEKS                       R5 R0 K13 ["textureGenerationId"]
       65 SETTABLE                         R5 R2 R4
       66 GETTABLEKS                       R6 R0 K15 ["pickedSlotIndex"]
       68 JUMPIFNOT                        R6 ; [+6]
       69 GETTABLEKS                       R6 R0 K16 ["slots"]
       71 GETTABLEKS                       R7 R0 K15 ["pickedSlotIndex"]
       73 GETTABLE                         R5 R6 R7
       74 JUMP                             ; [+1]
       75 LOADNIL                          R5
       76 JUMPIFNOT                        R5 ; [+3]
       77 GETTABLEKS                       R6 R5 K17 ["texturePreviewReference"]
       79 JUMP                             ; [+1]
       80 LOADNIL                          R6
       81 JUMPIFNOT                        R6 ; [+3]
       82 GETTABLEKS                       R4 R6 K18 ["imageIndex"]
       84 JUMP                             ; [+2]
       85 GETTABLEKS                       R4 R0 K19 ["texturePreviewImageIndex"]
       87 JUMPIFNOT                        R4 ; [+4]
       88 GETUPVAL                         R5 1
       89 GETTABLEKS                       R5 R5 K20 ["PreviewImageIndex"]
       91 SETTABLE                         R4 R2 R5
       92 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Prompt"]
        3 GETTABLE                         R1 R0 R2
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["Model"]
        7 GETTABLE                         R2 R0 R3
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K2 ["ORIGINAL_ID_ATTRIBUTE"]
       11 GETTABLE                         R4 R0 R5
       12 JUMPIFNOTEQKNIL                  R4 ; [+2]
       14 LOADB                            R3 0 +1
       15 LOADB                            R3 1
       16 FASTCALL1                        TYPEOF R1 ; [+3]
       17 MOVE                             R5 R1
       18 GETIMPORT                        R4 K4 [typeof]
       20 CALL                             R4 1 1
       21 JUMPIFEQKS                       R4 K5 ["string"] ; [+11]
       23 FASTCALL1                        TYPEOF R2 ; [+3]
       24 MOVE                             R5 R2
       25 GETIMPORT                        R4 K4 [typeof]
       27 CALL                             R4 1 1
       28 JUMPIFEQKS                       R4 K5 ["string"] ; [+4]
       30 JUMPIF                           R3 ; [+2]
       31 LOADNIL                          R4
       32 RETURN                           R4 1
       33 GETUPVAL                         R5 0
       34 GETTABLEKS                       R5 R5 K6 ["PreviewImageIndex"]
       36 GETTABLE                         R4 R0 R5
       37 GETUPVAL                         R6 0
       38 GETTABLEKS                       R6 R6 K7 ["AutoSelectView"]
       40 GETTABLE                         R5 R0 R6
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K8 ["KeepExistingUv"]
       44 GETTABLE                         R6 R0 R7
       45 GETUPVAL                         R8 0
       46 GETTABLEKS                       R8 R8 K9 ["TexturePreviewId"]
       48 GETTABLE                         R7 R0 R8
       49 GETUPVAL                         R9 0
       50 GETTABLEKS                       R9 R9 K10 ["GenerationId"]
       52 GETTABLE                         R8 R0 R9
       53 DUPTABLE                         R9 K19 [{"prompt", "model", "autoSelectView", "keepExistingUv", "texturePreviewId", "textureGenerationId", "texturePreviewImageIndex", "isRevertible"}]
       54 FASTCALL1                        TYPEOF R1 ; [+3]
       55 MOVE                             R12 R1
       56 GETIMPORT                        R11 K4 [typeof]
       58 CALL                             R11 1 1
       59 JUMPIFNOTEQKS                    R11 K5 ["string"] ; [+3]
       61 MOVE                             R10 R1
       62 JUMP                             ; [+1]
       63 LOADK                            R10 K20 [""]
       64 SETTABLEKS                       R10 R9 K11 ["prompt"]
       66 FASTCALL1                        TYPEOF R2 ; [+3]
       67 MOVE                             R12 R2
       68 GETIMPORT                        R11 K4 [typeof]
       70 CALL                             R11 1 1
       71 JUMPIFNOTEQKS                    R11 K5 ["string"] ; [+3]
       73 MOVE                             R10 R2
       74 JUMP                             ; [+1]
       75 LOADK                            R10 K20 [""]
       76 SETTABLEKS                       R10 R9 K12 ["model"]
       78 FASTCALL1                        TYPEOF R5 ; [+3]
       79 MOVE                             R12 R5
       80 GETIMPORT                        R11 K4 [typeof]
       82 CALL                             R11 1 1
       83 JUMPIFNOTEQKS                    R11 K21 ["boolean"] ; [+3]
       85 MOVE                             R10 R5
       86 JUMP                             ; [+1]
       87 LOADB                            R10 1
       88 SETTABLEKS                       R10 R9 K13 ["autoSelectView"]
       90 FASTCALL1                        TYPEOF R6 ; [+3]
       91 MOVE                             R12 R6
       92 GETIMPORT                        R11 K4 [typeof]
       94 CALL                             R11 1 1
       95 JUMPIFNOTEQKS                    R11 K21 ["boolean"] ; [+3]
       97 MOVE                             R10 R6
       98 JUMP                             ; [+1]
       99 LOADNIL                          R10
      100 SETTABLEKS                       R10 R9 K14 ["keepExistingUv"]
      102 FASTCALL1                        TYPEOF R7 ; [+3]
      103 MOVE                             R12 R7
      104 GETIMPORT                        R11 K4 [typeof]
      106 CALL                             R11 1 1
      107 JUMPIFNOTEQKS                    R11 K5 ["string"] ; [+5]
      109 JUMPIFEQKS                       R7 K20 [""] ; [+3]
      111 MOVE                             R10 R7
      112 JUMP                             ; [+1]
      113 LOADNIL                          R10
      114 SETTABLEKS                       R10 R9 K15 ["texturePreviewId"]
      116 FASTCALL1                        TYPEOF R8 ; [+3]
      117 MOVE                             R12 R8
      118 GETIMPORT                        R11 K4 [typeof]
      120 CALL                             R11 1 1
      121 JUMPIFNOTEQKS                    R11 K5 ["string"] ; [+5]
      123 JUMPIFEQKS                       R8 K20 [""] ; [+3]
      125 MOVE                             R10 R8
      126 JUMP                             ; [+1]
      127 LOADNIL                          R10
      128 SETTABLEKS                       R10 R9 K16 ["textureGenerationId"]
      130 FASTCALL1                        TYPEOF R4 ; [+3]
      131 MOVE                             R12 R4
      132 GETIMPORT                        R11 K4 [typeof]
      134 CALL                             R11 1 1
      135 JUMPIFNOTEQKS                    R11 K22 ["number"] ; [+3]
      137 MOVE                             R10 R4
      138 JUMP                             ; [+1]
      139 LOADNIL                          R10
      140 SETTABLEKS                       R10 R9 K17 ["texturePreviewImageIndex"]
      142 JUMPIFNOT                        R3 ; [+2]
      143 LOADB                            R10 1
      144 JUMP                             ; [+1]
      145 LOADNIL                          R10
      146 SETTABLEKS                       R10 R9 K18 ["isRevertible"]
      148 RETURN                           R9 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["TextureGen"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["getText"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_5:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          VAL R0
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R5 R1 K0 ["stage"]
        5 JUMP                             ; [+1]
        6 LOADK                            R5 K1 ["Idle"]
        7 JUMPIFNOTEQKS                    R5 K2 ["GeneratingImages"] ; [+10]
        9 DUPTABLE                         R6 K6 [{["status"] = "running", ["message"]}]
       10 LOADK                            R9 K7 ["TextureGen"]
       11 LOADK                            R10 K8 ["BoxGeneratingPreview"]
       12 NAMECALL                         R7 R0 K9 ["getText"]
       14 CALL                             R7 3 1
       15 SETTABLEKS                       R7 R6 K5 ["message"]
       17 RETURN                           R6 1
       18 JUMPIFNOTEQKS                    R5 K10 ["PickingImage"] ; [+10]
       20 DUPTABLE                         R6 K12 [{["status"] = "pending", ["message"]}]
       21 LOADK                            R9 K7 ["TextureGen"]
       22 LOADK                            R10 K13 ["BoxSelectPreview"]
       23 NAMECALL                         R7 R0 K9 ["getText"]
       25 CALL                             R7 3 1
       26 SETTABLEKS                       R7 R6 K5 ["message"]
       28 RETURN                           R6 1
       29 JUMPIFEQKS                       R5 K14 ["GeneratingTexture"] ; [+3]
       31 JUMPIFNOTEQKS                    R5 K15 ["Inserting"] ; [+10]
       33 DUPTABLE                         R6 K6 [{["status"] = "running", ["message"]}]
       34 LOADK                            R9 K7 ["TextureGen"]
       35 LOADK                            R10 K16 ["BoxRestyling"]
       36 NAMECALL                         R7 R0 K9 ["getText"]
       38 CALL                             R7 3 1
       39 SETTABLEKS                       R7 R6 K5 ["message"]
       41 RETURN                           R6 1
       42 JUMPIFNOTEQKS                    R5 K17 ["Failed"] ; [+10]
       44 DUPTABLE                         R6 K19 [{["status"] = "failed", ["message"]}]
       45 LOADK                            R9 K7 ["TextureGen"]
       46 LOADK                            R10 K20 ["BoxRestyleFailed"]
       47 NAMECALL                         R7 R0 K9 ["getText"]
       49 CALL                             R7 3 1
       50 SETTABLEKS                       R7 R6 K5 ["message"]
       52 RETURN                           R6 1
       53 JUMPIFNOT                        R2 ; [+58]
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K21 ["createResultBoxActions"]
       57 LOADK                            R9 K7 ["TextureGen"]
       58 LOADK                            R10 K22 ["ViewportRevert"]
       59 NAMECALL                         R7 R0 K9 ["getText"]
       61 CALL                             R7 3 1
       62 MOVE                             R8 R4
       63 LOADK                            R9 K23 ["ViewportKeep"]
       64 CALL                             R8 1 -1
       65 CALL                             R6 -1 1
       66 JUMPIFNOT                        R3 ; [+34]
       67 GETIMPORT                        R7 K26 [table.clone]
       69 MOVE                             R8 R6
       70 CALL                             R7 1 1
       71 MOVE                             R6 R7
       72 LOADN                            R9 1
       73 DUPTABLE                         R10 K30 [{"id", "icon", "tooltip"}]
       74 GETUPVAL                         R11 1
       75 GETTABLEKS                       R11 R11 K31 ["Upgrade"]
       77 SETTABLEKS                       R11 R10 K27 ["id"]
       79 GETUPVAL                         R11 2
       80 GETTABLEKS                       R11 R11 K32 ["Enums"]
       82 GETTABLEKS                       R11 R11 K33 ["IconName"]
       84 GETTABLEKS                       R11 R11 K34 ["DoubleChevronLargeUp"]
       86 SETTABLEKS                       R11 R10 K28 ["icon"]
       88 LOADK                            R13 K7 ["TextureGen"]
       89 LOADK                            R14 K35 ["ViewportUpgradeToQuality"]
       90 NAMECALL                         R11 R0 K9 ["getText"]
       92 CALL                             R11 3 1
       93 SETTABLEKS                       R11 R10 K29 ["tooltip"]
       95 FASTCALL3                        TABLE_INSERT R6 R9 R10
       97 MOVE                             R8 R6
       98 GETIMPORT                        R7 K37 [table.insert]
      100 CALL                             R7 3 0
      101 DUPTABLE                         R7 K40 [{["status"] = "succeeded", ["message"], ["actions"]}]
      102 LOADK                            R10 K7 ["TextureGen"]
      103 LOADK                            R11 K41 ["BoxRestyleComplete"]
      104 NAMECALL                         R8 R0 K9 ["getText"]
      106 CALL                             R8 3 1
      107 SETTABLEKS                       R8 R7 K5 ["message"]
      109 SETTABLEKS                       R6 R7 K39 ["actions"]
      111 RETURN                           R7 1
      112 DUPTABLE                         R6 K12 [{["status"] = "pending", ["message"]}]
      113 LOADK                            R9 K7 ["TextureGen"]
      114 LOADK                            R10 K42 ["BoxRestyle"]
      115 NAMECALL                         R7 R0 K9 ["getText"]
      117 CALL                             R7 3 1
      118 SETTABLEKS                       R7 R6 K5 ["message"]
      120 RETURN                           R6 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+6]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 0
        4 CALL                             R0 1 1
        5 JUMPIF                           R0 ; [+3]
        6 GETUPVAL                         R0 2
        7 JUMP                             ; [+1]
        8 LOADNIL                          R0
        9 JUMPIFNOT                        R0 ; [+18]
       10 GETTABLEKS                       R1 R0 K0 ["textureGenerationId"]
       12 JUMPIFNOT                        R1 ; [+15]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K1 ["current"]
       16 GETTABLEKS                       R3 R0 K0 ["textureGenerationId"]
       18 GETTABLE                         R1 R2 R3
       19 JUMPIFNOT                        R1 ; [+8]
       20 GETIMPORT                        R1 K4 [table.clone]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 1
       24 MOVE                             R0 R1
       25 LOADNIL                          R1
       26 SETTABLEKS                       R1 R0 K0 ["textureGenerationId"]
       28 GETUPVAL                         R1 4
       29 JUMPIFNOT                        R1 ; [+62]
       30 JUMPIFNOT                        R0 ; [+61]
       31 GETUPVAL                         R2 0
       32 GETUPVAL                         R3 5
       33 GETTABLEKS                       R3 R3 K5 ["STEP_ATTRIBUTE"]
       35 GETTABLE                         R1 R2 R3
       36 GETUPVAL                         R2 6
       37 GETTABLEKS                       R2 R2 K6 ["restore"]
       39 FASTCALL1                        TYPEOF R1 ; [+3]
       40 MOVE                             R5 R1
       41 GETIMPORT                        R4 K8 [typeof]
       43 CALL                             R4 1 1
       44 JUMPIFNOTEQKS                    R4 K9 ["string"] ; [+3]
       46 MOVE                             R3 R1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R3
       49 CALL                             R2 1 0
       50 GETUPVAL                         R2 7
       51 GETUPVAL                         R3 1
       52 GETUPVAL                         R4 0
       53 CALL                             R3 1 1
       54 SETTABLEKS                       R3 R2 K1 ["current"]
       56 GETUPVAL                         R2 8
       57 DUPTABLE                         R3 K14 [{"previewId", "generationId", "stage", "formEdit"}]
       58 GETTABLEKS                       R4 R0 K15 ["texturePreviewId"]
       60 SETTABLEKS                       R4 R3 K10 ["previewId"]
       62 GETTABLEKS                       R4 R0 K0 ["textureGenerationId"]
       64 SETTABLEKS                       R4 R3 K11 ["generationId"]
       66 GETTABLEKS                       R5 R0 K0 ["textureGenerationId"]
       68 JUMPIFNOT                        R5 ; [+2]
       69 LOADK                            R4 K16 ["GeneratingTexture"]
       70 JUMP                             ; [+6]
       71 GETTABLEKS                       R5 R0 K15 ["texturePreviewId"]
       73 JUMPIFNOT                        R5 ; [+2]
       74 LOADK                            R4 K17 ["GeneratingImages"]
       75 JUMP                             ; [+1]
       76 LOADK                            R4 K18 ["Idle"]
       77 SETTABLEKS                       R4 R3 K12 ["stage"]
       79 GETUPVAL                         R4 8
       80 GETTABLEKS                       R4 R4 K1 ["current"]
       82 GETTABLEKS                       R4 R4 K13 ["formEdit"]
       84 SETTABLEKS                       R4 R3 K13 ["formEdit"]
       86 SETTABLEKS                       R3 R2 K1 ["current"]
       88 GETUPVAL                         R2 9
       89 GETUPVAL                         R3 4
       90 MOVE                             R4 R0
       91 CALL                             R2 2 0
       92 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 0
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K0 ["current"]
       10 CALL                             R1 1 1
       11 JUMPIFNOT                        R1 ; [+4]
       12 GETUPVAL                         R2 3
       13 MOVE                             R3 R0
       14 MOVE                             R4 R1
       15 CALL                             R2 2 0
       16 NEWCLOSURE                       R2 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          VAL R0
       19 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["expandedSessionId"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+11]
        6 GETIMPORT                        R0 K3 [task.spawn]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K4 ["setBoxPanelStateAsync"]
       11 GETUPVAL                         R2 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K5 ["Collapsed"]
       15 CALL                             R0 3 0
       16 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+19]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["Revert"]
        5 JUMPIFEQ                         R0 R1 ; [+11]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["Accept"]
       10 JUMPIFEQ                         R0 R1 ; [+6]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K2 ["Upgrade"]
       15 JUMPIFNOTEQ                      R0 R1 ; [+5]
       17 GETUPVAL                         R1 2
       18 GETUPVAL                         R2 0
       19 MOVE                             R3 R0
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+4]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K0 ["stage"]
        8 JUMP                             ; [+1]
        9 LOADK                            R1 K1 ["Idle"]
       10 GETUPVAL                         R3 1
       11 JUMPIFNOT                        R3 ; [+8]
       12 JUMPIFEQKS                       R1 K2 ["GeneratingTexture"] ; [+3]
       14 JUMPIFNOTEQKS                    R1 K3 ["Inserting"] ; [+5]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K4 ["textureGenerationId"]
       19 JUMP                             ; [+1]
       20 LOADNIL                          R2
       21 GETUPVAL                         R3 2
       22 GETTABLEKS                       R3 R3 K5 ["current"]
       24 GETTABLEKS                       R5 R3 K0 ["stage"]
       26 JUMPIFNOTEQ                      R1 R5 ; [+2]
       28 LOADB                            R4 0 +1
       29 LOADB                            R4 1
       30 GETUPVAL                         R6 1
       31 JUMPIFNOT                        R6 ; [+4]
       32 GETUPVAL                         R5 1
       33 GETTABLEKS                       R5 R5 K6 ["formEdit"]
       35 JUMP                             ; [+1]
       36 LOADNIL                          R5
       37 LOADB                            R6 0
       38 JUMPIFEQKNIL                     R5 ; [+7]
       40 GETTABLEKS                       R7 R3 K6 ["formEdit"]
       42 JUMPIFNOTEQ                      R5 R7 ; [+2]
       44 LOADB                            R6 0 +1
       45 LOADB                            R6 1
       46 JUMPIFNOT                        R4 ; [+18]
       47 GETTABLEKS                       R7 R3 K0 ["stage"]
       49 JUMPIFNOTEQKS                    R7 K3 ["Inserting"] ; [+15]
       51 GETTABLEKS                       R7 R3 K7 ["generationId"]
       53 JUMPIFNOT                        R7 ; [+11]
       54 GETUPVAL                         R7 3
       55 GETTABLEKS                       R7 R7 K5 ["current"]
       57 GETTABLEKS                       R8 R3 K7 ["generationId"]
       59 LOADB                            R9 1
       60 SETTABLE                         R9 R7 R8
       61 GETUPVAL                         R7 4
       62 GETTABLEKS                       R7 R7 K8 ["finish"]
       64 CALL                             R7 0 0
       65 JUMPIFNOT                        R4 ; [+13]
       66 JUMPIFNOTEQKS                    R1 K2 ["GeneratingTexture"] ; [+12]
       68 GETUPVAL                         R7 4
       69 GETTABLEKS                       R7 R7 K9 ["begin"]
       71 GETUPVAL                         R8 5
       72 LOADK                            R10 K10 ["TextureGen"]
       73 LOADK                            R11 K11 ["RestyleWaypoint"]
       74 NAMECALL                         R8 R8 K12 ["getText"]
       76 CALL                             R8 3 -1
       77 CALL                             R7 -1 0
       78 JUMP                             ; [+59]
       79 JUMPIFNOT                        R4 ; [+13]
       80 JUMPIFNOTEQKS                    R1 K13 ["GeneratingImages"] ; [+12]
       82 GETUPVAL                         R7 4
       83 GETTABLEKS                       R7 R7 K9 ["begin"]
       85 GETUPVAL                         R8 5
       86 LOADK                            R10 K10 ["TextureGen"]
       87 LOADK                            R11 K14 ["GeneratePreviewsWaypoint"]
       88 NAMECALL                         R8 R8 K12 ["getText"]
       90 CALL                             R8 3 -1
       91 CALL                             R7 -1 0
       92 JUMP                             ; [+45]
       93 JUMPIFNOTEQKNIL                  R0 ; [+26]
       95 GETTABLEKS                       R7 R3 K15 ["previewId"]
       97 JUMPIFEQKNIL                     R7 ; [+22]
       99 GETTABLEKS                       R7 R3 K0 ["stage"]
      101 JUMPIFEQKS                       R7 K13 ["GeneratingImages"] ; [+5]
      103 GETTABLEKS                       R7 R3 K0 ["stage"]
      105 JUMPIFNOTEQKS                    R7 K16 ["PickingImage"] ; [+14]
      107 JUMPIFNOTEQKS                    R1 K1 ["Idle"] ; [+12]
      109 GETUPVAL                         R7 4
      110 GETTABLEKS                       R7 R7 K9 ["begin"]
      112 GETUPVAL                         R8 5
      113 LOADK                            R10 K10 ["TextureGen"]
      114 LOADK                            R11 K17 ["CancelPreviewsWaypoint"]
      115 NAMECALL                         R8 R8 K12 ["getText"]
      117 CALL                             R8 3 -1
      118 CALL                             R7 -1 0
      119 JUMP                             ; [+18]
      120 JUMPIFNOT                        R6 ; [+17]
      121 JUMPIFNOT                        R5 ; [+16]
      122 GETUPVAL                         R7 4
      123 GETTABLEKS                       R7 R7 K18 ["edit"]
      125 GETUPVAL                         R8 5
      126 LOADK                            R10 K10 ["TextureGen"]
      127 GETTABLEKS                       R12 R5 K19 ["kind"]
      129 JUMPIFNOTEQKS                    R12 K20 ["Prompt"] ; [+3]
      131 LOADK                            R11 K21 ["EditPromptWaypoint"]
      132 JUMP                             ; [+1]
      133 LOADK                            R11 K22 ["ChangeOptionsWaypoint"]
      134 NAMECALL                         R8 R8 K12 ["getText"]
      136 CALL                             R8 3 -1
      137 CALL                             R7 -1 0
      138 GETUPVAL                         R7 2
      139 DUPTABLE                         R8 K23 [{"previewId", "generationId", "stage", "formEdit"}]
      140 SETTABLEKS                       R0 R8 K15 ["previewId"]
      142 SETTABLEKS                       R2 R8 K7 ["generationId"]
      144 SETTABLEKS                       R1 R8 K0 ["stage"]
      146 SETTABLEKS                       R5 R8 K6 ["formEdit"]
      148 SETTABLEKS                       R8 R7 K5 ["current"]
      150 GETUPVAL                         R7 4
      151 GETTABLEKS                       R7 R7 K24 ["stepFor"]
      153 LOADK                            R8 K25 ["%*|%*"]
      154 ORK                              R10 R0 K26 [""]
      155 ORK                              R11 R2 K26 [""]
      156 NAMECALL                         R8 R8 K27 ["format"]
      158 CALL                             R8 3 1
      159 CALL                             R7 1 1
      160 GETUPVAL                         R8 1
      161 JUMPIFNOT                        R8 ; [+38]
      162 JUMPIFNOT                        R7 ; [+37]
      163 GETTABLEKS                       R8 R7 K28 ["id"]
      165 GETUPVAL                         R9 6
      166 GETTABLEKS                       R9 R9 K5 ["current"]
      168 JUMPIFNOTEQ                      R8 R9 ; [+2]
      170 JUMPIFNOT                        R6 ; [+29]
      171 GETUPVAL                         R8 6
      172 GETTABLEKS                       R9 R7 K28 ["id"]
      174 SETTABLEKS                       R9 R8 K5 ["current"]
      176 GETUPVAL                         R8 7
      177 DUPTABLE                         R9 K33 [{"prompt", "model", "autoSelectView", "keepExistingUv"}]
      178 GETUPVAL                         R10 1
      179 GETTABLEKS                       R10 R10 K29 ["prompt"]
      181 SETTABLEKS                       R10 R9 K29 ["prompt"]
      183 GETUPVAL                         R10 1
      184 GETTABLEKS                       R10 R10 K30 ["model"]
      186 SETTABLEKS                       R10 R9 K30 ["model"]
      188 GETUPVAL                         R10 1
      189 GETTABLEKS                       R10 R10 K31 ["autoSelectView"]
      191 SETTABLEKS                       R10 R9 K31 ["autoSelectView"]
      193 GETUPVAL                         R10 1
      194 GETTABLEKS                       R10 R10 K32 ["keepExistingUv"]
      196 SETTABLEKS                       R10 R9 K32 ["keepExistingUv"]
      198 SETTABLEKS                       R9 R8 K5 ["current"]
      200 GETUPVAL                         R8 8
      201 DUPTABLE                         R9 K39 [{"box", "attributes", "step", "panel", "onAction"}]
      202 GETUPVAL                         R10 9
      203 GETUPVAL                         R11 5
      204 GETUPVAL                         R12 1
      205 GETUPVAL                         R13 10
      206 GETUPVAL                         R14 11
      207 CALL                             R10 4 1
      208 SETTABLEKS                       R10 R9 K34 ["box"]
      210 GETUPVAL                         R10 12
      211 GETUPVAL                         R11 1
      212 GETUPVAL                         R12 7
      213 GETTABLEKS                       R12 R12 K5 ["current"]
      215 CALL                             R10 2 1
      216 SETTABLEKS                       R10 R9 K35 ["attributes"]
      218 SETTABLEKS                       R7 R9 K36 ["step"]
      220 DUPTABLE                         R10 K41 [{"uniqueId"}]
      221 GETUPVAL                         R11 13
      222 SETTABLEKS                       R11 R10 K40 ["uniqueId"]
      224 SETTABLEKS                       R10 R9 K37 ["panel"]
      226 NEWCLOSURE                       R10 P0
      227 CAPTURE                          UPVAL U13
      228 CAPTURE                          UPVAL U14
      229 CAPTURE                          UPVAL U15
      230 SETTABLEKS                       R10 R9 K38 ["onAction"]
      232 CALL                             R8 1 0
      233 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 FASTCALL2K                       ASSERT R1 K1 ; [+5]
        7 MOVE                             R3 R1
        8 LOADK                            R4 K1 ["TextureGenSession needs TextureGenSessions.Context"]
        9 GETIMPORT                        R2 K3 [assert]
       11 CALL                             R2 2 0
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["useContext"]
       15 GETUPVAL                         R3 2
       16 GETTABLEKS                       R3 R3 K4 ["Context"]
       18 CALL                             R2 1 1
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K5 ["useMemo"]
       22 GETUPVAL                         R4 3
       23 NEWTABLE                         R5 0 0
       25 CALL                             R3 2 1
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K6 ["useEffect"]
       29 NEWCLOSURE                       R5 P0
       30 CAPTURE                          VAL R3
       31 NEWTABLE                         R6 0 1
       33 MOVE                             R7 R3
       34 SETLIST                          R6 R7 1 [1]
       36 CALL                             R4 2 0
       37 GETTABLEKS                       R5 R0 K7 ["attributes"]
       39 GETUPVAL                         R6 4
       40 GETTABLEKS                       R6 R6 K8 ["TARGET_ID_ATTRIBUTE"]
       42 GETTABLE                         R4 R5 R6
       43 FASTCALL1                        TYPEOF R4 ; [+3]
       44 MOVE                             R7 R4
       45 GETIMPORT                        R6 K10 [typeof]
       47 CALL                             R6 1 1
       48 JUMPIFNOTEQKS                    R6 K11 ["string"] ; [+3]
       50 MOVE                             R5 R4
       51 JUMP                             ; [+1]
       52 LOADNIL                          R5
       53 JUMPIFNOT                        R5 ; [+4]
       54 GETTABLEKS                       R7 R1 K12 ["sessions"]
       56 GETTABLE                         R6 R7 R5
       57 JUMP                             ; [+1]
       58 LOADNIL                          R6
       59 LOADB                            R7 0
       60 JUMPIFEQKNIL                     R5 ; [+8]
       62 GETTABLEKS                       R9 R1 K13 ["revertibleUniqueIds"]
       64 GETTABLE                         R8 R9 R5
       65 JUMPIFEQKB                       R8 TRUE ; [+2]
       67 LOADB                            R7 0 +1
       68 LOADB                            R7 1
       69 LOADB                            R8 0
       70 JUMPIFEQKNIL                     R5 ; [+8]
       72 GETTABLEKS                       R10 R1 K14 ["upgradableUniqueIds"]
       74 GETTABLE                         R9 R10 R5
       75 JUMPIFEQKB                       R9 TRUE ; [+2]
       77 LOADB                            R8 0 +1
       78 LOADB                            R8 1
       79 GETTABLEKS                       R9 R1 K15 ["settleResult"]
       81 GETTABLEKS                       R10 R0 K16 ["report"]
       83 GETTABLEKS                       R11 R0 K17 ["sessionId"]
       85 GETTABLEKS                       R12 R1 K18 ["discardSession"]
       87 GETTABLEKS                       R13 R1 K19 ["restoreForm"]
       89 GETTABLEKS                       R14 R1 K20 ["restoreProgress"]
       91 GETUPVAL                         R15 5
       92 CALL                             R15 0 1
       93 GETUPVAL                         R16 0
       94 GETTABLEKS                       R16 R16 K21 ["useRef"]
       96 DUPTABLE                         R17 K28 [{["previewId"] = , ["generationId"] = , ["stage"] = "Idle", ["formEdit"] = }]
       97 CALL                             R16 1 1
       98 GETUPVAL                         R17 0
       99 GETTABLEKS                       R17 R17 K21 ["useRef"]
      101 GETUPVAL                         R18 6
      102 GETTABLEKS                       R19 R0 K7 ["attributes"]
      104 CALL                             R18 1 1
      105 CALL                             R17 1 1
      106 GETUPVAL                         R18 0
      107 GETTABLEKS                       R18 R18 K21 ["useRef"]
      109 LOADNIL                          R19
      110 CALL                             R18 1 1
      111 GETUPVAL                         R19 0
      112 GETTABLEKS                       R19 R19 K21 ["useRef"]
      114 NEWTABLE                         R20 0 0
      116 CALL                             R19 1 1
      117 GETTABLEKS                       R20 R0 K29 ["restoredAttributes"]
      119 GETUPVAL                         R21 0
      120 GETTABLEKS                       R21 R21 K6 ["useEffect"]
      122 NEWCLOSURE                       R22 P1
      123 CAPTURE                          VAL R20
      124 CAPTURE                          UPVAL U6
      125 CAPTURE                          UPVAL U7
      126 CAPTURE                          VAL R19
      127 CAPTURE                          VAL R5
      128 CAPTURE                          UPVAL U8
      129 CAPTURE                          VAL R15
      130 CAPTURE                          VAL R17
      131 CAPTURE                          VAL R16
      132 CAPTURE                          VAL R14
      133 NEWTABLE                         R23 0 1
      135 MOVE                             R24 R20
      136 SETLIST                          R23 R24 1 [1]
      138 CALL                             R21 2 0
      139 GETUPVAL                         R21 0
      140 GETTABLEKS                       R21 R21 K21 ["useRef"]
      142 GETTABLEKS                       R22 R0 K7 ["attributes"]
      144 CALL                             R21 1 1
      145 GETTABLEKS                       R22 R0 K7 ["attributes"]
      147 SETTABLEKS                       R22 R21 K30 ["current"]
      149 GETUPVAL                         R22 0
      150 GETTABLEKS                       R22 R22 K6 ["useEffect"]
      152 NEWCLOSURE                       R23 P2
      153 CAPTURE                          VAL R5
      154 CAPTURE                          UPVAL U6
      155 CAPTURE                          VAL R21
      156 CAPTURE                          VAL R13
      157 CAPTURE                          VAL R12
      158 NEWTABLE                         R24 0 3
      160 MOVE                             R25 R5
      161 MOVE                             R26 R12
      162 MOVE                             R27 R13
      163 SETLIST                          R24 R25 3 [1]
      165 CALL                             R22 2 0
      166 GETUPVAL                         R22 9
      167 GETTABLEKS                       R22 R22 K31 ["useEventConnection"]
      169 GETTABLEKS                       R23 R1 K32 ["popupClosed"]
      171 NEWCLOSURE                       R24 P3
      172 CAPTURE                          VAL R2
      173 CAPTURE                          VAL R11
      174 CAPTURE                          UPVAL U10
      175 NEWTABLE                         R25 0 2
      177 MOVE                             R26 R2
      178 MOVE                             R27 R11
      179 SETLIST                          R25 R26 2 [1]
      181 CALL                             R22 3 0
      182 GETUPVAL                         R22 0
      183 GETTABLEKS                       R22 R22 K6 ["useEffect"]
      185 NEWCLOSURE                       R23 P4
      186 CAPTURE                          UPVAL U11
      187 CAPTURE                          VAL R6
      188 CAPTURE                          VAL R16
      189 CAPTURE                          VAL R19
      190 CAPTURE                          VAL R15
      191 CAPTURE                          VAL R3
      192 CAPTURE                          VAL R18
      193 CAPTURE                          VAL R17
      194 CAPTURE                          VAL R10
      195 CAPTURE                          UPVAL U12
      196 CAPTURE                          VAL R7
      197 CAPTURE                          VAL R8
      198 CAPTURE                          UPVAL U13
      199 CAPTURE                          VAL R5
      200 CAPTURE                          UPVAL U14
      201 CAPTURE                          VAL R9
      202 NEWTABLE                         R24 0 8
      204 MOVE                             R25 R10
      205 MOVE                             R26 R3
      206 MOVE                             R27 R6
      207 MOVE                             R28 R7
      208 MOVE                             R29 R8
      209 MOVE                             R30 R5
      210 MOVE                             R31 R9
      211 MOVE                             R32 R15
      212 SETLIST                          R24 R25 8 [1]
      214 CALL                             R22 2 0
      215 LOADNIL                          R22
      216 RETURN                           R22 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K12 ["BoxPanelContext"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K10 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Contexts"]
       43 GETTABLEKS                       R6 R6 K12 ["BoxPanelContext"]
       45 GETTABLEKS                       R6 R6 K13 ["Enums"]
       47 GETTABLEKS                       R6 R6 K14 ["BoxPanelState"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K10 ["Src"]
       54 GETTABLEKS                       R7 R7 K15 ["Standalone"]
       56 GETTABLEKS                       R7 R7 K16 ["BoxSessions"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K10 ["Src"]
       63 GETTABLEKS                       R8 R8 K17 ["Util"]
       65 GETTABLEKS                       R8 R8 K18 ["BoxSessionsViewModel"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K10 ["Src"]
       72 GETTABLEKS                       R9 R9 K19 ["Types"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K10 ["Src"]
       79 GETTABLEKS                       R10 R10 K17 ["Util"]
       81 GETTABLEKS                       R10 R10 K20 ["createLocalization"]
       83 CALL                             R9 1 1
       84 GETIMPORT                        R10 K5 [require]
       86 GETTABLEKS                       R11 R0 K10 ["Src"]
       88 GETTABLEKS                       R11 R11 K21 ["Host"]
       90 GETTABLEKS                       R11 R11 K22 ["createHeldOriginals"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K10 ["Src"]
       97 GETTABLEKS                       R12 R12 K21 ["Host"]
       99 GETTABLEKS                       R12 R12 K23 ["createModelBoxes"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K5 [require]
      104 GETTABLEKS                       R13 R0 K10 ["Src"]
      106 GETTABLEKS                       R13 R13 K24 ["Hooks"]
      108 GETTABLEKS                       R13 R13 K25 ["useSessionSteps"]
      110 CALL                             R12 1 1
      111 GETTABLEKS                       R13 R7 K26 ["ResultActions"]
      113 GETTABLEKS                       R14 R2 K27 ["createContext"]
      115 LOADNIL                          R15
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K30 [table.freeze]
      119 NEWTABLE                         R16 0 0
      121 CALL                             R15 1 1
      122 GETIMPORT                        R16 K30 [table.freeze]
      124 DUPTABLE                         R17 K45 [{["Prompt"] = "RBX_Gen3dTexturePrompt", ["Model"] = "RBX_Gen3dTextureModel", ["AutoSelectView"] = "RBX_Gen3dTextureAutoSelectView", ["KeepExistingUv"] = "RBX_Gen3dTextureKeepExistingUv", ["TexturePreviewId"] = "RBX_Gen3dTexturePreviewId", ["GenerationId"] = "RBX_Gen3dTextureGenerationId", ["PreviewImageIndex"] = "RBX_Gen3dTexturePreviewImageIndex"}]
      125 CALL                             R16 1 1
      126 GETIMPORT                        R17 K30 [table.freeze]
      128 DUPTABLE                         R18 K51 [{["prompt"] = "", ["model"] = "", ["autoSelectView"] = True}]
      129 CALL                             R17 1 1
      130 DUPCLOSURE                       R18 K52 [PROTO_0]
      131 DUPCLOSURE                       R19 K53 [PROTO_1]
      132 DUPCLOSURE                       R20 K54 [PROTO_2]
      133 CAPTURE                          VAL R15
      134 CAPTURE                          VAL R16
      135 CAPTURE                          VAL R18
      136 DUPCLOSURE                       R21 K55 [PROTO_3]
      137 CAPTURE                          VAL R16
      138 CAPTURE                          VAL R10
      139 DUPCLOSURE                       R22 K56 [PROTO_5]
      140 CAPTURE                          VAL R7
      141 CAPTURE                          VAL R13
      142 CAPTURE                          VAL R1
      143 DUPCLOSURE                       R23 K57 [PROTO_14]
      144 CAPTURE                          VAL R2
      145 CAPTURE                          VAL R14
      146 CAPTURE                          VAL R4
      147 CAPTURE                          VAL R9
      148 CAPTURE                          VAL R11
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R21
      151 CAPTURE                          VAL R17
      152 CAPTURE                          VAL R7
      153 CAPTURE                          VAL R3
      154 CAPTURE                          VAL R5
      155 CAPTURE                          VAL R18
      156 CAPTURE                          VAL R22
      157 CAPTURE                          VAL R20
      158 CAPTURE                          VAL R13
      159 DUPTABLE                         R24 K65 [{"Context", "Attributes", "toAttributes", "getTexturePreviewId", "readForm", "Session", "getBoxState"}]
      160 SETTABLEKS                       R14 R24 K58 ["Context"]
      162 SETTABLEKS                       R16 R24 K59 ["Attributes"]
      164 SETTABLEKS                       R20 R24 K60 ["toAttributes"]
      166 SETTABLEKS                       R18 R24 K61 ["getTexturePreviewId"]
      168 SETTABLEKS                       R21 R24 K62 ["readForm"]
      170 SETTABLEKS                       R23 R24 K63 ["Session"]
      172 SETTABLEKS                       R22 R24 K64 ["getBoxState"]
      174 RETURN                           R24 1
