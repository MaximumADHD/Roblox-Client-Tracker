PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["generation"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADK                            R1 K1 ["Completion"]
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K2 ["isNamingParts"]
        7 JUMPIFNOT                        R1 ; [+2]
        8 LOADK                            R1 K3 ["Parts"]
        9 RETURN                           R1 1
       10 GETTABLEKS                       R2 R0 K4 ["referenceSlots"]
       12 LENGTH                           R1 R2
       13 LOADN                            R2 0
       14 JUMPIFNOTLT                      R2 R1 ; [+3]
       16 LOADK                            R1 K5 ["Reference"]
       17 RETURN                           R1 1
       18 LOADK                            R1 K6 ["Prompt"]
       19 RETURN                           R1 1

PROTO_1:
        0 DUPTABLE                         R0 K1 [{"Title"}]
        1 GETUPVAL                         R1 0
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K2 ["createElement"]
        5 GETUPVAL                         R3 2
        6 DUPTABLE                         R4 K4 [{"boxState"}]
        7 GETUPVAL                         R5 3
        8 GETTABLEKS                       R5 R5 K5 ["getBoxState"]
       10 GETUPVAL                         R6 4
       11 GETUPVAL                         R7 5
       12 CALL                             R5 2 1
       13 SETTABLEKS                       R5 R4 K3 ["boxState"]
       15 CALL                             R2 2 -1
       16 CALL                             R1 -1 1
       17 SETTABLEKS                       R1 R0 K0 ["Title"]
       19 RETURN                           R0 1

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["imageIds"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 MOVE                             R7 R0
        9 GETIMPORT                        R8 K3 [Content.fromUri]
       11 MOVE                             R9 R5
       12 CALL                             R8 1 -1
       13 FASTCALL                         TABLE_INSERT ; [+2]
       14 GETIMPORT                        R6 K6 [table.insert]
       16 CALL                             R6 -1 0
       17 FORGLOOP                         R1 2 ; [-10]
       19 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["imageIds"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R1
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["revert"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["accept"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["viewModel"]
        9 GETTABLEKS                       R3 R2 K3 ["generation"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K4 ["useMemo"]
       14 NEWCLOSURE                       R5 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          UPVAL U3
       18 CAPTURE                          UPVAL U4
       19 CAPTURE                          VAL R2
       20 CAPTURE                          VAL R1
       21 NEWTABLE                         R6 0 2
       23 MOVE                             R7 R2
       24 MOVE                             R8 R1
       25 SETLIST                          R6 R7 2 [1]
       27 CALL                             R4 2 1
       28 GETUPVAL                         R5 4
       29 GETTABLEKS                       R5 R5 K5 ["isFinished"]
       31 MOVE                             R6 R3
       32 CALL                             R5 1 1
       33 GETUPVAL                         R6 5
       34 GETTABLEKS                       R6 R6 K6 ["hasGenerationFailed"]
       36 MOVE                             R7 R3
       37 CALL                             R6 1 1
       38 GETUPVAL                         R7 5
       39 GETTABLEKS                       R7 R7 K7 ["getReferenceFailureKey"]
       41 GETTABLEKS                       R8 R2 K8 ["referenceSlots"]
       43 CALL                             R7 1 1
       44 GETTABLEKS                       R8 R2 K9 ["promptImages"]
       46 GETTABLEKS                       R10 R2 K10 ["selectedReferenceIndex"]
       48 JUMPIFNOT                        R10 ; [+6]
       49 GETTABLEKS                       R10 R2 K8 ["referenceSlots"]
       51 GETTABLEKS                       R11 R2 K10 ["selectedReferenceIndex"]
       53 GETTABLE                         R9 R10 R11
       54 JUMP                             ; [+1]
       55 LOADNIL                          R9
       56 GETTABLEKS                       R11 R2 K11 ["prompt"]
       58 JUMPIFNOTEQKS                    R11 K12 [""] ; [+8]
       60 LOADB                            R10 0
       61 GETTABLEKS                       R12 R8 K13 ["imageIds"]
       63 LENGTH                           R11 R12
       64 LOADN                            R12 0
       65 JUMPIFNOTLT                      R12 R11 ; [+4]
       67 GETTABLEKS                       R11 R8 K14 ["isLoading"]
       69 NOT                              R10 R11
       70 GETUPVAL                         R11 0
       71 GETTABLEKS                       R11 R11 K4 ["useMemo"]
       73 NEWCLOSURE                       R12 P1
       74 CAPTURE                          VAL R8
       75 NEWTABLE                         R13 0 1
       77 GETTABLEKS                       R14 R8 K13 ["imageIds"]
       79 SETLIST                          R13 R14 1 [1]
       81 CALL                             R11 2 1
       82 GETTABLEKS                       R12 R2 K15 ["removePromptImage"]
       84 GETUPVAL                         R13 0
       85 GETTABLEKS                       R13 R13 K16 ["useCallback"]
       87 NEWCLOSURE                       R14 P2
       88 CAPTURE                          VAL R8
       89 CAPTURE                          VAL R12
       90 NEWTABLE                         R15 0 2
       92 GETTABLEKS                       R16 R8 K13 ["imageIds"]
       94 MOVE                             R17 R12
       95 SETLIST                          R15 R16 2 [1]
       97 CALL                             R13 2 1
       98 NEWTABLE                         R14 0 4
      100 DUPTABLE                         R15 K25 [{["name"] = "Prompt", ["hasCloseButton"] = True, ["content"], ["leadingActions"], ["secondaryAction"], ["primaryAction"]}]
      101 DUPTABLE                         R16 K27 [{"PromptImages", "Prompt"}]
      102 GETUPVAL                         R17 2
      103 GETUPVAL                         R18 0
      104 GETTABLEKS                       R18 R18 K28 ["createElement"]
      106 GETUPVAL                         R19 6
      107 DUPTABLE                         R20 K37 [{["images"], ["isLoading"], ["errorMessage"], ["onRemove"], ["thumbnailSize"], ["testId"] = "MeshGenPromptImage", ["LayoutOrder"] = 1}]
      108 SETTABLEKS                       R11 R20 K29 ["images"]
      110 GETTABLEKS                       R21 R8 K14 ["isLoading"]
      112 SETTABLEKS                       R21 R20 K14 ["isLoading"]
      114 GETTABLEKS                       R21 R8 K30 ["errorMessage"]
      116 SETTABLEKS                       R21 R20 K30 ["errorMessage"]
      118 SETTABLEKS                       R13 R20 K31 ["onRemove"]
      120 GETUPVAL                         R21 7
      121 SETTABLEKS                       R21 R20 K32 ["thumbnailSize"]
      123 CALL                             R18 2 -1
      124 CALL                             R17 -1 1
      125 SETTABLEKS                       R17 R16 K26 ["PromptImages"]
      127 GETUPVAL                         R17 2
      128 GETUPVAL                         R18 0
      129 GETTABLEKS                       R18 R18 K28 ["createElement"]
      131 GETUPVAL                         R19 8
      132 DUPTABLE                         R20 K40 [{["prompt"], ["onPromptChanged"], ["LayoutOrder"] = 2}]
      133 GETTABLEKS                       R21 R2 K11 ["prompt"]
      135 SETTABLEKS                       R21 R20 K11 ["prompt"]
      137 GETTABLEKS                       R21 R2 K41 ["setPrompt"]
      139 SETTABLEKS                       R21 R20 K38 ["onPromptChanged"]
      141 CALL                             R18 2 -1
      142 CALL                             R17 -1 1
      143 SETTABLEKS                       R17 R16 K18 ["Prompt"]
      145 SETTABLEKS                       R16 R15 K21 ["content"]
      147 DUPTABLE                         R16 K43 [{"Options"}]
      148 GETUPVAL                         R17 2
      149 GETUPVAL                         R18 0
      150 GETTABLEKS                       R18 R18 K28 ["createElement"]
      152 GETUPVAL                         R19 9
      153 DUPTABLE                         R20 K48 [{"options", "onOptionsChanged", "onAddImage", "isAddImageDisabled"}]
      154 GETTABLEKS                       R21 R2 K44 ["options"]
      156 SETTABLEKS                       R21 R20 K44 ["options"]
      158 GETTABLEKS                       R21 R2 K49 ["setOptions"]
      160 SETTABLEKS                       R21 R20 K45 ["onOptionsChanged"]
      162 GETTABLEKS                       R21 R2 K50 ["addPromptImage"]
      164 SETTABLEKS                       R21 R20 K46 ["onAddImage"]
      166 GETTABLEKS                       R21 R8 K14 ["isLoading"]
      168 JUMPIF                           R21 ; [+10]
      169 GETTABLEKS                       R23 R8 K13 ["imageIds"]
      171 LENGTH                           R22 R23
      172 GETUPVAL                         R23 4
      173 GETTABLEKS                       R23 R23 K51 ["MAX_PROMPT_IMAGES"]
      175 JUMPIFLE                         R23 R22 ; [+2]
      177 LOADB                            R21 0 +1
      178 LOADB                            R21 1
      179 SETTABLEKS                       R21 R20 K47 ["isAddImageDisabled"]
      181 CALL                             R18 2 -1
      182 CALL                             R17 -1 1
      183 SETTABLEKS                       R17 R16 K42 ["Options"]
      185 SETTABLEKS                       R16 R15 K22 ["leadingActions"]
      187 DUPTABLE                         R16 K55 [{["text"], ["onActivated"], ["testId"] = "MeshGenCancel"}]
      188 LOADK                            R19 K56 ["Common"]
      189 LOADK                            R20 K57 ["Cancel"]
      190 NAMECALL                         R17 R1 K58 ["getText"]
      192 CALL                             R17 3 1
      193 SETTABLEKS                       R17 R16 K52 ["text"]
      195 GETTABLEKS                       R17 R2 K59 ["discard"]
      197 SETTABLEKS                       R17 R16 K53 ["onActivated"]
      199 SETTABLEKS                       R16 R15 K23 ["secondaryAction"]
      201 DUPTABLE                         R16 K62 [{["text"], ["testId"] = "MeshGenPreview", ["isDisabled"], ["onActivated"]}]
      202 LOADK                            R19 K63 ["MeshGenPanel"]
      203 LOADK                            R20 K64 ["Preview"]
      204 NAMECALL                         R17 R1 K58 ["getText"]
      206 CALL                             R17 3 1
      207 SETTABLEKS                       R17 R16 K52 ["text"]
      209 NOT                              R17 R10
      210 SETTABLEKS                       R17 R16 K61 ["isDisabled"]
      212 GETTABLEKS                       R17 R2 K65 ["generateReferences"]
      214 SETTABLEKS                       R17 R16 K53 ["onActivated"]
      216 SETTABLEKS                       R16 R15 K24 ["primaryAction"]
      218 DUPTABLE                         R16 K68 [{["name"] = "Reference", ["hasCloseButton"] = False, ["content"], ["secondaryAction"], ["primaryAction"]}]
      219 DUPTABLE                         R17 K70 [{"Reference", "Failure"}]
      220 GETUPVAL                         R18 2
      221 GETUPVAL                         R19 0
      222 GETTABLEKS                       R19 R19 K28 ["createElement"]
      224 GETUPVAL                         R20 10
      225 DUPTABLE                         R21 K74 [{"slots", "selectedIndex", "onSelect"}]
      226 GETTABLEKS                       R22 R2 K8 ["referenceSlots"]
      228 SETTABLEKS                       R22 R21 K71 ["slots"]
      230 GETTABLEKS                       R22 R2 K10 ["selectedReferenceIndex"]
      232 SETTABLEKS                       R22 R21 K72 ["selectedIndex"]
      234 GETTABLEKS                       R22 R2 K75 ["selectReference"]
      236 SETTABLEKS                       R22 R21 K73 ["onSelect"]
      238 CALL                             R19 2 -1
      239 CALL                             R18 -1 1
      240 SETTABLEKS                       R18 R17 K66 ["Reference"]
      242 JUMPIFNOT                        R7 ; [+20]
      243 GETUPVAL                         R18 2
      244 GETUPVAL                         R19 0
      245 GETTABLEKS                       R19 R19 K28 ["createElement"]
      247 GETUPVAL                         R20 11
      248 DUPTABLE                         R21 K77 [{["errorMessage"], ["onRetry"], ["LayoutOrder"] = 1}]
      249 LOADK                            R24 K63 ["MeshGenPanel"]
      250 MOVE                             R25 R7
      251 NAMECALL                         R22 R1 K58 ["getText"]
      253 CALL                             R22 3 1
      254 SETTABLEKS                       R22 R21 K30 ["errorMessage"]
      256 GETTABLEKS                       R22 R2 K65 ["generateReferences"]
      258 SETTABLEKS                       R22 R21 K76 ["onRetry"]
      260 CALL                             R19 2 -1
      261 CALL                             R18 -1 1
      262 JUMP                             ; [+1]
      263 LOADNIL                          R18
      264 SETTABLEKS                       R18 R17 K69 ["Failure"]
      266 SETTABLEKS                       R17 R16 K21 ["content"]
      268 DUPTABLE                         R17 K55 [{["text"], ["onActivated"], ["testId"] = "MeshGenCancel"}]
      269 LOADK                            R20 K56 ["Common"]
      270 LOADK                            R21 K57 ["Cancel"]
      271 NAMECALL                         R18 R1 K58 ["getText"]
      273 CALL                             R18 3 1
      274 SETTABLEKS                       R18 R17 K52 ["text"]
      276 GETTABLEKS                       R18 R2 K59 ["discard"]
      278 SETTABLEKS                       R18 R17 K53 ["onActivated"]
      280 SETTABLEKS                       R17 R16 K23 ["secondaryAction"]
      282 DUPTABLE                         R17 K79 [{["text"], ["testId"] = "MeshGenNext", ["isDisabled"], ["onActivated"]}]
      283 LOADK                            R20 K63 ["MeshGenPanel"]
      284 LOADK                            R21 K80 ["Next"]
      285 NAMECALL                         R18 R1 K58 ["getText"]
      287 CALL                             R18 3 1
      288 SETTABLEKS                       R18 R17 K52 ["text"]
      290 GETTABLEKS                       R19 R2 K10 ["selectedReferenceIndex"]
      292 JUMPIFEQKNIL                     R19 ; [+2]
      294 LOADB                            R18 0 +1
      295 LOADB                            R18 1
      296 SETTABLEKS                       R18 R17 K61 ["isDisabled"]
      298 GETTABLEKS                       R18 R2 K81 ["suggestParts"]
      300 SETTABLEKS                       R18 R17 K53 ["onActivated"]
      302 SETTABLEKS                       R17 R16 K24 ["primaryAction"]
      304 DUPTABLE                         R17 K83 [{["name"] = "Parts", ["hasCloseButton"] = False, ["content"], ["secondaryAction"], ["primaryAction"]}]
      305 DUPTABLE                         R18 K84 [{"Parts"}]
      306 GETUPVAL                         R19 2
      307 GETUPVAL                         R20 0
      308 GETTABLEKS                       R20 R20 K28 ["createElement"]
      310 GETUPVAL                         R21 12
      311 DUPTABLE                         R22 K92 [{"referenceImage", "names", "partSuggestion", "suggestsParts", "onSuggestsPartsChanged", "onNamesChanged", "onSuggestAgain"}]
      312 JUMPIFNOT                        R9 ; [+3]
      313 GETTABLEKS                       R23 R9 K93 ["thumbnailContent"]
      315 JUMP                             ; [+1]
      316 LOADNIL                          R23
      317 SETTABLEKS                       R23 R22 K85 ["referenceImage"]
      319 GETUPVAL                         R23 4
      320 GETTABLEKS                       R23 R23 K94 ["getPartNames"]
      322 GETTABLEKS                       R24 R2 K44 ["options"]
      324 GETTABLEKS                       R24 R24 K95 ["parts"]
      326 CALL                             R23 1 1
      327 SETTABLEKS                       R23 R22 K86 ["names"]
      329 GETTABLEKS                       R23 R2 K87 ["partSuggestion"]
      331 SETTABLEKS                       R23 R22 K87 ["partSuggestion"]
      333 GETTABLEKS                       R23 R2 K88 ["suggestsParts"]
      335 SETTABLEKS                       R23 R22 K88 ["suggestsParts"]
      337 GETTABLEKS                       R23 R2 K96 ["setSuggestsParts"]
      339 SETTABLEKS                       R23 R22 K89 ["onSuggestsPartsChanged"]
      341 GETTABLEKS                       R23 R2 K97 ["setPartNames"]
      343 SETTABLEKS                       R23 R22 K90 ["onNamesChanged"]
      345 GETTABLEKS                       R23 R2 K98 ["suggestPartsAgain"]
      347 SETTABLEKS                       R23 R22 K91 ["onSuggestAgain"]
      349 CALL                             R20 2 -1
      350 CALL                             R19 -1 1
      351 SETTABLEKS                       R19 R18 K82 ["Parts"]
      353 SETTABLEKS                       R18 R17 K21 ["content"]
      355 DUPTABLE                         R18 K55 [{["text"], ["onActivated"], ["testId"] = "MeshGenCancel"}]
      356 LOADK                            R21 K56 ["Common"]
      357 LOADK                            R22 K57 ["Cancel"]
      358 NAMECALL                         R19 R1 K58 ["getText"]
      360 CALL                             R19 3 1
      361 SETTABLEKS                       R19 R18 K52 ["text"]
      363 GETTABLEKS                       R19 R2 K59 ["discard"]
      365 SETTABLEKS                       R19 R18 K53 ["onActivated"]
      367 SETTABLEKS                       R18 R17 K23 ["secondaryAction"]
      369 DUPTABLE                         R18 K100 [{["text"], ["testId"] = "MeshGenGenerate", ["isDisabled"], ["onActivated"]}]
      370 LOADK                            R21 K63 ["MeshGenPanel"]
      371 LOADK                            R22 K101 ["Generate"]
      372 NAMECALL                         R19 R1 K58 ["getText"]
      374 CALL                             R19 3 1
      375 SETTABLEKS                       R19 R18 K52 ["text"]
      377 LOADB                            R19 1
      378 JUMPIFEQKNIL                     R9 ; [+14]
      380 LOADB                            R19 0
      381 GETTABLEKS                       R20 R2 K87 ["partSuggestion"]
      383 JUMPIFEQKNIL                     R20 ; [+9]
      385 GETTABLEKS                       R20 R2 K87 ["partSuggestion"]
      387 GETTABLEKS                       R20 R20 K102 ["status"]
      389 JUMPIFEQKS                       R20 K103 ["Suggesting"] ; [+2]
      391 LOADB                            R19 0 +1
      392 LOADB                            R19 1
      393 SETTABLEKS                       R19 R18 K61 ["isDisabled"]
      395 GETTABLEKS                       R19 R2 K104 ["generate"]
      397 SETTABLEKS                       R19 R18 K53 ["onActivated"]
      399 SETTABLEKS                       R18 R17 K24 ["primaryAction"]
      401 DUPTABLE                         R18 K108 [{["name"] = "Completion", ["hasCloseButton"] = True, ["header"], ["hasBackButton"] = False, ["content"], ["leadingActions"], ["secondaryAction"], ["primaryAction"]}]
      402 SETTABLEKS                       R4 R18 K106 ["header"]
      404 DUPTABLE                         R19 K109 [{"Completion"}]
      405 JUMPIFNOT                        R3 ; [+24]
      406 JUMPIFNOT                        R6 ; [+23]
      407 GETUPVAL                         R20 2
      408 GETUPVAL                         R21 0
      409 GETTABLEKS                       R21 R21 K28 ["createElement"]
      411 GETUPVAL                         R22 13
      412 DUPTABLE                         R23 K110 [{"errorMessage", "onRetry"}]
      413 GETTABLEKS                       R24 R3 K30 ["errorMessage"]
      415 JUMPIF                           R24 ; [+5]
      416 LOADK                            R26 K111 ["MeshGen"]
      417 LOADK                            R27 K112 ["FailedToGenerate"]
      418 NAMECALL                         R24 R1 K58 ["getText"]
      420 CALL                             R24 3 1
      421 SETTABLEKS                       R24 R23 K30 ["errorMessage"]
      423 GETTABLEKS                       R24 R2 K104 ["generate"]
      425 SETTABLEKS                       R24 R23 K76 ["onRetry"]
      427 CALL                             R21 2 -1
      428 CALL                             R20 -1 1
      429 JUMP                             ; [+21]
      430 GETUPVAL                         R20 2
      431 GETUPVAL                         R21 0
      432 GETTABLEKS                       R21 R21 K28 ["createElement"]
      434 GETUPVAL                         R22 14
      435 DUPTABLE                         R23 K114 [{"prompt", "generation", "modelName"}]
      436 GETTABLEKS                       R24 R2 K11 ["prompt"]
      438 SETTABLEKS                       R24 R23 K11 ["prompt"]
      440 SETTABLEKS                       R3 R23 K3 ["generation"]
      442 LOADK                            R26 K63 ["MeshGenPanel"]
      443 LOADK                            R27 K115 ["ModelCube3D"]
      444 NAMECALL                         R24 R1 K58 ["getText"]
      446 CALL                             R24 3 1
      447 SETTABLEKS                       R24 R23 K113 ["modelName"]
      449 CALL                             R21 2 -1
      450 CALL                             R20 -1 1
      451 SETTABLEKS                       R20 R19 K105 ["Completion"]
      453 SETTABLEKS                       R19 R18 K21 ["content"]
      455 DUPTABLE                         R19 K117 [{"Elapsed"}]
      456 JUMPIFNOT                        R3 ; [+19]
      457 GETUPVAL                         R21 4
      458 GETTABLEKS                       R21 R21 K118 ["isInProgress"]
      460 MOVE                             R22 R3
      461 CALL                             R21 1 1
      462 JUMPIFNOT                        R21 ; [+13]
      463 GETUPVAL                         R20 2
      464 GETUPVAL                         R21 0
      465 GETTABLEKS                       R21 R21 K28 ["createElement"]
      467 GETUPVAL                         R22 15
      468 DUPTABLE                         R23 K120 [{"startTime"}]
      469 GETTABLEKS                       R24 R3 K119 ["startTime"]
      471 SETTABLEKS                       R24 R23 K119 ["startTime"]
      473 CALL                             R21 2 -1
      474 CALL                             R20 -1 1
      475 JUMP                             ; [+1]
      476 LOADNIL                          R20
      477 SETTABLEKS                       R20 R19 K116 ["Elapsed"]
      479 SETTABLEKS                       R19 R18 K22 ["leadingActions"]
      481 JUMPIFNOT                        R5 ; [+14]
      482 DUPTABLE                         R19 K122 [{["text"], ["testId"] = "MeshGenRevert", ["onActivated"]}]
      483 LOADK                            R22 K63 ["MeshGenPanel"]
      484 LOADK                            R23 K123 ["Revert"]
      485 NAMECALL                         R20 R1 K58 ["getText"]
      487 CALL                             R20 3 1
      488 SETTABLEKS                       R20 R19 K52 ["text"]
      490 NEWCLOSURE                       R20 P3
      491 CAPTURE                          VAL R2
      492 CAPTURE                          VAL R0
      493 SETTABLEKS                       R20 R19 K53 ["onActivated"]
      495 JUMP                             ; [+22]
      496 GETUPVAL                         R20 4
      497 GETTABLEKS                       R20 R20 K124 ["isPublishing"]
      499 MOVE                             R21 R3
      500 CALL                             R20 1 1
      501 JUMPIF                           R20 ; [+1]
      502 JUMPIFNOT                        R6 ; [+2]
      503 LOADNIL                          R19
      504 JUMP                             ; [+13]
      505 DUPTABLE                         R19 K125 [{["text"], ["testId"] = "MeshGenCancel", ["onActivated"]}]
      506 LOADK                            R22 K56 ["Common"]
      507 LOADK                            R23 K57 ["Cancel"]
      508 NAMECALL                         R20 R1 K58 ["getText"]
      510 CALL                             R20 3 1
      511 SETTABLEKS                       R20 R19 K52 ["text"]
      513 NEWCLOSURE                       R20 P4
      514 CAPTURE                          VAL R2
      515 CAPTURE                          VAL R0
      516 SETTABLEKS                       R20 R19 K53 ["onActivated"]
      518 SETTABLEKS                       R19 R18 K23 ["secondaryAction"]
      520 JUMPIFNOT                        R5 ; [+14]
      521 DUPTABLE                         R19 K127 [{["text"], ["testId"] = "MeshGenAccept", ["onActivated"]}]
      522 LOADK                            R22 K63 ["MeshGenPanel"]
      523 LOADK                            R23 K128 ["Accept"]
      524 NAMECALL                         R20 R1 K58 ["getText"]
      526 CALL                             R20 3 1
      527 SETTABLEKS                       R20 R19 K52 ["text"]
      529 NEWCLOSURE                       R20 P5
      530 CAPTURE                          VAL R2
      531 CAPTURE                          VAL R0
      532 SETTABLEKS                       R20 R19 K53 ["onActivated"]
      534 JUMP                             ; [+1]
      535 LOADNIL                          R19
      536 SETTABLEKS                       R19 R18 K24 ["primaryAction"]
      538 SETLIST                          R14 R15 4 [1]
      540 GETTABLEKS                       R16 R2 K3 ["generation"]
      542 JUMPIFNOT                        R16 ; [+2]
      543 LOADK                            R15 K105 ["Completion"]
      544 JUMP                             ; [+14]
      545 GETTABLEKS                       R16 R2 K129 ["isNamingParts"]
      547 JUMPIFNOT                        R16 ; [+2]
      548 LOADK                            R15 K82 ["Parts"]
      549 JUMP                             ; [+9]
      550 GETTABLEKS                       R17 R2 K8 ["referenceSlots"]
      552 LENGTH                           R16 R17
      553 LOADN                            R17 0
      554 JUMPIFNOTLT                      R17 R16 ; [+3]
      556 LOADK                            R15 K66 ["Reference"]
      557 JUMP                             ; [+1]
      558 LOADK                            R15 K18 ["Prompt"]
      559 GETUPVAL                         R16 0
      560 GETTABLEKS                       R16 R16 K28 ["createElement"]
      562 GETUPVAL                         R17 16
      563 DUPTABLE                         R18 K138 [{["key"], ["pages"], ["initialPageName"], ["onClose"], ["closeTestId"] = "MeshGenClose", ["backTestId"] = "MeshGenBack", ["LayoutOrder"]}]
      564 SETTABLEKS                       R15 R18 K130 ["key"]
      566 SETTABLEKS                       R14 R18 K131 ["pages"]
      568 SETTABLEKS                       R15 R18 K132 ["initialPageName"]
      570 GETTABLEKS                       R19 R0 K133 ["onClose"]
      572 SETTABLEKS                       R19 R18 K133 ["onClose"]
      574 GETTABLEKS                       R19 R0 K35 ["LayoutOrder"]
      576 SETTABLEKS                       R19 R18 K35 ["LayoutOrder"]
      578 CALL                             R16 2 -1
      579 RETURN                           R16 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       30 GETTABLEKS                       R3 R3 K11 ["Localization"]
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K12 ["Src"]
       36 GETTABLEKS                       R5 R5 K13 ["Util"]
       38 GETTABLEKS                       R5 R5 K14 ["as"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K12 ["Src"]
       45 GETTABLEKS                       R6 R6 K13 ["Util"]
       47 GETTABLEKS                       R6 R6 K15 ["MeshGenViewModel"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K12 ["Src"]
       54 GETTABLEKS                       R7 R7 K16 ["Components"]
       56 GETTABLEKS                       R7 R7 K17 ["BoxPanelTitle"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETIMPORT                        R8 K1 [script]
       63 GETTABLEKS                       R8 R8 K18 ["GenerationErrorContent"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETIMPORT                        R9 K1 [script]
       70 GETTABLEKS                       R9 R9 K19 ["MeshGenCompletionContent"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETIMPORT                        R10 K1 [script]
       77 GETTABLEKS                       R10 R10 K20 ["MeshGenPanelUtils"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETIMPORT                        R11 K1 [script]
       84 GETTABLEKS                       R11 R11 K21 ["PartNamesContent"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K5 [require]
       89 GETTABLEKS                       R12 R0 K12 ["Src"]
       91 GETTABLEKS                       R12 R12 K16 ["Components"]
       93 GETTABLEKS                       R12 R12 K22 ["ReferenceFailureContent"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K5 [require]
       98 GETIMPORT                        R13 K1 [script]
      100 GETTABLEKS                       R13 R13 K23 ["ElapsedTime"]
      102 CALL                             R12 1 1
      103 GETIMPORT                        R13 K5 [require]
      105 GETIMPORT                        R14 K1 [script]
      107 GETTABLEKS                       R14 R14 K24 ["PromptContent"]
      109 CALL                             R13 1 1
      110 GETIMPORT                        R14 K5 [require]
      112 GETIMPORT                        R15 K1 [script]
      114 GETTABLEKS                       R15 R15 K25 ["PromptOptions"]
      116 CALL                             R14 1 1
      117 GETIMPORT                        R15 K5 [require]
      119 GETTABLEKS                       R16 R0 K12 ["Src"]
      121 GETTABLEKS                       R16 R16 K16 ["Components"]
      123 GETTABLEKS                       R16 R16 K26 ["TextureGenPanel"]
      125 GETTABLEKS                       R16 R16 K27 ["ImagePreviewRow"]
      127 CALL                             R15 1 1
      128 GETTABLEKS                       R16 R1 K16 ["Components"]
      130 GETTABLEKS                       R16 R16 K28 ["ImageAttachments"]
      132 GETTABLEKS                       R17 R1 K16 ["Components"]
      134 GETTABLEKS                       R17 R17 K29 ["PageLayout"]
      136 GETIMPORT                        R18 K32 [UDim2.fromOffset]
      138 LOADN                            R19 96
      139 LOADN                            R20 96
      140 CALL                             R18 2 1
      141 DUPCLOSURE                       R19 K33 [PROTO_0]
      142 DUPCLOSURE                       R20 K34 [PROTO_7]
      143 CAPTURE                          VAL R2
      144 CAPTURE                          VAL R3
      145 CAPTURE                          VAL R4
      146 CAPTURE                          VAL R6
      147 CAPTURE                          VAL R5
      148 CAPTURE                          VAL R9
      149 CAPTURE                          VAL R16
      150 CAPTURE                          VAL R18
      151 CAPTURE                          VAL R13
      152 CAPTURE                          VAL R14
      153 CAPTURE                          VAL R15
      154 CAPTURE                          VAL R11
      155 CAPTURE                          VAL R10
      156 CAPTURE                          VAL R7
      157 CAPTURE                          VAL R8
      158 CAPTURE                          VAL R12
      159 CAPTURE                          VAL R17
      160 RETURN                           R20 1
