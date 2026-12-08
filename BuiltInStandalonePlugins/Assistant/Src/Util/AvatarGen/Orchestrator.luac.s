PROTO_0:
        0 LOADB                            R0 0
        1 RETURN                           R0 1

PROTO_1:
        0 LOADK                            R3 K0 ["Model"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIF                           R1 ; [+10]
        5 GETIMPORT                        R1 K3 [error]
        7 LOADK                            R2 K4 ["AvatarGen: expected the generated avatar to be a Model, got a %*"]
        8 GETTABLEKS                       R4 R0 K5 ["ClassName"]
       10 NAMECALL                         R2 R2 K6 ["format"]
       12 CALL                             R2 2 1
       13 LOADN                            R3 0
       14 CALL                             R1 2 0
       15 GETTABLEKS                       R1 R0 K7 ["PrimaryPart"]
       17 JUMPIFNOTEQKNIL                  R1 ; [+19]
       19 LOADK                            R3 K8 ["HumanoidRootPart"]
       20 NAMECALL                         R1 R0 K9 ["FindFirstChild"]
       22 CALL                             R1 2 1
       23 JUMPIFEQKNIL                     R1 ; [+6]
       25 LOADK                            R4 K10 ["BasePart"]
       26 NAMECALL                         R2 R1 K1 ["IsA"]
       28 CALL                             R2 2 1
       29 JUMPIF                           R2 ; [+5]
       30 GETIMPORT                        R2 K3 [error]
       32 LOADK                            R3 K11 ["AvatarGen: generated avatar is missing a HumanoidRootPart"]
       33 LOADN                            R4 0
       34 CALL                             R2 2 0
       35 SETTABLEKS                       R1 R0 K7 ["PrimaryPart"]
       37 RETURN                           R0 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [string.gsub]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["%s+"]
        4 LOADK                            R5 K4 [" "]
        5 CALL                             R2 3 1
        6 LENGTH                           R3 R2
        7 JUMPIFNOTLE                      R3 R1 ; [+2]
        9 RETURN                           R2 1
       10 ADDK                             R3 R1 K5 [1]
       11 LOADN                            R4 1
       12 JUMPIFNOTLT                      R4 R3 ; [+16]
       14 FASTCALL2                        STRING_BYTE R2 R3 ; [+5]
       16 MOVE                             R5 R2
       17 MOVE                             R6 R3
       18 GETIMPORT                        R4 K7 [string.byte]
       20 CALL                             R4 2 1
       21 LOADN                            R5 128
       22 JUMPIFLT                         R4 R5 ; [+6]
       24 LOADN                            R5 192
       25 JUMPIFLE                         R5 R4 ; [+3]
       27 SUBK                             R3 R3 K5 [1]
       28 JUMPBACK                         ; [-18]
       29 LOADN                            R6 1
       30 SUBK                             R7 R3 K5 [1]
       31 FASTCALL3                        STRING_SUB R2 R6 R7
       33 MOVE                             R5 R2
       34 GETIMPORT                        R4 K9 [string.sub]
       36 CALL                             R4 3 1
       37 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 LOADN                            R3 100
        3 CALL                             R1 2 1
        4 GETIMPORT                        R3 K2 [string.match]
        6 MOVE                             R4 R1
        7 LOADK                            R5 K3 ["^(.+) %(%d+%)$"]
        8 CALL                             R3 2 1
        9 OR                               R2 R3 R1
       10 LOADN                            R3 0
       11 GETUPVAL                         R4 1
       12 MOVE                             R6 R1
       13 NAMECALL                         R4 R4 K4 ["FindFirstChild"]
       15 CALL                             R4 2 1
       16 JUMPIFEQKNIL                     R4 ; [+15]
       18 ADDK                             R3 R3 K5 [1]
       19 LOADK                            R4 K6 [" (%*)"]
       20 MOVE                             R6 R3
       21 NAMECALL                         R4 R4 K7 ["format"]
       23 CALL                             R4 2 1
       24 GETUPVAL                         R5 0
       25 MOVE                             R6 R2
       26 LENGTH                           R8 R4
       27 SUBRK                            R7 K8 [100] R8
       28 CALL                             R5 2 1
       29 MOVE                             R6 R4
       30 CONCAT                           R1 R5 R6
       31 JUMPBACK                         ; [-21]
       32 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagDebugLogAssistantUI"]
        3 JUMPIFNOT                        R1 ; [+8]
        4 GETIMPORT                        R1 K2 [print]
        6 LOADK                            R2 K3 ["[AvatarGen] %*"]
        7 MOVE                             R4 R0
        8 NAMECALL                         R2 R2 K4 ["format"]
       10 CALL                             R2 2 1
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_5:
        0 LOADK                            R2 K0 ["%* started"]
        1 MOVE                             R4 R0
        2 NAMECALL                         R2 R2 K1 ["format"]
        4 CALL                             R2 2 1
        5 GETUPVAL                         R3 0
        6 GETTABLEKS                       R3 R3 K2 ["FFlagDebugLogAssistantUI"]
        8 JUMPIFNOT                        R3 ; [+8]
        9 GETIMPORT                        R3 K4 [print]
       11 LOADK                            R4 K5 ["[AvatarGen] %*"]
       12 MOVE                             R6 R2
       13 NAMECALL                         R4 R4 K1 ["format"]
       15 CALL                             R4 2 1
       16 CALL                             R3 1 0
       17 GETIMPORT                        R2 K8 [os.clock]
       19 CALL                             R2 0 1
       20 MOVE                             R4 R1
       21 FASTPCALL                        pcall 1 ; [+2]
       22 GETIMPORT                        R3 K10 [pcall]
       24 CALL                             R3 1 2
       25 GETIMPORT                        R5 K12 [string.format]
       27 LOADK                            R6 K13 ["%.1fs"]
       28 GETIMPORT                        R8 K8 [os.clock]
       30 CALL                             R8 0 1
       31 SUB                              R7 R8 R2
       32 CALL                             R5 2 1
       33 JUMPIF                           R3 ; [+29]
       34 LOADK                            R6 K14 ["%* failed after %*: %*"]
       35 MOVE                             R8 R0
       36 MOVE                             R9 R5
       37 MOVE                             R10 R4
       38 NAMECALL                         R6 R6 K1 ["format"]
       40 CALL                             R6 4 1
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K2 ["FFlagDebugLogAssistantUI"]
       44 JUMPIFNOT                        R7 ; [+8]
       45 GETIMPORT                        R7 K4 [print]
       47 LOADK                            R8 K5 ["[AvatarGen] %*"]
       48 MOVE                             R10 R6
       49 NAMECALL                         R8 R8 K1 ["format"]
       51 CALL                             R8 2 1
       52 CALL                             R7 1 0
       53 GETIMPORT                        R6 K16 [error]
       55 LOADK                            R7 K17 ["AvatarGen: %* failed: %*"]
       56 MOVE                             R9 R0
       57 MOVE                             R10 R4
       58 NAMECALL                         R7 R7 K1 ["format"]
       60 CALL                             R7 3 1
       61 LOADN                            R8 0
       62 CALL                             R6 2 0
       63 LOADK                            R6 K18 ["%* finished in %*"]
       64 MOVE                             R8 R0
       65 MOVE                             R9 R5
       66 NAMECALL                         R6 R6 K1 ["format"]
       68 CALL                             R6 3 1
       69 GETUPVAL                         R7 0
       70 GETTABLEKS                       R7 R7 K2 ["FFlagDebugLogAssistantUI"]
       72 JUMPIFNOT                        R7 ; [+8]
       73 GETIMPORT                        R7 K4 [print]
       75 LOADK                            R8 K5 ["[AvatarGen] %*"]
       76 MOVE                             R10 R6
       77 NAMECALL                         R8 R8 K1 ["format"]
       79 CALL                             R8 2 1
       80 CALL                             R7 1 0
       81 RETURN                           R4 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["loadGeneratedAvatarAsync"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["generationId"]
        6 CALL                             R0 1 -1
        7 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["uploadAndInsertAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isUploadAndInsertEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+12]
        5 GETUPVAL                         R1 1
        6 LOADK                            R2 K1 ["local load (generationId=%*)"]
        7 GETTABLEKS                       R4 R0 K2 ["generationId"]
        9 NAMECALL                         R2 R2 K3 ["format"]
       11 CALL                             R2 2 1
       12 NEWCLOSURE                       R3 P0
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 CALL                             R1 2 1
       16 RETURN                           R1 1
       17 GETTABLEKS                       R1 R0 K4 ["jobId"]
       19 JUMPIFNOTEQKNIL                  R1 ; [+6]
       21 GETIMPORT                        R2 K6 [error]
       23 LOADK                            R3 K7 ["AvatarGen: 3D generation did not report a job id to upload"]
       24 LOADN                            R4 0
       25 CALL                             R2 2 0
       26 GETUPVAL                         R2 1
       27 LOADK                            R3 K8 ["upload and insert (jobId=%*)"]
       28 MOVE                             R5 R1
       29 NAMECALL                         R3 R3 K3 ["format"]
       31 CALL                             R3 2 1
       32 NEWCLOSURE                       R4 P1
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          VAL R1
       35 CALL                             R2 2 1
       36 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["generate2DPreviewAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["generate3DAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["isCanceled"]
        2 JUMPIF                           R1 ; [+1]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["resolve"]
        7 MOVE                             R3 R0
        8 CALL                             R2 1 1
        9 LOADK                            R3 K2 ["options: pipelineName=%* dynamicHead=%* r15Plus=%*"]
       10 GETTABLEKS                       R5 R2 K3 ["pipelineName"]
       12 GETTABLEKS                       R6 R2 K4 ["dynamicHead"]
       14 GETTABLEKS                       R7 R2 K5 ["r15Plus"]
       16 NAMECALL                         R3 R3 K6 ["format"]
       18 CALL                             R3 4 1
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K7 ["FFlagDebugLogAssistantUI"]
       22 JUMPIFNOT                        R4 ; [+8]
       23 GETIMPORT                        R4 K9 [print]
       25 LOADK                            R5 K10 ["[AvatarGen] %*"]
       26 MOVE                             R7 R3
       27 NAMECALL                         R5 R5 K6 ["format"]
       29 CALL                             R5 2 1
       30 CALL                             R4 1 0
       31 GETUPVAL                         R3 1
       32 GETTABLEKS                       R3 R3 K11 ["appendTags"]
       34 GETTABLEKS                       R4 R0 K12 ["textPrompt"]
       36 MOVE                             R5 R2
       37 CALL                             R3 2 1
       38 GETTABLEKS                       R4 R0 K13 ["referenceImageAssetId"]
       40 JUMPIFEQKNIL                     R4 ; [+9]
       42 MOVE                             R4 R3
       43 LOADK                            R5 K14 [" [UserReferenceImage:rbxassetid://%*]"]
       44 GETTABLEKS                       R7 R0 K13 ["referenceImageAssetId"]
       46 NAMECALL                         R5 R5 K6 ["format"]
       48 CALL                             R5 2 1
       49 CONCAT                           R3 R4 R5
       50 GETUPVAL                         R4 3
       51 LOADK                            R5 K15 ["2D preview"]
       52 NEWCLOSURE                       R6 P0
       53 CAPTURE                          UPVAL U4
       54 CAPTURE                          REF R3
       55 CALL                             R4 2 1
       56 MOVE                             R5 R1
       57 CALL                             R5 0 1
       58 JUMPIFNOT                        R5 ; [+5]
       59 GETIMPORT                        R5 K17 [error]
       61 LOADK                            R6 K18 ["AvatarGen: generation canceled"]
       62 LOADN                            R7 0
       63 CALL                             R5 2 0
       64 GETUPVAL                         R5 3
       65 LOADK                            R6 K19 ["3D generation (previewId=%*)"]
       66 MOVE                             R8 R4
       67 NAMECALL                         R6 R6 K6 ["format"]
       69 CALL                             R6 2 1
       70 NEWCLOSURE                       R7 P1
       71 CAPTURE                          UPVAL U4
       72 CAPTURE                          VAL R4
       73 CALL                             R5 2 1
       74 LOADK                            R6 K20 ["3D result: generationId=%* jobId=%*"]
       75 GETTABLEKS                       R8 R5 K21 ["generationId"]
       77 GETTABLEKS                       R10 R5 K23 ["jobId"]
       79 ORK                              R9 R10 K22 ["none"]
       80 NAMECALL                         R6 R6 K6 ["format"]
       82 CALL                             R6 3 1
       83 GETUPVAL                         R7 2
       84 GETTABLEKS                       R7 R7 K7 ["FFlagDebugLogAssistantUI"]
       86 JUMPIFNOT                        R7 ; [+8]
       87 GETIMPORT                        R7 K9 [print]
       89 LOADK                            R8 K10 ["[AvatarGen] %*"]
       90 MOVE                             R10 R6
       91 NAMECALL                         R8 R8 K6 ["format"]
       93 CALL                             R8 2 1
       94 CALL                             R7 1 0
       95 MOVE                             R6 R1
       96 CALL                             R6 0 1
       97 JUMPIFNOT                        R6 ; [+5]
       98 GETIMPORT                        R6 K17 [error]
      100 LOADK                            R7 K18 ["AvatarGen: generation canceled"]
      101 LOADN                            R8 0
      102 CALL                             R6 2 0
      103 GETUPVAL                         R6 5
      104 MOVE                             R7 R5
      105 CALL                             R6 1 1
      106 GETUPVAL                         R8 6
      107 MOVE                             R9 R6
      108 FASTPCALL                        pcall 2 ; [+2]
      109 GETIMPORT                        R7 K25 [pcall]
      111 CALL                             R7 2 2
      112 JUMPIF                           R7 ; [+8]
      113 NAMECALL                         R9 R6 K26 ["Destroy"]
      115 CALL                             R9 1 0
      116 GETIMPORT                        R9 K17 [error]
      118 MOVE                             R10 R8
      119 LOADN                            R11 0
      120 CALL                             R9 2 0
      121 MOVE                             R9 R1
      122 CALL                             R9 0 1
      123 JUMPIFNOT                        R9 ; [+8]
      124 NAMECALL                         R9 R8 K26 ["Destroy"]
      126 CALL                             R9 1 0
      127 GETIMPORT                        R9 K17 [error]
      129 LOADK                            R10 K18 ["AvatarGen: generation canceled"]
      130 LOADN                            R11 0
      131 CALL                             R9 2 0
      132 GETUPVAL                         R9 7
      133 LOADK                            R11 K27 ["AvatarGen"]
      134 LOADK                            R12 K28 ["Generate Avatar"]
      135 NAMECALL                         R9 R9 K29 ["TryBeginRecording"]
      137 CALL                             R9 3 1
      138 GETUPVAL                         R11 2
      139 GETTABLEKS                       R11 R11 K30 ["FFlagAssistantAvatarGenCompactName"]
      141 JUMPIFNOT                        R11 ; [+12]
      142 GETTABLEKS                       R11 R0 K31 ["avatarName"]
      144 JUMPIFEQKNIL                     R11 ; [+6]
      146 GETUPVAL                         R10 8
      147 GETTABLEKS                       R11 R0 K31 ["avatarName"]
      149 CALL                             R10 1 1
      150 JUMP                             ; [+8]
      151 GETUPVAL                         R10 9
      152 CALL                             R10 0 1
      153 JUMP                             ; [+5]
      154 GETUPVAL                         R10 10
      155 GETTABLEKS                       R11 R0 K12 ["textPrompt"]
      157 LOADN                            R12 100
      158 CALL                             R10 2 1
      159 SETTABLEKS                       R10 R8 K32 ["Name"]
      161 GETUPVAL                         R10 2
      162 GETTABLEKS                       R10 R10 K33 ["FFlagAssistantAvatarGenAccessoriesFromMeshParts"]
      164 JUMPIFNOT                        R10 ; [+7]
      165 GETUPVAL                         R10 2
      166 GETTABLEKS                       R10 R10 K34 ["FFlagAssistantAvatarGenAccessoriesAfterParent"]
      168 JUMPIF                           R10 ; [+3]
      169 GETUPVAL                         R10 11
      170 MOVE                             R11 R8
      171 CALL                             R10 1 0
      172 GETUPVAL                         R10 12
      173 GETTABLEKS                       R10 R10 K35 ["setPivotOffset"]
      175 MOVE                             R11 R8
      176 CALL                             R10 1 0
      177 GETUPVAL                         R10 13
      178 GETTABLEKS                       R10 R10 K36 ["setPositionOnGround"]
      180 MOVE                             R11 R8
      181 LOADB                            R12 1
      182 LOADNIL                          R13
      183 GETUPVAL                         R15 2
      184 GETTABLEKS                       R15 R15 K37 ["FFlagAssistantAvatarGenPlaceWithoutRotation"]
      186 JUMPIFNOT                        R15 ; [+2]
      187 LOADK                            R14 K38 [{-0, -0, -1}]
      188 JUMP                             ; [+1]
      189 LOADNIL                          R14
      190 CALL                             R10 4 0
      191 GETUPVAL                         R10 14
      192 SETTABLEKS                       R10 R8 K39 ["Parent"]
      194 GETTABLEKS                       R10 R2 K5 ["r15Plus"]
      196 JUMPIFNOT                        R10 ; [+9]
      197 GETUPVAL                         R10 2
      198 GETTABLEKS                       R10 R10 K40 ["FFlagAssistantAvatarGenHumanoidRigDescription"]
      200 JUMPIFNOT                        R10 ; [+5]
      201 GETUPVAL                         R10 4
      202 GETTABLEKS                       R10 R10 K41 ["addHumanoidRigDescription"]
      204 MOVE                             R11 R8
      205 CALL                             R10 1 0
      206 GETUPVAL                         R10 2
      207 GETTABLEKS                       R10 R10 K34 ["FFlagAssistantAvatarGenAccessoriesAfterParent"]
      209 JUMPIFNOT                        R10 ; [+7]
      210 GETUPVAL                         R10 2
      211 GETTABLEKS                       R10 R10 K33 ["FFlagAssistantAvatarGenAccessoriesFromMeshParts"]
      213 JUMPIFNOT                        R10 ; [+3]
      214 GETUPVAL                         R10 11
      215 MOVE                             R11 R8
      216 CALL                             R10 1 0
      217 JUMPIFEQKNIL                     R9 ; [+8]
      219 GETUPVAL                         R10 7
      220 MOVE                             R12 R9
      221 GETIMPORT                        R13 K45 [Enum.FinishRecordingOperation.Commit]
      223 NAMECALL                         R10 R10 K46 ["FinishRecording"]
      225 CALL                             R10 3 0
      226 GETUPVAL                         R10 2
      227 GETTABLEKS                       R10 R10 K47 ["FFlagAssistantAvatarGenUsageTelemetry"]
      229 JUMPIFNOT                        R10 ; [+93]
      230 GETUPVAL                         R10 4
      231 GETTABLEKS                       R10 R10 K48 ["isUploadAndInsertEnabled"]
      233 CALL                             R10 0 1
      234 JUMPIFNOT                        R10 ; [+88]
      235 GETUPVAL                         R10 15
      236 LOADK                            R12 K49 ["studio"]
      237 LOADK                            R13 K50 ["Assistant"]
      238 LOADK                            R14 K51 ["AvatarCreationUsage"]
      239 DUPTABLE                         R15 K60 [{"user_id", "job_id", "place_id", "universe_id", "output_asset_ids", "reference_image_asset_ids", "job_config", "request_source"}]
      240 GETUPVAL                         R17 16
      241 NAMECALL                         R17 R17 K61 ["GetUserId"]
      243 CALL                             R17 1 -1
      244 FASTCALL                         TOSTRING ; [+2]
      245 GETIMPORT                        R16 K63 [tostring]
      247 CALL                             R16 -1 1
      248 SETTABLEKS                       R16 R15 K52 ["user_id"]
      250 GETTABLEKS                       R16 R5 K23 ["jobId"]
      252 SETTABLEKS                       R16 R15 K53 ["job_id"]
      254 GETIMPORT                        R17 K65 [game]
      256 GETTABLEKS                       R17 R17 K66 ["PlaceId"]
      258 FASTCALL1                        TOSTRING R17 ; [+2]
      259 GETIMPORT                        R16 K63 [tostring]
      261 CALL                             R16 1 1
      262 SETTABLEKS                       R16 R15 K54 ["place_id"]
      264 GETIMPORT                        R17 K65 [game]
      266 GETTABLEKS                       R17 R17 K67 ["GameId"]
      268 FASTCALL1                        TOSTRING R17 ; [+2]
      269 GETIMPORT                        R16 K63 [tostring]
      271 CALL                             R16 1 1
      272 SETTABLEKS                       R16 R15 K55 ["universe_id"]
      274 GETIMPORT                        R16 K70 [table.concat]
      276 GETUPVAL                         R17 17
      277 MOVE                             R18 R8
      278 CALL                             R17 1 1
      279 LOADK                            R18 K71 [","]
      280 CALL                             R16 2 1
      281 SETTABLEKS                       R16 R15 K56 ["output_asset_ids"]
      283 GETTABLEKS                       R17 R0 K13 ["referenceImageAssetId"]
      285 JUMPIFEQKNIL                     R17 ; [+8]
      287 GETTABLEKS                       R17 R0 K13 ["referenceImageAssetId"]
      289 FASTCALL1                        TOSTRING R17 ; [+2]
      290 GETIMPORT                        R16 K63 [tostring]
      292 CALL                             R16 1 1
      293 JUMP                             ; [+1]
      294 LOADK                            R16 K72 [""]
      295 SETTABLEKS                       R16 R15 K57 ["reference_image_asset_ids"]
      297 GETUPVAL                         R16 18
      298 DUPTABLE                         R18 K74 [{"pipeline", "dynamicHead", "r15Plus"}]
      299 GETTABLEKS                       R19 R2 K3 ["pipelineName"]
      301 SETTABLEKS                       R19 R18 K73 ["pipeline"]
      303 GETTABLEKS                       R19 R2 K4 ["dynamicHead"]
      305 SETTABLEKS                       R19 R18 K4 ["dynamicHead"]
      307 GETTABLEKS                       R19 R2 K5 ["r15Plus"]
      309 SETTABLEKS                       R19 R18 K5 ["r15Plus"]
      311 NAMECALL                         R16 R16 K75 ["JSONEncode"]
      313 CALL                             R16 2 1
      314 SETTABLEKS                       R16 R15 K58 ["job_config"]
      316 GETTABLEKS                       R16 R0 K76 ["requestSource"]
      318 SETTABLEKS                       R16 R15 K59 ["request_source"]
      320 NAMECALL                         R10 R10 K77 ["SendEventDeferred"]
      322 CALL                             R10 5 0
      323 CLOSEUPVALS                      R3
      324 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["ChangeHistoryService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K5 [game]
       15 LOADK                            R4 K8 ["HttpService"]
       16 NAMECALL                         R2 R2 K7 ["GetService"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K9 ["RbxAnalyticsService"]
       22 NAMECALL                         R3 R3 K7 ["GetService"]
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K5 [game]
       27 LOADK                            R6 K10 ["StudioService"]
       28 NAMECALL                         R4 R4 K7 ["GetService"]
       30 CALL                             R4 2 1
       31 GETIMPORT                        R5 K5 [game]
       33 LOADK                            R7 K11 ["Workspace"]
       34 NAMECALL                         R5 R5 K7 ["GetService"]
       36 CALL                             R5 2 1
       37 GETIMPORT                        R6 K13 [require]
       39 GETTABLEKS                       R7 R0 K14 ["Packages"]
       41 GETTABLEKS                       R7 R7 K15 ["AssistantUI"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K13 [require]
       46 GETTABLEKS                       R8 R0 K16 ["Src"]
       48 GETTABLEKS                       R8 R8 K17 ["Util"]
       50 GETTABLEKS                       R8 R8 K18 ["AvatarGen"]
       52 GETTABLEKS                       R8 R8 K19 ["Engine"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K13 [require]
       57 GETTABLEKS                       R9 R0 K16 ["Src"]
       59 GETTABLEKS                       R9 R9 K20 ["Flags"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K13 [require]
       64 GETTABLEKS                       R10 R0 K16 ["Src"]
       66 GETTABLEKS                       R10 R10 K17 ["Util"]
       68 GETTABLEKS                       R10 R10 K18 ["AvatarGen"]
       70 GETTABLEKS                       R10 R10 K21 ["GenerationOptions"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K13 [require]
       75 GETTABLEKS                       R11 R0 K16 ["Src"]
       77 GETTABLEKS                       R11 R11 K17 ["Util"]
       79 GETTABLEKS                       R11 R11 K22 ["AvatarAutoSetup"]
       81 GETTABLEKS                       R11 R11 K23 ["PostProcess"]
       83 CALL                             R10 1 1
       84 GETIMPORT                        R11 K13 [require]
       86 GETTABLEKS                       R12 R0 K16 ["Src"]
       88 GETTABLEKS                       R12 R12 K17 ["Util"]
       90 GETTABLEKS                       R12 R12 K22 ["AvatarAutoSetup"]
       92 GETTABLEKS                       R12 R12 K24 ["Types"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K13 [require]
       97 GETTABLEKS                       R13 R0 K16 ["Src"]
       99 GETTABLEKS                       R13 R13 K17 ["Util"]
      101 GETTABLEKS                       R13 R13 K18 ["AvatarGen"]
      103 GETTABLEKS                       R13 R13 K25 ["createAccessoriesFromMeshParts"]
      105 CALL                             R12 1 1
      106 GETIMPORT                        R13 K13 [require]
      108 GETTABLEKS                       R14 R0 K16 ["Src"]
      110 GETTABLEKS                       R14 R14 K17 ["Util"]
      112 GETTABLEKS                       R14 R14 K18 ["AvatarGen"]
      114 GETTABLEKS                       R14 R14 K26 ["findUnderlyingMeshAndTextureAssetIds"]
      116 CALL                             R13 1 1
      117 GETIMPORT                        R14 K13 [require]
      119 GETTABLEKS                       R15 R0 K16 ["Src"]
      121 GETTABLEKS                       R15 R15 K17 ["Util"]
      123 GETTABLEKS                       R15 R15 K18 ["AvatarGen"]
      125 GETTABLEKS                       R15 R15 K27 ["getNextAvatarCreationName"]
      127 CALL                             R14 1 1
      128 GETTABLEKS                       R15 R6 K28 ["Utils"]
      130 GETTABLEKS                       R15 R15 K29 ["Tools"]
      132 DUPCLOSURE                       R16 K30 [PROTO_0]
      133 DUPCLOSURE                       R17 K31 [PROTO_1]
      134 DUPCLOSURE                       R18 K32 [PROTO_2]
      135 DUPCLOSURE                       R19 K33 [PROTO_3]
      136 CAPTURE                          VAL R18
      137 CAPTURE                          VAL R5
      138 DUPCLOSURE                       R20 K34 [PROTO_4]
      139 CAPTURE                          VAL R8
      140 DUPCLOSURE                       R21 K35 [PROTO_5]
      141 CAPTURE                          VAL R8
      142 DUPCLOSURE                       R22 K36 [PROTO_8]
      143 CAPTURE                          VAL R7
      144 CAPTURE                          VAL R21
      145 NEWTABLE                         R23 1 0
      147 DUPCLOSURE                       R24 K37 [PROTO_11]
      148 CAPTURE                          VAL R16
      149 CAPTURE                          VAL R9
      150 CAPTURE                          VAL R8
      151 CAPTURE                          VAL R21
      152 CAPTURE                          VAL R7
      153 CAPTURE                          VAL R22
      154 CAPTURE                          VAL R17
      155 CAPTURE                          VAL R1
      156 CAPTURE                          VAL R19
      157 CAPTURE                          VAL R14
      158 CAPTURE                          VAL R18
      159 CAPTURE                          VAL R12
      160 CAPTURE                          VAL R10
      161 CAPTURE                          VAL R15
      162 CAPTURE                          VAL R5
      163 CAPTURE                          VAL R3
      164 CAPTURE                          VAL R4
      165 CAPTURE                          VAL R13
      166 CAPTURE                          VAL R2
      167 SETTABLEKS                       R24 R23 K38 ["generateAvatarAsync"]
      169 RETURN                           R23 1
