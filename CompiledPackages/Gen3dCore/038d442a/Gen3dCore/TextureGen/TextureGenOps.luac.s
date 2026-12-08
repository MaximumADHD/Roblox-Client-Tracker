PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETIMPORT                        R1 K1 [warn]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        2 JUMPIFEQKNIL                     R2 ; [+14]
        4 GETTABLEKS                       R2 R0 K0 ["capabilities"]
        6 GETTABLEKS                       R2 R2 K1 ["debugLog"]
        8 JUMPIFNOT                        R2 ; [+8]
        9 GETIMPORT                        R2 K3 [print]
       11 LOADK                            R3 K4 ["[TextureGenOps] %*"]
       12 MOVE                             R5 R1
       13 NAMECALL                         R3 R3 K5 ["format"]
       15 CALL                             R3 2 1
       16 CALL                             R2 1 0
       17 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["textureGeneration"]
        2 MOVE                             R3 R1
        3 GETUPVAL                         R4 0
        4 MOVE                             R5 R0
        5 LOADK                            R6 K1 ["TextureGenServiceMissing"]
        6 CALL                             R4 2 -1
        7 FASTCALL                         ASSERT ; [+2]
        8 GETIMPORT                        R2 K3 [assert]
       10 CALL                             R2 -1 0
       11 RETURN                           R1 1

PROTO_3:
        0 MOVE                             R1 R0
        1 JUMPIF                           R1 ; [+3]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["DEFAULT_TEXTURE_GEN_MODEL"]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["Enums"]
        8 GETTABLEKS                       R2 R2 K2 ["TextureGenModel"]
       10 GETTABLEKS                       R2 R2 K3 ["RbxTexture2"]
       12 JUMPIFNOTEQ                      R1 R2 ; [+4]
       14 GETUPVAL                         R1 1
       15 CALL                             R1 0 -1
       16 RETURN                           R1 -1
       17 GETUPVAL                         R1 2
       18 CALL                             R1 0 -1
       19 RETURN                           R1 -1

PROTO_4:
        0 SETTABLEKS                       R1 R0 K0 ["Archivable"]
        2 NAMECALL                         R2 R0 K1 ["GetDescendants"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 SETTABLEKS                       R1 R6 K0 ["Archivable"]
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R0 0

PROTO_5:
        0 LOADK                            R4 K0 ["BasePart"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 SETTABLEKS                       R1 R0 K2 ["Anchored"]
        7 NAMECALL                         R2 R0 K3 ["GetDescendants"]
        9 CALL                             R2 1 3
       10 FORGPREP                         R2
       11 LOADK                            R9 K0 ["BasePart"]
       12 NAMECALL                         R7 R6 K1 ["IsA"]
       14 CALL                             R7 2 1
       15 JUMPIFNOT                        R7 ; [+2]
       16 SETTABLEKS                       R1 R6 K2 ["Anchored"]
       18 FORGLOOP                         R2 2 ; [-8]
       20 RETURN                           R0 0

PROTO_6:
        0 NAMECALL                         R1 R0 K0 ["GetPivot"]
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["createPlan"]
        7 MOVE                             R4 R0
        8 GETUPVAL                         R5 2
        9 CALL                             R3 2 1
       10 SETTABLEKS                       R3 R2 K2 ["reapplyPlan"]
       12 NAMECALL                         R3 R0 K0 ["GetPivot"]
       14 CALL                             R3 1 1
       15 NAMECALL                         R4 R1 K3 ["Inverse"]
       17 CALL                             R4 1 1
       18 MUL                              R2 R3 R4
       19 GETTABLEKS                       R2 R2 K4 ["Rotation"]
       21 SETUPVAL                         R2 3
       22 GETUPVAL                         R3 4
       23 GETTABLEKS                       R3 R3 K5 ["model"]
       25 MOVE                             R4 R3
       26 JUMPIF                           R4 ; [+3]
       27 GETUPVAL                         R4 5
       28 GETTABLEKS                       R4 R4 K6 ["DEFAULT_TEXTURE_GEN_MODEL"]
       30 GETUPVAL                         R5 5
       31 GETTABLEKS                       R5 R5 K7 ["Enums"]
       33 GETTABLEKS                       R5 R5 K8 ["TextureGenModel"]
       35 GETTABLEKS                       R5 R5 K9 ["RbxTexture2"]
       37 JUMPIFNOTEQ                      R4 R5 ; [+5]
       39 GETUPVAL                         R4 6
       40 CALL                             R4 0 1
       41 MOVE                             R2 R4
       42 JUMP                             ; [+3]
       43 GETUPVAL                         R4 7
       44 CALL                             R4 0 1
       45 MOVE                             R2 R4
       46 JUMPIFNOT                        R2 ; [+13]
       47 GETUPVAL                         R2 8
       48 CALL                             R2 0 1
       49 JUMPIF                           R2 ; [+10]
       50 GETUPVAL                         R2 9
       51 GETTABLEKS                       R2 R2 K10 ["applyWorldTransform"]
       53 MOVE                             R3 R0
       54 GETUPVAL                         R4 9
       55 GETTABLEKS                       R4 R4 K11 ["getImportFlipTransform"]
       57 MOVE                             R5 R0
       58 CALL                             R4 1 -1
       59 CALL                             R2 -1 0
       60 NAMECALL                         R3 R0 K0 ["GetPivot"]
       62 CALL                             R3 1 1
       63 NAMECALL                         R4 R1 K3 ["Inverse"]
       65 CALL                             R4 1 1
       66 MUL                              R2 R3 R4
       67 GETTABLEKS                       R2 R2 K4 ["Rotation"]
       69 SETUPVAL                         R2 10
       70 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createNormalizedExportClone"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 0
        5 LOADB                            R3 0
        6 GETUPVAL                         R4 2
        7 CALL                             R0 4 1
        8 RETURN                           R0 1

PROTO_8:
        0 GETUPVAL                         R0 2
        1 GETTABLEKS                       R0 R0 K0 ["createNormalizedExportClone"]
        3 GETUPVAL                         R1 3
        4 GETUPVAL                         R2 4
        5 GETUPVAL                         R3 5
        6 GETUPVAL                         R4 6
        7 CALL                             R0 4 2
        8 SETUPVAL                         R0 0
        9 SETUPVAL                         R1 1
       10 GETUPVAL                         R0 7
       11 GETUPVAL                         R1 0
       12 JUMPIF                           R1 ; [+1]
       13 GETUPVAL                         R1 3
       14 CALL                             R0 1 -1
       15 RETURN                           R0 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["modelRbxmUrl"]
        2 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_11:
        0 GETTABLEKS                       R4 R0 K0 ["requestId"]
        2 GETTABLEKS                       R5 R0 K1 ["textPrompt"]
        4 LOADB                            R6 0
        5 FASTCALL1                        TYPEOF R5 ; [+3]
        6 MOVE                             R8 R5
        7 GETIMPORT                        R7 K3 [typeof]
        9 CALL                             R7 1 1
       10 JUMPIFNOTEQKS                    R7 K4 ["string"] ; [+7]
       12 LENGTH                           R7 R5
       13 LOADN                            R8 0
       14 JUMPIFLT                         R8 R7 ; [+2]
       16 LOADB                            R6 0 +1
       17 LOADB                            R6 1
       18 GETTABLEKS                       R9 R0 K5 ["hintImage"]
       20 FASTCALL1                        TYPEOF R9 ; [+2]
       21 GETIMPORT                        R8 K3 [typeof]
       23 CALL                             R8 1 1
       24 JUMPIFEQKS                       R8 K6 ["buffer"] ; [+2]
       26 LOADB                            R7 0 +1
       27 LOADB                            R7 1
       28 OR                               R9 R6 R7
       29 GETUPVAL                         R10 0
       30 MOVE                             R11 R1
       31 LOADK                            R12 K7 ["TextureNoPromptOrImage"]
       32 CALL                             R10 2 -1
       33 FASTCALL                         ASSERT ; [+2]
       34 GETIMPORT                        R8 K9 [assert]
       36 CALL                             R8 -1 0
       37 GETTABLEKS                       R8 R0 K10 ["selectedUniqueId"]
       39 MOVE                             R10 R8
       40 GETUPVAL                         R11 0
       41 MOVE                             R12 R1
       42 LOADK                            R13 K11 ["NoSelection"]
       43 CALL                             R11 2 -1
       44 FASTCALL                         ASSERT ; [+2]
       45 GETIMPORT                        R9 K9 [assert]
       47 CALL                             R9 -1 0
       48 GETTABLEKS                       R9 R1 K12 ["textureGeneration"]
       50 MOVE                             R11 R9
       51 GETUPVAL                         R12 0
       52 MOVE                             R13 R1
       53 LOADK                            R14 K13 ["TextureGenServiceMissing"]
       54 CALL                             R12 2 -1
       55 FASTCALL                         ASSERT ; [+2]
       56 GETIMPORT                        R10 K9 [assert]
       58 CALL                             R10 -1 0
       59 GETTABLEKS                       R10 R2 K14 ["getGenerationSession"]
       61 MOVE                             R11 R4
       62 CALL                             R10 1 1
       63 GETTABLEKS                       R13 R10 K15 ["generationThread"]
       65 JUMPIFEQKNIL                     R13 ; [+2]
       67 LOADB                            R12 0 +1
       68 LOADB                            R12 1
       69 FASTCALL2K                       ASSERT R12 K16 ; [+4]
       71 LOADK                            R13 K16 ["Generation thread already exists for requestId"]
       72 GETIMPORT                        R11 K9 [assert]
       74 CALL                             R11 2 0
       75 GETIMPORT                        R11 K19 [coroutine.running]
       77 CALL                             R11 0 1
       78 SETTABLEKS                       R11 R10 K15 ["generationThread"]
       80 GETTABLEKS                       R11 R1 K20 ["instances"]
       82 GETTABLEKS                       R11 R11 K21 ["getInstanceFromUniqueId"]
       84 MOVE                             R12 R8
       85 CALL                             R11 1 1
       86 MOVE                             R13 R11
       87 GETUPVAL                         R14 0
       88 MOVE                             R15 R1
       89 LOADK                            R16 K11 ["NoSelection"]
       90 CALL                             R14 2 -1
       91 FASTCALL                         ASSERT ; [+2]
       92 GETIMPORT                        R12 K9 [assert]
       94 CALL                             R12 -1 0
       95 SETTABLEKS                       R11 R10 K22 ["sourceInstance"]
       97 GETTABLEKS                       R12 R0 K23 ["model"]
       99 SETTABLEKS                       R12 R10 K24 ["textureGenModel"]
      101 GETUPVAL                         R12 1
      102 GETTABLEKS                       R12 R12 K25 ["resolveSingleMeshPart"]
      104 MOVE                             R13 R11
      105 CALL                             R12 1 1
      106 NOT                              R13 R12
      107 JUMPIFNOT                        R13 ; [+8]
      108 GETUPVAL                         R13 2
      109 CALL                             R13 0 1
      110 JUMPIFNOT                        R13 ; [+5]
      111 GETUPVAL                         R13 1
      112 GETTABLEKS                       R13 R13 K26 ["isMultiMeshModel"]
      114 MOVE                             R14 R11
      115 CALL                             R13 1 1
      116 OR                               R15 R12 R13
      117 GETUPVAL                         R16 0
      118 MOVE                             R17 R1
      119 LOADK                            R18 K27 ["TextureRequiresSingleMeshPart"]
      120 CALL                             R16 2 -1
      121 FASTCALL                         ASSERT ; [+2]
      122 GETIMPORT                        R14 K9 [assert]
      124 CALL                             R14 -1 0
      125 SETTABLEKS                       R13 R10 K28 ["isMultiMeshSource"]
      127 LOADNIL                          R14
      128 LOADNIL                          R15
      129 LOADNIL                          R16
      130 DUPTABLE                         R17 K31 [{"primaryOnly", "allowRotatedParts"}]
      131 NOT                              R18 R13
      132 JUMPIFNOT                        R18 ; [+2]
      133 GETUPVAL                         R18 3
      134 CALL                             R18 0 1
      135 SETTABLEKS                       R18 R17 K29 ["primaryOnly"]
      137 GETUPVAL                         R18 4
      138 CALL                             R18 0 1
      139 SETTABLEKS                       R18 R17 K30 ["allowRotatedParts"]
      141 GETUPVAL                         R18 5
      142 CALL                             R18 0 1
      143 JUMPIFNOT                        R18 ; [+12]
      144 NEWCLOSURE                       R14 P0
      145 CAPTURE                          VAL R10
      146 CAPTURE                          UPVAL U6
      147 CAPTURE                          VAL R17
      148 CAPTURE                          REF R16
      149 CAPTURE                          VAL R0
      150 CAPTURE                          UPVAL U7
      151 CAPTURE                          UPVAL U8
      152 CAPTURE                          UPVAL U9
      153 CAPTURE                          UPVAL U10
      154 CAPTURE                          UPVAL U1
      155 CAPTURE                          REF R15
      156 LOADNIL                          R18
      157 LOADNIL                          R19
      158 LOADN                            R20 1
      159 GETTABLEKS                       R21 R1 K32 ["meshGen"]
      161 GETTABLEKS                       R21 R21 K33 ["publishInstanceAsAssetAsync"]
      163 LOADB                            R22 0
      164 GETTABLEKS                       R23 R0 K34 ["cachedAssetId"]
      166 JUMPIFEQKNIL                     R23 ; [+5]
      168 JUMPIFEQKNIL                     R14 ; [+2]
      170 LOADB                            R22 0 +1
      171 LOADB                            R22 1
      172 GETTABLEKS                       R23 R0 K34 ["cachedAssetId"]
      174 JUMPIFEQKNIL                     R23 ; [+68]
      176 JUMPIFEQKNIL                     R14 ; [+66]
      178 GETUPVAL                         R23 11
      179 CALL                             R23 0 1
      180 JUMPIFNOT                        R23 ; [+62]
      181 GETUPVAL                         R23 1
      182 GETTABLEKS                       R23 R23 K35 ["resolveTextureGenExportTarget"]
      184 MOVE                             R24 R11
      185 CALL                             R23 1 1
      186 GETTABLEKS                       R25 R0 K23 ["model"]
      188 MOVE                             R26 R25
      189 JUMPIF                           R26 ; [+3]
      190 GETUPVAL                         R26 7
      191 GETTABLEKS                       R26 R26 K36 ["DEFAULT_TEXTURE_GEN_MODEL"]
      193 GETUPVAL                         R27 7
      194 GETTABLEKS                       R27 R27 K37 ["Enums"]
      196 GETTABLEKS                       R27 R27 K38 ["TextureGenModel"]
      198 GETTABLEKS                       R27 R27 K39 ["RbxTexture2"]
      200 JUMPIFNOTEQ                      R26 R27 ; [+5]
      202 GETUPVAL                         R26 8
      203 CALL                             R26 0 1
      204 MOVE                             R24 R26
      205 JUMP                             ; [+3]
      206 GETUPVAL                         R26 9
      207 CALL                             R26 0 1
      208 MOVE                             R24 R26
      209 JUMPIFNOT                        R24 ; [+3]
      210 GETUPVAL                         R25 10
      211 CALL                             R25 0 1
      212 NOT                              R24 R25
      213 GETUPVAL                         R25 12
      214 CALL                             R25 0 1
      215 JUMPIF                           R25 ; [+6]
      216 GETUPVAL                         R25 6
      217 GETTABLEKS                       R25 R25 K40 ["isUnrotated"]
      219 MOVE                             R26 R23
      220 MOVE                             R27 R17
      221 CALL                             R25 2 1
      222 JUMPIF                           R24 ; [+20]
      223 JUMPIFNOT                        R25 ; [+19]
      224 NEWCLOSURE                       R27 P1
      225 CAPTURE                          UPVAL U1
      226 CAPTURE                          VAL R23
      227 CAPTURE                          REF R14
      228 FASTPCALL                        pcall 1 ; [+2]
      229 GETIMPORT                        R26 K42 [pcall]
      231 CALL                             R26 1 2
      232 JUMPIFNOT                        R27 ; [+3]
      233 NAMECALL                         R28 R27 K43 ["Destroy"]
      235 CALL                             R28 1 0
      236 MOVE                             R28 R26
      237 JUMPIFNOT                        R28 ; [+4]
      238 JUMPIFNOTEQKNIL                  R27 ; [+2]
      240 LOADB                            R28 0 +1
      241 LOADB                            R28 1
      242 MOVE                             R22 R28
      243 JUMPIFNOT                        R12 ; [+4]
      244 GETTABLEKS                       R23 R12 K44 ["CFrame"]
      246 SETTABLEKS                       R23 R10 K45 ["sourceMeshCFrame"]
      248 GETUPVAL                         R23 13
      249 CALL                             R23 0 1
      250 JUMPIFNOT                        R23 ; [+57]
      251 JUMPIF                           R22 ; [+1]
      252 JUMPIFNOT                        R21 ; [+55]
      253 JUMPIFNOT                        R22 ; [+6]
      254 GETTABLEKS                       R19 R0 K34 ["cachedAssetId"]
      256 GETTABLEKS                       R23 R0 K47 ["cachedAssetScale"]
      258 ORK                              R20 R23 K46 [1]
      259 JUMP                             ; [+48]
      260 GETUPVAL                         R23 1
      261 GETTABLEKS                       R23 R23 K35 ["resolveTextureGenExportTarget"]
      263 MOVE                             R24 R11
      264 CALL                             R23 1 3
      265 LOADNIL                          R26
      266 LOADN                            R27 1
      267 NEWCLOSURE                       R29 P2
      268 CAPTURE                          REF R26
      269 CAPTURE                          REF R27
      270 CAPTURE                          UPVAL U1
      271 CAPTURE                          VAL R23
      272 CAPTURE                          VAL R24
      273 CAPTURE                          VAL R25
      274 CAPTURE                          REF R14
      275 CAPTURE                          VAL R21
      276 FASTPCALL                        pcall 1 ; [+2]
      277 GETIMPORT                        R28 K42 [pcall]
      279 CALL                             R28 1 2
      280 JUMPIFNOT                        R26 ; [+3]
      281 NAMECALL                         R30 R26 K43 ["Destroy"]
      283 CALL                             R30 1 0
      284 JUMPIFNOT                        R28 ; [+10]
      285 FASTCALL1                        TYPEOF R29 ; [+3]
      286 MOVE                             R31 R29
      287 GETIMPORT                        R30 K3 [typeof]
      289 CALL                             R30 1 1
      290 JUMPIFNOTEQKS                    R30 K48 ["number"] ; [+4]
      292 MOVE                             R19 R29
      293 MOVE                             R20 R27
      294 JUMP                             ; [+12]
      295 GETIMPORT                        R30 K50 [warn]
      297 LOADK                            R31 K51 ["[TextureGen] asset publish failed, falling back to GLB export: %*"]
      298 FASTCALL1                        TOSTRING R29 ; [+3]
      299 MOVE                             R34 R29
      300 GETIMPORT                        R33 K53 [tostring]
      302 CALL                             R33 1 1
      303 NAMECALL                         R31 R31 K54 ["format"]
      305 CALL                             R31 2 1
      306 CALL                             R30 1 0
      307 CLOSEUPVALS                      R26
      308 JUMPIFNOTEQKNIL                  R19 ; [+22]
      310 GETUPVAL                         R23 1
      311 GETTABLEKS                       R23 R23 K35 ["resolveTextureGenExportTarget"]
      313 MOVE                             R24 R11
      314 CALL                             R23 1 3
      315 GETUPVAL                         R26 1
      316 GETTABLEKS                       R26 R26 K55 ["exportInstanceToGlbAsync"]
      318 MOVE                             R27 R23
      319 GETTABLEKS                       R28 R1 K32 ["meshGen"]
      321 GETTABLEKS                       R28 R28 K55 ["exportInstanceToGlbAsync"]
      323 MOVE                             R29 R24
      324 MOVE                             R30 R25
      325 MOVE                             R31 R14
      326 GETTABLEKS                       R32 R0 K56 ["cachedExport"]
      328 CALL                             R26 6 2
      329 MOVE                             R18 R26
      330 MOVE                             R20 R27
      331 MOVE                             R24 R19
      332 JUMPIF                           R24 ; [+14]
      333 LOADB                            R24 0
      334 FASTCALL1                        TYPEOF R18 ; [+3]
      335 MOVE                             R26 R18
      336 GETIMPORT                        R25 K3 [typeof]
      338 CALL                             R25 1 1
      339 JUMPIFNOTEQKS                    R25 K4 ["string"] ; [+7]
      341 LENGTH                           R25 R18
      342 LOADN                            R26 0
      343 JUMPIFLT                         R26 R25 ; [+2]
      345 LOADB                            R24 0 +1
      346 LOADB                            R24 1
      347 FASTCALL2K                       ASSERT R24 K57 ; [+4]
      349 LOADK                            R25 K57 ["Failed to export or publish source"]
      350 GETIMPORT                        R23 K9 [assert]
      352 CALL                             R23 2 0
      353 SETTABLEKS                       R20 R10 K58 ["sourceExportScale"]
      355 MOVE                             R23 R15
      356 GETUPVAL                         R24 12
      357 CALL                             R24 0 1
      358 JUMPIFNOT                        R24 ; [+6]
      359 JUMPIFNOT                        R15 ; [+5]
      360 JUMPIFNOT                        R16 ; [+4]
      361 NAMECALL                         R24 R16 K59 ["Inverse"]
      363 CALL                             R24 1 1
      364 MUL                              R23 R15 R24
      365 GETTABLEKS                       R24 R0 K60 ["texturePreviewReference"]
      367 GETUPVAL                         R25 14
      368 CALL                             R25 0 1
      369 JUMPIFNOT                        R25 ; [+35]
      370 JUMPIFNOT                        R24 ; [+34]
      371 JUMPIFNOT                        R23 ; [+33]
      372 GETIMPORT                        R27 K62 [CFrame.identity]
      374 LOADK                            R28 K63 [0.0001]
      375 NAMECALL                         R25 R23 K64 ["FuzzyEq"]
      377 CALL                             R25 3 1
      378 JUMPIF                           R25 ; [+26]
      379 LOADK                            R25 K65 ["requestId=%* export is rotated relative to the preview; dropping the reapply plan"]
      380 MOVE                             R27 R4
      381 NAMECALL                         R25 R25 K54 ["format"]
      383 CALL                             R25 2 1
      384 GETTABLEKS                       R26 R9 K66 ["capabilities"]
      386 JUMPIFEQKNIL                     R26 ; [+14]
      388 GETTABLEKS                       R26 R9 K66 ["capabilities"]
      390 GETTABLEKS                       R26 R26 K67 ["debugLog"]
      392 JUMPIFNOT                        R26 ; [+8]
      393 GETIMPORT                        R26 K69 [print]
      395 LOADK                            R27 K70 ["[TextureGenOps] %*"]
      396 MOVE                             R29 R25
      397 NAMECALL                         R27 R27 K54 ["format"]
      399 CALL                             R27 2 1
      400 CALL                             R26 1 0
      401 GETTABLEKS                       R25 R2 K71 ["releaseReapplyPlan"]
      403 MOVE                             R26 R4
      404 CALL                             R25 1 0
      405 LOADB                            R25 0
      406 GETTABLEKS                       R26 R0 K23 ["model"]
      408 GETUPVAL                         R27 7
      409 GETTABLEKS                       R27 R27 K37 ["Enums"]
      411 GETTABLEKS                       R27 R27 K38 ["TextureGenModel"]
      413 GETTABLEKS                       R27 R27 K39 ["RbxTexture2"]
      415 JUMPIFNOTEQ                      R26 R27 ; [+5]
      417 JUMPIFEQKNIL                     R24 ; [+2]
      419 LOADB                            R25 0 +1
      420 LOADB                            R25 1
      421 JUMPIFNOT                        R25 ; [+3]
      422 GETTABLEKS                       R26 R0 K72 ["cameraExtrinsic"]
      424 JUMP                             ; [+1]
      425 LOADNIL                          R26
      426 JUMPIFNOT                        R26 ; [+11]
      427 JUMPIFNOT                        R23 ; [+10]
      428 GETUPVAL                         R27 15
      429 CALL                             R27 0 1
      430 JUMPIF                           R27 ; [+7]
      431 GETUPVAL                         R27 16
      432 GETTABLEKS                       R27 R27 K73 ["transformExtrinsic"]
      434 MOVE                             R28 R26
      435 MOVE                             R29 R23
      436 CALL                             R27 2 1
      437 MOVE                             R26 R27
      438 JUMPIFNOTEQKNIL                  R19 ; [+3]
      440 LOADK                            R27 K74 ["glb"]
      441 JUMP                             ; [+4]
      442 JUMPIFNOT                        R22 ; [+2]
      443 LOADK                            R27 K34 ["cachedAssetId"]
      444 JUMP                             ; [+1]
      445 LOADK                            R27 K75 ["publishedAssetId"]
      446 LOADK                            R28 K76 ["nil"]
      447 JUMPIFNOT                        R24 ; [+9]
      448 LOADK                            R29 K77 ["%*#%*"]
      449 GETTABLEKS                       R31 R24 K78 ["texturePreviewId"]
      451 GETTABLEKS                       R32 R24 K79 ["imageIndex"]
      453 NAMECALL                         R29 R29 K54 ["format"]
      455 CALL                             R29 3 1
      456 MOVE                             R28 R29
      457 LOADK                            R29 K80 ["requestId=%* inputSource=%* assetId=%* glbBytes=%* previewRef=%*"]
      458 MOVE                             R31 R4
      459 MOVE                             R32 R27
      460 ORK                              R33 R19 K81 ["none"]
      461 JUMPIFNOT                        R18 ; [+2]
      462 LENGTH                           R34 R18
      463 JUMP                             ; [+1]
      464 LOADN                            R34 0
      465 MOVE                             R35 R28
      466 NAMECALL                         R29 R29 K54 ["format"]
      468 CALL                             R29 6 1
      469 GETTABLEKS                       R30 R9 K66 ["capabilities"]
      471 JUMPIFEQKNIL                     R30 ; [+14]
      473 GETTABLEKS                       R30 R9 K66 ["capabilities"]
      475 GETTABLEKS                       R30 R30 K67 ["debugLog"]
      477 JUMPIFNOT                        R30 ; [+8]
      478 GETIMPORT                        R30 K69 [print]
      480 LOADK                            R31 K70 ["[TextureGenOps] %*"]
      481 MOVE                             R33 R29
      482 NAMECALL                         R31 R31 K54 ["format"]
      484 CALL                             R31 2 1
      485 CALL                             R30 1 0
      486 GETTABLEKS                       R29 R9 K82 ["startAsync"]
      488 DUPTABLE                         R30 K88 [{"glb", "assetId", "textPrompt", "image", "imageContentType", "texturePreviewId", "imageIndex", "keepExistingUv", "model", "cameraExtrinsic", "cameraIntrinsic"}]
      489 SETTABLEKS                       R18 R30 K74 ["glb"]
      491 SETTABLEKS                       R19 R30 K83 ["assetId"]
      493 SETTABLEKS                       R5 R30 K1 ["textPrompt"]
      495 JUMPIFNOTEQKNIL                  R24 ; [+4]
      497 GETTABLEKS                       R31 R0 K5 ["hintImage"]
      499 JUMP                             ; [+1]
      500 LOADNIL                          R31
      501 SETTABLEKS                       R31 R30 K84 ["image"]
      503 JUMPIFNOTEQKNIL                  R24 ; [+4]
      505 GETTABLEKS                       R31 R0 K89 ["hintImageContentType"]
      507 JUMP                             ; [+1]
      508 LOADNIL                          R31
      509 SETTABLEKS                       R31 R30 K85 ["imageContentType"]
      511 JUMPIFEQKNIL                     R24 ; [+4]
      513 GETTABLEKS                       R31 R24 K78 ["texturePreviewId"]
      515 JUMP                             ; [+1]
      516 LOADNIL                          R31
      517 SETTABLEKS                       R31 R30 K78 ["texturePreviewId"]
      519 JUMPIFEQKNIL                     R24 ; [+4]
      521 GETTABLEKS                       R31 R24 K79 ["imageIndex"]
      523 JUMP                             ; [+1]
      524 LOADNIL                          R31
      525 SETTABLEKS                       R31 R30 K79 ["imageIndex"]
      527 GETTABLEKS                       R31 R0 K86 ["keepExistingUv"]
      529 SETTABLEKS                       R31 R30 K86 ["keepExistingUv"]
      531 GETTABLEKS                       R31 R0 K23 ["model"]
      533 SETTABLEKS                       R31 R30 K23 ["model"]
      535 SETTABLEKS                       R26 R30 K72 ["cameraExtrinsic"]
      537 JUMPIFNOT                        R25 ; [+3]
      538 GETTABLEKS                       R31 R0 K87 ["cameraIntrinsic"]
      540 JUMP                             ; [+1]
      541 LOADNIL                          R31
      542 SETTABLEKS                       R31 R30 K87 ["cameraIntrinsic"]
      544 CALL                             R29 1 1
      545 GETTABLEKS                       R30 R29 K90 ["ok"]
      547 JUMPIFNOTEQKB                    R30 FALSE ; [+12]
      549 GETIMPORT                        R30 K92 [error]
      551 GETTABLEKS                       R31 R29 K93 ["errorMessage"]
      553 JUMPIF                           R31 ; [+4]
      554 GETUPVAL                         R31 0
      555 MOVE                             R32 R1
      556 LOADK                            R33 K94 ["FailedToGenerate"]
      557 CALL                             R31 2 1
      558 LOADN                            R32 0
      559 CALL                             R30 2 0
      560 GETTABLEKS                       R30 R29 K95 ["textureGenerationId"]
      562 FASTCALL1                        TYPEOF R30 ; [+3]
      563 MOVE                             R34 R30
      564 GETIMPORT                        R33 K3 [typeof]
      566 CALL                             R33 1 1
      567 JUMPIFEQKS                       R33 K4 ["string"] ; [+2]
      569 LOADB                            R32 0 +1
      570 LOADB                            R32 1
      571 FASTCALL2K                       ASSERT R32 K96 ; [+4]
      573 LOADK                            R33 K96 ["Missing textureGenerationId in startAsync response"]
      574 GETIMPORT                        R31 K9 [assert]
      576 CALL                             R31 2 0
      577 SETTABLEKS                       R30 R10 K97 ["generationId"]
      579 LOADK                            R31 K98 ["requestId=%* textureGenerationId=%*"]
      580 MOVE                             R33 R4
      581 MOVE                             R34 R30
      582 NAMECALL                         R31 R31 K54 ["format"]
      584 CALL                             R31 3 1
      585 GETTABLEKS                       R32 R9 K66 ["capabilities"]
      587 JUMPIFEQKNIL                     R32 ; [+14]
      589 GETTABLEKS                       R32 R9 K66 ["capabilities"]
      591 GETTABLEKS                       R32 R32 K67 ["debugLog"]
      593 JUMPIFNOT                        R32 ; [+8]
      594 GETIMPORT                        R32 K69 [print]
      596 LOADK                            R33 K70 ["[TextureGenOps] %*"]
      597 MOVE                             R35 R31
      598 NAMECALL                         R33 R33 K54 ["format"]
      600 CALL                             R33 2 1
      601 CALL                             R32 1 0
      602 GETUPVAL                         R31 1
      603 GETTABLEKS                       R31 R31 K99 ["pollForCompletedStatus"]
      605 GETTABLEKS                       R32 R9 K100 ["getStatusAsync"]
      607 MOVE                             R33 R30
      608 DUPCLOSURE                       R34 K101 [PROTO_9]
      609 NEWCLOSURE                       R35 P4
      610 CAPTURE                          UPVAL U0
      611 CAPTURE                          VAL R1
      612 LOADK                            R36 K94 ["FailedToGenerate"]
      613 LOADK                            R37 K102 ["TextureGen"]
      614 CALL                             R31 6 1
      615 SETTABLEKS                       R31 R10 K103 ["modelRbxmUrl"]
      617 GETUPVAL                         R32 17
      618 CALL                             R32 0 1
      619 JUMPIFNOT                        R32 ; [+9]
      620 GETTABLEKS                       R32 R2 K104 ["startPreloadInsertAsync"]
      622 MOVE                             R33 R10
      623 GETTABLEKS                       R34 R9 K105 ["publishAssetAsync"]
      625 GETTABLEKS                       R35 R9 K106 ["loadAssetAsync"]
      627 MOVE                             R36 R30
      628 CALL                             R32 4 0
      629 GETTABLEKS                       R32 R1 K32 ["meshGen"]
      631 GETTABLEKS                       R32 R32 K107 ["loadModelFromUrlAsync"]
      633 MOVE                             R33 R31
      634 CALL                             R32 1 1
      635 GETTABLEKS                       R34 R11 K108 ["Name"]
      637 LOADK                            R35 K109 [" (Textured)"]
      638 CONCAT                           R33 R34 R35
      639 SETTABLEKS                       R33 R32 K108 ["Name"]
      641 SETTABLEKS                       R32 R10 K110 ["previewAssets"]
      643 MOVE                             R33 R3
      644 JUMPIFNOT                        R33 ; [+2]
      645 GETTABLEKS                       R33 R3 K111 ["setPreviewImage"]
      647 JUMPIFNOT                        R33 ; [+8]
      648 GETTABLEKS                       R34 R1 K112 ["preview"]
      650 GETTABLEKS                       R34 R34 K113 ["capturePreviewImages"]
      652 MOVE                             R35 R32
      653 MOVE                             R36 R33
      654 GETUPVAL                         R37 18
      655 CALL                             R34 3 0
      656 LOADNIL                          R34
      657 SETTABLEKS                       R34 R10 K15 ["generationThread"]
      659 DUPTABLE                         R34 K114 [{"generationId", "modelRbxmUrl"}]
      660 SETTABLEKS                       R30 R34 K97 ["generationId"]
      662 SETTABLEKS                       R31 R34 K103 ["modelRbxmUrl"]
      664 CLOSEUPVALS                      R14
      665 RETURN                           R34 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 LOADK                            R4 K0 ["UserCancelled"]
        3 CALL                             R2 2 1
        4 JUMPIFNOTEQ                      R1 R2 ; [+9]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["Enums"]
        9 GETTABLEKS                       R2 R2 K2 ["FailureReason"]
       11 GETTABLEKS                       R2 R2 K3 ["GenerationCanceled"]
       13 RETURN                           R2 1
       14 GETUPVAL                         R2 2
       15 GETTABLEKS                       R2 R2 K4 ["classifyFailureReason"]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 -1
       19 RETURN                           R2 -1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K5 [{[1] = False, ["failureReason"], ["generationId"], ["isMultiMesh"]}]
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K6 ["Enums"]
        5 GETTABLEKS                       R2 R2 K7 ["FailureReason"]
        7 GETTABLEKS                       R2 R2 K8 ["GenerationCanceled"]
        9 SETTABLEKS                       R2 R1 K2 ["failureReason"]
       11 GETUPVAL                         R2 2
       12 GETTABLEKS                       R2 R2 K3 ["generationId"]
       14 SETTABLEKS                       R2 R1 K3 ["generationId"]
       16 GETUPVAL                         R2 2
       17 GETTABLEKS                       R2 R2 K9 ["isMultiMeshSource"]
       19 SETTABLEKS                       R2 R1 K4 ["isMultiMesh"]
       21 CALL                             R0 1 0
       22 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["start"]
        3 MOVE                             R5 R0
        4 MOVE                             R6 R1
        5 CALL                             R4 2 1
        6 JUMPIF                           R4 ; [+7]
        7 GETUPVAL                         R5 1
        8 MOVE                             R6 R0
        9 MOVE                             R7 R1
       10 MOVE                             R8 R2
       11 MOVE                             R9 R3
       12 CALL                             R5 4 1
       13 RETURN                           R5 1
       14 GETTABLEKS                       R5 R2 K1 ["getGenerationSession"]
       16 GETTABLEKS                       R6 R0 K2 ["requestId"]
       18 CALL                             R5 1 1
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          VAL R4
       21 CAPTURE                          UPVAL U2
       22 CAPTURE                          VAL R5
       23 SETTABLEKS                       R6 R5 K3 ["reportTextureGenCanceled"]
       25 GETUPVAL                         R7 1
       26 MOVE                             R8 R0
       27 MOVE                             R9 R1
       28 MOVE                             R10 R2
       29 MOVE                             R11 R3
       30 FASTPCALL                        pcall 5 ; [+2]
       31 GETIMPORT                        R6 K5 [pcall]
       33 CALL                             R6 5 2
       34 LOADNIL                          R8
       35 SETTABLEKS                       R8 R5 K3 ["reportTextureGenCanceled"]
       37 JUMPIFNOT                        R6 ; [+12]
       38 MOVE                             R8 R4
       39 DUPTABLE                         R9 K10 [{["success"] = True, ["generationId"], ["isMultiMesh"]}]
       40 GETTABLEKS                       R10 R7 K8 ["generationId"]
       42 SETTABLEKS                       R10 R9 K8 ["generationId"]
       44 GETTABLEKS                       R10 R5 K11 ["isMultiMeshSource"]
       46 SETTABLEKS                       R10 R9 K9 ["isMultiMesh"]
       48 CALL                             R8 1 0
       49 RETURN                           R7 1
       50 FASTCALL1                        TOSTRING R7 ; [+3]
       51 MOVE                             R9 R7
       52 GETIMPORT                        R8 K13 [tostring]
       54 CALL                             R8 1 1
       55 MOVE                             R9 R4
       56 DUPTABLE                         R10 K17 [{["success"] = False, ["errorMessage"], ["failureReason"], ["generationId"], ["isMultiMesh"]}]
       57 SETTABLEKS                       R8 R10 K15 ["errorMessage"]
       59 GETUPVAL                         R12 3
       60 MOVE                             R13 R1
       61 LOADK                            R14 K18 ["UserCancelled"]
       62 CALL                             R12 2 1
       63 JUMPIFNOTEQ                      R8 R12 ; [+9]
       65 GETUPVAL                         R11 2
       66 GETTABLEKS                       R11 R11 K19 ["Enums"]
       68 GETTABLEKS                       R11 R11 K20 ["FailureReason"]
       70 GETTABLEKS                       R11 R11 K21 ["GenerationCanceled"]
       72 JUMP                             ; [+5]
       73 GETUPVAL                         R11 4
       74 GETTABLEKS                       R11 R11 K22 ["classifyFailureReason"]
       76 MOVE                             R12 R8
       77 CALL                             R11 1 1
       78 SETTABLEKS                       R11 R10 K16 ["failureReason"]
       80 GETTABLEKS                       R11 R5 K8 ["generationId"]
       82 SETTABLEKS                       R11 R10 K8 ["generationId"]
       84 GETTABLEKS                       R11 R5 K11 ["isMultiMeshSource"]
       86 SETTABLEKS                       R11 R10 K9 ["isMultiMesh"]
       88 CALL                             R9 1 0
       89 GETIMPORT                        R9 K24 [error]
       91 MOVE                             R10 R7
       92 LOADN                            R11 0
       93 CALL                             R9 2 0
       94 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+19]
        3 GETTABLEKS                       R2 R1 K0 ["getGenerationSession"]
        5 GETTABLEKS                       R3 R0 K1 ["requestId"]
        7 CALL                             R2 1 1
        8 GETTABLEKS                       R3 R2 K2 ["reportTextureGenCanceled"]
       10 GETTABLEKS                       R4 R2 K3 ["generationThread"]
       12 JUMPIFNOT                        R3 ; [+9]
       13 JUMPIFNOT                        R4 ; [+8]
       14 GETIMPORT                        R5 K6 [coroutine.status]
       16 MOVE                             R6 R4
       17 CALL                             R5 1 1
       18 JUMPIFEQKS                       R5 K7 ["dead"] ; [+3]
       20 MOVE                             R5 R3
       21 CALL                             R5 0 0
       22 GETTABLEKS                       R2 R1 K8 ["cancelGenerationSession"]
       24 GETTABLEKS                       R3 R0 K1 ["requestId"]
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["reapplyPlan"]
        3 JUMPIF                           R2 ; [+9]
        4 GETUPVAL                         R3 1
        5 CALL                             R3 0 1
        6 JUMPIFNOT                        R3 ; [+4]
        7 GETIMPORT                        R3 K2 [warn]
        9 LOADK                            R4 K3 ["[TextureGen] no reapply plan (a part is rotated relative to the export pivot, or a rotated source was textured from a preview pick); falling back to replacing the source"]
       10 CALL                             R3 1 0
       11 LOADNIL                          R3
       12 RETURN                           R3 1
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K4 ["recording"]
       16 JUMPIF                           R3 ; [+9]
       17 GETUPVAL                         R3 1
       18 CALL                             R3 0 1
       19 JUMPIFNOT                        R3 ; [+4]
       20 GETIMPORT                        R3 K2 [warn]
       22 LOADK                            R4 K5 ["[TextureGen] no change-history recording available; falling back to replacing the source"]
       23 CALL                             R3 1 0
       24 LOADNIL                          R3
       25 RETURN                           R3 1
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K6 ["resolveIncomingParts"]
       29 MOVE                             R4 R0
       30 MOVE                             R5 R2
       31 DUPTABLE                         R6 K8 [{"descendGroups"}]
       32 GETUPVAL                         R7 4
       33 CALL                             R7 0 1
       34 SETTABLEKS                       R7 R6 K7 ["descendGroups"]
       36 CALL                             R3 3 1
       37 JUMPIF                           R3 ; [+25]
       38 GETUPVAL                         R4 1
       39 CALL                             R4 0 1
       40 JUMPIFNOT                        R4 ; [+20]
       41 GETIMPORT                        R4 K2 [warn]
       43 LOADK                            R6 K9 ["[TextureGen] could not match %* exported mesh(es) to the generated asset by name; "]
       44 GETTABLEKS                       R9 R2 K10 ["tokens"]
       46 LENGTH                           R8 R9
       47 NAMECALL                         R6 R6 K11 ["format"]
       49 CALL                             R6 2 1
       50 LOADK                            R7 K12 ["falling back to replacing the source\n"]
       51 GETUPVAL                         R8 3
       52 GETTABLEKS                       R8 R8 K13 ["describeMatchFailure"]
       54 MOVE                             R9 R2
       55 GETTABLEKS                       R10 R1 K14 ["sourceInstance"]
       57 MOVE                             R11 R0
       58 CALL                             R8 3 1
       59 CONCAT                           R5 R6 R8
       60 CALL                             R4 1 0
       61 LOADNIL                          R4
       62 RETURN                           R4 1
       63 GETUPVAL                         R4 3
       64 GETTABLEKS                       R4 R4 K15 ["canApplyPlan"]
       66 GETTABLEKS                       R5 R1 K14 ["sourceInstance"]
       68 MOVE                             R6 R2
       69 LOADB                            R7 1
       70 CALL                             R4 3 1
       71 JUMPIF                           R4 ; [+9]
       72 GETUPVAL                         R4 1
       73 CALL                             R4 0 1
       74 JUMPIFNOT                        R4 ; [+4]
       75 GETIMPORT                        R4 K2 [warn]
       77 LOADK                            R5 K16 ["[TextureGen] source mesh structure changed since generation (or is skinned/rigged); falling back to replacing the source"]
       78 CALL                             R4 1 0
       79 LOADNIL                          R4
       80 RETURN                           R4 1
       81 GETUPVAL                         R5 3
       82 GETTABLEKS                       R5 R5 K17 ["collectPartsInOrder"]
       84 GETTABLEKS                       R6 R1 K14 ["sourceInstance"]
       86 CALL                             R5 1 1
       87 GETTABLEN                        R4 R5 1
       88 GETUPVAL                         R5 5
       89 CALL                             R5 0 1
       90 JUMPIFNOT                        R5 ; [+41]
       91 GETUPVAL                         R5 6
       92 CALL                             R5 0 1
       93 JUMPIFNOT                        R5 ; [+38]
       94 GETUPVAL                         R6 0
       95 GETTABLEKS                       R6 R6 K18 ["textureGenModel"]
       97 MOVE                             R7 R6
       98 JUMPIF                           R7 ; [+3]
       99 GETUPVAL                         R7 7
      100 GETTABLEKS                       R7 R7 K19 ["DEFAULT_TEXTURE_GEN_MODEL"]
      102 GETUPVAL                         R8 7
      103 GETTABLEKS                       R8 R8 K20 ["Enums"]
      105 GETTABLEKS                       R8 R8 K21 ["TextureGenModel"]
      107 GETTABLEKS                       R8 R8 K22 ["RbxTexture2"]
      109 JUMPIFNOTEQ                      R7 R8 ; [+5]
      111 GETUPVAL                         R7 8
      112 CALL                             R7 0 1
      113 MOVE                             R5 R7
      114 JUMP                             ; [+3]
      115 GETUPVAL                         R7 9
      116 CALL                             R7 0 1
      117 MOVE                             R5 R7
      118 JUMPIFNOT                        R5 ; [+13]
      119 LOADB                            R5 0
      120 JUMPIFEQKNIL                     R4 ; [+11]
      122 GETUPVAL                         R5 3
      123 GETTABLEKS                       R5 R5 K23 ["isUnrotated"]
      125 MOVE                             R6 R4
      126 DUPTABLE                         R7 K25 [{"primaryOnly"}]
      127 GETTABLEKS                       R8 R2 K24 ["primaryOnly"]
      129 SETTABLEKS                       R8 R7 K24 ["primaryOnly"]
      131 CALL                             R5 2 1
      132 JUMPIFNOT                        R5 ; [+17]
      133 GETUPVAL                         R6 3
      134 GETTABLEKS                       R6 R6 K26 ["canFlipImportedPart"]
      136 GETTABLEKS                       R7 R1 K14 ["sourceInstance"]
      138 MOVE                             R8 R2
      139 CALL                             R6 2 1
      140 JUMPIF                           R6 ; [+9]
      141 GETUPVAL                         R6 1
      142 CALL                             R6 0 1
      143 JUMPIFNOT                        R6 ; [+4]
      144 GETIMPORT                        R6 K2 [warn]
      146 LOADK                            R7 K27 ["[TextureGen] cannot cancel the import rotation in place; falling back to replacing the source"]
      147 CALL                             R6 1 0
      148 LOADNIL                          R6
      149 RETURN                           R6 1
      150 GETTABLEKS                       R6 R1 K14 ["sourceInstance"]
      152 GETTABLEKS                       R7 R1 K28 ["replaceInPlace"]
      154 JUMPIF                           R7 ; [+14]
      155 GETUPVAL                         R7 10
      156 GETTABLEKS                       R7 R7 K29 ["cloneAsArchivable"]
      158 GETTABLEKS                       R8 R1 K14 ["sourceInstance"]
      160 LOADB                            R9 1
      161 CALL                             R7 2 1
      162 JUMPIF                           R7 ; [+2]
      163 LOADNIL                          R8
      164 RETURN                           R8 1
      165 MOVE                             R6 R7
      166 GETUPVAL                         R8 0
      167 SETTABLEKS                       R7 R8 K30 ["reappliedClone"]
      169 GETUPVAL                         R7 3
      170 GETTABLEKS                       R7 R7 K31 ["applyPlan"]
      172 MOVE                             R8 R6
      173 MOVE                             R9 R2
      174 MOVE                             R10 R3
      175 CALL                             R7 3 1
      176 JUMPIF                           R7 ; [+13]
      177 GETUPVAL                         R7 0
      178 GETTABLEKS                       R7 R7 K30 ["reappliedClone"]
      180 JUMPIFNOT                        R7 ; [+7]
      181 NAMECALL                         R8 R7 K32 ["Destroy"]
      183 CALL                             R8 1 0
      184 GETUPVAL                         R8 0
      185 LOADNIL                          R9
      186 SETTABLEKS                       R9 R8 K30 ["reappliedClone"]
      188 LOADNIL                          R8
      189 RETURN                           R8 1
      190 GETTABLEKS                       R7 R1 K28 ["replaceInPlace"]
      192 JUMPIF                           R7 ; [+54]
      193 GETTABLEKS                       R7 R1 K33 ["sourcePivotCFrame"]
      195 GETUPVAL                         R8 11
      196 CALL                             R8 0 1
      197 JUMPIFNOT                        R8 ; [+25]
      198 JUMPIFNOT                        R7 ; [+24]
      199 GETUPVAL                         R8 10
      200 GETTABLEKS                       R8 R8 K34 ["computeBesideSourceOffsetX"]
      202 MOVE                             R9 R6
      203 GETTABLEKS                       R10 R1 K35 ["sourceLocalSize"]
      205 CALL                             R8 2 1
      206 GETUPVAL                         R9 10
      207 GETTABLEKS                       R9 R9 K36 ["applyWorldTransform"]
      209 MOVE                             R10 R6
      210 GETIMPORT                        R13 K39 [CFrame.new]
      212 MOVE                             R14 R8
      213 LOADN                            R15 0
      214 LOADN                            R16 0
      215 CALL                             R13 3 1
      216 MUL                              R12 R7 R13
      217 NAMECALL                         R13 R7 K40 ["Inverse"]
      219 CALL                             R13 1 1
      220 MUL                              R11 R12 R13
      221 CALL                             R9 2 0
      222 JUMP                             ; [+9]
      223 GETUPVAL                         R8 10
      224 GETTABLEKS                       R8 R8 K41 ["placeAssetNextToSource"]
      226 MOVE                             R9 R6
      227 GETTABLEKS                       R10 R1 K33 ["sourcePivotCFrame"]
      229 GETTABLEKS                       R11 R1 K35 ["sourceLocalSize"]
      231 CALL                             R8 3 0
      232 GETTABLEKS                       R9 R1 K14 ["sourceInstance"]
      234 GETTABLEKS                       R9 R9 K42 ["Name"]
      236 LOADK                            R10 K43 [" (Textured)"]
      237 CONCAT                           R8 R9 R10
      238 SETTABLEKS                       R8 R6 K42 ["Name"]
      240 GETTABLEKS                       R8 R1 K44 ["sourceParent"]
      242 JUMPIF                           R8 ; [+2]
      243 GETIMPORT                        R8 K46 [workspace]
      245 SETTABLEKS                       R8 R6 K47 ["Parent"]
      247 JUMPIFNOT                        R5 ; [+6]
      248 GETUPVAL                         R7 3
      249 GETTABLEKS                       R7 R7 K48 ["flipImportedPart"]
      251 MOVE                             R8 R6
      252 MOVE                             R9 R2
      253 CALL                             R7 2 0
      254 NAMECALL                         R7 R0 K32 ["Destroy"]
      256 CALL                             R7 1 0
      257 GETUPVAL                         R7 0
      258 SETTABLEKS                       R6 R7 K49 ["reappliedTarget"]
      260 RETURN                           R6 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 JUMPIF                           R2 ; [+5]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K0 ["stripTokenNames"]
        8 MOVE                             R4 R0
        9 CALL                             R3 1 0
       10 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R2 R0 K0 ["textureGenModel"]
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R2 2
        9 CALL                             R2 0 1
       10 NOT                              R1 R2
       11 JUMPIFNOT                        R1 ; [+23]
       12 GETTABLEKS                       R2 R0 K0 ["textureGenModel"]
       14 MOVE                             R3 R2
       15 JUMPIF                           R3 ; [+3]
       16 GETUPVAL                         R3 3
       17 GETTABLEKS                       R3 R3 K1 ["DEFAULT_TEXTURE_GEN_MODEL"]
       19 GETUPVAL                         R4 3
       20 GETTABLEKS                       R4 R4 K2 ["Enums"]
       22 GETTABLEKS                       R4 R4 K3 ["TextureGenModel"]
       24 GETTABLEKS                       R4 R4 K4 ["RbxTexture2"]
       26 JUMPIFNOTEQ                      R3 R4 ; [+5]
       28 GETUPVAL                         R3 4
       29 CALL                             R3 0 1
       30 MOVE                             R1 R3
       31 RETURN                           R1 1
       32 GETUPVAL                         R3 5
       33 CALL                             R3 0 1
       34 MOVE                             R1 R3
       35 RETURN                           R1 1

PROTO_19:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolveInsertAssetAsync"]
        3 MOVE                             R4 R0
        4 GETTABLEKS                       R5 R1 K1 ["publishAssetAsync"]
        6 GETTABLEKS                       R6 R1 K2 ["loadAssetAsync"]
        8 MOVE                             R7 R2
        9 CALL                             R3 4 -1
       10 RETURN                           R3 -1

PROTO_20:
        0 GETTABLEKS                       R3 R2 K0 ["reapplyPlan"]
        2 JUMPIFNOT                        R3 ; [+17]
        3 GETTABLEKS                       R4 R2 K1 ["sourceMeshCFrame"]
        5 JUMPIFNOT                        R4 ; [+3]
        6 GETTABLEKS                       R3 R2 K1 ["sourceMeshCFrame"]
        8 RETURN                           R3 1
        9 LOADK                            R6 K2 ["PVInstance"]
       10 NAMECALL                         R4 R1 K3 ["IsA"]
       12 CALL                             R4 2 1
       13 JUMPIFNOT                        R4 ; [+4]
       14 NAMECALL                         R3 R1 K4 ["GetPivot"]
       16 CALL                             R3 1 1
       17 RETURN                           R3 1
       18 LOADNIL                          R3
       19 RETURN                           R3 1
       20 GETTABLEKS                       R3 R0 K5 ["useSourceMeshCFrameForPivot"]
       22 JUMPIF                           R3 ; [+2]
       23 GETUPVAL                         R3 0
       24 CALL                             R3 0 1
       25 JUMPIFNOT                        R3 ; [+11]
       26 GETTABLEKS                       R5 R2 K1 ["sourceMeshCFrame"]
       28 JUMPIFNOT                        R5 ; [+8]
       29 GETIMPORT                        R4 K8 [CFrame.new]
       31 GETTABLEKS                       R5 R2 K1 ["sourceMeshCFrame"]
       33 GETTABLEKS                       R5 R5 K9 ["Position"]
       35 CALL                             R4 1 1
       36 RETURN                           R4 1
       37 LOADK                            R7 K2 ["PVInstance"]
       38 NAMECALL                         R5 R1 K3 ["IsA"]
       40 CALL                             R5 2 1
       41 JUMPIFNOT                        R5 ; [+4]
       42 NAMECALL                         R4 R1 K4 ["GetPivot"]
       44 CALL                             R4 1 1
       45 RETURN                           R4 1
       46 LOADNIL                          R4
       47 RETURN                           R4 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isMultiMeshSource"]
        3 JUMPIFNOT                        R2 ; [+82]
        4 MOVE                             R2 R0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 LOADB                            R7 0
        9 SETTABLEKS                       R7 R6 K1 ["Archivable"]
       11 NAMECALL                         R7 R6 K2 ["GetDescendants"]
       13 CALL                             R7 1 3
       14 FORGPREP                         R7
       15 LOADB                            R12 0
       16 SETTABLEKS                       R12 R11 K1 ["Archivable"]
       18 FORGLOOP                         R7 2 ; [-4]
       20 FORGLOOP                         R2 2 ; [-13]
       22 GETUPVAL                         R2 1
       23 GETTABLEKS                       R2 R2 K3 ["collectFlattenedParts"]
       25 MOVE                             R3 R0
       26 DUPTABLE                         R4 K5 [{"exporterWrappers"}]
       27 GETUPVAL                         R5 2
       28 CALL                             R5 0 1
       29 SETTABLEKS                       R5 R4 K4 ["exporterWrappers"]
       31 CALL                             R2 2 1
       32 LENGTH                           R5 R2
       33 LOADN                            R6 0
       34 JUMPIFLT                         R6 R5 ; [+2]
       36 LOADB                            R4 0 +1
       37 LOADB                            R4 1
       38 FASTCALL2K                       ASSERT R4 K6 ; [+4]
       40 LOADK                            R5 K6 ["No parts returned when loading textured model asset"]
       41 GETIMPORT                        R3 K8 [assert]
       43 CALL                             R3 2 0
       44 GETIMPORT                        R3 K11 [Instance.new]
       46 LOADK                            R4 K12 ["Model"]
       47 CALL                             R3 1 1
       48 MOVE                             R4 R2
       49 LOADNIL                          R5
       50 LOADNIL                          R6
       51 FORGPREP                         R4
       52 LOADB                            R9 1
       53 SETTABLEKS                       R9 R8 K1 ["Archivable"]
       55 NAMECALL                         R9 R8 K2 ["GetDescendants"]
       57 CALL                             R9 1 3
       58 FORGPREP                         R9
       59 LOADB                            R14 1
       60 SETTABLEKS                       R14 R13 K1 ["Archivable"]
       62 FORGLOOP                         R9 2 ; [-4]
       64 GETUPVAL                         R9 3
       65 MOVE                             R10 R8
       66 LOADB                            R11 1
       67 CALL                             R9 2 0
       68 SETTABLEKS                       R3 R8 K13 ["Parent"]
       70 FORGLOOP                         R4 2 ; [-19]
       72 MOVE                             R4 R0
       73 LOADNIL                          R5
       74 LOADNIL                          R6
       75 FORGPREP                         R4
       76 GETTABLEKS                       R9 R8 K13 ["Parent"]
       78 JUMPIFNOTEQKNIL                  R9 ; [+4]
       80 NAMECALL                         R9 R8 K14 ["Destroy"]
       82 CALL                             R9 1 0
       83 FORGLOOP                         R4 2 ; [-8]
       85 RETURN                           R3 1
       86 LOADNIL                          R2
       87 GETUPVAL                         R3 4
       88 CALL                             R3 0 1
       89 JUMPIFNOT                        R3 ; [+22]
       90 GETUPVAL                         R3 5
       91 GETTABLEKS                       R3 R3 K15 ["findPrimaryMeshPart"]
       93 MOVE                             R4 R0
       94 CALL                             R3 1 1
       95 MOVE                             R2 R3
       96 JUMPIFNOT                        R2 ; [+41]
       97 NAMECALL                         R3 R2 K2 ["GetDescendants"]
       99 CALL                             R3 1 3
      100 FORGPREP                         R3
      101 LOADK                            R10 K16 ["BasePart"]
      102 NAMECALL                         R8 R7 K17 ["IsA"]
      104 CALL                             R8 2 1
      105 JUMPIFNOT                        R8 ; [+3]
      106 NAMECALL                         R8 R7 K14 ["Destroy"]
      108 CALL                             R8 1 0
      109 FORGLOOP                         R3 2 ; [-9]
      111 JUMP                             ; [+26]
      112 GETUPVAL                         R3 1
      113 GETTABLEKS                       R3 R3 K3 ["collectFlattenedParts"]
      115 MOVE                             R4 R0
      116 CALL                             R3 1 1
      117 LENGTH                           R6 R3
      118 JUMPIFEQKN                       R6 K18 [1] ; [+2]
      120 LOADB                            R5 0 +1
      121 LOADB                            R5 1
      122 LOADK                            R6 K19 ["Expected exactly one part when loading textured model asset, got %*"]
      123 LENGTH                           R8 R3
      124 NAMECALL                         R6 R6 K20 ["format"]
      126 CALL                             R6 2 1
      127 FASTCALL2                        ASSERT R5 R6 ; [+3]
      129 GETIMPORT                        R4 K8 [assert]
      131 CALL                             R4 2 0
      132 GETUPVAL                         R4 1
      133 GETTABLEKS                       R4 R4 K21 ["resolveSingleMeshPart"]
      135 GETTABLEN                        R5 R3 1
      136 CALL                             R4 1 1
      137 MOVE                             R2 R4
      138 FASTCALL2K                       ASSERT R2 K22 ; [+5]
      140 MOVE                             R4 R2
      141 LOADK                            R5 K22 ["Textured model asset root is not a MeshPart"]
      142 GETIMPORT                        R3 K8 [assert]
      144 CALL                             R3 2 0
      145 GETUPVAL                         R3 0
      146 GETTABLEKS                       R3 R3 K23 ["sourceExportScale"]
      148 JUMPIFNOT                        R3 ; [+7]
      149 JUMPIFEQKN                       R3 K18 [1] ; [+6]
      151 GETTABLEKS                       R4 R2 K24 ["Size"]
      153 DIV                              R4 R4 R3
      154 SETTABLEKS                       R4 R2 K24 ["Size"]
      156 RETURN                           R2 1

PROTO_22:
        0 GETTABLEKS                       R2 R1 K0 ["sourcePivotCFrame"]
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["isMultiMeshSource"]
        7 JUMPIFNOT                        R3 ; [+18]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["reapplyPlan"]
       11 JUMPIFNOT                        R4 ; [+2]
       12 MOVE                             R3 R2
       13 JUMP                             ; [+5]
       14 GETIMPORT                        R3 K5 [CFrame.new]
       16 GETTABLEKS                       R4 R2 K6 ["Position"]
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K7 ["applyWorldTransform"]
       22 MOVE                             R5 R0
       23 MOVE                             R6 R3
       24 CALL                             R4 2 0
       25 RETURN                           R0 0
       26 MOVE                             R5 R2
       27 NAMECALL                         R3 R0 K8 ["PivotTo"]
       29 CALL                             R3 2 0
       30 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["isMultiMeshSource"]
        3 JUMPIF                           R3 ; [+8]
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["placeAssetNextToSource"]
        7 MOVE                             R4 R0
        8 MOVE                             R5 R1
        9 MOVE                             R6 R2
       10 CALL                             R3 3 0
       11 RETURN                           R0 0
       12 JUMPIFNOT                        R1 ; [+5]
       13 LOADK                            R5 K2 ["PVInstance"]
       14 NAMECALL                         R3 R0 K3 ["IsA"]
       16 CALL                             R3 2 1
       17 JUMPIF                           R3 ; [+1]
       18 RETURN                           R0 0
       19 GETUPVAL                         R3 1
       20 GETTABLEKS                       R3 R3 K4 ["computeBesideSourceOffsetX"]
       22 MOVE                             R4 R0
       23 MOVE                             R5 R2
       24 CALL                             R3 2 1
       25 GETIMPORT                        R4 K7 [CFrame.new]
       27 LOADN                            R7 0
       28 LOADN                            R8 0
       29 FASTCALL3                        VECTOR R3 R7 R8
       31 MOVE                             R6 R3
       32 GETIMPORT                        R5 K9 [Vector3.new]
       34 CALL                             R5 3 1
       35 CALL                             R4 1 1
       36 GETUPVAL                         R6 0
       37 GETTABLEKS                       R6 R6 K10 ["reapplyPlan"]
       39 JUMPIFNOT                        R6 ; [+2]
       40 MUL                              R5 R1 R4
       41 JUMP                             ; [+6]
       42 GETIMPORT                        R6 K7 [CFrame.new]
       44 GETTABLEKS                       R7 R1 K11 ["Position"]
       46 CALL                             R6 1 1
       47 MUL                              R5 R6 R4
       48 GETUPVAL                         R6 1
       49 GETTABLEKS                       R6 R6 K12 ["applyWorldTransform"]
       51 MOVE                             R7 R0
       52 MOVE                             R8 R5
       53 CALL                             R6 2 0
       54 RETURN                           R0 0

PROTO_24:
        0 GETTABLEKS                       R4 R2 K0 ["getGenerationSession"]
        2 GETTABLEKS                       R5 R0 K1 ["requestId"]
        4 CALL                             R4 1 1
        5 NEWCLOSURE                       R5 P0
        6 CAPTURE                          VAL R4
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          UPVAL U7
       16 CAPTURE                          UPVAL U8
       17 CAPTURE                          UPVAL U9
       18 GETUPVAL                         R6 8
       19 GETTABLEKS                       R6 R6 K2 ["insertGeneratedModelAsync"]
       21 MOVE                             R7 R0
       22 MOVE                             R8 R1
       23 MOVE                             R9 R2
       24 DUPTABLE                         R10 K20 [{["requireService"], ["applyInPlace"], ["suffix"] = " (Textured)", ["tagKind"] = "TexturedMesh", ["generationType"], ["recordingLabel"] = "Insert AI Textured Model", ["opName"] = "insertTexturedModelAsync", ["shouldCompensateImportRotation"], ["resolveInsertAsync"], ["computeSourcePivot"], ["assembleResult"], ["applyReplaceTransform"], ["placeBesideSource"]}]
       25 GETUPVAL                         R11 10
       26 SETTABLEKS                       R11 R10 K3 ["requireService"]
       28 GETUPVAL                         R12 11
       29 CALL                             R12 0 1
       30 JUMPIFNOT                        R12 ; [+4]
       31 NEWCLOSURE                       R11 P1
       32 CAPTURE                          VAL R5
       33 CAPTURE                          UPVAL U1
       34 JUMP                             ; [+1]
       35 LOADNIL                          R11
       36 SETTABLEKS                       R11 R10 K4 ["applyInPlace"]
       38 GETUPVAL                         R11 12
       39 GETTABLEKS                       R11 R11 K21 ["Enums"]
       41 GETTABLEKS                       R11 R11 K22 ["GenerationType"]
       43 GETTABLEKS                       R11 R11 K23 ["TextureGen"]
       45 SETTABLEKS                       R11 R10 K9 ["generationType"]
       47 DUPCLOSURE                       R11 K24 [PROTO_18]
       48 CAPTURE                          UPVAL U4
       49 CAPTURE                          UPVAL U13
       50 CAPTURE                          UPVAL U11
       51 CAPTURE                          UPVAL U5
       52 CAPTURE                          UPVAL U6
       53 CAPTURE                          UPVAL U7
       54 SETTABLEKS                       R11 R10 K14 ["shouldCompensateImportRotation"]
       56 GETUPVAL                         R12 14
       57 CALL                             R12 0 1
       58 JUMPIFNOT                        R12 ; [+3]
       59 NEWCLOSURE                       R11 P3
       60 CAPTURE                          VAL R2
       61 JUMP                             ; [+1]
       62 LOADNIL                          R11
       63 SETTABLEKS                       R11 R10 K15 ["resolveInsertAsync"]
       65 DUPCLOSURE                       R11 K25 [PROTO_20]
       66 CAPTURE                          UPVAL U15
       67 SETTABLEKS                       R11 R10 K16 ["computeSourcePivot"]
       69 NEWCLOSURE                       R11 P5
       70 CAPTURE                          VAL R4
       71 CAPTURE                          UPVAL U8
       72 CAPTURE                          UPVAL U2
       73 CAPTURE                          UPVAL U16
       74 CAPTURE                          UPVAL U9
       75 CAPTURE                          UPVAL U1
       76 SETTABLEKS                       R11 R10 K17 ["assembleResult"]
       78 NEWCLOSURE                       R11 P6
       79 CAPTURE                          VAL R4
       80 CAPTURE                          UPVAL U8
       81 SETTABLEKS                       R11 R10 K18 ["applyReplaceTransform"]
       83 NEWCLOSURE                       R11 P7
       84 CAPTURE                          VAL R4
       85 CAPTURE                          UPVAL U8
       86 SETTABLEKS                       R11 R10 K19 ["placeBesideSource"]
       88 MOVE                             R11 R3
       89 CALL                             R6 5 0
       90 RETURN                           R0 0

PROTO_25:
        0 GETTABLEKS                       R1 R0 K0 ["reappliedTarget"]
        2 JUMPIF                           R1 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETTABLEKS                       R2 R0 K1 ["reappliedClone"]
        7 JUMPIFNOT                        R2 ; [+13]
        8 LOADNIL                          R3
        9 SETTABLEKS                       R3 R2 K2 ["Parent"]
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K3 ["releaseReapplyPlan"]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["requestId"]
       17 CALL                             R3 1 0
       18 GETTABLEKS                       R3 R0 K5 ["sourceInstance"]
       20 RETURN                           R3 1
       21 GETTABLEKS                       R3 R0 K6 ["reapplyPlan"]
       23 JUMPIFNOT                        R3 ; [+7]
       24 GETUPVAL                         R4 2
       25 GETTABLEKS                       R4 R4 K7 ["revertPlan"]
       27 MOVE                             R5 R1
       28 MOVE                             R6 R3
       29 CALL                             R4 2 1
       30 JUMPIF                           R4 ; [+9]
       31 GETUPVAL                         R4 3
       32 CALL                             R4 0 1
       33 JUMPIFNOT                        R4 ; [+4]
       34 GETIMPORT                        R4 K9 [warn]
       36 LOADK                            R5 K10 ["[TextureGen] could not restore the original meshes; leaving the textured result in place"]
       37 CALL                             R4 1 0
       38 LOADNIL                          R4
       39 RETURN                           R4 1
       40 GETUPVAL                         R4 2
       41 GETTABLEKS                       R4 R4 K11 ["unflipImportedPart"]
       43 MOVE                             R5 R1
       44 MOVE                             R6 R3
       45 CALL                             R4 2 0
       46 GETUPVAL                         R4 0
       47 GETTABLEKS                       R4 R4 K12 ["restoreAIGeneratedMarks"]
       49 MOVE                             R5 R1
       50 GETTABLEKS                       R6 R0 K13 ["priorAIMarks"]
       52 CALL                             R4 2 0
       53 GETUPVAL                         R6 4
       54 GETTABLEKS                       R6 R6 K14 ["getUniqueTag"]
       56 LOADK                            R7 K15 ["TexturedMesh"]
       57 GETUPVAL                         R8 1
       58 GETTABLEKS                       R8 R8 K4 ["requestId"]
       60 CALL                             R6 2 -1
       61 NAMECALL                         R4 R1 K16 ["RemoveTag"]
       63 CALL                             R4 -1 0
       64 GETUPVAL                         R4 0
       65 GETTABLEKS                       R4 R4 K3 ["releaseReapplyPlan"]
       67 GETUPVAL                         R5 1
       68 GETTABLEKS                       R5 R5 K4 ["requestId"]
       70 CALL                             R4 1 0
       71 RETURN                           R1 1

PROTO_26:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["revertInsertedModelAsync"]
        3 MOVE                             R4 R0
        4 MOVE                             R5 R1
        5 MOVE                             R6 R2
        6 DUPTABLE                         R7 K6 [{["recordingLabel"] = "Revert AI Textured Model", ["opName"] = "revertInsertAsync", ["revertInPlace"]}]
        7 GETUPVAL                         R9 1
        8 CALL                             R9 0 1
        9 JUMPIFNOT                        R9 ; [+7]
       10 NEWCLOSURE                       R8 P0
       11 CAPTURE                          VAL R2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 JUMP                             ; [+1]
       17 LOADNIL                          R8
       18 SETTABLEKS                       R8 R7 K5 ["revertInPlace"]
       20 CALL                             R3 4 -1
       21 RETURN                           R3 -1

PROTO_27:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R2 R1 K0 ["releaseReapplyPlan"]
        5 GETTABLEKS                       R3 R0 K1 ["requestId"]
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["preview"]
        3 GETTABLEKS                       R0 R0 K1 ["captureSinglePreviewImageAsync"]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 2
        7 GETTABLEKS                       R2 R2 K2 ["SEED_IMAGE_PREVIEW_AZIMUTH"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["SEED_IMAGE_PREVIEW_ELEVATION"]
       12 CALL                             R0 3 -1
       13 RETURN                           R0 -1

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{[1] = "png"}]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_30:
        0 GETTABLEKS                       R2 R1 K0 ["instances"]
        2 GETTABLEKS                       R2 R2 K1 ["getInstanceFromUniqueId"]
        4 GETTABLEKS                       R3 R0 K2 ["selectedUniqueId"]
        6 CALL                             R2 1 1
        7 JUMPIFNOT                        R2 ; [+6]
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K3 ["isTextureableInstance"]
       11 MOVE                             R4 R2
       12 CALL                             R3 1 1
       13 JUMPIF                           R3 ; [+2]
       14 LOADNIL                          R3
       15 RETURN                           R3 1
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          VAL R2
       19 CAPTURE                          UPVAL U1
       20 FASTPCALL                        pcall 1 ; [+2]
       21 GETIMPORT                        R3 K5 [pcall]
       23 CALL                             R3 1 2
       24 JUMPIFNOT                        R3 ; [+9]
       25 FASTCALL1                        TYPEOF R4 ; [+3]
       26 MOVE                             R6 R4
       27 GETIMPORT                        R5 K7 [typeof]
       29 CALL                             R5 1 1
       30 JUMPIFNOTEQKS                    R5 K8 ["string"] ; [+3]
       32 JUMPIFNOTEQKS                    R4 K9 [""] ; [+3]
       34 LOADNIL                          R5
       35 RETURN                           R5 1
       36 GETTABLEKS                       R5 R1 K10 ["preview"]
       38 GETTABLEKS                       R5 R5 K11 ["getImageDataBase64Async"]
       40 JUMPIF                           R5 ; [+6]
       41 GETIMPORT                        R6 K13 [warn]
       43 LOADK                            R7 K14 ["[TextureGen] preview.getImageDataBase64Async unavailable; cannot produce preview image bytes"]
       44 CALL                             R6 1 0
       45 LOADNIL                          R6
       46 RETURN                           R6 1
       47 NEWCLOSURE                       R7 P1
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R4
       50 FASTPCALL                        pcall 1 ; [+2]
       51 GETIMPORT                        R6 K5 [pcall]
       53 CALL                             R6 1 2
       54 JUMPIFNOT                        R6 ; [+9]
       55 FASTCALL1                        TYPEOF R7 ; [+3]
       56 MOVE                             R9 R7
       57 GETIMPORT                        R8 K7 [typeof]
       59 CALL                             R8 1 1
       60 JUMPIFNOTEQKS                    R8 K8 ["string"] ; [+3]
       62 JUMPIFNOTEQKS                    R7 K9 [""] ; [+3]
       64 LOADNIL                          R8
       65 RETURN                           R8 1
       66 DUPTABLE                         R8 K18 [{["imageBase64"], ["mimeType"] = "image/png"}]
       67 SETTABLEKS                       R7 R8 K15 ["imageBase64"]
       69 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3dCore"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Preview"]
       11 GETTABLEKS                       R2 R2 K7 ["CameraMathOps"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Constants"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Gen3dTypes"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K10 ["GenerationSessions"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K11 ["GenerationUtils"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K12 ["HostSurface"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R0 K13 ["MeshReapply"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K5 [require]
       46 GETTABLEKS                       R9 R0 K14 ["PreviewCarousel"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K5 [require]
       51 GETTABLEKS                       R10 R0 K15 ["Selection"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K5 [require]
       56 GETIMPORT                        R11 K1 [script]
       58 GETTABLEKS                       R11 R11 K16 ["Parent"]
       60 GETTABLEKS                       R11 R11 K17 ["TextureGenStrings"]
       62 CALL                             R10 1 1
       63 GETIMPORT                        R11 K5 [require]
       65 GETIMPORT                        R12 K1 [script]
       67 GETTABLEKS                       R12 R12 K16 ["Parent"]
       69 GETTABLEKS                       R12 R12 K18 ["TextureGenTelemetry"]
       71 CALL                             R11 1 1
       72 GETIMPORT                        R12 K5 [require]
       74 GETTABLEKS                       R13 R0 K19 ["Flags"]
       76 GETTABLEKS                       R13 R13 K20 ["getFFlagDebugReapplyInPlace"]
       78 CALL                             R12 1 1
       79 GETIMPORT                        R13 K5 [require]
       81 GETTABLEKS                       R14 R0 K19 ["Flags"]
       83 GETTABLEKS                       R14 R14 K21 ["getFFlagGen3dCompensateImportRotationRbxTexture1"]
       85 CALL                             R13 1 1
       86 GETIMPORT                        R14 K5 [require]
       88 GETTABLEKS                       R15 R0 K19 ["Flags"]
       90 GETTABLEKS                       R15 R15 K22 ["getFFlagGen3dCompensateImportRotationRbxTexture2"]
       92 CALL                             R14 1 1
       93 GETIMPORT                        R15 K5 [require]
       95 GETTABLEKS                       R16 R0 K19 ["Flags"]
       97 GETTABLEKS                       R16 R16 K23 ["getFFlagGen3dExportMeshAtOrigin"]
       99 CALL                             R15 1 1
      100 GETIMPORT                        R16 K5 [require]
      102 GETTABLEKS                       R17 R0 K19 ["Flags"]
      104 GETTABLEKS                       R17 R17 K24 ["getFFlagGen3dFlattenExporterWrappers"]
      106 CALL                             R16 1 1
      107 GETIMPORT                        R17 K5 [require]
      109 GETTABLEKS                       R18 R0 K19 ["Flags"]
      111 GETTABLEKS                       R18 R18 K25 ["getFFlagGen3dPreloadInsertAsset"]
      113 CALL                             R17 1 1
      114 GETIMPORT                        R18 K5 [require]
      116 GETTABLEKS                       R19 R0 K19 ["Flags"]
      118 GETTABLEKS                       R19 R19 K26 ["getFFlagGen3dTextureGenAssetIdUpload"]
      120 CALL                             R18 1 1
      121 GETIMPORT                        R19 K5 [require]
      123 GETTABLEKS                       R20 R0 K19 ["Flags"]
      125 GETTABLEKS                       R20 R20 K27 ["getFFlagGen3dTextureGenDerotatePreviewExport"]
      127 CALL                             R19 1 1
      128 GETIMPORT                        R20 K5 [require]
      130 GETTABLEKS                       R21 R0 K19 ["Flags"]
      132 GETTABLEKS                       R21 R21 K28 ["getFFlagGen3dTextureGenFlipReappliedPart"]
      134 CALL                             R20 1 1
      135 GETIMPORT                        R21 K5 [require]
      137 GETTABLEKS                       R22 R0 K19 ["Flags"]
      139 GETTABLEKS                       R22 R22 K29 ["getFFlagGen3dTextureGenMultiMeshExport"]
      141 CALL                             R21 1 1
      142 GETIMPORT                        R22 K5 [require]
      144 GETTABLEKS                       R23 R0 K19 ["Flags"]
      146 GETTABLEKS                       R23 R23 K30 ["getFFlagGen3dTextureGenPartialReapply"]
      148 CALL                             R22 1 1
      149 GETIMPORT                        R23 K5 [require]
      151 GETTABLEKS                       R24 R0 K19 ["Flags"]
      153 GETTABLEKS                       R24 R24 K31 ["getFFlagGen3dTextureGenPlanMatchesPreviewSource"]
      155 CALL                             R23 1 1
      156 GETIMPORT                        R24 K5 [require]
      158 GETTABLEKS                       R25 R0 K19 ["Flags"]
      160 GETTABLEKS                       R25 R25 K32 ["getFFlagGen3dTextureGenReapplyCachedAssetId"]
      162 CALL                             R24 1 1
      163 GETIMPORT                        R25 K5 [require]
      165 GETTABLEKS                       R26 R0 K19 ["Flags"]
      167 GETTABLEKS                       R26 R26 K33 ["getFFlagGen3dTextureGenReapplyImportRotationFix"]
      169 CALL                             R25 1 1
      170 GETIMPORT                        R26 K5 [require]
      172 GETTABLEKS                       R27 R0 K19 ["Flags"]
      174 GETTABLEKS                       R27 R27 K34 ["getFFlagGen3dTextureGenReapplyMeshInPlace"]
      176 CALL                             R26 1 1
      177 GETIMPORT                        R27 K5 [require]
      179 GETTABLEKS                       R28 R0 K19 ["Flags"]
      181 GETTABLEKS                       R28 R28 K35 ["getFFlagGen3dTextureGenTelemetry"]
      183 CALL                             R27 1 1
      184 GETIMPORT                        R28 K5 [require]
      186 GETTABLEKS                       R29 R0 K19 ["Flags"]
      188 GETTABLEKS                       R29 R29 K36 ["getFFlagGen3dTextureGenTolerateExtraMeshParts"]
      190 CALL                             R28 1 1
      191 GETIMPORT                        R29 K5 [require]
      193 GETTABLEKS                       R30 R0 K19 ["Flags"]
      195 GETTABLEKS                       R30 R30 K37 ["getFFlagGen3dTexturePassthroughExtrinsic"]
      197 CALL                             R29 1 1
      198 DUPCLOSURE                       R30 K38 [PROTO_0]
      199 CAPTURE                          VAL R12
      200 DUPCLOSURE                       R31 K39 [PROTO_1]
      201 NEWTABLE                         R32 8 0
      203 GETTABLEKS                       R33 R8 K40 ["VIEW_ANGLES"]
      205 GETTABLEKS                       R34 R5 K41 ["makeTranslator"]
      207 LOADK                            R35 K42 ["TextureGen"]
      208 MOVE                             R36 R10
      209 CALL                             R34 2 1
      210 DUPCLOSURE                       R35 K43 [PROTO_2]
      211 CAPTURE                          VAL R34
      212 DUPCLOSURE                       R36 K44 [PROTO_3]
      213 CAPTURE                          VAL R2
      214 CAPTURE                          VAL R14
      215 CAPTURE                          VAL R13
      216 DUPCLOSURE                       R37 K45 [PROTO_4]
      217 DUPCLOSURE                       R38 K46 [PROTO_5]
      218 DUPCLOSURE                       R39 K47 [PROTO_11]
      219 CAPTURE                          VAL R34
      220 CAPTURE                          VAL R5
      221 CAPTURE                          VAL R21
      222 CAPTURE                          VAL R28
      223 CAPTURE                          VAL R22
      224 CAPTURE                          VAL R26
      225 CAPTURE                          VAL R7
      226 CAPTURE                          VAL R2
      227 CAPTURE                          VAL R14
      228 CAPTURE                          VAL R13
      229 CAPTURE                          VAL R25
      230 CAPTURE                          VAL R24
      231 CAPTURE                          VAL R19
      232 CAPTURE                          VAL R18
      233 CAPTURE                          VAL R23
      234 CAPTURE                          VAL R29
      235 CAPTURE                          VAL R1
      236 CAPTURE                          VAL R17
      237 CAPTURE                          VAL R33
      238 DUPCLOSURE                       R40 K48 [PROTO_12]
      239 CAPTURE                          VAL R34
      240 CAPTURE                          VAL R3
      241 CAPTURE                          VAL R5
      242 DUPCLOSURE                       R41 K49 [PROTO_14]
      243 CAPTURE                          VAL R11
      244 CAPTURE                          VAL R39
      245 CAPTURE                          VAL R3
      246 CAPTURE                          VAL R34
      247 CAPTURE                          VAL R5
      248 SETTABLEKS                       R41 R32 K50 ["generateTextureAsync"]
      250 DUPCLOSURE                       R41 K51 [PROTO_15]
      251 CAPTURE                          VAL R27
      252 SETTABLEKS                       R41 R32 K52 ["cancelGenerationAsync"]
      254 DUPCLOSURE                       R41 K53 [PROTO_24]
      255 CAPTURE                          VAL R12
      256 CAPTURE                          VAL R7
      257 CAPTURE                          VAL R16
      258 CAPTURE                          VAL R20
      259 CAPTURE                          VAL R25
      260 CAPTURE                          VAL R2
      261 CAPTURE                          VAL R14
      262 CAPTURE                          VAL R13
      263 CAPTURE                          VAL R5
      264 CAPTURE                          VAL R28
      265 CAPTURE                          VAL R35
      266 CAPTURE                          VAL R26
      267 CAPTURE                          VAL R3
      268 CAPTURE                          VAL R36
      269 CAPTURE                          VAL R17
      270 CAPTURE                          VAL R15
      271 CAPTURE                          VAL R38
      272 SETTABLEKS                       R41 R32 K54 ["insertTexturedModelAsync"]
      274 DUPCLOSURE                       R41 K55 [PROTO_26]
      275 CAPTURE                          VAL R5
      276 CAPTURE                          VAL R26
      277 CAPTURE                          VAL R7
      278 CAPTURE                          VAL R12
      279 CAPTURE                          VAL R3
      280 SETTABLEKS                       R41 R32 K56 ["revertInsertAsync"]
      282 DUPCLOSURE                       R41 K57 [PROTO_27]
      283 CAPTURE                          VAL R26
      284 SETTABLEKS                       R41 R32 K58 ["releaseRevertSnapshot"]
      286 DUPCLOSURE                       R41 K59 [PROTO_30]
      287 CAPTURE                          VAL R9
      288 CAPTURE                          VAL R2
      289 SETTABLEKS                       R41 R32 K60 ["captureSourceInstanceImageAsync"]
      291 RETURN                           R32 1
