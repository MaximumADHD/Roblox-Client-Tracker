PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ImageSelectionOps"]
        3 GETTABLEKS                       R1 R1 K1 ["createOrchestrator"]
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 DUPTABLE                         R3 K8 [{"slotCount", "textPrompt", "extraImages", "imageGenerationIds", "model", "onSlotChanged"}]
        8 GETTABLEKS                       R4 R0 K2 ["slotCount"]
       10 SETTABLEKS                       R4 R3 K2 ["slotCount"]
       12 GETTABLEKS                       R4 R0 K3 ["textPrompt"]
       14 SETTABLEKS                       R4 R3 K3 ["textPrompt"]
       16 GETTABLEKS                       R4 R0 K4 ["extraImages"]
       18 SETTABLEKS                       R4 R3 K4 ["extraImages"]
       20 GETTABLEKS                       R4 R0 K5 ["imageGenerationIds"]
       22 SETTABLEKS                       R4 R3 K5 ["imageGenerationIds"]
       24 GETUPVAL                         R4 2
       25 GETTABLEKS                       R4 R4 K9 ["getFStringAssistantMeshGenImageGenModelOverride"]
       27 CALL                             R4 0 1
       28 SETTABLEKS                       R4 R3 K6 ["model"]
       30 GETTABLEKS                       R4 R0 K7 ["onSlotChanged"]
       32 SETTABLEKS                       R4 R3 K7 ["onSlotChanged"]
       34 CALL                             R1 2 -1
       35 RETURN                           R1 -1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["type"]
        2 JUMPIFNOTEQKS                    R2 K1 ["auto"] ; [+3]
        4 DUPTABLE                         R1 K3 [{[1] = "one"}]
        5 RETURN                           R1 1
        6 MOVE                             R1 R0
        7 RETURN                           R1 1

PROTO_2:
        0 DUPTABLE                         R1 K3 [{"status", "thumbnailContent", "errorMessage"}]
        1 GETTABLEKS                       R2 R0 K0 ["status"]
        3 SETTABLEKS                       R2 R1 K0 ["status"]
        5 GETTABLEKS                       R2 R0 K4 ["thumbnailTempId"]
        7 SETTABLEKS                       R2 R1 K1 ["thumbnailContent"]
        9 GETTABLEKS                       R2 R0 K2 ["errorMessage"]
       11 SETTABLEKS                       R2 R1 K2 ["errorMessage"]
       13 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 RETURN                           R0 1

PROTO_5:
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

PROTO_6:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 SETTABLEKS                       R1 R0 K0 ["current"]
        8 GETUPVAL                         R0 2
        9 LOADNIL                          R1
       10 CALL                             R0 1 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 JUMPIFEQKNIL                     R1 ; [+8]
        6 GETIMPORT                        R1 K3 [string.match]
        8 MOVE                             R2 R0
        9 LOADK                            R3 K4 ["%S"]
       10 CALL                             R1 2 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+4]
       13 GETUPVAL                         R1 2
       14 CALL                             R1 0 0
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 3
       17 LOADB                            R3 0
       18 NAMECALL                         R1 R1 K5 ["GenerateGUID"]
       20 CALL                             R1 2 1
       21 GETUPVAL                         R2 4
       22 SETTABLEKS                       R1 R2 K0 ["current"]
       24 GETUPVAL                         R2 5
       25 GETUPVAL                         R3 6
       26 GETTABLEKS                       R3 R3 K6 ["currentStepId"]
       28 CALL                             R3 0 1
       29 SETTABLEKS                       R3 R2 K0 ["current"]
       31 GETUPVAL                         R2 7
       32 DUPTABLE                         R3 K9 [{["status"] = "Suggesting"}]
       33 CALL                             R2 1 0
       34 GETUPVAL                         R2 1
       35 GETUPVAL                         R4 8
       36 GETTABLEKS                       R4 R4 K10 ["MeshGenSuggestParts"]
       38 LOADNIL                          R5
       39 DUPTABLE                         R6 K13 [{"requestId", "prompt"}]
       40 SETTABLEKS                       R1 R6 K11 ["requestId"]
       42 SETTABLEKS                       R0 R6 K12 ["prompt"]
       44 NAMECALL                         R2 R2 K14 ["FireHost"]
       46 CALL                             R2 4 0
       47 RETURN                           R0 0

PROTO_11:
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["current"]
        4 GETTABLEKS                       R1 R1 K1 ["parts"]
        6 GETTABLEKS                       R1 R1 K2 ["type"]
        8 JUMPIFNOTEQKS                    R1 K3 ["auto"] ; [+8]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K0 ["current"]
       13 JUMPIFEQKNIL                     R1 ; [+2]
       15 LOADB                            R0 0 +1
       16 LOADB                            R0 1
       17 GETUPVAL                         R1 2
       18 GETTABLEKS                       R1 R1 K0 ["current"]
       20 JUMPIFNOT                        R1 ; [+8]
       21 JUMPIFNOT                        R0 ; [+7]
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K0 ["current"]
       25 JUMPIFNOTEQKNIL                  R1 ; [+3]
       27 GETUPVAL                         R1 4
       28 CALL                             R1 0 0
       29 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 GETTABLEKS                       R0 R0 K0 ["current"]
        8 JUMPIFNOT                        R0 ; [+2]
        9 GETUPVAL                         R0 3
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_13:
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
       19 GETUPVAL                         R2 0
       20 LOADNIL                          R3
       21 SETTABLEKS                       R3 R2 K4 ["current"]
       23 GETTABLEKS                       R2 R1 K5 ["ok"]
       25 JUMPIFEQKB                       R2 TRUE ; [+19]
       27 GETUPVAL                         R2 1
       28 DUPTABLE                         R3 K9 [{["status"] = "Failed", ["errorMessage"]}]
       29 GETTABLEKS                       R6 R1 K8 ["errorMessage"]
       31 FASTCALL1                        TYPEOF R6 ; [+2]
       32 GETIMPORT                        R5 K1 [typeof]
       34 CALL                             R5 1 1
       35 JUMPIFNOTEQKS                    R5 K10 ["string"] ; [+4]
       37 GETTABLEKS                       R4 R1 K8 ["errorMessage"]
       39 JUMP                             ; [+1]
       40 LOADK                            R4 K11 [""]
       41 SETTABLEKS                       R4 R3 K8 ["errorMessage"]
       43 CALL                             R2 1 0
       44 RETURN                           R0 0
       45 NEWTABLE                         R2 0 0
       47 GETTABLEKS                       R4 R1 K12 ["names"]
       49 FASTCALL1                        TYPEOF R4 ; [+2]
       50 GETIMPORT                        R3 K1 [typeof]
       52 CALL                             R3 1 1
       53 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+30]
       55 GETTABLEKS                       R3 R1 K12 ["names"]
       57 LOADNIL                          R4
       58 LOADNIL                          R5
       59 FORGPREP                         R3
       60 FASTCALL1                        TYPEOF R7 ; [+3]
       61 MOVE                             R9 R7
       62 GETIMPORT                        R8 K1 [typeof]
       64 CALL                             R8 1 1
       65 JUMPIFNOTEQKS                    R8 K10 ["string"] ; [+16]
       67 LENGTH                           R8 R2
       68 GETUPVAL                         R9 2
       69 GETTABLEKS                       R9 R9 K13 ["MeshGenConstants"]
       71 GETTABLEKS                       R9 R9 K14 ["MAX_PARTS"]
       73 JUMPIFNOTLT                      R8 R9 ; [+8]
       75 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
       77 MOVE                             R9 R2
       78 MOVE                             R10 R7
       79 GETIMPORT                        R8 K16 [table.insert]
       81 CALL                             R8 2 0
       82 FORGLOOP                         R3 2 ; [-23]
       84 GETUPVAL                         R3 3
       85 GETTABLEKS                       R3 R3 K17 ["fromPartNames"]
       87 MOVE                             R4 R2
       88 CALL                             R3 1 1
       89 GETUPVAL                         R4 4
       90 GETTABLEKS                       R4 R4 K4 ["current"]
       92 GETUPVAL                         R5 4
       93 DUPTABLE                         R6 K20 [{"prompt", "options"}]
       94 GETTABLEKS                       R7 R4 K18 ["prompt"]
       96 SETTABLEKS                       R7 R6 K18 ["prompt"]
       98 GETUPVAL                         R7 5
       99 GETTABLEKS                       R7 R7 K21 ["join"]
      101 GETTABLEKS                       R8 R4 K19 ["options"]
      103 DUPTABLE                         R9 K23 [{"parts"}]
      104 SETTABLEKS                       R3 R9 K22 ["parts"]
      106 CALL                             R7 2 1
      107 SETTABLEKS                       R7 R6 K19 ["options"]
      109 SETTABLEKS                       R6 R5 K4 ["current"]
      111 GETUPVAL                         R5 1
      112 LOADNIL                          R6
      113 CALL                             R5 1 0
      114 GETUPVAL                         R5 6
      115 GETUPVAL                         R6 5
      116 GETTABLEKS                       R6 R6 K21 ["join"]
      118 GETUPVAL                         R7 7
      119 GETTABLEKS                       R7 R7 K4 ["current"]
      121 DUPTABLE                         R8 K23 [{"parts"}]
      122 SETTABLEKS                       R3 R8 K22 ["parts"]
      124 CALL                             R6 2 -1
      125 CALL                             R5 -1 0
      126 GETUPVAL                         R5 8
      127 GETTABLEKS                       R5 R5 K4 ["current"]
      129 GETUPVAL                         R6 8
      130 LOADNIL                          R7
      131 SETTABLEKS                       R7 R6 K4 ["current"]
      133 JUMPIFNOT                        R5 ; [+5]
      134 GETUPVAL                         R6 9
      135 GETTABLEKS                       R6 R6 K24 ["complete"]
      137 MOVE                             R7 R5
      138 CALL                             R6 1 0
      139 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["MeshGenPartsSuggested"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          UPVAL U10
       17 CAPTURE                          UPVAL U11
       18 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       20 CALL                             R0 3 2
       21 NEWCLOSURE                       R2 P1
       22 CAPTURE                          VAL R1
       23 RETURN                           R2 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 LOADNIL                          R2
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETTABLEKS                       R1 R0 K1 ["cancel"]
       10 CALL                             R1 0 0
       11 RETURN                           R0 0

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
        1 GETTABLE                         R1 R0 R2
        2 GETUPVAL                         R2 1
        3 JUMPIFNOTEQ                      R1 R2 ; [+2]
        5 RETURN                           R0 1
        6 GETIMPORT                        R1 K2 [table.clone]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 0
       11 GETUPVAL                         R3 1
       12 SETTABLE                         R3 R1 R2
       13 RETURN                           R1 1

PROTO_20:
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
       25 GETTABLEKS                       R3 R1 K6 ["imageGenerationId"]
       27 JUMPIFNOT                        R3 ; [+5]
       28 GETUPVAL                         R4 3
       29 NEWCLOSURE                       R5 P1
       30 CAPTURE                          VAL R0
       31 CAPTURE                          VAL R3
       32 CALL                             R4 1 0
       33 GETTABLEKS                       R4 R1 K1 ["status"]
       35 JUMPIFNOTEQKS                    R4 K7 ["Ready"] ; [+13]
       37 GETUPVAL                         R4 4
       38 GETTABLEKS                       R4 R4 K0 ["current"]
       40 JUMPIFNOTEQ                      R4 R0 ; [+8]
       42 GETUPVAL                         R4 4
       43 LOADNIL                          R5
       44 SETTABLEKS                       R5 R4 K0 ["current"]
       46 GETUPVAL                         R4 5
       47 MOVE                             R5 R0
       48 CALL                             R4 1 0
       49 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 0
        2 GETUPVAL                         R1 1
        3 DUPCLOSURE                       R2 K0 [PROTO_17]
        4 CAPTURE                          UPVAL U2
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 3
        7 LOADNIL                          R2
        8 CALL                             R1 1 0
        9 GETUPVAL                         R1 4
       10 NEWTABLE                         R2 0 0
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 5
       14 CALL                             R1 0 1
       15 LOADNIL                          R2
       16 GETUPVAL                         R3 6
       17 DUPTABLE                         R4 K6 [{"slotCount", "textPrompt", "extraImages", "imageGenerationIds", "onSlotChanged"}]
       18 GETUPVAL                         R5 7
       19 GETTABLEKS                       R5 R5 K7 ["REFERENCE_COUNT"]
       21 SETTABLEKS                       R5 R4 K1 ["slotCount"]
       23 GETUPVAL                         R5 8
       24 GETTABLEKS                       R5 R5 K8 ["current"]
       26 SETTABLEKS                       R5 R4 K2 ["textPrompt"]
       28 LENGTH                           R6 R1
       29 LOADN                            R7 0
       30 JUMPIFNOTLT                      R7 R6 ; [+5]
       32 GETUPVAL                         R5 9
       33 MOVE                             R6 R1
       34 CALL                             R5 1 1
       35 JUMP                             ; [+1]
       36 LOADNIL                          R5
       37 SETTABLEKS                       R5 R4 K3 ["extraImages"]
       39 SETTABLEKS                       R0 R4 K4 ["imageGenerationIds"]
       41 NEWCLOSURE                       R5 P1
       42 CAPTURE                          UPVAL U10
       43 CAPTURE                          REF R2
       44 CAPTURE                          UPVAL U1
       45 CAPTURE                          UPVAL U4
       46 CAPTURE                          UPVAL U11
       47 CAPTURE                          UPVAL U3
       48 SETTABLEKS                       R5 R4 K5 ["onSlotChanged"]
       50 CALL                             R3 1 1
       51 MOVE                             R2 R3
       52 GETUPVAL                         R3 10
       53 SETTABLEKS                       R2 R3 K8 ["current"]
       55 GETTABLEKS                       R3 R2 K9 ["start"]
       57 CALL                             R3 0 0
       58 CLOSEUPVALS                      R2
       59 RETURN                           R0 0

PROTO_22:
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

PROTO_23:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_24:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 RETURN                           R0 1

PROTO_25:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 DUPTABLE                         R1 K6 [{"status", "startTime", "maxTriangles", "generationId", "modelRbxmUrl", "errorMessage"}]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["status"]
        8 SETTABLEKS                       R2 R1 K0 ["status"]
       10 GETTABLEKS                       R2 R0 K1 ["startTime"]
       12 SETTABLEKS                       R2 R1 K1 ["startTime"]
       14 GETTABLEKS                       R2 R0 K2 ["maxTriangles"]
       16 SETTABLEKS                       R2 R1 K2 ["maxTriangles"]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K3 ["generationId"]
       21 JUMPIF                           R2 ; [+2]
       22 GETTABLEKS                       R2 R0 K3 ["generationId"]
       24 SETTABLEKS                       R2 R1 K3 ["generationId"]
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K4 ["modelRbxmUrl"]
       29 JUMPIF                           R2 ; [+2]
       30 GETTABLEKS                       R2 R0 K4 ["modelRbxmUrl"]
       32 SETTABLEKS                       R2 R1 K4 ["modelRbxmUrl"]
       34 GETUPVAL                         R2 0
       35 GETTABLEKS                       R2 R2 K5 ["errorMessage"]
       37 SETTABLEKS                       R2 R1 K5 ["errorMessage"]
       39 RETURN                           R1 1

PROTO_26:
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

PROTO_27:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_28:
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

PROTO_29:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 GETIMPORT                        R1 K2 [table.clone]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 GETUPVAL                         R2 0
        9 GETTABLEKS                       R2 R2 K3 ["Publishing"]
       11 SETTABLEKS                       R2 R1 K4 ["status"]
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R1 K5 ["errorMessage"]
       16 RETURN                           R1 1

PROTO_30:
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
       15 JUMPIFNOTEQ                      R0 R2 ; [+37]
       17 JUMPIFNOT                        R1 ; [+35]
       18 GETUPVAL                         R2 4
       19 JUMPIFNOT                        R2 ; [+33]
       20 GETUPVAL                         R2 5
       21 GETTABLEKS                       R2 R2 K3 ["begin"]
       23 GETUPVAL                         R3 6
       24 LOADK                            R5 K4 ["MeshGen"]
       25 LOADK                            R6 K5 ["RevertMeshWaypoint"]
       26 NAMECALL                         R3 R3 K6 ["getText"]
       28 CALL                             R3 3 -1
       29 CALL                             R2 -1 0
       30 GETUPVAL                         R2 2
       31 LOADNIL                          R3
       32 SETTABLEKS                       R3 R2 K1 ["current"]
       34 GETUPVAL                         R2 4
       35 GETUPVAL                         R4 7
       36 GETTABLEKS                       R4 R4 K7 ["MeshGenRevert"]
       38 LOADNIL                          R5
       39 DUPTABLE                         R6 K9 [{"requestId"}]
       40 SETTABLEKS                       R1 R6 K8 ["requestId"]
       42 NAMECALL                         R2 R2 K10 ["FireHost"]
       44 CALL                             R2 4 0
       45 GETUPVAL                         R2 1
       46 LOADNIL                          R3
       47 SETTABLEKS                       R3 R2 K1 ["current"]
       49 GETUPVAL                         R2 8
       50 LOADNIL                          R3
       51 CALL                             R2 1 0
       52 RETURN                           R0 0
       53 GETUPVAL                         R2 3
       54 GETTABLEKS                       R2 R2 K11 ["Accept"]
       56 JUMPIFNOTEQ                      R0 R2 ; [+19]
       58 JUMPIFNOT                        R1 ; [+17]
       59 GETUPVAL                         R2 4
       60 JUMPIFNOT                        R2 ; [+15]
       61 GETUPVAL                         R2 8
       62 DUPCLOSURE                       R3 K12 [PROTO_29]
       63 CAPTURE                          UPVAL U9
       64 CALL                             R2 1 0
       65 GETUPVAL                         R2 4
       66 GETUPVAL                         R4 7
       67 GETTABLEKS                       R4 R4 K13 ["MeshGenAccept"]
       69 LOADNIL                          R5
       70 DUPTABLE                         R6 K9 [{"requestId"}]
       71 SETTABLEKS                       R1 R6 K8 ["requestId"]
       73 NAMECALL                         R2 R2 K10 ["FireHost"]
       75 CALL                             R2 4 0
       76 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_32:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+4]
        2 GETUPVAL                         R1 1
        3 GETUPVAL                         R2 0
        4 GETTABLE                         R0 R1 R2
        5 JUMP                             ; [+1]
        6 LOADNIL                          R0
        7 GETUPVAL                         R1 2
        8 GETUPVAL                         R2 2
        9 JUMPIFNOT                        R2 ; [+10]
       10 JUMPIFNOT                        R0 ; [+9]
       11 GETIMPORT                        R2 K2 [table.clone]
       13 GETUPVAL                         R3 2
       14 CALL                             R2 1 1
       15 GETTABLEKS                       R3 R0 K3 ["thumbnailContent"]
       17 SETTABLEKS                       R3 R2 K4 ["referenceImage"]
       19 MOVE                             R1 R2
       20 DUPTABLE                         R2 K14 [{"prompt", "promptImages", "options", "referenceSlots", "selectedReferenceIndex", "generation", "isNamingParts", "suggestsParts", "partSuggestion"}]
       21 GETUPVAL                         R3 3
       22 SETTABLEKS                       R3 R2 K5 ["prompt"]
       24 GETUPVAL                         R3 4
       25 GETTABLEKS                       R3 R3 K15 ["state"]
       27 SETTABLEKS                       R3 R2 K6 ["promptImages"]
       29 GETUPVAL                         R3 5
       30 SETTABLEKS                       R3 R2 K7 ["options"]
       32 GETUPVAL                         R3 1
       33 SETTABLEKS                       R3 R2 K8 ["referenceSlots"]
       35 GETUPVAL                         R3 0
       36 SETTABLEKS                       R3 R2 K9 ["selectedReferenceIndex"]
       38 SETTABLEKS                       R1 R2 K10 ["generation"]
       40 GETUPVAL                         R3 6
       41 SETTABLEKS                       R3 R2 K11 ["isNamingParts"]
       43 GETUPVAL                         R3 7
       44 SETTABLEKS                       R3 R2 K12 ["suggestsParts"]
       46 GETUPVAL                         R3 8
       47 SETTABLEKS                       R3 R2 K13 ["partSuggestion"]
       49 GETUPVAL                         R3 9
       50 GETTABLEKS                       R3 R3 K16 ["getProgress"]
       52 MOVE                             R4 R2
       53 GETUPVAL                         R5 10
       54 CALL                             R3 2 1
       55 GETUPVAL                         R4 11
       56 GETTABLEKS                       R4 R4 K17 ["current"]
       58 JUMPIFNOT                        R4 ; [+26]
       59 GETUPVAL                         R5 9
       60 GETTABLEKS                       R5 R5 K18 ["isStartingReferences"]
       62 MOVE                             R6 R2
       63 GETUPVAL                         R7 10
       64 CALL                             R5 2 1
       65 JUMPIFNOT                        R5 ; [+19]
       66 DUPTABLE                         R5 K21 [{"referenceIds", "selectedReferenceIndex", "isNamingParts", "generationId"}]
       67 GETTABLEKS                       R6 R4 K19 ["referenceIds"]
       69 SETTABLEKS                       R6 R5 K19 ["referenceIds"]
       71 GETTABLEKS                       R6 R4 K9 ["selectedReferenceIndex"]
       73 SETTABLEKS                       R6 R5 K9 ["selectedReferenceIndex"]
       75 GETTABLEKS                       R6 R3 K11 ["isNamingParts"]
       77 SETTABLEKS                       R6 R5 K11 ["isNamingParts"]
       79 GETTABLEKS                       R6 R3 K20 ["generationId"]
       81 SETTABLEKS                       R6 R5 K20 ["generationId"]
       83 MOVE                             R3 R5
       84 JUMP                             ; [+23]
       85 GETUPVAL                         R5 12
       86 GETTABLEKS                       R5 R5 K17 ["current"]
       88 JUMPIFNOT                        R5 ; [+19]
       89 JUMPIFNOT                        R4 ; [+18]
       90 DUPTABLE                         R5 K21 [{"referenceIds", "selectedReferenceIndex", "isNamingParts", "generationId"}]
       91 GETTABLEKS                       R6 R3 K19 ["referenceIds"]
       93 SETTABLEKS                       R6 R5 K19 ["referenceIds"]
       95 GETTABLEKS                       R6 R4 K9 ["selectedReferenceIndex"]
       97 SETTABLEKS                       R6 R5 K9 ["selectedReferenceIndex"]
       99 GETTABLEKS                       R6 R3 K11 ["isNamingParts"]
      101 SETTABLEKS                       R6 R5 K11 ["isNamingParts"]
      103 GETTABLEKS                       R6 R3 K20 ["generationId"]
      105 SETTABLEKS                       R6 R5 K20 ["generationId"]
      107 MOVE                             R3 R5
      108 GETUPVAL                         R5 11
      109 SETTABLEKS                       R3 R5 K17 ["current"]
      111 GETUPVAL                         R5 13
      112 GETTABLEKS                       R5 R5 K22 ["stepFor"]
      114 GETUPVAL                         R6 9
      115 GETTABLEKS                       R6 R6 K23 ["getProgressKey"]
      117 MOVE                             R7 R3
      118 CALL                             R6 1 -1
      119 CALL                             R5 -1 1
      120 JUMPIFNOT                        R5 ; [+22]
      121 GETTABLEKS                       R6 R5 K24 ["id"]
      123 GETUPVAL                         R7 14
      124 GETTABLEKS                       R7 R7 K17 ["current"]
      126 JUMPIFEQ                         R6 R7 ; [+16]
      128 GETUPVAL                         R6 14
      129 GETTABLEKS                       R7 R5 K24 ["id"]
      131 SETTABLEKS                       R7 R6 K17 ["current"]
      133 GETUPVAL                         R6 15
      134 DUPTABLE                         R7 K25 [{"prompt", "options"}]
      135 GETUPVAL                         R8 3
      136 SETTABLEKS                       R8 R7 K5 ["prompt"]
      138 GETUPVAL                         R8 5
      139 SETTABLEKS                       R8 R7 K7 ["options"]
      141 SETTABLEKS                       R7 R6 K17 ["current"]
      143 GETUPVAL                         R6 15
      144 GETTABLEKS                       R6 R6 K17 ["current"]
      146 GETUPVAL                         R7 16
      147 DUPTABLE                         R8 K31 [{"box", "attributes", "step", "panel", "onAction"}]
      148 GETUPVAL                         R9 9
      149 GETTABLEKS                       R9 R9 K32 ["getBoxState"]
      151 MOVE                             R10 R2
      152 GETUPVAL                         R11 17
      153 CALL                             R9 2 1
      154 SETTABLEKS                       R9 R8 K26 ["box"]
      156 GETUPVAL                         R9 9
      157 GETTABLEKS                       R9 R9 K33 ["toAttributes"]
      159 GETTABLEKS                       R10 R6 K5 ["prompt"]
      161 GETTABLEKS                       R11 R6 K7 ["options"]
      163 MOVE                             R12 R3
      164 CALL                             R9 3 1
      165 SETTABLEKS                       R9 R8 K27 ["attributes"]
      167 SETTABLEKS                       R5 R8 K28 ["step"]
      169 SETTABLEKS                       R2 R8 K29 ["panel"]
      171 GETUPVAL                         R9 18
      172 SETTABLEKS                       R9 R8 K30 ["onAction"]
      174 CALL                             R7 1 0
      175 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["Model"]
        3 GETTABLEKS                       R2 R2 K1 ["onSessionIntent"]
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R4 2
        7 MOVE                             R5 R0
        8 MOVE                             R6 R1
        9 CALL                             R2 4 -1
       10 RETURN                           R2 -1

PROTO_34:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIFNOTEQ                      R0 R1 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["edit"]
        9 GETUPVAL                         R2 2
       10 LOADK                            R4 K2 ["MeshGen"]
       11 LOADK                            R5 K3 ["EditPromptWaypoint"]
       12 NAMECALL                         R2 R2 K4 ["getText"]
       14 CALL                             R2 3 -1
       15 CALL                             R1 -1 0
       16 GETUPVAL                         R1 0
       17 SETTABLEKS                       R0 R1 K0 ["current"]
       19 GETUPVAL                         R1 3
       20 GETTABLEKS                       R1 R1 K0 ["current"]
       22 JUMPIFNOT                        R1 ; [+22]
       23 GETUPVAL                         R1 4
       24 GETTABLEKS                       R1 R1 K0 ["current"]
       26 GETTABLEKS                       R1 R1 K5 ["parts"]
       28 GETTABLEKS                       R1 R1 K6 ["type"]
       30 JUMPIFEQKS                       R1 K7 ["auto"] ; [+14]
       32 GETUPVAL                         R1 5
       33 GETUPVAL                         R2 6
       34 GETTABLEKS                       R2 R2 K8 ["join"]
       36 GETUPVAL                         R3 4
       37 GETTABLEKS                       R3 R3 K0 ["current"]
       39 DUPTABLE                         R4 K9 [{"parts"}]
       40 DUPTABLE                         R5 K10 [{["type"] = "auto"}]
       41 SETTABLEKS                       R5 R4 K5 ["parts"]
       43 CALL                             R2 2 -1
       44 CALL                             R1 -1 0
       45 GETUPVAL                         R1 7
       46 CALL                             R1 0 0
       47 GETUPVAL                         R1 8
       48 DUPTABLE                         R2 K13 [{"prompt", "options"}]
       49 SETTABLEKS                       R0 R2 K11 ["prompt"]
       51 GETUPVAL                         R3 4
       52 GETTABLEKS                       R3 R3 K0 ["current"]
       54 SETTABLEKS                       R3 R2 K12 ["options"]
       56 SETTABLEKS                       R2 R1 K0 ["current"]
       58 GETUPVAL                         R1 9
       59 MOVE                             R2 R0
       60 CALL                             R1 1 0
       61 RETURN                           R0 0

PROTO_35:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["edit"]
        3 GETUPVAL                         R2 1
        4 LOADK                            R4 K1 ["MeshGen"]
        5 LOADK                            R5 K2 ["ChangeOptionsWaypoint"]
        6 NAMECALL                         R2 R2 K3 ["getText"]
        8 CALL                             R2 3 -1
        9 CALL                             R1 -1 0
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 GETUPVAL                         R1 3
       14 DUPTABLE                         R2 K6 [{"prompt", "options"}]
       15 GETUPVAL                         R3 4
       16 GETTABLEKS                       R3 R3 K7 ["current"]
       18 SETTABLEKS                       R3 R2 K4 ["prompt"]
       20 SETTABLEKS                       R0 R2 K5 ["options"]
       22 SETTABLEKS                       R2 R1 K7 ["current"]
       24 RETURN                           R0 0

PROTO_36:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["begin"]
        3 GETUPVAL                         R2 1
        4 LOADK                            R4 K1 ["MeshGen"]
        5 LOADK                            R5 K2 ["EditPartNamesWaypoint"]
        6 NAMECALL                         R2 R2 K3 ["getText"]
        8 CALL                             R2 3 -1
        9 CALL                             R1 -1 0
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K4 ["join"]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K5 ["current"]
       16 DUPTABLE                         R3 K7 [{"parts"}]
       17 GETUPVAL                         R4 4
       18 GETTABLEKS                       R4 R4 K8 ["fromPartNames"]
       20 MOVE                             R5 R0
       21 CALL                             R4 1 1
       22 SETTABLEKS                       R4 R3 K6 ["parts"]
       24 CALL                             R1 2 1
       25 GETUPVAL                         R2 5
       26 MOVE                             R3 R1
       27 CALL                             R2 1 0
       28 GETUPVAL                         R2 6
       29 DUPTABLE                         R3 K11 [{"prompt", "options"}]
       30 GETUPVAL                         R4 7
       31 GETTABLEKS                       R4 R4 K5 ["current"]
       33 SETTABLEKS                       R4 R3 K9 ["prompt"]
       35 SETTABLEKS                       R1 R3 K10 ["options"]
       37 SETTABLEKS                       R3 R2 K5 ["current"]
       39 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 CALL                             R0 0 0
        9 GETUPVAL                         R0 3
       10 LOADNIL                          R1
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_38:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLEKS                       R2 R2 K1 ["imageIds"]
        5 LENGTH                           R1 R2
        6 LOADN                            R2 0
        7 JUMPIFLT                         R2 R1 ; [+2]
        9 LOADB                            R0 0 +1
       10 LOADB                            R0 1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K0 ["current"]
       14 JUMPIFNOTEQKS                    R1 K2 [""] ; [+2]
       16 JUMPIFNOT                        R0 ; [+6]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K0 ["current"]
       20 GETTABLEKS                       R1 R1 K3 ["isLoading"]
       22 JUMPIFNOT                        R1 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R1 2
       25 GETTABLEKS                       R1 R1 K4 ["begin"]
       27 GETUPVAL                         R2 3
       28 LOADK                            R4 K5 ["MeshGen"]
       29 LOADK                            R5 K6 ["GeneratePreviewsWaypoint"]
       30 NAMECALL                         R2 R2 K7 ["getText"]
       32 CALL                             R2 3 1
       33 NEWCLOSURE                       R3 P0
       34 CAPTURE                          UPVAL U4
       35 CAPTURE                          UPVAL U5
       36 CAPTURE                          UPVAL U6
       37 CAPTURE                          UPVAL U7
       38 CALL                             R1 2 0
       39 RETURN                           R0 0

PROTO_39:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+26]
        5 GETTABLEKS                       R2 R1 K1 ["status"]
        7 JUMPIFNOTEQKS                    R2 K2 ["Ready"] ; [+23]
        9 GETUPVAL                         R2 1
       10 LOADNIL                          R3
       11 SETTABLEKS                       R3 R2 K0 ["current"]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K3 ["begin"]
       16 GETUPVAL                         R3 3
       17 LOADK                            R5 K4 ["MeshGen"]
       18 LOADK                            R6 K5 ["SelectPreviewWaypoint"]
       19 NAMECALL                         R3 R3 K6 ["getText"]
       21 CALL                             R3 3 -1
       22 CALL                             R2 -1 0
       23 GETUPVAL                         R2 4
       24 LOADB                            R3 0
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 5
       27 CALL                             R2 0 0
       28 GETUPVAL                         R2 6
       29 MOVE                             R3 R0
       30 CALL                             R2 1 0
       31 RETURN                           R0 0

PROTO_40:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 1
        5 CALL                             R0 0 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["begin"]
       10 GETUPVAL                         R1 3
       11 LOADK                            R3 K2 ["MeshGen"]
       12 LOADK                            R4 K3 ["NamePartsWaypoint"]
       13 NAMECALL                         R1 R1 K4 ["getText"]
       15 CALL                             R1 3 1
       16 NEWCLOSURE                       R2 P0
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U1
       19 CALL                             R0 2 0
       20 RETURN                           R0 0

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+11]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["begin"]
        7 GETUPVAL                         R1 2
        8 LOADK                            R3 K2 ["MeshGen"]
        9 LOADK                            R4 K3 ["SuggestPartsWaypoint"]
       10 NAMECALL                         R1 R1 K4 ["getText"]
       12 CALL                             R1 3 1
       13 GETUPVAL                         R2 3
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_43:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_44:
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

PROTO_45:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["current"]
        8 JUMPIFNOT                        R0 ; [+6]
        9 JUMPIFNOT                        R1 ; [+5]
       10 GETTABLEKS                       R2 R0 K1 ["getSlot"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R2
       16 JUMPIFNOT                        R0 ; [+6]
       17 GETTABLEKS                       R3 R0 K2 ["cancel"]
       19 CALL                             R3 0 0
       20 GETUPVAL                         R3 3
       21 DUPCLOSURE                       R4 K3 [PROTO_44]
       22 CALL                             R3 1 0
       23 GETUPVAL                         R3 4
       24 LOADB                            R5 0
       25 NAMECALL                         R3 R3 K4 ["GenerateGUID"]
       27 CALL                             R3 2 1
       28 GETUPVAL                         R4 5
       29 SETTABLEKS                       R3 R4 K0 ["current"]
       31 GETUPVAL                         R4 6
       32 DUPTABLE                         R5 K8 [{"status", "startTime", "maxTriangles"}]
       33 GETUPVAL                         R6 7
       34 GETTABLEKS                       R6 R6 K9 ["Generating"]
       36 SETTABLEKS                       R6 R5 K5 ["status"]
       38 GETIMPORT                        R6 K12 [os.clock]
       40 CALL                             R6 0 1
       41 SETTABLEKS                       R6 R5 K6 ["startTime"]
       43 GETUPVAL                         R6 8
       44 GETTABLEKS                       R6 R6 K0 ["current"]
       46 GETTABLEKS                       R6 R6 K7 ["maxTriangles"]
       48 SETTABLEKS                       R6 R5 K7 ["maxTriangles"]
       50 CALL                             R4 1 0
       51 GETUPVAL                         R4 9
       52 GETUPVAL                         R6 10
       53 GETTABLEKS                       R6 R6 K13 ["MeshGenGenerate"]
       55 LOADNIL                          R7
       56 DUPTABLE                         R8 K20 [{"requestId", "sessionId", "prompt", "output", "parts", "maxTriangles", "referenceImageUrl"}]
       57 SETTABLEKS                       R3 R8 K14 ["requestId"]
       59 GETUPVAL                         R9 11
       60 SETTABLEKS                       R9 R8 K15 ["sessionId"]
       62 GETUPVAL                         R9 12
       63 GETTABLEKS                       R9 R9 K0 ["current"]
       65 SETTABLEKS                       R9 R8 K16 ["prompt"]
       67 GETUPVAL                         R9 8
       68 GETTABLEKS                       R9 R9 K0 ["current"]
       70 GETTABLEKS                       R9 R9 K17 ["output"]
       72 SETTABLEKS                       R9 R8 K17 ["output"]
       74 GETUPVAL                         R10 8
       75 GETTABLEKS                       R10 R10 K0 ["current"]
       77 GETTABLEKS                       R10 R10 K18 ["parts"]
       79 GETTABLEKS                       R11 R10 K21 ["type"]
       81 JUMPIFNOTEQKS                    R11 K22 ["auto"] ; [+3]
       83 DUPTABLE                         R9 K24 [{["type"] = "one"}]
       84 JUMP                             ; [+1]
       85 MOVE                             R9 R10
       86 SETTABLEKS                       R9 R8 K18 ["parts"]
       88 GETUPVAL                         R9 8
       89 GETTABLEKS                       R9 R9 K0 ["current"]
       91 GETTABLEKS                       R9 R9 K7 ["maxTriangles"]
       93 SETTABLEKS                       R9 R8 K7 ["maxTriangles"]
       95 JUMPIFNOT                        R2 ; [+3]
       96 GETTABLEKS                       R9 R2 K25 ["presignedUrl"]
       98 JUMP                             ; [+1]
       99 LOADNIL                          R9
      100 SETTABLEKS                       R9 R8 K19 ["referenceImageUrl"]
      102 NAMECALL                         R4 R4 K26 ["FireHost"]
      104 CALL                             R4 4 0
      105 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+9]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["current"]
        5 JUMPIF                           R0 ; [+5]
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 JUMPIFNOTEQKNIL                  R0 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R0 3
       13 GETTABLEKS                       R0 R0 K1 ["begin"]
       15 GETUPVAL                         R1 4
       16 LOADK                            R3 K2 ["MeshGen"]
       17 LOADK                            R4 K3 ["GenerateMeshWaypoint"]
       18 NAMECALL                         R1 R1 K4 ["getText"]
       20 CALL                             R1 3 1
       21 NEWCLOSURE                       R2 P0
       22 CAPTURE                          UPVAL U5
       23 CAPTURE                          UPVAL U6
       24 CAPTURE                          UPVAL U2
       25 CAPTURE                          UPVAL U7
       26 CAPTURE                          UPVAL U8
       27 CAPTURE                          UPVAL U9
       28 CAPTURE                          UPVAL U10
       29 CAPTURE                          UPVAL U11
       30 CAPTURE                          UPVAL U12
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          UPVAL U13
       33 CAPTURE                          UPVAL U14
       34 CAPTURE                          UPVAL U15
       35 CALL                             R0 2 0
       36 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["isFinished"]
        6 MOVE                             R2 R0
        7 CALL                             R1 1 1
        8 JUMPIF                           R1 ; [+6]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K2 ["isPublishing"]
       12 MOVE                             R2 R0
       13 CALL                             R1 1 1
       14 JUMPIFNOT                        R1 ; [+1]
       15 RETURN                           R0 0
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K3 ["begin"]
       19 GETUPVAL                         R2 3
       20 LOADK                            R4 K4 ["MeshGen"]
       21 LOADK                            R5 K5 ["CancelMeshWaypoint"]
       22 NAMECALL                         R2 R2 K6 ["getText"]
       24 CALL                             R2 3 -1
       25 CALL                             R1 -1 0
       26 GETUPVAL                         R1 4
       27 CALL                             R1 0 0
       28 GETUPVAL                         R1 5
       29 LOADNIL                          R2
       30 CALL                             R1 1 0
       31 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_49:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 NEWTABLE                         R1 0 13
        6 GETUPVAL                         R3 3
        7 GETTABLEKS                       R3 R3 K0 ["SetPrompt"]
        9 NEWCLOSURE                       R4 P1
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 CAPTURE                          UPVAL U6
       13 CAPTURE                          UPVAL U7
       14 CAPTURE                          UPVAL U8
       15 CAPTURE                          UPVAL U9
       16 CAPTURE                          UPVAL U10
       17 CAPTURE                          UPVAL U11
       18 CAPTURE                          UPVAL U12
       19 CAPTURE                          UPVAL U13
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K1 ["Model"]
       23 GETTABLEKS                       R5 R5 K2 ["onSessionIntent"]
       25 GETUPVAL                         R6 1
       26 GETUPVAL                         R7 2
       27 MOVE                             R8 R3
       28 MOVE                             R9 R4
       29 CALL                             R5 4 1
       30 MOVE                             R2 R5
       31 GETUPVAL                         R4 3
       32 GETTABLEKS                       R4 R4 K3 ["AddPromptImage"]
       34 GETUPVAL                         R5 14
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K1 ["Model"]
       38 GETTABLEKS                       R6 R6 K2 ["onSessionIntent"]
       40 GETUPVAL                         R7 1
       41 GETUPVAL                         R8 2
       42 MOVE                             R9 R4
       43 MOVE                             R10 R5
       44 CALL                             R6 4 1
       45 MOVE                             R3 R6
       46 GETUPVAL                         R5 3
       47 GETTABLEKS                       R5 R5 K4 ["RemovePromptImage"]
       49 GETUPVAL                         R6 15
       50 GETUPVAL                         R7 0
       51 GETTABLEKS                       R7 R7 K1 ["Model"]
       53 GETTABLEKS                       R7 R7 K2 ["onSessionIntent"]
       55 GETUPVAL                         R8 1
       56 GETUPVAL                         R9 2
       57 MOVE                             R10 R5
       58 MOVE                             R11 R6
       59 CALL                             R7 4 1
       60 MOVE                             R4 R7
       61 GETUPVAL                         R6 3
       62 GETTABLEKS                       R6 R6 K5 ["SetOptions"]
       64 NEWCLOSURE                       R7 P2
       65 CAPTURE                          UPVAL U5
       66 CAPTURE                          UPVAL U6
       67 CAPTURE                          UPVAL U9
       68 CAPTURE                          UPVAL U12
       69 CAPTURE                          UPVAL U4
       70 GETUPVAL                         R8 0
       71 GETTABLEKS                       R8 R8 K1 ["Model"]
       73 GETTABLEKS                       R8 R8 K2 ["onSessionIntent"]
       75 GETUPVAL                         R9 1
       76 GETUPVAL                         R10 2
       77 MOVE                             R11 R6
       78 MOVE                             R12 R7
       79 CALL                             R8 4 1
       80 MOVE                             R5 R8
       81 GETUPVAL                         R7 3
       82 GETTABLEKS                       R7 R7 K6 ["SetPartNames"]
       84 NEWCLOSURE                       R8 P3
       85 CAPTURE                          UPVAL U5
       86 CAPTURE                          UPVAL U6
       87 CAPTURE                          UPVAL U10
       88 CAPTURE                          UPVAL U8
       89 CAPTURE                          UPVAL U0
       90 CAPTURE                          UPVAL U9
       91 CAPTURE                          UPVAL U12
       92 CAPTURE                          UPVAL U4
       93 GETUPVAL                         R9 0
       94 GETTABLEKS                       R9 R9 K1 ["Model"]
       96 GETTABLEKS                       R9 R9 K2 ["onSessionIntent"]
       98 GETUPVAL                         R10 1
       99 GETUPVAL                         R11 2
      100 MOVE                             R12 R7
      101 MOVE                             R13 R8
      102 CALL                             R9 4 1
      103 MOVE                             R6 R9
      104 GETUPVAL                         R8 3
      105 GETTABLEKS                       R8 R8 K7 ["GenerateReferences"]
      107 NEWCLOSURE                       R9 P4
      108 CAPTURE                          UPVAL U16
      109 CAPTURE                          UPVAL U4
      110 CAPTURE                          UPVAL U5
      111 CAPTURE                          UPVAL U6
      112 CAPTURE                          UPVAL U17
      113 CAPTURE                          UPVAL U18
      114 CAPTURE                          UPVAL U11
      115 CAPTURE                          UPVAL U19
      116 GETUPVAL                         R10 0
      117 GETTABLEKS                       R10 R10 K1 ["Model"]
      119 GETTABLEKS                       R10 R10 K2 ["onSessionIntent"]
      121 GETUPVAL                         R11 1
      122 GETUPVAL                         R12 2
      123 MOVE                             R13 R8
      124 MOVE                             R14 R9
      125 CALL                             R10 4 1
      126 MOVE                             R7 R10
      127 GETUPVAL                         R9 3
      128 GETTABLEKS                       R9 R9 K8 ["SelectReference"]
      130 NEWCLOSURE                       R10 P5
      131 CAPTURE                          UPVAL U20
      132 CAPTURE                          UPVAL U17
      133 CAPTURE                          UPVAL U5
      134 CAPTURE                          UPVAL U6
      135 CAPTURE                          UPVAL U18
      136 CAPTURE                          UPVAL U11
      137 CAPTURE                          UPVAL U21
      138 GETUPVAL                         R11 0
      139 GETTABLEKS                       R11 R11 K1 ["Model"]
      141 GETTABLEKS                       R11 R11 K2 ["onSessionIntent"]
      143 GETUPVAL                         R12 1
      144 GETUPVAL                         R13 2
      145 MOVE                             R14 R9
      146 MOVE                             R15 R10
      147 CALL                             R11 4 1
      148 MOVE                             R8 R11
      149 GETUPVAL                         R10 3
      150 GETTABLEKS                       R10 R10 K9 ["SuggestParts"]
      152 NEWCLOSURE                       R11 P6
      153 CAPTURE                          UPVAL U22
      154 CAPTURE                          UPVAL U23
      155 CAPTURE                          UPVAL U5
      156 CAPTURE                          UPVAL U6
      157 CAPTURE                          UPVAL U18
      158 GETUPVAL                         R12 0
      159 GETTABLEKS                       R12 R12 K1 ["Model"]
      161 GETTABLEKS                       R12 R12 K2 ["onSessionIntent"]
      163 GETUPVAL                         R13 1
      164 GETUPVAL                         R14 2
      165 MOVE                             R15 R10
      166 MOVE                             R16 R11
      167 CALL                             R12 4 1
      168 MOVE                             R9 R12
      169 GETUPVAL                         R11 3
      170 GETTABLEKS                       R11 R11 K10 ["SuggestPartsAgain"]
      172 NEWCLOSURE                       R12 P7
      173 CAPTURE                          UPVAL U7
      174 CAPTURE                          UPVAL U5
      175 CAPTURE                          UPVAL U6
      176 CAPTURE                          UPVAL U24
      177 GETUPVAL                         R13 0
      178 GETTABLEKS                       R13 R13 K1 ["Model"]
      180 GETTABLEKS                       R13 R13 K2 ["onSessionIntent"]
      182 GETUPVAL                         R14 1
      183 GETUPVAL                         R15 2
      184 MOVE                             R16 R11
      185 MOVE                             R17 R12
      186 CALL                             R13 4 1
      187 MOVE                             R10 R13
      188 GETUPVAL                         R12 3
      189 GETTABLEKS                       R12 R12 K11 ["SetSuggestsParts"]
      191 NEWCLOSURE                       R13 P8
      192 CAPTURE                          UPVAL U7
      193 CAPTURE                          UPVAL U25
      194 GETUPVAL                         R14 0
      195 GETTABLEKS                       R14 R14 K1 ["Model"]
      197 GETTABLEKS                       R14 R14 K2 ["onSessionIntent"]
      199 GETUPVAL                         R15 1
      200 GETUPVAL                         R16 2
      201 MOVE                             R17 R12
      202 MOVE                             R18 R13
      203 CALL                             R14 4 1
      204 MOVE                             R11 R14
      205 GETUPVAL                         R13 3
      206 GETTABLEKS                       R13 R13 K12 ["Generate"]
      208 NEWCLOSURE                       R14 P9
      209 CAPTURE                          UPVAL U26
      210 CAPTURE                          UPVAL U27
      211 CAPTURE                          UPVAL U28
      212 CAPTURE                          UPVAL U5
      213 CAPTURE                          UPVAL U6
      214 CAPTURE                          UPVAL U29
      215 CAPTURE                          UPVAL U30
      216 CAPTURE                          UPVAL U31
      217 CAPTURE                          UPVAL U32
      218 CAPTURE                          UPVAL U33
      219 CAPTURE                          UPVAL U34
      220 CAPTURE                          UPVAL U35
      221 CAPTURE                          UPVAL U8
      222 CAPTURE                          UPVAL U36
      223 CAPTURE                          UPVAL U2
      224 CAPTURE                          UPVAL U4
      225 GETUPVAL                         R15 0
      226 GETTABLEKS                       R15 R15 K1 ["Model"]
      228 GETTABLEKS                       R15 R15 K2 ["onSessionIntent"]
      230 GETUPVAL                         R16 1
      231 GETUPVAL                         R17 2
      232 MOVE                             R18 R13
      233 MOVE                             R19 R14
      234 CALL                             R15 4 1
      235 MOVE                             R12 R15
      236 GETUPVAL                         R14 3
      237 GETTABLEKS                       R14 R14 K13 ["Cancel"]
      239 NEWCLOSURE                       R15 P10
      240 CAPTURE                          UPVAL U37
      241 CAPTURE                          UPVAL U0
      242 CAPTURE                          UPVAL U5
      243 CAPTURE                          UPVAL U6
      244 CAPTURE                          UPVAL U29
      245 CAPTURE                          UPVAL U34
      246 GETUPVAL                         R16 0
      247 GETTABLEKS                       R16 R16 K1 ["Model"]
      249 GETTABLEKS                       R16 R16 K2 ["onSessionIntent"]
      251 GETUPVAL                         R17 1
      252 GETUPVAL                         R18 2
      253 MOVE                             R19 R14
      254 MOVE                             R20 R15
      255 CALL                             R16 4 1
      256 MOVE                             R13 R16
      257 MOVE                             R14 R0
      258 GETUPVAL                         R15 3
      259 GETTABLEKS                       R15 R15 K14 ["Discard"]
      261 GETUPVAL                         R16 38
      262 CALL                             R14 2 -1
      263 SETLIST                          R1 R2 -1 [1]
      265 NEWCLOSURE                       R2 P11
      266 CAPTURE                          VAL R1
      267 RETURN                           R2 1

PROTO_50:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R1 1
        4 LOADB                            R3 0
        5 NAMECALL                         R1 R1 K0 ["GenerateGUID"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 2
        9 SETTABLEKS                       R1 R2 K1 ["current"]
       11 DUPTABLE                         R2 K6 [{"status", "startTime", "maxTriangles", "generationId"}]
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K7 ["Generating"]
       15 SETTABLEKS                       R3 R2 K2 ["status"]
       17 GETIMPORT                        R3 K10 [os.clock]
       19 CALL                             R3 0 1
       20 SETTABLEKS                       R3 R2 K3 ["startTime"]
       22 GETUPVAL                         R3 4
       23 GETTABLEKS                       R3 R3 K1 ["current"]
       25 GETTABLEKS                       R3 R3 K4 ["maxTriangles"]
       27 SETTABLEKS                       R3 R2 K4 ["maxTriangles"]
       29 SETTABLEKS                       R0 R2 K5 ["generationId"]
       31 GETUPVAL                         R3 5
       32 SETTABLEKS                       R2 R3 K1 ["current"]
       34 GETUPVAL                         R3 6
       35 MOVE                             R4 R2
       36 CALL                             R3 1 0
       37 GETUPVAL                         R3 0
       38 GETUPVAL                         R5 7
       39 GETTABLEKS                       R5 R5 K11 ["MeshGenGenerate"]
       41 LOADNIL                          R6
       42 DUPTABLE                         R7 K17 [{"requestId", "sessionId", "prompt", "output", "parts", "maxTriangles", "generationId"}]
       43 SETTABLEKS                       R1 R7 K12 ["requestId"]
       45 GETUPVAL                         R8 8
       46 SETTABLEKS                       R8 R7 K13 ["sessionId"]
       48 GETUPVAL                         R8 9
       49 GETTABLEKS                       R8 R8 K1 ["current"]
       51 SETTABLEKS                       R8 R7 K14 ["prompt"]
       53 GETUPVAL                         R8 4
       54 GETTABLEKS                       R8 R8 K1 ["current"]
       56 GETTABLEKS                       R8 R8 K15 ["output"]
       58 SETTABLEKS                       R8 R7 K15 ["output"]
       60 GETUPVAL                         R8 4
       61 GETTABLEKS                       R8 R8 K1 ["current"]
       63 GETTABLEKS                       R8 R8 K16 ["parts"]
       65 SETTABLEKS                       R8 R7 K16 ["parts"]
       67 GETUPVAL                         R8 4
       68 GETTABLEKS                       R8 R8 K1 ["current"]
       70 GETTABLEKS                       R8 R8 K4 ["maxTriangles"]
       72 SETTABLEKS                       R8 R7 K4 ["maxTriangles"]
       74 SETTABLEKS                       R0 R7 K5 ["generationId"]
       76 NAMECALL                         R3 R3 K18 ["FireHost"]
       78 CALL                             R3 4 0
       79 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 RETURN                           R0 1

PROTO_52:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R0 R1 K0 ["current"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["current"]
        6 LOADB                            R2 0
        7 GETIMPORT                        R3 K2 [next]
        9 GETTABLEKS                       R4 R0 K3 ["referenceIds"]
       11 CALL                             R3 1 1
       12 JUMPIFNOTEQKNIL                  R3 ; [+10]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K0 ["current"]
       17 LENGTH                           R3 R4
       18 LOADN                            R4 0
       19 JUMPIFLT                         R4 R3 ; [+2]
       21 LOADB                            R2 0 +1
       22 LOADB                            R2 1
       23 GETUPVAL                         R3 3
       24 GETTABLEKS                       R3 R3 K4 ["isSameReferenceIds"]
       26 MOVE                             R4 R1
       27 GETTABLEKS                       R5 R0 K3 ["referenceIds"]
       29 CALL                             R3 2 1
       30 JUMPIFNOT                        R3 ; [+1]
       31 JUMPIFNOT                        R2 ; [+34]
       32 GETIMPORT                        R3 K2 [next]
       34 GETTABLEKS                       R4 R0 K3 ["referenceIds"]
       36 CALL                             R3 1 1
       37 JUMPIFNOT                        R3 ; [+10]
       38 GETUPVAL                         R3 4
       39 GETTABLEKS                       R4 R0 K5 ["selectedReferenceIndex"]
       41 SETTABLEKS                       R4 R3 K0 ["current"]
       43 GETUPVAL                         R3 5
       44 GETTABLEKS                       R4 R0 K3 ["referenceIds"]
       46 CALL                             R3 1 0
       47 JUMP                             ; [+52]
       48 GETUPVAL                         R3 4
       49 LOADNIL                          R4
       50 SETTABLEKS                       R4 R3 K0 ["current"]
       52 GETUPVAL                         R3 6
       53 CALL                             R3 0 0
       54 GETUPVAL                         R3 7
       55 DUPCLOSURE                       R4 K6 [PROTO_51]
       56 CAPTURE                          UPVAL U8
       57 CALL                             R3 1 0
       58 GETUPVAL                         R3 9
       59 LOADNIL                          R4
       60 CALL                             R3 1 0
       61 GETUPVAL                         R3 10
       62 NEWTABLE                         R4 0 0
       64 CALL                             R3 1 0
       65 JUMP                             ; [+34]
       66 GETTABLEKS                       R3 R0 K5 ["selectedReferenceIndex"]
       68 GETUPVAL                         R4 11
       69 GETTABLEKS                       R4 R4 K0 ["current"]
       71 JUMPIFEQ                         R3 R4 ; [+28]
       73 GETTABLEKS                       R3 R0 K5 ["selectedReferenceIndex"]
       75 JUMPIFNOT                        R3 ; [+5]
       76 GETUPVAL                         R5 2
       77 GETTABLEKS                       R5 R5 K0 ["current"]
       79 GETTABLE                         R4 R5 R3
       80 JUMP                             ; [+1]
       81 LOADNIL                          R4
       82 JUMPIFEQKNIL                     R3 ; [+6]
       84 JUMPIFNOT                        R4 ; [+12]
       85 GETTABLEKS                       R5 R4 K7 ["status"]
       87 JUMPIFNOTEQKS                    R5 K8 ["Ready"] ; [+9]
       89 GETUPVAL                         R5 4
       90 LOADNIL                          R6
       91 SETTABLEKS                       R6 R5 K0 ["current"]
       93 GETUPVAL                         R5 9
       94 MOVE                             R6 R3
       95 CALL                             R5 1 0
       96 JUMP                             ; [+3]
       97 GETUPVAL                         R5 4
       98 SETTABLEKS                       R3 R5 K0 ["current"]
      100 GETUPVAL                         R3 12
      101 GETTABLEKS                       R3 R3 K0 ["current"]
      103 JUMPIFNOT                        R3 ; [+3]
      104 GETTABLEKS                       R4 R3 K9 ["generationId"]
      106 JUMP                             ; [+1]
      107 LOADNIL                          R4
      108 GETTABLEKS                       R5 R0 K9 ["generationId"]
      110 JUMPIFNOTEQ                      R5 R4 ; [+7]
      112 GETTABLEKS                       R5 R0 K9 ["generationId"]
      114 JUMPIFNOTEQKNIL                  R5 ; [+19]
      116 JUMPIFEQKNIL                     R3 ; [+17]
      118 GETUPVAL                         R5 13
      119 CALL                             R5 0 0
      120 GETUPVAL                         R5 12
      121 LOADNIL                          R6
      122 SETTABLEKS                       R6 R5 K0 ["current"]
      124 GETUPVAL                         R5 14
      125 LOADNIL                          R6
      126 CALL                             R5 1 0
      127 GETTABLEKS                       R5 R0 K9 ["generationId"]
      129 JUMPIFNOT                        R5 ; [+4]
      130 GETUPVAL                         R5 15
      131 GETTABLEKS                       R6 R0 K9 ["generationId"]
      133 CALL                             R5 1 0
      134 GETUPVAL                         R5 16
      135 GETTABLEKS                       R7 R0 K10 ["isNamingParts"]
      137 JUMPIFEQKB                       R7 TRUE ; [+2]
      139 LOADB                            R6 0 +1
      140 LOADB                            R6 1
      141 CALL                             R5 1 0
      142 GETTABLEKS                       R5 R0 K10 ["isNamingParts"]
      144 JUMPIFNOT                        R5 ; [+2]
      145 GETUPVAL                         R5 17
      146 CALL                             R5 0 0
      147 RETURN                           R0 0

PROTO_53:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 GETUPVAL                         R1 0
        4 LOADNIL                          R2
        5 SETTABLEKS                       R2 R1 K0 ["current"]
        7 JUMPIFNOT                        R0 ; [+3]
        8 GETUPVAL                         R1 1
        9 MOVE                             R2 R0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_54:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+53]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["fromAttributes"]
        5 GETUPVAL                         R1 0
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 2
        8 DUPTABLE                         R3 K3 [{"prompt", "options"}]
        9 SETTABLEKS                       R0 R3 K1 ["prompt"]
       11 SETTABLEKS                       R1 R3 K2 ["options"]
       13 SETTABLEKS                       R3 R2 K4 ["current"]
       15 GETUPVAL                         R2 3
       16 SETTABLEKS                       R0 R2 K4 ["current"]
       18 GETUPVAL                         R2 4
       19 MOVE                             R3 R0
       20 CALL                             R2 1 0
       21 GETUPVAL                         R2 5
       22 MOVE                             R3 R1
       23 CALL                             R2 1 0
       24 GETUPVAL                         R2 6
       25 CALL                             R2 0 0
       26 GETUPVAL                         R3 0
       27 GETUPVAL                         R4 7
       28 GETTABLEKS                       R4 R4 K5 ["STEP_ATTRIBUTE"]
       30 GETTABLE                         R2 R3 R4
       31 GETUPVAL                         R3 8
       32 GETTABLEKS                       R3 R3 K6 ["restore"]
       34 FASTCALL1                        TYPEOF R2 ; [+3]
       35 MOVE                             R6 R2
       36 GETIMPORT                        R5 K8 [typeof]
       38 CALL                             R5 1 1
       39 JUMPIFNOTEQKS                    R5 K9 ["string"] ; [+3]
       41 MOVE                             R4 R2
       42 JUMP                             ; [+1]
       43 LOADNIL                          R4
       44 CALL                             R3 1 1
       45 GETUPVAL                         R4 9
       46 GETUPVAL                         R5 1
       47 GETTABLEKS                       R5 R5 K10 ["readProgress"]
       49 GETUPVAL                         R6 0
       50 CALL                             R5 1 -1
       51 CALL                             R4 -1 0
       52 JUMPIFNOT                        R3 ; [+2]
       53 MOVE                             R4 R3
       54 CALL                             R4 0 0
       55 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useContext"]
        8 GETUPVAL                         R3 2
        9 CALL                             R2 1 1
       10 FASTCALL2K                       ASSERT R2 K1 ; [+5]
       12 MOVE                             R4 R2
       13 LOADK                            R5 K1 ["A mesh generation session needs to know whether to suggest its parts"]
       14 GETIMPORT                        R3 K3 [assert]
       16 CALL                             R3 2 0
       17 GETTABLEKS                       R3 R2 K4 ["suggestsParts"]
       19 GETTABLEKS                       R4 R2 K5 ["setSuggestsParts"]
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K6 ["useRef"]
       24 MOVE                             R6 R3
       25 CALL                             R5 1 1
       26 SETTABLEKS                       R3 R5 K7 ["current"]
       28 FASTCALL2K                       ASSERT R1 K8 ; [+5]
       30 MOVE                             R7 R1
       31 LOADK                            R8 K8 ["A mesh generation session needs its reference images"]
       32 GETIMPORT                        R6 K3 [assert]
       34 CALL                             R6 2 0
       35 GETTABLEKS                       R6 R1 K9 ["plugin"]
       37 GETUPVAL                         R7 0
       38 GETTABLEKS                       R7 R7 K0 ["useContext"]
       40 GETUPVAL                         R8 3
       41 CALL                             R7 1 1
       42 GETTABLEKS                       R8 R0 K10 ["sessionId"]
       44 GETTABLEKS                       R9 R0 K11 ["report"]
       46 GETTABLEKS                       R10 R0 K12 ["remove"]
       48 GETUPVAL                         R11 0
       49 GETTABLEKS                       R11 R11 K13 ["useMemo"]
       51 GETUPVAL                         R12 4
       52 NEWTABLE                         R13 0 0
       54 CALL                             R11 2 1
       55 GETUPVAL                         R12 0
       56 GETTABLEKS                       R12 R12 K14 ["useEffect"]
       58 NEWCLOSURE                       R13 P0
       59 CAPTURE                          VAL R11
       60 NEWTABLE                         R14 0 1
       62 MOVE                             R15 R11
       63 SETLIST                          R14 R15 1 [1]
       65 CALL                             R12 2 0
       66 GETUPVAL                         R12 5
       67 GETTABLEKS                       R12 R12 K15 ["fromAttributes"]
       69 GETTABLEKS                       R13 R0 K16 ["attributes"]
       71 CALL                             R12 1 2
       72 GETUPVAL                         R14 0
       73 GETTABLEKS                       R14 R14 K6 ["useRef"]
       75 GETUPVAL                         R15 5
       76 GETTABLEKS                       R15 R15 K17 ["readProgress"]
       78 GETTABLEKS                       R16 R0 K16 ["attributes"]
       80 CALL                             R15 1 1
       81 CALL                             R14 1 1
       82 GETUPVAL                         R15 0
       83 GETTABLEKS                       R15 R15 K18 ["useState"]
       85 NEWTABLE                         R16 0 0
       87 CALL                             R15 1 2
       88 GETUPVAL                         R17 0
       89 GETTABLEKS                       R17 R17 K6 ["useRef"]
       91 MOVE                             R18 R15
       92 CALL                             R17 1 1
       93 SETTABLEKS                       R15 R17 K7 ["current"]
       95 GETUPVAL                         R18 6
       96 CALL                             R18 0 1
       97 GETUPVAL                         R19 0
       98 GETTABLEKS                       R19 R19 K6 ["useRef"]
      100 LOADNIL                          R20
      101 CALL                             R19 1 1
      102 GETUPVAL                         R20 0
      103 GETTABLEKS                       R20 R20 K6 ["useRef"]
      105 DUPTABLE                         R21 K21 [{"prompt", "options"}]
      106 SETTABLEKS                       R12 R21 K19 ["prompt"]
      108 SETTABLEKS                       R13 R21 K20 ["options"]
      110 CALL                             R20 1 1
      111 GETUPVAL                         R21 0
      112 GETTABLEKS                       R21 R21 K6 ["useRef"]
      114 LOADNIL                          R22
      115 CALL                             R21 1 1
      116 GETUPVAL                         R22 0
      117 GETTABLEKS                       R22 R22 K18 ["useState"]
      119 MOVE                             R23 R12
      120 CALL                             R22 1 2
      121 GETUPVAL                         R24 7
      122 GETTABLEKS                       R25 R1 K22 ["promptImageServices"]
      124 DUPTABLE                         R26 K26 [{"maxCount", "maxCountMessage", "previewFailedMessage"}]
      125 GETUPVAL                         R27 5
      126 GETTABLEKS                       R27 R27 K27 ["MAX_PROMPT_IMAGES"]
      128 SETTABLEKS                       R27 R26 K23 ["maxCount"]
      130 LOADK                            R29 K28 ["MeshGenPanel"]
      131 LOADK                            R30 K29 ["MaxImages"]
      132 DUPTABLE                         R31 K31 [{"count"}]
      133 GETUPVAL                         R32 5
      134 GETTABLEKS                       R32 R32 K27 ["MAX_PROMPT_IMAGES"]
      136 SETTABLEKS                       R32 R31 K30 ["count"]
      138 NAMECALL                         R27 R11 K32 ["getText"]
      140 CALL                             R27 4 1
      141 SETTABLEKS                       R27 R26 K24 ["maxCountMessage"]
      143 LOADK                            R29 K28 ["MeshGenPanel"]
      144 LOADK                            R30 K33 ["PreviewFailed"]
      145 NAMECALL                         R27 R11 K32 ["getText"]
      147 CALL                             R27 3 1
      148 SETTABLEKS                       R27 R26 K25 ["previewFailedMessage"]
      150 CALL                             R24 2 1
      151 GETUPVAL                         R25 0
      152 GETTABLEKS                       R25 R25 K18 ["useState"]
      154 MOVE                             R26 R13
      155 CALL                             R25 1 2
      156 GETUPVAL                         R27 0
      157 GETTABLEKS                       R27 R27 K18 ["useState"]
      159 GETUPVAL                         R28 8
      160 CALL                             R27 1 2
      161 GETUPVAL                         R29 0
      162 GETTABLEKS                       R29 R29 K18 ["useState"]
      164 LOADNIL                          R30
      165 CALL                             R29 1 2
      166 GETUPVAL                         R31 0
      167 GETTABLEKS                       R31 R31 K18 ["useState"]
      169 LOADNIL                          R32
      170 CALL                             R31 1 2
      171 GETUPVAL                         R33 0
      172 GETTABLEKS                       R33 R33 K18 ["useState"]
      174 LOADNIL                          R34
      175 CALL                             R33 1 2
      176 GETUPVAL                         R35 0
      177 GETTABLEKS                       R35 R35 K18 ["useState"]
      179 LOADB                            R36 0
      180 CALL                             R35 1 2
      181 GETUPVAL                         R37 0
      182 GETTABLEKS                       R37 R37 K6 ["useRef"]
      184 MOVE                             R38 R35
      185 CALL                             R37 1 1
      186 GETUPVAL                         R38 0
      187 GETTABLEKS                       R38 R38 K6 ["useRef"]
      189 LOADNIL                          R39
      190 CALL                             R38 1 1
      191 GETUPVAL                         R39 0
      192 GETTABLEKS                       R39 R39 K6 ["useRef"]
      194 LOADNIL                          R40
      195 CALL                             R39 1 1
      196 GETUPVAL                         R40 0
      197 GETTABLEKS                       R40 R40 K6 ["useRef"]
      199 MOVE                             R41 R22
      200 CALL                             R40 1 1
      201 GETUPVAL                         R41 0
      202 GETTABLEKS                       R41 R41 K6 ["useRef"]
      204 MOVE                             R42 R25
      205 CALL                             R41 1 1
      206 GETUPVAL                         R42 0
      207 GETTABLEKS                       R42 R42 K6 ["useRef"]
      209 MOVE                             R43 R27
      210 CALL                             R42 1 1
      211 GETUPVAL                         R43 0
      212 GETTABLEKS                       R43 R43 K6 ["useRef"]
      214 MOVE                             R44 R29
      215 CALL                             R43 1 1
      216 GETUPVAL                         R44 0
      217 GETTABLEKS                       R44 R44 K6 ["useRef"]
      219 LOADNIL                          R45
      220 CALL                             R44 1 1
      221 GETUPVAL                         R45 0
      222 GETTABLEKS                       R45 R45 K6 ["useRef"]
      224 LOADNIL                          R46
      225 CALL                             R45 1 1
      226 GETUPVAL                         R46 0
      227 GETTABLEKS                       R46 R46 K6 ["useRef"]
      229 LOADNIL                          R47
      230 CALL                             R46 1 1
      231 GETUPVAL                         R47 0
      232 GETTABLEKS                       R47 R47 K6 ["useRef"]
      234 GETTABLEKS                       R48 R24 K34 ["state"]
      236 CALL                             R47 1 1
      237 GETTABLEKS                       R48 R24 K34 ["state"]
      239 SETTABLEKS                       R48 R47 K7 ["current"]
      241 GETUPVAL                         R48 0
      242 GETTABLEKS                       R48 R48 K6 ["useRef"]
      244 MOVE                             R49 R31
      245 CALL                             R48 1 1
      246 SETTABLEKS                       R31 R48 K7 ["current"]
      248 GETTABLEKS                       R49 R1 K35 ["createOrchestrator"]
      250 GETTABLEKS                       R50 R24 K36 ["pick"]
      252 GETTABLEKS                       R51 R24 K12 ["remove"]
      254 GETTABLEKS                       R52 R24 K37 ["getContents"]
      256 GETUPVAL                         R53 0
      257 GETTABLEKS                       R53 R53 K38 ["useCallback"]
      259 NEWCLOSURE                       R54 P1
      260 CAPTURE                          VAL R42
      261 CAPTURE                          VAL R28
      262 NEWTABLE                         R55 0 0
      264 CALL                             R53 2 1
      265 GETUPVAL                         R54 0
      266 GETTABLEKS                       R54 R54 K38 ["useCallback"]
      268 NEWCLOSURE                       R55 P2
      269 CAPTURE                          VAL R43
      270 CAPTURE                          VAL R30
      271 NEWTABLE                         R56 0 0
      273 CALL                             R54 2 1
      274 GETUPVAL                         R55 0
      275 GETTABLEKS                       R55 R55 K38 ["useCallback"]
      277 NEWCLOSURE                       R56 P3
      278 CAPTURE                          VAL R41
      279 CAPTURE                          VAL R26
      280 NEWTABLE                         R57 0 0
      282 CALL                             R55 2 1
      283 GETUPVAL                         R56 0
      284 GETTABLEKS                       R56 R56 K38 ["useCallback"]
      286 NEWCLOSURE                       R57 P4
      287 CAPTURE                          VAL R37
      288 CAPTURE                          VAL R36
      289 NEWTABLE                         R58 0 0
      291 CALL                             R56 2 1
      292 GETUPVAL                         R57 0
      293 GETTABLEKS                       R57 R57 K38 ["useCallback"]
      295 NEWCLOSURE                       R58 P5
      296 CAPTURE                          VAL R38
      297 CAPTURE                          VAL R39
      298 CAPTURE                          VAL R34
      299 NEWTABLE                         R59 0 0
      301 CALL                             R57 2 1
      302 GETUPVAL                         R58 0
      303 GETTABLEKS                       R58 R58 K38 ["useCallback"]
      305 NEWCLOSURE                       R59 P6
      306 CAPTURE                          VAL R40
      307 CAPTURE                          VAL R7
      308 CAPTURE                          VAL R57
      309 CAPTURE                          UPVAL U9
      310 CAPTURE                          VAL R38
      311 CAPTURE                          VAL R39
      312 CAPTURE                          VAL R18
      313 CAPTURE                          VAL R34
      314 CAPTURE                          UPVAL U10
      315 NEWTABLE                         R60 0 3
      317 MOVE                             R61 R7
      318 MOVE                             R62 R57
      319 MOVE                             R63 R18
      320 SETLIST                          R60 R61 3 [1]
      322 CALL                             R58 2 1
      323 GETUPVAL                         R59 0
      324 GETTABLEKS                       R59 R59 K38 ["useCallback"]
      326 NEWCLOSURE                       R60 P7
      327 CAPTURE                          VAL R41
      328 CAPTURE                          VAL R48
      329 CAPTURE                          VAL R5
      330 CAPTURE                          VAL R38
      331 CAPTURE                          VAL R58
      332 NEWTABLE                         R61 0 1
      334 MOVE                             R62 R58
      335 SETLIST                          R61 R62 1 [1]
      337 CALL                             R59 2 1
      338 GETUPVAL                         R60 0
      339 GETTABLEKS                       R60 R60 K14 ["useEffect"]
      341 NEWCLOSURE                       R61 P8
      342 CAPTURE                          VAL R3
      343 CAPTURE                          VAL R57
      344 CAPTURE                          VAL R37
      345 CAPTURE                          VAL R59
      346 NEWTABLE                         R62 0 3
      348 MOVE                             R63 R3
      349 MOVE                             R64 R57
      350 MOVE                             R65 R59
      351 SETLIST                          R62 R63 3 [1]
      353 CALL                             R60 2 0
      354 GETUPVAL                         R60 0
      355 GETTABLEKS                       R60 R60 K14 ["useEffect"]
      357 NEWCLOSURE                       R61 P9
      358 CAPTURE                          VAL R7
      359 CAPTURE                          UPVAL U10
      360 CAPTURE                          VAL R38
      361 CAPTURE                          VAL R34
      362 CAPTURE                          UPVAL U11
      363 CAPTURE                          UPVAL U5
      364 CAPTURE                          VAL R20
      365 CAPTURE                          UPVAL U12
      366 CAPTURE                          VAL R55
      367 CAPTURE                          VAL R41
      368 CAPTURE                          VAL R39
      369 CAPTURE                          VAL R18
      370 NEWTABLE                         R62 0 3
      372 MOVE                             R63 R7
      373 MOVE                             R64 R55
      374 MOVE                             R65 R18
      375 SETLIST                          R62 R63 3 [1]
      377 CALL                             R60 2 0
      378 GETUPVAL                         R60 0
      379 GETTABLEKS                       R60 R60 K38 ["useCallback"]
      381 NEWCLOSURE                       R61 P10
      382 CAPTURE                          VAL R44
      383 NEWTABLE                         R62 0 0
      385 CALL                             R60 2 1
      386 GETUPVAL                         R61 0
      387 GETTABLEKS                       R61 R61 K38 ["useCallback"]
      389 NEWCLOSURE                       R62 P11
      390 CAPTURE                          VAL R60
      391 CAPTURE                          VAL R53
      392 CAPTURE                          UPVAL U8
      393 CAPTURE                          VAL R54
      394 CAPTURE                          VAL R16
      395 CAPTURE                          VAL R52
      396 CAPTURE                          VAL R49
      397 CAPTURE                          UPVAL U5
      398 CAPTURE                          VAL R40
      399 CAPTURE                          UPVAL U13
      400 CAPTURE                          VAL R44
      401 CAPTURE                          VAL R45
      402 NEWTABLE                         R63 0 5
      404 MOVE                             R64 R49
      405 MOVE                             R65 R60
      406 MOVE                             R66 R53
      407 MOVE                             R67 R54
      408 MOVE                             R68 R52
      409 SETLIST                          R63 R64 5 [1]
      411 CALL                             R61 2 1
      412 GETUPVAL                         R62 0
      413 GETTABLEKS                       R62 R62 K38 ["useCallback"]
      415 NEWCLOSURE                       R63 P12
      416 CAPTURE                          VAL R46
      417 CAPTURE                          VAL R7
      418 CAPTURE                          UPVAL U10
      419 NEWTABLE                         R64 0 1
      421 MOVE                             R65 R7
      422 SETLIST                          R64 R65 1 [1]
      424 CALL                             R62 2 1
      425 GETUPVAL                         R63 0
      426 GETTABLEKS                       R63 R63 K14 ["useEffect"]
      428 NEWCLOSURE                       R64 P13
      429 CAPTURE                          VAL R60
      430 CAPTURE                          VAL R62
      431 NEWTABLE                         R65 0 2
      433 MOVE                             R66 R60
      434 MOVE                             R67 R62
      435 SETLIST                          R65 R66 2 [1]
      437 CALL                             R63 2 0
      438 GETUPVAL                         R63 0
      439 GETTABLEKS                       R63 R63 K14 ["useEffect"]
      441 NEWCLOSURE                       R64 P14
      442 CAPTURE                          VAL R7
      443 CAPTURE                          UPVAL U10
      444 CAPTURE                          VAL R46
      445 CAPTURE                          VAL R32
      446 NEWTABLE                         R65 0 1
      448 MOVE                             R66 R7
      449 SETLIST                          R65 R66 1 [1]
      451 CALL                             R63 2 0
      452 GETUPVAL                         R63 0
      453 GETTABLEKS                       R63 R63 K38 ["useCallback"]
      455 NEWCLOSURE                       R64 P15
      456 CAPTURE                          UPVAL U5
      457 CAPTURE                          VAL R48
      458 CAPTURE                          VAL R46
      459 CAPTURE                          UPVAL U14
      460 CAPTURE                          VAL R7
      461 CAPTURE                          VAL R18
      462 CAPTURE                          VAL R11
      463 CAPTURE                          UPVAL U10
      464 CAPTURE                          VAL R32
      465 CAPTURE                          UPVAL U15
      466 NEWTABLE                         R65 0 3
      468 MOVE                             R66 R7
      469 MOVE                             R67 R18
      470 MOVE                             R68 R11
      471 SETLIST                          R65 R66 3 [1]
      473 CALL                             R63 2 1
      474 LOADB                            R64 0
      475 JUMPIFEQKNIL                     R31 ; [+10]
      477 GETTABLEKS                       R65 R31 K39 ["status"]
      479 GETUPVAL                         R66 15
      480 GETTABLEKS                       R66 R66 K40 ["Published"]
      482 JUMPIFEQ                         R65 R66 ; [+2]
      484 LOADB                            R64 0 +1
      485 LOADB                            R64 1
      486 GETUPVAL                         R65 0
      487 GETTABLEKS                       R65 R65 K14 ["useEffect"]
      489 NEWCLOSURE                       R66 P16
      490 CAPTURE                          VAL R64
      491 CAPTURE                          VAL R10
      492 NEWTABLE                         R67 0 2
      494 MOVE                             R68 R64
      495 MOVE                             R69 R10
      496 SETLIST                          R67 R68 2 [1]
      498 CALL                             R65 2 0
      499 GETUPVAL                         R65 0
      500 GETTABLEKS                       R65 R65 K14 ["useEffect"]
      502 NEWCLOSURE                       R66 P17
      503 CAPTURE                          VAL R29
      504 CAPTURE                          VAL R27
      505 CAPTURE                          VAL R31
      506 CAPTURE                          VAL R22
      507 CAPTURE                          VAL R24
      508 CAPTURE                          VAL R25
      509 CAPTURE                          VAL R35
      510 CAPTURE                          VAL R3
      511 CAPTURE                          VAL R33
      512 CAPTURE                          UPVAL U5
      513 CAPTURE                          VAL R15
      514 CAPTURE                          VAL R19
      515 CAPTURE                          VAL R45
      516 CAPTURE                          VAL R18
      517 CAPTURE                          VAL R21
      518 CAPTURE                          VAL R20
      519 CAPTURE                          VAL R9
      520 CAPTURE                          VAL R11
      521 CAPTURE                          VAL R63
      522 NEWTABLE                         R67 0 13
      524 MOVE                             R68 R9
      525 MOVE                             R69 R63
      526 MOVE                             R70 R11
      527 MOVE                             R71 R22
      528 GETTABLEKS                       R72 R24 K34 ["state"]
      530 MOVE                             R73 R25
      531 MOVE                             R74 R27
      532 MOVE                             R75 R29
      533 MOVE                             R76 R31
      534 MOVE                             R77 R35
      535 MOVE                             R78 R3
      536 MOVE                             R79 R33
      537 MOVE                             R80 R15
      538 SETLIST                          R67 R68 13 [1]
      540 CALL                             R65 2 0
      541 GETUPVAL                         R65 0
      542 GETTABLEKS                       R65 R65 K14 ["useEffect"]
      544 NEWCLOSURE                       R66 P18
      545 CAPTURE                          UPVAL U5
      546 CAPTURE                          VAL R6
      547 CAPTURE                          VAL R8
      548 CAPTURE                          UPVAL U16
      549 CAPTURE                          VAL R40
      550 CAPTURE                          VAL R18
      551 CAPTURE                          VAL R11
      552 CAPTURE                          VAL R5
      553 CAPTURE                          VAL R41
      554 CAPTURE                          VAL R55
      555 CAPTURE                          UPVAL U12
      556 CAPTURE                          VAL R57
      557 CAPTURE                          VAL R20
      558 CAPTURE                          VAL R23
      559 CAPTURE                          VAL R50
      560 CAPTURE                          VAL R51
      561 CAPTURE                          VAL R47
      562 CAPTURE                          VAL R45
      563 CAPTURE                          VAL R56
      564 CAPTURE                          VAL R61
      565 CAPTURE                          VAL R42
      566 CAPTURE                          VAL R54
      567 CAPTURE                          VAL R37
      568 CAPTURE                          VAL R59
      569 CAPTURE                          VAL R58
      570 CAPTURE                          VAL R4
      571 CAPTURE                          VAL R7
      572 CAPTURE                          VAL R38
      573 CAPTURE                          VAL R43
      574 CAPTURE                          VAL R62
      575 CAPTURE                          VAL R44
      576 CAPTURE                          VAL R53
      577 CAPTURE                          UPVAL U9
      578 CAPTURE                          VAL R46
      579 CAPTURE                          VAL R32
      580 CAPTURE                          UPVAL U17
      581 CAPTURE                          UPVAL U10
      582 CAPTURE                          VAL R48
      583 CAPTURE                          VAL R10
      584 NEWTABLE                         R67 0 17
      586 MOVE                             R68 R6
      587 MOVE                             R69 R8
      588 MOVE                             R70 R7
      589 MOVE                             R71 R10
      590 MOVE                             R72 R61
      591 MOVE                             R73 R62
      592 MOVE                             R74 R53
      593 MOVE                             R75 R50
      594 MOVE                             R76 R51
      595 MOVE                             R77 R18
      596 MOVE                             R78 R11
      597 MOVE                             R79 R55
      598 MOVE                             R80 R57
      599 MOVE                             R81 R58
      600 MOVE                             R82 R59
      601 MOVE                             R83 R56
      602 SETLIST                          R67 R68 16 [1]
      604 MOVE                             R68 R4
      605 SETLIST                          R67 R68 1 [17]
      607 CALL                             R65 2 0
      608 GETUPVAL                         R65 0
      609 GETTABLEKS                       R65 R65 K38 ["useCallback"]
      611 NEWCLOSURE                       R66 P19
      612 CAPTURE                          VAL R7
      613 CAPTURE                          UPVAL U9
      614 CAPTURE                          VAL R46
      615 CAPTURE                          UPVAL U17
      616 CAPTURE                          VAL R41
      617 CAPTURE                          VAL R48
      618 CAPTURE                          VAL R32
      619 CAPTURE                          UPVAL U10
      620 CAPTURE                          VAL R8
      621 CAPTURE                          VAL R40
      622 NEWTABLE                         R67 0 2
      624 MOVE                             R68 R7
      625 MOVE                             R69 R8
      626 SETLIST                          R67 R68 2 [1]
      628 CALL                             R65 2 1
      629 GETUPVAL                         R66 0
      630 GETTABLEKS                       R66 R66 K38 ["useCallback"]
      632 NEWCLOSURE                       R67 P20
      633 CAPTURE                          VAL R19
      634 CAPTURE                          VAL R17
      635 CAPTURE                          VAL R42
      636 CAPTURE                          UPVAL U5
      637 CAPTURE                          VAL R45
      638 CAPTURE                          VAL R61
      639 CAPTURE                          VAL R60
      640 CAPTURE                          VAL R53
      641 CAPTURE                          UPVAL U8
      642 CAPTURE                          VAL R54
      643 CAPTURE                          VAL R16
      644 CAPTURE                          VAL R43
      645 CAPTURE                          VAL R48
      646 CAPTURE                          VAL R62
      647 CAPTURE                          VAL R32
      648 CAPTURE                          VAL R65
      649 CAPTURE                          VAL R56
      650 CAPTURE                          VAL R59
      651 NEWTABLE                         R68 0 8
      653 MOVE                             R69 R61
      654 MOVE                             R70 R60
      655 MOVE                             R71 R62
      656 MOVE                             R72 R65
      657 MOVE                             R73 R53
      658 MOVE                             R74 R54
      659 MOVE                             R75 R56
      660 MOVE                             R76 R59
      661 SETLIST                          R68 R69 8 [1]
      663 CALL                             R66 2 1
      664 GETUPVAL                         R67 0
      665 GETTABLEKS                       R67 R67 K14 ["useEffect"]
      667 NEWCLOSURE                       R68 P21
      668 CAPTURE                          VAL R14
      669 CAPTURE                          VAL R66
      670 NEWTABLE                         R69 0 1
      672 MOVE                             R70 R66
      673 SETLIST                          R69 R70 1 [1]
      675 CALL                             R67 2 0
      676 GETTABLEKS                       R67 R0 K41 ["restoredAttributes"]
      678 GETUPVAL                         R68 0
      679 GETTABLEKS                       R68 R68 K14 ["useEffect"]
      681 NEWCLOSURE                       R69 P22
      682 CAPTURE                          VAL R67
      683 CAPTURE                          UPVAL U5
      684 CAPTURE                          VAL R20
      685 CAPTURE                          VAL R40
      686 CAPTURE                          VAL R23
      687 CAPTURE                          VAL R55
      688 CAPTURE                          VAL R57
      689 CAPTURE                          UPVAL U18
      690 CAPTURE                          VAL R18
      691 CAPTURE                          VAL R66
      692 NEWTABLE                         R70 0 5
      694 MOVE                             R71 R67
      695 MOVE                             R72 R66
      696 MOVE                             R73 R18
      697 MOVE                             R74 R55
      698 MOVE                             R75 R57
      699 SETLIST                          R70 R71 5 [1]
      701 CALL                             R68 2 0
      702 LOADNIL                          R68
      703 RETURN                           R68 1

PROTO_56:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Gen3dMeshSuggestsParts"]
        2 NAMECALL                         R1 R1 K1 ["GetSetting"]
        4 CALL                             R1 2 1
        5 JUMPIFNOTEQKB                    R1 FALSE ; [+2]
        7 LOADB                            R0 0 +1
        8 LOADB                            R0 1
        9 RETURN                           R0 1

PROTO_57:
        0 GETUPVAL                         R1 0
        1 LOADK                            R3 K0 ["Gen3dMeshSuggestsParts"]
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K1 ["SetSetting"]
        5 CALL                             R1 3 0
        6 GETUPVAL                         R1 1
        7 MOVE                             R2 R0
        8 CALL                             R1 1 0
        9 RETURN                           R0 0

PROTO_58:
        0 DUPTABLE                         R0 K2 [{"suggestsParts", "setSuggestsParts"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["suggestsParts"]
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 SETTABLEKS                       R1 R0 K1 ["setSuggestsParts"]
        9 RETURN                           R0 1

PROTO_59:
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

PROTO_60:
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

PROTO_61:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["useState"]
        7 NEWCLOSURE                       R4 P0
        8 CAPTURE                          VAL R1
        9 CALL                             R3 1 2
       10 GETUPVAL                         R5 1
       11 GETTABLEKS                       R5 R5 K2 ["useMemo"]
       13 NEWCLOSURE                       R6 P1
       14 CAPTURE                          VAL R3
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R4
       17 NEWTABLE                         R7 0 2
       19 MOVE                             R8 R1
       20 MOVE                             R9 R3
       21 SETLIST                          R7 R8 2 [1]
       23 CALL                             R5 2 1
       24 GETTABLEKS                       R6 R0 K3 ["CreateReferenceOrchestrator"]
       26 JUMPIF                           R6 ; [+1]
       27 GETUPVAL                         R6 2
       28 GETUPVAL                         R7 1
       29 GETTABLEKS                       R7 R7 K2 ["useMemo"]
       31 NEWCLOSURE                       R8 P2
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R6
       34 CAPTURE                          VAL R0
       35 CAPTURE                          UPVAL U3
       36 NEWTABLE                         R9 0 3
       38 MOVE                             R10 R1
       39 MOVE                             R11 R6
       40 GETTABLEKS                       R12 R0 K4 ["PromptImageServices"]
       42 SETLIST                          R9 R10 3 [1]
       44 CALL                             R7 2 1
       45 GETUPVAL                         R8 1
       46 GETTABLEKS                       R8 R8 K5 ["useCallback"]
       48 NEWCLOSURE                       R9 P3
       49 CAPTURE                          UPVAL U4
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R2
       52 NEWTABLE                         R10 0 2
       54 MOVE                             R11 R1
       55 MOVE                             R12 R2
       56 SETLIST                          R10 R11 2 [1]
       58 CALL                             R8 2 1
       59 GETUPVAL                         R9 1
       60 GETTABLEKS                       R9 R9 K6 ["createElement"]
       62 GETUPVAL                         R10 5
       63 GETTABLEKS                       R10 R10 K7 ["Provider"]
       65 DUPTABLE                         R11 K9 [{"value"}]
       66 SETTABLEKS                       R7 R11 K8 ["value"]
       68 DUPTABLE                         R12 K11 [{"PartSuggestion"}]
       69 GETUPVAL                         R13 1
       70 GETTABLEKS                       R13 R13 K6 ["createElement"]
       72 GETUPVAL                         R14 6
       73 GETTABLEKS                       R14 R14 K7 ["Provider"]
       75 DUPTABLE                         R15 K9 [{"value"}]
       76 SETTABLEKS                       R5 R15 K8 ["value"]
       78 DUPTABLE                         R16 K13 [{"Sessions"}]
       79 GETUPVAL                         R17 1
       80 GETTABLEKS                       R17 R17 K6 ["createElement"]
       82 GETUPVAL                         R18 7
       83 DUPTABLE                         R19 K20 [{"Plugin", "Channel", "EditSessionId", "StartTriggered", "NewAttributes", "Session", "PublishPanel"}]
       84 SETTABLEKS                       R1 R19 K0 ["Plugin"]
       86 GETUPVAL                         R20 4
       87 GETTABLEKS                       R20 R20 K21 ["BoxSessions"]
       89 SETTABLEKS                       R20 R19 K14 ["Channel"]
       91 SETTABLEKS                       R2 R19 K15 ["EditSessionId"]
       93 GETTABLEKS                       R20 R0 K22 ["MeshGenActionTriggered"]
       95 SETTABLEKS                       R20 R19 K16 ["StartTriggered"]
       97 GETUPVAL                         R20 8
       98 SETTABLEKS                       R20 R19 K17 ["NewAttributes"]
      100 GETUPVAL                         R20 9
      101 SETTABLEKS                       R20 R19 K18 ["Session"]
      103 SETTABLEKS                       R8 R19 K19 ["PublishPanel"]
      105 CALL                             R17 2 1
      106 SETTABLEKS                       R17 R16 K12 ["Sessions"]
      108 CALL                             R13 3 1
      109 SETTABLEKS                       R13 R12 K10 ["PartSuggestion"]
      111 CALL                             R9 3 -1
      112 RETURN                           R9 -1

PROTO_62:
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
       17 GETTABLEKS                       R3 R3 K11 ["Dash"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["Gen3dCore"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K10 ["Packages"]
       31 GETTABLEKS                       R5 R5 K13 ["React"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K14 ["Src"]
       38 GETTABLEKS                       R6 R6 K15 ["Util"]
       40 GETTABLEKS                       R6 R6 K16 ["BoxSessionsViewModel"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K14 ["Src"]
       47 GETTABLEKS                       R7 R7 K17 ["Networking"]
       49 GETTABLEKS                       R7 R7 K18 ["Events"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K9 [require]
       54 GETTABLEKS                       R8 R1 K14 ["Src"]
       56 GETTABLEKS                       R8 R8 K15 ["Util"]
       58 GETTABLEKS                       R8 R8 K19 ["MeshGenViewModel"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K9 [require]
       63 GETTABLEKS                       R9 R1 K14 ["Src"]
       65 GETTABLEKS                       R9 R9 K20 ["Contexts"]
       67 GETTABLEKS                       R9 R9 K21 ["NetworkingContext"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K9 [require]
       72 GETTABLEKS                       R10 R1 K14 ["Src"]
       74 GETTABLEKS                       R10 R10 K20 ["Contexts"]
       76 GETTABLEKS                       R10 R10 K22 ["PartSuggestionContext"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K9 [require]
       81 GETTABLEKS                       R11 R1 K14 ["Src"]
       83 GETTABLEKS                       R11 R11 K20 ["Contexts"]
       85 GETTABLEKS                       R11 R11 K23 ["ReferenceImageContext"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K9 [require]
       90 GETTABLEKS                       R12 R1 K14 ["Src"]
       92 GETTABLEKS                       R12 R12 K24 ["Guest"]
       94 GETTABLEKS                       R12 R12 K25 ["buildImageSelectionServices"]
       96 CALL                             R11 1 1
       97 GETIMPORT                        R12 K9 [require]
       99 GETTABLEKS                       R13 R1 K14 ["Src"]
      101 GETTABLEKS                       R13 R13 K15 ["Util"]
      103 GETTABLEKS                       R13 R13 K26 ["createLocalization"]
      105 CALL                             R12 1 1
      106 GETIMPORT                        R13 K9 [require]
      108 GETTABLEKS                       R14 R1 K14 ["Src"]
      110 GETTABLEKS                       R14 R14 K24 ["Guest"]
      112 GETTABLEKS                       R14 R14 K27 ["createReferenceImageService"]
      114 CALL                             R13 1 1
      115 GETIMPORT                        R14 K9 [require]
      117 GETTABLEKS                       R15 R1 K28 ["Bin"]
      119 GETTABLEKS                       R15 R15 K29 ["Common"]
      121 GETTABLEKS                       R15 R15 K30 ["defineLuaFlags"]
      123 CALL                             R14 1 1
      124 GETIMPORT                        R15 K9 [require]
      126 GETTABLEKS                       R16 R1 K14 ["Src"]
      128 GETTABLEKS                       R16 R16 K31 ["Hooks"]
      130 GETTABLEKS                       R16 R16 K32 ["useHostSessionId"]
      132 CALL                             R15 1 1
      133 GETIMPORT                        R16 K9 [require]
      135 GETTABLEKS                       R17 R1 K14 ["Src"]
      137 GETTABLEKS                       R17 R17 K31 ["Hooks"]
      139 GETTABLEKS                       R17 R17 K33 ["useSessionSteps"]
      141 CALL                             R16 1 1
      142 GETIMPORT                        R17 K9 [require]
      144 GETTABLEKS                       R18 R1 K14 ["Src"]
      146 GETTABLEKS                       R18 R18 K34 ["Standalone"]
      148 GETTABLEKS                       R18 R18 K35 ["BoxSessions"]
      150 CALL                             R17 1 1
      151 GETTABLEKS                       R18 R7 K36 ["Intents"]
      153 GETTABLEKS                       R19 R3 K37 ["Gen3dTypes"]
      155 GETTABLEKS                       R19 R19 K38 ["Enums"]
      157 GETTABLEKS                       R19 R19 K39 ["PreviewState"]
      159 GETTABLEKS                       R20 R7 K40 ["PublishState"]
      161 GETTABLEKS                       R21 R5 K41 ["ResultActions"]
      163 GETTABLEKS                       R22 R3 K42 ["ImageAttachmentOps"]
      165 GETTABLEKS                       R22 R22 K43 ["toImageEntries"]
      167 GETTABLEKS                       R23 R3 K31 ["Hooks"]
      169 GETTABLEKS                       R23 R23 K44 ["useImageAttachments"]
      171 GETIMPORT                        R24 K47 [table.freeze]
      173 NEWTABLE                         R25 0 0
      175 CALL                             R24 1 1
      176 GETIMPORT                        R25 K47 [table.freeze]
      178 GETTABLEKS                       R26 R7 K48 ["toAttributes"]
      180 LOADK                            R27 K49 [""]
      181 GETTABLEKS                       R28 R7 K50 ["DEFAULT_OPTIONS"]
      183 CALL                             R26 2 -1
      184 CALL                             R25 -1 1
      185 DUPCLOSURE                       R26 K51 [PROTO_0]
      186 CAPTURE                          VAL R3
      187 CAPTURE                          VAL R11
      188 CAPTURE                          VAL R14
      189 DUPCLOSURE                       R27 K52 [PROTO_1]
      190 DUPCLOSURE                       R28 K53 [PROTO_2]
      191 DUPCLOSURE                       R29 K54 [PROTO_55]
      192 CAPTURE                          VAL R4
      193 CAPTURE                          VAL R10
      194 CAPTURE                          VAL R9
      195 CAPTURE                          VAL R8
      196 CAPTURE                          VAL R12
      197 CAPTURE                          VAL R7
      198 CAPTURE                          VAL R16
      199 CAPTURE                          VAL R23
      200 CAPTURE                          VAL R24
      201 CAPTURE                          VAL R0
      202 CAPTURE                          VAL R6
      203 CAPTURE                          VAL R3
      204 CAPTURE                          VAL R2
      205 CAPTURE                          VAL R22
      206 CAPTURE                          VAL R21
      207 CAPTURE                          VAL R20
      208 CAPTURE                          VAL R18
      209 CAPTURE                          VAL R19
      210 CAPTURE                          VAL R5
      211 DUPCLOSURE                       R30 K55 [PROTO_61]
      212 CAPTURE                          VAL R15
      213 CAPTURE                          VAL R4
      214 CAPTURE                          VAL R26
      215 CAPTURE                          VAL R13
      216 CAPTURE                          VAL R7
      217 CAPTURE                          VAL R10
      218 CAPTURE                          VAL R9
      219 CAPTURE                          VAL R17
      220 CAPTURE                          VAL R25
      221 CAPTURE                          VAL R29
      222 DUPCLOSURE                       R31 K56 [PROTO_62]
      223 CAPTURE                          VAL R4
      224 CAPTURE                          VAL R8
      225 CAPTURE                          VAL R30
      226 RETURN                           R31 1
