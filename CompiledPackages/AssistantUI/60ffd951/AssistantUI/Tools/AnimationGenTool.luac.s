PROTO_0:
        0 JUMPIFEQKNIL                     R0 ; [+20]
        2 FASTCALL1                        TYPEOF R0 ; [+3]
        3 MOVE                             R5 R0
        4 GETIMPORT                        R4 K1 [typeof]
        6 CALL                             R4 1 1
        7 JUMPIFEQKS                       R4 K2 ["number"] ; [+2]
        9 LOADB                            R3 0 +1
       10 LOADB                            R3 1
       11 LOADK                            R4 K3 ["%* must be a number"]
       12 MOVE                             R6 R1
       13 NAMECALL                         R4 R4 K4 ["format"]
       15 CALL                             R4 2 1
       16 FASTCALL2                        ASSERT R3 R4 ; [+3]
       18 GETIMPORT                        R2 K6 [assert]
       20 CALL                             R2 2 0
       21 RETURN                           R0 1

PROTO_1:
        0 JUMPIFEQKNIL                     R0 ; [+5]
        2 MOVE                             R2 R1
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 RETURN                           R2 1
        6 LOADNIL                          R2
        7 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R2 R0 K0 ["instances"]
        2 GETTABLEKS                       R2 R2 K1 ["resolveInstanceByPathAsync"]
        4 MOVE                             R3 R1
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKNIL                  R2 ; [+16]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K2 ["FFlagAssistantAnimationGenMissingRigFallback"]
       11 JUMPIFNOT                        R3 ; [+2]
       12 LOADNIL                          R3
       13 RETURN                           R3 1
       14 GETIMPORT                        R3 K4 [error]
       16 LOADK                            R4 K5 ["could not resolve instance_path \"%*\"; it must point to an existing rig Model."]
       17 MOVE                             R6 R1
       18 NAMECALL                         R4 R4 K6 ["format"]
       20 CALL                             R4 2 1
       21 LOADN                            R5 0
       22 CALL                             R3 2 0
       23 GETTABLEKS                       R3 R2 K7 ["className"]
       25 JUMPIFEQKS                       R3 K8 ["Model"] ; [+14]
       27 GETIMPORT                        R3 K4 [error]
       29 LOADK                            R4 K9 ["requires a rig Model; instance_path \"%*\" resolved to a %* (\"%*\")."]
       30 MOVE                             R6 R1
       31 GETTABLEKS                       R7 R2 K7 ["className"]
       33 GETTABLEKS                       R8 R2 K10 ["name"]
       35 NAMECALL                         R4 R4 K6 ["format"]
       37 CALL                             R4 4 1
       38 LOADN                            R5 0
       39 CALL                             R3 2 0
       40 RETURN                           R2 1

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R7 R0
        2 GETIMPORT                        R6 K1 [typeof]
        4 CALL                             R6 1 1
        5 JUMPIFEQKS                       R6 K2 ["table"] ; [+2]
        7 LOADB                            R5 0 +1
        8 LOADB                            R5 1
        9 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       11 LOADK                            R6 K3 ["Tool arguments must be a table"]
       12 GETIMPORT                        R4 K5 [assert]
       14 CALL                             R4 2 0
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K6 ["resolveGenerationMode"]
       18 MOVE                             R5 R0
       19 CALL                             R4 1 1
       20 LOADB                            R6 1
       21 GETUPVAL                         R7 0
       22 GETTABLEKS                       R7 R7 K7 ["GenerationModes"]
       24 GETTABLEKS                       R7 R7 K8 ["New"]
       26 JUMPIFEQ                         R4 R7 ; [+14]
       28 LOADB                            R6 1
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K7 ["GenerationModes"]
       32 GETTABLEKS                       R7 R7 K9 ["Upscale"]
       34 JUMPIFEQ                         R4 R7 ; [+6]
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K10 ["isEditMode"]
       39 MOVE                             R7 R4
       40 CALL                             R6 1 1
       41 FASTCALL2K                       ASSERT R6 K11 ; [+4]
       43 LOADK                            R7 K11 ["generationMode must be new, upscale, editNew, or editUpscale"]
       44 GETIMPORT                        R5 K5 [assert]
       46 CALL                             R5 2 0
       47 GETTABLEKS                       R5 R0 K12 ["editSessionId"]
       49 JUMPIFEQKNIL                     R5 ; [+17]
       51 GETTABLEKS                       R8 R0 K12 ["editSessionId"]
       53 FASTCALL1                        TYPEOF R8 ; [+2]
       54 GETIMPORT                        R7 K1 [typeof]
       56 CALL                             R7 1 1
       57 JUMPIFEQKS                       R7 K13 ["string"] ; [+2]
       59 LOADB                            R6 0 +1
       60 LOADB                            R6 1
       61 FASTCALL2K                       ASSERT R6 K14 ; [+4]
       63 LOADK                            R7 K14 ["editSessionId must be a string"]
       64 GETIMPORT                        R5 K5 [assert]
       66 CALL                             R5 2 0
       67 LOADK                            R5 K15 [""]
       68 LOADNIL                          R6
       69 LOADNIL                          R7
       70 LOADNIL                          R8
       71 LOADNIL                          R9
       72 LOADNIL                          R10
       73 LOADB                            R11 0
       74 GETUPVAL                         R12 0
       75 GETTABLEKS                       R12 R12 K7 ["GenerationModes"]
       77 GETTABLEKS                       R12 R12 K8 ["New"]
       79 JUMPIFNOTEQ                      R4 R12 ; [+27]
       81 GETTABLEKS                       R12 R0 K16 ["textPrompt"]
       83 JUMPIFEQKNIL                     R12 ; [+17]
       85 GETTABLEKS                       R15 R0 K16 ["textPrompt"]
       87 FASTCALL1                        TYPEOF R15 ; [+2]
       88 GETIMPORT                        R14 K1 [typeof]
       90 CALL                             R14 1 1
       91 JUMPIFEQKS                       R14 K13 ["string"] ; [+2]
       93 LOADB                            R13 0 +1
       94 LOADB                            R13 1
       95 FASTCALL2K                       ASSERT R13 K17 ; [+4]
       97 LOADK                            R14 K17 ["textPrompt must be a string"]
       98 GETIMPORT                        R12 K5 [assert]
      100 CALL                             R12 2 0
      101 GETTABLEKS                       R12 R0 K16 ["textPrompt"]
      103 ORK                              R5 R12 K15 [""]
      104 GETTABLEKS                       R6 R0 K18 ["duration"]
      106 JUMP                             ; [+261]
      107 GETUPVAL                         R12 0
      108 GETTABLEKS                       R12 R12 K7 ["GenerationModes"]
      110 GETTABLEKS                       R12 R12 K9 ["Upscale"]
      112 JUMPIFNOTEQ                      R4 R12 ; [+192]
      114 GETTABLEKS                       R7 R0 K19 ["inputAssetId"]
      116 LOADB                            R13 0
      117 FASTCALL1                        TYPEOF R7 ; [+3]
      118 MOVE                             R15 R7
      119 GETIMPORT                        R14 K1 [typeof]
      121 CALL                             R14 1 1
      122 JUMPIFNOTEQKS                    R14 K13 ["string"] ; [+5]
      124 JUMPIFNOTEQKS                    R7 K15 [""] ; [+2]
      126 LOADB                            R13 0 +1
      127 LOADB                            R13 1
      128 FASTCALL2K                       ASSERT R13 K20 ; [+4]
      130 LOADK                            R14 K20 ["inputAssetId is required for upscale generation"]
      131 GETIMPORT                        R12 K5 [assert]
      133 CALL                             R12 2 0
      134 GETTABLEKS                       R12 R0 K21 ["isFromFormUI"]
      136 JUMPIFNOT                        R12 ; [+231]
      137 LOADB                            R11 1
      138 GETUPVAL                         R12 1
      139 GETTABLEKS                       R12 R12 K22 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      141 JUMPIFNOT                        R12 ; [+4]
      142 GETUPVAL                         R12 2
      143 GETTABLEKS                       R12 R12 K23 ["revokeConsent"]
      145 CALL                             R12 0 0
      146 GETTABLEKS                       R12 R0 K24 ["armsBendingPercent"]
      148 JUMPIFEQKNIL                     R12 ; [+16]
      150 FASTCALL1                        TYPEOF R12 ; [+3]
      151 MOVE                             R16 R12
      152 GETIMPORT                        R15 K1 [typeof]
      154 CALL                             R15 1 1
      155 JUMPIFEQKS                       R15 K25 ["number"] ; [+2]
      157 LOADB                            R14 0 +1
      158 LOADB                            R14 1
      159 FASTCALL2K                       ASSERT R14 K26 ; [+4]
      161 LOADK                            R15 K26 ["armsBendingPercent must be a number"]
      162 GETIMPORT                        R13 K5 [assert]
      164 CALL                             R13 2 0
      165 GETTABLEKS                       R13 R0 K27 ["legsBendingPercent"]
      167 JUMPIFEQKNIL                     R13 ; [+16]
      169 FASTCALL1                        TYPEOF R13 ; [+3]
      170 MOVE                             R17 R13
      171 GETIMPORT                        R16 K1 [typeof]
      173 CALL                             R16 1 1
      174 JUMPIFEQKS                       R16 K25 ["number"] ; [+2]
      176 LOADB                            R15 0 +1
      177 LOADB                            R15 1
      178 FASTCALL2K                       ASSERT R15 K28 ; [+4]
      180 LOADK                            R16 K28 ["legsBendingPercent must be a number"]
      181 GETIMPORT                        R14 K5 [assert]
      183 CALL                             R14 2 0
      184 GETTABLEKS                       R14 R0 K29 ["blendWithR6Percent"]
      186 JUMPIFEQKNIL                     R14 ; [+16]
      188 FASTCALL1                        TYPEOF R14 ; [+3]
      189 MOVE                             R18 R14
      190 GETIMPORT                        R17 K1 [typeof]
      192 CALL                             R17 1 1
      193 JUMPIFEQKS                       R17 K25 ["number"] ; [+2]
      195 LOADB                            R16 0 +1
      196 LOADB                            R16 1
      197 FASTCALL2K                       ASSERT R16 K30 ; [+4]
      199 LOADK                            R17 K30 ["blendWithR6Percent must be a number"]
      200 GETIMPORT                        R15 K5 [assert]
      202 CALL                             R15 2 0
      203 GETTABLEKS                       R15 R0 K31 ["upperBlendWithR6Percent"]
      205 JUMPIFEQKNIL                     R15 ; [+16]
      207 FASTCALL1                        TYPEOF R15 ; [+3]
      208 MOVE                             R19 R15
      209 GETIMPORT                        R18 K1 [typeof]
      211 CALL                             R18 1 1
      212 JUMPIFEQKS                       R18 K25 ["number"] ; [+2]
      214 LOADB                            R17 0 +1
      215 LOADB                            R17 1
      216 FASTCALL2K                       ASSERT R17 K32 ; [+4]
      218 LOADK                            R18 K32 ["upperBlendWithR6Percent must be a number"]
      219 GETIMPORT                        R16 K5 [assert]
      221 CALL                             R16 2 0
      222 GETTABLEKS                       R16 R0 K33 ["lowerBlendWithR6Percent"]
      224 JUMPIFEQKNIL                     R16 ; [+16]
      226 FASTCALL1                        TYPEOF R16 ; [+3]
      227 MOVE                             R20 R16
      228 GETIMPORT                        R19 K1 [typeof]
      230 CALL                             R19 1 1
      231 JUMPIFEQKS                       R19 K25 ["number"] ; [+2]
      233 LOADB                            R18 0 +1
      234 LOADB                            R18 1
      235 FASTCALL2K                       ASSERT R18 K34 ; [+4]
      237 LOADK                            R19 K34 ["lowerBlendWithR6Percent must be a number"]
      238 GETIMPORT                        R17 K5 [assert]
      240 CALL                             R17 2 0
      241 GETUPVAL                         R17 3
      242 GETTABLEKS                       R17 R17 K35 ["fromPercent"]
      244 JUMPIFEQKNIL                     R12 ; [+6]
      246 MOVE                             R18 R17
      247 MOVE                             R19 R12
      248 CALL                             R18 1 1
      249 MOVE                             R8 R18
      250 JUMP                             ; [+1]
      251 LOADNIL                          R8
      252 GETUPVAL                         R17 3
      253 GETTABLEKS                       R17 R17 K35 ["fromPercent"]
      255 JUMPIFEQKNIL                     R13 ; [+6]
      257 MOVE                             R18 R17
      258 MOVE                             R19 R13
      259 CALL                             R18 1 1
      260 MOVE                             R9 R18
      261 JUMP                             ; [+1]
      262 LOADNIL                          R9
      263 DUPTABLE                         R17 K39 [{"blendWithR6", "upperBlendWithR6", "lowerBlendWithR6"}]
      264 GETUPVAL                         R19 4
      265 GETTABLEKS                       R19 R19 K35 ["fromPercent"]
      267 JUMPIFEQKNIL                     R14 ; [+6]
      269 MOVE                             R20 R19
      270 MOVE                             R21 R14
      271 CALL                             R20 1 1
      272 MOVE                             R18 R20
      273 JUMP                             ; [+1]
      274 LOADNIL                          R18
      275 SETTABLEKS                       R18 R17 K36 ["blendWithR6"]
      277 GETUPVAL                         R19 4
      278 GETTABLEKS                       R19 R19 K35 ["fromPercent"]
      280 JUMPIFEQKNIL                     R15 ; [+6]
      282 MOVE                             R20 R19
      283 MOVE                             R21 R15
      284 CALL                             R20 1 1
      285 MOVE                             R18 R20
      286 JUMP                             ; [+1]
      287 LOADNIL                          R18
      288 SETTABLEKS                       R18 R17 K37 ["upperBlendWithR6"]
      290 GETUPVAL                         R19 4
      291 GETTABLEKS                       R19 R19 K35 ["fromPercent"]
      293 JUMPIFEQKNIL                     R16 ; [+6]
      295 MOVE                             R20 R19
      296 MOVE                             R21 R16
      297 CALL                             R20 1 1
      298 MOVE                             R18 R20
      299 JUMP                             ; [+1]
      300 LOADNIL                          R18
      301 SETTABLEKS                       R18 R17 K38 ["lowerBlendWithR6"]
      303 MOVE                             R10 R17
      304 JUMP                             ; [+63]
      305 GETUPVAL                         R12 0
      306 GETTABLEKS                       R12 R12 K7 ["GenerationModes"]
      308 GETTABLEKS                       R12 R12 K40 ["EditNew"]
      310 JUMPIFNOTEQ                      R4 R12 ; [+43]
      312 GETUPVAL                         R12 1
      313 GETTABLEKS                       R12 R12 K41 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      315 JUMPIFNOT                        R12 ; [+12]
      316 GETTABLEKS                       R14 R0 K12 ["editSessionId"]
      318 JUMPIFNOTEQKNIL                  R14 ; [+2]
      320 LOADB                            R13 0 +1
      321 LOADB                            R13 1
      322 FASTCALL2K                       ASSERT R13 K42 ; [+4]
      324 LOADK                            R14 K42 ["editNew is only available from the animation edit form"]
      325 GETIMPORT                        R12 K5 [assert]
      327 CALL                             R12 2 0
      328 GETTABLEKS                       R12 R0 K16 ["textPrompt"]
      330 JUMPIFEQKNIL                     R12 ; [+17]
      332 GETTABLEKS                       R15 R0 K16 ["textPrompt"]
      334 FASTCALL1                        TYPEOF R15 ; [+2]
      335 GETIMPORT                        R14 K1 [typeof]
      337 CALL                             R14 1 1
      338 JUMPIFEQKS                       R14 K13 ["string"] ; [+2]
      340 LOADB                            R13 0 +1
      341 LOADB                            R13 1
      342 FASTCALL2K                       ASSERT R13 K17 ; [+4]
      344 LOADK                            R14 K17 ["textPrompt must be a string"]
      345 GETIMPORT                        R12 K5 [assert]
      347 CALL                             R12 2 0
      348 GETTABLEKS                       R12 R0 K16 ["textPrompt"]
      350 ORK                              R5 R12 K15 [""]
      351 GETTABLEKS                       R6 R0 K18 ["duration"]
      353 JUMP                             ; [+14]
      354 GETTABLEKS                       R14 R0 K12 ["editSessionId"]
      356 JUMPIFNOTEQKNIL                  R14 ; [+2]
      358 LOADB                            R13 0 +1
      359 LOADB                            R13 1
      360 FASTCALL2K                       ASSERT R13 K43 ; [+4]
      362 LOADK                            R14 K43 ["editUpscale is only available from the animation edit form"]
      363 GETIMPORT                        R12 K5 [assert]
      365 CALL                             R12 2 0
      366 GETTABLEKS                       R6 R0 K18 ["duration"]
      368 JUMPIFEQKNIL                     R6 ; [+16]
      370 FASTCALL1                        TYPEOF R6 ; [+3]
      371 MOVE                             R15 R6
      372 GETIMPORT                        R14 K1 [typeof]
      374 CALL                             R14 1 1
      375 JUMPIFEQKS                       R14 K25 ["number"] ; [+2]
      377 LOADB                            R13 0 +1
      378 LOADB                            R13 1
      379 FASTCALL2K                       ASSERT R13 K44 ; [+4]
      381 LOADK                            R14 K44 ["duration must be a number"]
      382 GETIMPORT                        R12 K5 [assert]
      384 CALL                             R12 2 0
      385 GETTABLEKS                       R12 R0 K12 ["editSessionId"]
      387 JUMPIFEQKNIL                     R12 ; [+7]
      389 GETUPVAL                         R13 5
      390 GETTABLEKS                       R13 R13 K45 ["takePendingEditIfOwnedBy"]
      392 MOVE                             R14 R12
      393 CALL                             R13 1 1
      394 JUMP                             ; [+1]
      395 LOADNIL                          R13
      396 GETUPVAL                         R14 0
      397 GETTABLEKS                       R14 R14 K10 ["isEditMode"]
      399 MOVE                             R15 R4
      400 CALL                             R14 1 1
      401 JUMPIF                           R14 ; [+5]
      402 GETUPVAL                         R14 5
      403 GETTABLEKS                       R14 R14 K46 ["clearPendingEdit"]
      405 CALL                             R14 0 0
      406 LOADNIL                          R13
      407 GETUPVAL                         R14 0
      408 GETTABLEKS                       R14 R14 K47 ["getEditSource"]
      410 MOVE                             R15 R4
      411 CALL                             R14 1 1
      412 JUMPIFEQKNIL                     R13 ; [+12]
      414 GETTABLEKS                       R15 R13 K48 ["editSource"]
      416 JUMPIF                           R15 ; [+5]
      417 GETUPVAL                         R15 0
      418 GETTABLEKS                       R15 R15 K7 ["GenerationModes"]
      420 GETTABLEKS                       R15 R15 K8 ["New"]
      422 JUMPIFEQ                         R15 R14 ; [+2]
      424 LOADNIL                          R13
      425 LOADB                            R16 1
      426 GETTABLEKS                       R17 R0 K49 ["targetId"]
      428 JUMPIFEQKNIL                     R17 ; [+11]
      430 GETTABLEKS                       R18 R0 K49 ["targetId"]
      432 FASTCALL1                        TYPEOF R18 ; [+2]
      433 GETIMPORT                        R17 K1 [typeof]
      435 CALL                             R17 1 1
      436 JUMPIFEQKS                       R17 K13 ["string"] ; [+2]
      438 LOADB                            R16 0 +1
      439 LOADB                            R16 1
      440 FASTCALL2K                       ASSERT R16 K50 ; [+4]
      442 LOADK                            R17 K50 ["targetId must be a string"]
      443 GETIMPORT                        R15 K5 [assert]
      445 CALL                             R15 2 0
      446 GETTABLEKS                       R15 R0 K49 ["targetId"]
      448 JUMPIF                           R15 ; [+5]
      449 GETUPVAL                         R15 6
      450 GETTABLEKS                       R15 R15 K51 ["resolveTargetAsync"]
      452 GETUPVAL                         R16 7
      453 CALL                             R15 1 1
      454 LOADNIL                          R16
      455 GETUPVAL                         R17 0
      456 GETTABLEKS                       R17 R17 K10 ["isEditMode"]
      458 MOVE                             R18 R4
      459 CALL                             R17 1 1
      460 JUMPIFNOT                        R17 ; [+40]
      461 JUMPIFNOTEQKNIL                  R13 ; [+39]
      463 JUMPIFEQKNIL                     R12 ; [+10]
      465 DUPTABLE                         R17 K53 [{"failureReason"}]
      466 GETUPVAL                         R18 0
      467 GETTABLEKS                       R18 R18 K54 ["FailureReasons"]
      469 GETTABLEKS                       R18 R18 K55 ["EditSourceNotFound"]
      471 SETTABLEKS                       R18 R17 K52 ["failureReason"]
      473 RETURN                           R17 1
      474 JUMPIFEQKNIL                     R2 ; [+15]
      476 DUPTABLE                         R17 K57 [{"scope", "editSource"}]
      477 SETTABLEKS                       R2 R17 K56 ["scope"]
      479 SETTABLEKS                       R14 R17 K48 ["editSource"]
      481 GETUPVAL                         R18 8
      482 GETTABLEKS                       R18 R18 K58 ["resolveGenerationSource"]
      484 MOVE                             R20 R15
      485 MOVE                             R21 R17
      486 NAMECALL                         R18 R18 K59 ["InvokeAsync"]
      488 CALL                             R18 3 1
      489 MOVE                             R16 R18
      490 JUMPIFNOTEQKNIL                  R16 ; [+10]
      492 DUPTABLE                         R17 K53 [{"failureReason"}]
      493 GETUPVAL                         R18 0
      494 GETTABLEKS                       R18 R18 K54 ["FailureReasons"]
      496 GETTABLEKS                       R18 R18 K55 ["EditSourceNotFound"]
      498 SETTABLEKS                       R18 R17 K52 ["failureReason"]
      500 RETURN                           R17 1
      501 GETUPVAL                         R18 0
      502 GETTABLEKS                       R18 R18 K7 ["GenerationModes"]
      504 GETTABLEKS                       R18 R18 K9 ["Upscale"]
      506 JUMPIFEQ                         R4 R18 ; [+2]
      508 LOADB                            R17 0 +1
      509 LOADB                            R17 1
      510 GETUPVAL                         R18 0
      511 GETTABLEKS                       R18 R18 K7 ["GenerationModes"]
      513 GETTABLEKS                       R18 R18 K8 ["New"]
      515 JUMPIFNOTEQ                      R4 R18 ; [+12]
      517 JUMPIFNOTEQKS                    R5 K15 [""] ; [+10]
      519 DUPTABLE                         R18 K53 [{"failureReason"}]
      520 GETUPVAL                         R19 0
      521 GETTABLEKS                       R19 R19 K54 ["FailureReasons"]
      523 GETTABLEKS                       R19 R19 K60 ["NoPromptProvided"]
      525 SETTABLEKS                       R19 R18 K52 ["failureReason"]
      527 RETURN                           R18 1
      528 GETTABLEKS                       R18 R0 K61 ["selectedRigRef"]
      530 GETTABLEKS                       R19 R0 K62 ["instance_path"]
      532 JUMPIFEQKNIL                     R19 ; [+16]
      534 FASTCALL1                        TYPEOF R19 ; [+3]
      535 MOVE                             R23 R19
      536 GETIMPORT                        R22 K1 [typeof]
      538 CALL                             R22 1 1
      539 JUMPIFEQKS                       R22 K13 ["string"] ; [+2]
      541 LOADB                            R21 0 +1
      542 LOADB                            R21 1
      543 FASTCALL2K                       ASSERT R21 K63 ; [+4]
      545 LOADK                            R22 K63 ["instance_path must be a string"]
      546 GETIMPORT                        R20 K5 [assert]
      548 CALL                             R20 2 0
      549 GETUPVAL                         R21 1
      550 GETTABLEKS                       R21 R21 K64 ["FFlagAssistantAnimationGenExternalHeadless"]
      552 AND                              R20 R21 R3
      553 LOADNIL                          R21
      554 GETUPVAL                         R22 0
      555 GETTABLEKS                       R22 R22 K10 ["isEditMode"]
      557 MOVE                             R23 R4
      558 CALL                             R22 1 1
      559 JUMPIF                           R22 ; [+1]
      560 JUMPIFNOT                        R20 ; [+2]
      561 LOADNIL                          R18
      562 JUMP                             ; [+34]
      563 JUMPIFNOTEQKNIL                  R18 ; [+20]
      565 JUMPIFEQKNIL                     R19 ; [+18]
      567 JUMPIFEQKS                       R19 K15 [""] ; [+16]
      569 GETUPVAL                         R22 9
      570 GETUPVAL                         R23 10
      571 GETTABLEKS                       R23 R23 K65 ["environment"]
      573 MOVE                             R24 R19
      574 CALL                             R22 2 1
      575 MOVE                             R18 R22
      576 GETUPVAL                         R22 1
      577 GETTABLEKS                       R22 R22 K66 ["FFlagAssistantAnimationGenMissingRigFallback"]
      579 JUMPIFNOT                        R22 ; [+17]
      580 JUMPIFNOTEQKNIL                  R18 ; [+16]
      582 MOVE                             R21 R19
      583 JUMP                             ; [+13]
      584 JUMPIFNOTEQKNIL                  R18 ; [+12]
      586 GETTABLEKS                       R22 R0 K21 ["isFromFormUI"]
      588 JUMPIF                           R22 ; [+8]
      589 GETUPVAL                         R22 8
      590 GETTABLEKS                       R22 R22 K67 ["getSelectedRigRef"]
      592 MOVE                             R24 R15
      593 NAMECALL                         R22 R22 K59 ["InvokeAsync"]
      595 CALL                             R22 2 1
      596 MOVE                             R18 R22
      597 JUMPIFEQKNIL                     R13 ; [+4]
      599 GETTABLEKS                       R22 R13 K68 ["priorJobId"]
      601 JUMP                             ; [+4]
      602 MOVE                             R22 R16
      603 JUMPIFNOT                        R22 ; [+2]
      604 GETTABLEKS                       R22 R16 K69 ["contextId"]
      606 JUMPIFEQKNIL                     R13 ; [+4]
      608 GETTABLEKS                       R23 R13 K48 ["editSource"]
      610 JUMP                             ; [+4]
      611 MOVE                             R23 R16
      612 JUMPIFNOT                        R23 ; [+2]
      613 GETTABLEKS                       R23 R16 K48 ["editSource"]
      615 DUPTABLE                         R24 K83 [{"toolUseId", "generationScope", "prompt", "generationMode", "rigUniqueId", "duration", "inputAssetId", "priorJobId", "editSourceToolUseId", "editSource", "savedKeyframesContentId", "editSessionId", "armsReach", "legsReach", "blend", "commitUpscalePreview", "publishHeadless", "headless"}]
      616 SETTABLEKS                       R1 R24 K70 ["toolUseId"]
      618 SETTABLEKS                       R2 R24 K71 ["generationScope"]
      620 SETTABLEKS                       R5 R24 K72 ["prompt"]
      622 SETTABLEKS                       R4 R24 K73 ["generationMode"]
      624 MOVE                             R25 R18
      625 JUMPIFNOT                        R25 ; [+2]
      626 GETTABLEKS                       R25 R18 K84 ["uniqueId"]
      628 SETTABLEKS                       R25 R24 K74 ["rigUniqueId"]
      630 MOVE                             R25 R6
      631 JUMPIF                           R25 ; [+4]
      632 MOVE                             R25 R13
      633 JUMPIFNOT                        R25 ; [+2]
      634 GETTABLEKS                       R25 R13 K18 ["duration"]
      636 SETTABLEKS                       R25 R24 K18 ["duration"]
      638 SETTABLEKS                       R7 R24 K19 ["inputAssetId"]
      640 SETTABLEKS                       R22 R24 K68 ["priorJobId"]
      642 MOVE                             R25 R16
      643 JUMPIFNOT                        R25 ; [+2]
      644 GETTABLEKS                       R25 R16 K70 ["toolUseId"]
      646 SETTABLEKS                       R25 R24 K75 ["editSourceToolUseId"]
      648 SETTABLEKS                       R23 R24 K48 ["editSource"]
      650 MOVE                             R25 R13
      651 JUMPIFNOT                        R25 ; [+2]
      652 GETTABLEKS                       R25 R13 K76 ["savedKeyframesContentId"]
      654 SETTABLEKS                       R25 R24 K76 ["savedKeyframesContentId"]
      656 MOVE                             R25 R13
      657 JUMPIFNOT                        R25 ; [+2]
      658 GETTABLEKS                       R25 R13 K12 ["editSessionId"]
      660 SETTABLEKS                       R25 R24 K12 ["editSessionId"]
      662 SETTABLEKS                       R8 R24 K77 ["armsReach"]
      664 SETTABLEKS                       R9 R24 K78 ["legsReach"]
      666 SETTABLEKS                       R10 R24 K79 ["blend"]
      668 SETTABLEKS                       R11 R24 K80 ["commitUpscalePreview"]
      670 MOVE                             R25 R3
      671 JUMPIFNOT                        R25 ; [+3]
      672 GETUPVAL                         R25 1
      673 GETTABLEKS                       R25 R25 K85 ["FFlagAssistantAnimationGenEnablePublishForMCP"]
      675 SETTABLEKS                       R25 R24 K81 ["publishHeadless"]
      677 SETTABLEKS                       R20 R24 K82 ["headless"]
      679 GETUPVAL                         R25 8
      680 GETTABLEKS                       R25 R25 K86 ["generateAndSaveAnimation"]
      682 MOVE                             R27 R15
      683 MOVE                             R28 R24
      684 NAMECALL                         R25 R25 K59 ["InvokeAsync"]
      686 CALL                             R25 3 1
      687 GETTABLEKS                       R26 R25 K52 ["failureReason"]
      689 JUMPIFEQKNIL                     R26 ; [+11]
      691 DUPTABLE                         R26 K88 [{"failureReason", "telemetryDetails"}]
      692 GETTABLEKS                       R27 R25 K52 ["failureReason"]
      694 SETTABLEKS                       R27 R26 K52 ["failureReason"]
      696 GETTABLEKS                       R27 R25 K87 ["telemetryDetails"]
      698 SETTABLEKS                       R27 R26 K87 ["telemetryDetails"]
      700 RETURN                           R26 1
      701 GETTABLEKS                       R27 R25 K89 ["generationId"]
      703 JUMPIFEQKNIL                     R27 ; [+8]
      705 GETUPVAL                         R26 0
      706 GETTABLEKS                       R26 R26 K90 ["getLinkTag"]
      708 GETTABLEKS                       R27 R25 K89 ["generationId"]
      710 CALL                             R26 1 1
      711 JUMP                             ; [+1]
      712 LOADNIL                          R26
      713 MOVE                             R27 R23
      714 JUMPIF                           R27 ; [+12]
      715 JUMPIFNOT                        R17 ; [+6]
      716 GETUPVAL                         R27 0
      717 GETTABLEKS                       R27 R27 K7 ["GenerationModes"]
      719 GETTABLEKS                       R27 R27 K9 ["Upscale"]
      721 JUMP                             ; [+5]
      722 GETUPVAL                         R27 0
      723 GETTABLEKS                       R27 R27 K7 ["GenerationModes"]
      725 GETTABLEKS                       R27 R27 K8 ["New"]
      727 DUPTABLE                         R28 K99 [{"tag", "generationId", "generationName", "duration", "contextId", "editSource", "clipPath", "rigPath", "publishedAssetId", "publishError", "rigInsertFailed", "telemetryDetails", "missingRigPath"}]
      728 SETTABLEKS                       R26 R28 K91 ["tag"]
      730 GETTABLEKS                       R29 R25 K89 ["generationId"]
      732 SETTABLEKS                       R29 R28 K89 ["generationId"]
      734 GETTABLEKS                       R29 R25 K100 ["name"]
      736 SETTABLEKS                       R29 R28 K92 ["generationName"]
      738 GETTABLEKS                       R29 R25 K18 ["duration"]
      740 SETTABLEKS                       R29 R28 K18 ["duration"]
      742 GETTABLEKS                       R29 R25 K69 ["contextId"]
      744 SETTABLEKS                       R29 R28 K69 ["contextId"]
      746 SETTABLEKS                       R27 R28 K48 ["editSource"]
      748 GETTABLEKS                       R29 R25 K93 ["clipPath"]
      750 SETTABLEKS                       R29 R28 K93 ["clipPath"]
      752 GETTABLEKS                       R29 R25 K94 ["rigPath"]
      754 SETTABLEKS                       R29 R28 K94 ["rigPath"]
      756 GETTABLEKS                       R29 R25 K95 ["publishedAssetId"]
      758 SETTABLEKS                       R29 R28 K95 ["publishedAssetId"]
      760 GETTABLEKS                       R29 R25 K96 ["publishError"]
      762 SETTABLEKS                       R29 R28 K96 ["publishError"]
      764 GETTABLEKS                       R29 R25 K97 ["rigInsertFailed"]
      766 SETTABLEKS                       R29 R28 K97 ["rigInsertFailed"]
      768 GETTABLEKS                       R29 R25 K87 ["telemetryDetails"]
      770 SETTABLEKS                       R29 R28 K87 ["telemetryDetails"]
      772 SETTABLEKS                       R21 R28 K98 ["missingRigPath"]
      774 RETURN                           R28 1

PROTO_4:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 1
        9 SETUPVAL                         R1 0
       10 RETURN                           R0 1

PROTO_5:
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
       19 LOADK                            R6 K5 ["AnimationGenTool handler requires meta.toolId"]
       20 GETIMPORT                        R4 K7 [assert]
       22 CALL                             R4 2 0
       23 JUMPIFNOT                        R1 ; [+24]
       24 GETTABLEKS                       R5 R1 K8 ["sessionId"]
       26 JUMPIFNOT                        R5 ; [+21]
       27 GETTABLEKS                       R5 R1 K8 ["sessionId"]
       29 JUMPIFEQKS                       R5 K4 [""] ; [+18]
       31 GETTABLEKS                       R5 R1 K9 ["threadId"]
       33 JUMPIFNOT                        R5 ; [+14]
       34 GETTABLEKS                       R5 R1 K9 ["threadId"]
       36 JUMPIFEQKS                       R5 K4 [""] ; [+11]
       38 DUPTABLE                         R4 K10 [{"sessionId", "threadId"}]
       39 GETTABLEKS                       R5 R1 K8 ["sessionId"]
       41 SETTABLEKS                       R5 R4 K8 ["sessionId"]
       43 GETTABLEKS                       R5 R1 K9 ["threadId"]
       45 SETTABLEKS                       R5 R4 K9 ["threadId"]
       47 JUMP                             ; [+1]
       48 LOADNIL                          R4
       49 LOADB                            R5 0
       50 JUMPIFEQKNIL                     R1 ; [+7]
       52 GETTABLEKS                       R6 R1 K11 ["isThirdPartyRequest"]
       54 JUMPIFEQKB                       R6 TRUE ; [+2]
       56 LOADB                            R5 0 +1
       57 LOADB                            R5 1
       58 GETIMPORT                        R6 K14 [os.clock]
       60 CALL                             R6 0 1
       61 LOADNIL                          R7
       62 GETUPVAL                         R9 0
       63 GETTABLEKS                       R9 R9 K15 ["runWithProgressLoop"]
       65 NEWCLOSURE                       R10 P0
       66 CAPTURE                          REF R7
       67 GETTABLEKS                       R11 R2 K16 ["sendProgress"]
       69 GETUPVAL                         R12 1
       70 MOVE                             R13 R0
       71 MOVE                             R14 R3
       72 MOVE                             R15 R4
       73 MOVE                             R16 R5
       74 FASTPCALL                        xpcall 8 ; [+2]
       75 GETIMPORT                        R8 K18 [xpcall]
       77 CALL                             R8 8 2
       78 GETUPVAL                         R10 2
       79 GETTABLEKS                       R10 R10 K19 ["environment"]
       81 GETTABLEKS                       R10 R10 K20 ["EventLogger"]
       83 GETTABLEKS                       R11 R0 K21 ["isFromFormUI"]
       85 JUMPIFNOT                        R11 ; [+11]
       86 GETTABLEKS                       R12 R0 K22 ["generationMode"]
       88 GETUPVAL                         R13 3
       89 GETTABLEKS                       R13 R13 K23 ["GenerationModes"]
       91 GETTABLEKS                       R13 R13 K24 ["Upscale"]
       93 JUMPIFEQ                         R12 R13 ; [+2]
       95 LOADB                            R11 0 +1
       96 LOADB                            R11 1
       97 JUMPIF                           R11 ; [+43]
       98 GETUPVAL                         R12 4
       99 GETTABLEKS                       R12 R12 K25 ["logGenerationCompleted"]
      101 MOVE                             R13 R10
      102 DUPTABLE                         R14 K33 [{"requestId", "toolArguments", "meta", "result", "errorMessage", "cancelled", "durationMilliseconds"}]
      103 SETTABLEKS                       R3 R14 K26 ["requestId"]
      105 SETTABLEKS                       R0 R14 K27 ["toolArguments"]
      107 SETTABLEKS                       R1 R14 K28 ["meta"]
      109 JUMPIFNOT                        R8 ; [+2]
      110 MOVE                             R15 R9
      111 JUMP                             ; [+1]
      112 DUPTABLE                         R15 K36 [{["failureReason"] = "Error"}]
      113 SETTABLEKS                       R15 R14 K29 ["result"]
      115 SETTABLEKS                       R7 R14 K30 ["errorMessage"]
      117 LOADB                            R15 0
      118 GETTABLEKS                       R16 R2 K37 ["signal"]
      120 JUMPIFEQKNIL                     R16 ; [+5]
      122 GETTABLEKS                       R15 R2 K37 ["signal"]
      124 GETTABLEKS                       R15 R15 K38 ["aborted"]
      126 SETTABLEKS                       R15 R14 K31 ["cancelled"]
      128 GETIMPORT                        R18 K14 [os.clock]
      130 CALL                             R18 0 1
      131 SUB                              R17 R18 R6
      132 MULK                             R16 R17 K39 [1000]
      133 FASTCALL1                        MATH_FLOOR R16 ; [+2]
      134 GETIMPORT                        R15 K42 [math.floor]
      136 CALL                             R15 1 1
      137 SETTABLEKS                       R15 R14 K32 ["durationMilliseconds"]
      139 CALL                             R12 2 0
      140 JUMP                             ; [+26]
      141 JUMPIFNOT                        R8 ; [+25]
      142 GETTABLEKS                       R12 R9 K34 ["failureReason"]
      144 JUMPIFNOTEQKNIL                  R12 ; [+22]
      146 GETUPVAL                         R12 4
      147 GETTABLEKS                       R12 R12 K43 ["logUpscaleSubmitted"]
      149 MOVE                             R13 R10
      150 MOVE                             R14 R3
      151 MOVE                             R15 R0
      152 GETTABLEKS                       R16 R9 K44 ["generationId"]
      154 GETTABLEKS                       R17 R9 K45 ["contextId"]
      156 GETTABLEKS                       R19 R9 K46 ["telemetryDetails"]
      158 JUMPIFEQKNIL                     R19 ; [+6]
      160 GETTABLEKS                       R18 R9 K46 ["telemetryDetails"]
      162 GETTABLEKS                       R18 R18 K47 ["clipGuid"]
      164 JUMP                             ; [+1]
      165 LOADNIL                          R18
      166 CALL                             R12 6 0
      167 JUMPIF                           R8 ; [+5]
      168 GETIMPORT                        R12 K49 [error]
      170 MOVE                             R13 R9
      171 LOADN                            R14 0
      172 CALL                             R12 2 0
      173 GETTABLEKS                       R13 R9 K34 ["failureReason"]
      175 JUMPIFEQKNIL                     R13 ; [+8]
      177 GETUPVAL                         R12 3
      178 GETTABLEKS                       R12 R12 K50 ["getFailureMessage"]
      180 GETTABLEKS                       R13 R9 K34 ["failureReason"]
      182 CALL                             R12 1 1
      183 JUMP                             ; [+1]
      184 LOADNIL                          R12
      185 JUMPIFNOTEQKNIL                  R12 ; [+2]
      187 LOADB                            R13 0 +1
      188 LOADB                            R13 1
      189 LOADNIL                          R14
      190 JUMPIFNOT                        R5 ; [+54]
      191 JUMPIFNOT                        R13 ; [+4]
      192 GETUPVAL                         R15 5
      193 GETTABLEKS                       R15 R15 K51 ["FFlagAssistantAnimationGenExternalHeadless"]
      195 JUMPIFNOT                        R15 ; [+49]
      196 GETUPVAL                         R15 0
      197 GETTABLEKS                       R15 R15 K52 ["toString"]
      199 DUPTABLE                         R16 K60 [{"status", "clipPath", "tag", "rigPath", "publishedAssetId", "publishError", "failureReason", "message"}]
      200 JUMPIFNOT                        R13 ; [+2]
      201 LOADK                            R17 K61 ["Animation generation failed"]
      202 JUMP                             ; [+1]
      203 LOADK                            R17 K62 ["Animation generated successfully"]
      204 SETTABLEKS                       R17 R16 K53 ["status"]
      206 GETTABLEKS                       R17 R9 K54 ["clipPath"]
      208 SETTABLEKS                       R17 R16 K54 ["clipPath"]
      210 GETTABLEKS                       R17 R9 K55 ["tag"]
      212 SETTABLEKS                       R17 R16 K55 ["tag"]
      214 GETTABLEKS                       R17 R9 K56 ["rigPath"]
      216 SETTABLEKS                       R17 R16 K56 ["rigPath"]
      218 GETTABLEKS                       R18 R9 K57 ["publishedAssetId"]
      220 JUMPIFEQKNIL                     R18 ; [+8]
      222 LOADK                            R17 K63 ["rbxassetid://%*"]
      223 GETTABLEKS                       R19 R9 K57 ["publishedAssetId"]
      225 NAMECALL                         R17 R17 K64 ["format"]
      227 CALL                             R17 2 1
      228 JUMP                             ; [+1]
      229 LOADNIL                          R17
      230 SETTABLEKS                       R17 R16 K57 ["publishedAssetId"]
      232 GETTABLEKS                       R17 R9 K58 ["publishError"]
      234 SETTABLEKS                       R17 R16 K58 ["publishError"]
      236 GETTABLEKS                       R17 R9 K34 ["failureReason"]
      238 SETTABLEKS                       R17 R16 K34 ["failureReason"]
      240 SETTABLEKS                       R12 R16 K59 ["message"]
      242 CALL                             R15 1 1
      243 MOVE                             R14 R15
      244 JUMP                             ; [+10]
      245 GETUPVAL                         R15 5
      246 GETTABLEKS                       R15 R15 K65 ["FFlagAssistantAnimationGenRigInsertFallback"]
      248 JUMPIFNOT                        R15 ; [+5]
      249 GETTABLEKS                       R15 R9 K66 ["rigInsertFailed"]
      251 JUMPIFNOT                        R15 ; [+2]
      252 LOADK                            R14 K67 ["Animation generated successfully, but a default rig couldn't be inserted to preview it. Tell the user to select a rig in the Workspace to view the animation."]
      253 JUMP                             ; [+1]
      254 ORK                              R14 R12 K62 ["Animation generated successfully"]
      255 DUPTABLE                         R15 K71 [{"tag", "generationId", "generationName", "duration", "contextId", "editSource", "failureReason"}]
      256 GETTABLEKS                       R16 R9 K55 ["tag"]
      258 SETTABLEKS                       R16 R15 K55 ["tag"]
      260 GETTABLEKS                       R16 R9 K44 ["generationId"]
      262 SETTABLEKS                       R16 R15 K44 ["generationId"]
      264 GETTABLEKS                       R16 R9 K68 ["generationName"]
      266 SETTABLEKS                       R16 R15 K68 ["generationName"]
      268 GETTABLEKS                       R16 R9 K69 ["duration"]
      270 SETTABLEKS                       R16 R15 K69 ["duration"]
      272 GETTABLEKS                       R16 R9 K45 ["contextId"]
      274 SETTABLEKS                       R16 R15 K45 ["contextId"]
      276 GETTABLEKS                       R16 R9 K70 ["editSource"]
      278 SETTABLEKS                       R16 R15 K70 ["editSource"]
      280 GETTABLEKS                       R16 R9 K34 ["failureReason"]
      282 SETTABLEKS                       R16 R15 K34 ["failureReason"]
      284 GETUPVAL                         R16 6
      285 CALL                             R16 0 1
      286 MOVE                             R18 R14
      287 NAMECALL                         R16 R16 K72 ["addText"]
      289 CALL                             R16 2 1
      290 GETUPVAL                         R17 5
      291 GETTABLEKS                       R17 R17 K73 ["FFlagAssistantAnimationGenMissingRigFallback"]
      293 JUMPIFNOT                        R17 ; [+13]
      294 GETTABLEKS                       R17 R9 K74 ["missingRigPath"]
      296 JUMPIFEQKNIL                     R17 ; [+10]
      298 LOADK                            R19 K75 ["instance_path \"%*\" does not exist, so a default R15 rig was inserted to play the animation on."]
      299 GETTABLEKS                       R21 R9 K74 ["missingRigPath"]
      301 NAMECALL                         R19 R19 K64 ["format"]
      303 CALL                             R19 2 1
      304 NAMECALL                         R17 R16 K72 ["addText"]
      306 CALL                             R17 2 0
      307 MOVE                             R19 R15
      308 NAMECALL                         R17 R16 K76 ["setStructuredContent"]
      310 CALL                             R17 2 1
      311 NAMECALL                         R17 R17 K77 ["build"]
      313 CALL                             R17 1 -1
      314 CLOSEUPVALS                      R7
      315 RETURN                           R17 -1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+2]
        2 LOADK                            R1 K0 [""]
        3 RETURN                           R1 1
        4 MOVE                             R1 R0
        5 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["parseSlashCommandArgs"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 LOADK                            R5 K2 ["%s*%S+=%S+"]
        6 LOADK                            R6 K1 [""]
        7 NAMECALL                         R3 R0 K3 ["gsub"]
        9 CALL                             R3 3 1
       10 LOADK                            R5 K4 ["^%s*(.-)%s*$"]
       11 NAMECALL                         R3 R3 K5 ["match"]
       13 CALL                             R3 2 1
       14 ORK                              R2 R3 K1 [""]
       15 GETTABLEKS                       R3 R1 K6 ["inputAssetId"]
       17 JUMPIFEQKNIL                     R3 ; [+14]
       19 JUMPIFEQKS                       R3 K1 [""] ; [+12]
       21 DUPTABLE                         R4 K10 [{["generationMode"], ["inputAssetId"], ["isFromFormUI"] = True}]
       22 GETUPVAL                         R5 1
       23 GETTABLEKS                       R5 R5 K11 ["GenerationModes"]
       25 GETTABLEKS                       R5 R5 K12 ["Upscale"]
       27 SETTABLEKS                       R5 R4 K7 ["generationMode"]
       29 SETTABLEKS                       R3 R4 K6 ["inputAssetId"]
       31 RETURN                           R4 1
       32 DUPTABLE                         R4 K15 [{["generationMode"], ["textPrompt"], ["duration"], ["isFromFormUI"] = True}]
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K11 ["GenerationModes"]
       36 GETTABLEKS                       R5 R5 K16 ["New"]
       38 SETTABLEKS                       R5 R4 K7 ["generationMode"]
       40 SETTABLEKS                       R2 R4 K13 ["textPrompt"]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K17 ["getOptionalNumber"]
       45 GETTABLEKS                       R6 R1 K14 ["duration"]
       47 CALL                             R5 1 1
       48 SETTABLEKS                       R5 R4 K14 ["duration"]
       50 RETURN                           R4 1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["discardEditAnimationPreview"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["FOCUSED"]
        6 GETUPVAL                         R3 2
        7 NAMECALL                         R0 R0 K2 ["Fire"]
        9 CALL                             R0 3 0
       10 RETURN                           R0 0

PROTO_9:
        0 DUPTABLE                         R0 K2 [{"sourceToolUseId", "editSessionId"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["sourceToolUseId"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["editSessionId"]
        7 NEWCLOSURE                       R2 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R0
       11 FASTPCALL                        pcall 1 ; [+2]
       12 GETIMPORT                        R1 K4 [pcall]
       14 CALL                             R1 1 0
       15 GETUPVAL                         R1 4
       16 GETTABLEKS                       R1 R1 K5 ["clearPendingEditIfOwnedBy"]
       18 GETUPVAL                         R2 1
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
        3 JUMPIFNOT                        R1 ; [+4]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["revokeConsent"]
        7 CALL                             R1 0 0
        8 GETUPVAL                         R1 2
        9 GETTABLEKS                       R1 R1 K2 ["takeShowPanelRequest"]
       11 CALL                             R1 0 1
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K3 ["getPendingEdit"]
       15 CALL                             R2 0 1
       16 LOADNIL                          R3
       17 JUMPIFNOT                        R1 ; [+48]
       18 JUMPIFEQKNIL                     R2 ; [+47]
       20 GETTABLEKS                       R5 R2 K4 ["editSource"]
       22 GETUPVAL                         R6 3
       23 GETTABLEKS                       R6 R6 K5 ["GenerationModes"]
       25 GETTABLEKS                       R6 R6 K6 ["Upscale"]
       27 JUMPIFNOTEQ                      R5 R6 ; [+7]
       29 GETUPVAL                         R4 3
       30 GETTABLEKS                       R4 R4 K5 ["GenerationModes"]
       32 GETTABLEKS                       R4 R4 K7 ["EditUpscale"]
       34 JUMP                             ; [+5]
       35 GETUPVAL                         R4 3
       36 GETTABLEKS                       R4 R4 K5 ["GenerationModes"]
       38 GETTABLEKS                       R4 R4 K8 ["EditNew"]
       40 SETUPVAL                         R4 4
       41 GETUPVAL                         R6 0
       42 GETTABLEKS                       R6 R6 K9 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
       44 JUMPIFNOT                        R6 ; [+2]
       45 LOADK                            R5 K10 [""]
       46 JUMP                             ; [+1]
       47 GETUPVAL                         R5 6
       48 SETUPVAL                         R5 5
       49 GETUPVAL                         R5 8
       50 SETUPVAL                         R5 7
       51 GETUPVAL                         R5 9
       52 DUPTABLE                         R6 K15 [{"generationMode", "textPrompt", "duration", "source"}]
       53 SETTABLEKS                       R4 R6 K11 ["generationMode"]
       55 GETUPVAL                         R7 5
       56 SETTABLEKS                       R7 R6 K12 ["textPrompt"]
       58 GETUPVAL                         R7 7
       59 SETTABLEKS                       R7 R6 K13 ["duration"]
       61 SETTABLEKS                       R2 R6 K14 ["source"]
       63 CALL                             R5 1 1
       64 MOVE                             R3 R5
       65 JUMP                             ; [+79]
       66 GETUPVAL                         R4 2
       67 GETTABLEKS                       R4 R4 K16 ["clearPendingEdit"]
       69 CALL                             R4 0 0
       70 LOADNIL                          R4
       71 GETUPVAL                         R5 10
       72 GETTABLEKS                       R5 R5 K17 ["resolveTargetAsync"]
       74 GETUPVAL                         R6 11
       75 CALL                             R5 1 1
       76 SETUPVAL                         R5 12
       77 GETUPVAL                         R6 13
       78 GETTABLEKS                       R6 R6 K18 ["getSelectedRigRef"]
       80 MOVE                             R8 R5
       81 NAMECALL                         R6 R6 K19 ["InvokeAsync"]
       83 CALL                             R6 2 1
       84 MOVE                             R4 R6
       85 GETUPVAL                         R6 9
       86 DUPTABLE                         R7 K22 [{"generationMode", "textPrompt", "duration", "inputAssetId", "selectedRigRef"}]
       87 GETUPVAL                         R9 14
       88 GETTABLEKS                       R9 R9 K11 ["generationMode"]
       90 GETUPVAL                         R10 3
       91 GETTABLEKS                       R10 R10 K5 ["GenerationModes"]
       93 GETTABLEKS                       R10 R10 K23 ["New"]
       95 JUMPIFNOTEQ                      R9 R10 ; [+13]
       97 GETUPVAL                         R9 6
       98 JUMPIFNOTEQKS                    R9 K10 [""] ; [+4]
      100 GETUPVAL                         R9 8
      101 JUMPIFEQKNIL                     R9 ; [+7]
      103 GETUPVAL                         R8 3
      104 GETTABLEKS                       R8 R8 K5 ["GenerationModes"]
      106 GETTABLEKS                       R8 R8 K23 ["New"]
      108 JUMP                             ; [+5]
      109 GETUPVAL                         R8 3
      110 GETTABLEKS                       R8 R8 K5 ["GenerationModes"]
      112 GETTABLEKS                       R8 R8 K6 ["Upscale"]
      114 SETTABLEKS                       R8 R7 K11 ["generationMode"]
      116 GETUPVAL                         R8 6
      117 SETTABLEKS                       R8 R7 K12 ["textPrompt"]
      119 GETUPVAL                         R8 8
      120 SETTABLEKS                       R8 R7 K13 ["duration"]
      122 GETUPVAL                         R8 15
      123 SETTABLEKS                       R8 R7 K20 ["inputAssetId"]
      125 JUMPIFNOT                        R4 ; [+14]
      126 DUPTABLE                         R8 K27 [{"uniqueId", "name", "className"}]
      127 GETTABLEKS                       R9 R4 K24 ["uniqueId"]
      129 SETTABLEKS                       R9 R8 K24 ["uniqueId"]
      131 GETTABLEKS                       R9 R4 K25 ["name"]
      133 SETTABLEKS                       R9 R8 K25 ["name"]
      135 GETTABLEKS                       R9 R4 K26 ["className"]
      137 SETTABLEKS                       R9 R8 K26 ["className"]
      139 JUMP                             ; [+1]
      140 LOADNIL                          R8
      141 SETTABLEKS                       R8 R7 K21 ["selectedRigRef"]
      143 CALL                             R6 1 1
      144 MOVE                             R3 R6
      145 DUPTABLE                         R4 K29 [{"name", "arguments"}]
      146 GETUPVAL                         R5 16
      147 GETTABLEKS                       R5 R5 K30 ["AskInput"]
      149 SETTABLEKS                       R5 R4 K25 ["name"]
      151 SETTABLEKS                       R3 R4 K28 ["arguments"]
      153 GETUPVAL                         R5 17
      154 RETURN                           R4 2

PROTO_11:
        0 LENGTH                           R2 R0
        1 GETTABLE                         R1 R0 R2
        2 MOVE                             R2 R1
        3 JUMPIFNOT                        R2 ; [+7]
        4 GETTABLEKS                       R2 R1 K0 ["toolResult"]
        6 JUMPIFNOT                        R2 ; [+4]
        7 GETTABLEKS                       R2 R1 K0 ["toolResult"]
        9 GETTABLEKS                       R2 R2 K1 ["structuredContent"]
       11 JUMPIFNOT                        R2 ; [+13]
       12 GETTABLEKS                       R3 R2 K2 ["dismissed"]
       14 JUMPIFNOT                        R3 ; [+10]
       15 GETUPVAL                         R3 0
       16 JUMPIFEQKNIL                     R3 ; [+8]
       18 GETUPVAL                         R3 1
       19 GETTABLEKS                       R3 R3 K3 ["clearPendingEditIfOwnedBy"]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K4 ["editSessionId"]
       24 CALL                             R3 1 0
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K5 ["readAskInputValues"]
       28 LENGTH                           R5 R0
       29 GETTABLE                         R4 R0 R5
       30 CALL                             R3 1 1
       31 GETUPVAL                         R4 0
       32 JUMPIFNOT                        R4 ; [+3]
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R4 R4 K4 ["editSessionId"]
       36 GETUPVAL                         R6 3
       37 GETTABLEKS                       R6 R6 K6 ["GenerationMode"]
       39 GETTABLE                         R5 R3 R6
       40 GETUPVAL                         R6 4
       41 LOADNIL                          R7
       42 JUMPIFEQKNIL                     R6 ; [+13]
       44 JUMPIFEQ                         R5 R6 ; [+2]
       46 LOADB                            R9 0 +1
       47 LOADB                            R9 1
       48 FASTCALL2K                       ASSERT R9 K7 ; [+4]
       50 LOADK                            R10 K7 ["The edit mode must match the source animation"]
       51 GETIMPORT                        R8 K9 [assert]
       53 CALL                             R8 2 0
       54 MOVE                             R7 R6
       55 JUMP                             ; [+24]
       56 LOADB                            R9 1
       57 GETUPVAL                         R10 5
       58 GETTABLEKS                       R10 R10 K10 ["GenerationModes"]
       60 GETTABLEKS                       R10 R10 K11 ["New"]
       62 JUMPIFEQ                         R5 R10 ; [+10]
       64 GETUPVAL                         R10 5
       65 GETTABLEKS                       R10 R10 K10 ["GenerationModes"]
       67 GETTABLEKS                       R10 R10 K12 ["Upscale"]
       69 JUMPIFEQ                         R5 R10 ; [+2]
       71 LOADB                            R9 0 +1
       72 LOADB                            R9 1
       73 FASTCALL2K                       ASSERT R9 K13 ; [+4]
       75 LOADK                            R10 K13 ["Expected a new or upscale generation mode"]
       76 GETIMPORT                        R8 K9 [assert]
       78 CALL                             R8 2 0
       79 MOVE                             R7 R5
       80 GETUPVAL                         R9 6
       81 GETTABLEKS                       R9 R9 K14 ["FFlagAssistantAnimationGenEditModeOnly"]
       83 JUMPIFNOT                        R9 ; [+6]
       84 GETUPVAL                         R8 7
       85 GETTABLEKS                       R8 R8 K15 ["Types"]
       87 GETTABLEKS                       R8 R8 K16 ["Edit"]
       89 JUMP                             ; [+1]
       90 LOADNIL                          R8
       91 LOADNIL                          R9
       92 GETUPVAL                         R10 5
       93 GETTABLEKS                       R10 R10 K10 ["GenerationModes"]
       95 GETTABLEKS                       R10 R10 K11 ["New"]
       97 JUMPIFNOTEQ                      R7 R10 ; [+36]
       99 DUPTABLE                         R10 K25 [{["generationMode"], ["textPrompt"], ["duration"], ["selectedRigRef"], ["isFromFormUI"] = True, ["targetId"], ["datamodel_type"]}]
      100 GETUPVAL                         R11 5
      101 GETTABLEKS                       R11 R11 K10 ["GenerationModes"]
      103 GETTABLEKS                       R11 R11 K11 ["New"]
      105 SETTABLEKS                       R11 R10 K17 ["generationMode"]
      107 GETUPVAL                         R12 3
      108 GETTABLEKS                       R12 R12 K26 ["TextPrompt"]
      110 GETTABLE                         R11 R3 R12
      111 JUMPIF                           R11 ; [+1]
      112 GETUPVAL                         R11 8
      113 SETTABLEKS                       R11 R10 K18 ["textPrompt"]
      115 GETUPVAL                         R12 3
      116 GETTABLEKS                       R12 R12 K27 ["Duration"]
      118 GETTABLE                         R11 R3 R12
      119 SETTABLEKS                       R11 R10 K19 ["duration"]
      121 GETUPVAL                         R12 3
      122 GETTABLEKS                       R12 R12 K28 ["SelectedRigRef"]
      124 GETTABLE                         R11 R3 R12
      125 SETTABLEKS                       R11 R10 K20 ["selectedRigRef"]
      127 GETUPVAL                         R11 9
      128 SETTABLEKS                       R11 R10 K23 ["targetId"]
      130 SETTABLEKS                       R8 R10 K24 ["datamodel_type"]
      132 MOVE                             R9 R10
      133 JUMP                             ; [+181]
      134 GETUPVAL                         R10 5
      135 GETTABLEKS                       R10 R10 K10 ["GenerationModes"]
      137 GETTABLEKS                       R10 R10 K12 ["Upscale"]
      139 JUMPIFNOTEQ                      R7 R10 ; [+111]
      141 GETUPVAL                         R11 3
      142 GETTABLEKS                       R11 R11 K29 ["InputAssetId"]
      144 GETTABLE                         R10 R3 R11
      145 JUMPIF                           R10 ; [+1]
      146 GETUPVAL                         R10 10
      147 LOADB                            R12 0
      148 FASTCALL1                        TYPEOF R10 ; [+3]
      149 MOVE                             R14 R10
      150 GETIMPORT                        R13 K31 [typeof]
      152 CALL                             R13 1 1
      153 JUMPIFNOTEQKS                    R13 K32 ["string"] ; [+5]
      155 JUMPIFNOTEQKS                    R10 K33 [""] ; [+2]
      157 LOADB                            R12 0 +1
      158 LOADB                            R12 1
      159 FASTCALL2K                       ASSERT R12 K34 ; [+4]
      161 LOADK                            R13 K34 ["inputAssetId is required for upscale generation"]
      162 GETIMPORT                        R11 K9 [assert]
      164 CALL                             R11 2 0
      165 GETUPVAL                         R11 6
      166 GETTABLEKS                       R11 R11 K35 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
      168 JUMPIFNOT                        R11 ; [+5]
      169 GETUPVAL                         R11 11
      170 GETTABLEKS                       R11 R11 K36 ["grantConsent"]
      172 MOVE                             R12 R10
      173 CALL                             R11 1 0
      174 DUPTABLE                         R11 K43 [{["generationMode"], ["inputAssetId"], ["armsBendingPercent"], ["legsBendingPercent"], ["blendWithR6Percent"], ["upperBlendWithR6Percent"], ["lowerBlendWithR6Percent"], ["selectedRigRef"], ["isFromFormUI"] = True, ["targetId"], ["datamodel_type"]}]
      175 GETUPVAL                         R12 5
      176 GETTABLEKS                       R12 R12 K10 ["GenerationModes"]
      178 GETTABLEKS                       R12 R12 K12 ["Upscale"]
      180 SETTABLEKS                       R12 R11 K17 ["generationMode"]
      182 SETTABLEKS                       R10 R11 K37 ["inputAssetId"]
      184 GETUPVAL                         R15 3
      185 GETTABLEKS                       R15 R15 K44 ["ArmsReach"]
      187 GETTABLE                         R14 R3 R15
      188 FASTCALL1                        TYPEOF R14 ; [+2]
      189 GETIMPORT                        R13 K31 [typeof]
      191 CALL                             R13 1 1
      192 JUMPIFNOTEQKS                    R13 K45 ["number"] ; [+6]
      194 GETUPVAL                         R13 3
      195 GETTABLEKS                       R13 R13 K44 ["ArmsReach"]
      197 GETTABLE                         R12 R3 R13
      198 JUMP                             ; [+1]
      199 LOADNIL                          R12
      200 SETTABLEKS                       R12 R11 K38 ["armsBendingPercent"]
      202 GETUPVAL                         R15 3
      203 GETTABLEKS                       R15 R15 K46 ["LegsReach"]
      205 GETTABLE                         R14 R3 R15
      206 FASTCALL1                        TYPEOF R14 ; [+2]
      207 GETIMPORT                        R13 K31 [typeof]
      209 CALL                             R13 1 1
      210 JUMPIFNOTEQKS                    R13 K45 ["number"] ; [+6]
      212 GETUPVAL                         R13 3
      213 GETTABLEKS                       R13 R13 K46 ["LegsReach"]
      215 GETTABLE                         R12 R3 R13
      216 JUMP                             ; [+1]
      217 LOADNIL                          R12
      218 SETTABLEKS                       R12 R11 K39 ["legsBendingPercent"]
      220 GETUPVAL                         R13 3
      221 GETTABLEKS                       R13 R13 K47 ["R6Blend"]
      223 GETTABLE                         R12 R3 R13
      224 SETTABLEKS                       R12 R11 K40 ["blendWithR6Percent"]
      226 GETUPVAL                         R13 3
      227 GETTABLEKS                       R13 R13 K48 ["UpperBodyBlend"]
      229 GETTABLE                         R12 R3 R13
      230 SETTABLEKS                       R12 R11 K41 ["upperBlendWithR6Percent"]
      232 GETUPVAL                         R13 3
      233 GETTABLEKS                       R13 R13 K49 ["LowerBodyBlend"]
      235 GETTABLE                         R12 R3 R13
      236 SETTABLEKS                       R12 R11 K42 ["lowerBlendWithR6Percent"]
      238 GETUPVAL                         R13 3
      239 GETTABLEKS                       R13 R13 K28 ["SelectedRigRef"]
      241 GETTABLE                         R12 R3 R13
      242 SETTABLEKS                       R12 R11 K20 ["selectedRigRef"]
      244 GETUPVAL                         R12 9
      245 SETTABLEKS                       R12 R11 K23 ["targetId"]
      247 SETTABLEKS                       R8 R11 K24 ["datamodel_type"]
      249 MOVE                             R9 R11
      250 JUMP                             ; [+64]
      251 GETUPVAL                         R10 5
      252 GETTABLEKS                       R10 R10 K10 ["GenerationModes"]
      254 GETTABLEKS                       R10 R10 K50 ["EditNew"]
      256 JUMPIFNOTEQ                      R7 R10 ; [+34]
      258 DUPTABLE                         R10 K52 [{["generationMode"], ["textPrompt"], ["duration"], ["selectedRigRef"] = , ["editSessionId"], ["isFromFormUI"] = True, ["targetId"], ["datamodel_type"]}]
      259 GETUPVAL                         R11 5
      260 GETTABLEKS                       R11 R11 K10 ["GenerationModes"]
      262 GETTABLEKS                       R11 R11 K50 ["EditNew"]
      264 SETTABLEKS                       R11 R10 K17 ["generationMode"]
      266 GETUPVAL                         R12 3
      267 GETTABLEKS                       R12 R12 K53 ["EditTextPrompt"]
      269 GETTABLE                         R11 R3 R12
      270 JUMPIF                           R11 ; [+1]
      271 GETUPVAL                         R11 12
      272 SETTABLEKS                       R11 R10 K18 ["textPrompt"]
      274 GETUPVAL                         R12 3
      275 GETTABLEKS                       R12 R12 K54 ["EditDuration"]
      277 GETTABLE                         R11 R3 R12
      278 JUMPIF                           R11 ; [+1]
      279 GETUPVAL                         R11 13
      280 SETTABLEKS                       R11 R10 K19 ["duration"]
      282 SETTABLEKS                       R4 R10 K4 ["editSessionId"]
      284 GETUPVAL                         R11 9
      285 SETTABLEKS                       R11 R10 K23 ["targetId"]
      287 SETTABLEKS                       R8 R10 K24 ["datamodel_type"]
      289 MOVE                             R9 R10
      290 JUMP                             ; [+24]
      291 DUPTABLE                         R10 K55 [{["generationMode"], ["duration"], ["selectedRigRef"] = , ["editSessionId"], ["isFromFormUI"] = True, ["targetId"], ["datamodel_type"]}]
      292 GETUPVAL                         R11 5
      293 GETTABLEKS                       R11 R11 K10 ["GenerationModes"]
      295 GETTABLEKS                       R11 R11 K56 ["EditUpscale"]
      297 SETTABLEKS                       R11 R10 K17 ["generationMode"]
      299 GETUPVAL                         R12 3
      300 GETTABLEKS                       R12 R12 K54 ["EditDuration"]
      302 GETTABLE                         R11 R3 R12
      303 JUMPIF                           R11 ; [+1]
      304 GETUPVAL                         R11 13
      305 SETTABLEKS                       R11 R10 K19 ["duration"]
      307 SETTABLEKS                       R4 R10 K4 ["editSessionId"]
      309 GETUPVAL                         R11 9
      310 SETTABLEKS                       R11 R10 K23 ["targetId"]
      312 SETTABLEKS                       R8 R10 K24 ["datamodel_type"]
      314 MOVE                             R9 R10
      315 DUPTABLE                         R10 K59 [{"name", "arguments"}]
      316 GETUPVAL                         R11 14
      317 GETTABLEKS                       R11 R11 K60 ["AnimationGen"]
      319 SETTABLEKS                       R11 R10 K57 ["name"]
      321 SETTABLEKS                       R9 R10 K58 ["arguments"]
      323 RETURN                           R10 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 LOADK                            R2 K0 [""]
        4 LOADK                            R3 K0 [""]
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 GETTABLEKS                       R8 R1 K1 ["generationMode"]
       11 GETUPVAL                         R9 1
       12 GETTABLEKS                       R9 R9 K2 ["GenerationModes"]
       14 GETTABLEKS                       R9 R9 K3 ["New"]
       16 JUMPIFNOTEQ                      R8 R9 ; [+6]
       18 GETTABLEKS                       R2 R1 K4 ["textPrompt"]
       20 GETTABLEKS                       R4 R1 K5 ["duration"]
       22 JUMP                             ; [+11]
       23 GETTABLEKS                       R8 R1 K1 ["generationMode"]
       25 GETUPVAL                         R9 1
       26 GETTABLEKS                       R9 R9 K2 ["GenerationModes"]
       28 GETTABLEKS                       R9 R9 K6 ["Upscale"]
       30 JUMPIFNOTEQ                      R8 R9 ; [+3]
       32 GETTABLEKS                       R6 R1 K7 ["inputAssetId"]
       34 GETUPVAL                         R8 2
       35 GETTABLEKS                       R8 R8 K8 ["getPendingEdit"]
       37 CALL                             R8 0 1
       38 LOADNIL                          R9
       39 JUMPIFEQKNIL                     R8 ; [+11]
       41 GETTABLEKS                       R10 R8 K9 ["savedKeyframesContentId"]
       43 GETTABLEKS                       R11 R8 K10 ["editSessionId"]
       45 NEWCLOSURE                       R9 P0
       46 CAPTURE                          VAL R10
       47 CAPTURE                          VAL R11
       48 CAPTURE                          UPVAL U3
       49 CAPTURE                          UPVAL U4
       50 CAPTURE                          UPVAL U2
       51 LOADNIL                          R10
       52 NEWCLOSURE                       R11 P1
       53 CAPTURE                          UPVAL U5
       54 CAPTURE                          UPVAL U6
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          UPVAL U1
       57 CAPTURE                          REF R10
       58 CAPTURE                          REF R3
       59 CAPTURE                          REF R2
       60 CAPTURE                          REF R5
       61 CAPTURE                          REF R4
       62 CAPTURE                          UPVAL U7
       63 CAPTURE                          UPVAL U8
       64 CAPTURE                          UPVAL U9
       65 CAPTURE                          REF R7
       66 CAPTURE                          UPVAL U3
       67 CAPTURE                          VAL R1
       68 CAPTURE                          REF R6
       69 CAPTURE                          UPVAL U10
       70 CAPTURE                          REF R9
       71 NEWCLOSURE                       R12 P2
       72 CAPTURE                          VAL R8
       73 CAPTURE                          UPVAL U2
       74 CAPTURE                          UPVAL U11
       75 CAPTURE                          UPVAL U12
       76 CAPTURE                          REF R10
       77 CAPTURE                          UPVAL U1
       78 CAPTURE                          UPVAL U5
       79 CAPTURE                          UPVAL U13
       80 CAPTURE                          REF R2
       81 CAPTURE                          REF R7
       82 CAPTURE                          REF R6
       83 CAPTURE                          UPVAL U6
       84 CAPTURE                          REF R3
       85 CAPTURE                          REF R5
       86 CAPTURE                          UPVAL U10
       87 NEWTABLE                         R13 0 2
       89 MOVE                             R14 R11
       90 MOVE                             R15 R12
       91 SETLIST                          R13 R14 2 [1]
       93 CLOSEUPVALS                      R2
       94 RETURN                           R13 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R3 K1 ["AnimationGen"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_14:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["environment"]
        3 GETTABLEKS                       R0 R0 K1 ["getStudioPlayState"]
        5 CALL                             R0 0 1
        6 JUMPIFNOT                        R0 ; [+2]
        7 LOADK                            R0 K2 ["Animation generation is only available in Edit mode."]
        8 RETURN                           R0 1
        9 LOADNIL                          R0
       10 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantAnimationGenSkipUpscaleSubmitConfirmation"]
        3 JUMPIFNOT                        R2 ; [+8]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["hasConsentForCommit"]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 1
        9 JUMPIFNOT                        R2 ; [+2]
       10 LOADNIL                          R2
       11 RETURN                           R2 1
       12 DUPTABLE                         R2 K4 [{["shouldConfirm"] = True}]
       13 RETURN                           R2 1

PROTO_16:
        0 GETTABLEKS                       R1 R0 K0 ["net"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["new"]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 1
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          UPVAL U1
        9 CAPTURE                          UPVAL U2
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U7
       15 CAPTURE                          VAL R1
       16 CAPTURE                          VAL R2
       17 CAPTURE                          UPVAL U8
       18 CAPTURE                          VAL R0
       19 NEWCLOSURE                       R4 P1
       20 CAPTURE                          UPVAL U9
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R0
       23 CAPTURE                          UPVAL U1
       24 CAPTURE                          UPVAL U10
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          UPVAL U11
       27 GETUPVAL                         R5 2
       28 GETTABLEKS                       R5 R5 K2 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
       30 GETUPVAL                         R6 2
       31 GETTABLEKS                       R6 R6 K3 ["FFlagAssistantAnimationGenSkillToolDescription"]
       33 JUMPIFNOT                        R6 ; [+9]
       34 GETUPVAL                         R7 12
       35 GETTABLEKS                       R7 R7 K4 ["get"]
       37 LOADK                            R8 K5 ["rbx-generate-animation"]
       38 CALL                             R7 1 1
       39 JUMPIFNOTEQKNIL                  R7 ; [+2]
       41 LOADB                            R6 0 +1
       42 LOADB                            R6 1
       43 NEWCLOSURE                       R7 P2
       44 CAPTURE                          VAL R6
       45 JUMPIFNOT                        R6 ; [+7]
       46 NEWTABLE                         R8 0 2
       48 LOADK                            R9 K6 ["Generates new animations from a prompt, or upscales an existing R6 animation to R15."]
       49 LOADK                            R10 K7 ["Read the rbx-generate-animation skill before calling this tool."]
       50 SETLIST                          R8 R9 2 [1]
       52 JUMP                             ; [+6]
       53 NEWTABLE                         R8 0 2
       55 LOADK                            R9 K8 ["Generates new R15+ animations from a prompt, or upscales an existing R6 animation to R15."]
       56 LOADK                            R10 K9 ["Use this tool whenever the user wants to create an animation, motion, or movement for a character."]
       57 SETLIST                          R8 R9 2 [1]
       59 JUMPIF                           R6 ; [+30]
       60 JUMPIFNOT                        R5 ; [+8]
       61 FASTCALL2K                       TABLE_INSERT R8 K10 ; [+5]
       63 MOVE                             R10 R8
       64 LOADK                            R11 K10 ["Pass a 'textPrompt' to create a new animation, or an 'inputAssetId' to upscale an existing R6 animation."]
       65 GETIMPORT                        R9 K13 [table.insert]
       67 CALL                             R9 2 0
       68 JUMP                             ; [+21]
       69 FASTCALL2K                       TABLE_INSERT R8 K14 ; [+5]
       71 MOVE                             R10 R8
       72 LOADK                            R11 K14 ["Set the required 'generationMode' parameter to 'new' with a 'textPrompt' to create a new animation, or to 'upscale' with an 'inputAssetId' to upscale an existing R6 animation."]
       73 GETIMPORT                        R9 K13 [table.insert]
       75 CALL                             R9 2 0
       76 FASTCALL2K                       TABLE_INSERT R8 K15 ; [+5]
       78 MOVE                             R10 R8
       79 LOADK                            R11 K15 ["Editing is only supported for animations created with 'new', and only after this tool has successfully generated one in the current chat thread:"]
       80 GETIMPORT                        R9 K13 [table.insert]
       82 CALL                             R9 2 0
       83 FASTCALL2K                       TABLE_INSERT R8 K16 ; [+5]
       85 MOVE                             R10 R8
       86 LOADK                            R11 K16 ["- 'editNew': edits an animation created with 'new'. Pass a 'textPrompt' describing the change."]
       87 GETIMPORT                        R9 K13 [table.insert]
       89 CALL                             R9 2 0
       90 GETUPVAL                         R10 2
       91 GETTABLEKS                       R10 R10 K17 ["FFlagAssistantAnimationGenExternalHeadless"]
       93 JUMPIFNOT                        R10 ; [+2]
       94 LOADK                            R9 K18 ["External MCP clients: don't pass this. The result isn't previewed on a rig, so the tool doesn't need one. Studio Assistant: full Studio path to the rig Model to animate, e.g. \"Workspace.Rig1\", preferably from inspect_instance. Only pass this if the user names a rig. If you omit it, the tool animates the selected rig if there is one. Otherwise the tool inserts a default R15 rig to play the animation on."]
       95 JUMP                             ; [+4]
       96 JUMPIFNOT                        R5 ; [+2]
       97 LOADK                            R9 K19 ["Full Studio path to the rig Model to animate, e.g. \"Workspace.Rig1\", preferably from inspect_instance. Only pass this if the user specifies a rig. Otherwise omit it, and the tool will use the rig selected in Studio, or insert a default rig if none is selected."]
       98 JUMP                             ; [+1]
       99 LOADK                            R9 K20 ["Full Studio path to the rig Model to animate for 'new' and 'upscale', e.g. \"Workspace.Rig1\", preferably from inspect_instance. Only pass this if the user specifies a rig. Otherwise omit it, and the tool will use the rig selected in Studio, or insert a default rig if none is selected. Edits will ignore this and reuse the rig the source animation is currently playing on."]
      100 GETUPVAL                         R10 13
      101 GETTABLEKS                       R10 R10 K21 ["define"]
      103 CALL                             R10 0 1
      104 GETUPVAL                         R12 14
      105 GETTABLEKS                       R12 R12 K22 ["AnimationGen"]
      107 NAMECALL                         R10 R10 K23 ["setName"]
      109 CALL                             R10 2 1
      110 GETIMPORT                        R12 K25 [table.concat]
      112 MOVE                             R13 R8
      113 LOADK                            R14 K26 ["\n"]
      114 CALL                             R12 2 -1
      115 NAMECALL                         R10 R10 K27 ["setDescription"]
      117 CALL                             R10 -1 1
      118 LOADK                            R12 K28 ["textPrompt"]
      119 DUPTABLE                         R13 K32 [{["type"] = "string", ["description"]}]
      120 GETUPVAL                         R16 2
      121 GETTABLEKS                       R16 R16 K33 ["FFlagAssistantAnimationGenForwardPromptVerbatim"]
      123 JUMPIFNOT                        R16 ; [+2]
      124 LOADK                            R15 K34 ["The animation description exactly as provided by the user. Do not paraphrase, summarize, or add detail."]
      125 JUMP                             ; [+1]
      126 LOADK                            R15 K35 ["The text prompt describing the animation to generate."]
      127 JUMPIFNOT                        R6 ; [+2]
      128 LOADK                            R14 K36 [""]
      129 JUMP                             ; [+1]
      130 MOVE                             R14 R15
      131 SETTABLEKS                       R14 R13 K31 ["description"]
      133 NAMECALL                         R10 R10 K37 ["addOptionalArgument"]
      135 CALL                             R10 3 1
      136 LOADK                            R12 K38 ["duration"]
      137 DUPTABLE                         R13 K40 [{["type"] = "number", ["description"]}]
      138 GETIMPORT                        R14 K42 [string.format]
      140 JUMPIFNOT                        R6 ; [+2]
      141 LOADK                            R15 K43 ["Length of the animation in seconds (%d to %d)."]
      142 JUMP                             ; [+1]
      143 LOADK                            R15 K44 ["Length of the animation in seconds (%d to %d). Only pass this if the user asks for a specific duration; otherwise the best duration is chosen automatically."]
      144 GETUPVAL                         R16 2
      145 GETTABLEKS                       R16 R16 K45 ["FIntAssistantAnimationGenPluginMinDurationSeconds"]
      147 GETUPVAL                         R17 2
      148 GETTABLEKS                       R17 R17 K46 ["FIntAssistantAnimationGenPluginMaxDurationSeconds"]
      150 CALL                             R14 3 1
      151 SETTABLEKS                       R14 R13 K31 ["description"]
      153 NAMECALL                         R10 R10 K37 ["addOptionalArgument"]
      155 CALL                             R10 3 1
      156 LOADK                            R12 K47 ["inputAssetId"]
      157 DUPTABLE                         R13 K32 [{["type"] = "string", ["description"]}]
      158 JUMPIFNOT                        R6 ; [+2]
      159 LOADK                            R14 K36 [""]
      160 JUMP                             ; [+1]
      161 LOADK                            R14 K48 ["Asset id of an existing R6 animation clip to upscale."]
      162 SETTABLEKS                       R14 R13 K31 ["description"]
      164 NAMECALL                         R10 R10 K37 ["addOptionalArgument"]
      166 CALL                             R10 3 1
      167 LOADK                            R12 K49 ["instance_path"]
      168 DUPTABLE                         R13 K32 [{["type"] = "string", ["description"]}]
      169 JUMPIFNOT                        R6 ; [+2]
      170 LOADK                            R14 K36 [""]
      171 JUMP                             ; [+1]
      172 MOVE                             R14 R9
      173 SETTABLEKS                       R14 R13 K31 ["description"]
      175 NAMECALL                         R10 R10 K37 ["addOptionalArgument"]
      177 CALL                             R10 3 1
      178 JUMPIF                           R5 ; [+26]
      179 NEWTABLE                         R11 0 3
      181 GETUPVAL                         R12 1
      182 GETTABLEKS                       R12 R12 K50 ["GenerationModes"]
      184 GETTABLEKS                       R12 R12 K51 ["New"]
      186 GETUPVAL                         R13 1
      187 GETTABLEKS                       R13 R13 K50 ["GenerationModes"]
      189 GETTABLEKS                       R13 R13 K52 ["Upscale"]
      191 GETUPVAL                         R14 1
      192 GETTABLEKS                       R14 R14 K50 ["GenerationModes"]
      194 GETTABLEKS                       R14 R14 K53 ["EditNew"]
      196 SETLIST                          R11 R12 3 [1]
      198 LOADK                            R14 K54 ["generationMode"]
      199 DUPTABLE                         R15 K57 [{["type"] = "string", ["enum"], ["description"] = "Whether to generate, upscale, or continue editing the most recent animation."}]
      200 SETTABLEKS                       R11 R15 K55 ["enum"]
      202 NAMECALL                         R12 R10 K58 ["addArgument"]
      204 CALL                             R12 3 0
      205 LOADK                            R13 K59 ["Animation Generation"]
      206 NAMECALL                         R11 R10 K60 ["setTitle"]
      208 CALL                             R11 2 1
      209 DUPTABLE                         R13 K67 [{["title"] = "Animation Generation", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = False}]
      210 NAMECALL                         R11 R11 K68 ["setAnnotations"]
      212 CALL                             R11 2 1
      213 MOVE                             R13 R4
      214 NAMECALL                         R11 R11 K69 ["setHandler"]
      216 CALL                             R11 2 1
      217 NAMECALL                         R11 R11 K70 ["build"]
      219 CALL                             R11 1 1
      220 DUPCLOSURE                       R12 K71 [PROTO_7]
      221 CAPTURE                          UPVAL U15
      222 CAPTURE                          UPVAL U1
      223 NEWCLOSURE                       R13 P4
      224 CAPTURE                          VAL R12
      225 CAPTURE                          UPVAL U1
      226 CAPTURE                          UPVAL U6
      227 CAPTURE                          VAL R2
      228 CAPTURE                          UPVAL U16
      229 CAPTURE                          UPVAL U2
      230 CAPTURE                          UPVAL U3
      231 CAPTURE                          UPVAL U17
      232 CAPTURE                          UPVAL U7
      233 CAPTURE                          VAL R1
      234 CAPTURE                          UPVAL U14
      235 CAPTURE                          UPVAL U18
      236 CAPTURE                          UPVAL U19
      237 CAPTURE                          UPVAL U20
      238 DUPTABLE                         R14 K77 [{["command"] = "generate_animation", ["getDescription"], ["runToolChain"], ["validateInput"]}]
      239 DUPCLOSURE                       R15 K78 [PROTO_13]
      240 CAPTURE                          UPVAL U21
      241 SETTABLEKS                       R15 R14 K74 ["getDescription"]
      243 SETTABLEKS                       R13 R14 K75 ["runToolChain"]
      245 GETUPVAL                         R16 2
      246 GETTABLEKS                       R16 R16 K79 ["FFlagAssistantAnimationGenEditModeOnly"]
      248 JUMPIFNOT                        R16 ; [+3]
      249 NEWCLOSURE                       R15 P6
      250 CAPTURE                          VAL R0
      251 JUMP                             ; [+1]
      252 LOADNIL                          R15
      253 SETTABLEKS                       R15 R14 K76 ["validateInput"]
      255 DUPCLOSURE                       R15 K80 [PROTO_15]
      256 CAPTURE                          UPVAL U2
      257 CAPTURE                          UPVAL U3
      258 DUPTABLE                         R16 K86 [{"availableDataModelTypes", "definition", "slashCommands", "getPreExecuteWarning", "toolCallOptions"}]
      259 GETUPVAL                         R18 2
      260 GETTABLEKS                       R18 R18 K79 ["FFlagAssistantAnimationGenEditModeOnly"]
      262 JUMPIFNOT                        R18 ; [+10]
      263 NEWTABLE                         R17 0 1
      265 GETUPVAL                         R18 20
      266 GETTABLEKS                       R18 R18 K87 ["Types"]
      268 GETTABLEKS                       R18 R18 K88 ["Edit"]
      270 SETLIST                          R17 R18 1 [1]
      272 JUMP                             ; [+1]
      273 LOADNIL                          R17
      274 SETTABLEKS                       R17 R16 K81 ["availableDataModelTypes"]
      276 SETTABLEKS                       R11 R16 K82 ["definition"]
      278 NEWTABLE                         R17 0 1
      280 MOVE                             R18 R14
      281 SETLIST                          R17 R18 1 [1]
      283 SETTABLEKS                       R17 R16 K83 ["slashCommands"]
      285 SETTABLEKS                       R15 R16 K84 ["getPreExecuteWarning"]
      287 DUPTABLE                         R17 K91 [{["resetTimeoutOnProgress"] = True}]
      288 SETTABLEKS                       R17 R16 K85 ["toolCallOptions"]
      290 RETURN                           R16 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["DMNetworking"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["ModelContextProtocol"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R0 K9 ["Remotes"]
       23 GETTABLEKS                       R5 R5 K10 ["AnimationGenRemotes"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R0 K11 ["Util"]
       30 GETTABLEKS                       R6 R6 K12 ["AnimationGen"]
       32 GETTABLEKS                       R6 R6 K13 ["AnimationGenTelemetry"]
       34 CALL                             R5 1 1
       35 GETIMPORT                        R6 K6 [require]
       37 GETTABLEKS                       R7 R0 K11 ["Util"]
       39 GETTABLEKS                       R7 R7 K12 ["AnimationGen"]
       41 GETTABLEKS                       R7 R7 K14 ["AnimationGenTypes"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K6 [require]
       46 GETTABLEKS                       R8 R0 K11 ["Util"]
       48 GETTABLEKS                       R8 R8 K12 ["AnimationGen"]
       50 GETTABLEKS                       R8 R8 K15 ["State"]
       52 GETTABLEKS                       R8 R8 K16 ["AnimationHistoryTypes"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K6 [require]
       57 GETTABLEKS                       R9 R0 K11 ["Util"]
       59 GETTABLEKS                       R9 R9 K17 ["AskInput"]
       61 GETTABLEKS                       R9 R9 K18 ["AskInputTypes"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K6 [require]
       66 GETTABLEKS                       R10 R0 K11 ["Util"]
       68 GETTABLEKS                       R10 R10 K12 ["AnimationGen"]
       70 GETTABLEKS                       R10 R10 K19 ["BlendSettings"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K6 [require]
       75 GETTABLEKS                       R11 R0 K11 ["Util"]
       77 GETTABLEKS                       R11 R11 K20 ["DataModelType"]
       79 CALL                             R10 1 1
       80 GETIMPORT                        R11 K6 [require]
       82 GETTABLEKS                       R12 R0 K11 ["Util"]
       84 GETTABLEKS                       R12 R12 K12 ["AnimationGen"]
       86 GETTABLEKS                       R12 R12 K21 ["EditInAssistantState"]
       88 CALL                             R11 1 1
       89 GETIMPORT                        R12 K6 [require]
       91 GETTABLEKS                       R13 R0 K22 ["Guest"]
       93 GETTABLEKS                       R13 R13 K23 ["Environment"]
       95 CALL                             R12 1 1
       96 GETIMPORT                        R13 K6 [require]
       98 GETTABLEKS                       R14 R0 K24 ["Flags"]
      100 CALL                             R13 1 1
      101 GETIMPORT                        R14 K6 [require]
      103 GETTABLEKS                       R15 R0 K11 ["Util"]
      105 GETTABLEKS                       R15 R15 K25 ["NetworkingIdentity"]
      107 CALL                             R14 1 1
      108 GETIMPORT                        R15 K6 [require]
      110 GETTABLEKS                       R16 R0 K11 ["Util"]
      112 GETTABLEKS                       R16 R16 K12 ["AnimationGen"]
      114 GETTABLEKS                       R16 R16 K26 ["ReachSteps"]
      116 CALL                             R15 1 1
      117 GETIMPORT                        R16 K6 [require]
      119 GETTABLEKS                       R17 R0 K27 ["Skills"]
      121 GETTABLEKS                       R17 R17 K28 ["SkillRegistry"]
      123 CALL                             R16 1 1
      124 GETIMPORT                        R17 K6 [require]
      126 GETTABLEKS                       R18 R0 K11 ["Util"]
      128 GETTABLEKS                       R18 R18 K29 ["SlashCommandArgs"]
      130 CALL                             R17 1 1
      131 GETIMPORT                        R18 K6 [require]
      133 GETTABLEKS                       R19 R0 K11 ["Util"]
      135 GETTABLEKS                       R19 R19 K30 ["SlashCommandConfiguration"]
      137 CALL                             R18 1 1
      138 GETIMPORT                        R19 K6 [require]
      140 GETTABLEKS                       R20 R0 K31 ["Tools"]
      142 GETTABLEKS                       R20 R20 K32 ["ToolTypes"]
      144 CALL                             R19 1 1
      145 GETIMPORT                        R20 K6 [require]
      147 GETTABLEKS                       R21 R0 K11 ["Util"]
      149 GETTABLEKS                       R21 R21 K33 ["ToolUtils"]
      151 CALL                             R20 1 1
      152 GETIMPORT                        R21 K6 [require]
      154 GETTABLEKS                       R22 R0 K34 ["Resources"]
      156 GETTABLEKS                       R22 R22 K35 ["Localization"]
      158 GETTABLEKS                       R22 R22 K36 ["Translator"]
      160 CALL                             R21 1 1
      161 GETIMPORT                        R22 K6 [require]
      163 GETTABLEKS                       R23 R0 K37 ["Types"]
      165 CALL                             R22 1 1
      166 GETIMPORT                        R23 K6 [require]
      168 GETTABLEKS                       R24 R0 K11 ["Util"]
      170 GETTABLEKS                       R24 R24 K12 ["AnimationGen"]
      172 GETTABLEKS                       R24 R24 K38 ["UpscaleCommitConsent"]
      174 CALL                             R23 1 1
      175 GETIMPORT                        R24 K6 [require]
      177 GETTABLEKS                       R25 R0 K11 ["Util"]
      179 GETTABLEKS                       R25 R25 K12 ["AnimationGen"]
      181 GETTABLEKS                       R25 R25 K39 ["buildAnimationGenForm"]
      183 CALL                             R24 1 1
      184 GETTABLEKS                       R25 R3 K11 ["Util"]
      186 GETTABLEKS                       R25 R25 K40 ["ToolBuilder"]
      188 GETTABLEKS                       R26 R3 K11 ["Util"]
      190 GETTABLEKS                       R26 R26 K41 ["ToolResult"]
      192 GETTABLEKS                       R27 R19 K42 ["ToolNames"]
      194 GETTABLEKS                       R28 R18 K43 ["Configs"]
      196 GETTABLEKS                       R28 R28 K12 ["AnimationGen"]
      198 GETTABLEKS                       R28 R28 K44 ["row"]
      200 DUPCLOSURE                       R29 K45 [PROTO_0]
      201 DUPCLOSURE                       R30 K46 [PROTO_1]
      202 DUPCLOSURE                       R31 K47 [PROTO_2]
      203 CAPTURE                          VAL R13
      204 DUPCLOSURE                       R32 K48 [PROTO_16]
      205 CAPTURE                          VAL R4
      206 CAPTURE                          VAL R6
      207 CAPTURE                          VAL R13
      208 CAPTURE                          VAL R23
      209 CAPTURE                          VAL R15
      210 CAPTURE                          VAL R9
      211 CAPTURE                          VAL R11
      212 CAPTURE                          VAL R14
      213 CAPTURE                          VAL R31
      214 CAPTURE                          VAL R20
      215 CAPTURE                          VAL R5
      216 CAPTURE                          VAL R26
      217 CAPTURE                          VAL R16
      218 CAPTURE                          VAL R25
      219 CAPTURE                          VAL R27
      220 CAPTURE                          VAL R17
      221 CAPTURE                          VAL R2
      222 CAPTURE                          VAL R24
      223 CAPTURE                          VAL R8
      224 CAPTURE                          VAL R28
      225 CAPTURE                          VAL R10
      226 CAPTURE                          VAL R21
      227 RETURN                           R32 1
