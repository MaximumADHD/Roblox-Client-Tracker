PROTO_0:
        0 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+12]
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["onGenerate"]
        5 GETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 GETUPVAL                         R3 4
        8 GETUPVAL                         R5 5
        9 JUMPIFNOT                        R5 ; [+2]
       10 GETUPVAL                         R4 6
       11 JUMP                             ; [+1]
       12 LOADNIL                          R4
       13 CALL                             R0 4 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["onPromptChanged"]
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["onPromptChanged"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["onModelChanged"]
        6 JUMPIFNOT                        R1 ; [+5]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K0 ["onModelChanged"]
       10 MOVE                             R2 R0
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_4:
        0 JUMPIFEQKS                       R0 K0 ["Manual"] ; [+3]
        2 JUMPIFNOTEQKS                    R0 K1 ["Automatic"] ; [+18]
        4 JUMPIFEQKS                       R0 K1 ["Automatic"] ; [+2]
        6 LOADB                            R1 0 +1
        7 LOADB                            R1 1
        8 GETUPVAL                         R2 0
        9 MOVE                             R3 R1
       10 CALL                             R2 1 0
       11 GETUPVAL                         R2 1
       12 GETTABLEKS                       R2 R2 K2 ["onAutoSelectViewChanged"]
       14 JUMPIFNOT                        R2 ; [+130]
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K2 ["onAutoSelectViewChanged"]
       18 MOVE                             R3 R1
       19 CALL                             R2 1 0
       20 RETURN                           R0 0
       21 JUMPIFEQKS                       R0 K3 ["KeepUvYes"] ; [+3]
       23 JUMPIFNOTEQKS                    R0 K4 ["KeepUvNo"] ; [+18]
       25 JUMPIFEQKS                       R0 K3 ["KeepUvYes"] ; [+2]
       27 LOADB                            R1 0 +1
       28 LOADB                            R1 1
       29 GETUPVAL                         R2 2
       30 MOVE                             R3 R1
       31 CALL                             R2 1 0
       32 GETUPVAL                         R2 1
       33 GETTABLEKS                       R2 R2 K5 ["onKeepExistingUvChanged"]
       35 JUMPIFNOT                        R2 ; [+109]
       36 GETUPVAL                         R2 1
       37 GETTABLEKS                       R2 R2 K5 ["onKeepExistingUvChanged"]
       39 MOVE                             R3 R1
       40 CALL                             R2 1 0
       41 RETURN                           R0 0
       42 JUMPIFNOTEQKS                    R0 K6 ["clearPrompt"] ; [+19]
       44 GETUPVAL                         R1 3
       45 GETTABLEKS                       R1 R1 K7 ["getFFlagTexture2ModelSupportBetaFeature"]
       47 CALL                             R1 0 1
       48 JUMPIFNOT                        R1 ; [+13]
       49 GETUPVAL                         R1 4
       50 LOADK                            R2 K8 [""]
       51 CALL                             R1 1 0
       52 GETUPVAL                         R1 1
       53 GETTABLEKS                       R1 R1 K9 ["onPromptChanged"]
       55 JUMPIFNOT                        R1 ; [+89]
       56 GETUPVAL                         R1 1
       57 GETTABLEKS                       R1 R1 K9 ["onPromptChanged"]
       59 LOADK                            R2 K8 [""]
       60 CALL                             R1 1 0
       61 RETURN                           R0 0
       62 JUMPIFNOTEQKS                    R0 K10 ["clearImage"] ; [+15]
       64 GETUPVAL                         R1 3
       65 GETTABLEKS                       R1 R1 K7 ["getFFlagTexture2ModelSupportBetaFeature"]
       67 CALL                             R1 0 1
       68 JUMPIFNOT                        R1 ; [+9]
       69 GETUPVAL                         R1 1
       70 GETTABLEKS                       R1 R1 K11 ["onClearReferenceImage"]
       72 JUMPIFNOT                        R1 ; [+72]
       73 GETUPVAL                         R1 1
       74 GETTABLEKS                       R1 R1 K11 ["onClearReferenceImage"]
       76 CALL                             R1 0 0
       77 RETURN                           R0 0
       78 JUMPIFNOTEQKS                    R0 K12 ["reset"] ; [+66]
       80 GETUPVAL                         R1 3
       81 GETTABLEKS                       R1 R1 K7 ["getFFlagTexture2ModelSupportBetaFeature"]
       83 CALL                             R1 0 1
       84 JUMPIFNOT                        R1 ; [+60]
       85 GETUPVAL                         R1 4
       86 LOADK                            R2 K8 [""]
       87 CALL                             R1 1 0
       88 GETUPVAL                         R1 1
       89 GETTABLEKS                       R1 R1 K9 ["onPromptChanged"]
       91 JUMPIFNOT                        R1 ; [+5]
       92 GETUPVAL                         R1 1
       93 GETTABLEKS                       R1 R1 K9 ["onPromptChanged"]
       95 LOADK                            R2 K8 [""]
       96 CALL                             R1 1 0
       97 GETUPVAL                         R1 5
       98 GETUPVAL                         R2 6
       99 GETTABLEKS                       R2 R2 K13 ["Constants"]
      101 GETTABLEKS                       R2 R2 K14 ["DEFAULT_TEXTURE_GEN_MODEL"]
      103 CALL                             R1 1 0
      104 GETUPVAL                         R1 1
      105 GETTABLEKS                       R1 R1 K15 ["onModelChanged"]
      107 JUMPIFNOT                        R1 ; [+9]
      108 GETUPVAL                         R1 1
      109 GETTABLEKS                       R1 R1 K15 ["onModelChanged"]
      111 GETUPVAL                         R2 6
      112 GETTABLEKS                       R2 R2 K13 ["Constants"]
      114 GETTABLEKS                       R2 R2 K14 ["DEFAULT_TEXTURE_GEN_MODEL"]
      116 CALL                             R1 1 0
      117 GETUPVAL                         R1 7
      118 JUMPIFNOT                        R1 ; [+12]
      119 GETUPVAL                         R1 0
      120 LOADB                            R2 1
      121 CALL                             R1 1 0
      122 GETUPVAL                         R1 1
      123 GETTABLEKS                       R1 R1 K2 ["onAutoSelectViewChanged"]
      125 JUMPIFNOT                        R1 ; [+5]
      126 GETUPVAL                         R1 1
      127 GETTABLEKS                       R1 R1 K2 ["onAutoSelectViewChanged"]
      129 LOADB                            R2 1
      130 CALL                             R1 1 0
      131 GETUPVAL                         R1 8
      132 JUMPIFNOT                        R1 ; [+12]
      133 GETUPVAL                         R1 2
      134 LOADB                            R2 0
      135 CALL                             R1 1 0
      136 GETUPVAL                         R1 1
      137 GETTABLEKS                       R1 R1 K5 ["onKeepExistingUvChanged"]
      139 JUMPIFNOT                        R1 ; [+5]
      140 GETUPVAL                         R1 1
      141 GETTABLEKS                       R1 R1 K5 ["onKeepExistingUvChanged"]
      143 LOADB                            R2 0
      144 CALL                             R1 1 0
      145 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useState"]
       10 GETTABLEKS                       R4 R0 K4 ["initialPrompt"]
       12 ORK                              R3 R4 K3 [""]
       13 CALL                             R2 1 2
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K2 ["useState"]
       17 GETTABLEKS                       R5 R0 K5 ["initialModel"]
       19 JUMPIF                           R5 ; [+5]
       20 GETUPVAL                         R5 2
       21 GETTABLEKS                       R5 R5 K6 ["Constants"]
       23 GETTABLEKS                       R5 R5 K7 ["DEFAULT_TEXTURE_GEN_MODEL"]
       25 CALL                             R4 1 2
       26 GETUPVAL                         R6 0
       27 GETTABLEKS                       R6 R6 K2 ["useState"]
       29 GETTABLEKS                       R8 R0 K8 ["initialAutoSelectView"]
       31 JUMPIFEQKB                       R8 TRUE ; [+2]
       33 LOADB                            R7 0 +1
       34 LOADB                            R7 1
       35 CALL                             R6 1 2
       36 GETUPVAL                         R8 0
       37 GETTABLEKS                       R8 R8 K2 ["useState"]
       39 GETTABLEKS                       R10 R0 K9 ["initialKeepExistingUv"]
       41 JUMPIFEQKB                       R10 TRUE ; [+2]
       43 LOADB                            R9 0 +1
       44 LOADB                            R9 1
       45 CALL                             R8 1 2
       46 GETUPVAL                         R10 3
       47 GETTABLEKS                       R10 R10 K10 ["createNextOrder"]
       49 CALL                             R10 0 1
       50 GETUPVAL                         R12 4
       51 GETTABLEKS                       R12 R12 K11 ["getFFlagGen3dMeshGen"]
       53 CALL                             R12 0 1
       54 NOT                              R11 R12
       55 JUMPIF                           R11 ; [+13]
       56 GETUPVAL                         R12 2
       57 GETTABLEKS                       R12 R12 K6 ["Constants"]
       59 GETTABLEKS                       R12 R12 K12 ["Enums"]
       61 GETTABLEKS                       R12 R12 K13 ["TextureGenModel"]
       63 GETTABLEKS                       R12 R12 K14 ["RbxTexture2"]
       65 JUMPIFNOTEQ                      R4 R12 ; [+2]
       67 LOADB                            R11 0 +1
       68 LOADB                            R11 1
       69 MOVE                             R12 R6
       70 JUMPIF                           R12 ; [+1]
       71 NOT                              R12 R11
       72 GETTABLEKS                       R13 R0 K15 ["referenceImage"]
       74 JUMPIFNOT                        R13 ; [+3]
       75 GETTABLEKS                       R14 R13 K16 ["status"]
       77 JUMP                             ; [+1]
       78 LOADK                            R14 K17 ["None"]
       79 JUMPIFEQKNIL                     R13 ; [+6]
       81 JUMPIFNOTEQKS                    R14 K18 ["Ready"] ; [+4]
       83 GETTABLEKS                       R15 R13 K19 ["imageId"]
       85 JUMP                             ; [+1]
       86 LOADNIL                          R15
       87 JUMPIFNOTEQKS                    R14 K20 ["Failed"] ; [+5]
       89 JUMPIFNOT                        R13 ; [+3]
       90 GETTABLEKS                       R16 R13 K21 ["errorMessage"]
       92 JUMP                             ; [+1]
       93 LOADNIL                          R16
       94 JUMPIFNOTEQKNIL                  R15 ; [+2]
       96 LOADB                            R17 0 +1
       97 LOADB                            R17 1
       98 GETTABLEKS                       R19 R0 K22 ["disabled"]
      100 JUMPIFNOTEQKB                    R19 TRUE ; [+2]
      102 LOADB                            R18 0 +1
      103 LOADB                            R18 1
      104 JUMPIFEQKS                       R14 K23 ["Loading"] ; [+2]
      106 LOADB                            R19 0 +1
      107 LOADB                            R19 1
      108 LOADB                            R20 1
      109 GETTABLEKS                       R21 R0 K22 ["disabled"]
      111 JUMPIFEQKB                       R21 TRUE ; [+7]
      113 MOVE                             R20 R19
      114 JUMPIF                           R20 ; [+4]
      115 LOADB                            R20 0
      116 JUMPIFNOTEQKS                    R2 K3 [""] ; [+2]
      118 NOT                              R20 R17
      119 GETUPVAL                         R21 2
      120 GETTABLEKS                       R21 R21 K24 ["getFFlagGen3dTextureGenBatchedPreview"]
      122 CALL                             R21 0 1
      123 JUMPIFNOT                        R21 ; [+6]
      124 GETTABLEKS                       R22 R0 K25 ["onAutoSelectViewChanged"]
      126 JUMPIFNOTEQKNIL                  R22 ; [+2]
      128 LOADB                            R21 0 +1
      129 LOADB                            R21 1
      130 GETUPVAL                         R22 2
      131 GETTABLEKS                       R22 R22 K26 ["getFFlagGen3dTextureGenKeepExistingUv"]
      133 CALL                             R22 0 1
      134 JUMPIFNOT                        R22 ; [+6]
      135 GETTABLEKS                       R23 R0 K27 ["onKeepExistingUvChanged"]
      137 JUMPIFNOTEQKNIL                  R23 ; [+2]
      139 LOADB                            R22 0 +1
      140 LOADB                            R22 1
      141 GETUPVAL                         R23 0
      142 GETTABLEKS                       R23 R23 K28 ["useCallback"]
      144 NEWCLOSURE                       R24 P0
      145 CAPTURE                          VAL R20
      146 CAPTURE                          VAL R0
      147 CAPTURE                          VAL R2
      148 CAPTURE                          VAL R4
      149 CAPTURE                          VAL R12
      150 CAPTURE                          VAL R22
      151 CAPTURE                          VAL R8
      152 NEWTABLE                         R25 0 7
      154 MOVE                             R26 R20
      155 MOVE                             R27 R2
      156 MOVE                             R28 R4
      157 MOVE                             R29 R12
      158 MOVE                             R30 R22
      159 MOVE                             R31 R8
      160 GETTABLEKS                       R32 R0 K29 ["onGenerate"]
      162 SETLIST                          R25 R26 7 [1]
      164 CALL                             R23 2 1
      165 LOADK                            R26 K30 ["TextureGen"]
      166 LOADK                            R27 K31 ["ViewManual"]
      167 NAMECALL                         R24 R1 K32 ["getText"]
      169 CALL                             R24 3 1
      170 LOADK                            R27 K30 ["TextureGen"]
      171 LOADK                            R28 K33 ["ViewAutomatic"]
      172 NAMECALL                         R25 R1 K32 ["getText"]
      174 CALL                             R25 3 1
      175 JUMPIFNOT                        R12 ; [+2]
      176 MOVE                             R26 R25
      177 JUMP                             ; [+1]
      178 MOVE                             R26 R24
      179 LOADK                            R29 K30 ["TextureGen"]
      180 LOADK                            R30 K34 ["KeepExistingUvYes"]
      181 NAMECALL                         R27 R1 K32 ["getText"]
      183 CALL                             R27 3 1
      184 LOADK                            R30 K30 ["TextureGen"]
      185 LOADK                            R31 K35 ["KeepExistingUvNo"]
      186 NAMECALL                         R28 R1 K32 ["getText"]
      188 CALL                             R28 3 1
      189 JUMPIFNOT                        R8 ; [+2]
      190 MOVE                             R29 R27
      191 JUMP                             ; [+1]
      192 MOVE                             R29 R28
      193 NEWTABLE                         R30 0 0
      195 JUMPIFNOT                        R21 ; [+49]
      196 DUPTABLE                         R33 K40 [{["id"] = "viewSelection", ["text"], ["items"]}]
      197 LOADK                            R36 K30 ["TextureGen"]
      198 LOADK                            R37 K41 ["MoreViewSelection"]
      199 DUPTABLE                         R38 K43 [{"mode"}]
      200 SETTABLEKS                       R26 R38 K42 ["mode"]
      202 NAMECALL                         R34 R1 K32 ["getText"]
      204 CALL                             R34 4 1
      205 SETTABLEKS                       R34 R33 K38 ["text"]
      207 NEWTABLE                         R34 0 2
      209 DUPTABLE                         R35 K47 [{["id"] = "Manual", ["text"], ["isChecked"], ["isDisabled"]}]
      210 GETUPVAL                         R37 4
      211 GETTABLEKS                       R37 R37 K11 ["getFFlagGen3dMeshGen"]
      213 CALL                             R37 0 1
      214 JUMPIFNOT                        R37 ; [+6]
      215 LOADK                            R38 K30 ["TextureGen"]
      216 LOADK                            R39 K48 ["ViewManualFastOnly"]
      217 NAMECALL                         R36 R1 K32 ["getText"]
      219 CALL                             R36 3 1
      220 JUMP                             ; [+1]
      221 MOVE                             R36 R24
      222 SETTABLEKS                       R36 R35 K38 ["text"]
      224 NOT                              R36 R12
      225 SETTABLEKS                       R36 R35 K45 ["isChecked"]
      227 NOT                              R36 R11
      228 SETTABLEKS                       R36 R35 K46 ["isDisabled"]
      230 DUPTABLE                         R36 K51 [{["id"] = "Automatic", ["text"], ["isChecked"], ["isDisabled"] = False}]
      231 SETTABLEKS                       R25 R36 K38 ["text"]
      233 SETTABLEKS                       R12 R36 K45 ["isChecked"]
      235 SETLIST                          R34 R35 2 [1]
      237 SETTABLEKS                       R34 R33 K39 ["items"]
      239 FASTCALL2                        TABLE_INSERT R30 R33 ; [+4]
      241 MOVE                             R32 R30
      242 GETIMPORT                        R31 K54 [table.insert]
      244 CALL                             R31 2 0
      245 JUMPIFNOT                        R22 ; [+34]
      246 DUPTABLE                         R33 K56 [{["id"] = "keepExistingUv", ["text"], ["items"]}]
      247 LOADK                            R36 K30 ["TextureGen"]
      248 LOADK                            R37 K57 ["MoreKeepExistingUv"]
      249 DUPTABLE                         R38 K59 [{"value"}]
      250 SETTABLEKS                       R29 R38 K58 ["value"]
      252 NAMECALL                         R34 R1 K32 ["getText"]
      254 CALL                             R34 4 1
      255 SETTABLEKS                       R34 R33 K38 ["text"]
      257 NEWTABLE                         R34 0 2
      259 DUPTABLE                         R35 K61 [{["id"] = "KeepUvYes", ["text"], ["isChecked"]}]
      260 SETTABLEKS                       R27 R35 K38 ["text"]
      262 SETTABLEKS                       R8 R35 K45 ["isChecked"]
      264 DUPTABLE                         R36 K63 [{["id"] = "KeepUvNo", ["text"], ["isChecked"]}]
      265 SETTABLEKS                       R28 R36 K38 ["text"]
      267 NOT                              R37 R8
      268 SETTABLEKS                       R37 R36 K45 ["isChecked"]
      270 SETLIST                          R34 R35 2 [1]
      272 SETTABLEKS                       R34 R33 K39 ["items"]
      274 FASTCALL2                        TABLE_INSERT R30 R33 ; [+4]
      276 MOVE                             R32 R30
      277 GETIMPORT                        R31 K54 [table.insert]
      279 CALL                             R31 2 0
      280 GETUPVAL                         R31 4
      281 GETTABLEKS                       R31 R31 K64 ["getFFlagTexture2ModelSupportBetaFeature"]
      283 CALL                             R31 0 1
      284 JUMPIFNOT                        R31 ; [+50]
      285 NEWTABLE                         R31 0 3
      287 DUPTABLE                         R32 K66 [{["id"] = "clearPrompt", ["text"], ["isDisabled"]}]
      288 LOADK                            R35 K30 ["TextureGen"]
      289 LOADK                            R36 K67 ["MoreClearPrompt"]
      290 NAMECALL                         R33 R1 K32 ["getText"]
      292 CALL                             R33 3 1
      293 SETTABLEKS                       R33 R32 K38 ["text"]
      295 JUMPIFEQKS                       R2 K3 [""] ; [+2]
      297 LOADB                            R33 0 +1
      298 LOADB                            R33 1
      299 SETTABLEKS                       R33 R32 K46 ["isDisabled"]
      301 DUPTABLE                         R33 K69 [{["id"] = "clearImage", ["text"], ["isDisabled"]}]
      302 LOADK                            R36 K30 ["TextureGen"]
      303 LOADK                            R37 K70 ["MoreRemoveImage"]
      304 NAMECALL                         R34 R1 K32 ["getText"]
      306 CALL                             R34 3 1
      307 SETTABLEKS                       R34 R33 K38 ["text"]
      309 NOT                              R34 R17
      310 SETTABLEKS                       R34 R33 K46 ["isDisabled"]
      312 DUPTABLE                         R34 K72 [{["id"] = "reset", ["text"]}]
      313 LOADK                            R37 K30 ["TextureGen"]
      314 LOADK                            R38 K73 ["MoreResetOptions"]
      315 NAMECALL                         R35 R1 K32 ["getText"]
      317 CALL                             R35 3 1
      318 SETTABLEKS                       R35 R34 K38 ["text"]
      320 SETLIST                          R31 R32 3 [1]
      322 MOVE                             R32 R31
      323 LOADNIL                          R33
      324 LOADNIL                          R34
      325 FORGPREP                         R32
      326 FASTCALL2                        TABLE_INSERT R30 R36 ; [+5]
      328 MOVE                             R38 R30
      329 MOVE                             R39 R36
      330 GETIMPORT                        R37 K54 [table.insert]
      332 CALL                             R37 2 0
      333 FORGLOOP                         R32 2 ; [-8]
      335 JUMPIFNOT                        R17 ; [+6]
      336 LOADK                            R33 K30 ["TextureGen"]
      337 LOADK                            R34 K74 ["InputPromptIgnoredWithImage"]
      338 NAMECALL                         R31 R1 K32 ["getText"]
      340 CALL                             R31 3 1
      341 JUMP                             ; [+5]
      342 LOADK                            R33 K30 ["TextureGen"]
      343 LOADK                            R34 K75 ["InputPromptTitle"]
      344 NAMECALL                         R31 R1 K32 ["getText"]
      346 CALL                             R31 3 1
      347 NEWCLOSURE                       R32 P1
      348 CAPTURE                          VAL R3
      349 CAPTURE                          VAL R0
      350 GETUPVAL                         R33 0
      351 GETTABLEKS                       R33 R33 K76 ["createElement"]
      353 GETUPVAL                         R34 5
      354 GETTABLEKS                       R34 R34 K77 ["View"]
      356 DUPTABLE                         R35 K81 [{["tag"] = "col gap-small size-full-0 auto-y", ["LayoutOrder"]}]
      357 GETTABLEKS                       R36 R0 K80 ["LayoutOrder"]
      359 SETTABLEKS                       R36 R35 K80 ["LayoutOrder"]
      361 DUPTABLE                         R36 K86 [{"Prompt", "Attachment", "ReferenceImageError", "Actions"}]
      362 GETUPVAL                         R37 0
      363 GETTABLEKS                       R37 R37 K76 ["createElement"]
      365 GETUPVAL                         R38 6
      366 GETTABLEKS                       R38 R38 K87 ["Component"]
      368 DUPTABLE                         R39 K99 [{["LayoutOrder"], ["label"] = "", ["text"], ["placeholder"], ["onChanged"], ["onSubmit"], ["isDisabled"], ["numLines"] = 2, ["size"], ["variant"], ["width"], ["testId"] = "TextureGenPrompt"}]
      369 MOVE                             R40 R10
      370 CALL                             R40 0 1
      371 SETTABLEKS                       R40 R39 K80 ["LayoutOrder"]
      373 SETTABLEKS                       R2 R39 K38 ["text"]
      375 SETTABLEKS                       R31 R39 K89 ["placeholder"]
      377 SETTABLEKS                       R32 R39 K90 ["onChanged"]
      379 JUMPIFNOT                        R20 ; [+2]
      380 LOADNIL                          R40
      381 JUMP                             ; [+1]
      382 MOVE                             R40 R23
      383 SETTABLEKS                       R40 R39 K91 ["onSubmit"]
      385 GETTABLEKS                       R41 R0 K22 ["disabled"]
      387 JUMPIFEQKB                       R41 TRUE ; [+2]
      389 LOADB                            R40 0 +1
      390 LOADB                            R40 1
      391 SETTABLEKS                       R40 R39 K46 ["isDisabled"]
      393 GETUPVAL                         R40 5
      394 GETTABLEKS                       R40 R40 K12 ["Enums"]
      396 GETTABLEKS                       R40 R40 K100 ["InputSize"]
      398 GETTABLEKS                       R40 R40 K101 ["XSmall"]
      400 SETTABLEKS                       R40 R39 K94 ["size"]
      402 GETUPVAL                         R40 5
      403 GETTABLEKS                       R40 R40 K12 ["Enums"]
      405 GETTABLEKS                       R40 R40 K102 ["InputVariant"]
      407 GETTABLEKS                       R40 R40 K103 ["Utility"]
      409 SETTABLEKS                       R40 R39 K95 ["variant"]
      411 GETIMPORT                        R40 K106 [UDim.new]
      413 LOADN                            R41 1
      414 LOADN                            R42 -32
      415 CALL                             R40 2 1
      416 SETTABLEKS                       R40 R39 K96 ["width"]
      418 CALL                             R37 2 1
      419 SETTABLEKS                       R37 R36 K82 ["Prompt"]
      421 JUMPIF                           R17 ; [+1]
      422 JUMPIFNOT                        R19 ; [+32]
      423 GETUPVAL                         R37 0
      424 GETTABLEKS                       R37 R37 K76 ["createElement"]
      426 GETUPVAL                         R38 7
      427 DUPTABLE                         R39 K109 [{"imageId", "isLoading", "onRemove", "disabled", "LayoutOrder"}]
      428 SETTABLEKS                       R15 R39 K19 ["imageId"]
      430 SETTABLEKS                       R19 R39 K107 ["isLoading"]
      432 GETTABLEKS                       R40 R0 K110 ["onClearReferenceImage"]
      434 JUMPIF                           R40 ; [+1]
      435 GETUPVAL                         R40 8
      436 SETTABLEKS                       R40 R39 K108 ["onRemove"]
      438 GETTABLEKS                       R40 R0 K22 ["disabled"]
      440 SETTABLEKS                       R40 R39 K22 ["disabled"]
      442 GETUPVAL                         R41 4
      443 GETTABLEKS                       R41 R41 K11 ["getFFlagGen3dMeshGen"]
      445 CALL                             R41 0 1
      446 JUMPIFNOT                        R41 ; [+2]
      447 LOADN                            R40 0
      448 JUMP                             ; [+2]
      449 MOVE                             R40 R10
      450 CALL                             R40 0 1
      451 SETTABLEKS                       R40 R39 K80 ["LayoutOrder"]
      453 CALL                             R37 2 1
      454 JUMP                             ; [+1]
      455 LOADNIL                          R37
      456 SETTABLEKS                       R37 R36 K83 ["Attachment"]
      458 JUMPIFNOT                        R16 ; [+15]
      459 GETUPVAL                         R37 0
      460 GETTABLEKS                       R37 R37 K76 ["createElement"]
      462 GETUPVAL                         R38 5
      463 GETTABLEKS                       R38 R38 K111 ["Text"]
      465 DUPTABLE                         R39 K113 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert"}]
      466 MOVE                             R40 R10
      467 CALL                             R40 0 1
      468 SETTABLEKS                       R40 R39 K80 ["LayoutOrder"]
      470 SETTABLEKS                       R16 R39 K111 ["Text"]
      472 CALL                             R37 2 1
      473 JUMP                             ; [+1]
      474 LOADNIL                          R37
      475 SETTABLEKS                       R37 R36 K84 ["ReferenceImageError"]
      477 GETUPVAL                         R37 0
      478 GETTABLEKS                       R37 R37 K76 ["createElement"]
      480 GETUPVAL                         R38 5
      481 GETTABLEKS                       R38 R38 K77 ["View"]
      483 DUPTABLE                         R39 K115 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y"}]
      484 MOVE                             R40 R10
      485 CALL                             R40 0 1
      486 SETTABLEKS                       R40 R39 K80 ["LayoutOrder"]
      488 DUPTABLE                         R40 K122 [{"Add", "Quality", "Spacer", "More", "Cancel", "Generate"}]
      489 JUMPIF                           R17 ; [+50]
      490 GETUPVAL                         R41 0
      491 GETTABLEKS                       R41 R41 K76 ["createElement"]
      493 GETUPVAL                         R42 5
      494 GETTABLEKS                       R42 R42 K123 ["IconButton"]
      496 DUPTABLE                         R43 K128 [{["LayoutOrder"] = 0, ["icon"], ["onActivated"], ["isLoading"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "ReferenceImageUpload"}]
      497 DUPTABLE                         R44 K130 [{"name"}]
      498 GETUPVAL                         R45 5
      499 GETTABLEKS                       R45 R45 K12 ["Enums"]
      501 GETTABLEKS                       R45 R45 K131 ["IconName"]
      503 GETTABLEKS                       R45 R45 K132 ["PlusLarge"]
      505 SETTABLEKS                       R45 R44 K129 ["name"]
      507 SETTABLEKS                       R44 R43 K125 ["icon"]
      509 GETTABLEKS                       R44 R0 K133 ["onPickReferenceImage"]
      511 JUMPIF                           R44 ; [+1]
      512 GETUPVAL                         R44 8
      513 SETTABLEKS                       R44 R43 K126 ["onActivated"]
      515 SETTABLEKS                       R19 R43 K107 ["isLoading"]
      517 NOT                              R44 R18
      518 SETTABLEKS                       R44 R43 K46 ["isDisabled"]
      520 GETUPVAL                         R44 5
      521 GETTABLEKS                       R44 R44 K12 ["Enums"]
      523 GETTABLEKS                       R44 R44 K100 ["InputSize"]
      525 GETTABLEKS                       R44 R44 K134 ["Small"]
      527 SETTABLEKS                       R44 R43 K94 ["size"]
      529 GETUPVAL                         R44 5
      530 GETTABLEKS                       R44 R44 K12 ["Enums"]
      532 GETTABLEKS                       R44 R44 K135 ["ButtonVariant"]
      534 GETTABLEKS                       R44 R44 K103 ["Utility"]
      536 SETTABLEKS                       R44 R43 K95 ["variant"]
      538 CALL                             R41 2 1
      539 JUMP                             ; [+1]
      540 LOADNIL                          R41
      541 SETTABLEKS                       R41 R40 K116 ["Add"]
      543 GETUPVAL                         R41 0
      544 GETTABLEKS                       R41 R41 K76 ["createElement"]
      546 GETUPVAL                         R42 9
      547 DUPTABLE                         R43 K140 [{["LayoutOrder"] = 1, ["model"], ["onModelChanged"], ["disabled"], ["testId"] = "TextureGenQuality"}]
      548 SETTABLEKS                       R4 R43 K137 ["model"]
      550 NEWCLOSURE                       R44 P2
      551 CAPTURE                          VAL R5
      552 CAPTURE                          VAL R0
      553 SETTABLEKS                       R44 R43 K138 ["onModelChanged"]
      555 NOT                              R44 R18
      556 SETTABLEKS                       R44 R43 K22 ["disabled"]
      558 CALL                             R41 2 1
      559 SETTABLEKS                       R41 R40 K117 ["Quality"]
      561 GETUPVAL                         R41 0
      562 GETTABLEKS                       R41 R41 K76 ["createElement"]
      564 GETUPVAL                         R42 5
      565 GETTABLEKS                       R42 R42 K77 ["View"]
      567 DUPTABLE                         R43 K143 [{["LayoutOrder"] = 4, ["tag"] = "fill"}]
      568 CALL                             R41 2 1
      569 SETTABLEKS                       R41 R40 K118 ["Spacer"]
      571 JUMPIF                           R21 ; [+1]
      572 JUMPIFNOT                        R22 ; [+24]
      573 GETUPVAL                         R41 0
      574 GETTABLEKS                       R41 R41 K76 ["createElement"]
      576 GETUPVAL                         R42 10
      577 DUPTABLE                         R43 K145 [{["LayoutOrder"] = 2, ["items"], ["onActivated"], ["disabled"], ["testId"] = "TextureGenMore"}]
      578 SETTABLEKS                       R30 R43 K39 ["items"]
      580 NEWCLOSURE                       R44 P3
      581 CAPTURE                          VAL R7
      582 CAPTURE                          VAL R0
      583 CAPTURE                          VAL R9
      584 CAPTURE                          UPVAL U4
      585 CAPTURE                          VAL R3
      586 CAPTURE                          VAL R5
      587 CAPTURE                          UPVAL U2
      588 CAPTURE                          VAL R21
      589 CAPTURE                          VAL R22
      590 SETTABLEKS                       R44 R43 K126 ["onActivated"]
      592 NOT                              R44 R18
      593 SETTABLEKS                       R44 R43 K22 ["disabled"]
      595 CALL                             R41 2 1
      596 JUMP                             ; [+1]
      597 LOADNIL                          R41
      598 SETTABLEKS                       R41 R40 K119 ["More"]
      600 GETTABLEKS                       R42 R0 K146 ["onCancel"]
      602 JUMPIFNOT                        R42 ; [+38]
      603 GETUPVAL                         R41 0
      604 GETTABLEKS                       R41 R41 K76 ["createElement"]
      606 GETUPVAL                         R42 5
      607 GETTABLEKS                       R42 R42 K147 ["Button"]
      609 DUPTABLE                         R43 K150 [{["LayoutOrder"] = 7, ["text"], ["onActivated"], ["variant"], ["size"], ["testId"] = "TextureGenCancel"}]
      610 LOADK                            R46 K151 ["Common"]
      611 LOADK                            R47 K120 ["Cancel"]
      612 NAMECALL                         R44 R1 K32 ["getText"]
      614 CALL                             R44 3 1
      615 SETTABLEKS                       R44 R43 K38 ["text"]
      617 GETTABLEKS                       R44 R0 K146 ["onCancel"]
      619 SETTABLEKS                       R44 R43 K126 ["onActivated"]
      621 GETUPVAL                         R44 5
      622 GETTABLEKS                       R44 R44 K12 ["Enums"]
      624 GETTABLEKS                       R44 R44 K135 ["ButtonVariant"]
      626 GETTABLEKS                       R44 R44 K152 ["Standard"]
      628 SETTABLEKS                       R44 R43 K95 ["variant"]
      630 GETUPVAL                         R44 5
      631 GETTABLEKS                       R44 R44 K12 ["Enums"]
      633 GETTABLEKS                       R44 R44 K100 ["InputSize"]
      635 GETTABLEKS                       R44 R44 K101 ["XSmall"]
      637 SETTABLEKS                       R44 R43 K94 ["size"]
      639 CALL                             R41 2 1
      640 JUMP                             ; [+1]
      641 LOADNIL                          R41
      642 SETTABLEKS                       R41 R40 K120 ["Cancel"]
      644 GETUPVAL                         R41 0
      645 GETTABLEKS                       R41 R41 K76 ["createElement"]
      647 GETUPVAL                         R42 5
      648 GETTABLEKS                       R42 R42 K147 ["Button"]
      650 DUPTABLE                         R43 K155 [{["LayoutOrder"] = 8, ["text"], ["onActivated"], ["isDisabled"], ["variant"], ["size"], ["testId"] = "TextureGenGenerate"}]
      651 GETTABLEKS                       R44 R0 K156 ["submitText"]
      653 JUMPIF                           R44 ; [+5]
      654 LOADK                            R46 K30 ["TextureGen"]
      655 LOADK                            R47 K157 ["InputPreview"]
      656 NAMECALL                         R44 R1 K32 ["getText"]
      658 CALL                             R44 3 1
      659 SETTABLEKS                       R44 R43 K38 ["text"]
      661 SETTABLEKS                       R23 R43 K126 ["onActivated"]
      663 SETTABLEKS                       R20 R43 K46 ["isDisabled"]
      665 GETUPVAL                         R44 5
      666 GETTABLEKS                       R44 R44 K12 ["Enums"]
      668 GETTABLEKS                       R44 R44 K135 ["ButtonVariant"]
      670 GETTABLEKS                       R44 R44 K158 ["Emphasis"]
      672 SETTABLEKS                       R44 R43 K95 ["variant"]
      674 GETUPVAL                         R44 5
      675 GETTABLEKS                       R44 R44 K12 ["Enums"]
      677 GETTABLEKS                       R44 R44 K100 ["InputSize"]
      679 GETTABLEKS                       R44 R44 K101 ["XSmall"]
      681 SETTABLEKS                       R44 R43 K94 ["size"]
      683 CALL                             R41 2 1
      684 SETTABLEKS                       R41 R40 K121 ["Generate"]
      686 CALL                             R37 3 1
      687 SETTABLEKS                       R37 R36 K85 ["Actions"]
      689 CALL                             R33 3 -1
      690 RETURN                           R33 -1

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
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R4 R4 K11 ["Contexts"]
       37 GETTABLEKS                       R4 R4 K12 ["Localization"]
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Packages"]
       43 GETTABLEKS                       R6 R6 K13 ["Gen3dCore"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K14 ["Src"]
       50 GETTABLEKS                       R7 R7 K15 ["Types"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K14 ["Src"]
       57 GETTABLEKS                       R8 R8 K16 ["CoreGuiComponents"]
       59 GETTABLEKS                       R8 R8 K17 ["ComposerMenu"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETIMPORT                        R9 K1 [script]
       66 GETTABLEKS                       R9 R9 K18 ["Parent"]
       68 GETTABLEKS                       R9 R9 K19 ["ModelMenu"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K14 ["Src"]
       75 GETTABLEKS                       R10 R10 K20 ["Components"]
       77 GETTABLEKS                       R10 R10 K21 ["PromptTextArea"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K5 [require]
       82 GETIMPORT                        R11 K1 [script]
       84 GETTABLEKS                       R11 R11 K18 ["Parent"]
       86 GETTABLEKS                       R11 R11 K22 ["ReferenceImageThumbnail"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K23 ["Bin"]
       93 GETTABLEKS                       R12 R12 K24 ["Common"]
       95 GETTABLEKS                       R12 R12 K25 ["defineLuaFlags"]
       97 CALL                             R11 1 1
       98 DUPCLOSURE                       R12 K26 [PROTO_0]
       99 DUPCLOSURE                       R13 K27 [PROTO_5]
      100 CAPTURE                          VAL R1
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R5
      103 CAPTURE                          VAL R2
      104 CAPTURE                          VAL R11
      105 CAPTURE                          VAL R3
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R10
      108 CAPTURE                          VAL R12
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R7
      111 RETURN                           R13 1
