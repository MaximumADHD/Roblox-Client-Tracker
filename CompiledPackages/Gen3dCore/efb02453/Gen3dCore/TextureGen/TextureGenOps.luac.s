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
       18 LOADB                            R7 1
       19 GETTABLEKS                       R9 R0 K5 ["hintImage"]
       21 FASTCALL1                        TYPEOF R9 ; [+2]
       22 GETIMPORT                        R8 K3 [typeof]
       24 CALL                             R8 1 1
       25 JUMPIFEQKS                       R8 K6 ["buffer"] ; [+12]
       27 LOADB                            R7 1
       28 GETTABLEKS                       R8 R0 K7 ["hintImageAssetId"]
       30 JUMPIFNOTEQKNIL                  R8 ; [+7]
       32 GETTABLEKS                       R8 R0 K8 ["textureGenerationId"]
       34 JUMPIFNOTEQKNIL                  R8 ; [+2]
       36 LOADB                            R7 0 +1
       37 LOADB                            R7 1
       38 OR                               R9 R6 R7
       39 GETUPVAL                         R10 0
       40 MOVE                             R11 R1
       41 LOADK                            R12 K9 ["TextureNoPromptOrImage"]
       42 CALL                             R10 2 -1
       43 FASTCALL                         ASSERT ; [+2]
       44 GETIMPORT                        R8 K11 [assert]
       46 CALL                             R8 -1 0
       47 GETTABLEKS                       R8 R0 K12 ["selectedUniqueId"]
       49 MOVE                             R10 R8
       50 GETUPVAL                         R11 0
       51 MOVE                             R12 R1
       52 LOADK                            R13 K13 ["NoSelection"]
       53 CALL                             R11 2 -1
       54 FASTCALL                         ASSERT ; [+2]
       55 GETIMPORT                        R9 K11 [assert]
       57 CALL                             R9 -1 0
       58 GETTABLEKS                       R9 R1 K14 ["textureGeneration"]
       60 MOVE                             R11 R9
       61 GETUPVAL                         R12 0
       62 MOVE                             R13 R1
       63 LOADK                            R14 K15 ["TextureGenServiceMissing"]
       64 CALL                             R12 2 -1
       65 FASTCALL                         ASSERT ; [+2]
       66 GETIMPORT                        R10 K11 [assert]
       68 CALL                             R10 -1 0
       69 GETTABLEKS                       R10 R2 K16 ["getGenerationSession"]
       71 MOVE                             R11 R4
       72 CALL                             R10 1 1
       73 GETTABLEKS                       R13 R10 K17 ["generationThread"]
       75 JUMPIFEQKNIL                     R13 ; [+2]
       77 LOADB                            R12 0 +1
       78 LOADB                            R12 1
       79 FASTCALL2K                       ASSERT R12 K18 ; [+4]
       81 LOADK                            R13 K18 ["Generation thread already exists for requestId"]
       82 GETIMPORT                        R11 K11 [assert]
       84 CALL                             R11 2 0
       85 GETIMPORT                        R11 K21 [coroutine.running]
       87 CALL                             R11 0 1
       88 SETTABLEKS                       R11 R10 K17 ["generationThread"]
       90 GETTABLEKS                       R11 R1 K22 ["instances"]
       92 GETTABLEKS                       R11 R11 K23 ["getInstanceFromUniqueId"]
       94 MOVE                             R12 R8
       95 CALL                             R11 1 1
       96 MOVE                             R13 R11
       97 GETUPVAL                         R14 0
       98 MOVE                             R15 R1
       99 LOADK                            R16 K13 ["NoSelection"]
      100 CALL                             R14 2 -1
      101 FASTCALL                         ASSERT ; [+2]
      102 GETIMPORT                        R12 K11 [assert]
      104 CALL                             R12 -1 0
      105 SETTABLEKS                       R11 R10 K24 ["sourceInstance"]
      107 GETTABLEKS                       R12 R0 K25 ["model"]
      109 SETTABLEKS                       R12 R10 K26 ["textureGenModel"]
      111 GETUPVAL                         R12 1
      112 GETTABLEKS                       R12 R12 K27 ["resolveTextureGenMeshPart"]
      114 MOVE                             R13 R11
      115 CALL                             R12 1 1
      116 NOT                              R13 R12
      117 JUMPIFNOT                        R13 ; [+5]
      118 GETUPVAL                         R13 1
      119 GETTABLEKS                       R13 R13 K28 ["isTextureGenModelSource"]
      121 MOVE                             R14 R11
      122 CALL                             R13 1 1
      123 OR                               R15 R12 R13
      124 GETUPVAL                         R16 0
      125 MOVE                             R17 R1
      126 LOADK                            R18 K29 ["TextureRequiresSingleMeshPart"]
      127 CALL                             R16 2 -1
      128 FASTCALL                         ASSERT ; [+2]
      129 GETIMPORT                        R14 K11 [assert]
      131 CALL                             R14 -1 0
      132 SETTABLEKS                       R13 R10 K30 ["isMultiMeshSource"]
      134 LOADNIL                          R14
      135 LOADNIL                          R15
      136 LOADNIL                          R16
      137 DUPTABLE                         R17 K35 [{"primaryOnly", "allowRotatedParts", "tolerateDroppedInvisibleParts", "allowNonMeshParts"}]
      138 NOT                              R18 R13
      139 JUMPIFNOT                        R18 ; [+2]
      140 GETUPVAL                         R18 2
      141 CALL                             R18 0 1
      142 SETTABLEKS                       R18 R17 K31 ["primaryOnly"]
      144 GETUPVAL                         R18 3
      145 CALL                             R18 0 1
      146 SETTABLEKS                       R18 R17 K32 ["allowRotatedParts"]
      148 GETUPVAL                         R18 4
      149 CALL                             R18 0 1
      150 SETTABLEKS                       R18 R17 K33 ["tolerateDroppedInvisibleParts"]
      152 GETUPVAL                         R18 5
      153 CALL                             R18 0 1
      154 SETTABLEKS                       R18 R17 K34 ["allowNonMeshParts"]
      156 GETUPVAL                         R18 6
      157 CALL                             R18 0 1
      158 JUMPIFNOT                        R18 ; [+12]
      159 NEWCLOSURE                       R14 P0
      160 CAPTURE                          VAL R10
      161 CAPTURE                          UPVAL U7
      162 CAPTURE                          VAL R17
      163 CAPTURE                          REF R16
      164 CAPTURE                          VAL R0
      165 CAPTURE                          UPVAL U8
      166 CAPTURE                          UPVAL U9
      167 CAPTURE                          UPVAL U10
      168 CAPTURE                          UPVAL U11
      169 CAPTURE                          UPVAL U1
      170 CAPTURE                          REF R15
      171 LOADNIL                          R18
      172 LOADNIL                          R19
      173 LOADN                            R20 1
      174 GETTABLEKS                       R21 R1 K36 ["meshGen"]
      176 GETTABLEKS                       R21 R21 K37 ["publishInstanceAsAssetAsync"]
      178 LOADB                            R22 0
      179 GETTABLEKS                       R23 R0 K38 ["cachedAssetId"]
      181 JUMPIFEQKNIL                     R23 ; [+5]
      183 JUMPIFEQKNIL                     R14 ; [+2]
      185 LOADB                            R22 0 +1
      186 LOADB                            R22 1
      187 GETTABLEKS                       R23 R0 K38 ["cachedAssetId"]
      189 JUMPIFEQKNIL                     R23 ; [+68]
      191 JUMPIFEQKNIL                     R14 ; [+66]
      193 GETUPVAL                         R23 12
      194 CALL                             R23 0 1
      195 JUMPIFNOT                        R23 ; [+62]
      196 GETUPVAL                         R23 1
      197 GETTABLEKS                       R23 R23 K39 ["resolveTextureGenExportTarget"]
      199 MOVE                             R24 R11
      200 CALL                             R23 1 1
      201 GETTABLEKS                       R25 R0 K25 ["model"]
      203 MOVE                             R26 R25
      204 JUMPIF                           R26 ; [+3]
      205 GETUPVAL                         R26 8
      206 GETTABLEKS                       R26 R26 K40 ["DEFAULT_TEXTURE_GEN_MODEL"]
      208 GETUPVAL                         R27 8
      209 GETTABLEKS                       R27 R27 K41 ["Enums"]
      211 GETTABLEKS                       R27 R27 K42 ["TextureGenModel"]
      213 GETTABLEKS                       R27 R27 K43 ["RbxTexture2"]
      215 JUMPIFNOTEQ                      R26 R27 ; [+5]
      217 GETUPVAL                         R26 9
      218 CALL                             R26 0 1
      219 MOVE                             R24 R26
      220 JUMP                             ; [+3]
      221 GETUPVAL                         R26 10
      222 CALL                             R26 0 1
      223 MOVE                             R24 R26
      224 JUMPIFNOT                        R24 ; [+3]
      225 GETUPVAL                         R25 11
      226 CALL                             R25 0 1
      227 NOT                              R24 R25
      228 GETUPVAL                         R25 13
      229 CALL                             R25 0 1
      230 JUMPIF                           R25 ; [+6]
      231 GETUPVAL                         R25 7
      232 GETTABLEKS                       R25 R25 K44 ["isUnrotated"]
      234 MOVE                             R26 R23
      235 MOVE                             R27 R17
      236 CALL                             R25 2 1
      237 JUMPIF                           R24 ; [+20]
      238 JUMPIFNOT                        R25 ; [+19]
      239 NEWCLOSURE                       R27 P1
      240 CAPTURE                          UPVAL U1
      241 CAPTURE                          VAL R23
      242 CAPTURE                          REF R14
      243 FASTPCALL                        pcall 1 ; [+2]
      244 GETIMPORT                        R26 K46 [pcall]
      246 CALL                             R26 1 2
      247 JUMPIFNOT                        R27 ; [+3]
      248 NAMECALL                         R28 R27 K47 ["Destroy"]
      250 CALL                             R28 1 0
      251 MOVE                             R28 R26
      252 JUMPIFNOT                        R28 ; [+4]
      253 JUMPIFNOTEQKNIL                  R27 ; [+2]
      255 LOADB                            R28 0 +1
      256 LOADB                            R28 1
      257 MOVE                             R22 R28
      258 JUMPIFNOT                        R12 ; [+4]
      259 GETTABLEKS                       R23 R12 K48 ["CFrame"]
      261 SETTABLEKS                       R23 R10 K49 ["sourceMeshCFrame"]
      263 GETTABLEKS                       R23 R0 K8 ["textureGenerationId"]
      265 JUMPIFNOTEQKNIL                  R23 ; [+68]
      267 GETUPVAL                         R23 14
      268 CALL                             R23 0 1
      269 JUMPIFNOT                        R23 ; [+64]
      270 JUMPIF                           R22 ; [+1]
      271 JUMPIFNOT                        R21 ; [+62]
      272 JUMPIFNOT                        R22 ; [+6]
      273 GETTABLEKS                       R19 R0 K38 ["cachedAssetId"]
      275 GETTABLEKS                       R23 R0 K51 ["cachedAssetScale"]
      277 ORK                              R20 R23 K50 [1]
      278 JUMP                             ; [+55]
      279 GETUPVAL                         R23 15
      280 GETTABLEKS                       R23 R23 K52 ["assertCanExportAsync"]
      282 MOVE                             R24 R11
      283 GETTABLEKS                       R25 R1 K36 ["meshGen"]
      285 CALL                             R23 2 0
      286 GETUPVAL                         R23 1
      287 GETTABLEKS                       R23 R23 K39 ["resolveTextureGenExportTarget"]
      289 MOVE                             R24 R11
      290 CALL                             R23 1 3
      291 LOADNIL                          R26
      292 LOADN                            R27 1
      293 NEWCLOSURE                       R29 P2
      294 CAPTURE                          REF R26
      295 CAPTURE                          REF R27
      296 CAPTURE                          UPVAL U1
      297 CAPTURE                          VAL R23
      298 CAPTURE                          VAL R24
      299 CAPTURE                          VAL R25
      300 CAPTURE                          REF R14
      301 CAPTURE                          VAL R21
      302 FASTPCALL                        pcall 1 ; [+2]
      303 GETIMPORT                        R28 K46 [pcall]
      305 CALL                             R28 1 2
      306 JUMPIFNOT                        R26 ; [+3]
      307 NAMECALL                         R30 R26 K47 ["Destroy"]
      309 CALL                             R30 1 0
      310 JUMPIFNOT                        R28 ; [+10]
      311 FASTCALL1                        TYPEOF R29 ; [+3]
      312 MOVE                             R31 R29
      313 GETIMPORT                        R30 K3 [typeof]
      315 CALL                             R30 1 1
      316 JUMPIFNOTEQKS                    R30 K53 ["number"] ; [+4]
      318 MOVE                             R19 R29
      319 MOVE                             R20 R27
      320 JUMP                             ; [+12]
      321 GETIMPORT                        R30 K55 [warn]
      323 LOADK                            R31 K56 ["[TextureGen] asset publish failed, falling back to GLB export: %*"]
      324 FASTCALL1                        TOSTRING R29 ; [+3]
      325 MOVE                             R34 R29
      326 GETIMPORT                        R33 K58 [tostring]
      328 CALL                             R33 1 1
      329 NAMECALL                         R31 R31 K59 ["format"]
      331 CALL                             R31 2 1
      332 CALL                             R30 1 0
      333 CLOSEUPVALS                      R26
      334 JUMPIFNOTEQKNIL                  R19 ; [+22]
      336 GETUPVAL                         R23 1
      337 GETTABLEKS                       R23 R23 K39 ["resolveTextureGenExportTarget"]
      339 MOVE                             R24 R11
      340 CALL                             R23 1 3
      341 GETUPVAL                         R26 1
      342 GETTABLEKS                       R26 R26 K60 ["exportInstanceToGlbAsync"]
      344 MOVE                             R27 R23
      345 GETTABLEKS                       R28 R1 K36 ["meshGen"]
      347 GETTABLEKS                       R28 R28 K60 ["exportInstanceToGlbAsync"]
      349 MOVE                             R29 R24
      350 MOVE                             R30 R25
      351 MOVE                             R31 R14
      352 GETTABLEKS                       R32 R0 K61 ["cachedExport"]
      354 CALL                             R26 6 2
      355 MOVE                             R18 R26
      356 MOVE                             R20 R27
      357 MOVE                             R24 R19
      358 JUMPIF                           R24 ; [+14]
      359 LOADB                            R24 0
      360 FASTCALL1                        TYPEOF R18 ; [+3]
      361 MOVE                             R26 R18
      362 GETIMPORT                        R25 K3 [typeof]
      364 CALL                             R25 1 1
      365 JUMPIFNOTEQKS                    R25 K4 ["string"] ; [+7]
      367 LENGTH                           R25 R18
      368 LOADN                            R26 0
      369 JUMPIFLT                         R26 R25 ; [+2]
      371 LOADB                            R24 0 +1
      372 LOADB                            R24 1
      373 FASTCALL2K                       ASSERT R24 K62 ; [+4]
      375 LOADK                            R25 K62 ["Failed to export or publish source"]
      376 GETIMPORT                        R23 K11 [assert]
      378 CALL                             R23 2 0
      379 SETTABLEKS                       R20 R10 K63 ["sourceExportScale"]
      381 MOVE                             R23 R15
      382 GETUPVAL                         R24 13
      383 CALL                             R24 0 1
      384 JUMPIFNOT                        R24 ; [+6]
      385 JUMPIFNOT                        R15 ; [+5]
      386 JUMPIFNOT                        R16 ; [+4]
      387 NAMECALL                         R24 R16 K64 ["Inverse"]
      389 CALL                             R24 1 1
      390 MUL                              R23 R15 R24
      391 GETTABLEKS                       R24 R0 K65 ["texturePreviewReference"]
      393 GETUPVAL                         R25 16
      394 CALL                             R25 0 1
      395 JUMPIF                           R25 ; [+2]
      396 GETUPVAL                         R25 4
      397 CALL                             R25 0 1
      398 JUMPIFNOT                        R25 ; [+35]
      399 JUMPIFNOT                        R24 ; [+34]
      400 JUMPIFNOT                        R23 ; [+33]
      401 GETIMPORT                        R27 K67 [CFrame.identity]
      403 LOADK                            R28 K68 [0.0001]
      404 NAMECALL                         R25 R23 K69 ["FuzzyEq"]
      406 CALL                             R25 3 1
      407 JUMPIF                           R25 ; [+26]
      408 LOADK                            R25 K70 ["requestId=%* export is rotated relative to the preview; dropping the reapply plan"]
      409 MOVE                             R27 R4
      410 NAMECALL                         R25 R25 K59 ["format"]
      412 CALL                             R25 2 1
      413 GETTABLEKS                       R26 R9 K71 ["capabilities"]
      415 JUMPIFEQKNIL                     R26 ; [+14]
      417 GETTABLEKS                       R26 R9 K71 ["capabilities"]
      419 GETTABLEKS                       R26 R26 K72 ["debugLog"]
      421 JUMPIFNOT                        R26 ; [+8]
      422 GETIMPORT                        R26 K74 [print]
      424 LOADK                            R27 K75 ["[TextureGenOps] %*"]
      425 MOVE                             R29 R25
      426 NAMECALL                         R27 R27 K59 ["format"]
      428 CALL                             R27 2 1
      429 CALL                             R26 1 0
      430 GETTABLEKS                       R25 R2 K76 ["releaseReapplyPlan"]
      432 MOVE                             R26 R4
      433 CALL                             R25 1 0
      434 LOADB                            R25 0
      435 GETTABLEKS                       R26 R0 K25 ["model"]
      437 GETUPVAL                         R27 8
      438 GETTABLEKS                       R27 R27 K41 ["Enums"]
      440 GETTABLEKS                       R27 R27 K42 ["TextureGenModel"]
      442 GETTABLEKS                       R27 R27 K43 ["RbxTexture2"]
      444 JUMPIFNOTEQ                      R26 R27 ; [+5]
      446 JUMPIFEQKNIL                     R24 ; [+2]
      448 LOADB                            R25 0 +1
      449 LOADB                            R25 1
      450 JUMPIFNOT                        R25 ; [+3]
      451 GETTABLEKS                       R26 R0 K77 ["cameraExtrinsic"]
      453 JUMP                             ; [+1]
      454 LOADNIL                          R26
      455 JUMPIFNOT                        R26 ; [+11]
      456 JUMPIFNOT                        R23 ; [+10]
      457 GETUPVAL                         R27 17
      458 CALL                             R27 0 1
      459 JUMPIF                           R27 ; [+7]
      460 GETUPVAL                         R27 18
      461 GETTABLEKS                       R27 R27 K78 ["transformExtrinsic"]
      463 MOVE                             R28 R26
      464 MOVE                             R29 R23
      465 CALL                             R27 2 1
      466 MOVE                             R26 R27
      467 JUMPIFNOTEQKNIL                  R19 ; [+3]
      469 LOADK                            R27 K79 ["glb"]
      470 JUMP                             ; [+4]
      471 JUMPIFNOT                        R22 ; [+2]
      472 LOADK                            R27 K38 ["cachedAssetId"]
      473 JUMP                             ; [+1]
      474 LOADK                            R27 K80 ["publishedAssetId"]
      475 LOADK                            R28 K81 ["nil"]
      476 JUMPIFNOT                        R24 ; [+9]
      477 LOADK                            R29 K82 ["%*#%*"]
      478 GETTABLEKS                       R31 R24 K83 ["texturePreviewId"]
      480 GETTABLEKS                       R32 R24 K84 ["imageIndex"]
      482 NAMECALL                         R29 R29 K59 ["format"]
      484 CALL                             R29 3 1
      485 MOVE                             R28 R29
      486 LOADK                            R29 K85 ["requestId=%* inputSource=%* assetId=%* glbBytes=%* previewRef=%*"]
      487 MOVE                             R31 R4
      488 MOVE                             R32 R27
      489 ORK                              R33 R19 K86 ["none"]
      490 JUMPIFNOT                        R18 ; [+2]
      491 LENGTH                           R34 R18
      492 JUMP                             ; [+1]
      493 LOADN                            R34 0
      494 MOVE                             R35 R28
      495 NAMECALL                         R29 R29 K59 ["format"]
      497 CALL                             R29 6 1
      498 GETTABLEKS                       R30 R9 K71 ["capabilities"]
      500 JUMPIFEQKNIL                     R30 ; [+14]
      502 GETTABLEKS                       R30 R9 K71 ["capabilities"]
      504 GETTABLEKS                       R30 R30 K72 ["debugLog"]
      506 JUMPIFNOT                        R30 ; [+8]
      507 GETIMPORT                        R30 K74 [print]
      509 LOADK                            R31 K75 ["[TextureGenOps] %*"]
      510 MOVE                             R33 R29
      511 NAMECALL                         R31 R31 K59 ["format"]
      513 CALL                             R31 2 1
      514 CALL                             R30 1 0
      515 GETTABLEKS                       R30 R0 K8 ["textureGenerationId"]
      517 JUMPIFNOT                        R30 ; [+6]
      518 DUPTABLE                         R29 K89 [{["ok"] = True, ["textureGenerationId"]}]
      519 GETTABLEKS                       R30 R0 K8 ["textureGenerationId"]
      521 SETTABLEKS                       R30 R29 K8 ["textureGenerationId"]
      523 JUMP                             ; [+75]
      524 GETTABLEKS                       R29 R9 K90 ["startAsync"]
      526 DUPTABLE                         R30 K97 [{"glb", "assetId", "textPrompt", "image", "imageContentType", "imageAssetId", "texturePreviewId", "imageIndex", "keepExistingUv", "model", "cameraExtrinsic", "cameraIntrinsic"}]
      527 SETTABLEKS                       R18 R30 K79 ["glb"]
      529 SETTABLEKS                       R19 R30 K91 ["assetId"]
      531 SETTABLEKS                       R5 R30 K1 ["textPrompt"]
      533 JUMPIFNOTEQKNIL                  R24 ; [+8]
      535 GETTABLEKS                       R32 R0 K7 ["hintImageAssetId"]
      537 JUMPIFNOTEQKNIL                  R32 ; [+4]
      539 GETTABLEKS                       R31 R0 K5 ["hintImage"]
      541 JUMP                             ; [+1]
      542 LOADNIL                          R31
      543 SETTABLEKS                       R31 R30 K92 ["image"]
      545 JUMPIFNOTEQKNIL                  R24 ; [+8]
      547 GETTABLEKS                       R32 R0 K7 ["hintImageAssetId"]
      549 JUMPIFNOTEQKNIL                  R32 ; [+4]
      551 GETTABLEKS                       R31 R0 K98 ["hintImageContentType"]
      553 JUMP                             ; [+1]
      554 LOADNIL                          R31
      555 SETTABLEKS                       R31 R30 K93 ["imageContentType"]
      557 JUMPIFNOTEQKNIL                  R24 ; [+4]
      559 GETTABLEKS                       R31 R0 K7 ["hintImageAssetId"]
      561 JUMP                             ; [+1]
      562 LOADNIL                          R31
      563 SETTABLEKS                       R31 R30 K94 ["imageAssetId"]
      565 JUMPIFEQKNIL                     R24 ; [+4]
      567 GETTABLEKS                       R31 R24 K83 ["texturePreviewId"]
      569 JUMP                             ; [+1]
      570 LOADNIL                          R31
      571 SETTABLEKS                       R31 R30 K83 ["texturePreviewId"]
      573 JUMPIFEQKNIL                     R24 ; [+4]
      575 GETTABLEKS                       R31 R24 K84 ["imageIndex"]
      577 JUMP                             ; [+1]
      578 LOADNIL                          R31
      579 SETTABLEKS                       R31 R30 K84 ["imageIndex"]
      581 GETTABLEKS                       R31 R0 K95 ["keepExistingUv"]
      583 SETTABLEKS                       R31 R30 K95 ["keepExistingUv"]
      585 GETTABLEKS                       R31 R0 K25 ["model"]
      587 SETTABLEKS                       R31 R30 K25 ["model"]
      589 SETTABLEKS                       R26 R30 K77 ["cameraExtrinsic"]
      591 JUMPIFNOT                        R25 ; [+3]
      592 GETTABLEKS                       R31 R0 K96 ["cameraIntrinsic"]
      594 JUMP                             ; [+1]
      595 LOADNIL                          R31
      596 SETTABLEKS                       R31 R30 K96 ["cameraIntrinsic"]
      598 CALL                             R29 1 1
      599 GETTABLEKS                       R30 R29 K87 ["ok"]
      601 JUMPIFNOTEQKB                    R30 FALSE ; [+12]
      603 GETIMPORT                        R30 K100 [error]
      605 GETTABLEKS                       R31 R29 K101 ["errorMessage"]
      607 JUMPIF                           R31 ; [+4]
      608 GETUPVAL                         R31 0
      609 MOVE                             R32 R1
      610 LOADK                            R33 K102 ["FailedToGenerate"]
      611 CALL                             R31 2 1
      612 LOADN                            R32 0
      613 CALL                             R30 2 0
      614 GETTABLEKS                       R30 R29 K8 ["textureGenerationId"]
      616 FASTCALL1                        TYPEOF R30 ; [+3]
      617 MOVE                             R34 R30
      618 GETIMPORT                        R33 K3 [typeof]
      620 CALL                             R33 1 1
      621 JUMPIFEQKS                       R33 K4 ["string"] ; [+2]
      623 LOADB                            R32 0 +1
      624 LOADB                            R32 1
      625 FASTCALL2K                       ASSERT R32 K103 ; [+4]
      627 LOADK                            R33 K103 ["Missing textureGenerationId in startAsync response"]
      628 GETIMPORT                        R31 K11 [assert]
      630 CALL                             R31 2 0
      631 SETTABLEKS                       R30 R10 K104 ["generationId"]
      633 LOADK                            R31 K105 ["requestId=%* textureGenerationId=%*"]
      634 MOVE                             R33 R4
      635 MOVE                             R34 R30
      636 NAMECALL                         R31 R31 K59 ["format"]
      638 CALL                             R31 3 1
      639 GETTABLEKS                       R32 R9 K71 ["capabilities"]
      641 JUMPIFEQKNIL                     R32 ; [+14]
      643 GETTABLEKS                       R32 R9 K71 ["capabilities"]
      645 GETTABLEKS                       R32 R32 K72 ["debugLog"]
      647 JUMPIFNOT                        R32 ; [+8]
      648 GETIMPORT                        R32 K74 [print]
      650 LOADK                            R33 K75 ["[TextureGenOps] %*"]
      651 MOVE                             R35 R31
      652 NAMECALL                         R33 R33 K59 ["format"]
      654 CALL                             R33 2 1
      655 CALL                             R32 1 0
      656 MOVE                             R31 R3
      657 JUMPIFNOT                        R31 ; [+2]
      658 GETTABLEKS                       R31 R3 K106 ["onStarted"]
      660 JUMPIFNOT                        R31 ; [+3]
      661 MOVE                             R32 R31
      662 MOVE                             R33 R30
      663 CALL                             R32 1 0
      664 GETUPVAL                         R32 1
      665 GETTABLEKS                       R32 R32 K107 ["pollForCompletedStatus"]
      667 GETTABLEKS                       R33 R9 K108 ["getStatusAsync"]
      669 MOVE                             R34 R30
      670 DUPCLOSURE                       R35 K109 [PROTO_11]
      671 NEWCLOSURE                       R36 P4
      672 CAPTURE                          UPVAL U0
      673 CAPTURE                          VAL R1
      674 LOADK                            R37 K102 ["FailedToGenerate"]
      675 LOADK                            R38 K110 ["TextureGen"]
      676 CALL                             R32 6 1
      677 SETTABLEKS                       R32 R10 K111 ["modelRbxmUrl"]
      679 GETUPVAL                         R33 19
      680 CALL                             R33 0 1
      681 JUMPIFNOT                        R33 ; [+9]
      682 GETTABLEKS                       R33 R2 K112 ["startPreloadInsertAsync"]
      684 MOVE                             R34 R10
      685 GETTABLEKS                       R35 R9 K113 ["publishAssetAsync"]
      687 GETTABLEKS                       R36 R9 K114 ["loadAssetAsync"]
      689 MOVE                             R37 R30
      690 CALL                             R33 4 0
      691 GETTABLEKS                       R33 R1 K36 ["meshGen"]
      693 GETTABLEKS                       R33 R33 K115 ["loadModelFromUrlAsync"]
      695 MOVE                             R34 R32
      696 CALL                             R33 1 1
      697 GETTABLEKS                       R35 R11 K116 ["Name"]
      699 LOADK                            R36 K117 [" (Textured)"]
      700 CONCAT                           R34 R35 R36
      701 SETTABLEKS                       R34 R33 K116 ["Name"]
      703 SETTABLEKS                       R33 R10 K118 ["previewAssets"]
      705 MOVE                             R34 R3
      706 JUMPIFNOT                        R34 ; [+2]
      707 GETTABLEKS                       R34 R3 K119 ["setPreviewImage"]
      709 JUMPIFNOT                        R34 ; [+8]
      710 GETTABLEKS                       R35 R1 K120 ["preview"]
      712 GETTABLEKS                       R35 R35 K121 ["capturePreviewImages"]
      714 MOVE                             R36 R33
      715 MOVE                             R37 R34
      716 GETUPVAL                         R38 20
      717 CALL                             R35 3 0
      718 LOADNIL                          R35
      719 SETTABLEKS                       R35 R10 K17 ["generationThread"]
      721 DUPTABLE                         R35 K122 [{"generationId", "modelRbxmUrl"}]
      722 SETTABLEKS                       R30 R35 K104 ["generationId"]
      724 SETTABLEKS                       R32 R35 K111 ["modelRbxmUrl"]
      726 CLOSEUPVALS                      R14
      727 RETURN                           R35 1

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
      347 GETUPVAL                         R14 14
      348 CALL                             R14 0 1
      349 SETTABLEKS                       R14 R13 K37 ["replaceNonMeshParts"]
      351 SETTABLEKS                       R5 R13 K38 ["allowPartial"]
      353 LOADB                            R15 0
      354 GETUPVAL                         R16 0
      355 GETTABLEKS                       R16 R16 K9 ["isMultiMeshSource"]
      357 JUMPIFNOTEQKB                    R16 TRUE ; [+59]
      359 GETUPVAL                         R15 4
      360 CALL                             R15 0 1
      361 JUMPIFNOT                        R15 ; [+55]
      362 GETUPVAL                         R16 0
      363 GETUPVAL                         R17 5
      364 CALL                             R17 0 1
      365 JUMPIFNOT                        R17 ; [+24]
      366 GETTABLEKS                       R17 R16 K10 ["textureGenModel"]
      368 MOVE                             R18 R17
      369 JUMPIF                           R18 ; [+3]
      370 GETUPVAL                         R18 6
      371 GETTABLEKS                       R18 R18 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      373 GETUPVAL                         R19 6
      374 GETTABLEKS                       R19 R19 K12 ["Enums"]
      376 GETTABLEKS                       R19 R19 K13 ["TextureGenModel"]
      378 GETTABLEKS                       R19 R19 K14 ["RbxTexture2"]
      380 JUMPIFNOTEQ                      R18 R19 ; [+5]
      382 GETUPVAL                         R18 7
      383 CALL                             R18 0 1
      384 MOVE                             R15 R18
      385 JUMP                             ; [+31]
      386 GETUPVAL                         R18 8
      387 CALL                             R18 0 1
      388 MOVE                             R15 R18
      389 JUMP                             ; [+27]
      390 GETUPVAL                         R17 9
      391 CALL                             R17 0 1
      392 NOT                              R15 R17
      393 JUMPIFNOT                        R15 ; [+23]
      394 GETTABLEKS                       R17 R16 K10 ["textureGenModel"]
      396 MOVE                             R18 R17
      397 JUMPIF                           R18 ; [+3]
      398 GETUPVAL                         R18 6
      399 GETTABLEKS                       R18 R18 K11 ["DEFAULT_TEXTURE_GEN_MODEL"]
      401 GETUPVAL                         R19 6
      402 GETTABLEKS                       R19 R19 K12 ["Enums"]
      404 GETTABLEKS                       R19 R19 K13 ["TextureGenModel"]
      406 GETTABLEKS                       R19 R19 K14 ["RbxTexture2"]
      408 JUMPIFNOTEQ                      R18 R19 ; [+5]
      410 GETUPVAL                         R18 7
      411 CALL                             R18 0 1
      412 MOVE                             R15 R18
      413 JUMP                             ; [+3]
      414 GETUPVAL                         R18 8
      415 CALL                             R18 0 1
      416 MOVE                             R15 R18
      417 JUMPIFNOT                        R15 ; [+2]
      418 GETUPVAL                         R14 10
      419 JUMP                             ; [+1]
      420 LOADNIL                          R14
      421 SETTABLEKS                       R14 R13 K7 ["importFlip"]
      423 GETUPVAL                         R14 4
      424 CALL                             R14 0 1
      425 SETTABLEKS                       R14 R13 K39 ["preservePhysics"]
      427 CALL                             R9 4 1
      428 JUMPIF                           R9 ; [+13]
      429 GETUPVAL                         R9 0
      430 GETTABLEKS                       R9 R9 K35 ["reappliedClone"]
      432 JUMPIFNOT                        R9 ; [+7]
      433 NAMECALL                         R10 R9 K41 ["Destroy"]
      435 CALL                             R10 1 0
      436 GETUPVAL                         R10 0
      437 LOADNIL                          R11
      438 SETTABLEKS                       R11 R10 K35 ["reappliedClone"]
      440 LOADNIL                          R10
      441 RETURN                           R10 1
      442 GETTABLEKS                       R9 R1 K33 ["replaceInPlace"]
      444 JUMPIF                           R9 ; [+54]
      445 GETTABLEKS                       R9 R1 K42 ["sourcePivotCFrame"]
      447 GETUPVAL                         R10 15
      448 CALL                             R10 0 1
      449 JUMPIFNOT                        R10 ; [+25]
      450 JUMPIFNOT                        R9 ; [+24]
      451 GETUPVAL                         R10 13
      452 GETTABLEKS                       R10 R10 K43 ["computeBesideSourceOffsetX"]
      454 MOVE                             R11 R8
      455 GETTABLEKS                       R12 R1 K44 ["sourceLocalSize"]
      457 CALL                             R10 2 1
      458 GETUPVAL                         R11 13
      459 GETTABLEKS                       R11 R11 K45 ["applyWorldTransform"]
      461 MOVE                             R12 R8
      462 GETIMPORT                        R15 K48 [CFrame.new]
      464 MOVE                             R16 R10
      465 LOADN                            R17 0
      466 LOADN                            R18 0
      467 CALL                             R15 3 1
      468 MUL                              R14 R9 R15
      469 NAMECALL                         R15 R9 K49 ["Inverse"]
      471 CALL                             R15 1 1
      472 MUL                              R13 R14 R15
      473 CALL                             R11 2 0
      474 JUMP                             ; [+9]
      475 GETUPVAL                         R10 13
      476 GETTABLEKS                       R10 R10 K50 ["placeAssetNextToSource"]
      478 MOVE                             R11 R8
      479 GETTABLEKS                       R12 R1 K42 ["sourcePivotCFrame"]
      481 GETTABLEKS                       R13 R1 K44 ["sourceLocalSize"]
      483 CALL                             R10 3 0
      484 GETTABLEKS                       R11 R1 K24 ["sourceInstance"]
      486 GETTABLEKS                       R11 R11 K51 ["Name"]
      488 LOADK                            R12 K52 [" (Textured)"]
      489 CONCAT                           R10 R11 R12
      490 SETTABLEKS                       R10 R8 K51 ["Name"]
      492 GETTABLEKS                       R10 R1 K53 ["sourceParent"]
      494 JUMPIF                           R10 ; [+2]
      495 GETIMPORT                        R10 K55 [workspace]
      497 SETTABLEKS                       R10 R8 K56 ["Parent"]
      499 JUMPIFNOT                        R7 ; [+6]
      500 GETUPVAL                         R9 11
      501 GETTABLEKS                       R9 R9 K57 ["flipImportedPart"]
      503 MOVE                             R10 R8
      504 MOVE                             R11 R2
      505 CALL                             R9 2 0
      506 NAMECALL                         R9 R0 K41 ["Destroy"]
      508 CALL                             R9 1 0
      509 GETUPVAL                         R9 0
      510 SETTABLEKS                       R8 R9 K58 ["reappliedTarget"]
      512 RETURN                           R8 1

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
      116 GETTABLEKS                       R19 R19 K26 ["getFFlagGen3dPreloadInsertAsset"]
      118 CALL                             R18 1 1
      119 GETIMPORT                        R19 K5 [require]
      121 GETTABLEKS                       R20 R0 K20 ["Flags"]
      123 GETTABLEKS                       R20 R20 K27 ["getFFlagGen3dTextureGenAssetIdUpload"]
      125 CALL                             R19 1 1
      126 GETIMPORT                        R20 K5 [require]
      128 GETTABLEKS                       R21 R0 K20 ["Flags"]
      130 GETTABLEKS                       R21 R21 K28 ["getFFlagGen3dTextureGenDerotatePreviewExport"]
      132 CALL                             R20 1 1
      133 GETIMPORT                        R21 K5 [require]
      135 GETTABLEKS                       R22 R0 K20 ["Flags"]
      137 GETTABLEKS                       R22 R22 K29 ["getFFlagGen3dTextureGenFlipReappliedPart"]
      139 CALL                             R21 1 1
      140 GETIMPORT                        R22 K5 [require]
      142 GETTABLEKS                       R23 R0 K20 ["Flags"]
      144 GETTABLEKS                       R23 R23 K30 ["getFFlagGen3dTextureGenPartialReapply"]
      146 CALL                             R22 1 1
      147 GETIMPORT                        R23 K5 [require]
      149 GETTABLEKS                       R24 R0 K20 ["Flags"]
      151 GETTABLEKS                       R24 R24 K31 ["getFFlagGen3dTextureGenPlanMatchesPreviewSource"]
      153 CALL                             R23 1 1
      154 GETIMPORT                        R24 K5 [require]
      156 GETTABLEKS                       R25 R0 K20 ["Flags"]
      158 GETTABLEKS                       R25 R25 K32 ["getFFlagGen3dTextureGenReapplyCachedAssetId"]
      160 CALL                             R24 1 1
      161 GETIMPORT                        R25 K5 [require]
      163 GETTABLEKS                       R26 R0 K20 ["Flags"]
      165 GETTABLEKS                       R26 R26 K33 ["getFFlagGen3dTextureGenReapplyComplexModels"]
      167 CALL                             R25 1 1
      168 GETIMPORT                        R26 K5 [require]
      170 GETTABLEKS                       R27 R0 K20 ["Flags"]
      172 GETTABLEKS                       R27 R27 K34 ["getFFlagGen3dTextureGenReapplyImportRotationFix"]
      174 CALL                             R26 1 1
      175 GETIMPORT                        R27 K5 [require]
      177 GETTABLEKS                       R28 R0 K20 ["Flags"]
      179 GETTABLEKS                       R28 R28 K35 ["getFFlagGen3dTextureGenReapplyMeshInPlace"]
      181 CALL                             R27 1 1
      182 GETIMPORT                        R28 K5 [require]
      184 GETTABLEKS                       R29 R0 K20 ["Flags"]
      186 GETTABLEKS                       R29 R29 K36 ["getFFlagGen3dTextureGenTelemetry"]
      188 CALL                             R28 1 1
      189 GETIMPORT                        R29 K5 [require]
      191 GETTABLEKS                       R30 R0 K20 ["Flags"]
      193 GETTABLEKS                       R30 R30 K37 ["getFFlagGen3dTextureGenTolerateExtraMeshParts"]
      195 CALL                             R29 1 1
      196 GETIMPORT                        R30 K5 [require]
      198 GETTABLEKS                       R31 R0 K20 ["Flags"]
      200 GETTABLEKS                       R31 R31 K38 ["getFFlagGen3dTexturePassthroughExtrinsic"]
      202 CALL                             R30 1 1
      203 GETIMPORT                        R31 K5 [require]
      205 GETTABLEKS                       R32 R0 K20 ["Flags"]
      207 GETTABLEKS                       R32 R32 K39 ["isTextureGenPartReplacementEnabled"]
      209 CALL                             R31 1 1
      210 DUPCLOSURE                       R32 K40 [PROTO_0]
      211 CAPTURE                          VAL R13
      212 DUPCLOSURE                       R33 K41 [PROTO_1]
      213 NEWTABLE                         R34 8 0
      215 GETIMPORT                        R35 K44 [CFrame.Angles]
      217 LOADN                            R36 0
      218 LOADK                            R37 K45 [3.141592653589793]
      219 LOADN                            R38 0
      220 CALL                             R35 3 1
      221 GETTABLEKS                       R36 R9 K46 ["VIEW_ANGLES"]
      223 GETTABLEKS                       R37 R6 K47 ["makeTranslator"]
      225 LOADK                            R38 K48 ["TextureGen"]
      226 MOVE                             R39 R11
      227 CALL                             R37 2 1
      228 DUPCLOSURE                       R38 K49 [PROTO_2]
      229 CAPTURE                          VAL R37
      230 DUPCLOSURE                       R39 K50 [PROTO_3]
      231 CAPTURE                          VAL R3
      232 CAPTURE                          VAL R15
      233 CAPTURE                          VAL R14
      234 DUPCLOSURE                       R40 K51 [PROTO_4]
      235 CAPTURE                          VAL R17
      236 CAPTURE                          VAL R25
      237 DUPCLOSURE                       R41 K52 [PROTO_5]
      238 CAPTURE                          VAL R23
      239 CAPTURE                          VAL R25
      240 DUPCLOSURE                       R42 K53 [PROTO_6]
      241 DUPCLOSURE                       R43 K54 [PROTO_7]
      242 DUPCLOSURE                       R44 K55 [PROTO_13]
      243 CAPTURE                          VAL R37
      244 CAPTURE                          VAL R6
      245 CAPTURE                          VAL R29
      246 CAPTURE                          VAL R22
      247 CAPTURE                          VAL R25
      248 CAPTURE                          VAL R31
      249 CAPTURE                          VAL R27
      250 CAPTURE                          VAL R8
      251 CAPTURE                          VAL R3
      252 CAPTURE                          VAL R15
      253 CAPTURE                          VAL R14
      254 CAPTURE                          VAL R26
      255 CAPTURE                          VAL R24
      256 CAPTURE                          VAL R20
      257 CAPTURE                          VAL R19
      258 CAPTURE                          VAL R1
      259 CAPTURE                          VAL R23
      260 CAPTURE                          VAL R30
      261 CAPTURE                          VAL R2
      262 CAPTURE                          VAL R18
      263 CAPTURE                          VAL R36
      264 DUPCLOSURE                       R45 K56 [PROTO_14]
      265 CAPTURE                          VAL R37
      266 CAPTURE                          VAL R4
      267 CAPTURE                          VAL R6
      268 DUPCLOSURE                       R46 K57 [PROTO_16]
      269 CAPTURE                          VAL R12
      270 CAPTURE                          VAL R44
      271 CAPTURE                          VAL R4
      272 CAPTURE                          VAL R37
      273 CAPTURE                          VAL R6
      274 SETTABLEKS                       R46 R34 K58 ["generateTextureAsync"]
      276 DUPCLOSURE                       R46 K59 [PROTO_17]
      277 CAPTURE                          VAL R28
      278 SETTABLEKS                       R46 R34 K60 ["cancelGenerationAsync"]
      280 DUPCLOSURE                       R46 K61 [PROTO_30]
      281 CAPTURE                          VAL R26
      282 CAPTURE                          VAL R39
      283 CAPTURE                          VAL R27
      284 CAPTURE                          VAL R3
      285 CAPTURE                          VAL R15
      286 CAPTURE                          VAL R14
      287 CAPTURE                          VAL R25
      288 CAPTURE                          VAL R35
      289 CAPTURE                          VAL R13
      290 CAPTURE                          VAL R17
      291 CAPTURE                          VAL R8
      292 CAPTURE                          VAL R21
      293 CAPTURE                          VAL R6
      294 CAPTURE                          VAL R31
      295 CAPTURE                          VAL R29
      296 CAPTURE                          VAL R38
      297 CAPTURE                          VAL R4
      298 CAPTURE                          VAL R18
      299 CAPTURE                          VAL R16
      300 CAPTURE                          VAL R43
      301 SETTABLEKS                       R46 R34 K62 ["insertTexturedModelAsync"]
      303 DUPCLOSURE                       R46 K63 [PROTO_32]
      304 CAPTURE                          VAL R6
      305 CAPTURE                          VAL R27
      306 CAPTURE                          VAL R8
      307 CAPTURE                          VAL R13
      308 CAPTURE                          VAL R4
      309 SETTABLEKS                       R46 R34 K64 ["revertInsertAsync"]
      311 DUPCLOSURE                       R46 K65 [PROTO_33]
      312 CAPTURE                          VAL R27
      313 SETTABLEKS                       R46 R34 K66 ["releaseRevertSnapshot"]
      315 DUPCLOSURE                       R46 K67 [PROTO_36]
      316 CAPTURE                          VAL R10
      317 CAPTURE                          VAL R3
      318 SETTABLEKS                       R46 R34 K68 ["captureSourceInstanceImageAsync"]
      320 RETURN                           R34 1
