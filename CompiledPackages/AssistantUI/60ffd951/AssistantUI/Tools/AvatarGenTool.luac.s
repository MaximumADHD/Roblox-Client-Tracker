PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getUserId"]
        3 CALL                             R1 0 1
        4 GETIMPORT                        R2 K3 [buffer.tostring]
        6 GETUPVAL                         R3 1
        7 GETIMPORT                        R5 K5 [buffer.fromstring]
        9 GETTABLEKS                       R6 R0 K6 ["data"]
       11 CALL                             R5 1 -1
       12 NAMECALL                         R3 R3 K7 ["Base64Decode"]
       14 CALL                             R3 -1 -1
       15 CALL                             R2 -1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K8 ["tools"]
       19 GETTABLEKS                       R3 R3 K9 ["uploadImage"]
       21 GETTABLEKS                       R3 R3 K10 ["publishAssetAsync"]
       23 MOVE                             R4 R2
       24 DUPTABLE                         R5 K22 [{["AssetType"] = "Image", ["AssetName"], ["Description"] = "Reference image for avatar generation", ["CreatorId"], ["CreatorType"], ["ContentType"] = "", ["Token"] = "", ["AdditionalParameters"]}]
       25 LOADK                            R6 K23 ["AvatarGenReferenceImage_%*_%*"]
       26 MOVE                             R8 R1
       27 GETIMPORT                        R9 K26 [os.time]
       29 CALL                             R9 0 1
       30 NAMECALL                         R6 R6 K27 ["format"]
       32 CALL                             R6 3 1
       33 SETTABLEKS                       R6 R5 K13 ["AssetName"]
       35 SETTABLEKS                       R1 R5 K16 ["CreatorId"]
       37 GETIMPORT                        R6 K31 [Enum.AssetCreatorType.User]
       39 SETTABLEKS                       R6 R5 K17 ["CreatorType"]
       41 DUPTABLE                         R6 K34 [{["PublishAsPackage"] = False}]
       42 SETTABLEKS                       R6 R5 K21 ["AdditionalParameters"]
       44 CALL                             R3 2 1
       45 GETTABLEKS                       R4 R3 K35 ["AssetId"]
       47 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["canceled"]
        3 RETURN                           R0 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["referenceImage"]
        2 JUMPIFEQKNIL                     R2 ; [+6]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R2 R0 K0 ["referenceImage"]
        7 CALL                             R1 1 1
        8 JUMP                             ; [+1]
        9 LOADNIL                          R1
       10 GETTABLEKS                       R2 R0 K1 ["toolUseId"]
       12 DUPTABLE                         R3 K4 [{["canceled"] = False}]
       13 GETUPVAL                         R4 1
       14 SETTABLE                         R3 R4 R2
       15 GETUPVAL                         R5 2
       16 GETTABLEKS                       R5 R5 K5 ["tools"]
       18 GETTABLEKS                       R5 R5 K6 ["avatarGen"]
       20 GETTABLEKS                       R5 R5 K7 ["generateAvatarAsync"]
       22 DUPTABLE                         R6 K16 [{"textPrompt", "avatarName", "pipelineName", "dynamicHead", "r15Plus", "referenceImageAssetId", "requestSource", "isCanceled"}]
       23 GETTABLEKS                       R7 R0 K8 ["textPrompt"]
       25 SETTABLEKS                       R7 R6 K8 ["textPrompt"]
       27 GETTABLEKS                       R7 R0 K9 ["avatarName"]
       29 SETTABLEKS                       R7 R6 K9 ["avatarName"]
       31 GETTABLEKS                       R7 R0 K10 ["pipelineName"]
       33 SETTABLEKS                       R7 R6 K10 ["pipelineName"]
       35 GETTABLEKS                       R7 R0 K11 ["dynamicHead"]
       37 SETTABLEKS                       R7 R6 K11 ["dynamicHead"]
       39 GETTABLEKS                       R7 R0 K12 ["r15Plus"]
       41 SETTABLEKS                       R7 R6 K12 ["r15Plus"]
       43 SETTABLEKS                       R1 R6 K13 ["referenceImageAssetId"]
       45 GETTABLEKS                       R7 R0 K14 ["requestSource"]
       47 SETTABLEKS                       R7 R6 K14 ["requestSource"]
       49 NEWCLOSURE                       R7 P0
       50 CAPTURE                          VAL R3
       51 SETTABLEKS                       R7 R6 K15 ["isCanceled"]
       53 FASTPCALL                        pcall 2 ; [+2]
       54 GETIMPORT                        R4 K18 [pcall]
       56 CALL                             R4 2 2
       57 GETUPVAL                         R6 1
       58 LOADNIL                          R7
       59 SETTABLE                         R7 R6 R2
       60 JUMPIF                           R4 ; [+5]
       61 GETIMPORT                        R6 K20 [error]
       63 MOVE                             R7 R5
       64 LOADN                            R8 0
       65 CALL                             R6 2 0
       66 GETUPVAL                         R6 2
       67 GETTABLEKS                       R6 R6 K21 ["selection"]
       69 GETTABLEKS                       R6 R6 K22 ["set"]
       71 NEWTABLE                         R7 0 1
       73 MOVE                             R8 R5
       74 SETLIST                          R7 R8 1 [1]
       76 CALL                             R6 1 0
       77 DUPTABLE                         R6 K24 [{"avatarName", "avatarPath"}]
       78 GETTABLEKS                       R7 R5 K25 ["Name"]
       80 SETTABLEKS                       R7 R6 K9 ["avatarName"]
       82 NAMECALL                         R7 R5 K26 ["GetFullName"]
       84 CALL                             R7 1 1
       85 SETTABLEKS                       R7 R6 K23 ["avatarPath"]
       87 RETURN                           R6 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["toolUseId"]
        3 GETTABLE                         R1 R2 R3
        4 JUMPIFEQKNIL                     R1 ; [+4]
        6 LOADB                            R2 1
        7 SETTABLEKS                       R2 R1 K1 ["canceled"]
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R1
        2 CALL                             R2 1 1
        3 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R5 R1 K0 ["toolUseId"]
        3 GETTABLE                         R3 R4 R5
        4 JUMPIFEQKNIL                     R3 ; [+4]
        6 LOADB                            R4 1
        7 SETTABLEKS                       R4 R3 K1 ["canceled"]
        9 LOADNIL                          R2
       10 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 DUPTABLE                         R3 K1 [{"toolUseId"}]
        3 GETUPVAL                         R4 2
        4 SETTABLEKS                       R4 R3 K0 ["toolUseId"]
        6 NAMECALL                         R0 R0 K2 ["InvokeAsync"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_8:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R0 K1 [pcall]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 NAMECALL                         R1 R1 K0 ["InvokeAsync"]
        5 CALL                             R1 3 -1
        6 RETURN                           R1 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["runWithProgressLoop"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["sendProgress"]
        6 NEWCLOSURE                       R2 P0
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 GETUPVAL                         R3 4
       10 CALL                             R0 3 -1
       11 RETURN                           R0 -1

PROTO_11:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R3 R1 K0 ["toolId"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R3
        5 LOADB                            R5 0
        6 FASTCALL1                        TYPEOF R3 ; [+3]
        7 MOVE                             R7 R3
        8 GETIMPORT                        R6 K2 [typeof]
       10 CALL                             R6 1 1
       11 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+5]
       13 JUMPIFNOTEQKS                    R3 K4 [""] ; [+2]
       15 LOADB                            R5 0 +1
       16 LOADB                            R5 1
       17 FASTCALL2K                       ASSERT R5 K5 ; [+4]
       19 LOADK                            R6 K5 ["AvatarGenTool requires meta.toolId"]
       20 GETIMPORT                        R4 K7 [assert]
       22 CALL                             R4 2 0
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K8 ["FFlagAssistantAvatarGenReferenceImage"]
       26 JUMPIFNOT                        R5 ; [+7]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K9 ["resolveImage"]
       30 GETTABLEKS                       R5 R0 K10 ["attachedImageUri"]
       32 CALL                             R4 1 1
       33 JUMP                             ; [+1]
       34 LOADNIL                          R4
       35 GETUPVAL                         R5 0
       36 GETTABLEKS                       R5 R5 K8 ["FFlagAssistantAvatarGenReferenceImage"]
       38 JUMPIFNOT                        R5 ; [+20]
       39 GETTABLEKS                       R5 R0 K10 ["attachedImageUri"]
       41 JUMPIFEQKNIL                     R5 ; [+17]
       43 JUMPIFNOTEQKNIL                  R4 ; [+15]
       45 GETUPVAL                         R5 2
       46 CALL                             R5 0 1
       47 LOADK                            R7 K11 ["attachedImageUri does not match an attached or stored image."]
       48 NAMECALL                         R5 R5 K12 ["addText"]
       50 CALL                             R5 2 1
       51 LOADB                            R7 1
       52 NAMECALL                         R5 R5 K13 ["setError"]
       54 CALL                             R5 2 1
       55 NAMECALL                         R5 R5 K14 ["build"]
       57 CALL                             R5 1 -1
       58 RETURN                           R5 -1
       59 GETTABLEKS                       R7 R0 K15 ["textPrompt"]
       61 FASTCALL1                        TYPEOF R7 ; [+2]
       62 GETIMPORT                        R6 K2 [typeof]
       64 CALL                             R6 1 1
       65 JUMPIFNOTEQKS                    R6 K3 ["string"] ; [+9]
       67 GETIMPORT                        R6 K17 [string.match]
       69 GETTABLEKS                       R7 R0 K15 ["textPrompt"]
       71 LOADK                            R8 K18 ["^%s*(.-)%s*$"]
       72 CALL                             R6 2 1
       73 ORK                              R5 R6 K4 [""]
       74 JUMP                             ; [+1]
       75 LOADK                            R5 K4 [""]
       76 JUMPIFNOTEQKS                    R5 K4 [""] ; [+17]
       78 JUMPIFNOTEQKNIL                  R4 ; [+15]
       80 GETUPVAL                         R6 2
       81 CALL                             R6 0 1
       82 LOADK                            R8 K19 ["textPrompt must be a non-empty string."]
       83 NAMECALL                         R6 R6 K12 ["addText"]
       85 CALL                             R6 2 1
       86 LOADB                            R8 1
       87 NAMECALL                         R6 R6 K13 ["setError"]
       89 CALL                             R6 2 1
       90 NAMECALL                         R6 R6 K14 ["build"]
       92 CALL                             R6 1 -1
       93 RETURN                           R6 -1
       94 GETUPVAL                         R7 0
       95 GETTABLEKS                       R7 R7 K20 ["FFlagAssistantAvatarGenCompactName"]
       97 JUMPIFNOT                        R7 ; [+15]
       98 GETTABLEKS                       R8 R0 K21 ["avatarName"]
      100 FASTCALL1                        TYPEOF R8 ; [+2]
      101 GETIMPORT                        R7 K2 [typeof]
      103 CALL                             R7 1 1
      104 JUMPIFNOTEQKS                    R7 K3 ["string"] ; [+8]
      106 GETIMPORT                        R6 K17 [string.match]
      108 GETTABLEKS                       R7 R0 K21 ["avatarName"]
      110 LOADK                            R8 K18 ["^%s*(.-)%s*$"]
      111 CALL                             R6 2 1
      112 JUMP                             ; [+1]
      113 LOADNIL                          R6
      114 LOADNIL                          R7
      115 GETTABLEKS                       R8 R0 K22 ["pipelineName"]
      117 GETUPVAL                         R9 3
      118 GETTABLEKS                       R9 R9 K23 ["PipelineName"]
      120 GETTABLEKS                       R9 R9 K24 ["Npc"]
      122 JUMPIFNOTEQ                      R8 R9 ; [+7]
      124 GETUPVAL                         R8 3
      125 GETTABLEKS                       R8 R8 K23 ["PipelineName"]
      127 GETTABLEKS                       R7 R8 K24 ["Npc"]
      129 JUMP                             ; [+43]
      130 GETTABLEKS                       R8 R0 K22 ["pipelineName"]
      132 GETUPVAL                         R9 3
      133 GETTABLEKS                       R9 R9 K23 ["PipelineName"]
      135 GETTABLEKS                       R9 R9 K25 ["Modesty"]
      137 JUMPIFNOTEQ                      R8 R9 ; [+7]
      139 GETUPVAL                         R8 3
      140 GETTABLEKS                       R8 R8 K23 ["PipelineName"]
      142 GETTABLEKS                       R7 R8 K25 ["Modesty"]
      144 JUMP                             ; [+28]
      145 GETTABLEKS                       R8 R0 K22 ["pipelineName"]
      147 JUMPIFEQKNIL                     R8 ; [+25]
      149 GETUPVAL                         R8 2
      150 CALL                             R8 0 1
      151 LOADK                            R10 K26 ["pipelineName must be one of: %*."]
      152 GETIMPORT                        R12 K29 [table.concat]
      154 GETUPVAL                         R13 3
      155 GETTABLEKS                       R13 R13 K30 ["PipelineNameValues"]
      157 LOADK                            R14 K31 [", "]
      158 CALL                             R12 2 1
      159 NAMECALL                         R10 R10 K32 ["format"]
      161 CALL                             R10 2 1
      162 NAMECALL                         R8 R8 K12 ["addText"]
      164 CALL                             R8 2 1
      165 LOADB                            R10 1
      166 NAMECALL                         R8 R8 K13 ["setError"]
      168 CALL                             R8 2 1
      169 NAMECALL                         R8 R8 K14 ["build"]
      171 CALL                             R8 1 -1
      172 RETURN                           R8 -1
      173 DUPTABLE                         R8 K38 [{"toolUseId", "textPrompt", "avatarName", "pipelineName", "dynamicHead", "r15Plus", "referenceImage", "requestSource"}]
      174 SETTABLEKS                       R3 R8 K33 ["toolUseId"]
      176 SETTABLEKS                       R5 R8 K15 ["textPrompt"]
      178 JUMPIFEQKS                       R6 K4 [""] ; [+3]
      180 MOVE                             R9 R6
      181 JUMP                             ; [+1]
      182 LOADNIL                          R9
      183 SETTABLEKS                       R9 R8 K21 ["avatarName"]
      185 SETTABLEKS                       R7 R8 K22 ["pipelineName"]
      187 GETUPVAL                         R10 0
      188 GETTABLEKS                       R10 R10 K39 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
      190 JUMPIFNOT                        R10 ; [+3]
      191 GETTABLEKS                       R9 R0 K34 ["dynamicHead"]
      193 JUMP                             ; [+1]
      194 LOADNIL                          R9
      195 SETTABLEKS                       R9 R8 K34 ["dynamicHead"]
      197 GETUPVAL                         R10 0
      198 GETTABLEKS                       R10 R10 K40 ["FFlagAvatarPreviewerAvatarCreationR15PlusOption"]
      200 JUMPIFNOT                        R10 ; [+3]
      201 GETTABLEKS                       R9 R0 K35 ["r15Plus"]
      203 JUMP                             ; [+1]
      204 LOADNIL                          R9
      205 SETTABLEKS                       R9 R8 K35 ["r15Plus"]
      207 SETTABLEKS                       R4 R8 K36 ["referenceImage"]
      209 GETUPVAL                         R10 0
      210 GETTABLEKS                       R10 R10 K41 ["FFlagAssistantAvatarGenUsageTelemetry"]
      212 JUMPIFNOT                        R10 ; [+8]
      213 JUMPIFNOT                        R1 ; [+5]
      214 GETTABLEKS                       R10 R1 K42 ["isThirdPartyRequest"]
      216 JUMPIFNOT                        R10 ; [+2]
      217 LOADK                            R9 K43 ["MCP"]
      218 JUMP                             ; [+3]
      219 LOADK                            R9 K44 ["Assistant"]
      220 JUMP                             ; [+1]
      221 LOADNIL                          R9
      222 SETTABLEKS                       R9 R8 K37 ["requestSource"]
      224 GETUPVAL                         R9 4
      225 GETTABLEKS                       R9 R9 K45 ["resolveTargetAsync"]
      227 GETUPVAL                         R10 5
      228 CALL                             R9 1 1
      229 LOADB                            R10 0
      230 JUMPIFNOT                        R2 ; [+20]
      231 GETTABLEKS                       R11 R2 K46 ["signal"]
      233 JUMPIFNOT                        R11 ; [+17]
      234 GETTABLEKS                       R11 R2 K46 ["signal"]
      236 GETTABLEKS                       R11 R11 K47 ["abortSignal"]
      238 JUMPIFNOT                        R11 ; [+12]
      239 GETTABLEKS                       R11 R2 K46 ["signal"]
      241 GETTABLEKS                       R11 R11 K47 ["abortSignal"]
      243 NEWCLOSURE                       R13 P0
      244 CAPTURE                          REF R10
      245 CAPTURE                          UPVAL U6
      246 CAPTURE                          VAL R9
      247 CAPTURE                          VAL R3
      248 NAMECALL                         R11 R11 K48 ["Once"]
      250 CALL                             R11 2 0
      251 NEWCLOSURE                       R12 P1
      252 CAPTURE                          UPVAL U7
      253 CAPTURE                          VAL R2
      254 CAPTURE                          UPVAL U8
      255 CAPTURE                          VAL R9
      256 CAPTURE                          VAL R8
      257 FASTPCALL                        pcall 1 ; [+2]
      258 GETIMPORT                        R11 K50 [pcall]
      260 CALL                             R11 1 2
      261 JUMPIF                           R11 ; [+25]
      262 JUMPIF                           R10 ; [+5]
      263 GETIMPORT                        R13 K52 [error]
      265 MOVE                             R14 R12
      266 LOADN                            R15 0
      267 CALL                             R13 2 0
      268 GETUPVAL                         R13 2
      269 CALL                             R13 0 1
      270 LOADK                            R15 K53 ["Avatar generation canceled before it finished."]
      271 NAMECALL                         R13 R13 K12 ["addText"]
      273 CALL                             R13 2 1
      274 DUPTABLE                         R15 K56 [{["canceled"] = True}]
      275 NAMECALL                         R13 R13 K57 ["setStructuredContent"]
      277 CALL                             R13 2 1
      278 LOADB                            R15 1
      279 NAMECALL                         R13 R13 K13 ["setError"]
      281 CALL                             R13 2 1
      282 NAMECALL                         R13 R13 K14 ["build"]
      284 CALL                             R13 1 -1
      285 CLOSEUPVALS                      R10
      286 RETURN                           R13 -1
      287 GETUPVAL                         R13 2
      288 CALL                             R13 0 1
      289 LOADK                            R15 K58 ["Generated avatar \"%*\" at %*."]
      290 GETTABLEKS                       R17 R12 K21 ["avatarName"]
      292 GETTABLEKS                       R18 R12 K59 ["avatarPath"]
      294 NAMECALL                         R15 R15 K32 ["format"]
      296 CALL                             R15 3 1
      297 NAMECALL                         R13 R13 K12 ["addText"]
      299 CALL                             R13 2 1
      300 DUPTABLE                         R15 K60 [{"avatarPath"}]
      301 GETTABLEKS                       R16 R12 K59 ["avatarPath"]
      303 SETTABLEKS                       R16 R15 K59 ["avatarPath"]
      305 NAMECALL                         R13 R13 K57 ["setStructuredContent"]
      307 CALL                             R13 2 1
      308 NAMECALL                         R13 R13 K14 ["build"]
      310 CALL                             R13 1 -1
      311 CLOSEUPVALS                      R10
      312 RETURN                           R13 -1

PROTO_12:
        0 DUPTABLE                         R1 K4 [{[1], ["attachedImageUri"], ["async"] = True}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["textPrompt"]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["attachedImageUri"]
        7 DUPTABLE                         R2 K7 [{"name", "arguments"}]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K8 ["AvatarGen"]
       11 SETTABLEKS                       R3 R2 K5 ["name"]
       13 SETTABLEKS                       R1 R2 K6 ["arguments"]
       15 RETURN                           R2 1

PROTO_13:
        0 NEWTABLE                         R1 0 1
        2 DUPTABLE                         R2 K3 [{"name", "inputType", "initialValue"}]
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K4 ["TextPrompt"]
        6 SETTABLEKS                       R3 R2 K0 ["name"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K5 ["String"]
       11 SETTABLEKS                       R3 R2 K1 ["inputType"]
       13 GETUPVAL                         R3 2
       14 SETTABLEKS                       R3 R2 K2 ["initialValue"]
       16 SETLIST                          R1 R2 1 [1]
       18 GETUPVAL                         R2 3
       19 GETTABLEKS                       R2 R2 K6 ["FFlagAssistantAvatarGenReferenceImage"]
       21 JUMPIFNOT                        R2 ; [+17]
       22 DUPTABLE                         R4 K7 [{"name", "inputType"}]
       23 GETUPVAL                         R5 0
       24 GETTABLEKS                       R5 R5 K8 ["ReferenceImage"]
       26 SETTABLEKS                       R5 R4 K0 ["name"]
       28 GETUPVAL                         R5 1
       29 GETTABLEKS                       R5 R5 K9 ["Image"]
       31 SETTABLEKS                       R5 R4 K1 ["inputType"]
       33 FASTCALL2                        TABLE_INSERT R1 R4 ; [+4]
       35 MOVE                             R3 R1
       36 GETIMPORT                        R2 K12 [table.insert]
       38 CALL                             R2 2 0
       39 DUPTABLE                         R2 K16 [{"formId", "fields", "validation"}]
       40 GETUPVAL                         R3 4
       41 GETTABLEKS                       R3 R3 K13 ["formId"]
       43 SETTABLEKS                       R3 R2 K13 ["formId"]
       45 SETTABLEKS                       R1 R2 K14 ["fields"]
       47 GETUPVAL                         R4 3
       48 GETTABLEKS                       R4 R4 K6 ["FFlagAssistantAvatarGenReferenceImage"]
       50 JUMPIFNOT                        R4 ; [+41]
       51 GETUPVAL                         R3 5
       52 DUPTABLE                         R4 K19 [{"kind", "rules"}]
       53 GETUPVAL                         R5 6
       54 GETTABLEKS                       R5 R5 K20 ["Any"]
       56 SETTABLEKS                       R5 R4 K17 ["kind"]
       58 NEWTABLE                         R5 0 2
       60 GETUPVAL                         R6 5
       61 DUPTABLE                         R7 K22 [{"kind", "field"}]
       62 GETUPVAL                         R8 6
       63 GETTABLEKS                       R8 R8 K23 ["NonEmpty"]
       65 SETTABLEKS                       R8 R7 K17 ["kind"]
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K4 ["TextPrompt"]
       70 SETTABLEKS                       R8 R7 K21 ["field"]
       72 CALL                             R6 1 1
       73 GETUPVAL                         R7 5
       74 DUPTABLE                         R8 K22 [{"kind", "field"}]
       75 GETUPVAL                         R9 6
       76 GETTABLEKS                       R9 R9 K23 ["NonEmpty"]
       78 SETTABLEKS                       R9 R8 K17 ["kind"]
       80 GETUPVAL                         R9 0
       81 GETTABLEKS                       R9 R9 K8 ["ReferenceImage"]
       83 SETTABLEKS                       R9 R8 K21 ["field"]
       85 CALL                             R7 1 -1
       86 SETLIST                          R5 R6 -1 [1]
       88 SETTABLEKS                       R5 R4 K18 ["rules"]
       90 CALL                             R3 1 1
       91 JUMP                             ; [+13]
       92 GETUPVAL                         R3 5
       93 DUPTABLE                         R4 K22 [{"kind", "field"}]
       94 GETUPVAL                         R5 6
       95 GETTABLEKS                       R5 R5 K23 ["NonEmpty"]
       97 SETTABLEKS                       R5 R4 K17 ["kind"]
       99 GETUPVAL                         R5 0
      100 GETTABLEKS                       R5 R5 K4 ["TextPrompt"]
      102 SETTABLEKS                       R5 R4 K21 ["field"]
      104 CALL                             R3 1 1
      105 SETTABLEKS                       R3 R2 K15 ["validation"]
      107 DUPTABLE                         R3 K25 [{"name", "arguments"}]
      108 GETUPVAL                         R4 7
      109 GETTABLEKS                       R4 R4 K26 ["AskInput"]
      111 SETTABLEKS                       R4 R3 K0 ["name"]
      113 SETTABLEKS                       R2 R3 K24 ["arguments"]
      115 RETURN                           R3 1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readAskInputValues"]
        3 LENGTH                           R3 R0
        4 GETTABLE                         R2 R0 R3
        5 CALL                             R1 1 1
        6 DUPTABLE                         R2 K5 [{["textPrompt"], ["attachedImageUri"], ["async"] = True}]
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K6 ["TextPrompt"]
       10 GETTABLE                         R3 R1 R4
       11 SETTABLEKS                       R3 R2 K1 ["textPrompt"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K7 ["resolveUri"]
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K8 ["ReferenceImage"]
       19 GETTABLE                         R4 R1 R5
       20 CALL                             R3 1 1
       21 SETTABLEKS                       R3 R2 K2 ["attachedImageUri"]
       23 DUPTABLE                         R3 K11 [{"name", "arguments"}]
       24 GETUPVAL                         R4 3
       25 GETTABLEKS                       R4 R4 K12 ["AvatarGen"]
       27 SETTABLEKS                       R4 R3 K9 ["name"]
       29 SETTABLEKS                       R2 R3 K10 ["arguments"]
       31 RETURN                           R3 1

PROTO_15:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantAvatarGenReferenceImage"]
        3 JUMPIFNOT                        R3 ; [+4]
        4 JUMPIFEQKNIL                     R1 ; [+3]
        6 GETTABLEN                        R2 R1 1
        7 JUMP                             ; [+1]
        8 LOADNIL                          R2
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U1
       13 GETIMPORT                        R4 K3 [string.find]
       15 MOVE                             R5 R0
       16 LOADK                            R6 K4 ["%S"]
       17 CALL                             R4 2 1
       18 JUMPIFNOTEQKNIL                  R4 ; [+3]
       20 JUMPIFEQKNIL                     R2 ; [+7]
       22 NEWTABLE                         R4 0 1
       24 MOVE                             R5 R3
       25 SETLIST                          R4 R5 1 [1]
       27 RETURN                           R4 1
       28 NEWCLOSURE                       R4 P1
       29 CAPTURE                          UPVAL U2
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U0
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          UPVAL U1
       37 DUPCLOSURE                       R5 K5 [PROTO_14]
       38 CAPTURE                          UPVAL U7
       39 CAPTURE                          UPVAL U2
       40 CAPTURE                          UPVAL U8
       41 CAPTURE                          UPVAL U1
       42 NEWTABLE                         R6 0 2
       44 MOVE                             R7 R4
       45 MOVE                             R8 R5
       46 SETLIST                          R6 R7 2 [1]
       48 RETURN                           R6 1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R3 K1 ["AvatarGen"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_17:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_18:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETTABLEKS                       R3 R0 K2 ["destroying"]
        6 NEWTABLE                         R4 0 0
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R1
       10 CAPTURE                          UPVAL U0
       11 NEWCLOSURE                       R6 P1
       12 CAPTURE                          VAL R5
       13 CAPTURE                          VAL R4
       14 CAPTURE                          VAL R1
       15 NEWCLOSURE                       R7 P2
       16 CAPTURE                          VAL R4
       17 GETUPVAL                         R8 1
       18 GETTABLEKS                       R8 R8 K3 ["invoke"]
       20 MOVE                             R9 R2
       21 LOADK                            R10 K4 ["AvatarGenTool.generateAvatar"]
       22 CALL                             R8 2 1
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R9 R9 K3 ["invoke"]
       26 MOVE                             R10 R2
       27 LOADK                            R11 K5 ["AvatarGenTool.cancelGeneration"]
       28 CALL                             R9 2 1
       29 GETUPVAL                         R10 2
       30 GETTABLEKS                       R10 R10 K6 ["new"]
       32 CALL                             R10 0 1
       33 NAMECALL                         R11 R2 K7 ["GetIdentity"]
       35 CALL                             R11 1 1
       36 GETUPVAL                         R12 3
       37 GETTABLEKS                       R12 R12 K8 ["Identity"]
       39 GETTABLEKS                       R12 R12 K9 ["Standalone"]
       41 JUMPIFEQ                         R11 R12 ; [+17]
       43 NEWCLOSURE                       R15 P3
       44 CAPTURE                          VAL R6
       45 NAMECALL                         R13 R8 K10 ["Connect"]
       47 CALL                             R13 2 -1
       48 NAMECALL                         R11 R10 K11 ["Add"]
       50 CALL                             R11 -1 0
       51 NEWCLOSURE                       R15 P4
       52 CAPTURE                          VAL R4
       53 NAMECALL                         R13 R9 K10 ["Connect"]
       55 CALL                             R13 2 -1
       56 NAMECALL                         R11 R10 K11 ["Add"]
       58 CALL                             R11 -1 0
       59 NEWCLOSURE                       R13 P5
       60 CAPTURE                          VAL R10
       61 NAMECALL                         R11 R3 K12 ["Once"]
       63 CALL                             R11 2 0
       64 NEWCLOSURE                       R11 P6
       65 CAPTURE                          UPVAL U4
       66 CAPTURE                          UPVAL U5
       67 CAPTURE                          UPVAL U6
       68 CAPTURE                          UPVAL U7
       69 CAPTURE                          UPVAL U8
       70 CAPTURE                          VAL R2
       71 CAPTURE                          VAL R9
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          VAL R8
       74 GETUPVAL                         R12 10
       75 GETTABLEKS                       R12 R12 K13 ["define"]
       77 CALL                             R12 0 1
       78 GETUPVAL                         R14 11
       79 GETTABLEKS                       R14 R14 K14 ["AvatarGen"]
       81 NAMECALL                         R12 R12 K15 ["setName"]
       83 CALL                             R12 2 1
       84 LOADK                            R14 K16 ["Generate Avatar"]
       85 NAMECALL                         R12 R12 K17 ["setTitle"]
       87 CALL                             R12 2 1
       88 GETIMPORT                        R14 K20 [table.concat]
       90 NEWTABLE                         R15 0 5
       92 LOADK                            R16 K21 ["Generate a new rigged, animatable R15 avatar (body, head, and clothing) from a text prompt using Roblox's avatar creation pipeline,"]
       93 LOADK                            R17 K22 ["then upload it as a persistent asset and insert it into Workspace in front of the camera."]
       94 LOADK                            R18 K23 ["Use this when the user asks to create, generate, or design a new avatar or character from a description."]
       95 LOADK                            R19 K24 ["To rig a Model that already exists in the place, use %* instead."]
       96 GETUPVAL                         R21 11
       97 GETTABLEKS                       R21 R21 K25 ["AvatarAutoSetup"]
       99 NAMECALL                         R19 R19 K26 ["format"]
      101 CALL                             R19 2 1
      102 LOADK                            R20 K27 ["Long-running (usually several minutes): prefer setting '%*' to true and only call %* when you need the result."]
      103 GETUPVAL                         R22 12
      104 GETTABLEKS                       R22 R22 K28 ["ASYNC_ARG"]
      106 GETUPVAL                         R23 11
      107 GETTABLEKS                       R23 R23 K29 ["JobWait"]
      109 NAMECALL                         R20 R20 K26 ["format"]
      111 CALL                             R20 3 1
      112 SETLIST                          R15 R16 5 [1]
      114 LOADK                            R16 K30 [" "]
      115 CALL                             R14 2 -1
      116 NAMECALL                         R12 R12 K31 ["setDescription"]
      118 CALL                             R12 -1 1
      119 LOADK                            R14 K32 ["textPrompt"]
      120 DUPTABLE                         R15 K37 [{["type"] = "string", ["description"] = "Description of the avatar to generate, e.g. 'a knight in silver armor with a red cape'."}]
      121 NAMECALL                         R12 R12 K38 ["addArgument"]
      123 CALL                             R12 3 1
      124 LOADK                            R14 K39 ["pipelineName"]
      125 DUPTABLE                         R15 K42 [{["type"] = "string", ["enum"], ["description"] = "npc generates the avatar with clothing baked in. modesty generates the body only, with a modesty layer. Omit to use the default."}]
      126 GETUPVAL                         R16 7
      127 GETTABLEKS                       R16 R16 K43 ["PipelineNameValues"]
      129 SETTABLEKS                       R16 R15 K40 ["enum"]
      131 NAMECALL                         R12 R12 K44 ["addOptionalArgument"]
      133 CALL                             R12 3 1
      134 MOVE                             R14 R11
      135 NAMECALL                         R12 R12 K45 ["setHandler"]
      137 CALL                             R12 2 1
      138 DUPTABLE                         R14 K53 [{["title"] = "Generate Avatar", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
      139 NAMECALL                         R12 R12 K54 ["setAnnotations"]
      141 CALL                             R12 2 1
      142 GETUPVAL                         R13 4
      143 GETTABLEKS                       R13 R13 K55 ["FFlagAssistantAvatarGenCompactName"]
      145 JUMPIFNOT                        R13 ; [+5]
      146 LOADK                            R15 K56 ["avatarName"]
      147 DUPTABLE                         R16 K58 [{["type"] = "string", ["description"] = "Short name for the avatar in Workspace, two to four words, e.g. 'Silver Knight'. Omit to use a numbered default name."}]
      148 NAMECALL                         R13 R12 K44 ["addOptionalArgument"]
      150 CALL                             R13 3 0
      151 GETUPVAL                         R13 4
      152 GETTABLEKS                       R13 R13 K59 ["FFlagAvatarPreviewerAvatarCreationDynamicHeadOption"]
      154 JUMPIFNOT                        R13 ; [+5]
      155 LOADK                            R15 K60 ["dynamicHead"]
      156 DUPTABLE                         R16 K63 [{["type"] = "boolean", ["description"] = "true generates a dynamic (facially animatable) head, false a static head. Omit to use the default."}]
      157 NAMECALL                         R13 R12 K44 ["addOptionalArgument"]
      159 CALL                             R13 3 0
      160 GETUPVAL                         R13 4
      161 GETTABLEKS                       R13 R13 K64 ["FFlagAvatarPreviewerAvatarCreationR15PlusOption"]
      163 JUMPIFNOT                        R13 ; [+5]
      164 LOADK                            R15 K65 ["r15Plus"]
      165 DUPTABLE                         R16 K67 [{["type"] = "boolean", ["description"] = "true generates an R15+ avatar with a HumanoidRigDescription and DigitsRigDescriptions, false a standard R15 avatar. Omit to use the default."}]
      166 NAMECALL                         R13 R12 K44 ["addOptionalArgument"]
      168 CALL                             R13 3 0
      169 GETUPVAL                         R13 4
      170 GETTABLEKS                       R13 R13 K68 ["FFlagAssistantAvatarGenReferenceImage"]
      172 JUMPIFNOT                        R13 ; [+14]
      173 LOADK                            R15 K69 ["attachedImageUri"]
      174 DUPTABLE                         R16 K70 [{["type"] = "string", ["description"]}]
      175 LOADK                            R17 K71 ["Image URI (IMAGEID_<id>) of a reference image, from an attachment or %*. textPrompt may then be empty."]
      176 GETUPVAL                         R19 11
      177 GETTABLEKS                       R19 R19 K72 ["StoreImage"]
      179 NAMECALL                         R17 R17 K26 ["format"]
      181 CALL                             R17 2 1
      182 SETTABLEKS                       R17 R16 K35 ["description"]
      184 NAMECALL                         R13 R12 K44 ["addOptionalArgument"]
      186 CALL                             R13 3 0
      187 NAMECALL                         R13 R12 K73 ["build"]
      189 CALL                             R13 1 1
      190 DUPCLOSURE                       R14 K74 [PROTO_15]
      191 CAPTURE                          UPVAL U4
      192 CAPTURE                          UPVAL U11
      193 CAPTURE                          UPVAL U13
      194 CAPTURE                          UPVAL U14
      195 CAPTURE                          UPVAL U15
      196 CAPTURE                          UPVAL U16
      197 CAPTURE                          UPVAL U17
      198 CAPTURE                          UPVAL U18
      199 CAPTURE                          UPVAL U5
      200 DUPTABLE                         R15 K78 [{"command", "getDescription", "runToolChain"}]
      201 GETUPVAL                         R16 11
      202 GETTABLEKS                       R16 R16 K14 ["AvatarGen"]
      204 SETTABLEKS                       R16 R15 K75 ["command"]
      206 DUPCLOSURE                       R16 K79 [PROTO_16]
      207 CAPTURE                          UPVAL U19
      208 SETTABLEKS                       R16 R15 K76 ["getDescription"]
      210 SETTABLEKS                       R14 R15 K77 ["runToolChain"]
      212 DUPTABLE                         R16 K84 [{"toolCallOptions", "definition", "slashCommands", "getPreExecuteWarning"}]
      213 DUPTABLE                         R17 K86 [{["resetTimeoutOnProgress"] = True}]
      214 SETTABLEKS                       R17 R16 K80 ["toolCallOptions"]
      216 SETTABLEKS                       R13 R16 K81 ["definition"]
      218 GETUPVAL                         R18 4
      219 GETTABLEKS                       R18 R18 K87 ["FFlagAssistantAvatarGenSlashCommand"]
      221 JUMPIFNOT                        R18 ; [+6]
      222 NEWTABLE                         R17 0 1
      224 MOVE                             R18 R15
      225 SETLIST                          R17 R18 1 [1]
      227 JUMP                             ; [+1]
      228 LOADNIL                          R17
      229 SETTABLEKS                       R17 R16 K82 ["slashCommands"]
      231 DUPCLOSURE                       R17 K88 [PROTO_17]
      232 SETTABLEKS                       R17 R16 K83 ["getPreExecuteWarning"]
      234 RETURN                           R16 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["EncodingService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R2 R0 K8 ["Parent"]
       15 GETIMPORT                        R3 K10 [require]
       17 GETTABLEKS                       R4 R2 K11 ["DMNetworking"]
       19 CALL                             R3 1 1
       20 GETIMPORT                        R4 K10 [require]
       22 GETTABLEKS                       R5 R2 K12 ["ModelContextProtocol"]
       24 CALL                             R4 1 1
       25 GETIMPORT                        R5 K10 [require]
       27 GETTABLEKS                       R6 R0 K13 ["Util"]
       29 GETTABLEKS                       R6 R6 K14 ["AskInput"]
       31 GETTABLEKS                       R6 R6 K15 ["AskInputTypes"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K10 [require]
       36 GETTABLEKS                       R7 R0 K13 ["Util"]
       38 GETTABLEKS                       R7 R7 K16 ["Jobs"]
       40 GETTABLEKS                       R7 R7 K17 ["AsyncToolRunner"]
       42 CALL                             R6 1 1
       43 GETIMPORT                        R7 K10 [require]
       45 GETTABLEKS                       R8 R0 K13 ["Util"]
       47 GETTABLEKS                       R8 R8 K18 ["AvatarGen"]
       49 GETTABLEKS                       R8 R8 K19 ["AvatarGenEnums"]
       51 CALL                             R7 1 1
       52 GETIMPORT                        R8 K10 [require]
       54 GETTABLEKS                       R9 R2 K20 ["Bin"]
       56 CALL                             R8 1 1
       57 GETIMPORT                        R9 K10 [require]
       59 GETTABLEKS                       R10 R0 K21 ["Flags"]
       61 CALL                             R9 1 1
       62 GETIMPORT                        R10 K10 [require]
       64 GETTABLEKS                       R11 R0 K13 ["Util"]
       66 GETTABLEKS                       R11 R11 K22 ["ImageContentStore"]
       68 CALL                             R10 1 1
       69 GETIMPORT                        R11 K10 [require]
       71 GETTABLEKS                       R12 R0 K13 ["Util"]
       73 GETTABLEKS                       R12 R12 K23 ["NetworkingIdentity"]
       75 CALL                             R11 1 1
       76 GETIMPORT                        R12 K10 [require]
       78 GETTABLEKS                       R13 R0 K13 ["Util"]
       80 GETTABLEKS                       R13 R13 K24 ["SlashCommandConfiguration"]
       82 CALL                             R12 1 1
       83 GETIMPORT                        R13 K10 [require]
       85 GETTABLEKS                       R14 R0 K25 ["Tools"]
       87 GETTABLEKS                       R14 R14 K26 ["ToolTypes"]
       89 CALL                             R13 1 1
       90 GETIMPORT                        R14 K10 [require]
       92 GETTABLEKS                       R15 R0 K13 ["Util"]
       94 GETTABLEKS                       R15 R15 K27 ["ToolUtils"]
       96 CALL                             R14 1 1
       97 GETIMPORT                        R15 K10 [require]
       99 GETTABLEKS                       R16 R0 K28 ["Resources"]
      101 GETTABLEKS                       R16 R16 K29 ["Localization"]
      103 GETTABLEKS                       R16 R16 K30 ["Translator"]
      105 CALL                             R15 1 1
      106 GETIMPORT                        R16 K10 [require]
      108 GETTABLEKS                       R17 R0 K31 ["Types"]
      110 CALL                             R16 1 1
      111 GETTABLEKS                       R17 R3 K32 ["Remote"]
      113 GETTABLEKS                       R18 R4 K13 ["Util"]
      115 GETTABLEKS                       R18 R18 K33 ["ToolBuilder"]
      117 GETTABLEKS                       R19 R4 K13 ["Util"]
      119 GETTABLEKS                       R19 R19 K34 ["ToolResult"]
      121 GETTABLEKS                       R20 R13 K35 ["ToolNames"]
      123 GETTABLEKS                       R21 R5 K36 ["INPUT_TYPE"]
      125 GETTABLEKS                       R22 R5 K37 ["RULE_KIND"]
      127 GETTABLEKS                       R23 R5 K38 ["asRule"]
      129 GETTABLEKS                       R24 R12 K39 ["Configs"]
      131 GETTABLEKS                       R24 R24 K18 ["AvatarGen"]
      133 GETTABLEKS                       R25 R24 K40 ["row"]
      135 DUPCLOSURE                       R26 K41 [PROTO_18]
      136 CAPTURE                          VAL R1
      137 CAPTURE                          VAL R17
      138 CAPTURE                          VAL R8
      139 CAPTURE                          VAL R3
      140 CAPTURE                          VAL R9
      141 CAPTURE                          VAL R10
      142 CAPTURE                          VAL R19
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R11
      145 CAPTURE                          VAL R14
      146 CAPTURE                          VAL R18
      147 CAPTURE                          VAL R20
      148 CAPTURE                          VAL R6
      149 CAPTURE                          VAL R25
      150 CAPTURE                          VAL R21
      151 CAPTURE                          VAL R24
      152 CAPTURE                          VAL R23
      153 CAPTURE                          VAL R22
      154 CAPTURE                          VAL R5
      155 CAPTURE                          VAL R15
      156 RETURN                           R26 1
