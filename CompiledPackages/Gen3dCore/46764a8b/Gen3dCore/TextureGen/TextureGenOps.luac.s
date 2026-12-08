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
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 RETURN                           R0 1

PROTO_6:
        0 SETTABLEKS                       R1 R0 K0 ["Archivable"]
        2 NAMECALL                         R2 R0 K1 ["GetDescendants"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 SETTABLEKS                       R1 R6 K0 ["Archivable"]
        8 FORGLOOP                         R2 2 ; [-3]
       10 RETURN                           R0 0

PROTO_7:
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

PROTO_8:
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

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["createNormalizedExportClone"]
        3 GETUPVAL                         R1 1
        4 LOADB                            R2 0
        5 LOADB                            R3 0
        6 GETUPVAL                         R4 2
        7 CALL                             R0 4 1
        8 RETURN                           R0 1

PROTO_10:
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

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["modelRbxmUrl"]
        2 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_13:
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
      130 DUPTABLE                         R17 K32 [{"primaryOnly", "allowRotatedParts", "tolerateDroppedInvisibleParts"}]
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
      143 SETTABLEKS                       R18 R17 K31 ["tolerateDroppedInvisibleParts"]
      145 GETUPVAL                         R18 6
      146 CALL                             R18 0 1
      147 JUMPIFNOT                        R18 ; [+12]
      148 NEWCLOSURE                       R14 P0
      149 CAPTURE                          VAL R10
      150 CAPTURE                          UPVAL U7
      151 CAPTURE                          VAL R17
      152 CAPTURE                          REF R16
      153 CAPTURE                          VAL R0
      154 CAPTURE                          UPVAL U8
      155 CAPTURE                          UPVAL U9
      156 CAPTURE                          UPVAL U10
      157 CAPTURE                          UPVAL U11
      158 CAPTURE                          UPVAL U1
      159 CAPTURE                          REF R15
      160 LOADNIL                          R18
      161 LOADNIL                          R19
      162 LOADN                            R20 1
      163 GETTABLEKS                       R21 R1 K33 ["meshGen"]
      165 GETTABLEKS                       R21 R21 K34 ["publishInstanceAsAssetAsync"]
      167 LOADB                            R22 0
      168 GETTABLEKS                       R23 R0 K35 ["cachedAssetId"]
      170 JUMPIFEQKNIL                     R23 ; [+5]
      172 JUMPIFEQKNIL                     R14 ; [+2]
      174 LOADB                            R22 0 +1
      175 LOADB                            R22 1
      176 GETTABLEKS                       R23 R0 K35 ["cachedAssetId"]
      178 JUMPIFEQKNIL                     R23 ; [+68]
      180 JUMPIFEQKNIL                     R14 ; [+66]
      182 GETUPVAL                         R23 12
      183 CALL                             R23 0 1
      184 JUMPIFNOT                        R23 ; [+62]
      185 GETUPVAL                         R23 1
      186 GETTABLEKS                       R23 R23 K36 ["resolveTextureGenExportTarget"]
      188 MOVE                             R24 R11
      189 CALL                             R23 1 1
      190 GETTABLEKS                       R25 R0 K23 ["model"]
      192 MOVE                             R26 R25
      193 JUMPIF                           R26 ; [+3]
      194 GETUPVAL                         R26 8
      195 GETTABLEKS                       R26 R26 K37 ["DEFAULT_TEXTURE_GEN_MODEL"]
      197 GETUPVAL                         R27 8
      198 GETTABLEKS                       R27 R27 K38 ["Enums"]
      200 GETTABLEKS                       R27 R27 K39 ["TextureGenModel"]
      202 GETTABLEKS                       R27 R27 K40 ["RbxTexture2"]
      204 JUMPIFNOTEQ                      R26 R27 ; [+5]
      206 GETUPVAL                         R26 9
      207 CALL                             R26 0 1
      208 MOVE                             R24 R26
      209 JUMP                             ; [+3]
      210 GETUPVAL                         R26 10
      211 CALL                             R26 0 1
      212 MOVE                             R24 R26
      213 JUMPIFNOT                        R24 ; [+3]
      214 GETUPVAL                         R25 11
      215 CALL                             R25 0 1
      216 NOT                              R24 R25
      217 GETUPVAL                         R25 13
      218 CALL                             R25 0 1
      219 JUMPIF                           R25 ; [+6]
      220 GETUPVAL                         R25 7
      221 GETTABLEKS                       R25 R25 K41 ["isUnrotated"]
      223 MOVE                             R26 R23
      224 MOVE                             R27 R17
      225 CALL                             R25 2 1
      226 JUMPIF                           R24 ; [+20]
      227 JUMPIFNOT                        R25 ; [+19]
      228 NEWCLOSURE                       R27 P1
      229 CAPTURE                          UPVAL U1
      230 CAPTURE                          VAL R23
      231 CAPTURE                          REF R14
      232 FASTPCALL                        pcall 1 ; [+2]
      233 GETIMPORT                        R26 K43 [pcall]
      235 CALL                             R26 1 2
      236 JUMPIFNOT                        R27 ; [+3]
      237 NAMECALL                         R28 R27 K44 ["Destroy"]
      239 CALL                             R28 1 0
      240 MOVE                             R28 R26
      241 JUMPIFNOT                        R28 ; [+4]
      242 JUMPIFNOTEQKNIL                  R27 ; [+2]
      244 LOADB                            R28 0 +1
      245 LOADB                            R28 1
      246 MOVE                             R22 R28
      247 JUMPIFNOT                        R12 ; [+4]
      248 GETTABLEKS                       R23 R12 K45 ["CFrame"]
      250 SETTABLEKS                       R23 R10 K46 ["sourceMeshCFrame"]
      252 GETUPVAL                         R23 14
      253 CALL                             R23 0 1
      254 JUMPIFNOT                        R23 ; [+64]
      255 JUMPIF                           R22 ; [+1]
      256 JUMPIFNOT                        R21 ; [+62]
      257 JUMPIFNOT                        R22 ; [+6]
      258 GETTABLEKS                       R19 R0 K35 ["cachedAssetId"]
      260 GETTABLEKS                       R23 R0 K48 ["cachedAssetScale"]
      262 ORK                              R20 R23 K47 [1]
      263 JUMP                             ; [+55]
      264 GETUPVAL                         R23 15
      265 GETTABLEKS                       R23 R23 K49 ["assertCanExportAsync"]
      267 MOVE                             R24 R11
      268 GETTABLEKS                       R25 R1 K33 ["meshGen"]
      270 CALL                             R23 2 0
      271 GETUPVAL                         R23 1
      272 GETTABLEKS                       R23 R23 K36 ["resolveTextureGenExportTarget"]
      274 MOVE                             R24 R11
      275 CALL                             R23 1 3
      276 LOADNIL                          R26
      277 LOADN                            R27 1
      278 NEWCLOSURE                       R29 P2
      279 CAPTURE                          REF R26
      280 CAPTURE                          REF R27
      281 CAPTURE                          UPVAL U1
      282 CAPTURE                          VAL R23
      283 CAPTURE                          VAL R24
      284 CAPTURE                          VAL R25
      285 CAPTURE                          REF R14
      286 CAPTURE                          VAL R21
      287 FASTPCALL                        pcall 1 ; [+2]
      288 GETIMPORT                        R28 K43 [pcall]
      290 CALL                             R28 1 2
      291 JUMPIFNOT                        R26 ; [+3]
      292 NAMECALL                         R30 R26 K44 ["Destroy"]
      294 CALL                             R30 1 0
      295 JUMPIFNOT                        R28 ; [+10]
      296 FASTCALL1                        TYPEOF R29 ; [+3]
      297 MOVE                             R31 R29
      298 GETIMPORT                        R30 K3 [typeof]
      300 CALL                             R30 1 1
      301 JUMPIFNOTEQKS                    R30 K50 ["number"] ; [+4]
      303 MOVE                             R19 R29
      304 MOVE                             R20 R27
      305 JUMP                             ; [+12]
      306 GETIMPORT                        R30 K52 [warn]
      308 LOADK                            R31 K53 ["[TextureGen] asset publish failed, falling back to GLB export: %*"]
      309 FASTCALL1                        TOSTRING R29 ; [+3]
      310 MOVE                             R34 R29
      311 GETIMPORT                        R33 K55 [tostring]
      313 CALL                             R33 1 1
      314 NAMECALL                         R31 R31 K56 ["format"]
      316 CALL                             R31 2 1
      317 CALL                             R30 1 0
      318 CLOSEUPVALS                      R26
      319 JUMPIFNOTEQKNIL                  R19 ; [+22]
      321 GETUPVAL                         R23 1
      322 GETTABLEKS                       R23 R23 K36 ["resolveTextureGenExportTarget"]
      324 MOVE                             R24 R11
      325 CALL                             R23 1 3
      326 GETUPVAL                         R26 1
      327 GETTABLEKS                       R26 R26 K57 ["exportInstanceToGlbAsync"]
      329 MOVE                             R27 R23
      330 GETTABLEKS                       R28 R1 K33 ["meshGen"]
      332 GETTABLEKS                       R28 R28 K57 ["exportInstanceToGlbAsync"]
      334 MOVE                             R29 R24
      335 MOVE                             R30 R25
      336 MOVE                             R31 R14
      337 GETTABLEKS                       R32 R0 K58 ["cachedExport"]
      339 CALL                             R26 6 2
      340 MOVE                             R18 R26
      341 MOVE                             R20 R27
      342 MOVE                             R24 R19
      343 JUMPIF                           R24 ; [+14]
      344 LOADB                            R24 0
      345 FASTCALL1                        TYPEOF R18 ; [+3]
      346 MOVE                             R26 R18
      347 GETIMPORT                        R25 K3 [typeof]
      349 CALL                             R25 1 1
      350 JUMPIFNOTEQKS                    R25 K4 ["string"] ; [+7]
      352 LENGTH                           R25 R18
      353 LOADN                            R26 0
      354 JUMPIFLT                         R26 R25 ; [+2]
      356 LOADB                            R24 0 +1
      357 LOADB                            R24 1
      358 FASTCALL2K                       ASSERT R24 K59 ; [+4]
      360 LOADK                            R25 K59 ["Failed to export or publish source"]
      361 GETIMPORT                        R23 K9 [assert]
      363 CALL                             R23 2 0
      364 SETTABLEKS                       R20 R10 K60 ["sourceExportScale"]
      366 MOVE                             R23 R15
      367 GETUPVAL                         R24 13
      368 CALL                             R24 0 1
      369 JUMPIFNOT                        R24 ; [+6]
      370 JUMPIFNOT                        R15 ; [+5]
      371 JUMPIFNOT                        R16 ; [+4]
      372 NAMECALL                         R24 R16 K61 ["Inverse"]
      374 CALL                             R24 1 1
      375 MUL                              R23 R15 R24
      376 GETTABLEKS                       R24 R0 K62 ["texturePreviewReference"]
      378 GETUPVAL                         R25 16
      379 CALL                             R25 0 1
      380 JUMPIF                           R25 ; [+2]
      381 GETUPVAL                         R25 5
      382 CALL                             R25 0 1
      383 JUMPIFNOT                        R25 ; [+35]
      384 JUMPIFNOT                        R24 ; [+34]
      385 JUMPIFNOT                        R23 ; [+33]
      386 GETIMPORT                        R27 K64 [CFrame.identity]
      388 LOADK                            R28 K65 [0.0001]
      389 NAMECALL                         R25 R23 K66 ["FuzzyEq"]
      391 CALL                             R25 3 1
      392 JUMPIF                           R25 ; [+26]
      393 LOADK                            R25 K67 ["requestId=%* export is rotated relative to the preview; dropping the reapply plan"]
      394 MOVE                             R27 R4
      395 NAMECALL                         R25 R25 K56 ["format"]
      397 CALL                             R25 2 1
      398 GETTABLEKS                       R26 R9 K68 ["capabilities"]
      400 JUMPIFEQKNIL                     R26 ; [+14]
      402 GETTABLEKS                       R26 R9 K68 ["capabilities"]
      404 GETTABLEKS                       R26 R26 K69 ["debugLog"]
      406 JUMPIFNOT                        R26 ; [+8]
      407 GETIMPORT                        R26 K71 [print]
      409 LOADK                            R27 K72 ["[TextureGenOps] %*"]
      410 MOVE                             R29 R25
      411 NAMECALL                         R27 R27 K56 ["format"]
      413 CALL                             R27 2 1
      414 CALL                             R26 1 0
      415 GETTABLEKS                       R25 R2 K73 ["releaseReapplyPlan"]
      417 MOVE                             R26 R4
      418 CALL                             R25 1 0
      419 LOADB                            R25 0
      420 GETTABLEKS                       R26 R0 K23 ["model"]
      422 GETUPVAL                         R27 8
      423 GETTABLEKS                       R27 R27 K38 ["Enums"]
      425 GETTABLEKS                       R27 R27 K39 ["TextureGenModel"]
      427 GETTABLEKS                       R27 R27 K40 ["RbxTexture2"]
      429 JUMPIFNOTEQ                      R26 R27 ; [+5]
      431 JUMPIFEQKNIL                     R24 ; [+2]
      433 LOADB                            R25 0 +1
      434 LOADB                            R25 1
      435 JUMPIFNOT                        R25 ; [+3]
      436 GETTABLEKS                       R26 R0 K74 ["cameraExtrinsic"]
      438 JUMP                             ; [+1]
      439 LOADNIL                          R26
      440 JUMPIFNOT                        R26 ; [+11]
      441 JUMPIFNOT                        R23 ; [+10]
      442 GETUPVAL                         R27 17
      443 CALL                             R27 0 1
      444 JUMPIF                           R27 ; [+7]
      445 GETUPVAL                         R27 18
      446 GETTABLEKS                       R27 R27 K75 ["transformExtrinsic"]
      448 MOVE                             R28 R26
      449 MOVE                             R29 R23
      450 CALL                             R27 2 1
      451 MOVE                             R26 R27
      452 JUMPIFNOTEQKNIL                  R19 ; [+3]
      454 LOADK                            R27 K76 ["glb"]
      455 JUMP                             ; [+4]
      456 JUMPIFNOT                        R22 ; [+2]
      457 LOADK                            R27 K35 ["cachedAssetId"]
      458 JUMP                             ; [+1]
      459 LOADK                            R27 K77 ["publishedAssetId"]
      460 LOADK                            R28 K78 ["nil"]
      461 JUMPIFNOT                        R24 ; [+9]
      462 LOADK                            R29 K79 ["%*#%*"]
      463 GETTABLEKS                       R31 R24 K80 ["texturePreviewId"]
      465 GETTABLEKS                       R32 R24 K81 ["imageIndex"]
      467 NAMECALL                         R29 R29 K56 ["format"]
      469 CALL                             R29 3 1
      470 MOVE                             R28 R29
      471 LOADK                            R29 K82 ["requestId=%* inputSource=%* assetId=%* glbBytes=%* previewRef=%*"]
      472 MOVE                             R31 R4
      473 MOVE                             R32 R27
      474 ORK                              R33 R19 K83 ["none"]
      475 JUMPIFNOT                        R18 ; [+2]
      476 LENGTH                           R34 R18
      477 JUMP                             ; [+1]
      478 LOADN                            R34 0
      479 MOVE                             R35 R28
      480 NAMECALL                         R29 R29 K56 ["format"]
      482 CALL                             R29 6 1
      483 GETTABLEKS                       R30 R9 K68 ["capabilities"]
      485 JUMPIFEQKNIL                     R30 ; [+14]
      487 GETTABLEKS                       R30 R9 K68 ["capabilities"]
      489 GETTABLEKS                       R30 R30 K69 ["debugLog"]
      491 JUMPIFNOT                        R30 ; [+8]
      492 GETIMPORT                        R30 K71 [print]
      494 LOADK                            R31 K72 ["[TextureGenOps] %*"]
      495 MOVE                             R33 R29
      496 NAMECALL                         R31 R31 K56 ["format"]
      498 CALL                             R31 2 1
      499 CALL                             R30 1 0
      500 GETTABLEKS                       R29 R9 K84 ["startAsync"]
      502 DUPTABLE                         R30 K90 [{"glb", "assetId", "textPrompt", "image", "imageContentType", "texturePreviewId", "imageIndex", "keepExistingUv", "model", "cameraExtrinsic", "cameraIntrinsic"}]
      503 SETTABLEKS                       R18 R30 K76 ["glb"]
      505 SETTABLEKS                       R19 R30 K85 ["assetId"]
      507 SETTABLEKS                       R5 R30 K1 ["textPrompt"]
      509 JUMPIFNOTEQKNIL                  R24 ; [+4]
      511 GETTABLEKS                       R31 R0 K5 ["hintImage"]
      513 JUMP                             ; [+1]
      514 LOADNIL                          R31
      515 SETTABLEKS                       R31 R30 K86 ["image"]
      517 JUMPIFNOTEQKNIL                  R24 ; [+4]
      519 GETTABLEKS                       R31 R0 K91 ["hintImageContentType"]
      521 JUMP                             ; [+1]
      522 LOADNIL                          R31
      523 SETTABLEKS                       R31 R30 K87 ["imageContentType"]
      525 JUMPIFEQKNIL                     R24 ; [+4]
      527 GETTABLEKS                       R31 R24 K80 ["texturePreviewId"]
      529 JUMP                             ; [+1]
      530 LOADNIL                          R31
      531 SETTABLEKS                       R31 R30 K80 ["texturePreviewId"]
      533 JUMPIFEQKNIL                     R24 ; [+4]
      535 GETTABLEKS                       R31 R24 K81 ["imageIndex"]
      537 JUMP                             ; [+1]
      538 LOADNIL                          R31
      539 SETTABLEKS                       R31 R30 K81 ["imageIndex"]
      541 GETTABLEKS                       R31 R0 K88 ["keepExistingUv"]
      543 SETTABLEKS                       R31 R30 K88 ["keepExistingUv"]
      545 GETTABLEKS                       R31 R0 K23 ["model"]
      547 SETTABLEKS                       R31 R30 K23 ["model"]
      549 SETTABLEKS                       R26 R30 K74 ["cameraExtrinsic"]
      551 JUMPIFNOT                        R25 ; [+3]
      552 GETTABLEKS                       R31 R0 K89 ["cameraIntrinsic"]
      554 JUMP                             ; [+1]
      555 LOADNIL                          R31
      556 SETTABLEKS                       R31 R30 K89 ["cameraIntrinsic"]
      558 CALL                             R29 1 1
      559 GETTABLEKS                       R30 R29 K92 ["ok"]
      561 JUMPIFNOTEQKB                    R30 FALSE ; [+12]
      563 GETIMPORT                        R30 K94 [error]
      565 GETTABLEKS                       R31 R29 K95 ["errorMessage"]
      567 JUMPIF                           R31 ; [+4]
      568 GETUPVAL                         R31 0
      569 MOVE                             R32 R1
      570 LOADK                            R33 K96 ["FailedToGenerate"]
      571 CALL                             R31 2 1
      572 LOADN                            R32 0
      573 CALL                             R30 2 0
      574 GETTABLEKS                       R30 R29 K97 ["textureGenerationId"]
      576 FASTCALL1                        TYPEOF R30 ; [+3]
      577 MOVE                             R34 R30
      578 GETIMPORT                        R33 K3 [typeof]
      580 CALL                             R33 1 1
      581 JUMPIFEQKS                       R33 K4 ["string"] ; [+2]
      583 LOADB                            R32 0 +1
      584 LOADB                            R32 1
      585 FASTCALL2K                       ASSERT R32 K98 ; [+4]
      587 LOADK                            R33 K98 ["Missing textureGenerationId in startAsync response"]
      588 GETIMPORT                        R31 K9 [assert]
      590 CALL                             R31 2 0
      591 SETTABLEKS                       R30 R10 K99 ["generationId"]
      593 LOADK                            R31 K100 ["requestId=%* textureGenerationId=%*"]
      594 MOVE                             R33 R4
      595 MOVE                             R34 R30
      596 NAMECALL                         R31 R31 K56 ["format"]
      598 CALL                             R31 3 1
      599 GETTABLEKS                       R32 R9 K68 ["capabilities"]
      601 JUMPIFEQKNIL                     R32 ; [+14]
      603 GETTABLEKS                       R32 R9 K68 ["capabilities"]
      605 GETTABLEKS                       R32 R32 K69 ["debugLog"]
      607 JUMPIFNOT                        R32 ; [+8]
      608 GETIMPORT                        R32 K71 [print]
      610 LOADK                            R33 K72 ["[TextureGenOps] %*"]
      611 MOVE                             R35 R31
      612 NAMECALL                         R33 R33 K56 ["format"]
      614 CALL                             R33 2 1
      615 CALL                             R32 1 0
      616 GETUPVAL                         R31 1
      617 GETTABLEKS                       R31 R31 K101 ["pollForCompletedStatus"]
      619 GETTABLEKS                       R32 R9 K102 ["getStatusAsync"]
      621 MOVE                             R33 R30
      622 DUPCLOSURE                       R34 K103 [PROTO_11]
      623 NEWCLOSURE                       R35 P4
      624 CAPTURE                          UPVAL U0
      625 CAPTURE                          VAL R1
      626 LOADK                            R36 K96 ["FailedToGenerate"]
      627 LOADK                            R37 K104 ["TextureGen"]
      628 CALL                             R31 6 1
      629 SETTABLEKS                       R31 R10 K105 ["modelRbxmUrl"]
      631 GETUPVAL                         R32 19
      632 CALL                             R32 0 1
      633 JUMPIFNOT                        R32 ; [+9]
      634 GETTABLEKS                       R32 R2 K106 ["startPreloadInsertAsync"]
      636 MOVE                             R33 R10
      637 GETTABLEKS                       R34 R9 K107 ["publishAssetAsync"]
      639 GETTABLEKS                       R35 R9 K108 ["loadAssetAsync"]
      641 MOVE                             R36 R30
      642 CALL                             R32 4 0
      643 GETTABLEKS                       R32 R1 K33 ["meshGen"]
      645 GETTABLEKS                       R32 R32 K109 ["loadModelFromUrlAsync"]
      647 MOVE                             R33 R31
      648 CALL                             R32 1 1
      649 GETTABLEKS                       R34 R11 K110 ["Name"]
      651 LOADK                            R35 K111 [" (Textured)"]
      652 CONCAT                           R33 R34 R35
      653 SETTABLEKS                       R33 R32 K110 ["Name"]
      655 SETTABLEKS                       R32 R10 K112 ["previewAssets"]
      657 MOVE                             R33 R3
      658 JUMPIFNOT                        R33 ; [+2]
      659 GETTABLEKS                       R33 R3 K113 ["setPreviewImage"]
      661 JUMPIFNOT                        R33 ; [+8]
      662 GETTABLEKS                       R34 R1 K114 ["preview"]
      664 GETTABLEKS                       R34 R34 K115 ["capturePreviewImages"]
      666 MOVE                             R35 R32
      667 MOVE                             R36 R33
      668 GETUPVAL                         R37 20
      669 CALL                             R34 3 0
      670 LOADNIL                          R34
      671 SETTABLEKS                       R34 R10 K15 ["generationThread"]
      673 DUPTABLE                         R34 K116 [{"generationId", "modelRbxmUrl"}]
      674 SETTABLEKS                       R30 R34 K99 ["generationId"]
      676 SETTABLEKS                       R31 R34 K105 ["modelRbxmUrl"]
      678 CLOSEUPVALS                      R14
      679 RETURN                           R34 1

PROTO_14:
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

PROTO_15:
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

PROTO_16:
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

PROTO_17:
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
        0 LOADB                            R0 0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["isMultiMeshSource"]
        4 JUMPIFNOTEQKB                    R1 TRUE ; [+59]
        6 GETUPVAL                         R0 1
        7 CALL                             R0 0 1
        8 JUMPIFNOT                        R0 ; [+55]
        9 GETUPVAL                         R1 0
       10 GETUPVAL                         R2 2
       11 CALL                             R2 0 1
       12 JUMPIFNOT                        R2 ; [+24]
       13 GETTABLEKS                       R2 R1 K1 ["textureGenModel"]
       15 MOVE                             R3 R2
       16 JUMPIF                           R3 ; [+3]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       20 GETUPVAL                         R4 3
       21 GETTABLEKS                       R4 R4 K3 ["Enums"]
       23 GETTABLEKS                       R4 R4 K4 ["TextureGenModel"]
       25 GETTABLEKS                       R4 R4 K5 ["RbxTexture2"]
       27 JUMPIFNOTEQ                      R3 R4 ; [+5]
       29 GETUPVAL                         R3 4
       30 CALL                             R3 0 1
       31 MOVE                             R0 R3
       32 RETURN                           R0 1
       33 GETUPVAL                         R3 5
       34 CALL                             R3 0 1
       35 MOVE                             R0 R3
       36 RETURN                           R0 1
       37 GETUPVAL                         R2 6
       38 CALL                             R2 0 1
       39 NOT                              R0 R2
       40 JUMPIFNOT                        R0 ; [+23]
       41 GETTABLEKS                       R2 R1 K1 ["textureGenModel"]
       43 MOVE                             R3 R2
       44 JUMPIF                           R3 ; [+3]
       45 GETUPVAL                         R3 3
       46 GETTABLEKS                       R3 R3 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       48 GETUPVAL                         R4 3
       49 GETTABLEKS                       R4 R4 K3 ["Enums"]
       51 GETTABLEKS                       R4 R4 K4 ["TextureGenModel"]
       53 GETTABLEKS                       R4 R4 K5 ["RbxTexture2"]
       55 JUMPIFNOTEQ                      R3 R4 ; [+5]
       57 GETUPVAL                         R3 4
       58 CALL                             R3 0 1
       59 MOVE                             R0 R3
       60 RETURN                           R0 1
       61 GETUPVAL                         R3 5
       62 CALL                             R3 0 1
       63 MOVE                             R0 R3
       64 RETURN                           R0 1

PROTO_20:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["isMultiMeshSource"]
        4 JUMPIFNOTEQKB                    R2 TRUE ; [+59]
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+55]
        9 GETUPVAL                         R2 0
       10 GETUPVAL                         R3 2
       11 CALL                             R3 0 1
       12 JUMPIFNOT                        R3 ; [+24]
       13 GETTABLEKS                       R3 R2 K1 ["textureGenModel"]
       15 MOVE                             R4 R3
       16 JUMPIF                           R4 ; [+3]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K3 ["Enums"]
       23 GETTABLEKS                       R5 R5 K4 ["TextureGenModel"]
       25 GETTABLEKS                       R5 R5 K5 ["RbxTexture2"]
       27 JUMPIFNOTEQ                      R4 R5 ; [+5]
       29 GETUPVAL                         R4 4
       30 CALL                             R4 0 1
       31 MOVE                             R1 R4
       32 JUMP                             ; [+31]
       33 GETUPVAL                         R4 5
       34 CALL                             R4 0 1
       35 MOVE                             R1 R4
       36 JUMP                             ; [+27]
       37 GETUPVAL                         R3 6
       38 CALL                             R3 0 1
       39 NOT                              R1 R3
       40 JUMPIFNOT                        R1 ; [+23]
       41 GETTABLEKS                       R3 R2 K1 ["textureGenModel"]
       43 MOVE                             R4 R3
       44 JUMPIF                           R4 ; [+3]
       45 GETUPVAL                         R4 3
       46 GETTABLEKS                       R4 R4 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       48 GETUPVAL                         R5 3
       49 GETTABLEKS                       R5 R5 K3 ["Enums"]
       51 GETTABLEKS                       R5 R5 K4 ["TextureGenModel"]
       53 GETTABLEKS                       R5 R5 K5 ["RbxTexture2"]
       55 JUMPIFNOTEQ                      R4 R5 ; [+5]
       57 GETUPVAL                         R4 4
       58 CALL                             R4 0 1
       59 MOVE                             R1 R4
       60 JUMP                             ; [+3]
       61 GETUPVAL                         R4 5
       62 CALL                             R4 0 1
       63 MOVE                             R1 R4
       64 JUMPIFNOT                        R1 ; [+2]
       65 GETUPVAL                         R0 7
       66 RETURN                           R0 1
       67 GETIMPORT                        R0 K8 [CFrame.identity]
       69 RETURN                           R0 1

PROTO_21:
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
       26 DUPTABLE                         R3 K8 [{"descendGroups", "importFlip"}]
       27 GETUPVAL                         R4 3
       28 CALL                             R4 0 1
       29 JUMPIF                           R4 ; [+2]
       30 GETUPVAL                         R4 4
       31 CALL                             R4 0 1
       32 SETTABLEKS                       R4 R3 K6 ["descendGroups"]
       34 LOADB                            R5 0
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K9 ["isMultiMeshSource"]
       38 JUMPIFNOTEQKB                    R6 TRUE ; [+59]
       40 GETUPVAL                         R5 4
       41 CALL                             R5 0 1
       42 JUMPIFNOT                        R5 ; [+55]
       43 GETUPVAL                         R6 0
       44 GETUPVAL                         R7 5
       45 CALL                             R7 0 1
       46 JUMPIFNOT                        R7 ; [+24]
       47 GETTABLEKS                       R7 R6 K10 ["textureGenModel"]
       49 MOVE                             R8 R7
       50 JUMPIF                           R8 ; [+3]
       51 GETUPVAL                         R8 6
       52 GETTABLEKS                       R8 R8 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
       54 GETUPVAL                         R9 6
       55 GETTABLEKS                       R9 R9 K12 ["Enums"]
       57 GETTABLEKS                       R9 R9 K13 ["TextureGenModel"]
       59 GETTABLEKS                       R9 R9 K14 ["RbxTexture2"]
       61 JUMPIFNOTEQ                      R8 R9 ; [+5]
       63 GETUPVAL                         R8 7
       64 CALL                             R8 0 1
       65 MOVE                             R5 R8
       66 JUMP                             ; [+31]
       67 GETUPVAL                         R8 8
       68 CALL                             R8 0 1
       69 MOVE                             R5 R8
       70 JUMP                             ; [+27]
       71 GETUPVAL                         R7 9
       72 CALL                             R7 0 1
       73 NOT                              R5 R7
       74 JUMPIFNOT                        R5 ; [+23]
       75 GETTABLEKS                       R7 R6 K10 ["textureGenModel"]
       77 MOVE                             R8 R7
       78 JUMPIF                           R8 ; [+3]
       79 GETUPVAL                         R8 6
       80 GETTABLEKS                       R8 R8 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
       82 GETUPVAL                         R9 6
       83 GETTABLEKS                       R9 R9 K12 ["Enums"]
       85 GETTABLEKS                       R9 R9 K13 ["TextureGenModel"]
       87 GETTABLEKS                       R9 R9 K14 ["RbxTexture2"]
       89 JUMPIFNOTEQ                      R8 R9 ; [+5]
       91 GETUPVAL                         R8 7
       92 CALL                             R8 0 1
       93 MOVE                             R5 R8
       94 JUMP                             ; [+3]
       95 GETUPVAL                         R8 8
       96 CALL                             R8 0 1
       97 MOVE                             R5 R8
       98 JUMPIFNOT                        R5 ; [+2]
       99 GETUPVAL                         R4 10
      100 JUMP                             ; [+1]
      101 LOADNIL                          R4
      102 SETTABLEKS                       R4 R3 K7 ["importFlip"]
      104 GETUPVAL                         R4 11
      105 GETTABLEKS                       R4 R4 K15 ["resolveIncomingParts"]
      107 MOVE                             R5 R0
      108 MOVE                             R6 R2
      109 MOVE                             R7 R3
      110 CALL                             R4 3 1
      111 LOADB                            R5 0
      112 JUMPIF                           R4 ; [+29]
      113 GETUPVAL                         R6 4
      114 CALL                             R6 0 1
      115 JUMPIFNOT                        R6 ; [+26]
      116 GETUPVAL                         R6 11
      117 GETTABLEKS                       R6 R6 K16 ["resolveIncomingPartsPartially"]
      119 MOVE                             R7 R0
      120 MOVE                             R8 R2
      121 CALL                             R6 2 1
      122 JUMPIFNOT                        R6 ; [+19]
      123 LOADK                            R8 K17 ["[TextureGen] matched %* of %* exported mesh(es); "]
      124 LENGTH                           R10 R6
      125 GETTABLEKS                       R12 R2 K18 ["tokens"]
      127 LENGTH                           R11 R12
      128 NAMECALL                         R8 R8 K19 ["format"]
      130 CALL                             R8 3 1
      131 LOADK                            R9 K20 ["updating those and leaving the rest of the source as it was"]
      132 CONCAT                           R7 R8 R9
      133 GETUPVAL                         R8 1
      134 CALL                             R8 0 1
      135 JUMPIFNOT                        R8 ; [+4]
      136 GETIMPORT                        R8 K2 [warn]
      138 MOVE                             R9 R7
      139 CALL                             R8 1 0
      140 MOVE                             R4 R6
      141 LOADB                            R5 1
      142 JUMPIF                           R4 ; [+25]
      143 GETUPVAL                         R6 1
      144 CALL                             R6 0 1
      145 JUMPIFNOT                        R6 ; [+20]
      146 GETIMPORT                        R6 K2 [warn]
      148 LOADK                            R8 K21 ["[TextureGen] could not match %* exported mesh(es) to the generated asset by name; "]
      149 GETTABLEKS                       R11 R2 K18 ["tokens"]
      151 LENGTH                           R10 R11
      152 NAMECALL                         R8 R8 K19 ["format"]
      154 CALL                             R8 2 1
      155 LOADK                            R9 K22 ["falling back to replacing the source\n"]
      156 GETUPVAL                         R10 11
      157 GETTABLEKS                       R10 R10 K23 ["describeMatchFailure"]
      159 MOVE                             R11 R2
      160 GETTABLEKS                       R12 R1 K24 ["sourceInstance"]
      162 MOVE                             R13 R0
      163 CALL                             R10 3 1
      164 CONCAT                           R7 R8 R10
      165 CALL                             R6 1 0
      166 LOADNIL                          R6
      167 RETURN                           R6 1
      168 GETUPVAL                         R6 11
      169 GETTABLEKS                       R6 R6 K25 ["canApplyPlan"]
      171 GETTABLEKS                       R7 R1 K24 ["sourceInstance"]
      173 MOVE                             R8 R2
      174 LOADB                            R9 1
      175 CALL                             R6 3 1
      176 JUMPIF                           R6 ; [+9]
      177 GETUPVAL                         R6 1
      178 CALL                             R6 0 1
      179 JUMPIFNOT                        R6 ; [+4]
      180 GETIMPORT                        R6 K2 [warn]
      182 LOADK                            R7 K26 ["[TextureGen] source mesh structure changed since generation (or is skinned/rigged); falling back to replacing the source"]
      183 CALL                             R6 1 0
      184 LOADNIL                          R6
      185 RETURN                           R6 1
      186 GETUPVAL                         R7 11
      187 GETTABLEKS                       R7 R7 K27 ["collectPartsInOrder"]
      189 GETTABLEKS                       R8 R1 K24 ["sourceInstance"]
      191 CALL                             R7 1 1
      192 GETTABLEN                        R6 R7 1
      193 LOADB                            R8 0
      194 GETUPVAL                         R9 0
      195 GETTABLEKS                       R9 R9 K9 ["isMultiMeshSource"]
      197 JUMPIFNOTEQKB                    R9 TRUE ; [+59]
      199 GETUPVAL                         R8 4
      200 CALL                             R8 0 1
      201 JUMPIFNOT                        R8 ; [+55]
      202 GETUPVAL                         R9 0
      203 GETUPVAL                         R10 5
      204 CALL                             R10 0 1
      205 JUMPIFNOT                        R10 ; [+24]
      206 GETTABLEKS                       R10 R9 K10 ["textureGenModel"]
      208 MOVE                             R11 R10
      209 JUMPIF                           R11 ; [+3]
      210 GETUPVAL                         R11 6
      211 GETTABLEKS                       R11 R11 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      213 GETUPVAL                         R12 6
      214 GETTABLEKS                       R12 R12 K12 ["Enums"]
      216 GETTABLEKS                       R12 R12 K13 ["TextureGenModel"]
      218 GETTABLEKS                       R12 R12 K14 ["RbxTexture2"]
      220 JUMPIFNOTEQ                      R11 R12 ; [+5]
      222 GETUPVAL                         R11 7
      223 CALL                             R11 0 1
      224 MOVE                             R8 R11
      225 JUMP                             ; [+31]
      226 GETUPVAL                         R11 8
      227 CALL                             R11 0 1
      228 MOVE                             R8 R11
      229 JUMP                             ; [+27]
      230 GETUPVAL                         R10 9
      231 CALL                             R10 0 1
      232 NOT                              R8 R10
      233 JUMPIFNOT                        R8 ; [+23]
      234 GETTABLEKS                       R10 R9 K10 ["textureGenModel"]
      236 MOVE                             R11 R10
      237 JUMPIF                           R11 ; [+3]
      238 GETUPVAL                         R11 6
      239 GETTABLEKS                       R11 R11 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      241 GETUPVAL                         R12 6
      242 GETTABLEKS                       R12 R12 K12 ["Enums"]
      244 GETTABLEKS                       R12 R12 K13 ["TextureGenModel"]
      246 GETTABLEKS                       R12 R12 K14 ["RbxTexture2"]
      248 JUMPIFNOTEQ                      R11 R12 ; [+5]
      250 GETUPVAL                         R11 7
      251 CALL                             R11 0 1
      252 MOVE                             R8 R11
      253 JUMP                             ; [+3]
      254 GETUPVAL                         R11 8
      255 CALL                             R11 0 1
      256 MOVE                             R8 R11
      257 NOT                              R7 R8
      258 JUMPIFNOT                        R7 ; [+44]
      259 GETUPVAL                         R7 12
      260 CALL                             R7 0 1
      261 JUMPIFNOT                        R7 ; [+41]
      262 GETUPVAL                         R7 5
      263 CALL                             R7 0 1
      264 JUMPIFNOT                        R7 ; [+38]
      265 GETUPVAL                         R8 0
      266 GETTABLEKS                       R8 R8 K10 ["textureGenModel"]
      268 MOVE                             R9 R8
      269 JUMPIF                           R9 ; [+3]
      270 GETUPVAL                         R9 6
      271 GETTABLEKS                       R9 R9 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      273 GETUPVAL                         R10 6
      274 GETTABLEKS                       R10 R10 K12 ["Enums"]
      276 GETTABLEKS                       R10 R10 K13 ["TextureGenModel"]
      278 GETTABLEKS                       R10 R10 K14 ["RbxTexture2"]
      280 JUMPIFNOTEQ                      R9 R10 ; [+5]
      282 GETUPVAL                         R9 7
      283 CALL                             R9 0 1
      284 MOVE                             R7 R9
      285 JUMP                             ; [+3]
      286 GETUPVAL                         R9 8
      287 CALL                             R9 0 1
      288 MOVE                             R7 R9
      289 JUMPIFNOT                        R7 ; [+13]
      290 LOADB                            R7 0
      291 JUMPIFEQKNIL                     R6 ; [+11]
      293 GETUPVAL                         R7 11
      294 GETTABLEKS                       R7 R7 K28 ["isUnrotated"]
      296 MOVE                             R8 R6
      297 DUPTABLE                         R9 K30 [{"primaryOnly"}]
      298 GETTABLEKS                       R10 R2 K29 ["primaryOnly"]
      300 SETTABLEKS                       R10 R9 K29 ["primaryOnly"]
      302 CALL                             R7 2 1
      303 JUMPIFNOT                        R7 ; [+17]
      304 GETUPVAL                         R8 11
      305 GETTABLEKS                       R8 R8 K31 ["canFlipImportedPart"]
      307 GETTABLEKS                       R9 R1 K24 ["sourceInstance"]
      309 MOVE                             R10 R2
      310 CALL                             R8 2 1
      311 JUMPIF                           R8 ; [+9]
      312 GETUPVAL                         R8 1
      313 CALL                             R8 0 1
      314 JUMPIFNOT                        R8 ; [+4]
      315 GETIMPORT                        R8 K2 [warn]
      317 LOADK                            R9 K32 ["[TextureGen] cannot cancel the import rotation in place; falling back to replacing the source"]
      318 CALL                             R8 1 0
      319 LOADNIL                          R8
      320 RETURN                           R8 1
      321 GETTABLEKS                       R8 R1 K24 ["sourceInstance"]
      323 GETTABLEKS                       R9 R1 K33 ["replaceInPlace"]
      325 JUMPIF                           R9 ; [+14]
      326 GETUPVAL                         R9 13
      327 GETTABLEKS                       R9 R9 K34 ["cloneAsArchivable"]
      329 GETTABLEKS                       R10 R1 K24 ["sourceInstance"]
      331 LOADB                            R11 1
      332 CALL                             R9 2 1
      333 JUMPIF                           R9 ; [+2]
      334 LOADNIL                          R10
      335 RETURN                           R10 1
      336 MOVE                             R8 R9
      337 GETUPVAL                         R10 0
      338 SETTABLEKS                       R9 R10 K35 ["reappliedClone"]
      340 GETUPVAL                         R9 11
      341 GETTABLEKS                       R9 R9 K36 ["applyPlan"]
      343 MOVE                             R10 R8
      344 MOVE                             R11 R2
      345 MOVE                             R12 R4
      346 DUPTABLE                         R13 K40 [{"replaceNonMeshParts", "allowPartial", "importFlip", "preservePhysics"}]
      347 GETUPVAL                         R14 4
      348 CALL                             R14 0 1
      349 JUMPIFNOT                        R14 ; [+2]
      350 GETUPVAL                         R14 14
      351 CALL                             R14 0 1
      352 SETTABLEKS                       R14 R13 K37 ["replaceNonMeshParts"]
      354 SETTABLEKS                       R5 R13 K38 ["allowPartial"]
      356 LOADB                            R15 0
      357 GETUPVAL                         R16 0
      358 GETTABLEKS                       R16 R16 K9 ["isMultiMeshSource"]
      360 JUMPIFNOTEQKB                    R16 TRUE ; [+59]
      362 GETUPVAL                         R15 4
      363 CALL                             R15 0 1
      364 JUMPIFNOT                        R15 ; [+55]
      365 GETUPVAL                         R16 0
      366 GETUPVAL                         R17 5
      367 CALL                             R17 0 1
      368 JUMPIFNOT                        R17 ; [+24]
      369 GETTABLEKS                       R17 R16 K10 ["textureGenModel"]
      371 MOVE                             R18 R17
      372 JUMPIF                           R18 ; [+3]
      373 GETUPVAL                         R18 6
      374 GETTABLEKS                       R18 R18 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      376 GETUPVAL                         R19 6
      377 GETTABLEKS                       R19 R19 K12 ["Enums"]
      379 GETTABLEKS                       R19 R19 K13 ["TextureGenModel"]
      381 GETTABLEKS                       R19 R19 K14 ["RbxTexture2"]
      383 JUMPIFNOTEQ                      R18 R19 ; [+5]
      385 GETUPVAL                         R18 7
      386 CALL                             R18 0 1
      387 MOVE                             R15 R18
      388 JUMP                             ; [+31]
      389 GETUPVAL                         R18 8
      390 CALL                             R18 0 1
      391 MOVE                             R15 R18
      392 JUMP                             ; [+27]
      393 GETUPVAL                         R17 9
      394 CALL                             R17 0 1
      395 NOT                              R15 R17
      396 JUMPIFNOT                        R15 ; [+23]
      397 GETTABLEKS                       R17 R16 K10 ["textureGenModel"]
      399 MOVE                             R18 R17
      400 JUMPIF                           R18 ; [+3]
      401 GETUPVAL                         R18 6
      402 GETTABLEKS                       R18 R18 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      404 GETUPVAL                         R19 6
      405 GETTABLEKS                       R19 R19 K12 ["Enums"]
      407 GETTABLEKS                       R19 R19 K13 ["TextureGenModel"]
      409 GETTABLEKS                       R19 R19 K14 ["RbxTexture2"]
      411 JUMPIFNOTEQ                      R18 R19 ; [+5]
      413 GETUPVAL                         R18 7
      414 CALL                             R18 0 1
      415 MOVE                             R15 R18
      416 JUMP                             ; [+3]
      417 GETUPVAL                         R18 8
      418 CALL                             R18 0 1
      419 MOVE                             R15 R18
      420 JUMPIFNOT                        R15 ; [+2]
      421 GETUPVAL                         R14 10
      422 JUMP                             ; [+1]
      423 LOADNIL                          R14
      424 SETTABLEKS                       R14 R13 K7 ["importFlip"]
      426 GETUPVAL                         R14 4
      427 CALL                             R14 0 1
      428 SETTABLEKS                       R14 R13 K39 ["preservePhysics"]
      430 CALL                             R9 4 1
      431 JUMPIF                           R9 ; [+13]
      432 GETUPVAL                         R9 0
      433 GETTABLEKS                       R9 R9 K35 ["reappliedClone"]
      435 JUMPIFNOT                        R9 ; [+7]
      436 NAMECALL                         R10 R9 K41 ["Destroy"]
      438 CALL                             R10 1 0
      439 GETUPVAL                         R10 0
      440 LOADNIL                          R11
      441 SETTABLEKS                       R11 R10 K35 ["reappliedClone"]
      443 LOADNIL                          R10
      444 RETURN                           R10 1
      445 GETTABLEKS                       R9 R1 K33 ["replaceInPlace"]
      447 JUMPIF                           R9 ; [+54]
      448 GETTABLEKS                       R9 R1 K42 ["sourcePivotCFrame"]
      450 GETUPVAL                         R10 15
      451 CALL                             R10 0 1
      452 JUMPIFNOT                        R10 ; [+25]
      453 JUMPIFNOT                        R9 ; [+24]
      454 GETUPVAL                         R10 13
      455 GETTABLEKS                       R10 R10 K43 ["computeBesideSourceOffsetX"]
      457 MOVE                             R11 R8
      458 GETTABLEKS                       R12 R1 K44 ["sourceLocalSize"]
      460 CALL                             R10 2 1
      461 GETUPVAL                         R11 13
      462 GETTABLEKS                       R11 R11 K45 ["applyWorldTransform"]
      464 MOVE                             R12 R8
      465 GETIMPORT                        R15 K48 [CFrame.new]
      467 MOVE                             R16 R10
      468 LOADN                            R17 0
      469 LOADN                            R18 0
      470 CALL                             R15 3 1
      471 MUL                              R14 R9 R15
      472 NAMECALL                         R15 R9 K49 ["Inverse"]
      474 CALL                             R15 1 1
      475 MUL                              R13 R14 R15
      476 CALL                             R11 2 0
      477 JUMP                             ; [+9]
      478 GETUPVAL                         R10 13
      479 GETTABLEKS                       R10 R10 K50 ["placeAssetNextToSource"]
      481 MOVE                             R11 R8
      482 GETTABLEKS                       R12 R1 K42 ["sourcePivotCFrame"]
      484 GETTABLEKS                       R13 R1 K44 ["sourceLocalSize"]
      486 CALL                             R10 3 0
      487 GETTABLEKS                       R11 R1 K24 ["sourceInstance"]
      489 GETTABLEKS                       R11 R11 K51 ["Name"]
      491 LOADK                            R12 K52 [" (Textured)"]
      492 CONCAT                           R10 R11 R12
      493 SETTABLEKS                       R10 R8 K51 ["Name"]
      495 GETTABLEKS                       R10 R1 K53 ["sourceParent"]
      497 JUMPIF                           R10 ; [+2]
      498 GETIMPORT                        R10 K55 [workspace]
      500 SETTABLEKS                       R10 R8 K56 ["Parent"]
      502 JUMPIFNOT                        R7 ; [+6]
      503 GETUPVAL                         R9 11
      504 GETTABLEKS                       R9 R9 K57 ["flipImportedPart"]
      506 MOVE                             R10 R8
      507 MOVE                             R11 R2
      508 CALL                             R9 2 0
      509 NAMECALL                         R9 R0 K41 ["Destroy"]
      511 CALL                             R9 1 0
      512 GETUPVAL                         R9 0
      513 SETTABLEKS                       R8 R9 K58 ["reappliedTarget"]
      515 RETURN                           R8 1

PROTO_22:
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

PROTO_23:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["stripTokenNames"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_24:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["isMultiMeshSource"]
        4 JUMPIFNOTEQKB                    R2 TRUE ; [+59]
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 1
        8 JUMPIFNOT                        R1 ; [+55]
        9 GETUPVAL                         R2 0
       10 GETUPVAL                         R3 2
       11 CALL                             R3 0 1
       12 JUMPIFNOT                        R3 ; [+24]
       13 GETTABLEKS                       R3 R2 K1 ["textureGenModel"]
       15 MOVE                             R4 R3
       16 JUMPIF                           R4 ; [+3]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       20 GETUPVAL                         R5 3
       21 GETTABLEKS                       R5 R5 K3 ["Enums"]
       23 GETTABLEKS                       R5 R5 K4 ["TextureGenModel"]
       25 GETTABLEKS                       R5 R5 K5 ["RbxTexture2"]
       27 JUMPIFNOTEQ                      R4 R5 ; [+5]
       29 GETUPVAL                         R4 4
       30 CALL                             R4 0 1
       31 MOVE                             R1 R4
       32 JUMP                             ; [+31]
       33 GETUPVAL                         R4 5
       34 CALL                             R4 0 1
       35 MOVE                             R1 R4
       36 JUMP                             ; [+27]
       37 GETUPVAL                         R3 6
       38 CALL                             R3 0 1
       39 NOT                              R1 R3
       40 JUMPIFNOT                        R1 ; [+23]
       41 GETTABLEKS                       R3 R2 K1 ["textureGenModel"]
       43 MOVE                             R4 R3
       44 JUMPIF                           R4 ; [+3]
       45 GETUPVAL                         R4 3
       46 GETTABLEKS                       R4 R4 K2 ["DEFAULT_TEXTURE_GEN_MODEL"]
       48 GETUPVAL                         R5 3
       49 GETTABLEKS                       R5 R5 K3 ["Enums"]
       51 GETTABLEKS                       R5 R5 K4 ["TextureGenModel"]
       53 GETTABLEKS                       R5 R5 K5 ["RbxTexture2"]
       55 JUMPIFNOTEQ                      R4 R5 ; [+5]
       57 GETUPVAL                         R4 4
       58 CALL                             R4 0 1
       59 MOVE                             R1 R4
       60 JUMP                             ; [+3]
       61 GETUPVAL                         R4 5
       62 CALL                             R4 0 1
       63 MOVE                             R1 R4
       64 JUMPIFNOT                        R1 ; [+2]
       65 LOADB                            R1 0
       66 RETURN                           R1 1
       67 GETUPVAL                         R1 7
       68 MOVE                             R2 R0
       69 CALL                             R1 1 -1
       70 RETURN                           R1 -1

PROTO_25:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["resolveInsertAssetAsync"]
        3 MOVE                             R4 R0
        4 GETTABLEKS                       R5 R1 K1 ["publishAssetAsync"]
        6 GETTABLEKS                       R6 R1 K2 ["loadAssetAsync"]
        8 MOVE                             R7 R2
        9 CALL                             R3 4 -1
       10 RETURN                           R3 -1

PROTO_26:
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

PROTO_27:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isMultiMeshSource"]
        3 JUMPIFNOT                        R2 ; [+85]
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
       29 JUMPIF                           R5 ; [+2]
       30 GETUPVAL                         R5 3
       31 CALL                             R5 0 1
       32 SETTABLEKS                       R5 R4 K4 ["exporterWrappers"]
       34 CALL                             R2 2 1
       35 LENGTH                           R5 R2
       36 LOADN                            R6 0
       37 JUMPIFLT                         R6 R5 ; [+2]
       39 LOADB                            R4 0 +1
       40 LOADB                            R4 1
       41 FASTCALL2K                       ASSERT R4 K6 ; [+4]
       43 LOADK                            R5 K6 ["No parts returned when loading textured model asset"]
       44 GETIMPORT                        R3 K8 [assert]
       46 CALL                             R3 2 0
       47 GETIMPORT                        R3 K11 [Instance.new]
       49 LOADK                            R4 K12 ["Model"]
       50 CALL                             R3 1 1
       51 MOVE                             R4 R2
       52 LOADNIL                          R5
       53 LOADNIL                          R6
       54 FORGPREP                         R4
       55 LOADB                            R9 1
       56 SETTABLEKS                       R9 R8 K1 ["Archivable"]
       58 NAMECALL                         R9 R8 K2 ["GetDescendants"]
       60 CALL                             R9 1 3
       61 FORGPREP                         R9
       62 LOADB                            R14 1
       63 SETTABLEKS                       R14 R13 K1 ["Archivable"]
       65 FORGLOOP                         R9 2 ; [-4]
       67 GETUPVAL                         R9 4
       68 MOVE                             R10 R8
       69 LOADB                            R11 1
       70 CALL                             R9 2 0
       71 SETTABLEKS                       R3 R8 K13 ["Parent"]
       73 FORGLOOP                         R4 2 ; [-19]
       75 MOVE                             R4 R0
       76 LOADNIL                          R5
       77 LOADNIL                          R6
       78 FORGPREP                         R4
       79 GETTABLEKS                       R9 R8 K13 ["Parent"]
       81 JUMPIFNOTEQKNIL                  R9 ; [+4]
       83 NAMECALL                         R9 R8 K14 ["Destroy"]
       85 CALL                             R9 1 0
       86 FORGLOOP                         R4 2 ; [-8]
       88 RETURN                           R3 1
       89 LOADNIL                          R2
       90 GETUPVAL                         R3 5
       91 CALL                             R3 0 1
       92 JUMPIFNOT                        R3 ; [+22]
       93 GETUPVAL                         R3 6
       94 GETTABLEKS                       R3 R3 K15 ["findPrimaryMeshPart"]
       96 MOVE                             R4 R0
       97 CALL                             R3 1 1
       98 MOVE                             R2 R3
       99 JUMPIFNOT                        R2 ; [+41]
      100 NAMECALL                         R3 R2 K2 ["GetDescendants"]
      102 CALL                             R3 1 3
      103 FORGPREP                         R3
      104 LOADK                            R10 K16 ["BasePart"]
      105 NAMECALL                         R8 R7 K17 ["IsA"]
      107 CALL                             R8 2 1
      108 JUMPIFNOT                        R8 ; [+3]
      109 NAMECALL                         R8 R7 K14 ["Destroy"]
      111 CALL                             R8 1 0
      112 FORGLOOP                         R3 2 ; [-9]
      114 JUMP                             ; [+26]
      115 GETUPVAL                         R3 1
      116 GETTABLEKS                       R3 R3 K3 ["collectFlattenedParts"]
      118 MOVE                             R4 R0
      119 CALL                             R3 1 1
      120 LENGTH                           R6 R3
      121 JUMPIFEQKN                       R6 K18 [1] ; [+2]
      123 LOADB                            R5 0 +1
      124 LOADB                            R5 1
      125 LOADK                            R6 K19 ["Expected exactly one part when loading textured model asset, got %*"]
      126 LENGTH                           R8 R3
      127 NAMECALL                         R6 R6 K20 ["format"]
      129 CALL                             R6 2 1
      130 FASTCALL2                        ASSERT R5 R6 ; [+3]
      132 GETIMPORT                        R4 K8 [assert]
      134 CALL                             R4 2 0
      135 GETUPVAL                         R4 1
      136 GETTABLEKS                       R4 R4 K21 ["resolveSingleMeshPart"]
      138 GETTABLEN                        R5 R3 1
      139 CALL                             R4 1 1
      140 MOVE                             R2 R4
      141 FASTCALL2K                       ASSERT R2 K22 ; [+5]
      143 MOVE                             R4 R2
      144 LOADK                            R5 K22 ["Textured model asset root is not a MeshPart"]
      145 GETIMPORT                        R3 K8 [assert]
      147 CALL                             R3 2 0
      148 GETUPVAL                         R3 0
      149 GETTABLEKS                       R3 R3 K23 ["sourceExportScale"]
      151 JUMPIFNOT                        R3 ; [+7]
      152 JUMPIFEQKN                       R3 K18 [1] ; [+6]
      154 GETTABLEKS                       R4 R2 K24 ["Size"]
      156 DIV                              R4 R4 R3
      157 SETTABLEKS                       R4 R2 K24 ["Size"]
      159 RETURN                           R2 1

PROTO_28:
        0 GETTABLEKS                       R2 R1 K0 ["sourcePivotCFrame"]
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["isMultiMeshSource"]
        7 JUMPIFNOT                        R3 ; [+87]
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
       23 LOADB                            R8 0
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K1 ["isMultiMeshSource"]
       27 JUMPIFNOTEQKB                    R9 TRUE ; [+59]
       29 GETUPVAL                         R8 2
       30 CALL                             R8 0 1
       31 JUMPIFNOT                        R8 ; [+55]
       32 GETUPVAL                         R9 0
       33 GETUPVAL                         R10 3
       34 CALL                             R10 0 1
       35 JUMPIFNOT                        R10 ; [+24]
       36 GETTABLEKS                       R10 R9 K8 ["textureGenModel"]
       38 MOVE                             R11 R10
       39 JUMPIF                           R11 ; [+3]
       40 GETUPVAL                         R11 4
       41 GETTABLEKS                       R11 R11 K9 ["DEFAULT_TEXTURE_GEN_MODEL"]
       43 GETUPVAL                         R12 4
       44 GETTABLEKS                       R12 R12 K10 ["Enums"]
       46 GETTABLEKS                       R12 R12 K11 ["TextureGenModel"]
       48 GETTABLEKS                       R12 R12 K12 ["RbxTexture2"]
       50 JUMPIFNOTEQ                      R11 R12 ; [+5]
       52 GETUPVAL                         R11 5
       53 CALL                             R11 0 1
       54 MOVE                             R8 R11
       55 JUMP                             ; [+31]
       56 GETUPVAL                         R11 6
       57 CALL                             R11 0 1
       58 MOVE                             R8 R11
       59 JUMP                             ; [+27]
       60 GETUPVAL                         R10 7
       61 CALL                             R10 0 1
       62 NOT                              R8 R10
       63 JUMPIFNOT                        R8 ; [+23]
       64 GETTABLEKS                       R10 R9 K8 ["textureGenModel"]
       66 MOVE                             R11 R10
       67 JUMPIF                           R11 ; [+3]
       68 GETUPVAL                         R11 4
       69 GETTABLEKS                       R11 R11 K9 ["DEFAULT_TEXTURE_GEN_MODEL"]
       71 GETUPVAL                         R12 4
       72 GETTABLEKS                       R12 R12 K10 ["Enums"]
       74 GETTABLEKS                       R12 R12 K11 ["TextureGenModel"]
       76 GETTABLEKS                       R12 R12 K12 ["RbxTexture2"]
       78 JUMPIFNOTEQ                      R11 R12 ; [+5]
       80 GETUPVAL                         R11 5
       81 CALL                             R11 0 1
       82 MOVE                             R8 R11
       83 JUMP                             ; [+3]
       84 GETUPVAL                         R11 6
       85 CALL                             R11 0 1
       86 MOVE                             R8 R11
       87 JUMPIFNOT                        R8 ; [+2]
       88 GETUPVAL                         R7 8
       89 JUMP                             ; [+2]
       90 GETIMPORT                        R7 K14 [CFrame.identity]
       92 MUL                              R6 R3 R7
       93 CALL                             R4 2 0
       94 RETURN                           R0 0
       95 MOVE                             R5 R2
       96 NAMECALL                         R3 R0 K15 ["PivotTo"]
       98 CALL                             R3 2 0
       99 RETURN                           R0 0

PROTO_29:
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
       52 LOADB                            R10 0
       53 GETUPVAL                         R11 0
       54 GETTABLEKS                       R11 R11 K0 ["isMultiMeshSource"]
       56 JUMPIFNOTEQKB                    R11 TRUE ; [+59]
       58 GETUPVAL                         R10 2
       59 CALL                             R10 0 1
       60 JUMPIFNOT                        R10 ; [+55]
       61 GETUPVAL                         R11 0
       62 GETUPVAL                         R12 3
       63 CALL                             R12 0 1
       64 JUMPIFNOT                        R12 ; [+24]
       65 GETTABLEKS                       R12 R11 K13 ["textureGenModel"]
       67 MOVE                             R13 R12
       68 JUMPIF                           R13 ; [+3]
       69 GETUPVAL                         R13 4
       70 GETTABLEKS                       R13 R13 K14 ["DEFAULT_TEXTURE_GEN_MODEL"]
       72 GETUPVAL                         R14 4
       73 GETTABLEKS                       R14 R14 K15 ["Enums"]
       75 GETTABLEKS                       R14 R14 K16 ["TextureGenModel"]
       77 GETTABLEKS                       R14 R14 K17 ["RbxTexture2"]
       79 JUMPIFNOTEQ                      R13 R14 ; [+5]
       81 GETUPVAL                         R13 5
       82 CALL                             R13 0 1
       83 MOVE                             R10 R13
       84 JUMP                             ; [+31]
       85 GETUPVAL                         R13 6
       86 CALL                             R13 0 1
       87 MOVE                             R10 R13
       88 JUMP                             ; [+27]
       89 GETUPVAL                         R12 7
       90 CALL                             R12 0 1
       91 NOT                              R10 R12
       92 JUMPIFNOT                        R10 ; [+23]
       93 GETTABLEKS                       R12 R11 K13 ["textureGenModel"]
       95 MOVE                             R13 R12
       96 JUMPIF                           R13 ; [+3]
       97 GETUPVAL                         R13 4
       98 GETTABLEKS                       R13 R13 K14 ["DEFAULT_TEXTURE_GEN_MODEL"]
      100 GETUPVAL                         R14 4
      101 GETTABLEKS                       R14 R14 K15 ["Enums"]
      103 GETTABLEKS                       R14 R14 K16 ["TextureGenModel"]
      105 GETTABLEKS                       R14 R14 K17 ["RbxTexture2"]
      107 JUMPIFNOTEQ                      R13 R14 ; [+5]
      109 GETUPVAL                         R13 5
      110 CALL                             R13 0 1
      111 MOVE                             R10 R13
      112 JUMP                             ; [+3]
      113 GETUPVAL                         R13 6
      114 CALL                             R13 0 1
      115 MOVE                             R10 R13
      116 JUMPIFNOT                        R10 ; [+2]
      117 GETUPVAL                         R9 8
      118 JUMP                             ; [+2]
      119 GETIMPORT                        R9 K19 [CFrame.identity]
      121 MUL                              R8 R5 R9
      122 CALL                             R6 2 0
      123 RETURN                           R0 0

PROTO_30:
        0 GETTABLEKS                       R4 R2 K0 ["getGenerationSession"]
        2 GETTABLEKS                       R5 R0 K1 ["requestId"]
        4 CALL                             R4 1 1
        5 DUPCLOSURE                       R5 K2 [PROTO_18]
        6 CAPTURE                          UPVAL U0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 CAPTURE                          UPVAL U5
       12 NEWCLOSURE                       R6 P1
       13 CAPTURE                          VAL R4
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U5
       19 CAPTURE                          UPVAL U2
       20 NEWCLOSURE                       R7 P2
       21 CAPTURE                          VAL R4
       22 CAPTURE                          UPVAL U6
       23 CAPTURE                          UPVAL U0
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U2
       28 CAPTURE                          UPVAL U7
       29 NEWCLOSURE                       R8 P3
       30 CAPTURE                          VAL R4
       31 CAPTURE                          UPVAL U8
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U9
       34 CAPTURE                          UPVAL U6
       35 CAPTURE                          UPVAL U0
       36 CAPTURE                          UPVAL U3
       37 CAPTURE                          UPVAL U4
       38 CAPTURE                          UPVAL U5
       39 CAPTURE                          UPVAL U2
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          UPVAL U10
       42 CAPTURE                          UPVAL U11
       43 CAPTURE                          UPVAL U12
       44 CAPTURE                          UPVAL U13
       45 CAPTURE                          UPVAL U14
       46 GETUPVAL                         R9 12
       47 GETTABLEKS                       R9 R9 K3 ["insertGeneratedModelAsync"]
       49 MOVE                             R10 R0
       50 MOVE                             R11 R1
       51 MOVE                             R12 R2
       52 DUPTABLE                         R13 K22 [{["requireService"], ["applyInPlace"], ["cleanupLoadedInstance"], ["suffix"] = " (Textured)", ["tagKind"] = "TexturedMesh", ["generationType"], ["recordingLabel"] = "Insert AI Textured Model", ["opName"] = "insertTexturedModelAsync", ["shouldCompensateImportRotation"], ["resolveInsertAsync"], ["computeSourcePivot"], ["assembleResult"], ["applyReplaceTransform"], ["placeBesideSource"]}]
       53 GETUPVAL                         R14 15
       54 SETTABLEKS                       R14 R13 K4 ["requireService"]
       56 GETUPVAL                         R15 2
       57 CALL                             R15 0 1
       58 JUMPIFNOT                        R15 ; [+4]
       59 NEWCLOSURE                       R14 P4
       60 CAPTURE                          VAL R8
       61 CAPTURE                          UPVAL U10
       62 JUMP                             ; [+1]
       63 LOADNIL                          R14
       64 SETTABLEKS                       R14 R13 K5 ["applyInPlace"]
       66 DUPCLOSURE                       R14 K23 [PROTO_23]
       67 CAPTURE                          UPVAL U10
       68 SETTABLEKS                       R14 R13 K6 ["cleanupLoadedInstance"]
       70 GETUPVAL                         R14 16
       71 GETTABLEKS                       R14 R14 K24 ["Enums"]
       73 GETTABLEKS                       R14 R14 K25 ["GenerationType"]
       75 GETTABLEKS                       R14 R14 K26 ["TextureGen"]
       77 SETTABLEKS                       R14 R13 K11 ["generationType"]
       79 NEWCLOSURE                       R14 P6
       80 CAPTURE                          VAL R4
       81 CAPTURE                          UPVAL U6
       82 CAPTURE                          UPVAL U0
       83 CAPTURE                          UPVAL U3
       84 CAPTURE                          UPVAL U4
       85 CAPTURE                          UPVAL U5
       86 CAPTURE                          UPVAL U2
       87 CAPTURE                          VAL R5
       88 SETTABLEKS                       R14 R13 K16 ["shouldCompensateImportRotation"]
       90 GETUPVAL                         R15 17
       91 CALL                             R15 0 1
       92 JUMPIFNOT                        R15 ; [+3]
       93 NEWCLOSURE                       R14 P7
       94 CAPTURE                          VAL R2
       95 JUMP                             ; [+1]
       96 LOADNIL                          R14
       97 SETTABLEKS                       R14 R13 K17 ["resolveInsertAsync"]
       99 DUPCLOSURE                       R14 K27 [PROTO_26]
      100 CAPTURE                          UPVAL U18
      101 SETTABLEKS                       R14 R13 K18 ["computeSourcePivot"]
      103 NEWCLOSURE                       R14 P9
      104 CAPTURE                          VAL R4
      105 CAPTURE                          UPVAL U12
      106 CAPTURE                          UPVAL U9
      107 CAPTURE                          UPVAL U6
      108 CAPTURE                          UPVAL U19
      109 CAPTURE                          UPVAL U14
      110 CAPTURE                          UPVAL U10
      111 SETTABLEKS                       R14 R13 K19 ["assembleResult"]
      113 NEWCLOSURE                       R14 P10
      114 CAPTURE                          VAL R4
      115 CAPTURE                          UPVAL U12
      116 CAPTURE                          UPVAL U6
      117 CAPTURE                          UPVAL U0
      118 CAPTURE                          UPVAL U3
      119 CAPTURE                          UPVAL U4
      120 CAPTURE                          UPVAL U5
      121 CAPTURE                          UPVAL U2
      122 CAPTURE                          UPVAL U7
      123 SETTABLEKS                       R14 R13 K20 ["applyReplaceTransform"]
      125 NEWCLOSURE                       R14 P11
      126 CAPTURE                          VAL R4
      127 CAPTURE                          UPVAL U12
      128 CAPTURE                          UPVAL U6
      129 CAPTURE                          UPVAL U0
      130 CAPTURE                          UPVAL U3
      131 CAPTURE                          UPVAL U4
      132 CAPTURE                          UPVAL U5
      133 CAPTURE                          UPVAL U2
      134 CAPTURE                          UPVAL U7
      135 SETTABLEKS                       R14 R13 K21 ["placeBesideSource"]
      137 MOVE                             R14 R3
      138 CALL                             R9 5 0
      139 RETURN                           R0 0

PROTO_31:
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

PROTO_32:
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

PROTO_33:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+5]
        3 GETTABLEKS                       R2 R1 K0 ["releaseReapplyPlan"]
        5 GETTABLEKS                       R3 R0 K1 ["requestId"]
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_34:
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

PROTO_35:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{[1] = "png"}]
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_36:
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
        9 GETTABLEKS                       R2 R0 K6 ["AssetPermissionOps"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Preview"]
       16 GETTABLEKS                       R3 R3 K8 ["CameraMathOps"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K9 ["Constants"]
       23 CALL                             R3 1 1
       24 GETIMPORT                        R4 K5 [require]
       26 GETTABLEKS                       R5 R0 K10 ["Gen3dTypes"]
       28 CALL                             R4 1 1
       29 GETIMPORT                        R5 K5 [require]
       31 GETTABLEKS                       R6 R0 K11 ["GenerationSessions"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K12 ["GenerationUtils"]
       38 CALL                             R6 1 1
       39 GETIMPORT                        R7 K5 [require]
       41 GETTABLEKS                       R8 R0 K13 ["HostSurface"]
       43 CALL                             R7 1 1
       44 GETIMPORT                        R8 K5 [require]
       46 GETTABLEKS                       R9 R0 K14 ["MeshReapply"]
       48 CALL                             R8 1 1
       49 GETIMPORT                        R9 K5 [require]
       51 GETTABLEKS                       R10 R0 K15 ["PreviewCarousel"]
       53 CALL                             R9 1 1
       54 GETIMPORT                        R10 K5 [require]
       56 GETTABLEKS                       R11 R0 K16 ["Selection"]
       58 CALL                             R10 1 1
       59 GETIMPORT                        R11 K5 [require]
       61 GETIMPORT                        R12 K1 [script]
       63 GETTABLEKS                       R12 R12 K17 ["Parent"]
       65 GETTABLEKS                       R12 R12 K18 ["TextureGenStrings"]
       67 CALL                             R11 1 1
       68 GETIMPORT                        R12 K5 [require]
       70 GETIMPORT                        R13 K1 [script]
       72 GETTABLEKS                       R13 R13 K17 ["Parent"]
       74 GETTABLEKS                       R13 R13 K19 ["TextureGenTelemetry"]
       76 CALL                             R12 1 1
       77 GETIMPORT                        R13 K5 [require]
       79 GETTABLEKS                       R14 R0 K20 ["Flags"]
       81 GETTABLEKS                       R14 R14 K21 ["getFFlagDebugReapplyInPlace"]
       83 CALL                             R13 1 1
       84 GETIMPORT                        R14 K5 [require]
       86 GETTABLEKS                       R15 R0 K20 ["Flags"]
       88 GETTABLEKS                       R15 R15 K22 ["getFFlagGen3dCompensateImportRotationRbxTexture1"]
       90 CALL                             R14 1 1
       91 GETIMPORT                        R15 K5 [require]
       93 GETTABLEKS                       R16 R0 K20 ["Flags"]
       95 GETTABLEKS                       R16 R16 K23 ["getFFlagGen3dCompensateImportRotationRbxTexture2"]
       97 CALL                             R15 1 1
       98 GETIMPORT                        R16 K5 [require]
      100 GETTABLEKS                       R17 R0 K20 ["Flags"]
      102 GETTABLEKS                       R17 R17 K24 ["getFFlagGen3dExportMeshAtOrigin"]
      104 CALL                             R16 1 1
      105 GETIMPORT                        R17 K5 [require]
      107 GETTABLEKS                       R18 R0 K20 ["Flags"]
      109 GETTABLEKS                       R18 R18 K25 ["getFFlagGen3dFlattenExporterWrappers"]
      111 CALL                             R17 1 1
      112 GETIMPORT                        R18 K5 [require]
      114 GETTABLEKS                       R19 R0 K20 ["Flags"]
      116 GETTABLEKS                       R19 R19 K26 ["getFFlagGen3dMeshReapplyReplaceNonMeshParts"]
      118 CALL                             R18 1 1
      119 GETIMPORT                        R19 K5 [require]
      121 GETTABLEKS                       R20 R0 K20 ["Flags"]
      123 GETTABLEKS                       R20 R20 K27 ["getFFlagGen3dPreloadInsertAsset"]
      125 CALL                             R19 1 1
      126 GETIMPORT                        R20 K5 [require]
      128 GETTABLEKS                       R21 R0 K20 ["Flags"]
      130 GETTABLEKS                       R21 R21 K28 ["getFFlagGen3dTextureGenAssetIdUpload"]
      132 CALL                             R20 1 1
      133 GETIMPORT                        R21 K5 [require]
      135 GETTABLEKS                       R22 R0 K20 ["Flags"]
      137 GETTABLEKS                       R22 R22 K29 ["getFFlagGen3dTextureGenDerotatePreviewExport"]
      139 CALL                             R21 1 1
      140 GETIMPORT                        R22 K5 [require]
      142 GETTABLEKS                       R23 R0 K20 ["Flags"]
      144 GETTABLEKS                       R23 R23 K30 ["getFFlagGen3dTextureGenFlipReappliedPart"]
      146 CALL                             R22 1 1
      147 GETIMPORT                        R23 K5 [require]
      149 GETTABLEKS                       R24 R0 K20 ["Flags"]
      151 GETTABLEKS                       R24 R24 K31 ["getFFlagGen3dTextureGenMultiMeshExport"]
      153 CALL                             R23 1 1
      154 GETIMPORT                        R24 K5 [require]
      156 GETTABLEKS                       R25 R0 K20 ["Flags"]
      158 GETTABLEKS                       R25 R25 K32 ["getFFlagGen3dTextureGenPartialReapply"]
      160 CALL                             R24 1 1
      161 GETIMPORT                        R25 K5 [require]
      163 GETTABLEKS                       R26 R0 K20 ["Flags"]
      165 GETTABLEKS                       R26 R26 K33 ["getFFlagGen3dTextureGenPlanMatchesPreviewSource"]
      167 CALL                             R25 1 1
      168 GETIMPORT                        R26 K5 [require]
      170 GETTABLEKS                       R27 R0 K20 ["Flags"]
      172 GETTABLEKS                       R27 R27 K34 ["getFFlagGen3dTextureGenReapplyCachedAssetId"]
      174 CALL                             R26 1 1
      175 GETIMPORT                        R27 K5 [require]
      177 GETTABLEKS                       R28 R0 K20 ["Flags"]
      179 GETTABLEKS                       R28 R28 K35 ["getFFlagGen3dTextureGenReapplyComplexModels"]
      181 CALL                             R27 1 1
      182 GETIMPORT                        R28 K5 [require]
      184 GETTABLEKS                       R29 R0 K20 ["Flags"]
      186 GETTABLEKS                       R29 R29 K36 ["getFFlagGen3dTextureGenReapplyImportRotationFix"]
      188 CALL                             R28 1 1
      189 GETIMPORT                        R29 K5 [require]
      191 GETTABLEKS                       R30 R0 K20 ["Flags"]
      193 GETTABLEKS                       R30 R30 K37 ["getFFlagGen3dTextureGenReapplyMeshInPlace"]
      195 CALL                             R29 1 1
      196 GETIMPORT                        R30 K5 [require]
      198 GETTABLEKS                       R31 R0 K20 ["Flags"]
      200 GETTABLEKS                       R31 R31 K38 ["getFFlagGen3dTextureGenTelemetry"]
      202 CALL                             R30 1 1
      203 GETIMPORT                        R31 K5 [require]
      205 GETTABLEKS                       R32 R0 K20 ["Flags"]
      207 GETTABLEKS                       R32 R32 K39 ["getFFlagGen3dTextureGenTolerateExtraMeshParts"]
      209 CALL                             R31 1 1
      210 GETIMPORT                        R32 K5 [require]
      212 GETTABLEKS                       R33 R0 K20 ["Flags"]
      214 GETTABLEKS                       R33 R33 K40 ["getFFlagGen3dTexturePassthroughExtrinsic"]
      216 CALL                             R32 1 1
      217 DUPCLOSURE                       R33 K41 [PROTO_0]
      218 CAPTURE                          VAL R13
      219 DUPCLOSURE                       R34 K42 [PROTO_1]
      220 NEWTABLE                         R35 8 0
      222 GETIMPORT                        R36 K45 [CFrame.Angles]
      224 LOADN                            R37 0
      225 LOADK                            R38 K46 [3.141592653589793]
      226 LOADN                            R39 0
      227 CALL                             R36 3 1
      228 GETTABLEKS                       R37 R9 K47 ["VIEW_ANGLES"]
      230 GETTABLEKS                       R38 R6 K48 ["makeTranslator"]
      232 LOADK                            R39 K49 ["TextureGen"]
      233 MOVE                             R40 R11
      234 CALL                             R38 2 1
      235 DUPCLOSURE                       R39 K50 [PROTO_2]
      236 CAPTURE                          VAL R38
      237 DUPCLOSURE                       R40 K51 [PROTO_3]
      238 CAPTURE                          VAL R3
      239 CAPTURE                          VAL R15
      240 CAPTURE                          VAL R14
      241 DUPCLOSURE                       R41 K52 [PROTO_4]
      242 CAPTURE                          VAL R17
      243 CAPTURE                          VAL R27
      244 DUPCLOSURE                       R42 K53 [PROTO_5]
      245 CAPTURE                          VAL R25
      246 CAPTURE                          VAL R27
      247 DUPCLOSURE                       R43 K54 [PROTO_6]
      248 DUPCLOSURE                       R44 K55 [PROTO_7]
      249 DUPCLOSURE                       R45 K56 [PROTO_13]
      250 CAPTURE                          VAL R38
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R23
      253 CAPTURE                          VAL R31
      254 CAPTURE                          VAL R24
      255 CAPTURE                          VAL R27
      256 CAPTURE                          VAL R29
      257 CAPTURE                          VAL R8
      258 CAPTURE                          VAL R3
      259 CAPTURE                          VAL R15
      260 CAPTURE                          VAL R14
      261 CAPTURE                          VAL R28
      262 CAPTURE                          VAL R26
      263 CAPTURE                          VAL R21
      264 CAPTURE                          VAL R20
      265 CAPTURE                          VAL R1
      266 CAPTURE                          VAL R25
      267 CAPTURE                          VAL R32
      268 CAPTURE                          VAL R2
      269 CAPTURE                          VAL R19
      270 CAPTURE                          VAL R37
      271 DUPCLOSURE                       R46 K57 [PROTO_14]
      272 CAPTURE                          VAL R38
      273 CAPTURE                          VAL R4
      274 CAPTURE                          VAL R6
      275 DUPCLOSURE                       R47 K58 [PROTO_16]
      276 CAPTURE                          VAL R12
      277 CAPTURE                          VAL R45
      278 CAPTURE                          VAL R4
      279 CAPTURE                          VAL R38
      280 CAPTURE                          VAL R6
      281 SETTABLEKS                       R47 R35 K59 ["generateTextureAsync"]
      283 DUPCLOSURE                       R47 K60 [PROTO_17]
      284 CAPTURE                          VAL R30
      285 SETTABLEKS                       R47 R35 K61 ["cancelGenerationAsync"]
      287 DUPCLOSURE                       R47 K62 [PROTO_30]
      288 CAPTURE                          VAL R28
      289 CAPTURE                          VAL R40
      290 CAPTURE                          VAL R29
      291 CAPTURE                          VAL R3
      292 CAPTURE                          VAL R15
      293 CAPTURE                          VAL R14
      294 CAPTURE                          VAL R27
      295 CAPTURE                          VAL R36
      296 CAPTURE                          VAL R13
      297 CAPTURE                          VAL R17
      298 CAPTURE                          VAL R8
      299 CAPTURE                          VAL R22
      300 CAPTURE                          VAL R6
      301 CAPTURE                          VAL R18
      302 CAPTURE                          VAL R31
      303 CAPTURE                          VAL R39
      304 CAPTURE                          VAL R4
      305 CAPTURE                          VAL R19
      306 CAPTURE                          VAL R16
      307 CAPTURE                          VAL R44
      308 SETTABLEKS                       R47 R35 K63 ["insertTexturedModelAsync"]
      310 DUPCLOSURE                       R47 K64 [PROTO_32]
      311 CAPTURE                          VAL R6
      312 CAPTURE                          VAL R29
      313 CAPTURE                          VAL R8
      314 CAPTURE                          VAL R13
      315 CAPTURE                          VAL R4
      316 SETTABLEKS                       R47 R35 K65 ["revertInsertAsync"]
      318 DUPCLOSURE                       R47 K66 [PROTO_33]
      319 CAPTURE                          VAL R29
      320 SETTABLEKS                       R47 R35 K67 ["releaseRevertSnapshot"]
      322 DUPCLOSURE                       R47 K68 [PROTO_36]
      323 CAPTURE                          VAL R10
      324 CAPTURE                          VAL R3
      325 SETTABLEKS                       R47 R35 K69 ["captureSourceInstanceImageAsync"]
      327 RETURN                           R35 1
