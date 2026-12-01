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
        0 GETTABLEKS                       R1 R0 K0 ["Text"]
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R1
        4 CALL                             R2 1 0
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["onPromptChanged"]
        8 JUMPIFNOT                        R2 ; [+5]
        9 GETUPVAL                         R2 1
       10 GETTABLEKS                       R2 R2 K1 ["onPromptChanged"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_4:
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

PROTO_5:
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
       14 JUMPIFNOT                        R2 ; [+134]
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
       35 JUMPIFNOT                        R2 ; [+113]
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
       55 JUMPIFNOT                        R1 ; [+93]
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
       72 JUMPIFNOT                        R1 ; [+76]
       73 GETUPVAL                         R1 1
       74 GETTABLEKS                       R1 R1 K11 ["onClearReferenceImage"]
       76 CALL                             R1 0 0
       77 RETURN                           R0 0
       78 JUMPIFNOTEQKS                    R0 K12 ["reset"] ; [+70]
       80 GETUPVAL                         R1 3
       81 GETTABLEKS                       R1 R1 K7 ["getFFlagTexture2ModelSupportBetaFeature"]
       83 CALL                             R1 0 1
       84 JUMPIFNOT                        R1 ; [+64]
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
      118 JUMPIFNOT                        R1 ; [+16]
      119 GETUPVAL                         R1 3
      120 GETTABLEKS                       R1 R1 K16 ["getFFlagTextureGenAutoSelectView"]
      122 CALL                             R1 0 1
      123 GETUPVAL                         R2 0
      124 MOVE                             R3 R1
      125 CALL                             R2 1 0
      126 GETUPVAL                         R2 1
      127 GETTABLEKS                       R2 R2 K2 ["onAutoSelectViewChanged"]
      129 JUMPIFNOT                        R2 ; [+5]
      130 GETUPVAL                         R2 1
      131 GETTABLEKS                       R2 R2 K2 ["onAutoSelectViewChanged"]
      133 MOVE                             R3 R1
      134 CALL                             R2 1 0
      135 GETUPVAL                         R1 8
      136 JUMPIFNOT                        R1 ; [+12]
      137 GETUPVAL                         R1 2
      138 LOADB                            R2 0
      139 CALL                             R1 1 0
      140 GETUPVAL                         R1 1
      141 GETTABLEKS                       R1 R1 K5 ["onKeepExistingUvChanged"]
      143 JUMPIFNOT                        R1 ; [+5]
      144 GETUPVAL                         R1 1
      145 GETTABLEKS                       R1 R1 K5 ["onKeepExistingUvChanged"]
      147 LOADB                            R2 0
      148 CALL                             R1 1 0
      149 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useContext"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["Context"]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["useState"]
       16 GETTABLEKS                       R5 R0 K6 ["initialPrompt"]
       18 ORK                              R4 R5 K5 [""]
       19 CALL                             R3 1 2
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K4 ["useState"]
       23 GETTABLEKS                       R6 R0 K7 ["initialModel"]
       25 JUMPIF                           R6 ; [+5]
       26 GETUPVAL                         R6 3
       27 GETTABLEKS                       R6 R6 K8 ["Constants"]
       29 GETTABLEKS                       R6 R6 K9 ["DEFAULT_TEXTURE_GEN_MODEL"]
       31 CALL                             R5 1 2
       32 GETUPVAL                         R7 1
       33 GETTABLEKS                       R7 R7 K4 ["useState"]
       35 GETTABLEKS                       R9 R0 K10 ["initialAutoSelectView"]
       37 JUMPIFEQKB                       R9 TRUE ; [+2]
       39 LOADB                            R8 0 +1
       40 LOADB                            R8 1
       41 CALL                             R7 1 2
       42 GETUPVAL                         R9 1
       43 GETTABLEKS                       R9 R9 K4 ["useState"]
       45 GETTABLEKS                       R11 R0 K11 ["initialKeepExistingUv"]
       47 JUMPIFEQKB                       R11 TRUE ; [+2]
       49 LOADB                            R10 0 +1
       50 LOADB                            R10 1
       51 CALL                             R9 1 2
       52 GETUPVAL                         R11 4
       53 GETTABLEKS                       R11 R11 K12 ["createNextOrder"]
       55 CALL                             R11 0 1
       56 GETTABLEKS                       R12 R0 K13 ["referenceImage"]
       58 JUMPIFNOT                        R12 ; [+3]
       59 GETTABLEKS                       R13 R12 K14 ["status"]
       61 JUMP                             ; [+1]
       62 LOADK                            R13 K15 ["None"]
       63 JUMPIFEQKNIL                     R12 ; [+6]
       65 JUMPIFNOTEQKS                    R13 K16 ["Ready"] ; [+4]
       67 GETTABLEKS                       R14 R12 K17 ["imageId"]
       69 JUMP                             ; [+1]
       70 LOADNIL                          R14
       71 JUMPIFNOTEQKS                    R13 K18 ["Failed"] ; [+5]
       73 JUMPIFNOT                        R12 ; [+3]
       74 GETTABLEKS                       R15 R12 K19 ["errorMessage"]
       76 JUMP                             ; [+1]
       77 LOADNIL                          R15
       78 GETUPVAL                         R16 5
       79 GETTABLEKS                       R16 R16 K20 ["getFFlagTextureGenReferenceImage"]
       81 CALL                             R16 0 1
       82 MOVE                             R17 R16
       83 JUMPIFNOT                        R17 ; [+4]
       84 JUMPIFNOTEQKNIL                  R14 ; [+2]
       86 LOADB                            R17 0 +1
       87 LOADB                            R17 1
       88 GETTABLEKS                       R19 R0 K21 ["disabled"]
       90 JUMPIFNOTEQKB                    R19 TRUE ; [+2]
       92 LOADB                            R18 0 +1
       93 LOADB                            R18 1
       94 MOVE                             R19 R16
       95 JUMPIFNOT                        R19 ; [+4]
       96 JUMPIFEQKS                       R13 K22 ["Loading"] ; [+2]
       98 LOADB                            R19 0 +1
       99 LOADB                            R19 1
      100 LOADB                            R20 1
      101 GETTABLEKS                       R21 R0 K21 ["disabled"]
      103 JUMPIFEQKB                       R21 TRUE ; [+7]
      105 MOVE                             R20 R19
      106 JUMPIF                           R20 ; [+4]
      107 LOADB                            R20 0
      108 JUMPIFNOTEQKS                    R3 K5 [""] ; [+2]
      110 NOT                              R20 R17
      111 GETUPVAL                         R21 5
      112 GETTABLEKS                       R21 R21 K23 ["getFFlagTextureGenAutoSelectView"]
      114 CALL                             R21 0 1
      115 JUMPIFNOT                        R21 ; [+11]
      116 GETUPVAL                         R21 3
      117 GETTABLEKS                       R21 R21 K24 ["getFFlagGen3dTextureGenBatchedPreview"]
      119 CALL                             R21 0 1
      120 JUMPIFNOT                        R21 ; [+6]
      121 GETTABLEKS                       R22 R0 K25 ["onAutoSelectViewChanged"]
      123 JUMPIFNOTEQKNIL                  R22 ; [+2]
      125 LOADB                            R21 0 +1
      126 LOADB                            R21 1
      127 GETUPVAL                         R22 3
      128 GETTABLEKS                       R22 R22 K26 ["getFFlagGen3dTextureGenKeepExistingUv"]
      130 CALL                             R22 0 1
      131 JUMPIFNOT                        R22 ; [+6]
      132 GETTABLEKS                       R23 R0 K27 ["onKeepExistingUvChanged"]
      134 JUMPIFNOTEQKNIL                  R23 ; [+2]
      136 LOADB                            R22 0 +1
      137 LOADB                            R22 1
      138 GETUPVAL                         R23 1
      139 GETTABLEKS                       R23 R23 K28 ["useCallback"]
      141 NEWCLOSURE                       R24 P0
      142 CAPTURE                          VAL R20
      143 CAPTURE                          VAL R0
      144 CAPTURE                          VAL R3
      145 CAPTURE                          VAL R5
      146 CAPTURE                          VAL R7
      147 CAPTURE                          VAL R22
      148 CAPTURE                          VAL R9
      149 NEWTABLE                         R25 0 7
      151 MOVE                             R26 R20
      152 MOVE                             R27 R3
      153 MOVE                             R28 R5
      154 MOVE                             R29 R7
      155 MOVE                             R30 R22
      156 MOVE                             R31 R9
      157 GETTABLEKS                       R32 R0 K29 ["onGenerate"]
      159 SETLIST                          R25 R26 7 [1]
      161 CALL                             R23 2 1
      162 GETUPVAL                         R24 6
      163 MOVE                             R25 R2
      164 LOADK                            R26 K30 ["TextureGen"]
      165 LOADK                            R27 K31 ["ViewManual"]
      166 LOADK                            R28 K32 ["Manual"]
      167 CALL                             R24 4 1
      168 GETUPVAL                         R25 6
      169 MOVE                             R26 R2
      170 LOADK                            R27 K30 ["TextureGen"]
      171 LOADK                            R28 K33 ["ViewAutomatic"]
      172 LOADK                            R29 K34 ["Automatic"]
      173 CALL                             R25 4 1
      174 JUMPIFNOT                        R7 ; [+2]
      175 MOVE                             R26 R25
      176 JUMP                             ; [+1]
      177 MOVE                             R26 R24
      178 GETUPVAL                         R27 6
      179 MOVE                             R28 R2
      180 LOADK                            R29 K30 ["TextureGen"]
      181 LOADK                            R30 K35 ["KeepExistingUvYes"]
      182 LOADK                            R31 K36 ["Yes"]
      183 CALL                             R27 4 1
      184 GETUPVAL                         R28 6
      185 MOVE                             R29 R2
      186 LOADK                            R30 K30 ["TextureGen"]
      187 LOADK                            R31 K37 ["KeepExistingUvNo"]
      188 LOADK                            R32 K38 ["No"]
      189 CALL                             R28 4 1
      190 JUMPIFNOT                        R9 ; [+2]
      191 MOVE                             R29 R27
      192 JUMP                             ; [+1]
      193 MOVE                             R29 R28
      194 NEWTABLE                         R30 0 0
      196 JUMPIFNOT                        R21 ; [+39]
      197 DUPTABLE                         R33 K43 [{["id"] = "viewSelection", ["text"], ["items"]}]
      198 GETUPVAL                         R34 6
      199 MOVE                             R35 R2
      200 LOADK                            R36 K30 ["TextureGen"]
      201 LOADK                            R37 K44 ["MoreViewSelection"]
      202 LOADK                            R38 K45 ["View: %*"]
      203 MOVE                             R40 R26
      204 NAMECALL                         R38 R38 K46 ["format"]
      206 CALL                             R38 2 1
      207 DUPTABLE                         R39 K48 [{"mode"}]
      208 SETTABLEKS                       R26 R39 K47 ["mode"]
      210 CALL                             R34 5 1
      211 SETTABLEKS                       R34 R33 K41 ["text"]
      213 NEWTABLE                         R34 0 2
      215 DUPTABLE                         R35 K50 [{["id"] = "Manual", ["text"], ["isChecked"]}]
      216 SETTABLEKS                       R24 R35 K41 ["text"]
      218 NOT                              R36 R7
      219 SETTABLEKS                       R36 R35 K49 ["isChecked"]
      221 DUPTABLE                         R36 K51 [{["id"] = "Automatic", ["text"], ["isChecked"]}]
      222 SETTABLEKS                       R25 R36 K41 ["text"]
      224 SETTABLEKS                       R7 R36 K49 ["isChecked"]
      226 SETLIST                          R34 R35 2 [1]
      228 SETTABLEKS                       R34 R33 K42 ["items"]
      230 FASTCALL2                        TABLE_INSERT R30 R33 ; [+4]
      232 MOVE                             R32 R30
      233 GETIMPORT                        R31 K54 [table.insert]
      235 CALL                             R31 2 0
      236 JUMPIFNOT                        R22 ; [+39]
      237 DUPTABLE                         R33 K56 [{["id"] = "keepExistingUv", ["text"], ["items"]}]
      238 GETUPVAL                         R34 6
      239 MOVE                             R35 R2
      240 LOADK                            R36 K30 ["TextureGen"]
      241 LOADK                            R37 K57 ["MoreKeepExistingUv"]
      242 LOADK                            R38 K58 ["Keep existing UVs: %*"]
      243 MOVE                             R40 R29
      244 NAMECALL                         R38 R38 K46 ["format"]
      246 CALL                             R38 2 1
      247 DUPTABLE                         R39 K60 [{"value"}]
      248 SETTABLEKS                       R29 R39 K59 ["value"]
      250 CALL                             R34 5 1
      251 SETTABLEKS                       R34 R33 K41 ["text"]
      253 NEWTABLE                         R34 0 2
      255 DUPTABLE                         R35 K62 [{["id"] = "KeepUvYes", ["text"], ["isChecked"]}]
      256 SETTABLEKS                       R27 R35 K41 ["text"]
      258 SETTABLEKS                       R9 R35 K49 ["isChecked"]
      260 DUPTABLE                         R36 K64 [{["id"] = "KeepUvNo", ["text"], ["isChecked"]}]
      261 SETTABLEKS                       R28 R36 K41 ["text"]
      263 NOT                              R37 R9
      264 SETTABLEKS                       R37 R36 K49 ["isChecked"]
      266 SETLIST                          R34 R35 2 [1]
      268 SETTABLEKS                       R34 R33 K42 ["items"]
      270 FASTCALL2                        TABLE_INSERT R30 R33 ; [+4]
      272 MOVE                             R32 R30
      273 GETIMPORT                        R31 K54 [table.insert]
      275 CALL                             R31 2 0
      276 GETUPVAL                         R31 5
      277 GETTABLEKS                       R31 R31 K65 ["getFFlagTexture2ModelSupportBetaFeature"]
      279 CALL                             R31 0 1
      280 JUMPIFNOT                        R31 ; [+53]
      281 NEWTABLE                         R31 0 3
      283 DUPTABLE                         R32 K68 [{["id"] = "clearPrompt", ["text"], ["isDisabled"]}]
      284 GETUPVAL                         R33 6
      285 MOVE                             R34 R2
      286 LOADK                            R35 K30 ["TextureGen"]
      287 LOADK                            R36 K69 ["MoreClearPrompt"]
      288 LOADK                            R37 K70 ["Clear prompt"]
      289 CALL                             R33 4 1
      290 SETTABLEKS                       R33 R32 K41 ["text"]
      292 JUMPIFEQKS                       R3 K5 [""] ; [+2]
      294 LOADB                            R33 0 +1
      295 LOADB                            R33 1
      296 SETTABLEKS                       R33 R32 K67 ["isDisabled"]
      298 DUPTABLE                         R33 K72 [{["id"] = "clearImage", ["text"], ["isDisabled"]}]
      299 GETUPVAL                         R34 6
      300 MOVE                             R35 R2
      301 LOADK                            R36 K30 ["TextureGen"]
      302 LOADK                            R37 K73 ["MoreRemoveImage"]
      303 LOADK                            R38 K74 ["Remove image"]
      304 CALL                             R34 4 1
      305 SETTABLEKS                       R34 R33 K41 ["text"]
      307 NOT                              R34 R17
      308 SETTABLEKS                       R34 R33 K67 ["isDisabled"]
      310 DUPTABLE                         R34 K76 [{["id"] = "reset", ["text"]}]
      311 GETUPVAL                         R35 6
      312 MOVE                             R36 R2
      313 LOADK                            R37 K30 ["TextureGen"]
      314 LOADK                            R38 K77 ["MoreResetOptions"]
      315 LOADK                            R39 K78 ["Reset options"]
      316 CALL                             R35 4 1
      317 SETTABLEKS                       R35 R34 K41 ["text"]
      319 SETLIST                          R31 R32 3 [1]
      321 MOVE                             R32 R31
      322 LOADNIL                          R33
      323 LOADNIL                          R34
      324 FORGPREP                         R32
      325 FASTCALL2                        TABLE_INSERT R30 R36 ; [+5]
      327 MOVE                             R38 R30
      328 MOVE                             R39 R36
      329 GETIMPORT                        R37 K54 [table.insert]
      331 CALL                             R37 2 0
      332 FORGLOOP                         R32 2 ; [-8]
      334 JUMPIFNOT                        R17 ; [+7]
      335 GETUPVAL                         R31 6
      336 MOVE                             R32 R2
      337 LOADK                            R33 K30 ["TextureGen"]
      338 LOADK                            R34 K79 ["InputPromptIgnoredWithImage"]
      339 LOADK                            R35 K80 ["Prompt is ignored when an image is attached"]
      340 CALL                             R31 4 1
      341 JUMP                             ; [+5]
      342 LOADK                            R33 K30 ["TextureGen"]
      343 LOADK                            R34 K81 ["InputPromptTitle"]
      344 NAMECALL                         R31 R2 K82 ["getText"]
      346 CALL                             R31 3 1
      347 NEWCLOSURE                       R32 P1
      348 CAPTURE                          VAL R4
      349 CAPTURE                          VAL R0
      350 GETUPVAL                         R33 1
      351 GETTABLEKS                       R33 R33 K83 ["createElement"]
      353 GETUPVAL                         R34 0
      354 GETTABLEKS                       R34 R34 K84 ["View"]
      356 DUPTABLE                         R35 K88 [{["tag"] = "col size-full-0 auto-y gap-small", ["LayoutOrder"]}]
      357 GETTABLEKS                       R36 R0 K87 ["LayoutOrder"]
      359 SETTABLEKS                       R36 R35 K87 ["LayoutOrder"]
      361 DUPTABLE                         R36 K93 [{"Prompt", "Attachment", "ReferenceImageError", "Actions"}]
      362 GETUPVAL                         R38 5
      363 GETTABLEKS                       R38 R38 K94 ["getFFlagTextureGenScrollablePrompt"]
      365 CALL                             R38 0 1
      366 JUMPIFNOT                        R38 ; [+52]
      367 GETUPVAL                         R37 1
      368 GETTABLEKS                       R37 R37 K83 ["createElement"]
      370 GETUPVAL                         R38 0
      371 GETTABLEKS                       R38 R38 K95 ["TextArea"]
      373 DUPTABLE                         R39 K106 [{["LayoutOrder"], ["label"] = "", ["text"], ["placeholder"], ["onChanged"], ["isDisabled"], ["numLines"] = 2, ["size"], ["variant"], ["width"], ["testId"] = "TextureGenPrompt"}]
      374 MOVE                             R40 R11
      375 CALL                             R40 0 1
      376 SETTABLEKS                       R40 R39 K87 ["LayoutOrder"]
      378 SETTABLEKS                       R3 R39 K41 ["text"]
      380 SETTABLEKS                       R31 R39 K97 ["placeholder"]
      382 SETTABLEKS                       R32 R39 K98 ["onChanged"]
      384 GETTABLEKS                       R41 R0 K21 ["disabled"]
      386 JUMPIFEQKB                       R41 TRUE ; [+2]
      388 LOADB                            R40 0 +1
      389 LOADB                            R40 1
      390 SETTABLEKS                       R40 R39 K67 ["isDisabled"]
      392 GETUPVAL                         R40 0
      393 GETTABLEKS                       R40 R40 K107 ["Enums"]
      395 GETTABLEKS                       R40 R40 K108 ["InputSize"]
      397 GETTABLEKS                       R40 R40 K109 ["XSmall"]
      399 SETTABLEKS                       R40 R39 K101 ["size"]
      401 GETUPVAL                         R40 0
      402 GETTABLEKS                       R40 R40 K107 ["Enums"]
      404 GETTABLEKS                       R40 R40 K110 ["InputVariant"]
      406 GETTABLEKS                       R40 R40 K111 ["Utility"]
      408 SETTABLEKS                       R40 R39 K102 ["variant"]
      410 GETIMPORT                        R40 K114 [UDim.new]
      412 LOADN                            R41 1
      413 LOADN                            R42 -32
      414 CALL                             R40 2 1
      415 SETTABLEKS                       R40 R39 K103 ["width"]
      417 CALL                             R37 2 1
      418 JUMP                             ; [+137]
      419 GETUPVAL                         R37 1
      420 GETTABLEKS                       R37 R37 K83 ["createElement"]
      422 LOADK                            R38 K115 ["TextBox"]
      423 NEWTABLE                         R39 32 0
      425 LOADN                            R40 1
      426 SETTABLEKS                       R40 R39 K116 ["BackgroundTransparency"]
      428 LOADB                            R40 0
      429 SETTABLEKS                       R40 R39 K117 ["ClearTextOnFocus"]
      431 GETUPVAL                         R40 7
      432 GETTABLEKS                       R41 R1 K118 ["Typography"]
      434 GETTABLEKS                       R41 R41 K119 ["BodySmall"]
      436 GETTABLEKS                       R41 R41 K120 ["Font"]
      438 CALL                             R40 1 1
      439 SETTABLEKS                       R40 R39 K121 ["FontFace"]
      441 MOVE                             R40 R11
      442 CALL                             R40 0 1
      443 SETTABLEKS                       R40 R39 K87 ["LayoutOrder"]
      445 GETTABLEKS                       R40 R1 K118 ["Typography"]
      447 GETTABLEKS                       R40 R40 K119 ["BodySmall"]
      449 GETTABLEKS                       R40 R40 K122 ["LineHeight"]
      451 SETTABLEKS                       R40 R39 K122 ["LineHeight"]
      453 LOADB                            R40 1
      454 SETTABLEKS                       R40 R39 K123 ["MultiLine"]
      456 GETTABLEKS                       R40 R1 K124 ["Color"]
      458 GETTABLEKS                       R40 R40 K125 ["Content"]
      460 GETTABLEKS                       R40 R40 K126 ["Muted"]
      462 GETTABLEKS                       R40 R40 K127 ["Color3"]
      464 SETTABLEKS                       R40 R39 K128 ["PlaceholderColor3"]
      466 SETTABLEKS                       R31 R39 K129 ["PlaceholderText"]
      468 GETIMPORT                        R40 K131 [UDim2.new]
      470 LOADN                            R41 1
      471 LOADN                            R42 -32
      472 LOADN                            R43 0
      473 LOADN                            R44 44
      474 CALL                             R40 4 1
      475 SETTABLEKS                       R40 R39 K132 ["Size"]
      477 SETTABLEKS                       R3 R39 K133 ["Text"]
      479 GETTABLEKS                       R41 R0 K21 ["disabled"]
      481 JUMPIFNOTEQKB                    R41 TRUE ; [+2]
      483 LOADB                            R40 0 +1
      484 LOADB                            R40 1
      485 SETTABLEKS                       R40 R39 K134 ["TextEditable"]
      487 GETTABLEKS                       R40 R1 K124 ["Color"]
      489 GETTABLEKS                       R40 R40 K125 ["Content"]
      491 GETTABLEKS                       R40 R40 K135 ["Emphasis"]
      493 GETTABLEKS                       R40 R40 K127 ["Color3"]
      495 SETTABLEKS                       R40 R39 K136 ["TextColor3"]
      497 GETTABLEKS                       R40 R1 K118 ["Typography"]
      499 GETTABLEKS                       R40 R40 K119 ["BodySmall"]
      501 GETTABLEKS                       R40 R40 K137 ["FontSize"]
      503 SETTABLEKS                       R40 R39 K138 ["TextSize"]
      505 LOADB                            R40 1
      506 SETTABLEKS                       R40 R39 K139 ["TextWrapped"]
      508 GETIMPORT                        R40 K143 [Enum.TextXAlignment.Left]
      510 SETTABLEKS                       R40 R39 K141 ["TextXAlignment"]
      512 GETIMPORT                        R40 K146 [Enum.TextYAlignment.Top]
      514 SETTABLEKS                       R40 R39 K144 ["TextYAlignment"]
      516 GETUPVAL                         R40 1
      517 GETTABLEKS                       R40 R40 K147 ["Change"]
      519 GETTABLEKS                       R40 R40 K133 ["Text"]
      521 NEWCLOSURE                       R41 P2
      522 CAPTURE                          VAL R4
      523 CAPTURE                          VAL R0
      524 SETTABLE                         R41 R39 R40
      525 DUPTABLE                         R40 K149 [{"Padding"}]
      526 GETUPVAL                         R41 1
      527 GETTABLEKS                       R41 R41 K83 ["createElement"]
      529 LOADK                            R42 K150 ["UIPadding"]
      530 DUPTABLE                         R43 K154 [{"PaddingLeft", "PaddingRight", "PaddingTop"}]
      531 GETIMPORT                        R44 K114 [UDim.new]
      533 LOADN                            R45 0
      534 LOADN                            R46 8
      535 CALL                             R44 2 1
      536 SETTABLEKS                       R44 R43 K151 ["PaddingLeft"]
      538 GETIMPORT                        R44 K114 [UDim.new]
      540 LOADN                            R45 0
      541 LOADN                            R46 8
      542 CALL                             R44 2 1
      543 SETTABLEKS                       R44 R43 K152 ["PaddingRight"]
      545 GETIMPORT                        R44 K114 [UDim.new]
      547 LOADN                            R45 0
      548 LOADN                            R46 8
      549 CALL                             R44 2 1
      550 SETTABLEKS                       R44 R43 K153 ["PaddingTop"]
      552 CALL                             R41 2 1
      553 SETTABLEKS                       R41 R40 K148 ["Padding"]
      555 CALL                             R37 3 1
      556 SETTABLEKS                       R37 R36 K89 ["Prompt"]
      558 JUMPIFNOT                        R16 ; [+27]
      559 JUMPIF                           R17 ; [+1]
      560 JUMPIFNOT                        R19 ; [+25]
      561 GETUPVAL                         R37 1
      562 GETTABLEKS                       R37 R37 K83 ["createElement"]
      564 GETUPVAL                         R38 8
      565 DUPTABLE                         R39 K157 [{"imageId", "isLoading", "onRemove", "disabled", "LayoutOrder"}]
      566 SETTABLEKS                       R14 R39 K17 ["imageId"]
      568 SETTABLEKS                       R19 R39 K155 ["isLoading"]
      570 GETTABLEKS                       R40 R0 K158 ["onClearReferenceImage"]
      572 JUMPIF                           R40 ; [+1]
      573 GETUPVAL                         R40 9
      574 SETTABLEKS                       R40 R39 K156 ["onRemove"]
      576 GETTABLEKS                       R40 R0 K21 ["disabled"]
      578 SETTABLEKS                       R40 R39 K21 ["disabled"]
      580 MOVE                             R40 R11
      581 CALL                             R40 0 1
      582 SETTABLEKS                       R40 R39 K87 ["LayoutOrder"]
      584 CALL                             R37 2 1
      585 JUMP                             ; [+1]
      586 LOADNIL                          R37
      587 SETTABLEKS                       R37 R36 K90 ["Attachment"]
      589 JUMPIFNOT                        R15 ; [+15]
      590 GETUPVAL                         R37 1
      591 GETTABLEKS                       R37 R37 K83 ["createElement"]
      593 GETUPVAL                         R38 0
      594 GETTABLEKS                       R38 R38 K133 ["Text"]
      596 DUPTABLE                         R39 K160 [{["LayoutOrder"], ["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert"}]
      597 MOVE                             R40 R11
      598 CALL                             R40 0 1
      599 SETTABLEKS                       R40 R39 K87 ["LayoutOrder"]
      601 SETTABLEKS                       R15 R39 K133 ["Text"]
      603 CALL                             R37 2 1
      604 JUMP                             ; [+1]
      605 LOADNIL                          R37
      606 SETTABLEKS                       R37 R36 K91 ["ReferenceImageError"]
      608 GETUPVAL                         R37 1
      609 GETTABLEKS                       R37 R37 K83 ["createElement"]
      611 GETUPVAL                         R38 0
      612 GETTABLEKS                       R38 R38 K84 ["View"]
      614 DUPTABLE                         R39 K162 [{["LayoutOrder"], ["tag"] = "row size-full-0 auto-y gap-xsmall align-y-center"}]
      615 MOVE                             R40 R11
      616 CALL                             R40 0 1
      617 SETTABLEKS                       R40 R39 K87 ["LayoutOrder"]
      619 DUPTABLE                         R40 K168 [{"Add", "Quality", "Spacer", "More", "Generate"}]
      620 JUMPIFNOT                        R16 ; [+51]
      621 JUMPIF                           R17 ; [+50]
      622 GETUPVAL                         R41 1
      623 GETTABLEKS                       R41 R41 K83 ["createElement"]
      625 GETUPVAL                         R42 0
      626 GETTABLEKS                       R42 R42 K169 ["IconButton"]
      628 DUPTABLE                         R43 K174 [{["LayoutOrder"] = 0, ["icon"], ["onActivated"], ["isLoading"], ["isDisabled"], ["size"], ["variant"], ["testId"] = "ReferenceImageUpload"}]
      629 DUPTABLE                         R44 K176 [{"name"}]
      630 GETUPVAL                         R45 0
      631 GETTABLEKS                       R45 R45 K107 ["Enums"]
      633 GETTABLEKS                       R45 R45 K177 ["IconName"]
      635 GETTABLEKS                       R45 R45 K178 ["PlusLarge"]
      637 SETTABLEKS                       R45 R44 K175 ["name"]
      639 SETTABLEKS                       R44 R43 K171 ["icon"]
      641 GETTABLEKS                       R44 R0 K179 ["onPickReferenceImage"]
      643 JUMPIF                           R44 ; [+1]
      644 GETUPVAL                         R44 9
      645 SETTABLEKS                       R44 R43 K172 ["onActivated"]
      647 SETTABLEKS                       R19 R43 K155 ["isLoading"]
      649 NOT                              R44 R18
      650 SETTABLEKS                       R44 R43 K67 ["isDisabled"]
      652 GETUPVAL                         R44 0
      653 GETTABLEKS                       R44 R44 K107 ["Enums"]
      655 GETTABLEKS                       R44 R44 K108 ["InputSize"]
      657 GETTABLEKS                       R44 R44 K180 ["Small"]
      659 SETTABLEKS                       R44 R43 K101 ["size"]
      661 GETUPVAL                         R44 0
      662 GETTABLEKS                       R44 R44 K107 ["Enums"]
      664 GETTABLEKS                       R44 R44 K181 ["ButtonVariant"]
      666 GETTABLEKS                       R44 R44 K111 ["Utility"]
      668 SETTABLEKS                       R44 R43 K102 ["variant"]
      670 CALL                             R41 2 1
      671 JUMP                             ; [+1]
      672 LOADNIL                          R41
      673 SETTABLEKS                       R41 R40 K163 ["Add"]
      675 GETUPVAL                         R42 5
      676 GETTABLEKS                       R42 R42 K182 ["getFFlagTextureGenModelSelector"]
      678 CALL                             R42 0 1
      679 JUMPIFNOT                        R42 ; [+17]
      680 GETUPVAL                         R41 1
      681 GETTABLEKS                       R41 R41 K83 ["createElement"]
      683 GETUPVAL                         R42 10
      684 DUPTABLE                         R43 K187 [{["LayoutOrder"] = 1, ["model"], ["onModelChanged"], ["disabled"], ["testId"] = "TextureGenQuality"}]
      685 SETTABLEKS                       R5 R43 K184 ["model"]
      687 NEWCLOSURE                       R44 P3
      688 CAPTURE                          VAL R6
      689 CAPTURE                          VAL R0
      690 SETTABLEKS                       R44 R43 K185 ["onModelChanged"]
      692 NOT                              R44 R18
      693 SETTABLEKS                       R44 R43 K21 ["disabled"]
      695 CALL                             R41 2 1
      696 JUMP                             ; [+1]
      697 LOADNIL                          R41
      698 SETTABLEKS                       R41 R40 K164 ["Quality"]
      700 GETUPVAL                         R41 1
      701 GETTABLEKS                       R41 R41 K83 ["createElement"]
      703 GETUPVAL                         R42 0
      704 GETTABLEKS                       R42 R42 K84 ["View"]
      706 DUPTABLE                         R43 K190 [{["LayoutOrder"] = 4, ["tag"] = "fill"}]
      707 CALL                             R41 2 1
      708 SETTABLEKS                       R41 R40 K165 ["Spacer"]
      710 JUMPIF                           R21 ; [+1]
      711 JUMPIFNOT                        R22 ; [+24]
      712 GETUPVAL                         R41 1
      713 GETTABLEKS                       R41 R41 K83 ["createElement"]
      715 GETUPVAL                         R42 11
      716 DUPTABLE                         R43 K193 [{["LayoutOrder"] = 5, ["items"], ["onActivated"], ["disabled"], ["testId"] = "TextureGenMore"}]
      717 SETTABLEKS                       R30 R43 K42 ["items"]
      719 NEWCLOSURE                       R44 P4
      720 CAPTURE                          VAL R8
      721 CAPTURE                          VAL R0
      722 CAPTURE                          VAL R10
      723 CAPTURE                          UPVAL U5
      724 CAPTURE                          VAL R4
      725 CAPTURE                          VAL R6
      726 CAPTURE                          UPVAL U3
      727 CAPTURE                          VAL R21
      728 CAPTURE                          VAL R22
      729 SETTABLEKS                       R44 R43 K172 ["onActivated"]
      731 NOT                              R44 R18
      732 SETTABLEKS                       R44 R43 K21 ["disabled"]
      734 CALL                             R41 2 1
      735 JUMP                             ; [+1]
      736 LOADNIL                          R41
      737 SETTABLEKS                       R41 R40 K166 ["More"]
      739 GETUPVAL                         R41 1
      740 GETTABLEKS                       R41 R41 K83 ["createElement"]
      742 GETUPVAL                         R42 0
      743 GETTABLEKS                       R42 R42 K194 ["Button"]
      745 DUPTABLE                         R43 K197 [{["LayoutOrder"] = 8, ["text"], ["onActivated"], ["isDisabled"], ["variant"], ["size"], ["testId"] = "TextureGenGenerate"}]
      746 GETTABLEKS                       R44 R0 K198 ["submitText"]
      748 JUMPIF                           R44 ; [+6]
      749 GETUPVAL                         R44 6
      750 MOVE                             R45 R2
      751 LOADK                            R46 K30 ["TextureGen"]
      752 LOADK                            R47 K199 ["InputPreview"]
      753 LOADK                            R48 K200 ["Preview"]
      754 CALL                             R44 4 1
      755 SETTABLEKS                       R44 R43 K41 ["text"]
      757 SETTABLEKS                       R23 R43 K172 ["onActivated"]
      759 SETTABLEKS                       R20 R43 K67 ["isDisabled"]
      761 GETUPVAL                         R44 0
      762 GETTABLEKS                       R44 R44 K107 ["Enums"]
      764 GETTABLEKS                       R44 R44 K181 ["ButtonVariant"]
      766 GETTABLEKS                       R44 R44 K135 ["Emphasis"]
      768 SETTABLEKS                       R44 R43 K102 ["variant"]
      770 GETUPVAL                         R44 0
      771 GETTABLEKS                       R44 R44 K107 ["Enums"]
      773 GETTABLEKS                       R44 R44 K108 ["InputSize"]
      775 GETTABLEKS                       R44 R44 K109 ["XSmall"]
      777 SETTABLEKS                       R44 R43 K101 ["size"]
      779 CALL                             R41 2 1
      780 SETTABLEKS                       R41 R40 K167 ["Generate"]
      782 CALL                             R37 3 1
      783 SETTABLEKS                       R37 R36 K92 ["Actions"]
      785 CALL                             R33 3 -1
      786 RETURN                           R33 -1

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
       28 GETTABLEKS                       R4 R3 K10 ["Utility"]
       30 GETTABLEKS                       R4 R4 K11 ["normalizeFontFace"]
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K6 ["Packages"]
       36 GETTABLEKS                       R6 R6 K12 ["StudioFoundation"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R5 R5 K13 ["Contexts"]
       41 GETTABLEKS                       R5 R5 K14 ["Localization"]
       43 GETIMPORT                        R6 K5 [require]
       45 GETTABLEKS                       R7 R0 K6 ["Packages"]
       47 GETTABLEKS                       R7 R7 K15 ["Gen3dCore"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K16 ["Src"]
       54 GETTABLEKS                       R8 R8 K17 ["Types"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K5 [require]
       59 GETTABLEKS                       R9 R0 K16 ["Src"]
       61 GETTABLEKS                       R9 R9 K18 ["CoreGuiComponents"]
       63 GETTABLEKS                       R9 R9 K19 ["ComposerMenu"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K5 [require]
       68 GETIMPORT                        R10 K1 [script]
       70 GETTABLEKS                       R10 R10 K20 ["Parent"]
       72 GETTABLEKS                       R10 R10 K21 ["ModelMenu"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K5 [require]
       77 GETIMPORT                        R11 K1 [script]
       79 GETTABLEKS                       R11 R11 K20 ["Parent"]
       81 GETTABLEKS                       R11 R11 K22 ["ReferenceImageThumbnail"]
       83 CALL                             R10 1 1
       84 GETIMPORT                        R11 K5 [require]
       86 GETTABLEKS                       R12 R0 K16 ["Src"]
       88 GETTABLEKS                       R12 R12 K23 ["Util"]
       90 GETTABLEKS                       R12 R12 K24 ["getLocalizedTextOrDefault"]
       92 CALL                             R11 1 1
       93 GETIMPORT                        R12 K5 [require]
       95 GETTABLEKS                       R13 R0 K25 ["Bin"]
       97 GETTABLEKS                       R13 R13 K26 ["Common"]
       99 GETTABLEKS                       R13 R13 K27 ["defineLuaFlags"]
      101 CALL                             R12 1 1
      102 DUPCLOSURE                       R13 K28 [PROTO_0]
      103 DUPCLOSURE                       R14 K29 [PROTO_6]
      104 CAPTURE                          VAL R3
      105 CAPTURE                          VAL R1
      106 CAPTURE                          VAL R5
      107 CAPTURE                          VAL R6
      108 CAPTURE                          VAL R2
      109 CAPTURE                          VAL R12
      110 CAPTURE                          VAL R11
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R10
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R9
      115 CAPTURE                          VAL R8
      116 RETURN                           R14 1
