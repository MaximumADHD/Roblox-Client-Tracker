PROTO_0:
        0 DUPTABLE                         R0 K13 [{[1] = "Idle", ["requestId"] = "", ["prompt"] = "", ["model"] = "", ["autoSelectView"] = True, ["slots"], ["pickedSlotIndex"] = , ["errorMessage"] = , ["failureReason"] = }]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K8 ["slots"]
        5 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ImageSelectionOps"]
        3 GETTABLEKS                       R1 R1 K1 ["generateOneAsync"]
        5 GETUPVAL                         R2 1
        6 CALL                             R2 0 1
        7 MOVE                             R3 R0
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_2:
        0 LOADB                            R1 0
        1 GETTABLEKS                       R2 R0 K0 ["requestId"]
        3 JUMPIFEQKS                       R2 K1 [""] ; [+20]
        5 LOADB                            R1 0
        6 GETTABLEKS                       R2 R0 K0 ["requestId"]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K0 ["requestId"]
       11 JUMPIFEQ                         R2 R3 ; [+12]
       13 LOADB                            R1 0
       14 GETTABLEKS                       R2 R0 K2 ["stage"]
       16 JUMPIFEQKS                       R2 K3 ["Idle"] ; [+7]
       18 GETTABLEKS                       R2 R0 K2 ["stage"]
       20 JUMPIFNOTEQKS                    R2 K4 ["Failed"] ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 JUMPIFNOT                        R1 ; [+1]
       25 RETURN                           R0 1
       26 GETUPVAL                         R2 1
       27 JUMPIFNOTEQKS                    R2 K3 ["Idle"] ; [+4]
       29 GETUPVAL                         R2 2
       30 CALL                             R2 0 1
       31 RETURN                           R2 1
       32 DUPTABLE                         R2 K14 [{["stage"], [2], ["prompt"], ["model"], ["autoSelectView"], ["keepExistingUv"], ["slots"], ["pickedSlotIndex"] = , ["errorMessage"], ["failureReason"]}]
       33 GETUPVAL                         R3 1
       34 SETTABLEKS                       R3 R2 K2 ["stage"]
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K0 ["requestId"]
       39 SETTABLEKS                       R3 R2 K0 ["requestId"]
       41 GETUPVAL                         R3 3
       42 SETTABLEKS                       R3 R2 K5 ["prompt"]
       44 GETUPVAL                         R3 4
       45 SETTABLEKS                       R3 R2 K6 ["model"]
       47 GETTABLEKS                       R3 R0 K7 ["autoSelectView"]
       49 SETTABLEKS                       R3 R2 K7 ["autoSelectView"]
       51 GETTABLEKS                       R3 R0 K8 ["keepExistingUv"]
       53 SETTABLEKS                       R3 R2 K8 ["keepExistingUv"]
       55 NEWTABLE                         R3 0 0
       57 SETTABLEKS                       R3 R2 K9 ["slots"]
       59 GETUPVAL                         R3 5
       60 SETTABLEKS                       R3 R2 K12 ["errorMessage"]
       62 GETUPVAL                         R4 5
       63 JUMPIFNOT                        R4 ; [+8]
       64 GETUPVAL                         R3 6
       65 GETTABLEKS                       R3 R3 K15 ["GenerationUtils"]
       67 GETTABLEKS                       R3 R3 K16 ["classifyFailureReason"]
       69 GETUPVAL                         R4 5
       70 CALL                             R3 1 1
       71 JUMP                             ; [+1]
       72 LOADNIL                          R3
       73 SETTABLEKS                       R3 R2 K13 ["failureReason"]
       75 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R5 0
        1 GETTABLEKS                       R5 R5 K0 ["updateSession"]
        3 GETTABLEKS                       R6 R0 K1 ["uniqueId"]
        5 NEWCLOSURE                       R7 P0
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R3
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R4
       12 CAPTURE                          UPVAL U2
       13 CALL                             R5 2 0
       14 RETURN                           R0 0

PROTO_4:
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
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K5 ["current"]
       19 GETTABLEKS                       R4 R1 K3 ["requestId"]
       21 GETTABLE                         R2 R3 R4
       22 JUMPIFNOT                        R2 ; [+7]
       23 GETTABLEKS                       R3 R2 K6 ["onTextureComplete"]
       25 JUMPIFNOT                        R3 ; [+4]
       26 GETTABLEKS                       R3 R2 K6 ["onTextureComplete"]
       28 MOVE                             R4 R1
       29 CALL                             R3 1 0
       30 RETURN                           R0 0

PROTO_5:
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
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K5 ["current"]
       19 GETTABLEKS                       R4 R1 K3 ["requestId"]
       21 GETTABLE                         R2 R3 R4
       22 JUMPIFNOT                        R2 ; [+7]
       23 GETTABLEKS                       R3 R2 K6 ["onInsertComplete"]
       25 JUMPIFNOT                        R3 ; [+4]
       26 GETTABLEKS                       R3 R2 K6 ["onInsertComplete"]
       28 MOVE                             R4 R1
       29 CALL                             R3 1 0
       30 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+2]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["TextureGenerationComplete"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U2
        9 NAMECALL                         R0 R0 K1 ["OnGuestEvent"]
       11 CALL                             R0 3 2
       12 GETUPVAL                         R2 0
       13 GETUPVAL                         R4 1
       14 GETTABLEKS                       R4 R4 K2 ["InsertComplete"]
       16 NEWCLOSURE                       R5 P1
       17 CAPTURE                          UPVAL U2
       18 NAMECALL                         R2 R2 K1 ["OnGuestEvent"]
       20 CALL                             R2 3 2
       21 NEWCLOSURE                       R4 P2
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R3
       24 RETURN                           R4 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 SETUPVAL                         R0 1
        6 GETUPVAL                         R1 2
        7 NAMECALL                         R1 R1 K0 ["Fire"]
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+6]
        2 LOADB                            R0 1
        3 SETUPVAL                         R0 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Fire"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_10:
        0 LOADB                            R3 0
        1 DUPTABLE                         R4 K4 [{[1] = False, ["errorMessage"] = "timeout"}]
        2 GETIMPORT                        R5 K7 [Instance.new]
        4 LOADK                            R6 K8 ["BindableEvent"]
        5 CALL                             R5 1 1
        6 GETUPVAL                         R7 0
        7 GETTABLEKS                       R7 R7 K9 ["current"]
        9 GETTABLE                         R6 R7 R0
       10 JUMPIF                           R6 ; [+6]
       11 NEWTABLE                         R6 0 0
       13 GETUPVAL                         R7 0
       14 GETTABLEKS                       R7 R7 K9 ["current"]
       16 SETTABLE                         R6 R7 R0
       17 NEWCLOSURE                       R7 P0
       18 CAPTURE                          REF R3
       19 CAPTURE                          REF R4
       20 CAPTURE                          VAL R5
       21 SETTABLE                         R7 R6 R1
       22 GETIMPORT                        R7 K12 [task.delay]
       24 MOVE                             R8 R2
       25 NEWCLOSURE                       R9 P1
       26 CAPTURE                          REF R3
       27 CAPTURE                          VAL R5
       28 CALL                             R7 2 0
       29 GETTABLEKS                       R7 R5 K13 ["Event"]
       31 NAMECALL                         R7 R7 K14 ["Wait"]
       33 CALL                             R7 1 0
       34 NAMECALL                         R7 R5 K15 ["Destroy"]
       36 CALL                             R7 1 0
       37 GETUPVAL                         R8 0
       38 GETTABLEKS                       R8 R8 K9 ["current"]
       40 GETTABLE                         R7 R8 R0
       41 JUMPIFNOT                        R7 ; [+6]
       42 GETUPVAL                         R8 0
       43 GETTABLEKS                       R8 R8 K9 ["current"]
       45 GETTABLE                         R7 R8 R0
       46 LOADNIL                          R8
       47 SETTABLE                         R8 R7 R1
       48 CLOSEUPVALS                      R3
       49 RETURN                           R4 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["cancelledRequestIds"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["requestId"]
        6 GETTABLE                         R0 R1 R2
        7 JUMPIFNOT                        R0 ; [+10]
        8 GETUPVAL                         R0 0
        9 GETTABLEKS                       R0 R0 K0 ["cancelledRequestIds"]
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["requestId"]
       14 LOADNIL                          R2
       15 SETTABLE                         R2 R0 R1
       16 LOADB                            R0 1
       17 RETURN                           R0 1
       18 LOADB                            R0 0
       19 RETURN                           R0 1

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["GetJobSeed"]
        4 LOADNIL                          R3
        5 DUPTABLE                         R4 K2 [{"uniqueId"}]
        6 GETUPVAL                         R5 2
        7 GETTABLEKS                       R5 R5 K1 ["uniqueId"]
        9 SETTABLEKS                       R5 R4 K1 ["uniqueId"]
       11 NAMECALL                         R0 R0 K3 ["InvokeHostAsync"]
       13 CALL                             R0 4 -1
       14 RETURN                           R0 -1

PROTO_13:
        0 GETUPVAL                         R4 0
        1 JUMPIF                           R4 ; [+1]
        2 RETURN                           R0 0
        3 NEWCLOSURE                       R4 P0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R0
        6 GETUPVAL                         R5 2
        7 GETTABLEKS                       R5 R5 K0 ["resolveWirePrompt"]
        9 MOVE                             R6 R1
       10 CALL                             R5 1 1
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K1 ["updateSession"]
       14 GETTABLEKS                       R7 R0 K2 ["uniqueId"]
       16 LOADK                            R9 K3 ["GeneratingTexture"]
       17 LOADNIL                          R10
       18 NEWCLOSURE                       R8 P1
       19 CAPTURE                          VAL R0
       20 CAPTURE                          VAL R9
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          VAL R1
       23 CAPTURE                          VAL R2
       24 CAPTURE                          VAL R10
       25 CAPTURE                          UPVAL U4
       26 CALL                             R6 2 0
       27 NEWCLOSURE                       R7 P2
       28 CAPTURE                          UPVAL U0
       29 CAPTURE                          UPVAL U5
       30 CAPTURE                          VAL R0
       31 FASTPCALL                        pcall 1 ; [+2]
       32 GETIMPORT                        R6 K5 [pcall]
       34 CALL                             R6 1 2
       35 GETUPVAL                         R10 1
       36 GETTABLEKS                       R10 R10 K6 ["cancelledRequestIds"]
       38 GETTABLEKS                       R11 R0 K7 ["requestId"]
       40 GETTABLE                         R9 R10 R11
       41 JUMPIFNOT                        R9 ; [+9]
       42 GETUPVAL                         R9 1
       43 GETTABLEKS                       R9 R9 K6 ["cancelledRequestIds"]
       45 GETTABLEKS                       R10 R0 K7 ["requestId"]
       47 LOADNIL                          R11
       48 SETTABLE                         R11 R9 R10
       49 LOADB                            R8 1
       50 JUMP                             ; [+1]
       51 LOADB                            R8 0
       52 JUMPIFNOT                        R8 ; [+1]
       53 RETURN                           R0 0
       54 JUMPIFNOT                        R6 ; [+13]
       55 FASTCALL1                        TYPEOF R7 ; [+3]
       56 MOVE                             R9 R7
       57 GETIMPORT                        R8 K9 [typeof]
       59 CALL                             R8 1 1
       60 JUMPIFNOTEQKS                    R8 K10 ["table"] ; [+7]
       62 GETTABLEKS                       R8 R7 K11 ["ok"]
       64 JUMPIFNOT                        R8 ; [+3]
       65 GETTABLEKS                       R8 R7 K12 ["seedImageBase64"]
       67 JUMPIF                           R8 ; [+17]
       68 GETUPVAL                         R8 1
       69 GETTABLEKS                       R8 R8 K1 ["updateSession"]
       71 GETTABLEKS                       R9 R0 K2 ["uniqueId"]
       73 LOADK                            R11 K13 ["Failed"]
       74 LOADK                            R12 K14 ["Seed capture failed"]
       75 NEWCLOSURE                       R10 P1
       76 CAPTURE                          VAL R0
       77 CAPTURE                          VAL R11
       78 CAPTURE                          UPVAL U3
       79 CAPTURE                          VAL R1
       80 CAPTURE                          VAL R2
       81 CAPTURE                          VAL R12
       82 CAPTURE                          UPVAL U4
       83 CALL                             R8 2 0
       84 RETURN                           R0 0
       85 GETUPVAL                         R8 6
       86 GETIMPORT                        R10 K17 [buffer.fromstring]
       88 GETTABLEKS                       R11 R7 K12 ["seedImageBase64"]
       90 CALL                             R10 1 -1
       91 NAMECALL                         R8 R8 K18 ["Base64Decode"]
       93 CALL                             R8 -1 1
       94 GETTABLEKS                       R11 R7 K19 ["glbBase64"]
       96 FASTCALL1                        TYPEOF R11 ; [+2]
       97 GETIMPORT                        R10 K9 [typeof]
       99 CALL                             R10 1 1
      100 JUMPIFNOTEQKS                    R10 K20 ["string"] ; [+18]
      102 GETTABLEKS                       R10 R7 K19 ["glbBase64"]
      104 JUMPIFEQKS                       R10 K21 [""] ; [+14]
      106 GETIMPORT                        R9 K23 [buffer.tostring]
      108 GETUPVAL                         R10 6
      109 GETIMPORT                        R12 K17 [buffer.fromstring]
      111 GETTABLEKS                       R13 R7 K19 ["glbBase64"]
      113 CALL                             R12 1 -1
      114 NAMECALL                         R10 R10 K18 ["Base64Decode"]
      116 CALL                             R10 -1 -1
      117 CALL                             R9 -1 1
      118 JUMP                             ; [+1]
      119 LOADNIL                          R9
      120 GETUPVAL                         R10 7
      121 GETUPVAL                         R11 7
      122 ADDK                             R11 R11 K24 [1]
      123 SETUPVAL                         R11 7
      124 GETUPVAL                         R12 8
      125 GETTABLEKS                       R12 R12 K25 ["getFFlagTextureGenImageGenPromptTemplateEnabled"]
      127 CALL                             R12 0 1
      128 JUMPIFNOT                        R12 ; [+12]
      129 GETUPVAL                         R11 4
      130 GETTABLEKS                       R11 R11 K26 ["PromptTemplate"]
      132 GETTABLEKS                       R11 R11 K27 ["apply"]
      134 GETUPVAL                         R12 8
      135 GETTABLEKS                       R12 R12 K28 ["getFStringTextureGenImageGenPromptTemplate"]
      137 CALL                             R12 0 1
      138 MOVE                             R13 R5
      139 CALL                             R11 2 1
      140 JUMP                             ; [+1]
      141 MOVE                             R11 R5
      142 GETUPVAL                         R12 9
      143 DUPTABLE                         R13 K40 [{["textPrompt"], ["model"], ["seedImage"], ["extraImages"], ["seed"], ["timeoutSeconds"] = 180, ["glb"], ["assetId"], ["autoSelectView"] = True}]
      144 SETTABLEKS                       R11 R13 K29 ["textPrompt"]
      146 GETUPVAL                         R14 8
      147 GETTABLEKS                       R14 R14 K41 ["getFStringAssistantTextureGenImageGenModelOverride"]
      149 CALL                             R14 0 1
      150 SETTABLEKS                       R14 R13 K30 ["model"]
      152 SETTABLEKS                       R8 R13 K31 ["seedImage"]
      154 SETTABLEKS                       R3 R13 K32 ["extraImages"]
      156 SETTABLEKS                       R10 R13 K33 ["seed"]
      158 SETTABLEKS                       R9 R13 K36 ["glb"]
      160 GETTABLEKS                       R16 R7 K37 ["assetId"]
      162 FASTCALL1                        TYPEOF R16 ; [+2]
      163 GETIMPORT                        R15 K9 [typeof]
      165 CALL                             R15 1 1
      166 JUMPIFNOTEQKS                    R15 K42 ["number"] ; [+4]
      168 GETTABLEKS                       R14 R7 K37 ["assetId"]
      170 JUMP                             ; [+1]
      171 LOADNIL                          R14
      172 SETTABLEKS                       R14 R13 K37 ["assetId"]
      174 CALL                             R12 1 1
      175 GETUPVAL                         R15 1
      176 GETTABLEKS                       R15 R15 K6 ["cancelledRequestIds"]
      178 GETTABLEKS                       R16 R0 K7 ["requestId"]
      180 GETTABLE                         R14 R15 R16
      181 JUMPIFNOT                        R14 ; [+9]
      182 GETUPVAL                         R14 1
      183 GETTABLEKS                       R14 R14 K6 ["cancelledRequestIds"]
      185 GETTABLEKS                       R15 R0 K7 ["requestId"]
      187 LOADNIL                          R16
      188 SETTABLE                         R16 R14 R15
      189 LOADB                            R13 1
      190 JUMP                             ; [+1]
      191 LOADB                            R13 0
      192 JUMPIFNOT                        R13 ; [+1]
      193 RETURN                           R0 0
      194 GETTABLEKS                       R13 R12 K43 ["imageContent"]
      196 JUMPIFNOTEQKNIL                  R13 ; [+35]
      198 GETTABLEKS                       R14 R12 K45 ["errorMessage"]
      200 ORK                              R13 R14 K44 ["Image generation failed"]
      201 GETUPVAL                         R14 1
      202 GETTABLEKS                       R14 R14 K1 ["updateSession"]
      204 GETTABLEKS                       R15 R0 K2 ["uniqueId"]
      206 LOADK                            R17 K13 ["Failed"]
      207 NEWCLOSURE                       R16 P1
      208 CAPTURE                          VAL R0
      209 CAPTURE                          VAL R17
      210 CAPTURE                          UPVAL U3
      211 CAPTURE                          VAL R1
      212 CAPTURE                          VAL R2
      213 CAPTURE                          VAL R13
      214 CAPTURE                          UPVAL U4
      215 CALL                             R14 2 0
      216 GETUPVAL                         R14 0
      217 GETUPVAL                         R16 5
      218 GETTABLEKS                       R16 R16 K46 ["ImagePreviewGenerationComplete"]
      220 LOADNIL                          R17
      221 DUPTABLE                         R18 K49 [{["uniqueId"], ["hasUsableImages"] = False, ["errorMessage"]}]
      222 GETTABLEKS                       R19 R0 K2 ["uniqueId"]
      224 SETTABLEKS                       R19 R18 K2 ["uniqueId"]
      226 SETTABLEKS                       R13 R18 K45 ["errorMessage"]
      228 NAMECALL                         R14 R14 K50 ["FireHost"]
      230 CALL                             R14 4 0
      231 RETURN                           R0 0
      232 GETTABLEKS                       R13 R12 K43 ["imageContent"]
      234 GETUPVAL                         R14 0
      235 GETUPVAL                         R16 5
      236 GETTABLEKS                       R16 R16 K51 ["PickImageAndGenerateTexture"]
      238 LOADNIL                          R17
      239 DUPTABLE                         R18 K60 [{["requestId"], ["slotIndex"] = 1, ["imageBase64"], ["mimeType"], ["prompt"], ["selectedUniqueId"], ["model"], ["cameraExtrinsic"], ["cameraIntrinsic"], ["texturePreviewReference"], ["autoSelectView"] = True}]
      240 GETTABLEKS                       R19 R0 K7 ["requestId"]
      242 SETTABLEKS                       R19 R18 K7 ["requestId"]
      244 GETTABLEKS                       R19 R13 K61 ["data"]
      246 SETTABLEKS                       R19 R18 K53 ["imageBase64"]
      248 GETTABLEKS                       R20 R13 K54 ["mimeType"]
      250 ORK                              R19 R20 K62 ["image/png"]
      251 SETTABLEKS                       R19 R18 K54 ["mimeType"]
      253 SETTABLEKS                       R5 R18 K55 ["prompt"]
      255 GETTABLEKS                       R19 R0 K2 ["uniqueId"]
      257 SETTABLEKS                       R19 R18 K56 ["selectedUniqueId"]
      259 SETTABLEKS                       R2 R18 K30 ["model"]
      261 GETTABLEKS                       R19 R12 K57 ["cameraExtrinsic"]
      263 SETTABLEKS                       R19 R18 K57 ["cameraExtrinsic"]
      265 GETTABLEKS                       R19 R12 K58 ["cameraIntrinsic"]
      267 SETTABLEKS                       R19 R18 K58 ["cameraIntrinsic"]
      269 GETTABLEKS                       R19 R12 K59 ["texturePreviewReference"]
      271 SETTABLEKS                       R19 R18 K59 ["texturePreviewReference"]
      273 NAMECALL                         R14 R14 K50 ["FireHost"]
      275 CALL                             R14 4 0
      276 GETUPVAL                         R14 10
      277 GETTABLEKS                       R15 R0 K7 ["requestId"]
      279 LOADK                            R16 K63 ["onTextureComplete"]
      280 LOADN                            R17 300
      281 CALL                             R14 3 1
      282 GETUPVAL                         R17 1
      283 GETTABLEKS                       R17 R17 K6 ["cancelledRequestIds"]
      285 GETTABLEKS                       R18 R0 K7 ["requestId"]
      287 GETTABLE                         R16 R17 R18
      288 JUMPIFNOT                        R16 ; [+9]
      289 GETUPVAL                         R16 1
      290 GETTABLEKS                       R16 R16 K6 ["cancelledRequestIds"]
      292 GETTABLEKS                       R17 R0 K7 ["requestId"]
      294 LOADNIL                          R18
      295 SETTABLE                         R18 R16 R17
      296 LOADB                            R15 1
      297 JUMP                             ; [+1]
      298 LOADB                            R15 0
      299 JUMPIFNOT                        R15 ; [+1]
      300 RETURN                           R0 0
      301 GETTABLEKS                       R15 R14 K11 ["ok"]
      303 JUMPIF                           R15 ; [+19]
      304 GETTABLEKS                       R16 R14 K45 ["errorMessage"]
      306 ORK                              R15 R16 K64 ["Texture generation failed"]
      307 GETUPVAL                         R16 1
      308 GETTABLEKS                       R16 R16 K1 ["updateSession"]
      310 GETTABLEKS                       R17 R0 K2 ["uniqueId"]
      312 LOADK                            R19 K13 ["Failed"]
      313 NEWCLOSURE                       R18 P1
      314 CAPTURE                          VAL R0
      315 CAPTURE                          VAL R19
      316 CAPTURE                          UPVAL U3
      317 CAPTURE                          VAL R1
      318 CAPTURE                          VAL R2
      319 CAPTURE                          VAL R15
      320 CAPTURE                          UPVAL U4
      321 CALL                             R16 2 0
      322 RETURN                           R0 0
      323 GETUPVAL                         R15 1
      324 GETTABLEKS                       R15 R15 K1 ["updateSession"]
      326 GETTABLEKS                       R16 R0 K2 ["uniqueId"]
      328 LOADK                            R18 K65 ["Inserting"]
      329 LOADNIL                          R19
      330 NEWCLOSURE                       R17 P1
      331 CAPTURE                          VAL R0
      332 CAPTURE                          VAL R18
      333 CAPTURE                          UPVAL U3
      334 CAPTURE                          VAL R1
      335 CAPTURE                          VAL R2
      336 CAPTURE                          VAL R19
      337 CAPTURE                          UPVAL U4
      338 CALL                             R15 2 0
      339 GETUPVAL                         R15 0
      340 GETUPVAL                         R17 5
      341 GETTABLEKS                       R17 R17 K66 ["InsertTexturedModel"]
      343 LOADNIL                          R18
      344 DUPTABLE                         R19 K67 [{"requestId"}]
      345 GETTABLEKS                       R20 R0 K7 ["requestId"]
      347 SETTABLEKS                       R20 R19 K7 ["requestId"]
      349 NAMECALL                         R15 R15 K50 ["FireHost"]
      351 CALL                             R15 4 0
      352 GETUPVAL                         R15 10
      353 GETTABLEKS                       R16 R0 K7 ["requestId"]
      355 LOADK                            R17 K68 ["onInsertComplete"]
      356 LOADN                            R18 120
      357 CALL                             R15 3 1
      358 GETTABLEKS                       R16 R15 K11 ["ok"]
      360 JUMPIFNOT                        R16 ; [+17]
      361 GETUPVAL                         R16 1
      362 GETTABLEKS                       R16 R16 K1 ["updateSession"]
      364 GETTABLEKS                       R17 R0 K2 ["uniqueId"]
      366 LOADK                            R19 K69 ["Idle"]
      367 LOADNIL                          R20
      368 NEWCLOSURE                       R18 P1
      369 CAPTURE                          VAL R0
      370 CAPTURE                          VAL R19
      371 CAPTURE                          UPVAL U3
      372 CAPTURE                          VAL R1
      373 CAPTURE                          VAL R2
      374 CAPTURE                          VAL R20
      375 CAPTURE                          UPVAL U4
      376 CALL                             R16 2 0
      377 RETURN                           R0 0
      378 GETTABLEKS                       R17 R15 K45 ["errorMessage"]
      380 ORK                              R16 R17 K70 ["Insertion failed"]
      381 GETUPVAL                         R17 1
      382 GETTABLEKS                       R17 R17 K1 ["updateSession"]
      384 GETTABLEKS                       R18 R0 K2 ["uniqueId"]
      386 LOADK                            R20 K13 ["Failed"]
      387 NEWCLOSURE                       R19 P1
      388 CAPTURE                          VAL R0
      389 CAPTURE                          VAL R20
      390 CAPTURE                          UPVAL U3
      391 CAPTURE                          VAL R1
      392 CAPTURE                          VAL R2
      393 CAPTURE                          VAL R16
      394 CAPTURE                          UPVAL U4
      395 CALL                             R17 2 0
      396 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["PrepareBatchGeneration"]
        4 LOADNIL                          R3
        5 GETUPVAL                         R4 2
        6 NAMECALL                         R0 R0 K1 ["InvokeHostAsync"]
        8 CALL                             R0 4 -1
        9 RETURN                           R0 -1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["job"]
        3 GETUPVAL                         R4 1
        4 GETUPVAL                         R5 2
        5 GETUPVAL                         R6 3
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_16:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 2
        8 JUMPIFNOT                        R0 ; [+10]
        9 FASTCALL1                        TYPEOF R1 ; [+3]
       10 MOVE                             R3 R1
       11 GETIMPORT                        R2 K3 [typeof]
       13 CALL                             R2 1 1
       14 JUMPIFNOTEQKS                    R2 K4 ["table"] ; [+4]
       16 GETTABLEKS                       R2 R1 K5 ["ok"]
       18 JUMPIF                           R2 ; [+26]
       19 FASTCALL1                        TYPEOF R1 ; [+3]
       20 MOVE                             R4 R1
       21 GETIMPORT                        R3 K3 [typeof]
       23 CALL                             R3 1 1
       24 JUMPIFNOTEQKS                    R3 K4 ["table"] ; [+5]
       26 GETTABLEKS                       R3 R1 K7 ["errorMessage"]
       28 ORK                              R2 R3 K6 ["Host batch prepare failed"]
       29 JUMP                             ; [+5]
       30 FASTCALL1                        TOSTRING R1 ; [+3]
       31 MOVE                             R3 R1
       32 GETIMPORT                        R2 K9 [tostring]
       34 CALL                             R2 1 1
       35 GETIMPORT                        R3 K11 [warn]
       37 GETIMPORT                        R4 K14 [string.format]
       39 LOADK                            R5 K15 ["[Gen3d][Guest] batch prepare failed id=%s: %s"]
       40 GETUPVAL                         R6 3
       41 MOVE                             R7 R2
       42 CALL                             R4 3 -1
       43 CALL                             R3 -1 0
       44 RETURN                           R0 0
       45 GETTABLEKS                       R2 R1 K16 ["jobs"]
       47 FASTCALL1                        TYPEOF R2 ; [+3]
       48 MOVE                             R4 R2
       49 GETIMPORT                        R3 K3 [typeof]
       51 CALL                             R3 1 1
       52 JUMPIFNOTEQKS                    R3 K4 ["table"] ; [+4]
       54 LENGTH                           R3 R2
       55 JUMPIFNOTEQKN                    R3 K17 [0] ; [+10]
       57 GETIMPORT                        R3 K11 [warn]
       59 GETIMPORT                        R4 K14 [string.format]
       61 LOADK                            R5 K18 ["[Gen3d][Guest] batch prepare returned no jobs id=%s"]
       62 GETUPVAL                         R6 3
       63 CALL                             R4 2 -1
       64 CALL                             R3 -1 0
       65 RETURN                           R0 0
       66 NEWTABLE                         R3 0 0
       68 MOVE                             R4 R2
       69 LOADNIL                          R5
       70 LOADNIL                          R6
       71 FORGPREP                         R4
       72 DUPTABLE                         R9 K22 [{"requestId", "uniqueId", "displayName"}]
       73 GETUPVAL                         R10 4
       74 LOADB                            R12 0
       75 NAMECALL                         R10 R10 K23 ["GenerateGUID"]
       77 CALL                             R10 2 1
       78 SETTABLEKS                       R10 R9 K19 ["requestId"]
       80 GETTABLEKS                       R10 R8 K20 ["uniqueId"]
       82 SETTABLEKS                       R10 R9 K20 ["uniqueId"]
       84 GETTABLEKS                       R10 R8 K21 ["displayName"]
       86 SETTABLEKS                       R10 R9 K21 ["displayName"]
       88 DUPTABLE                         R12 K25 [{"job"}]
       89 SETTABLEKS                       R9 R12 K24 ["job"]
       91 FASTCALL2                        TABLE_INSERT R3 R12 ; [+4]
       93 MOVE                             R11 R3
       94 GETIMPORT                        R10 K27 [table.insert]
       96 CALL                             R10 2 0
       97 FORGLOOP                         R4 2 ; [-26]
       99 GETUPVAL                         R4 5
      100 GETTABLEKS                       R4 R4 K28 ["GenerationUtils"]
      102 GETTABLEKS                       R4 R4 K29 ["runWithConcurrencyAsync"]
      104 MOVE                             R5 R3
      105 LOADN                            R6 3
      106 NEWCLOSURE                       R7 P1
      107 CAPTURE                          UPVAL U6
      108 CAPTURE                          UPVAL U2
      109 CAPTURE                          UPVAL U7
      110 CAPTURE                          UPVAL U8
      111 CALL                             R4 3 0
      112 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+4]
        2 JUMPIFNOTEQKS                    R0 K0 [""] ; [+4]
        4 JUMPIFNOTEQKNIL                  R2 ; [+2]
        6 RETURN                           R0 0
        7 MOVE                             R3 R1
        8 JUMPIF                           R3 ; [+5]
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["Constants"]
       12 GETTABLEKS                       R3 R3 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       14 GETUPVAL                         R4 2
       15 GETTABLEKS                       R4 R4 K3 ["toImageGenEntries"]
       17 MOVE                             R5 R2
       18 CALL                             R4 1 1
       19 GETUPVAL                         R5 3
       20 LOADB                            R7 0
       21 NAMECALL                         R5 R5 K4 ["GenerateGUID"]
       23 CALL                             R5 2 1
       24 GETIMPORT                        R6 K7 [task.spawn]
       26 NEWCLOSURE                       R7 P0
       27 CAPTURE                          UPVAL U0
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          VAL R0
       30 CAPTURE                          VAL R5
       31 CAPTURE                          UPVAL U3
       32 CAPTURE                          UPVAL U1
       33 CAPTURE                          UPVAL U5
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R4
       36 CALL                             R6 1 0
       37 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useContext"]
        3 GETUPVAL                         R3 1
        4 CALL                             R2 1 1
        5 GETUPVAL                         R3 2
        6 CALL                             R3 0 1
        7 OR                               R4 R0 R3
        8 MOVE                             R5 R1
        9 JUMPIF                           R5 ; [+3]
       10 DUPCLOSURE                       R5 K1 [PROTO_1]
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 NEWCLOSURE                       R6 P1
       14 CAPTURE                          VAL R4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U3
       17 GETUPVAL                         R7 0
       18 GETTABLEKS                       R7 R7 K2 ["useRef"]
       20 NEWTABLE                         R8 0 0
       22 CALL                             R7 1 1
       23 GETUPVAL                         R8 0
       24 GETTABLEKS                       R8 R8 K3 ["useEffect"]
       26 NEWCLOSURE                       R9 P2
       27 CAPTURE                          VAL R2
       28 CAPTURE                          UPVAL U6
       29 CAPTURE                          VAL R7
       30 NEWTABLE                         R10 0 1
       32 MOVE                             R11 R2
       33 SETLIST                          R10 R11 1 [1]
       35 CALL                             R8 2 0
       36 NEWCLOSURE                       R8 P3
       37 CAPTURE                          VAL R7
       38 NEWCLOSURE                       R9 P4
       39 CAPTURE                          VAL R2
       40 CAPTURE                          VAL R4
       41 CAPTURE                          UPVAL U7
       42 CAPTURE                          UPVAL U5
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          UPVAL U6
       45 CAPTURE                          UPVAL U8
       46 CAPTURE                          UPVAL U9
       47 CAPTURE                          UPVAL U10
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R8
       50 NEWCLOSURE                       R10 P5
       51 CAPTURE                          VAL R2
       52 CAPTURE                          UPVAL U3
       53 CAPTURE                          UPVAL U7
       54 CAPTURE                          UPVAL U11
       55 CAPTURE                          UPVAL U6
       56 CAPTURE                          VAL R9
       57 GETUPVAL                         R11 0
       58 GETTABLEKS                       R11 R11 K4 ["useCallback"]
       60 MOVE                             R12 R10
       61 NEWTABLE                         R13 0 1
       63 MOVE                             R14 R2
       64 SETLIST                          R13 R14 1 [1]
       66 CALL                             R11 2 1
       67 DUPTABLE                         R12 K6 [{"startBatch"}]
       68 SETTABLEKS                       R11 R12 K5 ["startBatch"]
       70 RETURN                           R12 1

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
       53 GETTABLEKS                       R8 R0 K19 ["Bin"]
       55 GETTABLEKS                       R8 R8 K20 ["Common"]
       57 GETTABLEKS                       R8 R8 K21 ["defineLuaFlags"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K13 ["Src"]
       64 GETTABLEKS                       R9 R9 K22 ["Util"]
       66 GETTABLEKS                       R9 R9 K23 ["ReferenceImageUtil"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K5 [require]
       71 GETTABLEKS                       R10 R0 K13 ["Src"]
       73 GETTABLEKS                       R10 R10 K24 ["Hooks"]
       75 GETTABLEKS                       R10 R10 K25 ["useGenerationSessions"]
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
       94 LOADN                            R12 1
       95 DUPCLOSURE                       R13 K29 [PROTO_0]
       96 NEWCLOSURE                       R14 P1
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R13
      103 CAPTURE                          VAL R6
      104 CAPTURE                          VAL R8
      105 CAPTURE                          VAL R3
      106 CAPTURE                          REF R12
      107 CAPTURE                          VAL R7
      108 CAPTURE                          VAL R2
      109 CLOSEUPVALS                      R12
      110 RETURN                           R14 1
