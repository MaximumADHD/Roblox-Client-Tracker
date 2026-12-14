PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantGen3dMcpArgsParity"]
        3 JUMPIFNOT                        R0 ; [+3]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["FFlagAssistantMeshGenHintImage"]
        7 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantSegmentMeshTool"]
        3 JUMPIFNOT                        R1 ; [+2]
        4 LOADK                            R0 K1 [" To make an existing single-piece mesh functional, use {ToolNames.SegmentMesh} instead of regenerating."]
        5 JUMP                             ; [+1]
        6 LOADK                            R0 K2 [""]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K3 ["replaceTokens"]
       10 LOADK                            R3 K4 ["Generates a textured 3D mesh from a text prompt and inserts it as a Model. Best for organic, detailed, or realistic objects.\n\nSegmentation makes the mesh functional: each named MeshPart can be scripted independently (spin wheels, hinge a door, open a lid). A single-piece mesh only moves as a whole.\n\n## Segmentation\n- Object will move or be scripted (door, vehicle, chest, lever): segmentation=\"explicit\" with partNames for each moving piece plus the static rest, e.g. [\"frame\", \"door\", \"handle\"]. Max 8.\n- Decorative, no parts named: omit (auto).\n- User asks for one piece, or background props: \"none\".\nWhen unsure, prefer segmented.\n\n## After generation\nGet part paths with {ToolNames.GameTree}, then add behavior with {ToolNames.MultiEdit} or {ToolNames.ExecuteLuau}."]
       11 MOVE                             R4 R0
       12 LOADK                            R5 K5 ["\n\n## Use instead\n- {ToolNames.PrimitiveGen}: tunable dimensions, variations, structures, stylized or blocky objects.\n\nLong-running: use {ASYNC_ARG}=true; call {ToolNames.JobWait} only when you need the result."]
       13 CONCAT                           R2 R3 R5
       14 DUPTABLE                         R3 K7 [{"ASYNC_ARG"}]
       15 GETUPVAL                         R4 2
       16 GETTABLEKS                       R4 R4 K6 ["ASYNC_ARG"]
       18 SETTABLEKS                       R4 R3 K6 ["ASYNC_ARG"]
       20 CALL                             R1 2 -1
       21 RETURN                           R1 -1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+10]
        4 GETIMPORT                        R2 K1 [error]
        6 LOADK                            R3 K2 ["size.%* must be defined"]
        7 MOVE                             R5 R0
        8 NAMECALL                         R3 R3 K3 ["format"]
       10 CALL                             R3 2 1
       11 LOADN                            R4 0
       12 CALL                             R2 2 0
       13 FASTCALL1                        TONUMBER R1 ; [+3]
       14 MOVE                             R3 R1
       15 GETIMPORT                        R2 K5 [tonumber]
       17 CALL                             R2 1 1
       18 JUMPIFNOTEQKNIL                  R2 ; [+10]
       20 GETIMPORT                        R3 K1 [error]
       22 LOADK                            R4 K6 ["size.%* must be a number"]
       23 MOVE                             R6 R0
       24 NAMECALL                         R4 R4 K3 ["format"]
       26 CALL                             R4 2 1
       27 LOADN                            R5 0
       28 CALL                             R3 2 0
       29 LOADN                            R3 0
       30 JUMPIFNOTLE                      R2 R3 ; [+10]
       32 GETIMPORT                        R3 K1 [error]
       34 LOADK                            R4 K7 ["size.%* must be a positive number"]
       35 MOVE                             R6 R0
       36 NAMECALL                         R4 R4 K3 ["format"]
       38 CALL                             R4 2 1
       39 LOADN                            R5 0
       40 CALL                             R3 2 0
       41 RETURN                           R0 0

PROTO_3:
        0 FASTCALL1                        TYPEOF R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [typeof]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
        7 LOADB                            R2 0 +1
        8 LOADB                            R2 1
        9 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       11 LOADK                            R3 K3 ["Tool arguments must be a table"]
       12 GETIMPORT                        R1 K5 [assert]
       14 CALL                             R1 2 0
       15 GETTABLEKS                       R1 R0 K6 ["textPrompt"]
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K7 ["resolveImage"]
       20 GETTABLEKS                       R3 R0 K8 ["hintImage"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R0 K9 ["promptMode"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K10 ["PromptMode"]
       28 GETTABLEKS                       R4 R4 K11 ["Text"]
       30 JUMPIFNOTEQ                      R3 R4 ; [+3]
       32 LOADNIL                          R2
       33 JUMP                             ; [+8]
       34 GETUPVAL                         R4 1
       35 GETTABLEKS                       R4 R4 K10 ["PromptMode"]
       37 GETTABLEKS                       R4 R4 K12 ["Image"]
       39 JUMPIFNOTEQ                      R3 R4 ; [+2]
       41 LOADK                            R1 K13 [""]
       42 JUMPIFNOTEQKNIL                  R1 ; [+10]
       44 GETUPVAL                         R4 2
       45 GETTABLEKS                       R4 R4 K14 ["FFlagAssistantGen3dMcpArgsParity"]
       47 JUMPIFNOT                        R4 ; [+3]
       48 GETUPVAL                         R4 2
       49 GETTABLEKS                       R4 R4 K15 ["FFlagAssistantMeshGenHintImage"]
       51 JUMPIFNOT                        R4 ; [+1]
       52 LOADK                            R1 K13 [""]
       53 FASTCALL1                        TYPEOF R1 ; [+3]
       54 MOVE                             R7 R1
       55 GETIMPORT                        R6 K1 [typeof]
       57 CALL                             R6 1 1
       58 JUMPIFNOTEQKS                    R6 K16 ["string"] ; [+6]
       60 LOADB                            R5 1
       61 LENGTH                           R6 R1
       62 LOADN                            R7 0
       63 JUMPIFLT                         R7 R6 ; [+5]
       65 JUMPIFNOTEQKNIL                  R2 ; [+2]
       67 LOADB                            R5 0 +1
       68 LOADB                            R5 1
       69 FASTCALL2K                       ASSERT R5 K17 ; [+4]
       71 LOADK                            R6 K17 ["textPrompt must be a non-empty string, or hintImage must be provided"]
       72 GETIMPORT                        R4 K5 [assert]
       74 CALL                             R4 2 0
       75 GETTABLEKS                       R4 R0 K18 ["size"]
       77 LOADNIL                          R5
       78 JUMPIFEQKNIL                     R4 ; [+116]
       80 FASTCALL1                        TYPEOF R4 ; [+3]
       81 MOVE                             R9 R4
       82 GETIMPORT                        R8 K1 [typeof]
       84 CALL                             R8 1 1
       85 JUMPIFEQKS                       R8 K2 ["table"] ; [+2]
       87 LOADB                            R7 0 +1
       88 LOADB                            R7 1
       89 FASTCALL2K                       ASSERT R7 K19 ; [+4]
       91 LOADK                            R8 K19 ["size must be a table"]
       92 GETIMPORT                        R6 K5 [assert]
       94 CALL                             R6 2 0
       95 NEWCLOSURE                       R6 P0
       96 CAPTURE                          VAL R4
       97 GETTABLEKS                       R7 R4 K20 ["x"]
       99 JUMPIFNOTEQKNIL                  R7 ; [+6]
      101 GETIMPORT                        R8 K22 [error]
      103 LOADK                            R9 K23 ["size.x must be defined"]
      104 LOADN                            R10 0
      105 CALL                             R8 2 0
      106 FASTCALL1                        TONUMBER R7 ; [+3]
      107 MOVE                             R9 R7
      108 GETIMPORT                        R8 K25 [tonumber]
      110 CALL                             R8 1 1
      111 JUMPIFNOTEQKNIL                  R8 ; [+6]
      113 GETIMPORT                        R9 K22 [error]
      115 LOADK                            R10 K26 ["size.x must be a number"]
      116 LOADN                            R11 0
      117 CALL                             R9 2 0
      118 LOADN                            R9 0
      119 JUMPIFNOTLE                      R8 R9 ; [+6]
      121 GETIMPORT                        R9 K22 [error]
      123 LOADK                            R10 K27 ["size.x must be a positive number"]
      124 LOADN                            R11 0
      125 CALL                             R9 2 0
      126 GETTABLEKS                       R7 R4 K28 ["y"]
      128 JUMPIFNOTEQKNIL                  R7 ; [+6]
      130 GETIMPORT                        R8 K22 [error]
      132 LOADK                            R9 K29 ["size.y must be defined"]
      133 LOADN                            R10 0
      134 CALL                             R8 2 0
      135 FASTCALL1                        TONUMBER R7 ; [+3]
      136 MOVE                             R9 R7
      137 GETIMPORT                        R8 K25 [tonumber]
      139 CALL                             R8 1 1
      140 JUMPIFNOTEQKNIL                  R8 ; [+6]
      142 GETIMPORT                        R9 K22 [error]
      144 LOADK                            R10 K30 ["size.y must be a number"]
      145 LOADN                            R11 0
      146 CALL                             R9 2 0
      147 LOADN                            R9 0
      148 JUMPIFNOTLE                      R8 R9 ; [+6]
      150 GETIMPORT                        R9 K22 [error]
      152 LOADK                            R10 K31 ["size.y must be a positive number"]
      153 LOADN                            R11 0
      154 CALL                             R9 2 0
      155 GETTABLEKS                       R7 R4 K32 ["z"]
      157 JUMPIFNOTEQKNIL                  R7 ; [+6]
      159 GETIMPORT                        R8 K22 [error]
      161 LOADK                            R9 K33 ["size.z must be defined"]
      162 LOADN                            R10 0
      163 CALL                             R8 2 0
      164 FASTCALL1                        TONUMBER R7 ; [+3]
      165 MOVE                             R9 R7
      166 GETIMPORT                        R8 K25 [tonumber]
      168 CALL                             R8 1 1
      169 JUMPIFNOTEQKNIL                  R8 ; [+6]
      171 GETIMPORT                        R9 K22 [error]
      173 LOADK                            R10 K34 ["size.z must be a number"]
      174 LOADN                            R11 0
      175 CALL                             R9 2 0
      176 LOADN                            R9 0
      177 JUMPIFNOTLE                      R8 R9 ; [+6]
      179 GETIMPORT                        R9 K22 [error]
      181 LOADK                            R10 K35 ["size.z must be a positive number"]
      182 LOADN                            R11 0
      183 CALL                             R9 2 0
      184 GETTABLEKS                       R8 R4 K20 ["x"]
      186 GETTABLEKS                       R9 R4 K28 ["y"]
      188 GETTABLEKS                       R10 R4 K32 ["z"]
      190 FASTCALL                         VECTOR ; [+2]
      191 GETIMPORT                        R7 K38 [Vector3.new]
      193 CALL                             R7 3 1
      194 MOVE                             R5 R7
      195 GETTABLEKS                       R6 R0 K39 ["maxTriangles"]
      197 JUMPIFEQKNIL                     R6 ; [+32]
      199 FASTCALL1                        TYPEOF R6 ; [+3]
      200 MOVE                             R10 R6
      201 GETIMPORT                        R9 K1 [typeof]
      203 CALL                             R9 1 1
      204 JUMPIFEQKS                       R9 K40 ["number"] ; [+2]
      206 LOADB                            R8 0 +1
      207 LOADB                            R8 1
      208 FASTCALL2K                       ASSERT R8 K41 ; [+4]
      210 LOADK                            R9 K41 ["maxTriangles must be a number"]
      211 GETIMPORT                        R7 K5 [assert]
      213 CALL                             R7 2 0
      214 GETUPVAL                         R7 3
      215 JUMPIFLT                         R6 R7 ; [+4]
      217 GETUPVAL                         R7 4
      218 JUMPIFNOTLT                      R7 R6 ; [+11]
      220 GETIMPORT                        R7 K22 [error]
      222 LOADK                            R8 K42 ["maxTriangles must be between %* and %* (inclusive)"]
      223 GETUPVAL                         R10 3
      224 GETUPVAL                         R11 4
      225 NAMECALL                         R8 R8 K43 ["format"]
      227 CALL                             R8 3 1
      228 LOADN                            R9 0
      229 CALL                             R7 2 0
      230 LOADNIL                          R7
      231 LOADNIL                          R8
      232 GETTABLEKS                       R9 R0 K44 ["segmentationMode"]
      234 JUMPIFEQKNIL                     R9 ; [+30]
      236 LOADB                            R10 1
      237 GETTABLEKS                       R11 R0 K44 ["segmentationMode"]
      239 GETUPVAL                         R12 1
      240 GETTABLEKS                       R12 R12 K45 ["SegmentationMode"]
      242 GETTABLEKS                       R12 R12 K46 ["Functional"]
      244 JUMPIFEQ                         R11 R12 ; [+12]
      246 GETTABLEKS                       R11 R0 K44 ["segmentationMode"]
      248 GETUPVAL                         R12 1
      249 GETTABLEKS                       R12 R12 K45 ["SegmentationMode"]
      251 GETTABLEKS                       R12 R12 K47 ["Material"]
      253 JUMPIFEQ                         R11 R12 ; [+2]
      255 LOADB                            R10 0 +1
      256 LOADB                            R10 1
      257 FASTCALL2K                       ASSERT R10 K48 ; [+4]
      259 LOADK                            R11 K48 ["segmentationMode must be 'functional' or 'material'"]
      260 GETIMPORT                        R9 K5 [assert]
      262 CALL                             R9 2 0
      263 GETTABLEKS                       R8 R0 K44 ["segmentationMode"]
      265 GETUPVAL                         R9 2
      266 GETTABLEKS                       R9 R9 K49 ["FFlagAssistantGen3dAutoSegmentation"]
      268 JUMPIFNOT                        R9 ; [+54]
      269 GETTABLEKS                       R9 R0 K50 ["segmentation"]
      271 JUMPIF                           R9 ; [+8]
      272 GETUPVAL                         R9 5
      273 GETTABLEKS                       R9 R9 K51 ["inferUISegmentation"]
      275 GETTABLEKS                       R10 R0 K52 ["suggestSegmentation"]
      277 GETTABLEKS                       R11 R0 K53 ["partNames"]
      279 CALL                             R9 2 1
      280 GETUPVAL                         R10 2
      281 GETTABLEKS                       R10 R10 K14 ["FFlagAssistantGen3dMcpArgsParity"]
      283 JUMPIFNOT                        R10 ; [+3]
      284 GETUPVAL                         R10 2
      285 GETTABLEKS                       R10 R10 K15 ["FFlagAssistantMeshGenHintImage"]
      287 JUMPIFNOT                        R10 ; [+24]
      288 JUMPIFNOTEQKS                    R1 K13 [""] ; [+23]
      290 GETUPVAL                         R10 1
      291 GETTABLEKS                       R10 R10 K54 ["SegmentationArg"]
      293 GETTABLEKS                       R10 R10 K55 ["Auto"]
      295 JUMPIFEQ                         R9 R10 ; [+11]
      297 JUMPIFNOTEQKNIL                  R9 ; [+14]
      299 GETUPVAL                         R10 5
      300 GETTABLEKS                       R10 R10 K56 ["parsePartNames"]
      302 GETTABLEKS                       R11 R0 K53 ["partNames"]
      304 CALL                             R10 1 1
      305 JUMPIFNOTEQKNIL                  R10 ; [+6]
      307 GETUPVAL                         R10 1
      308 GETTABLEKS                       R10 R10 K54 ["SegmentationArg"]
      310 GETTABLEKS                       R9 R10 K57 ["None"]
      312 GETUPVAL                         R10 5
      313 GETTABLEKS                       R10 R10 K58 ["resolveSegmentationAsync"]
      315 MOVE                             R11 R9
      316 GETTABLEKS                       R12 R0 K53 ["partNames"]
      318 MOVE                             R13 R1
      319 MOVE                             R14 R8
      320 CALL                             R10 4 1
      321 MOVE                             R7 R10
      322 JUMP                             ; [+7]
      323 GETUPVAL                         R9 5
      324 GETTABLEKS                       R9 R9 K56 ["parsePartNames"]
      326 GETTABLEKS                       R10 R0 K53 ["partNames"]
      328 CALL                             R9 1 1
      329 MOVE                             R7 R9
      330 GETUPVAL                         R9 0
      331 GETTABLEKS                       R9 R9 K7 ["resolveImage"]
      333 GETTABLEKS                       R10 R0 K8 ["hintImage"]
      335 CALL                             R9 1 1
      336 LOADNIL                          R10
      337 GETUPVAL                         R11 2
      338 GETTABLEKS                       R11 R11 K59 ["FFlagAssistantMeshGenRemoveAdminOptions"]
      340 JUMPIF                           R11 ; [+12]
      341 DUPTABLE                         R11 K66 [{["generateImage"] = "true", ["multiMeshGenInferenceServiceOverride"], ["imageGenModelOverride"], ["multiTextureImageInput"] = "true", ["enableMeshScaleFactorTensor"] = "true"}]
      342 GETUPVAL                         R12 2
      343 GETTABLEKS                       R12 R12 K67 ["FStringAssistantMeshGenInferenceServiceOverride"]
      345 SETTABLEKS                       R12 R11 K62 ["multiMeshGenInferenceServiceOverride"]
      347 GETUPVAL                         R12 2
      348 GETTABLEKS                       R12 R12 K68 ["FStringAssistantMeshGenImageGenModelOverride"]
      350 SETTABLEKS                       R12 R11 K63 ["imageGenModelOverride"]
      352 MOVE                             R10 R11
      353 GETTABLEKS                       R11 R0 K69 ["isManualRun"]
      355 JUMPIFEQKNIL                     R11 ; [+16]
      357 FASTCALL1                        TYPEOF R11 ; [+3]
      358 MOVE                             R15 R11
      359 GETIMPORT                        R14 K1 [typeof]
      361 CALL                             R14 1 1
      362 JUMPIFEQKS                       R14 K70 ["boolean"] ; [+2]
      364 LOADB                            R13 0 +1
      365 LOADB                            R13 1
      366 FASTCALL2K                       ASSERT R13 K71 ; [+4]
      368 LOADK                            R14 K71 ["isManualRun must be a boolean"]
      369 GETIMPORT                        R12 K5 [assert]
      371 CALL                             R12 2 0
      372 GETTABLEKS                       R12 R0 K72 ["selectedInstanceRef"]
      374 LOADNIL                          R13
      375 JUMPIFEQKNIL                     R12 ; [+34]
      377 FASTCALL1                        TYPEOF R12 ; [+3]
      378 MOVE                             R17 R12
      379 GETIMPORT                        R16 K1 [typeof]
      381 CALL                             R16 1 1
      382 JUMPIFEQKS                       R16 K2 ["table"] ; [+2]
      384 LOADB                            R15 0 +1
      385 LOADB                            R15 1
      386 FASTCALL2K                       ASSERT R15 K73 ; [+4]
      388 LOADK                            R16 K73 ["selectedInstanceRef must be a table"]
      389 GETIMPORT                        R14 K5 [assert]
      391 CALL                             R14 2 0
      392 GETTABLEKS                       R17 R12 K74 ["uniqueId"]
      394 FASTCALL1                        TYPEOF R17 ; [+2]
      395 GETIMPORT                        R16 K1 [typeof]
      397 CALL                             R16 1 1
      398 JUMPIFEQKS                       R16 K16 ["string"] ; [+2]
      400 LOADB                            R15 0 +1
      401 LOADB                            R15 1
      402 FASTCALL2K                       ASSERT R15 K75 ; [+4]
      404 LOADK                            R16 K75 ["selectedInstanceRef.uniqueId must be a string"]
      405 GETIMPORT                        R14 K5 [assert]
      407 CALL                             R14 2 0
      408 GETTABLEKS                       R13 R12 K74 ["uniqueId"]
      410 DUPTABLE                         R14 K78 [{"textPrompt", "size", "maxTriangles", "partNames", "segmentationMode", "adminOptions", "hintImage", "isManualRun", "selectedUniqueId"}]
      411 SETTABLEKS                       R1 R14 K6 ["textPrompt"]
      413 SETTABLEKS                       R5 R14 K18 ["size"]
      415 SETTABLEKS                       R6 R14 K39 ["maxTriangles"]
      417 SETTABLEKS                       R7 R14 K53 ["partNames"]
      419 SETTABLEKS                       R8 R14 K44 ["segmentationMode"]
      421 SETTABLEKS                       R10 R14 K76 ["adminOptions"]
      423 SETTABLEKS                       R9 R14 K8 ["hintImage"]
      425 SETTABLEKS                       R11 R14 K69 ["isManualRun"]
      427 SETTABLEKS                       R13 R14 K77 ["selectedUniqueId"]
      429 RETURN                           R14 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["generateAssets"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["InvokeAsync"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeSelectedBounds"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancelGeneration"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["publishAssets"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K4 [{"toolUseId", "generationId", "hasPredeterminedSize"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 GETUPVAL                         R4 3
        9 SETTABLEKS                       R4 R3 K2 ["generationId"]
       11 GETUPVAL                         R4 4
       12 SETTABLEKS                       R4 R3 K3 ["hasPredeterminedSize"]
       14 NAMECALL                         R0 R0 K5 ["InvokeAsync"]
       16 CALL                             R0 3 -1
       17 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeSelectedBounds"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancelGeneration"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["insertAssets"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["removeSelectedBounds"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"toolUseId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["toolUseId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["FFlagAssistantMcpImageGenShortcut"]
        6 JUMPIFNOT                        R3 ; [+66]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["EngineFeatureAssistantGen3dImagePreview"]
       10 JUMPIFNOT                        R3 ; [+62]
       11 GETTABLEKS                       R3 R2 K2 ["hintImage"]
       13 JUMPIFNOTEQKNIL                  R3 ; [+59]
       15 GETTABLEKS                       R4 R2 K3 ["textPrompt"]
       17 FASTCALL1                        TYPEOF R4 ; [+2]
       18 GETIMPORT                        R3 K5 [typeof]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K6 ["string"] ; [+51]
       23 GETTABLEKS                       R4 R2 K3 ["textPrompt"]
       25 LENGTH                           R3 R4
       26 LOADN                            R4 0
       27 JUMPIFNOTLT                      R4 R3 ; [+45]
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K7 ["FFlagAssistantMeshGenImageGenPromptTemplateEnabled"]
       32 JUMPIFNOT                        R4 ; [+12]
       33 GETUPVAL                         R3 2
       34 GETTABLEKS                       R3 R3 K8 ["PromptTemplate"]
       36 GETTABLEKS                       R3 R3 K9 ["apply"]
       38 GETUPVAL                         R4 1
       39 GETTABLEKS                       R4 R4 K10 ["FStringAssistantMeshGenImageGenPromptTemplate"]
       41 GETTABLEKS                       R5 R2 K3 ["textPrompt"]
       43 CALL                             R3 2 1
       44 JUMP                             ; [+2]
       45 GETTABLEKS                       R3 R2 K3 ["textPrompt"]
       47 GETUPVAL                         R4 3
       48 GETTABLEKS                       R4 R4 K11 ["generateAsync"]
       50 DUPTABLE                         R5 K13 [{"textPrompt", "model"}]
       51 SETTABLEKS                       R3 R5 K3 ["textPrompt"]
       53 GETUPVAL                         R6 1
       54 GETTABLEKS                       R6 R6 K14 ["FStringAssistantMeshGenImageGenModelOverride"]
       56 SETTABLEKS                       R6 R5 K12 ["model"]
       58 CALL                             R4 1 1
       59 GETTABLEKS                       R5 R4 K15 ["imageContent"]
       61 JUMPIFNOT                        R5 ; [+5]
       62 GETTABLEKS                       R5 R4 K15 ["imageContent"]
       64 SETTABLEKS                       R5 R2 K2 ["hintImage"]
       66 JUMP                             ; [+6]
       67 GETIMPORT                        R5 K17 [warn]
       69 LOADK                            R6 K18 ["[MeshGen] Single-image generation failed, continuing text-only:"]
       70 GETTABLEKS                       R7 R4 K19 ["errorMessage"]
       72 CALL                             R5 2 0
       73 GETUPVAL                         R3 4
       74 GETTABLEKS                       R3 R3 K20 ["EventLogger"]
       76 GETTABLEKS                       R3 R3 K21 ["logMeshGenActivated"]
       78 CALL                             R3 0 0
       79 LOADB                            R4 1
       80 GETTABLEKS                       R5 R0 K22 ["targetId"]
       82 JUMPIFEQKNIL                     R5 ; [+11]
       84 GETTABLEKS                       R6 R0 K22 ["targetId"]
       86 FASTCALL1                        TYPEOF R6 ; [+2]
       87 GETIMPORT                        R5 K5 [typeof]
       89 CALL                             R5 1 1
       90 JUMPIFEQKS                       R5 K6 ["string"] ; [+2]
       92 LOADB                            R4 0 +1
       93 LOADB                            R4 1
       94 FASTCALL2K                       ASSERT R4 K23 ; [+4]
       96 LOADK                            R5 K23 ["targetId must be a string"]
       97 GETIMPORT                        R3 K25 [assert]
       99 CALL                             R3 2 0
      100 GETTABLEKS                       R3 R0 K22 ["targetId"]
      102 JUMPIF                           R3 ; [+5]
      103 GETUPVAL                         R3 5
      104 GETTABLEKS                       R3 R3 K26 ["resolveTargetAsync"]
      106 GETUPVAL                         R4 6
      107 CALL                             R3 1 1
      108 GETTABLEKS                       R4 R2 K3 ["textPrompt"]
      110 DUPTABLE                         R5 K33 [{"toolUseId", "textPrompt", "size", "maxTriangles", "partNames", "adminOptions", "hintImage", "selectedUniqueId"}]
      111 SETTABLEKS                       R1 R5 K27 ["toolUseId"]
      113 SETTABLEKS                       R4 R5 K3 ["textPrompt"]
      115 GETTABLEKS                       R6 R2 K28 ["size"]
      117 SETTABLEKS                       R6 R5 K28 ["size"]
      119 GETTABLEKS                       R6 R2 K29 ["maxTriangles"]
      121 SETTABLEKS                       R6 R5 K29 ["maxTriangles"]
      123 GETTABLEKS                       R6 R2 K30 ["partNames"]
      125 SETTABLEKS                       R6 R5 K30 ["partNames"]
      127 GETUPVAL                         R7 1
      128 GETTABLEKS                       R7 R7 K34 ["FFlagAssistantMeshGenRemoveAdminOptions"]
      130 JUMPIFNOT                        R7 ; [+2]
      131 LOADNIL                          R6
      132 JUMP                             ; [+2]
      133 GETTABLEKS                       R6 R2 K31 ["adminOptions"]
      135 SETTABLEKS                       R6 R5 K31 ["adminOptions"]
      137 GETTABLEKS                       R6 R2 K2 ["hintImage"]
      139 SETTABLEKS                       R6 R5 K2 ["hintImage"]
      141 GETTABLEKS                       R6 R2 K32 ["selectedUniqueId"]
      143 SETTABLEKS                       R6 R5 K32 ["selectedUniqueId"]
      145 NEWCLOSURE                       R7 P0
      146 CAPTURE                          UPVAL U7
      147 CAPTURE                          VAL R3
      148 CAPTURE                          VAL R5
      149 FASTPCALL                        pcall 1 ; [+2]
      150 GETIMPORT                        R6 K36 [pcall]
      152 CALL                             R6 1 2
      153 JUMPIF                           R6 ; [+27]
      154 NEWCLOSURE                       R9 P1
      155 CAPTURE                          UPVAL U7
      156 CAPTURE                          VAL R3
      157 CAPTURE                          VAL R1
      158 FASTPCALL                        pcall 1 ; [+2]
      159 GETIMPORT                        R8 K36 [pcall]
      161 CALL                             R8 1 0
      162 NEWCLOSURE                       R9 P2
      163 CAPTURE                          UPVAL U7
      164 CAPTURE                          VAL R3
      165 CAPTURE                          VAL R1
      166 FASTPCALL                        pcall 1 ; [+2]
      167 GETIMPORT                        R8 K36 [pcall]
      169 CALL                             R8 1 0
      170 GETIMPORT                        R8 K38 [error]
      172 LOADK                            R10 K39 ["Mesh generation failed with error: "]
      173 FASTCALL1                        TOSTRING R7 ; [+3]
      174 MOVE                             R12 R7
      175 GETIMPORT                        R11 K41 [tostring]
      177 CALL                             R11 1 1
      178 CONCAT                           R9 R10 R11
      179 LOADN                            R10 0
      180 CALL                             R8 2 0
      181 JUMPIFNOT                        R6 ; [+3]
      182 GETTABLEKS                       R8 R7 K42 ["generationId"]
      184 JUMP                             ; [+1]
      185 LOADNIL                          R8
      186 LOADB                            R9 1
      187 GETTABLEKS                       R10 R2 K28 ["size"]
      189 JUMPIFNOTEQKNIL                  R10 ; [+14]
      191 LOADB                            R9 0
      192 GETTABLEKS                       R10 R2 K32 ["selectedUniqueId"]
      194 JUMPIFEQKNIL                     R10 ; [+9]
      196 GETTABLEKS                       R11 R2 K32 ["selectedUniqueId"]
      198 LENGTH                           R10 R11
      199 LOADN                            R11 0
      200 JUMPIFLT                         R11 R10 ; [+2]
      202 LOADB                            R9 0 +1
      203 LOADB                            R9 1
      204 GETTABLEKS                       R10 R2 K43 ["isManualRun"]
      206 JUMPIFNOT                        R10 ; [+15]
      207 DUPTABLE                         R10 K47 [{"tag", "generationId", "generationName", "hasPredeterminedSize"}]
      208 GETUPVAL                         R11 8
      209 GETTABLEKS                       R11 R11 K48 ["getLinkTag"]
      211 MOVE                             R12 R1
      212 CALL                             R11 1 1
      213 SETTABLEKS                       R11 R10 K44 ["tag"]
      215 SETTABLEKS                       R8 R10 K42 ["generationId"]
      217 SETTABLEKS                       R4 R10 K45 ["generationName"]
      219 SETTABLEKS                       R9 R10 K46 ["hasPredeterminedSize"]
      221 RETURN                           R10 1
      222 NEWCLOSURE                       R11 P3
      223 CAPTURE                          UPVAL U7
      224 CAPTURE                          VAL R3
      225 CAPTURE                          VAL R1
      226 CAPTURE                          VAL R8
      227 CAPTURE                          VAL R9
      228 FASTPCALL                        pcall 1 ; [+2]
      229 GETIMPORT                        R10 K36 [pcall]
      231 CALL                             R10 1 2
      232 JUMPIF                           R10 ; [+27]
      233 NEWCLOSURE                       R13 P4
      234 CAPTURE                          UPVAL U7
      235 CAPTURE                          VAL R3
      236 CAPTURE                          VAL R1
      237 FASTPCALL                        pcall 1 ; [+2]
      238 GETIMPORT                        R12 K36 [pcall]
      240 CALL                             R12 1 0
      241 NEWCLOSURE                       R13 P5
      242 CAPTURE                          UPVAL U7
      243 CAPTURE                          VAL R3
      244 CAPTURE                          VAL R1
      245 FASTPCALL                        pcall 1 ; [+2]
      246 GETIMPORT                        R12 K36 [pcall]
      248 CALL                             R12 1 0
      249 GETIMPORT                        R12 K38 [error]
      251 LOADK                            R14 K49 ["Failed to publish assets with error: "]
      252 FASTCALL1                        TOSTRING R11 ; [+3]
      253 MOVE                             R16 R11
      254 GETIMPORT                        R15 K41 [tostring]
      256 CALL                             R15 1 1
      257 CONCAT                           R13 R14 R15
      258 LOADN                            R14 0
      259 CALL                             R12 2 0
      260 NEWCLOSURE                       R13 P6
      261 CAPTURE                          UPVAL U7
      262 CAPTURE                          VAL R3
      263 CAPTURE                          VAL R1
      264 FASTPCALL                        pcall 1 ; [+2]
      265 GETIMPORT                        R12 K36 [pcall]
      267 CALL                             R12 1 2
      268 JUMPIF                           R12 ; [+19]
      269 NEWCLOSURE                       R15 P7
      270 CAPTURE                          UPVAL U7
      271 CAPTURE                          VAL R3
      272 CAPTURE                          VAL R1
      273 FASTPCALL                        pcall 1 ; [+2]
      274 GETIMPORT                        R14 K36 [pcall]
      276 CALL                             R14 1 0
      277 GETIMPORT                        R14 K38 [error]
      279 LOADK                            R16 K50 ["Failed to insert assets with error: "]
      280 FASTCALL1                        TOSTRING R13 ; [+3]
      281 MOVE                             R18 R13
      282 GETIMPORT                        R17 K41 [tostring]
      284 CALL                             R17 1 1
      285 CONCAT                           R15 R16 R17
      286 LOADN                            R16 0
      287 CALL                             R14 2 0
      288 DUPTABLE                         R14 K52 [{"tag", "generationId", "generationName", "publishedAssetId"}]
      289 GETUPVAL                         R15 8
      290 GETTABLEKS                       R15 R15 K48 ["getLinkTag"]
      292 MOVE                             R16 R1
      293 CALL                             R15 1 1
      294 SETTABLEKS                       R15 R14 K44 ["tag"]
      296 SETTABLEKS                       R8 R14 K42 ["generationId"]
      298 SETTABLEKS                       R4 R14 K45 ["generationName"]
      300 GETTABLEKS                       R15 R11 K53 ["assetId"]
      302 SETTABLEKS                       R15 R14 K51 ["publishedAssetId"]
      304 RETURN                           R14 1

PROTO_13:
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
       19 LOADK                            R6 K5 ["MeshGenTool requires toolUseId"]
       20 GETIMPORT                        R4 K7 [assert]
       22 CALL                             R4 2 0
       23 GETUPVAL                         R4 0
       24 GETTABLEKS                       R4 R4 K8 ["runWithProgressLoop"]
       26 GETTABLEKS                       R5 R2 K9 ["sendProgress"]
       28 GETUPVAL                         R6 1
       29 MOVE                             R7 R0
       30 MOVE                             R8 R3
       31 CALL                             R4 4 1
       32 GETTABLEKS                       R6 R0 K10 ["isManualRun"]
       34 JUMPIFNOT                        R6 ; [+2]
       35 LOADK                            R5 K11 ["Mesh generated successfully"]
       36 JUMP                             ; [+13]
       37 GETUPVAL                         R5 0
       38 GETTABLEKS                       R5 R5 K12 ["toString"]
       40 DUPTABLE                         R6 K15 [{"tag", "generationName"}]
       41 GETTABLEKS                       R7 R4 K13 ["tag"]
       43 SETTABLEKS                       R7 R6 K13 ["tag"]
       45 GETTABLEKS                       R7 R4 K14 ["generationName"]
       47 SETTABLEKS                       R7 R6 K14 ["generationName"]
       49 CALL                             R5 1 1
       50 GETUPVAL                         R6 2
       51 CALL                             R6 0 1
       52 MOVE                             R8 R5
       53 NAMECALL                         R6 R6 K16 ["addText"]
       55 CALL                             R6 2 1
       56 DUPTABLE                         R8 K20 [{"tag", "generationId", "generationName", "hasPredeterminedSize", "publishedAssetId"}]
       57 GETTABLEKS                       R9 R4 K13 ["tag"]
       59 SETTABLEKS                       R9 R8 K13 ["tag"]
       61 GETTABLEKS                       R9 R4 K17 ["generationId"]
       63 SETTABLEKS                       R9 R8 K17 ["generationId"]
       65 GETTABLEKS                       R9 R4 K14 ["generationName"]
       67 SETTABLEKS                       R9 R8 K14 ["generationName"]
       69 GETTABLEKS                       R9 R4 K18 ["hasPredeterminedSize"]
       71 SETTABLEKS                       R9 R8 K18 ["hasPredeterminedSize"]
       73 GETTABLEKS                       R9 R4 K19 ["publishedAssetId"]
       75 SETTABLEKS                       R9 R8 K19 ["publishedAssetId"]
       77 NAMECALL                         R6 R6 K21 ["setStructuredContent"]
       79 CALL                             R6 2 1
       80 NAMECALL                         R6 R6 K22 ["build"]
       82 CALL                             R6 1 -1
       83 RETURN                           R6 -1

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["parseSlashCommandArgs"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 DUPTABLE                         R2 K2 [{"maxTriangles"}]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K3 ["getOptionalNumber"]
        9 GETTABLEKS                       R4 R1 K1 ["maxTriangles"]
       11 CALL                             R3 1 1
       12 SETTABLEKS                       R3 R2 K1 ["maxTriangles"]
       14 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["resolveTargetAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 SETUPVAL                         R0 2
        6 GETUPVAL                         R1 3
        7 GETTABLEKS                       R1 R1 K1 ["createViewportBoundingBox"]
        9 MOVE                             R3 R0
       10 NAMECALL                         R1 R1 K2 ["InvokeAsync"]
       12 CALL                             R1 2 -1
       13 RETURN                           R1 -1

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["destroyViewportBoundingBox"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"uniqueId"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["uniqueId"]
        8 NAMECALL                         R0 R0 K3 ["InvokeAsync"]
       10 CALL                             R0 3 0
       11 RETURN                           R0 0

PROTO_17:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_18:
        0 LOADNIL                          R1
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R2 K1 [pcall]
        9 CALL                             R2 1 2
       10 JUMPIFNOT                        R2 ; [+29]
       11 JUMPIFNOT                        R3 ; [+28]
       12 DUPTABLE                         R4 K7 [{["uniqueId"], ["name"], ["className"], ["isValid"] = }]
       13 GETTABLEKS                       R5 R3 K2 ["uniqueId"]
       15 SETTABLEKS                       R5 R4 K2 ["uniqueId"]
       17 GETTABLEKS                       R5 R3 K3 ["name"]
       19 SETTABLEKS                       R5 R4 K3 ["name"]
       21 GETTABLEKS                       R5 R3 K4 ["className"]
       23 SETTABLEKS                       R5 R4 K4 ["className"]
       25 MOVE                             R1 R4
       26 DUPTABLE                         R4 K8 [{"uniqueId", "name", "className"}]
       27 GETTABLEKS                       R5 R3 K2 ["uniqueId"]
       29 SETTABLEKS                       R5 R4 K2 ["uniqueId"]
       31 GETTABLEKS                       R5 R3 K3 ["name"]
       33 SETTABLEKS                       R5 R4 K3 ["name"]
       35 GETTABLEKS                       R5 R3 K4 ["className"]
       37 SETTABLEKS                       R5 R4 K4 ["className"]
       39 SETUPVAL                         R4 4
       40 GETUPVAL                         R5 5
       41 JUMPIFNOT                        R5 ; [+8]
       42 GETUPVAL                         R6 5
       43 LENGTH                           R5 R6
       44 LOADN                            R6 0
       45 JUMPIFNOTLT                      R6 R5 ; [+4]
       47 GETUPVAL                         R5 5
       48 GETTABLEN                        R4 R5 1
       49 JUMP                             ; [+1]
       50 LOADNIL                          R4
       51 JUMPIFNOT                        R4 ; [+4]
       52 GETUPVAL                         R5 6
       53 GETTABLEKS                       R5 R5 K9 ["Image"]
       55 JUMP                             ; [+3]
       56 GETUPVAL                         R5 6
       57 GETTABLEKS                       R5 R5 K10 ["Text"]
       59 GETUPVAL                         R7 7
       60 GETUPVAL                         R8 8
       61 GETTABLEKS                       R8 R8 K11 ["parseSlashCommandArgs"]
       63 MOVE                             R9 R7
       64 CALL                             R8 1 1
       65 DUPTABLE                         R6 K13 [{"maxTriangles"}]
       66 GETUPVAL                         R9 8
       67 GETTABLEKS                       R9 R9 K14 ["getOptionalNumber"]
       69 GETTABLEKS                       R10 R8 K12 ["maxTriangles"]
       71 CALL                             R9 1 1
       72 SETTABLEKS                       R9 R6 K12 ["maxTriangles"]
       74 GETUPVAL                         R8 6
       75 GETTABLEKS                       R8 R8 K10 ["Text"]
       77 JUMPIFEQ                         R5 R8 ; [+2]
       79 LOADB                            R7 0 +1
       80 LOADB                            R7 1
       81 NEWTABLE                         R8 0 0
       83 DUPTABLE                         R11 K18 [{"name", "inputType", "initialValue", "options"}]
       84 GETUPVAL                         R12 9
       85 GETTABLEKS                       R12 R12 K19 ["PromptMode"]
       87 SETTABLEKS                       R12 R11 K3 ["name"]
       89 GETUPVAL                         R12 10
       90 GETTABLEKS                       R12 R12 K20 ["Option"]
       92 SETTABLEKS                       R12 R11 K15 ["inputType"]
       94 SETTABLEKS                       R5 R11 K16 ["initialValue"]
       96 NEWTABLE                         R12 0 2
       98 GETUPVAL                         R13 6
       99 GETTABLEKS                       R13 R13 K10 ["Text"]
      101 GETUPVAL                         R14 6
      102 GETTABLEKS                       R14 R14 K9 ["Image"]
      104 SETLIST                          R12 R13 2 [1]
      106 SETTABLEKS                       R12 R11 K17 ["options"]
      108 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      110 MOVE                             R10 R8
      111 GETIMPORT                        R9 K23 [table.insert]
      113 CALL                             R9 2 0
      114 DUPTABLE                         R11 K24 [{"name", "inputType", "initialValue"}]
      115 GETUPVAL                         R12 9
      116 GETTABLEKS                       R12 R12 K25 ["TextPrompt"]
      118 SETTABLEKS                       R12 R11 K3 ["name"]
      120 GETUPVAL                         R12 10
      121 GETTABLEKS                       R12 R12 K26 ["String"]
      123 SETTABLEKS                       R12 R11 K15 ["inputType"]
      125 JUMPIFNOT                        R7 ; [+2]
      126 GETUPVAL                         R12 7
      127 JUMP                             ; [+1]
      128 LOADNIL                          R12
      129 SETTABLEKS                       R12 R11 K16 ["initialValue"]
      131 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      133 MOVE                             R10 R8
      134 GETIMPORT                        R9 K23 [table.insert]
      136 CALL                             R9 2 0
      137 DUPTABLE                         R11 K24 [{"name", "inputType", "initialValue"}]
      138 GETUPVAL                         R12 9
      139 GETTABLEKS                       R12 R12 K27 ["HintImage"]
      141 SETTABLEKS                       R12 R11 K3 ["name"]
      143 GETUPVAL                         R12 10
      144 GETTABLEKS                       R12 R12 K9 ["Image"]
      146 SETTABLEKS                       R12 R11 K15 ["inputType"]
      148 JUMPIF                           R7 ; [+3]
      149 JUMPIFNOT                        R4 ; [+2]
      150 MOVE                             R12 R4
      151 JUMP                             ; [+1]
      152 LOADNIL                          R12
      153 SETTABLEKS                       R12 R11 K16 ["initialValue"]
      155 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      157 MOVE                             R10 R8
      158 GETIMPORT                        R9 K23 [table.insert]
      160 CALL                             R9 2 0
      161 DUPTABLE                         R11 K30 [{"name", "inputType", "initialValue", "min", "max"}]
      162 GETUPVAL                         R12 9
      163 GETTABLEKS                       R12 R12 K31 ["MaxTriangles"]
      165 SETTABLEKS                       R12 R11 K3 ["name"]
      167 GETUPVAL                         R12 10
      168 GETTABLEKS                       R12 R12 K32 ["Number"]
      170 SETTABLEKS                       R12 R11 K15 ["inputType"]
      172 GETTABLEKS                       R12 R6 K12 ["maxTriangles"]
      174 JUMPIF                           R12 ; [+14]
      175 GETUPVAL                         R13 11
      176 GETTABLEKS                       R13 R13 K33 ["getFFlagGen3dSharedMeshGenOps"]
      178 CALL                             R13 0 1
      179 JUMPIFNOT                        R13 ; [+6]
      180 GETUPVAL                         R12 11
      181 GETTABLEKS                       R12 R12 K34 ["MeshGenConstants"]
      183 GETTABLEKS                       R12 R12 K35 ["DEFAULT_MAX_TRIANGLES"]
      185 JUMP                             ; [+3]
      186 GETUPVAL                         R12 12
      187 GETTABLEKS                       R12 R12 K36 ["FIntAssistantMeshGenMaxTrianglesDefault"]
      189 SETTABLEKS                       R12 R11 K16 ["initialValue"]
      191 GETUPVAL                         R12 13
      192 SETTABLEKS                       R12 R11 K28 ["min"]
      194 GETUPVAL                         R12 14
      195 SETTABLEKS                       R12 R11 K29 ["max"]
      197 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      199 MOVE                             R10 R8
      200 GETIMPORT                        R9 K23 [table.insert]
      202 CALL                             R9 2 0
      203 DUPTABLE                         R11 K37 [{["name"], ["inputType"], ["initialValue"] = }]
      204 GETUPVAL                         R12 9
      205 GETTABLEKS                       R12 R12 K38 ["TextPartNames"]
      207 SETTABLEKS                       R12 R11 K3 ["name"]
      209 GETUPVAL                         R12 10
      210 GETTABLEKS                       R12 R12 K39 ["Array"]
      212 SETTABLEKS                       R12 R11 K15 ["inputType"]
      214 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      216 MOVE                             R10 R8
      217 GETIMPORT                        R9 K23 [table.insert]
      219 CALL                             R9 2 0
      220 DUPTABLE                         R11 K37 [{["name"], ["inputType"], ["initialValue"] = }]
      221 GETUPVAL                         R12 9
      222 GETTABLEKS                       R12 R12 K40 ["ImagePartNames"]
      224 SETTABLEKS                       R12 R11 K3 ["name"]
      226 GETUPVAL                         R12 10
      227 GETTABLEKS                       R12 R12 K39 ["Array"]
      229 SETTABLEKS                       R12 R11 K15 ["inputType"]
      231 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      233 MOVE                             R10 R8
      234 GETIMPORT                        R9 K23 [table.insert]
      236 CALL                             R9 2 0
      237 DUPTABLE                         R11 K42 [{["name"], ["inputType"], ["initialValue"] = True}]
      238 GETUPVAL                         R12 9
      239 GETTABLEKS                       R12 R12 K43 ["SuggestSegmentation"]
      241 SETTABLEKS                       R12 R11 K3 ["name"]
      243 GETUPVAL                         R12 10
      244 GETTABLEKS                       R12 R12 K44 ["Boolean"]
      246 SETTABLEKS                       R12 R11 K15 ["inputType"]
      248 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      250 MOVE                             R10 R8
      251 GETIMPORT                        R9 K23 [table.insert]
      253 CALL                             R9 2 0
      254 GETUPVAL                         R9 12
      255 GETTABLEKS                       R9 R9 K45 ["FFlagAssistantMeshGenSharedPlacement"]
      257 JUMPIF                           R9 ; [+19]
      258 DUPTABLE                         R11 K24 [{"name", "inputType", "initialValue"}]
      259 GETUPVAL                         R12 9
      260 GETTABLEKS                       R12 R12 K46 ["SelectedInstanceRef"]
      262 SETTABLEKS                       R12 R11 K3 ["name"]
      264 GETUPVAL                         R12 10
      265 GETTABLEKS                       R12 R12 K47 ["Instance"]
      267 SETTABLEKS                       R12 R11 K15 ["inputType"]
      269 SETTABLEKS                       R1 R11 K16 ["initialValue"]
      271 FASTCALL2                        TABLE_INSERT R8 R11 ; [+4]
      273 MOVE                             R10 R8
      274 GETIMPORT                        R9 K23 [table.insert]
      276 CALL                             R9 2 0
      277 NEWTABLE                         R9 0 0
      279 MOVE                             R11 R9
      280 GETUPVAL                         R12 15
      281 DUPTABLE                         R13 K52 [{"kind", "field", "cases", "default"}]
      282 GETUPVAL                         R14 16
      283 GETTABLEKS                       R14 R14 K53 ["Branch"]
      285 SETTABLEKS                       R14 R13 K48 ["kind"]
      287 GETUPVAL                         R14 9
      288 GETTABLEKS                       R14 R14 K19 ["PromptMode"]
      290 SETTABLEKS                       R14 R13 K49 ["field"]
      292 NEWTABLE                         R14 2 0
      294 GETUPVAL                         R15 6
      295 GETTABLEKS                       R15 R15 K10 ["Text"]
      297 GETUPVAL                         R16 15
      298 DUPTABLE                         R17 K54 [{"kind", "field"}]
      299 GETUPVAL                         R18 16
      300 GETTABLEKS                       R18 R18 K55 ["NonEmpty"]
      302 SETTABLEKS                       R18 R17 K48 ["kind"]
      304 GETUPVAL                         R18 9
      305 GETTABLEKS                       R18 R18 K25 ["TextPrompt"]
      307 SETTABLEKS                       R18 R17 K49 ["field"]
      309 CALL                             R16 1 1
      310 SETTABLE                         R16 R14 R15
      311 GETUPVAL                         R15 6
      312 GETTABLEKS                       R15 R15 K9 ["Image"]
      314 GETUPVAL                         R16 15
      315 DUPTABLE                         R17 K54 [{"kind", "field"}]
      316 GETUPVAL                         R18 16
      317 GETTABLEKS                       R18 R18 K55 ["NonEmpty"]
      319 SETTABLEKS                       R18 R17 K48 ["kind"]
      321 GETUPVAL                         R18 9
      322 GETTABLEKS                       R18 R18 K27 ["HintImage"]
      324 SETTABLEKS                       R18 R17 K49 ["field"]
      326 CALL                             R16 1 1
      327 SETTABLE                         R16 R14 R15
      328 SETTABLEKS                       R14 R13 K50 ["cases"]
      330 GETUPVAL                         R14 15
      331 DUPTABLE                         R15 K57 [{"kind", "rules"}]
      332 GETUPVAL                         R16 16
      333 GETTABLEKS                       R16 R16 K58 ["Any"]
      335 SETTABLEKS                       R16 R15 K48 ["kind"]
      337 NEWTABLE                         R16 0 2
      339 GETUPVAL                         R17 15
      340 DUPTABLE                         R18 K54 [{"kind", "field"}]
      341 GETUPVAL                         R19 16
      342 GETTABLEKS                       R19 R19 K55 ["NonEmpty"]
      344 SETTABLEKS                       R19 R18 K48 ["kind"]
      346 GETUPVAL                         R19 9
      347 GETTABLEKS                       R19 R19 K25 ["TextPrompt"]
      349 SETTABLEKS                       R19 R18 K49 ["field"]
      351 CALL                             R17 1 1
      352 GETUPVAL                         R18 15
      353 DUPTABLE                         R19 K54 [{"kind", "field"}]
      354 GETUPVAL                         R20 16
      355 GETTABLEKS                       R20 R20 K55 ["NonEmpty"]
      357 SETTABLEKS                       R20 R19 K48 ["kind"]
      359 GETUPVAL                         R20 9
      360 GETTABLEKS                       R20 R20 K27 ["HintImage"]
      362 SETTABLEKS                       R20 R19 K49 ["field"]
      364 CALL                             R18 1 -1
      365 SETLIST                          R16 R17 -1 [1]
      367 SETTABLEKS                       R16 R15 K56 ["rules"]
      369 CALL                             R14 1 1
      370 SETTABLEKS                       R14 R13 K51 ["default"]
      372 CALL                             R12 1 -1
      373 FASTCALL                         TABLE_INSERT ; [+2]
      374 GETIMPORT                        R10 K23 [table.insert]
      376 CALL                             R10 -1 0
      377 DUPTABLE                         R10 K62 [{"formId", "fields", "validation"}]
      378 GETUPVAL                         R11 17
      379 GETTABLEKS                       R11 R11 K59 ["formId"]
      381 SETTABLEKS                       R11 R10 K59 ["formId"]
      383 SETTABLEKS                       R8 R10 K60 ["fields"]
      385 GETUPVAL                         R11 15
      386 DUPTABLE                         R12 K57 [{"kind", "rules"}]
      387 GETUPVAL                         R13 16
      388 GETTABLEKS                       R13 R13 K63 ["All"]
      390 SETTABLEKS                       R13 R12 K48 ["kind"]
      392 SETTABLEKS                       R9 R12 K56 ["rules"]
      394 CALL                             R11 1 1
      395 SETTABLEKS                       R11 R10 K61 ["validation"]
      397 LOADNIL                          R11
      398 JUMPIFEQKNIL                     R1 ; [+12]
      400 GETTABLEKS                       R12 R1 K2 ["uniqueId"]
      402 GETUPVAL                         R13 2
      403 JUMPIF                           R13 ; [+3]
      404 GETUPVAL                         R13 18
      405 GETTABLEKS                       R13 R13 K64 ["FOCUSED"]
      407 NEWCLOSURE                       R11 P1
      408 CAPTURE                          UPVAL U3
      409 CAPTURE                          VAL R13
      410 CAPTURE                          VAL R12
      411 DUPTABLE                         R12 K66 [{"name", "arguments"}]
      412 GETUPVAL                         R13 19
      413 GETTABLEKS                       R13 R13 K67 ["AskInput"]
      415 SETTABLEKS                       R13 R12 K3 ["name"]
      417 SETTABLEKS                       R10 R12 K65 ["arguments"]
      419 MOVE                             R13 R11
      420 RETURN                           R12 2

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["readAskInputValues"]
        3 LENGTH                           R3 R0
        4 GETTABLE                         R2 R0 R3
        5 CALL                             R1 1 1
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["PromptMode"]
        9 GETTABLE                         R3 R1 R4
       10 GETUPVAL                         R4 2
       11 GETTABLEKS                       R4 R4 K2 ["Image"]
       13 JUMPIFEQ                         R3 R4 ; [+2]
       15 LOADB                            R2 0 +1
       16 LOADB                            R2 1
       17 JUMPIFNOT                        R2 ; [+5]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K3 ["ImagePartNames"]
       21 GETTABLE                         R3 R1 R4
       22 JUMP                             ; [+4]
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K4 ["TextPartNames"]
       26 GETTABLE                         R3 R1 R4
       27 GETUPVAL                         R4 3
       28 GETTABLEKS                       R4 R4 K5 ["resolveUri"]
       30 GETUPVAL                         R6 1
       31 GETTABLEKS                       R6 R6 K6 ["HintImage"]
       33 GETTABLE                         R5 R1 R6
       34 CALL                             R4 1 1
       35 DUPTABLE                         R5 K21 [{["async"] = True, ["textPrompt"], ["size"] = , ["maxTriangles"], ["partNames"], ["suggestSegmentation"], ["segmentationMode"] = , ["hintImage"], ["promptMode"], ["isManualRun"] = True, ["selectedInstanceRef"], ["targetId"]}]
       36 GETUPVAL                         R8 1
       37 GETTABLEKS                       R8 R8 K23 ["TextPrompt"]
       39 GETTABLE                         R7 R1 R8
       40 ORK                              R6 R7 K22 [""]
       41 SETTABLEKS                       R6 R5 K9 ["textPrompt"]
       43 GETUPVAL                         R7 1
       44 GETTABLEKS                       R7 R7 K24 ["MaxTriangles"]
       46 GETTABLE                         R6 R1 R7
       47 SETTABLEKS                       R6 R5 K12 ["maxTriangles"]
       49 SETTABLEKS                       R3 R5 K13 ["partNames"]
       51 GETUPVAL                         R7 1
       52 GETTABLEKS                       R7 R7 K25 ["SuggestSegmentation"]
       54 GETTABLE                         R6 R1 R7
       55 SETTABLEKS                       R6 R5 K14 ["suggestSegmentation"]
       57 SETTABLEKS                       R4 R5 K16 ["hintImage"]
       59 GETUPVAL                         R7 1
       60 GETTABLEKS                       R7 R7 K1 ["PromptMode"]
       62 GETTABLE                         R6 R1 R7
       63 SETTABLEKS                       R6 R5 K17 ["promptMode"]
       65 GETUPVAL                         R7 4
       66 GETTABLEKS                       R7 R7 K26 ["FFlagAssistantMeshGenSharedPlacement"]
       68 JUMPIFNOT                        R7 ; [+2]
       69 GETUPVAL                         R6 5
       70 JUMP                             ; [+4]
       71 GETUPVAL                         R7 1
       72 GETTABLEKS                       R7 R7 K27 ["SelectedInstanceRef"]
       74 GETTABLE                         R6 R1 R7
       75 SETTABLEKS                       R6 R5 K19 ["selectedInstanceRef"]
       77 GETUPVAL                         R6 6
       78 SETTABLEKS                       R6 R5 K20 ["targetId"]
       80 DUPTABLE                         R6 K30 [{"name", "arguments"}]
       81 GETUPVAL                         R7 7
       82 GETTABLEKS                       R7 R7 K31 ["MeshGen"]
       84 SETTABLEKS                       R7 R6 K28 ["name"]
       86 SETTABLEKS                       R5 R6 K29 ["arguments"]
       88 RETURN                           R6 1

PROTO_20:
        0 LOADNIL                          R2
        1 LOADNIL                          R3
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          REF R2
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          REF R3
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U4
       12 CAPTURE                          UPVAL U5
       13 CAPTURE                          UPVAL U6
       14 CAPTURE                          UPVAL U7
       15 CAPTURE                          UPVAL U8
       16 CAPTURE                          UPVAL U9
       17 CAPTURE                          UPVAL U10
       18 CAPTURE                          UPVAL U11
       19 CAPTURE                          UPVAL U12
       20 CAPTURE                          UPVAL U13
       21 CAPTURE                          UPVAL U14
       22 CAPTURE                          UPVAL U15
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          UPVAL U16
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          UPVAL U17
       28 CAPTURE                          UPVAL U8
       29 CAPTURE                          REF R3
       30 CAPTURE                          REF R2
       31 CAPTURE                          UPVAL U15
       32 NEWTABLE                         R6 0 2
       34 MOVE                             R7 R4
       35 MOVE                             R8 R5
       36 SETLIST                          R6 R7 2 [1]
       38 CLOSEUPVALS                      R2
       39 RETURN                           R6 1

PROTO_21:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["SlashCommandDescriptions"]
        2 LOADK                            R3 K1 ["MeshGen"]
        3 NAMECALL                         R0 R0 K2 ["getText"]
        5 CALL                             R0 3 -1
        6 RETURN                           R0 -1

PROTO_22:
        0 DUPTABLE                         R0 K2 [{[1] = True}]
        1 RETURN                           R0 1

PROTO_23:
        0 GETTABLEKS                       R1 R0 K0 ["environment"]
        2 GETTABLEKS                       R2 R0 K1 ["net"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["new"]
        7 MOVE                             R4 R2
        8 CALL                             R3 1 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          VAL R1
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          VAL R2
       17 CAPTURE                          VAL R3
       18 CAPTURE                          UPVAL U6
       19 NEWCLOSURE                       R5 P1
       20 CAPTURE                          UPVAL U7
       21 CAPTURE                          VAL R4
       22 CAPTURE                          UPVAL U8
       23 GETUPVAL                         R6 2
       24 GETTABLEKS                       R6 R6 K3 ["FFlagAssistantGen3dMcpArgsParity"]
       26 JUMPIFNOT                        R6 ; [+3]
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K4 ["FFlagAssistantMeshGenHintImage"]
       30 GETUPVAL                         R8 2
       31 GETTABLEKS                       R8 R8 K3 ["FFlagAssistantGen3dMcpArgsParity"]
       33 JUMPIFNOT                        R8 ; [+8]
       34 LOADK                            R7 K5 ["Generates a textured 3D mesh from a text prompt and inserts it as a Model. Best for organic, detailed, or realistic objects. For objects that will move or be scripted, use segmentation=\"explicit\" with partNames for each moving piece. Long-running: use %*=true."]
       35 GETUPVAL                         R9 9
       36 GETTABLEKS                       R9 R9 K6 ["ASYNC_ARG"]
       38 NAMECALL                         R7 R7 K7 ["format"]
       40 CALL                             R7 2 1
       41 JUMP                             ; [+4]
       42 JUMPIFNOT                        R6 ; [+2]
       43 LOADK                            R7 K8 ["Generates a textured mesh from a text prompt and/or a reference image using AI."]
       44 JUMP                             ; [+1]
       45 LOADK                            R7 K9 ["Generates a textured mesh from a prompt using AI."]
       46 GETUPVAL                         R8 10
       47 GETTABLEKS                       R8 R8 K10 ["define"]
       49 CALL                             R8 0 1
       50 GETUPVAL                         R10 11
       51 GETTABLEKS                       R10 R10 K11 ["MeshGen"]
       53 NAMECALL                         R8 R8 K12 ["setName"]
       55 CALL                             R8 2 1
       56 MOVE                             R10 R7
       57 NAMECALL                         R8 R8 K13 ["setDescription"]
       59 CALL                             R8 2 1
       60 JUMPIFNOT                        R6 ; [+18]
       61 LOADK                            R11 K14 ["textPrompt"]
       62 DUPTABLE                         R12 K19 [{["type"] = "string", ["description"] = "The text prompt describing the mesh to generate. Either this or hintImage must be provided."}]
       63 NAMECALL                         R9 R8 K20 ["addOptionalArgument"]
       65 CALL                             R9 3 1
       66 LOADK                            R11 K21 ["hintImage"]
       67 DUPTABLE                         R12 K22 [{["type"] = "string", ["description"]}]
       68 GETUPVAL                         R13 11
       69 GETTABLEKS                       R13 R13 K23 ["replaceTokens"]
       71 LOADK                            R14 K24 ["Optional reference image of the object to generate, as an IMAGEID_<id> URI from an attached image or the {ToolNames.StoreImage} tool. When provided, textPrompt may be omitted; without a textPrompt, segmentation defaults to \"none\"."]
       72 CALL                             R13 1 1
       73 SETTABLEKS                       R13 R12 K17 ["description"]
       75 NAMECALL                         R9 R9 K20 ["addOptionalArgument"]
       77 CALL                             R9 3 0
       78 JUMP                             ; [+5]
       79 LOADK                            R11 K14 ["textPrompt"]
       80 DUPTABLE                         R12 K26 [{["type"] = "string", ["description"] = "The text prompt describing the mesh to generate."}]
       81 NAMECALL                         R9 R8 K27 ["addArgument"]
       83 CALL                             R9 3 0
       84 LOADK                            R11 K28 ["size"]
       85 DUPTABLE                         R12 K33 [{["type"] = "object", ["description"] = "The generation's bounding box size. The generation will try to fit within this volume. Try to approximate a good size based on textPrompt.", ["properties"], ["required"]}]
       86 DUPTABLE                         R13 K37 [{"x", "y", "z"}]
       87 DUPTABLE                         R14 K40 [{["type"] = "number", ["description"] = "X dimension scalar."}]
       88 SETTABLEKS                       R14 R13 K34 ["x"]
       90 DUPTABLE                         R14 K42 [{["type"] = "number", ["description"] = "Y dimension scalar."}]
       91 SETTABLEKS                       R14 R13 K35 ["y"]
       93 DUPTABLE                         R14 K44 [{["type"] = "number", ["description"] = "Z dimension scalar."}]
       94 SETTABLEKS                       R14 R13 K36 ["z"]
       96 SETTABLEKS                       R13 R12 K31 ["properties"]
       98 NEWTABLE                         R13 0 3
      100 LOADK                            R14 K34 ["x"]
      101 LOADK                            R15 K35 ["y"]
      102 LOADK                            R16 K36 ["z"]
      103 SETLIST                          R13 R14 3 [1]
      105 SETTABLEKS                       R13 R12 K32 ["required"]
      107 NAMECALL                         R9 R8 K20 ["addOptionalArgument"]
      109 CALL                             R9 3 1
      110 LOADK                            R11 K45 ["maxTriangles"]
      111 DUPTABLE                         R12 K46 [{["type"] = "number", ["description"]}]
      112 LOADK                            R13 K47 ["The maximum number of triangles for the generated mesh. If provided, this must be between %* and %* (inclusive)."]
      113 GETUPVAL                         R15 12
      114 GETUPVAL                         R16 13
      115 NAMECALL                         R13 R13 K7 ["format"]
      117 CALL                             R13 3 1
      118 SETTABLEKS                       R13 R12 K17 ["description"]
      120 NAMECALL                         R9 R9 K20 ["addOptionalArgument"]
      122 CALL                             R9 3 1
      123 LOADK                            R11 K48 ["partNames"]
      124 DUPTABLE                         R12 K22 [{["type"] = "string", ["description"]}]
      125 GETUPVAL                         R14 2
      126 GETTABLEKS                       R14 R14 K49 ["FFlagAssistantGen3dAutoSegmentation"]
      128 JUMPIFNOT                        R14 ; [+2]
      129 LOADK                            R13 K50 ["List of part names defining the schema for the generated mesh. Accepts a comma-separated string (e.g. 'body, left wheel, right wheel') or a JSON array of strings (e.g. ['body', 'left wheel', 'right wheel']). Required when segmentation='explicit'. Maximum 8 parts (excess will be truncated)."]
      130 JUMP                             ; [+1]
      131 LOADK                            R13 K51 ["List of part names defining the schema for the generated mesh. Accepts a comma-separated string (e.g. 'body, left wheel, right wheel') or a JSON array of strings. When provided, a SchemaDefinition is used instead of the default PredefinedSchema."]
      132 SETTABLEKS                       R13 R12 K17 ["description"]
      134 NAMECALL                         R9 R9 K20 ["addOptionalArgument"]
      136 CALL                             R9 3 0
      137 GETUPVAL                         R9 2
      138 GETTABLEKS                       R9 R9 K49 ["FFlagAssistantGen3dAutoSegmentation"]
      140 JUMPIFNOT                        R9 ; [+19]
      141 LOADK                            R11 K52 ["segmentation"]
      142 DUPTABLE                         R12 K54 [{["type"] = "string", ["enum"], ["description"]}]
      143 GETUPVAL                         R13 14
      144 GETTABLEKS                       R13 R13 K55 ["SegmentationArgValues"]
      146 SETTABLEKS                       R13 R12 K53 ["enum"]
      148 GETUPVAL                         R14 2
      149 GETTABLEKS                       R14 R14 K3 ["FFlagAssistantGen3dMcpArgsParity"]
      151 JUMPIFNOT                        R14 ; [+2]
      152 LOADK                            R13 K56 ["Controls how the mesh is broken into parts:\n- \"explicit\": the object will move or be scripted (door, vehicle, chest, lever), or the user named parts. You MUST also pass partNames: each moving piece plus the static rest (max 8).\n- Omit (or \"auto\"): decorative object and no parts named. The tool derives parts automatically.\n- \"none\": the user asked for one piece, or a background prop.\nWhen unsure, prefer segmented.\n"]
      153 JUMP                             ; [+1]
      154 LOADK                            R13 K57 ["Controls how the mesh is broken into parts. Pick based on the user's wording:\n- Omit (or \"auto\"): user did NOT mention parts/segmentation (e.g. \"generate a car\"). The tool will derive parts automatically via an internal LLM call.\n- \"none\": user explicitly asked for no parts / a single piece (e.g. \"generate a car with no parts\", \"as one mesh\", \"single piece\").\n- \"explicit\": user named specific parts (e.g. \"a car with body and wheels\"). You MUST also pass partNames with the user's listed parts (max 8).\n"]
      155 SETTABLEKS                       R13 R12 K17 ["description"]
      157 NAMECALL                         R9 R8 K20 ["addOptionalArgument"]
      159 CALL                             R9 3 0
      160 LOADK                            R11 K58 ["Mesh Generation"]
      161 NAMECALL                         R9 R8 K59 ["setTitle"]
      163 CALL                             R9 2 1
      164 DUPTABLE                         R11 K67 [{["title"] = "Mesh Generation", ["readOnlyHint"] = False, ["destructiveHint"] = False, ["idempotentHint"] = False, ["openWorldHint"] = True}]
      165 NAMECALL                         R9 R9 K68 ["setAnnotations"]
      167 CALL                             R9 2 1
      168 MOVE                             R11 R5
      169 NAMECALL                         R9 R9 K69 ["setHandler"]
      171 CALL                             R9 2 1
      172 NAMECALL                         R9 R9 K70 ["build"]
      174 CALL                             R9 1 1
      175 DUPCLOSURE                       R10 K71 [PROTO_14]
      176 CAPTURE                          UPVAL U15
      177 NEWCLOSURE                       R11 P3
      178 CAPTURE                          UPVAL U5
      179 CAPTURE                          VAL R2
      180 CAPTURE                          VAL R3
      181 CAPTURE                          UPVAL U16
      182 CAPTURE                          UPVAL U15
      183 CAPTURE                          UPVAL U17
      184 CAPTURE                          UPVAL U18
      185 CAPTURE                          UPVAL U3
      186 CAPTURE                          UPVAL U2
      187 CAPTURE                          UPVAL U12
      188 CAPTURE                          UPVAL U13
      189 CAPTURE                          UPVAL U19
      190 CAPTURE                          UPVAL U20
      191 CAPTURE                          UPVAL U21
      192 CAPTURE                          UPVAL U22
      193 CAPTURE                          UPVAL U11
      194 CAPTURE                          UPVAL U23
      195 CAPTURE                          UPVAL U24
      196 DUPTABLE                         R12 K76 [{["command"] = "generate_mesh", ["getDescription"], ["runToolChain"]}]
      197 DUPCLOSURE                       R13 K77 [PROTO_21]
      198 CAPTURE                          UPVAL U25
      199 SETTABLEKS                       R13 R12 K74 ["getDescription"]
      201 SETTABLEKS                       R11 R12 K75 ["runToolChain"]
      203 DUPTABLE                         R13 K82 [{"definition", "getDescription", "slashCommands", "getPreExecuteWarning", "toolCallOptions"}]
      204 SETTABLEKS                       R9 R13 K78 ["definition"]
      206 GETUPVAL                         R14 26
      207 MOVE                             R15 R7
      208 GETUPVAL                         R16 27
      209 CALL                             R16 0 -1
      210 CALL                             R14 -1 1
      211 SETTABLEKS                       R14 R13 K74 ["getDescription"]
      213 NEWTABLE                         R14 0 1
      215 MOVE                             R15 R12
      216 SETLIST                          R14 R15 1 [1]
      218 SETTABLEKS                       R14 R13 K79 ["slashCommands"]
      220 DUPCLOSURE                       R14 K83 [PROTO_22]
      221 SETTABLEKS                       R14 R13 K80 ["getPreExecuteWarning"]
      223 DUPTABLE                         R14 K85 [{["resetTimeoutOnProgress"] = True}]
      224 SETTABLEKS                       R14 R13 K81 ["toolCallOptions"]
      226 RETURN                           R13 1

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
       16 GETTABLEKS                       R4 R1 K8 ["Gen3dCore"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["ModelContextProtocol"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Util"]
       28 GETTABLEKS                       R6 R6 K11 ["AskInput"]
       30 GETTABLEKS                       R6 R6 K12 ["AskInputTypes"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K6 [require]
       35 GETTABLEKS                       R7 R0 K10 ["Util"]
       37 GETTABLEKS                       R7 R7 K13 ["Jobs"]
       39 GETTABLEKS                       R7 R7 K14 ["AsyncToolRunner"]
       41 CALL                             R6 1 1
       42 GETIMPORT                        R7 K6 [require]
       44 GETTABLEKS                       R8 R0 K15 ["Flags"]
       46 CALL                             R7 1 1
       47 GETIMPORT                        R8 K6 [require]
       49 GETTABLEKS                       R9 R0 K10 ["Util"]
       51 GETTABLEKS                       R9 R9 K16 ["ImageContentStore"]
       53 CALL                             R8 1 1
       54 GETIMPORT                        R9 K6 [require]
       56 GETTABLEKS                       R10 R0 K10 ["Util"]
       58 GETTABLEKS                       R10 R10 K17 ["MeshGen"]
       60 GETTABLEKS                       R10 R10 K18 ["MeshGenConstants"]
       62 CALL                             R9 1 1
       63 GETIMPORT                        R10 K6 [require]
       65 GETTABLEKS                       R11 R0 K19 ["Remotes"]
       67 GETTABLEKS                       R11 R11 K20 ["MeshGenRemotes"]
       69 CALL                             R10 1 1
       70 GETIMPORT                        R11 K6 [require]
       72 GETTABLEKS                       R12 R0 K10 ["Util"]
       74 GETTABLEKS                       R12 R12 K17 ["MeshGen"]
       76 GETTABLEKS                       R12 R12 K21 ["MeshGenSchemaSelector"]
       78 CALL                             R11 1 1
       79 GETIMPORT                        R12 K6 [require]
       81 GETTABLEKS                       R13 R0 K10 ["Util"]
       83 GETTABLEKS                       R13 R13 K17 ["MeshGen"]
       85 GETTABLEKS                       R13 R13 K22 ["MeshGenTypes"]
       87 CALL                             R12 1 1
       88 GETIMPORT                        R13 K6 [require]
       90 GETTABLEKS                       R14 R0 K10 ["Util"]
       92 GETTABLEKS                       R14 R14 K23 ["NetworkingIdentity"]
       94 CALL                             R13 1 1
       95 GETIMPORT                        R14 K6 [require]
       97 GETTABLEKS                       R15 R0 K10 ["Util"]
       99 GETTABLEKS                       R15 R15 K24 ["Gen3dUtils"]
      101 GETTABLEKS                       R15 R15 K25 ["SingleImageGenerator"]
      103 CALL                             R14 1 1
      104 GETIMPORT                        R15 K6 [require]
      106 GETTABLEKS                       R16 R0 K10 ["Util"]
      108 GETTABLEKS                       R16 R16 K26 ["SlashCommandArgs"]
      110 CALL                             R15 1 1
      111 GETIMPORT                        R16 K6 [require]
      113 GETTABLEKS                       R17 R0 K10 ["Util"]
      115 GETTABLEKS                       R17 R17 K27 ["SlashCommandConfiguration"]
      117 CALL                             R16 1 1
      118 GETIMPORT                        R17 K6 [require]
      120 GETTABLEKS                       R18 R0 K28 ["Tools"]
      122 GETTABLEKS                       R18 R18 K29 ["ToolTypes"]
      124 CALL                             R17 1 1
      125 GETIMPORT                        R18 K6 [require]
      127 GETTABLEKS                       R19 R0 K10 ["Util"]
      129 GETTABLEKS                       R19 R19 K30 ["ToolUtils"]
      131 CALL                             R18 1 1
      132 GETIMPORT                        R19 K6 [require]
      134 GETTABLEKS                       R20 R0 K31 ["Resources"]
      136 GETTABLEKS                       R20 R20 K32 ["Localization"]
      138 GETTABLEKS                       R20 R20 K33 ["Translator"]
      140 CALL                             R19 1 1
      141 GETIMPORT                        R20 K6 [require]
      143 GETTABLEKS                       R21 R0 K34 ["Types"]
      145 CALL                             R20 1 1
      146 GETIMPORT                        R21 K6 [require]
      148 GETTABLEKS                       R22 R0 K10 ["Util"]
      150 GETTABLEKS                       R22 R22 K24 ["Gen3dUtils"]
      152 GETTABLEKS                       R22 R22 K35 ["createMcpDescriptionGetter"]
      154 CALL                             R21 1 1
      155 GETTABLEKS                       R22 R4 K10 ["Util"]
      157 GETTABLEKS                       R22 R22 K36 ["ToolBuilder"]
      159 GETTABLEKS                       R23 R4 K10 ["Util"]
      161 GETTABLEKS                       R23 R23 K37 ["ToolResult"]
      163 GETTABLEKS                       R24 R17 K38 ["ToolNames"]
      165 GETTABLEKS                       R26 R3 K39 ["getFFlagGen3dSharedMeshGenOps"]
      167 CALL                             R26 0 1
      168 JUMPIFNOT                        R26 ; [+5]
      169 GETTABLEKS                       R25 R3 K18 ["MeshGenConstants"]
      171 GETTABLEKS                       R25 R25 K40 ["MAX_TRIANGLES_LOWER_BOUND"]
      173 JUMP                             ; [+2]
      174 GETTABLEKS                       R25 R9 K40 ["MAX_TRIANGLES_LOWER_BOUND"]
      176 GETTABLEKS                       R27 R3 K39 ["getFFlagGen3dSharedMeshGenOps"]
      178 CALL                             R27 0 1
      179 JUMPIFNOT                        R27 ; [+5]
      180 GETTABLEKS                       R26 R3 K18 ["MeshGenConstants"]
      182 GETTABLEKS                       R26 R26 K41 ["MAX_TRIANGLES_UPPER_BOUND"]
      184 JUMP                             ; [+2]
      185 GETTABLEKS                       R26 R9 K41 ["MAX_TRIANGLES_UPPER_BOUND"]
      187 GETTABLEKS                       R27 R5 K42 ["INPUT_TYPE"]
      189 GETTABLEKS                       R28 R5 K43 ["RULE_KIND"]
      191 GETTABLEKS                       R29 R5 K44 ["asRule"]
      193 GETTABLEKS                       R30 R3 K45 ["SegmentationEnums"]
      195 GETTABLEKS                       R31 R30 K46 ["PromptMode"]
      197 GETTABLEKS                       R32 R16 K47 ["Configs"]
      199 GETTABLEKS                       R32 R32 K17 ["MeshGen"]
      201 GETTABLEKS                       R33 R32 K48 ["row"]
      203 DUPCLOSURE                       R34 K49 [PROTO_0]
      204 CAPTURE                          VAL R7
      205 DUPCLOSURE                       R35 K50 [PROTO_1]
      206 CAPTURE                          VAL R7
      207 CAPTURE                          VAL R24
      208 CAPTURE                          VAL R6
      209 DUPCLOSURE                       R36 K51 [PROTO_3]
      210 CAPTURE                          VAL R8
      211 CAPTURE                          VAL R30
      212 CAPTURE                          VAL R7
      213 CAPTURE                          VAL R25
      214 CAPTURE                          VAL R26
      215 CAPTURE                          VAL R11
      216 DUPCLOSURE                       R37 K52 [PROTO_23]
      217 CAPTURE                          VAL R10
      218 CAPTURE                          VAL R36
      219 CAPTURE                          VAL R7
      220 CAPTURE                          VAL R3
      221 CAPTURE                          VAL R14
      222 CAPTURE                          VAL R13
      223 CAPTURE                          VAL R12
      224 CAPTURE                          VAL R18
      225 CAPTURE                          VAL R23
      226 CAPTURE                          VAL R6
      227 CAPTURE                          VAL R22
      228 CAPTURE                          VAL R24
      229 CAPTURE                          VAL R25
      230 CAPTURE                          VAL R26
      231 CAPTURE                          VAL R30
      232 CAPTURE                          VAL R15
      233 CAPTURE                          VAL R31
      234 CAPTURE                          VAL R33
      235 CAPTURE                          VAL R27
      236 CAPTURE                          VAL R29
      237 CAPTURE                          VAL R28
      238 CAPTURE                          VAL R32
      239 CAPTURE                          VAL R2
      240 CAPTURE                          VAL R5
      241 CAPTURE                          VAL R8
      242 CAPTURE                          VAL R19
      243 CAPTURE                          VAL R21
      244 CAPTURE                          VAL R35
      245 RETURN                           R37 1
