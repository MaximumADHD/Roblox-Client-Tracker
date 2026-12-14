PROTO_0:
        0 DUPTABLE                         R3 K2 [{"Heading", "Body"}]
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K3 ["createElement"]
        4 GETUPVAL                         R5 1
        5 DUPTABLE                         R6 K11 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small content-emphasis", ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"]}]
        6 SETTABLEKS                       R0 R6 K4 ["Text"]
        8 GETIMPORT                        R7 K14 [Enum.TextXAlignment.Left]
       10 SETTABLEKS                       R7 R6 K7 ["TextXAlignment"]
       12 MOVE                             R7 R2
       13 CALL                             R7 0 1
       14 SETTABLEKS                       R7 R6 K10 ["LayoutOrder"]
       16 CALL                             R4 2 1
       17 SETTABLEKS                       R4 R3 K0 ["Heading"]
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K3 ["createElement"]
       22 GETUPVAL                         R5 1
       23 DUPTABLE                         R6 K16 [{["Text"], ["tag"] = "text-emphasis-muted size-full-0 auto-y text-body-small", ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"]}]
       24 SETTABLEKS                       R1 R6 K4 ["Text"]
       26 GETIMPORT                        R7 K14 [Enum.TextXAlignment.Left]
       28 SETTABLEKS                       R7 R6 K7 ["TextXAlignment"]
       30 MOVE                             R7 R2
       31 CALL                             R7 0 1
       32 SETTABLEKS                       R7 R6 K10 ["LayoutOrder"]
       34 CALL                             R4 2 1
       35 SETTABLEKS                       R4 R3 K1 ["Body"]
       37 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["startBatch"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 CALL                             R3 2 0
        6 GETUPVAL                         R3 1
        7 JUMPIFNOT                        R3 ; [+5]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["setEnabled"]
       11 LOADB                            R4 0
       12 CALL                             R3 1 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["model"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Constants"]
        6 GETTABLEKS                       R2 R2 K2 ["Enums"]
        8 GETTABLEKS                       R2 R2 K3 ["TextureGenModel"]
       10 GETTABLEKS                       R2 R2 K4 ["RbxTexture2"]
       12 JUMPIFEQ                         R1 R2 ; [+2]
       14 LOADB                            R0 0 +1
       15 LOADB                            R0 1
       16 GETUPVAL                         R1 2
       17 GETTABLEKS                       R1 R1 K5 ["cancel"]
       19 CALL                             R1 0 0
       20 GETUPVAL                         R1 2
       21 GETTABLEKS                       R1 R1 K6 ["startGeneration"]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K7 ["prompt"]
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K0 ["model"]
       29 GETUPVAL                         R5 0
       30 GETTABLEKS                       R5 R5 K8 ["autoSelectView"]
       32 OR                               R4 R5 R0
       33 GETUPVAL                         R5 0
       34 GETTABLEKS                       R5 R5 K9 ["keepExistingUv"]
       36 CALL                             R1 4 0
       37 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["endSession"]
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K1 ["endSession"]
       11 CALL                             R0 0 0
       12 GETUPVAL                         R0 2
       13 JUMPIFNOT                        R0 ; [+5]
       14 GETUPVAL                         R0 2
       15 GETTABLEKS                       R0 R0 K2 ["setEnabled"]
       17 LOADB                            R1 0
       18 CALL                             R0 1 0
       19 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["pickSlot"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 GETUPVAL                         R1 1
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["setEnabled"]
       10 LOADB                            R2 0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["setEnabled"]
        5 LOADB                            R1 0
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 CALL                             R2 1 1
       12 GETUPVAL                         R3 0
       13 GETTABLEKS                       R3 R3 K0 ["useContext"]
       15 GETUPVAL                         R4 3
       16 CALL                             R3 1 1
       17 GETUPVAL                         R4 4
       18 GETTABLEKS                       R4 R4 K2 ["createNextOrder"]
       20 CALL                             R4 0 1
       21 JUMPIF                           R2 ; [+2]
       22 LOADNIL                          R5
       23 RETURN                           R5 1
       24 GETTABLEKS                       R5 R2 K3 ["selection"]
       26 GETTABLEKS                       R6 R2 K4 ["generation"]
       28 GETTABLEKS                       R7 R2 K5 ["batch"]
       30 NEWTABLE                         R8 0 0
       32 GETTABLEKS                       R9 R5 K6 ["kind"]
       34 JUMPIFNOTEQKS                    R9 K7 ["none"] ; [+16]
       36 GETUPVAL                         R9 5
       37 LOADK                            R12 K8 ["TexturePanel"]
       38 LOADK                            R13 K9 ["NoSelectionTitle"]
       39 NAMECALL                         R10 R1 K10 ["getText"]
       41 CALL                             R10 3 1
       42 LOADK                            R13 K8 ["TexturePanel"]
       43 LOADK                            R14 K11 ["NoSelectionBody"]
       44 NAMECALL                         R11 R1 K10 ["getText"]
       46 CALL                             R11 3 1
       47 MOVE                             R12 R4
       48 CALL                             R9 3 1
       49 MOVE                             R8 R9
       50 JUMP                             ; [+393]
       51 GETTABLEKS                       R9 R5 K6 ["kind"]
       53 JUMPIFNOTEQKS                    R9 K12 ["invalid"] ; [+16]
       55 GETUPVAL                         R9 5
       56 LOADK                            R12 K8 ["TexturePanel"]
       57 LOADK                            R13 K13 ["InvalidSelectionTitle"]
       58 NAMECALL                         R10 R1 K10 ["getText"]
       60 CALL                             R10 3 1
       61 LOADK                            R13 K8 ["TexturePanel"]
       62 LOADK                            R14 K14 ["InvalidSelectionBody"]
       63 NAMECALL                         R11 R1 K10 ["getText"]
       65 CALL                             R11 3 1
       66 MOVE                             R12 R4
       67 CALL                             R9 3 1
       68 MOVE                             R8 R9
       69 JUMP                             ; [+374]
       70 GETTABLEKS                       R9 R5 K6 ["kind"]
       72 JUMPIFNOTEQKS                    R9 K15 ["multi"] ; [+138]
       74 NEWTABLE                         R9 0 0
       76 GETTABLEKS                       R10 R2 K16 ["activeGenerationUniqueIds"]
       78 LOADNIL                          R11
       79 LOADNIL                          R12
       80 FORGPREP                         R10
       81 LOADB                            R15 1
       82 SETTABLE                         R15 R9 R14
       83 FORGLOOP                         R10 2 ; [-3]
       85 LOADB                            R10 0
       86 GETTABLEKS                       R11 R5 K17 ["memberUniqueIds"]
       88 JUMPIFNOT                        R11 ; [+11]
       89 GETTABLEKS                       R11 R5 K17 ["memberUniqueIds"]
       91 LOADNIL                          R12
       92 LOADNIL                          R13
       93 FORGPREP                         R11
       94 GETTABLE                         R16 R9 R15
       95 JUMPIFNOT                        R16 ; [+2]
       96 LOADB                            R10 1
       97 JUMP                             ; [+2]
       98 FORGLOOP                         R11 2 ; [-5]
      100 LOADNIL                          R11
      101 JUMPIFNOT                        R10 ; [+19]
      102 GETUPVAL                         R12 0
      103 GETTABLEKS                       R12 R12 K18 ["createElement"]
      105 GETUPVAL                         R13 6
      106 DUPTABLE                         R14 K25 [{["Text"], ["tag"] = "text-emphasis-muted size-full-0 auto-y text-body-small", ["TextXAlignment"], ["TextWrapped"] = True}]
      107 LOADK                            R17 K8 ["TexturePanel"]
      108 LOADK                            R18 K26 ["MultiGenerationInProgress"]
      109 NAMECALL                         R15 R1 K10 ["getText"]
      111 CALL                             R15 3 1
      112 SETTABLEKS                       R15 R14 K19 ["Text"]
      114 GETIMPORT                        R15 K29 [Enum.TextXAlignment.Left]
      116 SETTABLEKS                       R15 R14 K22 ["TextXAlignment"]
      118 CALL                             R12 2 1
      119 MOVE                             R11 R12
      120 JUMP                             ; [+72]
      121 GETUPVAL                         R12 0
      122 GETTABLEKS                       R12 R12 K18 ["createElement"]
      124 GETUPVAL                         R13 7
      125 DUPTABLE                         R14 K31 [{["tag"] = "col gap-medium size-full-0 auto-y"}]
      126 DUPTABLE                         R15 K33 [{"Form"}]
      127 GETUPVAL                         R16 0
      128 GETTABLEKS                       R16 R16 K18 ["createElement"]
      130 GETUPVAL                         R17 8
      131 DUPTABLE                         R18 K44 [{"initialPrompt", "initialModel", "onPromptChanged", "onModelChanged", "LayoutOrder", "referenceImage", "onPickReferenceImage", "onClearReferenceImage", "submitText", "onGenerate"}]
      132 GETTABLEKS                       R19 R6 K45 ["state"]
      134 GETTABLEKS                       R19 R19 K46 ["prompt"]
      136 SETTABLEKS                       R19 R18 K34 ["initialPrompt"]
      138 GETTABLEKS                       R20 R6 K45 ["state"]
      140 GETTABLEKS                       R20 R20 K47 ["model"]
      142 JUMPIFEQKS                       R20 K48 [""] ; [+6]
      144 GETTABLEKS                       R19 R6 K45 ["state"]
      146 GETTABLEKS                       R19 R19 K47 ["model"]
      148 JUMP                             ; [+1]
      149 LOADNIL                          R19
      150 SETTABLEKS                       R19 R18 K35 ["initialModel"]
      152 GETTABLEKS                       R19 R6 K49 ["setPrompt"]
      154 SETTABLEKS                       R19 R18 K36 ["onPromptChanged"]
      156 GETTABLEKS                       R19 R6 K50 ["setModel"]
      158 SETTABLEKS                       R19 R18 K37 ["onModelChanged"]
      160 MOVE                             R19 R4
      161 CALL                             R19 0 1
      162 SETTABLEKS                       R19 R18 K38 ["LayoutOrder"]
      164 GETTABLEKS                       R19 R2 K39 ["referenceImage"]
      166 SETTABLEKS                       R19 R18 K39 ["referenceImage"]
      168 GETTABLEKS                       R19 R2 K51 ["pickReferenceImage"]
      170 SETTABLEKS                       R19 R18 K40 ["onPickReferenceImage"]
      172 GETTABLEKS                       R19 R2 K52 ["clearReferenceImage"]
      174 SETTABLEKS                       R19 R18 K41 ["onClearReferenceImage"]
      176 LOADK                            R21 K53 ["TextureGen"]
      177 LOADK                            R22 K54 ["InputGenerateTexture"]
      178 NAMECALL                         R19 R1 K10 ["getText"]
      180 CALL                             R19 3 1
      181 SETTABLEKS                       R19 R18 K42 ["submitText"]
      183 NEWCLOSURE                       R19 P0
      184 CAPTURE                          VAL R7
      185 CAPTURE                          VAL R3
      186 SETTABLEKS                       R19 R18 K43 ["onGenerate"]
      188 CALL                             R16 2 1
      189 SETTABLEKS                       R16 R15 K32 ["Form"]
      191 CALL                             R12 3 1
      192 MOVE                             R11 R12
      193 DUPTABLE                         R12 K56 [{"Body"}]
      194 GETUPVAL                         R13 0
      195 GETTABLEKS                       R13 R13 K18 ["createElement"]
      197 GETUPVAL                         R14 7
      198 DUPTABLE                         R15 K57 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      199 MOVE                             R16 R4
      200 CALL                             R16 0 1
      201 SETTABLEKS                       R16 R15 K38 ["LayoutOrder"]
      203 DUPTABLE                         R16 K59 [{"Content"}]
      204 SETTABLEKS                       R11 R16 K58 ["Content"]
      206 CALL                             R13 3 1
      207 SETTABLEKS                       R13 R12 K55 ["Body"]
      209 MOVE                             R8 R12
      210 JUMP                             ; [+233]
      211 GETTABLEKS                       R9 R6 K45 ["state"]
      213 GETTABLEKS                       R10 R9 K60 ["stage"]
      215 GETTABLEKS                       R12 R5 K61 ["displayName"]
      217 ORK                              R11 R12 K48 [""]
      218 LOADNIL                          R12
      219 LOADK                            R13 K58 ["Content"]
      220 GETUPVAL                         R14 9
      221 GETTABLEKS                       R14 R14 K62 ["getFFlagGen3dMeshGen"]
      223 CALL                             R14 0 1
      224 NEWCLOSURE                       R15 P1
      225 CAPTURE                          VAL R9
      226 CAPTURE                          UPVAL U10
      227 CAPTURE                          VAL R6
      228 NEWCLOSURE                       R16 P2
      229 CAPTURE                          VAL R6
      230 CAPTURE                          VAL R2
      231 CAPTURE                          VAL R3
      232 JUMPIFEQKS                       R10 K63 ["Idle"] ; [+4]
      234 JUMPIFNOTEQKS                    R10 K64 ["Failed"] ; [+99]
      236 JUMPIF                           R14 ; [+97]
      237 LOADK                            R17 K65 ["Form-%*-%*"]
      238 GETTABLEKS                       R20 R5 K66 ["uniqueId"]
      240 ORK                              R19 R20 K48 [""]
      241 GETTABLEKS                       R21 R9 K68 ["restoreCount"]
      243 ORK                              R20 R21 K67 [0]
      244 NAMECALL                         R17 R17 K69 ["format"]
      246 CALL                             R17 3 1
      247 MOVE                             R13 R17
      248 GETUPVAL                         R17 0
      249 GETTABLEKS                       R17 R17 K18 ["createElement"]
      251 GETUPVAL                         R18 8
      252 DUPTABLE                         R19 K77 [{"initialPrompt", "initialModel", "initialAutoSelectView", "initialKeepExistingUv", "onPromptChanged", "onModelChanged", "onAutoSelectViewChanged", "onKeepExistingUvChanged", "errorMessage", "failureReason", "referenceImage", "onPickReferenceImage", "onClearReferenceImage", "onGenerate", "onCancel"}]
      253 GETTABLEKS                       R20 R9 K46 ["prompt"]
      255 SETTABLEKS                       R20 R19 K34 ["initialPrompt"]
      257 GETTABLEKS                       R21 R9 K47 ["model"]
      259 JUMPIFEQKS                       R21 K48 [""] ; [+4]
      261 GETTABLEKS                       R20 R9 K47 ["model"]
      263 JUMP                             ; [+1]
      264 LOADNIL                          R20
      265 SETTABLEKS                       R20 R19 K35 ["initialModel"]
      267 GETTABLEKS                       R20 R9 K78 ["autoSelectView"]
      269 SETTABLEKS                       R20 R19 K70 ["initialAutoSelectView"]
      271 GETTABLEKS                       R20 R9 K79 ["keepExistingUv"]
      273 SETTABLEKS                       R20 R19 K71 ["initialKeepExistingUv"]
      275 GETTABLEKS                       R20 R6 K49 ["setPrompt"]
      277 SETTABLEKS                       R20 R19 K36 ["onPromptChanged"]
      279 GETTABLEKS                       R20 R6 K50 ["setModel"]
      281 SETTABLEKS                       R20 R19 K37 ["onModelChanged"]
      283 GETTABLEKS                       R20 R6 K80 ["setAutoSelectView"]
      285 SETTABLEKS                       R20 R19 K72 ["onAutoSelectViewChanged"]
      287 GETTABLEKS                       R20 R6 K81 ["setKeepExistingUv"]
      289 SETTABLEKS                       R20 R19 K73 ["onKeepExistingUvChanged"]
      291 JUMPIFNOTEQKS                    R10 K64 ["Failed"] ; [+4]
      293 GETTABLEKS                       R20 R9 K74 ["errorMessage"]
      295 JUMP                             ; [+1]
      296 LOADNIL                          R20
      297 SETTABLEKS                       R20 R19 K74 ["errorMessage"]
      299 JUMPIFNOTEQKS                    R10 K64 ["Failed"] ; [+4]
      301 GETTABLEKS                       R20 R9 K75 ["failureReason"]
      303 JUMP                             ; [+1]
      304 LOADNIL                          R20
      305 SETTABLEKS                       R20 R19 K75 ["failureReason"]
      307 GETTABLEKS                       R20 R2 K39 ["referenceImage"]
      309 SETTABLEKS                       R20 R19 K39 ["referenceImage"]
      311 GETTABLEKS                       R20 R2 K51 ["pickReferenceImage"]
      313 SETTABLEKS                       R20 R19 K40 ["onPickReferenceImage"]
      315 GETTABLEKS                       R20 R2 K52 ["clearReferenceImage"]
      317 SETTABLEKS                       R20 R19 K41 ["onClearReferenceImage"]
      319 GETTABLEKS                       R20 R6 K82 ["startGeneration"]
      321 SETTABLEKS                       R20 R19 K43 ["onGenerate"]
      323 GETTABLEKS                       R21 R2 K83 ["endSession"]
      325 JUMPIFNOT                        R21 ; [+2]
      326 MOVE                             R20 R16
      327 JUMP                             ; [+1]
      328 LOADNIL                          R20
      329 SETTABLEKS                       R20 R19 K76 ["onCancel"]
      331 CALL                             R17 2 1
      332 MOVE                             R12 R17
      333 JUMP                             ; [+93]
      334 JUMPIFEQKS                       R10 K84 ["GeneratingImages"] ; [+3]
      336 JUMPIFNOTEQKS                    R10 K85 ["PickingImage"] ; [+44]
      338 GETUPVAL                         R17 0
      339 GETTABLEKS                       R17 R17 K18 ["createElement"]
      341 GETUPVAL                         R18 11
      342 DUPTABLE                         R19 K91 [{"slots", "canPick", "model", "onModelChanged", "onBack", "onRetry", "onCancel", "onConfirm"}]
      343 GETTABLEKS                       R20 R9 K86 ["slots"]
      345 SETTABLEKS                       R20 R19 K86 ["slots"]
      347 JUMPIFEQKS                       R10 K85 ["PickingImage"] ; [+2]
      349 LOADB                            R20 0 +1
      350 LOADB                            R20 1
      351 SETTABLEKS                       R20 R19 K87 ["canPick"]
      353 GETTABLEKS                       R20 R9 K47 ["model"]
      355 SETTABLEKS                       R20 R19 K47 ["model"]
      357 GETTABLEKS                       R20 R6 K50 ["setModel"]
      359 SETTABLEKS                       R20 R19 K37 ["onModelChanged"]
      361 GETTABLEKS                       R20 R6 K92 ["cancel"]
      363 SETTABLEKS                       R20 R19 K88 ["onBack"]
      365 JUMPIFNOT                        R14 ; [+2]
      366 MOVE                             R20 R15
      367 JUMP                             ; [+1]
      368 LOADNIL                          R20
      369 SETTABLEKS                       R20 R19 K89 ["onRetry"]
      371 SETTABLEKS                       R16 R19 K76 ["onCancel"]
      373 NEWCLOSURE                       R20 P3
      374 CAPTURE                          VAL R6
      375 CAPTURE                          VAL R3
      376 SETTABLEKS                       R20 R19 K90 ["onConfirm"]
      378 CALL                             R17 2 1
      379 MOVE                             R12 R17
      380 JUMP                             ; [+46]
      381 JUMPIFNOT                        R14 ; [+18]
      382 GETUPVAL                         R17 0
      383 GETTABLEKS                       R17 R17 K18 ["createElement"]
      385 GETUPVAL                         R18 12
      386 DUPTABLE                         R19 K94 [{"state", "onCancel", "onRetry", "onEdit"}]
      387 SETTABLEKS                       R9 R19 K45 ["state"]
      389 SETTABLEKS                       R16 R19 K76 ["onCancel"]
      391 SETTABLEKS                       R15 R19 K89 ["onRetry"]
      393 GETTABLEKS                       R20 R6 K92 ["cancel"]
      395 SETTABLEKS                       R20 R19 K93 ["onEdit"]
      397 CALL                             R17 2 1
      398 MOVE                             R12 R17
      399 JUMP                             ; [+27]
      400 GETUPVAL                         R17 0
      401 GETTABLEKS                       R17 R17 K18 ["createElement"]
      403 GETUPVAL                         R18 13
      404 DUPTABLE                         R19 K96 [{"stage", "displayName", "errorMessage", "failureReason", "onReset", "onCancel"}]
      405 SETTABLEKS                       R10 R19 K60 ["stage"]
      407 SETTABLEKS                       R11 R19 K61 ["displayName"]
      409 GETTABLEKS                       R20 R9 K74 ["errorMessage"]
      411 SETTABLEKS                       R20 R19 K74 ["errorMessage"]
      413 GETTABLEKS                       R20 R9 K75 ["failureReason"]
      415 SETTABLEKS                       R20 R19 K75 ["failureReason"]
      417 GETTABLEKS                       R20 R6 K92 ["cancel"]
      419 SETTABLEKS                       R20 R19 K95 ["onReset"]
      421 GETTABLEKS                       R20 R6 K92 ["cancel"]
      423 SETTABLEKS                       R20 R19 K76 ["onCancel"]
      425 CALL                             R17 2 1
      426 MOVE                             R12 R17
      427 DUPTABLE                         R17 K56 [{"Body"}]
      428 GETUPVAL                         R18 0
      429 GETTABLEKS                       R18 R18 K18 ["createElement"]
      431 GETUPVAL                         R19 7
      432 DUPTABLE                         R20 K57 [{["tag"] = "col gap-medium size-full-0 auto-y", ["LayoutOrder"]}]
      433 MOVE                             R21 R4
      434 CALL                             R21 0 1
      435 SETTABLEKS                       R21 R20 K38 ["LayoutOrder"]
      437 NEWTABLE                         R21 1 0
      439 SETTABLE                         R12 R21 R13
      440 CALL                             R18 3 1
      441 SETTABLEKS                       R18 R17 K55 ["Body"]
      443 MOVE                             R8 R17
      444 GETUPVAL                         R9 0
      445 GETTABLEKS                       R9 R9 K18 ["createElement"]
      447 GETUPVAL                         R10 7
      448 DUPTABLE                         R11 K98 [{["tag"] = "col align-y-top gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-emphasis radius-large bg-surface-100"}]
      449 MOVE                             R12 R8
      450 CALL                             R9 3 1
      451 GETTABLEKS                       R10 R6 K45 ["state"]
      453 GETTABLEKS                       R10 R10 K60 ["stage"]
      455 LOADB                            R11 1
      456 GETTABLEKS                       R12 R5 K6 ["kind"]
      458 JUMPIFNOTEQKS                    R12 K99 ["single"] ; [+8]
      460 LOADB                            R11 0
      461 JUMPIFEQKS                       R10 K84 ["GeneratingImages"] ; [+5]
      463 JUMPIFNOTEQKS                    R10 K85 ["PickingImage"] ; [+2]
      465 LOADB                            R11 0 +1
      466 LOADB                            R11 1
      467 GETUPVAL                         R12 0
      468 GETTABLEKS                       R12 R12 K18 ["createElement"]
      470 GETUPVAL                         R13 7
      471 DUPTABLE                         R14 K101 [{["tag"] = "size-full-0 auto-y"}]
      472 DUPTABLE                         R15 K104 [{"Card", "Close"}]
      473 SETTABLEKS                       R9 R15 K102 ["Card"]
      475 JUMPIFNOT                        R11 ; [+61]
      476 GETUPVAL                         R16 0
      477 GETTABLEKS                       R16 R16 K18 ["createElement"]
      479 GETUPVAL                         R17 7
      480 DUPTABLE                         R18 K109 [{["tag"] = "anchor-top-right auto-xy", ["Position"], ["ZIndex"] = 2}]
      481 GETIMPORT                        R19 K112 [UDim2.new]
      483 LOADN                            R20 1
      484 LOADN                            R21 -8
      485 LOADN                            R22 0
      486 LOADN                            R23 8
      487 CALL                             R19 4 1
      488 SETTABLEKS                       R19 R18 K106 ["Position"]
      490 DUPTABLE                         R19 K114 [{"Button"}]
      491 GETUPVAL                         R20 0
      492 GETTABLEKS                       R20 R20 K18 ["createElement"]
      494 GETUPVAL                         R21 14
      495 GETTABLEKS                       R21 R21 K115 ["IconButton"]
      497 DUPTABLE                         R22 K123 [{["icon"], ["onActivated"], ["size"], ["variant"], ["isCircular"] = True, ["testId"] = "TextureGenPanelClose"}]
      498 DUPTABLE                         R23 K125 [{"name"}]
      499 GETUPVAL                         R24 14
      500 GETTABLEKS                       R24 R24 K126 ["Enums"]
      502 GETTABLEKS                       R24 R24 K127 ["IconName"]
      504 GETTABLEKS                       R24 R24 K128 ["X"]
      506 SETTABLEKS                       R24 R23 K124 ["name"]
      508 SETTABLEKS                       R23 R22 K116 ["icon"]
      510 NEWCLOSURE                       R23 P4
      511 CAPTURE                          VAL R3
      512 SETTABLEKS                       R23 R22 K117 ["onActivated"]
      514 GETUPVAL                         R23 14
      515 GETTABLEKS                       R23 R23 K126 ["Enums"]
      517 GETTABLEKS                       R23 R23 K129 ["InputSize"]
      519 GETTABLEKS                       R23 R23 K130 ["Small"]
      521 SETTABLEKS                       R23 R22 K118 ["size"]
      523 GETUPVAL                         R23 14
      524 GETTABLEKS                       R23 R23 K126 ["Enums"]
      526 GETTABLEKS                       R23 R23 K131 ["ButtonVariant"]
      528 GETTABLEKS                       R23 R23 K132 ["Utility"]
      530 SETTABLEKS                       R23 R22 K119 ["variant"]
      532 CALL                             R20 2 1
      533 SETTABLEKS                       R20 R19 K113 ["Button"]
      535 CALL                             R16 3 1
      536 JUMP                             ; [+1]
      537 LOADNIL                          R16
      538 SETTABLEKS                       R16 R15 K103 ["Close"]
      540 CALL                             R12 3 -1
      541 RETURN                           R12 -1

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
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Foundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["Gen3dCore"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Packages"]
       39 GETTABLEKS                       R6 R6 K11 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETTABLEKS                       R5 R5 K12 ["Contexts"]
       44 GETTABLEKS                       R5 R5 K13 ["Localization"]
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Src"]
       50 GETTABLEKS                       R7 R7 K12 ["Contexts"]
       52 GETTABLEKS                       R7 R7 K15 ["GenViewModelContext"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K5 [require]
       57 GETTABLEKS                       R8 R0 K14 ["Src"]
       59 GETTABLEKS                       R8 R8 K12 ["Contexts"]
       61 GETTABLEKS                       R8 R8 K16 ["PluginToggleContext"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K14 ["Src"]
       68 GETTABLEKS                       R9 R9 K17 ["Types"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K14 ["Src"]
       75 GETTABLEKS                       R10 R10 K18 ["Components"]
       77 GETTABLEKS                       R10 R10 K19 ["TextureGenPanel"]
       79 GETTABLEKS                       R10 R10 K20 ["PromptForm"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K14 ["Src"]
       86 GETTABLEKS                       R11 R11 K18 ["Components"]
       88 GETTABLEKS                       R11 R11 K19 ["TextureGenPanel"]
       90 GETTABLEKS                       R11 R11 K21 ["TextureGenCompletionContent"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K14 ["Src"]
       97 GETTABLEKS                       R12 R12 K18 ["Components"]
       99 GETTABLEKS                       R12 R12 K19 ["TextureGenPanel"]
      101 GETTABLEKS                       R12 R12 K22 ["TexturingStatus"]
      103 CALL                             R11 1 1
      104 GETIMPORT                        R12 K5 [require]
      106 GETTABLEKS                       R13 R0 K14 ["Src"]
      108 GETTABLEKS                       R13 R13 K18 ["Components"]
      110 GETTABLEKS                       R13 R13 K19 ["TextureGenPanel"]
      112 GETTABLEKS                       R13 R13 K23 ["PickerPhase"]
      114 CALL                             R12 1 1
      115 GETIMPORT                        R13 K5 [require]
      117 GETTABLEKS                       R14 R0 K24 ["Bin"]
      119 GETTABLEKS                       R14 R14 K25 ["Common"]
      121 GETTABLEKS                       R14 R14 K26 ["defineLuaFlags"]
      123 CALL                             R13 1 1
      124 GETTABLEKS                       R14 R3 K27 ["View"]
      126 GETTABLEKS                       R15 R3 K28 ["Text"]
      128 DUPCLOSURE                       R16 K29 [PROTO_0]
      129 CAPTURE                          VAL R1
      130 CAPTURE                          VAL R15
      131 DUPCLOSURE                       R17 K30 [PROTO_6]
      132 CAPTURE                          VAL R1
      133 CAPTURE                          VAL R5
      134 CAPTURE                          VAL R6
      135 CAPTURE                          VAL R7
      136 CAPTURE                          VAL R2
      137 CAPTURE                          VAL R16
      138 CAPTURE                          VAL R15
      139 CAPTURE                          VAL R14
      140 CAPTURE                          VAL R9
      141 CAPTURE                          VAL R13
      142 CAPTURE                          VAL R4
      143 CAPTURE                          VAL R12
      144 CAPTURE                          VAL R10
      145 CAPTURE                          VAL R11
      146 CAPTURE                          VAL R3
      147 RETURN                           R17 1
