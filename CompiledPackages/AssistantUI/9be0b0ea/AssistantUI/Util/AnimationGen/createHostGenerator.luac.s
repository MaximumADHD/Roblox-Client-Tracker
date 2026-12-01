PROTO_0:
        0 GETUPVAL                         R1 2
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 SETUPVAL                         R0 0
        6 SETUPVAL                         R1 1
        7 LOADB                            R0 1
        8 SETUPVAL                         R0 3
        9 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R2 0
        1 LOADB                            R3 0
        2 LOADNIL                          R4
        3 GETIMPORT                        R5 K2 [task.spawn]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          REF R3
        7 CAPTURE                          REF R4
        8 CAPTURE                          VAL R0
        9 CAPTURE                          REF R2
       10 CALL                             R5 1 1
       11 GETIMPORT                        R7 K5 [os.clock]
       13 CALL                             R7 0 1
       14 ADD                              R6 R7 R1
       15 JUMPIF                           R2 ; [+10]
       16 GETIMPORT                        R7 K5 [os.clock]
       18 CALL                             R7 0 1
       19 JUMPIFNOTLT                      R7 R6 ; [+6]
       21 GETIMPORT                        R7 K7 [task.wait]
       23 LOADK                            R8 K8 [0.1]
       24 CALL                             R7 1 0
       25 JUMPBACK                         ; [-11]
       26 JUMPIF                           R2 ; [+12]
       27 GETIMPORT                        R7 K10 [task.cancel]
       29 MOVE                             R8 R5
       30 CALL                             R7 1 0
       31 LOADB                            R7 0
       32 LOADK                            R8 K11 ["Animation generation timed out after %* seconds"]
       33 MOVE                             R10 R1
       34 NAMECALL                         R8 R8 K12 ["format"]
       36 CALL                             R8 2 1
       37 CLOSEUPVALS                      R2
       38 RETURN                           R7 2
       39 CLOSEUPVALS                      R2
       40 RETURN                           R3 2

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["FFlagAssistantAnimationGenExternalHeadless"]
        3 JUMPIF                           R2 ; [+9]
        4 JUMPIFNOTEQKNIL                  R1 ; [+8]
        6 GETIMPORT                        R2 K2 [game]
        8 GETTABLEKS                       R2 R2 K3 ["Workspace"]
       10 SETTABLEKS                       R2 R0 K4 ["Parent"]
       12 RETURN                           R0 0
       13 GETUPVAL                         R2 1
       14 GETUPVAL                         R4 2
       15 NAMECALL                         R2 R2 K5 ["FindFirstChild"]
       17 CALL                             R2 2 1
       18 JUMPIF                           R2 ; [+11]
       19 GETIMPORT                        R3 K8 [Instance.new]
       21 LOADK                            R4 K9 ["Model"]
       22 CALL                             R3 1 1
       23 GETUPVAL                         R4 2
       24 SETTABLEKS                       R4 R3 K10 ["Name"]
       26 GETUPVAL                         R4 1
       27 SETTABLEKS                       R4 R3 K4 ["Parent"]
       29 MOVE                             R2 R3
       30 SETTABLEKS                       R2 R0 K4 ["Parent"]
       32 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 JUMPIFEQKS                       R0 K0 ["R6"] ; [+10]
        5 DUPTABLE                         R0 K2 [{"failureReason"}]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K3 ["FailureReasons"]
        9 GETTABLEKS                       R1 R1 K4 ["InputClipNotR6"]
       11 SETTABLEKS                       R1 R0 K1 ["failureReason"]
       13 RETURN                           R0 1
       14 DUPTABLE                         R0 K6 [{"keyframeData"}]
       15 GETUPVAL                         R1 3
       16 GETUPVAL                         R2 1
       17 DUPTABLE                         R3 K9 [{"assetId", "fps"}]
       18 GETUPVAL                         R5 4
       19 LOADK                            R7 K10 ["(%d+)"]
       20 NAMECALL                         R5 R5 K11 ["match"]
       22 CALL                             R5 2 -1
       23 FASTCALL                         TONUMBER ; [+2]
       24 GETIMPORT                        R4 K13 [tonumber]
       26 CALL                             R4 -1 1
       27 SETTABLEKS                       R4 R3 K7 ["assetId"]
       29 GETUPVAL                         R4 5
       30 GETTABLEKS                       R4 R4 K14 ["DEFAULT_GENERATION_FPS"]
       32 SETTABLEKS                       R4 R3 K8 ["fps"]
       34 CALL                             R1 2 1
       35 SETTABLEKS                       R1 R0 K5 ["keyframeData"]
       37 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOT                        R3 ; [+2]
        2 LOADB                            R3 0
        3 RETURN                           R3 1
        4 GETUPVAL                         R3 1
        5 JUMPIFEQKNIL                     R3 ; [+10]
        7 JUMPIFEQKNIL                     R2 ; [+8]
        9 JUMPIFEQKS                       R2 K0 [""] ; [+6]
       11 JUMPIFEQKS                       R2 K1 ["Running"] ; [+4]
       13 GETUPVAL                         R3 2
       14 JUMPIFNOTEQ                      R2 R3 ; [+3]
       16 LOADNIL                          R3
       17 RETURN                           R3 1
       18 SETUPVAL                         R2 2
       19 GETUPVAL                         R3 1
       20 MOVE                             R4 R2
       21 CALL                             R3 1 0
       22 LOADNIL                          R3
       23 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["tools"]
        3 GETTABLEKS                       R0 R0 K1 ["animationGen"]
        5 GETTABLEKS                       R0 R0 K2 ["generateAnimationAsync"]
        7 GETUPVAL                         R1 1
        8 DUPTABLE                         R2 K8 [{"numFrames", "priorJobId", "outputFileName", "keyframes", "onProgress"}]
        9 GETUPVAL                         R3 2
       10 SETTABLEKS                       R3 R2 K3 ["numFrames"]
       12 GETUPVAL                         R3 3
       13 GETTABLEKS                       R3 R3 K4 ["priorJobId"]
       15 SETTABLEKS                       R3 R2 K4 ["priorJobId"]
       17 GETUPVAL                         R3 3
       18 GETTABLEKS                       R3 R3 K5 ["outputFileName"]
       20 SETTABLEKS                       R3 R2 K5 ["outputFileName"]
       22 GETUPVAL                         R3 4
       23 SETTABLEKS                       R3 R2 K6 ["keyframes"]
       25 GETUPVAL                         R4 5
       26 JUMPIFNOT                        R4 ; [+2]
       27 GETUPVAL                         R3 6
       28 JUMP                             ; [+1]
       29 LOADNIL                          R3
       30 SETTABLEKS                       R3 R2 K7 ["onProgress"]
       32 CALL                             R0 2 -1
       33 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onThoughtReceived"]
        3 LOADB                            R1 0
        4 LOADNIL                          R2
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          REF R1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          REF R2
        9 GETUPVAL                         R4 1
       10 NEWCLOSURE                       R5 P1
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          UPVAL U4
       14 CAPTURE                          UPVAL U0
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R3
       18 LOADN                            R6 120
       19 CALL                             R4 2 2
       20 JUMPIF                           R4 ; [+6]
       21 LOADB                            R1 1
       22 GETIMPORT                        R6 K2 [error]
       24 MOVE                             R7 R5
       25 LOADN                            R8 0
       26 CALL                             R6 2 0
       27 JUMPIFNOTEQKNIL                  R5 ; [+6]
       29 GETIMPORT                        R6 K2 [error]
       31 LOADK                            R7 K3 ["Animation generation returned no result"]
       32 LOADN                            R8 0
       33 CALL                             R6 2 0
       34 LOADK                            R7 K4 ["AssistantAnimation_"]
       35 GETUPVAL                         R8 6
       36 LOADN                            R10 1
       37 LOADN                            R11 8
       38 NAMECALL                         R8 R8 K5 ["sub"]
       40 CALL                             R8 3 1
       41 CONCAT                           R6 R7 R8
       42 GETTABLEKS                       R7 R5 K6 ["fbxFilePath"]
       44 JUMPIFEQKNIL                     R7 ; [+12]
       46 GETTABLEKS                       R7 R5 K6 ["fbxFilePath"]
       48 LOADK                            R9 K7 ["([^/\\]+)%.fbx$"]
       49 NAMECALL                         R7 R7 K8 ["match"]
       51 CALL                             R7 2 1
       52 JUMPIFEQKNIL                     R7 ; [+4]
       54 JUMPIFEQKS                       R7 K9 [""] ; [+2]
       56 MOVE                             R6 R7
       57 GETUPVAL                         R7 7
       58 GETTABLEKS                       R7 R7 K10 ["getDefaultAnimationRigDataContentUrl"]
       60 GETUPVAL                         R8 8
       61 CALL                             R7 1 1
       62 GETTABLEKS                       R8 R5 K11 ["animationClip"]
       64 JUMPIFEQKNIL                     R8 ; [+18]
       66 GETUPVAL                         R9 9
       67 MOVE                             R10 R8
       68 CALL                             R9 1 1
       69 MOVE                             R8 R9
       70 GETUPVAL                         R9 10
       71 MOVE                             R10 R8
       72 MOVE                             R11 R7
       73 CALL                             R9 2 1
       74 MOVE                             R8 R9
       75 SETTABLEKS                       R6 R8 K12 ["Name"]
       77 GETUPVAL                         R11 11
       78 GETUPVAL                         R12 6
       79 CALL                             R11 1 -1
       80 NAMECALL                         R9 R8 K13 ["AddTag"]
       82 CALL                             R9 -1 0
       83 DUPTABLE                         R9 K18 [{"name", "generationId", "fbxFilePath", "keyframeSequence", "contextId"}]
       84 SETTABLEKS                       R6 R9 K14 ["name"]
       86 GETUPVAL                         R10 6
       87 SETTABLEKS                       R10 R9 K15 ["generationId"]
       89 GETTABLEKS                       R10 R5 K6 ["fbxFilePath"]
       91 SETTABLEKS                       R10 R9 K6 ["fbxFilePath"]
       93 SETTABLEKS                       R8 R9 K16 ["keyframeSequence"]
       95 GETTABLEKS                       R11 R5 K17 ["contextId"]
       97 JUMPIFEQKNIL                     R11 ; [+8]
       99 GETTABLEKS                       R11 R5 K17 ["contextId"]
      101 FASTCALL1                        TOSTRING R11 ; [+2]
      102 GETIMPORT                        R10 K20 [tostring]
      104 CALL                             R10 1 1
      105 JUMP                             ; [+1]
      106 LOADNIL                          R10
      107 SETTABLEKS                       R10 R9 K17 ["contextId"]
      109 CLOSEUPVALS                      R1
      110 RETURN                           R9 1

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["prompt"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["isEditMode"]
        5 GETTABLEKS                       R4 R0 K2 ["generationMode"]
        7 CALL                             R3 1 1
        8 JUMPIFNOT                        R3 ; [+17]
        9 GETTABLEKS                       R3 R0 K3 ["priorJobId"]
       11 JUMPIFEQKNIL                     R3 ; [+5]
       13 GETTABLEKS                       R3 R0 K3 ["priorJobId"]
       15 JUMPIFNOTEQKS                    R3 K4 [""] ; [+10]
       17 DUPTABLE                         R3 K8 [{["success"] = False, ["failureReason"]}]
       18 GETUPVAL                         R4 0
       19 GETTABLEKS                       R4 R4 K9 ["FailureReasons"]
       21 GETTABLEKS                       R4 R4 K10 ["EditSourceNotFound"]
       23 SETTABLEKS                       R4 R3 K7 ["failureReason"]
       25 RETURN                           R3 1
       26 LOADB                            R3 1
       27 GETUPVAL                         R4 0
       28 GETTABLEKS                       R4 R4 K11 ["getEditSource"]
       30 GETTABLEKS                       R5 R0 K2 ["generationMode"]
       32 CALL                             R4 1 1
       33 GETUPVAL                         R5 0
       34 GETTABLEKS                       R5 R5 K12 ["GenerationModes"]
       36 GETTABLEKS                       R5 R5 K13 ["Upscale"]
       38 JUMPIFEQ                         R4 R5 ; [+12]
       40 GETTABLEKS                       R4 R0 K14 ["editSource"]
       42 GETUPVAL                         R5 0
       43 GETTABLEKS                       R5 R5 K12 ["GenerationModes"]
       45 GETTABLEKS                       R5 R5 K13 ["Upscale"]
       47 JUMPIFEQ                         R4 R5 ; [+2]
       49 LOADB                            R3 0 +1
       50 LOADB                            R3 1
       51 LOADNIL                          R4
       52 GETTABLEKS                       R5 R0 K2 ["generationMode"]
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K12 ["GenerationModes"]
       57 GETTABLEKS                       R6 R6 K13 ["Upscale"]
       59 JUMPIFNOTEQ                      R5 R6 ; [+86]
       61 GETTABLEKS                       R5 R0 K15 ["inputAssetId"]
       63 JUMPIFEQKNIL                     R5 ; [+3]
       65 JUMPIFNOTEQKS                    R5 K4 [""] ; [+11]
       67 DUPTABLE                         R6 K8 [{["success"] = False, ["failureReason"]}]
       68 GETUPVAL                         R7 0
       69 GETTABLEKS                       R7 R7 K9 ["FailureReasons"]
       71 GETTABLEKS                       R7 R7 K16 ["InputClipLoadFailed"]
       73 SETTABLEKS                       R7 R6 K7 ["failureReason"]
       75 CLOSEUPVALS                      R4
       76 RETURN                           R6 1
       77 GETUPVAL                         R6 1
       78 MOVE                             R7 R5
       79 CALL                             R6 1 1
       80 JUMPIFNOTEQKNIL                  R6 ; [+11]
       82 DUPTABLE                         R7 K8 [{["success"] = False, ["failureReason"]}]
       83 GETUPVAL                         R8 0
       84 GETTABLEKS                       R8 R8 K9 ["FailureReasons"]
       86 GETTABLEKS                       R8 R8 K16 ["InputClipLoadFailed"]
       88 SETTABLEKS                       R8 R7 K7 ["failureReason"]
       90 CLOSEUPVALS                      R4
       91 RETURN                           R7 1
       92 NEWCLOSURE                       R8 P0
       93 CAPTURE                          UPVAL U2
       94 CAPTURE                          VAL R6
       95 CAPTURE                          UPVAL U0
       96 CAPTURE                          UPVAL U3
       97 CAPTURE                          VAL R5
       98 CAPTURE                          UPVAL U4
       99 FASTPCALL                        pcall 1 ; [+2]
      100 GETIMPORT                        R7 K18 [pcall]
      102 CALL                             R7 1 2
      103 NAMECALL                         R9 R6 K19 ["Destroy"]
      105 CALL                             R9 1 0
      106 JUMPIFNOT                        R7 ; [+2]
      107 JUMPIFNOTEQKNIL                  R8 ; [+11]
      109 DUPTABLE                         R9 K8 [{["success"] = False, ["failureReason"]}]
      110 GETUPVAL                         R10 0
      111 GETTABLEKS                       R10 R10 K9 ["FailureReasons"]
      113 GETTABLEKS                       R10 R10 K20 ["InputClipConversionFailed"]
      115 SETTABLEKS                       R10 R9 K7 ["failureReason"]
      117 CLOSEUPVALS                      R4
      118 RETURN                           R9 1
      119 GETTABLEKS                       R9 R8 K7 ["failureReason"]
      121 JUMPIFEQKNIL                     R9 ; [+8]
      123 DUPTABLE                         R9 K8 [{["success"] = False, ["failureReason"]}]
      124 GETTABLEKS                       R10 R8 K7 ["failureReason"]
      126 SETTABLEKS                       R10 R9 K7 ["failureReason"]
      128 CLOSEUPVALS                      R4
      129 RETURN                           R9 1
      130 GETTABLEKS                       R9 R8 K21 ["keyframeData"]
      132 JUMPIFNOTEQKNIL                  R9 ; [+11]
      134 DUPTABLE                         R9 K8 [{["success"] = False, ["failureReason"]}]
      135 GETUPVAL                         R10 0
      136 GETTABLEKS                       R10 R10 K9 ["FailureReasons"]
      138 GETTABLEKS                       R10 R10 K20 ["InputClipConversionFailed"]
      140 SETTABLEKS                       R10 R9 K7 ["failureReason"]
      142 CLOSEUPVALS                      R4
      143 RETURN                           R9 1
      144 GETTABLEKS                       R4 R8 K21 ["keyframeData"]
      146 GETUPVAL                         R6 5
      147 GETTABLEKS                       R6 R6 K22 ["FIntAssistantAnimationGenPluginMinDurationSeconds"]
      149 GETUPVAL                         R7 4
      150 GETTABLEKS                       R7 R7 K23 ["DEFAULT_GENERATION_FPS"]
      152 MUL                              R5 R6 R7
      153 GETUPVAL                         R7 5
      154 GETTABLEKS                       R7 R7 K24 ["FIntAssistantAnimationGenPluginMaxDurationSeconds"]
      156 GETUPVAL                         R8 4
      157 GETTABLEKS                       R8 R8 K23 ["DEFAULT_GENERATION_FPS"]
      159 MUL                              R6 R7 R8
      160 LOADB                            R7 0
      161 GETTABLEKS                       R8 R0 K3 ["priorJobId"]
      163 JUMPIFEQKNIL                     R8 ; [+7]
      165 GETTABLEKS                       R8 R0 K3 ["priorJobId"]
      167 JUMPIFNOTEQKS                    R8 K4 [""] ; [+2]
      169 LOADB                            R7 0 +1
      170 LOADB                            R7 1
      171 GETTABLEKS                       R9 R0 K25 ["duration"]
      173 JUMPIFNOT                        R9 ; [+19]
      174 JUMPIF                           R7 ; [+18]
      175 GETTABLEKS                       R11 R0 K25 ["duration"]
      177 GETUPVAL                         R12 4
      178 GETTABLEKS                       R12 R12 K23 ["DEFAULT_GENERATION_FPS"]
      180 MUL                              R10 R11 R12
      181 FASTCALL1                        MATH_FLOOR R10 ; [+2]
      182 GETIMPORT                        R9 K28 [math.floor]
      184 CALL                             R9 1 1
      185 FASTCALL3                        MATH_CLAMP R9 R5 R6
      187 MOVE                             R10 R5
      188 MOVE                             R11 R6
      189 GETIMPORT                        R8 K30 [math.clamp]
      191 CALL                             R8 3 1
      192 JUMP                             ; [+1]
      193 LOADNIL                          R8
      194 GETUPVAL                         R9 6
      195 LOADB                            R11 0
      196 NAMECALL                         R9 R9 K31 ["GenerateGUID"]
      198 CALL                             R9 2 1
      199 NEWCLOSURE                       R11 P1
      200 CAPTURE                          VAL R0
      201 CAPTURE                          UPVAL U7
      202 CAPTURE                          VAL R1
      203 CAPTURE                          VAL R2
      204 CAPTURE                          VAL R8
      205 CAPTURE                          REF R4
      206 CAPTURE                          VAL R9
      207 CAPTURE                          UPVAL U4
      208 CAPTURE                          VAL R3
      209 CAPTURE                          UPVAL U8
      210 CAPTURE                          UPVAL U9
      211 CAPTURE                          UPVAL U10
      212 FASTPCALL                        pcall 1 ; [+2]
      213 GETIMPORT                        R10 K18 [pcall]
      215 CALL                             R10 1 2
      216 JUMPIF                           R10 ; [+19]
      217 GETIMPORT                        R12 K33 [warn]
      219 LOADK                            R13 K34 ["[AnimationGenTool] Generation failed:"]
      220 FASTCALL1                        TOSTRING R11 ; [+3]
      221 MOVE                             R15 R11
      222 GETIMPORT                        R14 K36 [tostring]
      224 CALL                             R14 1 1
      225 CALL                             R12 2 0
      226 DUPTABLE                         R12 K38 [{["success"] = False, ["errorMessage"]}]
      227 FASTCALL1                        TOSTRING R11 ; [+3]
      228 MOVE                             R14 R11
      229 GETIMPORT                        R13 K36 [tostring]
      231 CALL                             R13 1 1
      232 SETTABLEKS                       R13 R12 K37 ["errorMessage"]
      234 CLOSEUPVALS                      R4
      235 RETURN                           R12 1
      236 DUPTABLE                         R12 K45 [{["success"] = True, ["name"], ["generationId"], ["fbxFilePath"], ["keyframeSequence"], ["contextId"]}]
      237 GETTABLEKS                       R13 R11 K40 ["name"]
      239 SETTABLEKS                       R13 R12 K40 ["name"]
      241 GETTABLEKS                       R13 R11 K41 ["generationId"]
      243 SETTABLEKS                       R13 R12 K41 ["generationId"]
      245 GETTABLEKS                       R13 R11 K42 ["fbxFilePath"]
      247 SETTABLEKS                       R13 R12 K42 ["fbxFilePath"]
      249 GETTABLEKS                       R13 R11 K43 ["keyframeSequence"]
      251 SETTABLEKS                       R13 R12 K43 ["keyframeSequence"]
      253 GETTABLEKS                       R13 R11 K44 ["contextId"]
      255 SETTABLEKS                       R13 R12 K44 ["contextId"]
      257 CLOSEUPVALS                      R4
      258 RETURN                           R12 1

PROTO_8:
        0 DUPCLOSURE                       R0 K0 [PROTO_2]
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 DUPCLOSURE                       R1 K1 [PROTO_7]
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 CAPTURE                          UPVAL U5
        8 CAPTURE                          UPVAL U6
        9 CAPTURE                          UPVAL U7
       10 CAPTURE                          UPVAL U0
       11 CAPTURE                          UPVAL U8
       12 CAPTURE                          UPVAL U9
       13 CAPTURE                          UPVAL U10
       14 CAPTURE                          UPVAL U11
       15 CAPTURE                          UPVAL U12
       16 DUPTABLE                         R2 K4 [{"generateAnimationAsync", "saveKeyframeSequence"}]
       17 SETTABLEKS                       R1 R2 K2 ["generateAnimationAsync"]
       19 SETTABLEKS                       R0 R2 K3 ["saveKeyframeSequence"]
       21 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["ServerStorage"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 LOADK                            R4 K7 ["AssistantUI"]
       16 NAMECALL                         R2 R2 K8 ["FindFirstAncestor"]
       18 CALL                             R2 2 1
       19 GETIMPORT                        R3 K10 [require]
       21 GETTABLEKS                       R4 R2 K11 ["Util"]
       23 GETTABLEKS                       R4 R4 K12 ["AnimationGen"]
       25 GETTABLEKS                       R4 R4 K13 ["AnimationGenConstants"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K10 [require]
       30 GETTABLEKS                       R5 R2 K11 ["Util"]
       32 GETTABLEKS                       R5 R5 K12 ["AnimationGen"]
       34 GETTABLEKS                       R5 R5 K14 ["AnimationGenTypes"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K10 [require]
       39 GETTABLEKS                       R6 R2 K11 ["Util"]
       41 GETTABLEKS                       R6 R6 K12 ["AnimationGen"]
       43 GETTABLEKS                       R6 R6 K15 ["State"]
       45 GETTABLEKS                       R6 R6 K16 ["AnimationHistoryTypes"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K10 [require]
       50 GETTABLEKS                       R7 R2 K17 ["Guest"]
       52 GETTABLEKS                       R7 R7 K18 ["Environment"]
       54 CALL                             R6 1 1
       55 GETIMPORT                        R7 K10 [require]
       57 GETTABLEKS                       R8 R2 K19 ["Flags"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K10 [require]
       62 GETTABLEKS                       R9 R2 K11 ["Util"]
       64 GETTABLEKS                       R9 R9 K12 ["AnimationGen"]
       66 GETTABLEKS                       R9 R9 K20 ["addHumanoidRootPartToKeyframeSequence"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K10 [require]
       71 GETTABLEKS                       R10 R2 K11 ["Util"]
       73 GETTABLEKS                       R10 R10 K12 ["AnimationGen"]
       75 GETTABLEKS                       R10 R10 K21 ["animationClipToBackendTensor"]
       77 CALL                             R9 1 1
       78 GETIMPORT                        R10 K10 [require]
       80 GETTABLEKS                       R11 R2 K11 ["Util"]
       82 GETTABLEKS                       R11 R11 K12 ["AnimationGen"]
       84 GETTABLEKS                       R11 R11 K22 ["attachMannequinAnimationRigData"]
       86 CALL                             R10 1 1
       87 GETIMPORT                        R11 K10 [require]
       89 GETTABLEKS                       R12 R2 K11 ["Util"]
       91 GETTABLEKS                       R12 R12 K12 ["AnimationGen"]
       93 GETTABLEKS                       R12 R12 K23 ["detectRigType"]
       95 CALL                             R11 1 1
       96 GETIMPORT                        R12 K10 [require]
       98 GETTABLEKS                       R13 R2 K11 ["Util"]
      100 GETTABLEKS                       R13 R13 K12 ["AnimationGen"]
      102 GETTABLEKS                       R13 R13 K24 ["loadClipFromAssetId"]
      104 CALL                             R12 1 1
      105 GETTABLEKS                       R13 R3 K25 ["ASSISTANT_ANIMATION_GENERATION_FOLDER_NAME"]
      107 DUPCLOSURE                       R14 K26 [PROTO_1]
      108 GETTABLEKS                       R15 R4 K27 ["getLinkTag"]
      110 DUPCLOSURE                       R16 K28 [PROTO_8]
      111 CAPTURE                          VAL R7
      112 CAPTURE                          VAL R1
      113 CAPTURE                          VAL R13
      114 CAPTURE                          VAL R4
      115 CAPTURE                          VAL R12
      116 CAPTURE                          VAL R11
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R3
      119 CAPTURE                          VAL R0
      120 CAPTURE                          VAL R14
      121 CAPTURE                          VAL R8
      122 CAPTURE                          VAL R10
      123 CAPTURE                          VAL R15
      124 RETURN                           R16 1
