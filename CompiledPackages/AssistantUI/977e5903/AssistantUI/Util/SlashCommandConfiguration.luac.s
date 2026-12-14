PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["rowStatus"]
        2 JUMPIFEQKNIL                     R2 ; [+8]
        4 GETTABLEKS                       R2 R0 K0 ["rowStatus"]
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["ClipPreview"]
        9 GETTABLE                         R1 R2 R3
       10 RETURN                           R1 1
       11 LOADNIL                          R1
       12 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["GenerationMode"]
        3 GETTABLE                         R1 R0 R2
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
        7 JUMPIFNOT                        R2 ; [+17]
        8 GETUPVAL                         R2 2
        9 GETTABLEKS                       R2 R2 K2 ["isEditMode"]
       11 MOVE                             R3 R1
       12 CALL                             R2 1 1
       13 JUMPIFNOT                        R2 ; [+11]
       14 LOADK                            R2 K3 ["/generate_animation (%*)"]
       15 GETUPVAL                         R4 3
       16 LOADK                            R6 K4 ["AnimationGen"]
       17 LOADK                            R7 K5 ["ModeEdit"]
       18 NAMECALL                         R4 R4 K6 ["getText"]
       20 CALL                             R4 3 1
       21 NAMECALL                         R2 R2 K7 ["format"]
       23 CALL                             R2 2 1
       24 RETURN                           R2 1
       25 GETUPVAL                         R2 4
       26 JUMPIFNOTEQ                      R1 R2 ; [+3]
       28 LOADK                            R2 K8 ["/generate_animation (Edit New)"]
       29 RETURN                           R2 1
       30 GETUPVAL                         R2 5
       31 JUMPIFNOTEQ                      R1 R2 ; [+3]
       33 LOADK                            R2 K9 ["/generate_animation (Edit Upscale)"]
       34 RETURN                           R2 1
       35 LOADNIL                          R2
       36 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GenerationMode"]
        3 GETTABLE                         R2 R0 R3
        4 GETUPVAL                         R3 1
        5 JUMPIFNOTEQ                      R2 R3 ; [+99]
        7 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
        9 JUMPIFEQKNIL                     R4 ; [+8]
       11 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K2 ["ClipPreview"]
       16 GETTABLE                         R3 R4 R5
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 JUMPIFEQKNIL                     R3 ; [+4]
       21 GETTABLEKS                       R4 R3 K3 ["generation"]
       23 JUMP                             ; [+1]
       24 LOADK                            R4 K4 ["idle"]
       25 JUMPIFEQKNIL                     R3 ; [+10]
       27 GETTABLEKS                       R6 R3 K5 ["previewFailure"]
       29 JUMPIFEQKNIL                     R6 ; [+6]
       31 GETUPVAL                         R6 2
       32 GETTABLEKS                       R7 R3 K5 ["previewFailure"]
       34 GETTABLE                         R5 R6 R7
       35 JUMP                             ; [+23]
       36 JUMPIFEQKNIL                     R3 ; [+21]
       38 GETTABLEKS                       R6 R3 K6 ["generationFailure"]
       40 JUMPIFEQKNIL                     R6 ; [+17]
       42 GETUPVAL                         R6 3
       43 GETTABLEKS                       R6 R6 K7 ["FFlagAssistantAnimationGenLocalizeStrings"]
       45 JUMPIFNOT                        R6 ; [+5]
       46 GETUPVAL                         R6 4
       47 GETTABLEKS                       R7 R3 K6 ["generationFailure"]
       49 GETTABLE                         R5 R6 R7
       50 JUMP                             ; [+8]
       51 GETUPVAL                         R5 5
       52 GETTABLEKS                       R5 R5 K8 ["getFailureMessage"]
       54 GETTABLEKS                       R6 R3 K6 ["generationFailure"]
       56 CALL                             R5 1 1
       57 JUMP                             ; [+1]
       58 LOADNIL                          R5
       59 DUPTABLE                         R6 K13 [{"buttons", "submitText", "isSubmitDisabled", "warning"}]
       60 NEWTABLE                         R7 0 1
       62 DUPTABLE                         R8 K19 [{["id"] = "generateUpscale", ["text"], ["isDisabled"], ["isLoading"]}]
       63 DUPTABLE                         R9 K24 [{["namespace"] = "AnimationGen", ["key"] = "InputGenerate"}]
       64 SETTABLEKS                       R9 R8 K16 ["text"]
       66 LOADB                            R9 1
       67 JUMPIFEQKNIL                     R3 ; [+13]
       69 LOADB                            R9 1
       70 GETTABLEKS                       R10 R3 K25 ["preview"]
       72 JUMPIFNOTEQKS                    R10 K26 ["ready"] ; [+8]
       74 LOADB                            R9 1
       75 JUMPIFEQKS                       R4 K27 ["running"] ; [+5]
       77 JUMPIFEQKS                       R4 K28 ["done"] ; [+2]
       79 LOADB                            R9 0 +1
       80 LOADB                            R9 1
       81 SETTABLEKS                       R9 R8 K17 ["isDisabled"]
       83 JUMPIFEQKS                       R4 K27 ["running"] ; [+2]
       85 LOADB                            R9 0 +1
       86 LOADB                            R9 1
       87 SETTABLEKS                       R9 R8 K18 ["isLoading"]
       89 SETLIST                          R7 R8 1 [1]
       91 SETTABLEKS                       R7 R6 K9 ["buttons"]
       93 GETUPVAL                         R7 6
       94 SETTABLEKS                       R7 R6 K10 ["submitText"]
       96 JUMPIFNOTEQKS                    R4 K28 ["done"] ; [+2]
       98 LOADB                            R7 0 +1
       99 LOADB                            R7 1
      100 SETTABLEKS                       R7 R6 K11 ["isSubmitDisabled"]
      102 SETTABLEKS                       R5 R6 K12 ["warning"]
      104 RETURN                           R6 1
      105 GETUPVAL                         R3 7
      106 JUMPIFEQ                         R2 R3 ; [+4]
      108 GETUPVAL                         R3 8
      109 JUMPIFNOTEQ                      R2 R3 ; [+25]
      111 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
      113 JUMPIFEQKNIL                     R4 ; [+8]
      115 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
      117 GETUPVAL                         R5 0
      118 GETTABLEKS                       R5 R5 K29 ["EditSourceId"]
      120 GETTABLE                         R3 R4 R5
      121 JUMP                             ; [+1]
      122 LOADNIL                          R3
      123 JUMPIFEQKNIL                     R3 ; [+11]
      125 DUPTABLE                         R4 K30 [{"submitText", "isSubmitDisabled"}]
      126 GETUPVAL                         R5 6
      127 SETTABLEKS                       R5 R4 K10 ["submitText"]
      129 GETTABLEKS                       R6 R3 K31 ["hasChanges"]
      131 NOT                              R5 R6
      132 SETTABLEKS                       R5 R4 K11 ["isSubmitDisabled"]
      134 RETURN                           R4 1
      135 NEWTABLE                         R3 0 0
      137 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["GenerationMode"]
        3 GETTABLE                         R2 R0 R3
        4 GETUPVAL                         R3 1
        5 JUMPIFNOTEQ                      R2 R3 ; [+95]
        7 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
        9 JUMPIFEQKNIL                     R4 ; [+8]
       11 GETTABLEKS                       R4 R1 K1 ["rowStatus"]
       13 GETUPVAL                         R5 0
       14 GETTABLEKS                       R5 R5 K2 ["ClipPreview"]
       16 GETTABLE                         R3 R4 R5
       17 JUMP                             ; [+1]
       18 LOADNIL                          R3
       19 JUMPIFEQKNIL                     R3 ; [+7]
       21 GETTABLEKS                       R5 R3 K3 ["generation"]
       23 JUMPIFNOTEQKS                    R5 K4 ["done"] ; [+3]
       25 GETUPVAL                         R4 2
       26 JUMP                             ; [+1]
       27 GETUPVAL                         R4 3
       28 NEWTABLE                         R5 16 0
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K0 ["GenerationMode"]
       33 GETUPVAL                         R7 4
       34 SETTABLE                         R7 R5 R6
       35 GETUPVAL                         R6 0
       36 GETTABLEKS                       R6 R6 K5 ["TextPrompt"]
       38 GETUPVAL                         R7 5
       39 SETTABLE                         R7 R5 R6
       40 GETUPVAL                         R6 0
       41 GETTABLEKS                       R6 R6 K6 ["EditTextPrompt"]
       43 GETUPVAL                         R7 5
       44 SETTABLE                         R7 R5 R6
       45 GETUPVAL                         R6 0
       46 GETTABLEKS                       R6 R6 K7 ["SelectedRigRef"]
       48 GETUPVAL                         R7 4
       49 SETTABLE                         R7 R5 R6
       50 GETUPVAL                         R6 0
       51 GETTABLEKS                       R6 R6 K8 ["Duration"]
       53 GETUPVAL                         R7 5
       54 SETTABLE                         R7 R5 R6
       55 GETUPVAL                         R6 0
       56 GETTABLEKS                       R6 R6 K9 ["EditDuration"]
       58 GETUPVAL                         R7 5
       59 SETTABLE                         R7 R5 R6
       60 GETUPVAL                         R6 0
       61 GETTABLEKS                       R6 R6 K10 ["InputAssetId"]
       63 GETUPVAL                         R7 4
       64 SETTABLE                         R7 R5 R6
       65 GETUPVAL                         R6 0
       66 GETTABLEKS                       R6 R6 K2 ["ClipPreview"]
       68 GETUPVAL                         R7 6
       69 SETTABLE                         R7 R5 R6
       70 GETUPVAL                         R6 0
       71 GETTABLEKS                       R6 R6 K11 ["ArmsReach"]
       73 SETTABLE                         R4 R5 R6
       74 GETUPVAL                         R6 0
       75 GETTABLEKS                       R6 R6 K12 ["LegsReach"]
       77 SETTABLE                         R4 R5 R6
       78 GETUPVAL                         R6 0
       79 GETTABLEKS                       R6 R6 K13 ["EditSourceId"]
       81 GETUPVAL                         R7 5
       82 SETTABLE                         R7 R5 R6
       83 GETUPVAL                         R6 0
       84 GETTABLEKS                       R6 R6 K14 ["EditSourceDuration"]
       86 GETUPVAL                         R7 5
       87 SETTABLE                         R7 R5 R6
       88 GETUPVAL                         R6 0
       89 GETTABLEKS                       R6 R6 K15 ["R6Blend"]
       91 SETTABLE                         R4 R5 R6
       92 GETUPVAL                         R6 0
       93 GETTABLEKS                       R6 R6 K16 ["UpperBodyBlend"]
       95 SETTABLE                         R4 R5 R6
       96 GETUPVAL                         R6 0
       97 GETTABLEKS                       R6 R6 K17 ["LowerBodyBlend"]
       99 SETTABLE                         R4 R5 R6
      100 RETURN                           R5 1
      101 GETUPVAL                         R3 7
      102 JUMPIFNOTEQ                      R2 R3 ; [+79]
      104 NEWTABLE                         R3 16 0
      106 GETUPVAL                         R4 0
      107 GETTABLEKS                       R4 R4 K0 ["GenerationMode"]
      109 GETUPVAL                         R5 8
      110 SETTABLE                         R5 R3 R4
      111 GETUPVAL                         R4 0
      112 GETTABLEKS                       R4 R4 K5 ["TextPrompt"]
      114 GETUPVAL                         R5 5
      115 SETTABLE                         R5 R3 R4
      116 GETUPVAL                         R4 0
      117 GETTABLEKS                       R4 R4 K6 ["EditTextPrompt"]
      119 GETUPVAL                         R5 4
      120 SETTABLE                         R5 R3 R4
      121 GETUPVAL                         R4 0
      122 GETTABLEKS                       R4 R4 K7 ["SelectedRigRef"]
      124 GETUPVAL                         R5 5
      125 SETTABLE                         R5 R3 R4
      126 GETUPVAL                         R4 0
      127 GETTABLEKS                       R4 R4 K8 ["Duration"]
      129 GETUPVAL                         R5 5
      130 SETTABLE                         R5 R3 R4
      131 GETUPVAL                         R4 0
      132 GETTABLEKS                       R4 R4 K9 ["EditDuration"]
      134 GETUPVAL                         R5 5
      135 SETTABLE                         R5 R3 R4
      136 GETUPVAL                         R4 0
      137 GETTABLEKS                       R4 R4 K10 ["InputAssetId"]
      139 GETUPVAL                         R5 5
      140 SETTABLE                         R5 R3 R4
      141 GETUPVAL                         R4 0
      142 GETTABLEKS                       R4 R4 K2 ["ClipPreview"]
      144 GETUPVAL                         R5 5
      145 SETTABLE                         R5 R3 R4
      146 GETUPVAL                         R4 0
      147 GETTABLEKS                       R4 R4 K11 ["ArmsReach"]
      149 GETUPVAL                         R5 5
      150 SETTABLE                         R5 R3 R4
      151 GETUPVAL                         R4 0
      152 GETTABLEKS                       R4 R4 K12 ["LegsReach"]
      154 GETUPVAL                         R5 5
      155 SETTABLE                         R5 R3 R4
      156 GETUPVAL                         R4 0
      157 GETTABLEKS                       R4 R4 K13 ["EditSourceId"]
      159 GETUPVAL                         R5 6
      160 SETTABLE                         R5 R3 R4
      161 GETUPVAL                         R4 0
      162 GETTABLEKS                       R4 R4 K14 ["EditSourceDuration"]
      164 GETUPVAL                         R5 5
      165 SETTABLE                         R5 R3 R4
      166 GETUPVAL                         R4 0
      167 GETTABLEKS                       R4 R4 K15 ["R6Blend"]
      169 GETUPVAL                         R5 5
      170 SETTABLE                         R5 R3 R4
      171 GETUPVAL                         R4 0
      172 GETTABLEKS                       R4 R4 K16 ["UpperBodyBlend"]
      174 GETUPVAL                         R5 5
      175 SETTABLE                         R5 R3 R4
      176 GETUPVAL                         R4 0
      177 GETTABLEKS                       R4 R4 K17 ["LowerBodyBlend"]
      179 GETUPVAL                         R5 5
      180 SETTABLE                         R5 R3 R4
      181 RETURN                           R3 1
      182 GETUPVAL                         R3 9
      183 JUMPIFNOTEQ                      R2 R3 ; [+79]
      185 NEWTABLE                         R3 16 0
      187 GETUPVAL                         R4 0
      188 GETTABLEKS                       R4 R4 K0 ["GenerationMode"]
      190 GETUPVAL                         R5 8
      191 SETTABLE                         R5 R3 R4
      192 GETUPVAL                         R4 0
      193 GETTABLEKS                       R4 R4 K5 ["TextPrompt"]
      195 GETUPVAL                         R5 5
      196 SETTABLE                         R5 R3 R4
      197 GETUPVAL                         R4 0
      198 GETTABLEKS                       R4 R4 K6 ["EditTextPrompt"]
      200 GETUPVAL                         R5 5
      201 SETTABLE                         R5 R3 R4
      202 GETUPVAL                         R4 0
      203 GETTABLEKS                       R4 R4 K7 ["SelectedRigRef"]
      205 GETUPVAL                         R5 5
      206 SETTABLE                         R5 R3 R4
      207 GETUPVAL                         R4 0
      208 GETTABLEKS                       R4 R4 K8 ["Duration"]
      210 GETUPVAL                         R5 5
      211 SETTABLE                         R5 R3 R4
      212 GETUPVAL                         R4 0
      213 GETTABLEKS                       R4 R4 K9 ["EditDuration"]
      215 GETUPVAL                         R5 5
      216 SETTABLE                         R5 R3 R4
      217 GETUPVAL                         R4 0
      218 GETTABLEKS                       R4 R4 K10 ["InputAssetId"]
      220 GETUPVAL                         R5 5
      221 SETTABLE                         R5 R3 R4
      222 GETUPVAL                         R4 0
      223 GETTABLEKS                       R4 R4 K2 ["ClipPreview"]
      225 GETUPVAL                         R5 5
      226 SETTABLE                         R5 R3 R4
      227 GETUPVAL                         R4 0
      228 GETTABLEKS                       R4 R4 K11 ["ArmsReach"]
      230 GETUPVAL                         R5 5
      231 SETTABLE                         R5 R3 R4
      232 GETUPVAL                         R4 0
      233 GETTABLEKS                       R4 R4 K12 ["LegsReach"]
      235 GETUPVAL                         R5 5
      236 SETTABLE                         R5 R3 R4
      237 GETUPVAL                         R4 0
      238 GETTABLEKS                       R4 R4 K13 ["EditSourceId"]
      240 GETUPVAL                         R5 6
      241 SETTABLE                         R5 R3 R4
      242 GETUPVAL                         R4 0
      243 GETTABLEKS                       R4 R4 K14 ["EditSourceDuration"]
      245 GETUPVAL                         R5 5
      246 SETTABLE                         R5 R3 R4
      247 GETUPVAL                         R4 0
      248 GETTABLEKS                       R4 R4 K15 ["R6Blend"]
      250 GETUPVAL                         R5 5
      251 SETTABLE                         R5 R3 R4
      252 GETUPVAL                         R4 0
      253 GETTABLEKS                       R4 R4 K16 ["UpperBodyBlend"]
      255 GETUPVAL                         R5 5
      256 SETTABLE                         R5 R3 R4
      257 GETUPVAL                         R4 0
      258 GETTABLEKS                       R4 R4 K17 ["LowerBodyBlend"]
      260 GETUPVAL                         R5 5
      261 SETTABLE                         R5 R3 R4
      262 RETURN                           R3 1
      263 NEWTABLE                         R3 16 0
      265 GETUPVAL                         R4 0
      266 GETTABLEKS                       R4 R4 K0 ["GenerationMode"]
      268 GETUPVAL                         R5 4
      269 SETTABLE                         R5 R3 R4
      270 GETUPVAL                         R4 0
      271 GETTABLEKS                       R4 R4 K5 ["TextPrompt"]
      273 GETUPVAL                         R5 4
      274 SETTABLE                         R5 R3 R4
      275 GETUPVAL                         R4 0
      276 GETTABLEKS                       R4 R4 K6 ["EditTextPrompt"]
      278 GETUPVAL                         R5 5
      279 SETTABLE                         R5 R3 R4
      280 GETUPVAL                         R4 0
      281 GETTABLEKS                       R4 R4 K7 ["SelectedRigRef"]
      283 GETUPVAL                         R5 4
      284 SETTABLE                         R5 R3 R4
      285 GETUPVAL                         R4 0
      286 GETTABLEKS                       R4 R4 K8 ["Duration"]
      288 GETUPVAL                         R5 4
      289 SETTABLE                         R5 R3 R4
      290 GETUPVAL                         R4 0
      291 GETTABLEKS                       R4 R4 K9 ["EditDuration"]
      293 GETUPVAL                         R5 5
      294 SETTABLE                         R5 R3 R4
      295 GETUPVAL                         R4 0
      296 GETTABLEKS                       R4 R4 K10 ["InputAssetId"]
      298 GETUPVAL                         R5 5
      299 SETTABLE                         R5 R3 R4
      300 GETUPVAL                         R4 0
      301 GETTABLEKS                       R4 R4 K2 ["ClipPreview"]
      303 GETUPVAL                         R5 5
      304 SETTABLE                         R5 R3 R4
      305 GETUPVAL                         R4 0
      306 GETTABLEKS                       R4 R4 K11 ["ArmsReach"]
      308 GETUPVAL                         R5 5
      309 SETTABLE                         R5 R3 R4
      310 GETUPVAL                         R4 0
      311 GETTABLEKS                       R4 R4 K12 ["LegsReach"]
      313 GETUPVAL                         R5 5
      314 SETTABLE                         R5 R3 R4
      315 GETUPVAL                         R4 0
      316 GETTABLEKS                       R4 R4 K13 ["EditSourceId"]
      318 GETUPVAL                         R5 5
      319 SETTABLE                         R5 R3 R4
      320 GETUPVAL                         R4 0
      321 GETTABLEKS                       R4 R4 K14 ["EditSourceDuration"]
      323 GETUPVAL                         R5 5
      324 SETTABLE                         R5 R3 R4
      325 GETUPVAL                         R4 0
      326 GETTABLEKS                       R4 R4 K15 ["R6Blend"]
      328 GETUPVAL                         R5 5
      329 SETTABLE                         R5 R3 R4
      330 GETUPVAL                         R4 0
      331 GETTABLEKS                       R4 R4 K16 ["UpperBodyBlend"]
      333 GETUPVAL                         R5 5
      334 SETTABLE                         R5 R3 R4
      335 GETUPVAL                         R4 0
      336 GETTABLEKS                       R4 R4 K17 ["LowerBodyBlend"]
      338 GETUPVAL                         R5 5
      339 SETTABLE                         R5 R3 R4
      340 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["Pipeline"]
        3 GETTABLE                         R3 R0 R4
        4 JUMPIFEQKS                       R3 K1 ["ChooseStages"] ; [+3]
        6 GETUPVAL                         R2 1
        7 JUMP                             ; [+12]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K2 ["RigType"]
       11 GETTABLE                         R3 R0 R4
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K3 ["NonHumanoid"]
       15 JUMPIFNOTEQ                      R3 R4 ; [+3]
       17 GETUPVAL                         R2 3
       18 JUMP                             ; [+1]
       19 GETUPVAL                         R2 4
       20 NEWTABLE                         R3 8 0
       22 GETUPVAL                         R4 0
       23 GETTABLEKS                       R4 R4 K4 ["ReduceTriangles"]
       25 GETUPVAL                         R7 0
       26 GETTABLEKS                       R7 R7 K5 ["SetupType"]
       28 GETTABLE                         R6 R0 R7
       29 JUMPIFNOTEQKS                    R6 K6 ["Development"] ; [+3]
       31 GETUPVAL                         R5 4
       32 JUMP                             ; [+1]
       33 GETUPVAL                         R5 1
       34 SETTABLE                         R5 R3 R4
       35 GETUPVAL                         R4 0
       36 GETTABLEKS                       R4 R4 K7 ["StageCaging"]
       38 SETTABLE                         R2 R3 R4
       39 GETUPVAL                         R4 0
       40 GETTABLEKS                       R4 R4 K8 ["StageR15Split"]
       42 SETTABLE                         R2 R3 R4
       43 GETUPVAL                         R4 0
       44 GETTABLEKS                       R4 R4 K9 ["StageFACSShim"]
       46 SETTABLE                         R2 R3 R4
       47 GETUPVAL                         R4 0
       48 GETTABLEKS                       R4 R4 K10 ["StageImproveFacialCaging"]
       50 SETTABLE                         R2 R3 R4
       51 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["PromptMode"]
        3 GETTABLE                         R2 R0 R3
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["Image"]
        7 JUMPIFNOTEQ                      R2 R3 ; [+29]
        9 NEWTABLE                         R2 8 0
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K2 ["TextPrompt"]
       14 GETUPVAL                         R4 2
       15 SETTABLE                         R4 R2 R3
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K3 ["TextPartNames"]
       19 GETUPVAL                         R4 2
       20 SETTABLE                         R4 R2 R3
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K4 ["HintImage"]
       24 GETUPVAL                         R4 3
       25 SETTABLE                         R4 R2 R3
       26 GETUPVAL                         R3 0
       27 GETTABLEKS                       R3 R3 K5 ["ImagePartNames"]
       29 GETUPVAL                         R4 3
       30 SETTABLE                         R4 R2 R3
       31 GETUPVAL                         R3 0
       32 GETTABLEKS                       R3 R3 K6 ["SuggestSegmentation"]
       34 DUPTABLE                         R4 K9 [{["interactable"] = False}]
       35 SETTABLE                         R4 R2 R3
       36 RETURN                           R2 1
       37 GETTABLEKS                       R2 R1 K10 ["isSubmitted"]
       39 JUMPIFNOT                        R2 ; [+8]
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R4 R4 K4 ["HintImage"]
       43 GETTABLE                         R3 R0 R4
       44 JUMPIFNOTEQKNIL                  R3 ; [+2]
       46 LOADB                            R2 0 +1
       47 LOADB                            R2 1
       48 NEWTABLE                         R3 8 0
       50 GETUPVAL                         R4 0
       51 GETTABLEKS                       R4 R4 K2 ["TextPrompt"]
       53 GETUPVAL                         R5 3
       54 SETTABLE                         R5 R3 R4
       55 GETUPVAL                         R4 0
       56 GETTABLEKS                       R4 R4 K3 ["TextPartNames"]
       58 GETUPVAL                         R5 3
       59 SETTABLE                         R5 R3 R4
       60 GETUPVAL                         R4 0
       61 GETTABLEKS                       R4 R4 K4 ["HintImage"]
       63 JUMPIFNOT                        R2 ; [+2]
       64 GETUPVAL                         R5 3
       65 JUMP                             ; [+1]
       66 GETUPVAL                         R5 2
       67 SETTABLE                         R5 R3 R4
       68 GETUPVAL                         R4 0
       69 GETTABLEKS                       R4 R4 K5 ["ImagePartNames"]
       71 GETUPVAL                         R5 2
       72 SETTABLE                         R5 R3 R4
       73 GETUPVAL                         R4 0
       74 GETTABLEKS                       R4 R4 K6 ["SuggestSegmentation"]
       76 DUPTABLE                         R5 K12 [{["interactable"] = True}]
       77 SETTABLE                         R5 R3 R4
       78 RETURN                           R3 1

PROTO_6:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 GETUPVAL                         R1 0
        5 JUMPIFNOT                        R1 ; [+6]
        6 GETUPVAL                         R2 0
        7 GETTABLE                         R1 R2 R0
        8 JUMPIFNOT                        R1 ; [+3]
        9 GETUPVAL                         R2 0
       10 GETTABLE                         R1 R2 R0
       11 RETURN                           R1 1
       12 GETUPVAL                         R2 1
       13 GETTABLE                         R1 R2 R0
       14 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["getForm"]
        3 MOVE                             R5 R0
        4 CALL                             R4 1 1
        5 JUMPIFEQKNIL                     R4 ; [+5]
        7 GETTABLEKS                       R5 R4 K1 ["axisResolver"]
        9 JUMPIFNOTEQKNIL                  R5 ; [+2]
       11 RETURN                           R1 1
       12 GETTABLEKS                       R5 R4 K1 ["axisResolver"]
       14 MOVE                             R6 R2
       15 MOVE                             R7 R3
       16 CALL                             R5 2 1
       17 NEWTABLE                         R6 0 0
       19 MOVE                             R7 R1
       20 LOADNIL                          R8
       21 LOADNIL                          R9
       22 FORGPREP                         R7
       23 GETTABLEKS                       R13 R11 K2 ["name"]
       25 GETTABLE                         R12 R5 R13
       26 JUMPIFEQKNIL                     R12 ; [+5]
       28 GETTABLEKS                       R13 R12 K3 ["enabled"]
       30 JUMPIFEQKB                       R13 FALSE ; [+8]
       32 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       34 MOVE                             R14 R6
       35 MOVE                             R15 R11
       36 GETIMPORT                        R13 K6 [table.insert]
       38 CALL                             R13 2 0
       39 FORGLOOP                         R7 2 ; [-17]
       41 RETURN                           R6 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getForm"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+4]
        6 GETTABLEKS                       R4 R2 K1 ["rows"]
        8 GETTABLE                         R3 R4 R1
        9 JUMPIF                           R3 ; [+1]
       10 GETUPVAL                         R3 1
       11 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+2]
        2 NEWTABLE                         R1 0 0
        4 GETTABLEKS                       R2 R0 K0 ["formId"]
        6 SETTABLE                         R0 R1 R2
        7 SETUPVAL                         R1 0
        8 RETURN                           R0 0

PROTO_10:
        0 LOADNIL                          R0
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 16 0
        3 GETIMPORT                        R1 K1 [script]
        5 LOADK                            R3 K2 ["AssistantUI"]
        6 NAMECALL                         R1 R1 K3 ["FindFirstAncestor"]
        8 CALL                             R1 2 1
        9 GETIMPORT                        R2 K5 [require]
       11 GETTABLEKS                       R3 R1 K6 ["Util"]
       13 GETTABLEKS                       R3 R3 K7 ["AnimationGen"]
       15 GETTABLEKS                       R3 R3 K8 ["AnimationGenTypes"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K6 ["Util"]
       22 GETTABLEKS                       R4 R4 K9 ["AskInput"]
       24 GETTABLEKS                       R4 R4 K10 ["AskInputTypes"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K5 [require]
       29 GETTABLEKS                       R5 R1 K11 ["Flags"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R1 K12 ["Parent"]
       36 GETTABLEKS                       R6 R6 K13 ["Gen3dCore"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K5 [require]
       41 GETTABLEKS                       R7 R1 K6 ["Util"]
       43 GETTABLEKS                       R7 R7 K14 ["MeshGen"]
       45 GETTABLEKS                       R7 R7 K15 ["MeshGenConstants"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K5 [require]
       50 GETTABLEKS                       R8 R1 K16 ["Components"]
       52 GETTABLEKS                       R8 R8 K17 ["PropertyRows"]
       54 GETTABLEKS                       R8 R8 K18 ["PropertyRowTypes"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K5 [require]
       59 GETTABLEKS                       R9 R1 K6 ["Util"]
       61 GETTABLEKS                       R9 R9 K19 ["LayoutGen"]
       63 GETTABLEKS                       R9 R9 K20 ["SceneBoundsForm"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K5 [require]
       68 GETTABLEKS                       R10 R1 K6 ["Util"]
       70 GETTABLEKS                       R10 R10 K21 ["TextureGen"]
       72 GETTABLEKS                       R10 R10 K22 ["TextureGenTypes"]
       74 CALL                             R9 1 1
       75 GETIMPORT                        R10 K5 [require]
       77 GETTABLEKS                       R11 R1 K23 ["Resources"]
       79 GETTABLEKS                       R11 R11 K24 ["Localization"]
       81 GETTABLEKS                       R11 R11 K25 ["Translator"]
       83 CALL                             R10 1 1
       84 GETTABLEKS                       R11 R5 K26 ["SegmentationEnums"]
       86 GETTABLEKS                       R12 R3 K27 ["RULE_KIND"]
       88 GETTABLEKS                       R13 R7 K28 ["ROW_TYPES"]
       90 GETTABLEKS                       R14 R11 K29 ["PromptMode"]
       92 GETTABLEKS                       R15 R3 K30 ["asRule"]
       94 DUPTABLE                         R16 K32 [{["TextureGen"] = "TextureGen", ["SegmentMesh"] = "SegmentMesh"}]
       95 DUPTABLE                         R17 K34 [{["AnimationGenUpscaleForm"] = "AnimationGenUpscaleForm"}]
       96 DUPTABLE                         R18 K36 [{["LayoutGenSceneBox"] = "LayoutGenSceneBox"}]
       97 NEWTABLE                         R19 0 0
       99 NEWTABLE                         R20 8 0
      101 DUPTABLE                         R21 K67 [{["GenerationMode"] = "generationMode", ["TextPrompt"] = "textPrompt", ["EditTextPrompt"] = "editTextPrompt", ["SelectedRigRef"] = "selectedRigRef", ["Duration"] = "duration", ["EditDuration"] = "editDuration", ["InputAssetId"] = "inputAssetId", ["ClipPreview"] = "clipPreview", ["ArmsReach"] = "armsReach", ["LegsReach"] = "legsReach", ["EditSourceId"] = "editSourceId", ["EditSourceDuration"] = "editSourceDuration", ["R6Blend"] = "r6Blend", ["UpperBodyBlend"] = "upperBodyBlend", ["LowerBodyBlend"] = "lowerBodyBlend"}]
      102 GETTABLEKS                       R22 R2 K68 ["GenerationModes"]
      104 GETTABLEKS                       R22 R22 K69 ["New"]
      106 GETTABLEKS                       R23 R2 K68 ["GenerationModes"]
      108 GETTABLEKS                       R23 R23 K70 ["Upscale"]
      110 GETTABLEKS                       R24 R2 K68 ["GenerationModes"]
      112 GETTABLEKS                       R24 R24 K71 ["EditNew"]
      114 GETTABLEKS                       R25 R2 K68 ["GenerationModes"]
      116 GETTABLEKS                       R25 R25 K72 ["EditUpscale"]
      118 GETTABLEKS                       R26 R2 K73 ["FailureReasons"]
      120 DUPTABLE                         R27 K77 [{["visible"] = True, ["enabled"] = True}]
      121 DUPTABLE                         R28 K79 [{["visible"] = False, ["enabled"] = False}]
      122 DUPTABLE                         R29 K80 [{["visible"] = False, ["enabled"] = True}]
      123 DUPTABLE                         R30 K81 [{["visible"] = True, ["enabled"] = False}]
      124 DUPTABLE                         R31 K83 [{["visible"] = True, ["enabled"] = True, ["interactable"] = True}]
      125 DUPTABLE                         R32 K84 [{["visible"] = True, ["enabled"] = True, ["interactable"] = False}]
      126 DUPTABLE                         R33 K87 [{["GenerateUpscale"] = "generateUpscale"}]
      127 DUPTABLE                         R34 K91 [{["namespace"] = "AskInput", ["key"] = "SubmitButton"}]
      128 DUPTABLE                         R35 K93 [{["namespace"] = "AnimationGen", ["key"] = "ModeEdit"}]
      129 NEWTABLE                         R36 4 0
      131 DUPTABLE                         R37 K95 [{["namespace"] = "AnimationGen", ["key"] = "ModeNew"}]
      132 SETTABLE                         R37 R36 R22
      133 DUPTABLE                         R37 K97 [{["namespace"] = "AnimationGen", ["key"] = "ModeUpscale"}]
      134 SETTABLE                         R37 R36 R23
      135 GETTABLEKS                       R38 R4 K98 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      137 JUMPIFNOT                        R38 ; [+2]
      138 MOVE                             R37 R35
      139 JUMP                             ; [+1]
      140 LOADK                            R37 K99 ["Edit New"]
      141 SETTABLE                         R37 R36 R24
      142 GETTABLEKS                       R38 R4 K98 ["FFlagAssistantAnimationGenRemoveEditFormPrompt"]
      144 JUMPIFNOT                        R38 ; [+2]
      145 MOVE                             R37 R35
      146 JUMP                             ; [+1]
      147 LOADK                            R37 K100 ["Edit Upscale"]
      148 SETTABLE                         R37 R36 R25
      149 DUPTABLE                         R37 K104 [{"NotR6", "UnsupportedClipType", "LoadFailed"}]
      150 GETTABLEKS                       R39 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      152 JUMPIFNOT                        R39 ; [+2]
      153 DUPTABLE                         R38 K107 [{["namespace"] = "AnimationGen", ["key"] = "PreviewNotR6"}]
      154 JUMP                             ; [+1]
      155 LOADK                            R38 K108 ["Preview supports R6 clips only."]
      156 SETTABLEKS                       R38 R37 K101 ["NotR6"]
      158 GETTABLEKS                       R39 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      160 JUMPIFNOT                        R39 ; [+2]
      161 DUPTABLE                         R38 K110 [{["namespace"] = "AnimationGen", ["key"] = "PreviewUnsupportedClipType"}]
      162 JUMP                             ; [+1]
      163 LOADK                            R38 K111 ["This animation type can't be previewed or upscaled."]
      164 SETTABLEKS                       R38 R37 K102 ["UnsupportedClipType"]
      166 GETTABLEKS                       R39 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      168 JUMPIFNOT                        R39 ; [+2]
      169 DUPTABLE                         R38 K113 [{["namespace"] = "AnimationGen", ["key"] = "PreviewLoadFailed"}]
      170 JUMP                             ; [+1]
      171 LOADK                            R38 K114 ["Couldn't load this clip for preview."]
      172 SETTABLEKS                       R38 R37 K103 ["LoadFailed"]
      174 NEWTABLE                         R38 8 0
      176 GETTABLEKS                       R39 R26 K115 ["NoPromptProvided"]
      178 DUPTABLE                         R40 K116 [{["namespace"] = "AnimationGen", ["key"] = "NoPromptProvided"}]
      179 SETTABLE                         R40 R38 R39
      180 GETTABLEKS                       R39 R26 K117 ["GenerationFailed"]
      182 DUPTABLE                         R40 K118 [{["namespace"] = "AnimationGen", ["key"] = "GenerationFailed"}]
      183 SETTABLE                         R40 R38 R39
      184 GETTABLEKS                       R39 R26 K119 ["RigInsertFailed"]
      186 DUPTABLE                         R40 K120 [{["namespace"] = "AnimationGen", ["key"] = "RigInsertFailed"}]
      187 SETTABLE                         R40 R38 R39
      188 GETTABLEKS                       R39 R26 K121 ["RigNotFound"]
      190 DUPTABLE                         R40 K122 [{["namespace"] = "AnimationGen", ["key"] = "RigNotFound"}]
      191 SETTABLE                         R40 R38 R39
      192 GETTABLEKS                       R39 R26 K123 ["InputClipNotR6"]
      194 DUPTABLE                         R40 K124 [{["namespace"] = "AnimationGen", ["key"] = "InputClipNotR6"}]
      195 SETTABLE                         R40 R38 R39
      196 GETTABLEKS                       R39 R26 K125 ["InputClipLoadFailed"]
      198 DUPTABLE                         R40 K126 [{["namespace"] = "AnimationGen", ["key"] = "InputClipLoadFailed"}]
      199 SETTABLE                         R40 R38 R39
      200 GETTABLEKS                       R39 R26 K127 ["InputClipConversionFailed"]
      202 DUPTABLE                         R40 K128 [{["namespace"] = "AnimationGen", ["key"] = "InputClipConversionFailed"}]
      203 SETTABLE                         R40 R38 R39
      204 GETTABLEKS                       R39 R26 K129 ["EditSourceNotFound"]
      206 DUPTABLE                         R40 K130 [{["namespace"] = "AnimationGen", ["key"] = "EditSourceNotFound"}]
      207 SETTABLE                         R40 R38 R39
      208 DUPCLOSURE                       R39 K131 [PROTO_0]
      209 CAPTURE                          VAL R21
      210 DUPTABLE                         R40 K142 [{["formId"] = "generate_animation", ["heading"] = "/generate_animation", ["headingResolver"], ["row"], ["confirmButton"], ["footerResolver"], ["axisResolver"], ["rows"]}]
      211 DUPCLOSURE                       R41 K143 [PROTO_1]
      212 CAPTURE                          VAL R21
      213 CAPTURE                          VAL R4
      214 CAPTURE                          VAL R2
      215 CAPTURE                          VAL R10
      216 CAPTURE                          VAL R24
      217 CAPTURE                          VAL R25
      218 SETTABLEKS                       R41 R40 K136 ["headingResolver"]
      220 SETTABLEKS                       R21 R40 K137 ["row"]
      222 DUPTABLE                         R41 K145 [{["namespace"] = "AnimationGen", ["key"] = "InputGenerate"}]
      223 SETTABLEKS                       R41 R40 K138 ["confirmButton"]
      225 DUPCLOSURE                       R41 K146 [PROTO_2]
      226 CAPTURE                          VAL R21
      227 CAPTURE                          VAL R23
      228 CAPTURE                          VAL R37
      229 CAPTURE                          VAL R4
      230 CAPTURE                          VAL R38
      231 CAPTURE                          VAL R2
      232 CAPTURE                          VAL R34
      233 CAPTURE                          VAL R24
      234 CAPTURE                          VAL R25
      235 SETTABLEKS                       R41 R40 K139 ["footerResolver"]
      237 DUPCLOSURE                       R41 K147 [PROTO_3]
      238 CAPTURE                          VAL R21
      239 CAPTURE                          VAL R23
      240 CAPTURE                          VAL R31
      241 CAPTURE                          VAL R32
      242 CAPTURE                          VAL R27
      243 CAPTURE                          VAL R28
      244 CAPTURE                          VAL R30
      245 CAPTURE                          VAL R24
      246 CAPTURE                          VAL R29
      247 CAPTURE                          VAL R25
      248 SETTABLEKS                       R41 R40 K140 ["axisResolver"]
      250 NEWTABLE                         R41 16 0
      252 GETTABLEKS                       R42 R21 K37 ["GenerationMode"]
      254 DUPTABLE                         R43 K150 [{"label", "optionLabels"}]
      255 DUPTABLE                         R44 K151 [{["namespace"] = "AnimationGen", ["key"] = "GenerationMode"}]
      256 SETTABLEKS                       R44 R43 K148 ["label"]
      258 SETTABLEKS                       R36 R43 K149 ["optionLabels"]
      260 SETTABLE                         R43 R41 R42
      261 GETTABLEKS                       R42 R21 K39 ["TextPrompt"]
      263 DUPTABLE                         R43 K154 [{["label"], ["multiLine"] = True, ["requirementMessage"]}]
      264 DUPTABLE                         R44 K156 [{["namespace"] = "AnimationGen", ["key"] = "Prompt"}]
      265 SETTABLEKS                       R44 R43 K148 ["label"]
      267 DUPTABLE                         R44 K158 [{["namespace"] = "AnimationGen", ["key"] = "TextPromptRequired"}]
      268 SETTABLEKS                       R44 R43 K153 ["requirementMessage"]
      270 SETTABLE                         R43 R41 R42
      271 GETTABLEKS                       R42 R21 K41 ["EditTextPrompt"]
      273 DUPTABLE                         R43 K159 [{["label"], ["multiLine"] = True}]
      274 DUPTABLE                         R44 K156 [{["namespace"] = "AnimationGen", ["key"] = "Prompt"}]
      275 SETTABLEKS                       R44 R43 K148 ["label"]
      277 SETTABLE                         R43 R41 R42
      278 GETTABLEKS                       R42 R21 K47 ["EditDuration"]
      280 DUPTABLE                         R43 K161 [{["internal"] = True}]
      281 SETTABLE                         R43 R41 R42
      282 GETTABLEKS                       R42 R21 K43 ["SelectedRigRef"]
      284 DUPTABLE                         R43 K163 [{["label"], ["shouldSelectModel"] = True}]
      285 DUPTABLE                         R44 K165 [{["namespace"] = "AnimationGen", ["key"] = "InputRig"}]
      286 SETTABLEKS                       R44 R43 K148 ["label"]
      288 SETTABLE                         R43 R41 R42
      289 GETTABLEKS                       R42 R21 K45 ["Duration"]
      291 DUPTABLE                         R43 K166 [{"label"}]
      292 DUPTABLE                         R44 K168 [{["namespace"] = "AnimationGen", ["key"] = "InputDuration"}]
      293 SETTABLEKS                       R44 R43 K148 ["label"]
      295 SETTABLE                         R43 R41 R42
      296 GETTABLEKS                       R42 R21 K49 ["InputAssetId"]
      298 DUPTABLE                         R43 K170 [{"label", "renderer", "requirementMessage"}]
      299 DUPTABLE                         R44 K172 [{["namespace"] = "AnimationGen", ["key"] = "AnimationClip"}]
      300 SETTABLEKS                       R44 R43 K148 ["label"]
      302 GETTABLEKS                       R44 R13 K173 ["Content"]
      304 SETTABLEKS                       R44 R43 K169 ["renderer"]
      306 DUPTABLE                         R44 K175 [{["namespace"] = "AnimationGen", ["key"] = "AnimationClipRequired"}]
      307 SETTABLEKS                       R44 R43 K153 ["requirementMessage"]
      309 SETTABLE                         R43 R41 R42
      310 GETTABLEKS                       R42 R21 K51 ["ClipPreview"]
      312 DUPTABLE                         R43 K179 [{["renderer"], ["clipRowName"], ["rigRowName"], ["generateButtonId"] = "generateUpscale"}]
      313 GETTABLEKS                       R44 R13 K51 ["ClipPreview"]
      315 SETTABLEKS                       R44 R43 K169 ["renderer"]
      317 GETTABLEKS                       R44 R21 K49 ["InputAssetId"]
      319 SETTABLEKS                       R44 R43 K176 ["clipRowName"]
      321 GETTABLEKS                       R44 R21 K43 ["SelectedRigRef"]
      323 SETTABLEKS                       R44 R43 K177 ["rigRowName"]
      325 SETTABLE                         R43 R41 R42
      326 GETTABLEKS                       R42 R21 K53 ["ArmsReach"]
      328 DUPTABLE                         R43 K188 [{["label"], ["renderer"], ["scrubbable"] = True, ["step"] = 0.25, ["precision"] = 0, ["suffix"] = "%", ["valueChangedAction"]}]
      329 GETTABLEKS                       R45 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      331 JUMPIFNOT                        R45 ; [+2]
      332 DUPTABLE                         R44 K190 [{["namespace"] = "AnimationGen", ["key"] = "ArmsBending"}]
      333 JUMP                             ; [+1]
      334 LOADK                            R44 K191 ["Arms Bending"]
      335 SETTABLEKS                       R44 R43 K148 ["label"]
      337 GETTABLEKS                       R44 R13 K192 ["NumberInput"]
      339 SETTABLEKS                       R44 R43 K169 ["renderer"]
      341 GETTABLEKS                       R44 R17 K33 ["AnimationGenUpscaleForm"]
      343 SETTABLEKS                       R44 R43 K187 ["valueChangedAction"]
      345 SETTABLE                         R43 R41 R42
      346 GETTABLEKS                       R42 R21 K55 ["LegsReach"]
      348 DUPTABLE                         R43 K188 [{["label"], ["renderer"], ["scrubbable"] = True, ["step"] = 0.25, ["precision"] = 0, ["suffix"] = "%", ["valueChangedAction"]}]
      349 GETTABLEKS                       R45 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      351 JUMPIFNOT                        R45 ; [+2]
      352 DUPTABLE                         R44 K194 [{["namespace"] = "AnimationGen", ["key"] = "LegsBending"}]
      353 JUMP                             ; [+1]
      354 LOADK                            R44 K195 ["Legs Bending"]
      355 SETTABLEKS                       R44 R43 K148 ["label"]
      357 GETTABLEKS                       R44 R13 K192 ["NumberInput"]
      359 SETTABLEKS                       R44 R43 K169 ["renderer"]
      361 GETTABLEKS                       R44 R17 K33 ["AnimationGenUpscaleForm"]
      363 SETTABLEKS                       R44 R43 K187 ["valueChangedAction"]
      365 SETTABLE                         R43 R41 R42
      366 GETTABLEKS                       R42 R21 K57 ["EditSourceId"]
      368 DUPTABLE                         R43 K197 [{"renderer", "durationRowName"}]
      369 GETTABLEKS                       R44 R13 K198 ["EditScrubbar"]
      371 SETTABLEKS                       R44 R43 K169 ["renderer"]
      373 GETTABLEKS                       R44 R21 K59 ["EditSourceDuration"]
      375 SETTABLEKS                       R44 R43 K196 ["durationRowName"]
      377 SETTABLE                         R43 R41 R42
      378 GETTABLEKS                       R42 R21 K59 ["EditSourceDuration"]
      380 DUPTABLE                         R43 K161 [{["internal"] = True}]
      381 SETTABLE                         R43 R41 R42
      382 GETTABLEKS                       R42 R21 K61 ["R6Blend"]
      384 DUPTABLE                         R43 K188 [{["label"], ["renderer"], ["scrubbable"] = True, ["step"] = 0.25, ["precision"] = 0, ["suffix"] = "%", ["valueChangedAction"]}]
      385 GETTABLEKS                       R45 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      387 JUMPIFNOT                        R45 ; [+2]
      388 DUPTABLE                         R44 K200 [{["namespace"] = "AnimationGen", ["key"] = "BlendWithR6"}]
      389 JUMP                             ; [+1]
      390 LOADK                            R44 K201 ["Blend with R6"]
      391 SETTABLEKS                       R44 R43 K148 ["label"]
      393 GETTABLEKS                       R44 R13 K192 ["NumberInput"]
      395 SETTABLEKS                       R44 R43 K169 ["renderer"]
      397 GETTABLEKS                       R44 R17 K33 ["AnimationGenUpscaleForm"]
      399 SETTABLEKS                       R44 R43 K187 ["valueChangedAction"]
      401 SETTABLE                         R43 R41 R42
      402 GETTABLEKS                       R42 R21 K63 ["UpperBodyBlend"]
      404 DUPTABLE                         R43 K203 [{["label"], ["parentRow"], ["renderer"], ["scrubbable"] = True, ["step"] = 0.25, ["precision"] = 0, ["suffix"] = "%", ["valueChangedAction"]}]
      405 GETTABLEKS                       R45 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      407 JUMPIFNOT                        R45 ; [+2]
      408 DUPTABLE                         R44 K204 [{["namespace"] = "AnimationGen", ["key"] = "UpperBodyBlend"}]
      409 JUMP                             ; [+1]
      410 LOADK                            R44 K205 ["Upper Body Blend"]
      411 SETTABLEKS                       R44 R43 K148 ["label"]
      413 GETTABLEKS                       R44 R21 K61 ["R6Blend"]
      415 SETTABLEKS                       R44 R43 K202 ["parentRow"]
      417 GETTABLEKS                       R44 R13 K192 ["NumberInput"]
      419 SETTABLEKS                       R44 R43 K169 ["renderer"]
      421 GETTABLEKS                       R44 R17 K33 ["AnimationGenUpscaleForm"]
      423 SETTABLEKS                       R44 R43 K187 ["valueChangedAction"]
      425 SETTABLE                         R43 R41 R42
      426 GETTABLEKS                       R42 R21 K65 ["LowerBodyBlend"]
      428 DUPTABLE                         R43 K203 [{["label"], ["parentRow"], ["renderer"], ["scrubbable"] = True, ["step"] = 0.25, ["precision"] = 0, ["suffix"] = "%", ["valueChangedAction"]}]
      429 GETTABLEKS                       R45 R4 K105 ["FFlagAssistantAnimationGenLocalizeStrings"]
      431 JUMPIFNOT                        R45 ; [+2]
      432 DUPTABLE                         R44 K206 [{["namespace"] = "AnimationGen", ["key"] = "LowerBodyBlend"}]
      433 JUMP                             ; [+1]
      434 LOADK                            R44 K207 ["Lower Body Blend"]
      435 SETTABLEKS                       R44 R43 K148 ["label"]
      437 GETTABLEKS                       R44 R21 K61 ["R6Blend"]
      439 SETTABLEKS                       R44 R43 K202 ["parentRow"]
      441 GETTABLEKS                       R44 R13 K192 ["NumberInput"]
      443 SETTABLEKS                       R44 R43 K169 ["renderer"]
      445 GETTABLEKS                       R44 R17 K33 ["AnimationGenUpscaleForm"]
      447 SETTABLEKS                       R44 R43 K187 ["valueChangedAction"]
      449 SETTABLE                         R43 R41 R42
      450 SETTABLEKS                       R41 R40 K141 ["rows"]
      452 SETTABLEKS                       R40 R20 K7 ["AnimationGen"]
      454 DUPTABLE                         R21 K234 [{["SelectedModelRef"] = "selectedModelRef", ["SetupType"] = "setup_type", ["R15Plus"] = "r15_plus", ["AlignFrontAngle"] = "align_front_angle", ["DecalToDynamicHead"] = "decal_to_dynamic_head", ["RigType"] = "rig_type", ["EnableAdditionalHeadProcessing"] = "enable_additional_head_processing", ["ReduceTriangles"] = "reduce_triangles", ["Pipeline"] = "pipeline", ["StageCaging"] = "stage_caging", ["StageR15Split"] = "stage_r15_split", ["StageFACSShim"] = "stage_facs_shim", ["StageImproveFacialCaging"] = "stage_improve_facial_caging"}]
      455 DUPTABLE                         R22 K237 [{["Platform"] = "Platform", ["Development"] = "Development"}]
      456 GETIMPORT                        R23 K240 [table.freeze]
      458 DUPTABLE                         R24 K244 [{["Standard"] = "Standard", ["AdditionalJoints"] = "AdditionalJoints", ["NonHumanoid"] = "NonHumanoid"}]
      459 CALL                             R23 1 1
      460 SETTABLEKS                       R23 R0 K245 ["AvatarAutoSetupRigType"]
      462 DUPTABLE                         R24 K248 [{["FullSetup"] = "FullSetup", ["ChooseStages"] = "ChooseStages"}]
      463 DUPTABLE                         R25 K77 [{["visible"] = True, ["enabled"] = True}]
      464 DUPTABLE                         R26 K81 [{["visible"] = True, ["enabled"] = False}]
      465 DUPTABLE                         R27 K79 [{["visible"] = False, ["enabled"] = False}]
      466 DUPTABLE                         R28 K251 [{["formId"] = "auto_setup_avatar", ["heading"] = "/auto_setup_avatar", ["row"], ["confirmButton"], ["axisResolver"], ["rows"]}]
      467 SETTABLEKS                       R21 R28 K137 ["row"]
      469 DUPTABLE                         R29 K254 [{["namespace"] = "AvatarAutoSetup", ["key"] = "InputSetUpAvatar"}]
      470 SETTABLEKS                       R29 R28 K138 ["confirmButton"]
      472 DUPCLOSURE                       R29 K255 [PROTO_4]
      473 CAPTURE                          VAL R21
      474 CAPTURE                          VAL R27
      475 CAPTURE                          VAL R23
      476 CAPTURE                          VAL R26
      477 CAPTURE                          VAL R25
      478 SETTABLEKS                       R29 R28 K140 ["axisResolver"]
      480 NEWTABLE                         R29 16 0
      482 GETTABLEKS                       R30 R21 K208 ["SelectedModelRef"]
      484 DUPTABLE                         R31 K256 [{["label"], ["shouldSelectModel"] = True, ["requirementMessage"]}]
      485 DUPTABLE                         R32 K258 [{["namespace"] = "AvatarAutoSetup", ["key"] = "InputModel"}]
      486 SETTABLEKS                       R32 R31 K148 ["label"]
      488 DUPTABLE                         R32 K260 [{["namespace"] = "AvatarAutoSetup", ["key"] = "ModelRequired"}]
      489 SETTABLEKS                       R32 R31 K153 ["requirementMessage"]
      491 SETTABLE                         R31 R29 R30
      492 GETTABLEKS                       R30 R21 K210 ["SetupType"]
      494 DUPTABLE                         R31 K150 [{"label", "optionLabels"}]
      495 DUPTABLE                         R32 K262 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "SetupType"}]
      496 SETTABLEKS                       R32 R31 K148 ["label"]
      498 NEWTABLE                         R32 2 0
      500 DUPTABLE                         R33 K264 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "PlatformAvatar"}]
      501 SETTABLEKS                       R33 R32 K235 ["Platform"]
      503 DUPTABLE                         R33 K266 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DevelopmentAvatar"}]
      504 SETTABLEKS                       R33 R32 K236 ["Development"]
      506 SETTABLEKS                       R32 R31 K149 ["optionLabels"]
      508 SETTABLE                         R31 R29 R30
      509 GETTABLEKS                       R30 R21 K212 ["R15Plus"]
      511 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      512 DUPTABLE                         R32 K269 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "R15Plus"}]
      513 SETTABLEKS                       R32 R31 K148 ["label"]
      515 DUPTABLE                         R32 K271 [{"body"}]
      516 DUPTABLE                         R33 K273 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "R15PlusDescription"}]
      517 SETTABLEKS                       R33 R32 K270 ["body"]
      519 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      521 SETTABLE                         R31 R29 R30
      522 GETTABLEKS                       R30 R21 K214 ["AlignFrontAngle"]
      524 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      525 DUPTABLE                         R32 K275 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "AlignFront"}]
      526 SETTABLEKS                       R32 R31 K148 ["label"]
      528 DUPTABLE                         R32 K271 [{"body"}]
      529 DUPTABLE                         R33 K277 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "AlignFrontDescription"}]
      530 SETTABLEKS                       R33 R32 K270 ["body"]
      532 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      534 SETTABLE                         R31 R29 R30
      535 GETTABLEKS                       R30 R21 K216 ["DecalToDynamicHead"]
      537 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      538 DUPTABLE                         R32 K278 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DecalToDynamicHead"}]
      539 SETTABLEKS                       R32 R31 K148 ["label"]
      541 DUPTABLE                         R32 K271 [{"body"}]
      542 DUPTABLE                         R33 K280 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DecalToDynamicHeadDescription"}]
      543 SETTABLEKS                       R33 R32 K270 ["body"]
      545 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      547 SETTABLE                         R31 R29 R30
      548 GETTABLEKS                       R30 R21 K220 ["EnableAdditionalHeadProcessing"]
      550 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      551 DUPTABLE                         R32 K282 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCaging"}]
      552 SETTABLEKS                       R32 R31 K148 ["label"]
      554 DUPTABLE                         R32 K271 [{"body"}]
      555 DUPTABLE                         R33 K284 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCagingDescription"}]
      556 SETTABLEKS                       R33 R32 K270 ["body"]
      558 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      560 SETTABLE                         R31 R29 R30
      561 GETTABLEKS                       R30 R21 K222 ["ReduceTriangles"]
      563 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      564 DUPTABLE                         R32 K285 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "ReduceTriangles"}]
      565 SETTABLEKS                       R32 R31 K148 ["label"]
      567 DUPTABLE                         R32 K271 [{"body"}]
      568 DUPTABLE                         R33 K287 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "ReduceTrianglesDescription"}]
      569 SETTABLEKS                       R33 R32 K270 ["body"]
      571 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      573 SETTABLE                         R31 R29 R30
      574 GETTABLEKS                       R30 R21 K224 ["Pipeline"]
      576 DUPTABLE                         R31 K150 [{"label", "optionLabels"}]
      577 DUPTABLE                         R32 K288 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "Pipeline"}]
      578 SETTABLEKS                       R32 R31 K148 ["label"]
      580 NEWTABLE                         R32 2 0
      582 DUPTABLE                         R33 K289 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FullSetup"}]
      583 SETTABLEKS                       R33 R32 K246 ["FullSetup"]
      585 DUPTABLE                         R33 K290 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "ChooseStages"}]
      586 SETTABLEKS                       R33 R32 K247 ["ChooseStages"]
      588 SETTABLEKS                       R32 R31 K149 ["optionLabels"]
      590 SETTABLE                         R31 R29 R30
      591 GETTABLEKS                       R30 R21 K226 ["StageCaging"]
      593 DUPTABLE                         R31 K166 [{"label"}]
      594 DUPTABLE                         R32 K291 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "StageCaging"}]
      595 SETTABLEKS                       R32 R31 K148 ["label"]
      597 SETTABLE                         R31 R29 R30
      598 GETTABLEKS                       R30 R21 K228 ["StageR15Split"]
      600 DUPTABLE                         R31 K166 [{"label"}]
      601 DUPTABLE                         R32 K292 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "StageR15Split"}]
      602 SETTABLEKS                       R32 R31 K148 ["label"]
      604 SETTABLE                         R31 R29 R30
      605 GETTABLEKS                       R30 R21 K230 ["StageFACSShim"]
      607 DUPTABLE                         R31 K166 [{"label"}]
      608 DUPTABLE                         R32 K293 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "StageFACSShim"}]
      609 SETTABLEKS                       R32 R31 K148 ["label"]
      611 SETTABLE                         R31 R29 R30
      612 GETTABLEKS                       R30 R21 K232 ["StageImproveFacialCaging"]
      614 DUPTABLE                         R31 K268 [{"label", "infoPopover"}]
      615 DUPTABLE                         R32 K282 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCaging"}]
      616 SETTABLEKS                       R32 R31 K148 ["label"]
      618 DUPTABLE                         R32 K271 [{"body"}]
      619 DUPTABLE                         R33 K284 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCagingDescription"}]
      620 SETTABLEKS                       R33 R32 K270 ["body"]
      622 SETTABLEKS                       R32 R31 K267 ["infoPopover"]
      624 SETTABLE                         R31 R29 R30
      625 SETTABLEKS                       R29 R28 K141 ["rows"]
      627 GETTABLEKS                       R29 R4 K294 ["EngineFeatureAvatarAutosetupNonHumanoidRiggingOption"]
      629 JUMPIFNOT                        R29 ; [+25]
      630 GETTABLEKS                       R29 R28 K141 ["rows"]
      632 GETTABLEKS                       R30 R21 K218 ["RigType"]
      634 DUPTABLE                         R31 K150 [{"label", "optionLabels"}]
      635 DUPTABLE                         R32 K295 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "RigType"}]
      636 SETTABLEKS                       R32 R31 K148 ["label"]
      638 NEWTABLE                         R32 4 0
      640 GETTABLEKS                       R33 R23 K241 ["Standard"]
      642 DUPTABLE                         R34 K297 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "R15"}]
      643 SETTABLE                         R34 R32 R33
      644 GETTABLEKS                       R33 R23 K242 ["AdditionalJoints"]
      646 DUPTABLE                         R34 K299 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "AdvancedR15"}]
      647 SETTABLE                         R34 R32 R33
      648 GETTABLEKS                       R33 R23 K243 ["NonHumanoid"]
      650 DUPTABLE                         R34 K301 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "Custom"}]
      651 SETTABLE                         R34 R32 R33
      652 SETTABLEKS                       R32 R31 K149 ["optionLabels"]
      654 SETTABLE                         R31 R29 R30
      655 SETTABLEKS                       R28 R20 K252 ["AvatarAutoSetup"]
      657 DUPTABLE                         R21 K304 [{["TextPrompt"] = "textPrompt", ["ReferenceImage"] = "referenceImage"}]
      658 DUPTABLE                         R22 K307 [{["formId"] = "generate_avatar", ["heading"] = "/generate_avatar", ["row"], ["confirmButton"], ["rows"]}]
      659 SETTABLEKS                       R21 R22 K137 ["row"]
      661 DUPTABLE                         R23 K310 [{["namespace"] = "AvatarGen", ["key"] = "InputGenerateAvatar"}]
      662 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
      664 NEWTABLE                         R23 2 0
      666 GETTABLEKS                       R24 R21 K39 ["TextPrompt"]
      668 DUPTABLE                         R25 K312 [{["label"], ["multiLine"] = True, ["placeholder"], ["requirementMessage"]}]
      669 DUPTABLE                         R26 K314 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      670 SETTABLEKS                       R26 R25 K148 ["label"]
      672 DUPTABLE                         R26 K316 [{["namespace"] = "AvatarGen", ["key"] = "InputPromptPlaceholder"}]
      673 SETTABLEKS                       R26 R25 K311 ["placeholder"]
      675 GETTABLEKS                       R27 R4 K317 ["FFlagAssistantAvatarGenReferenceImage"]
      677 JUMPIFNOT                        R27 ; [+2]
      678 LOADNIL                          R26
      679 JUMP                             ; [+1]
      680 DUPTABLE                         R26 K319 [{["namespace"] = "AvatarGen", ["key"] = "PromptRequired"}]
      681 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
      683 SETTABLE                         R25 R23 R24
      684 GETTABLEKS                       R24 R21 K302 ["ReferenceImage"]
      686 DUPTABLE                         R25 K166 [{"label"}]
      687 DUPTABLE                         R26 K321 [{["namespace"] = "AvatarGen", ["key"] = "InputReferenceImageTitle"}]
      688 SETTABLEKS                       R26 R25 K148 ["label"]
      690 SETTABLE                         R25 R23 R24
      691 SETTABLEKS                       R23 R22 K141 ["rows"]
      693 SETTABLEKS                       R22 R20 K308 ["AvatarGen"]
      695 GETTABLEKS                       R21 R8 K322 ["Row"]
      697 GETTABLEKS                       R22 R8 K323 ["ModelSegment"]
      699 GETTABLEKS                       R23 R5 K324 ["Constants"]
      701 GETTABLEKS                       R23 R23 K325 ["Enums"]
      703 GETTABLEKS                       R23 R23 K326 ["SceneQuality"]
      705 NEWTABLE                         R24 2 0
      707 GETTABLEKS                       R25 R22 K327 ["ProcModels"]
      709 DUPTABLE                         R26 K329 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModels"}]
      710 SETTABLE                         R26 R24 R25
      711 GETTABLEKS                       R25 R22 K330 ["ProcModelsAndMeshes"]
      713 DUPTABLE                         R26 K331 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModelsAndMeshes"}]
      714 SETTABLE                         R26 R24 R25
      715 NEWTABLE                         R25 4 0
      717 GETTABLEKS                       R26 R23 K332 ["Minimal"]
      719 DUPTABLE                         R27 K334 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMinimal"}]
      720 SETTABLE                         R27 R25 R26
      721 GETTABLEKS                       R26 R23 K335 ["Low"]
      723 DUPTABLE                         R27 K337 [{["namespace"] = "GenerateLayout", ["key"] = "QualityLow"}]
      724 SETTABLE                         R27 R25 R26
      725 GETTABLEKS                       R26 R23 K338 ["Medium"]
      727 DUPTABLE                         R27 K340 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMedium"}]
      728 SETTABLE                         R27 R25 R26
      729 GETTABLEKS                       R26 R23 K341 ["High"]
      731 DUPTABLE                         R27 K343 [{["namespace"] = "GenerateLayout", ["key"] = "QualityHigh"}]
      732 SETTABLE                         R27 R25 R26
      733 DUPTABLE                         R26 K346 [{["formId"], ["cancelInFooter"] = True, ["heading"] = "/generate_scene", ["row"], ["confirmButton"], ["rows"]}]
      734 GETTABLEKS                       R27 R8 K347 ["FormId"]
      736 SETTABLEKS                       R27 R26 K132 ["formId"]
      738 SETTABLEKS                       R21 R26 K137 ["row"]
      740 DUPTABLE                         R27 K349 [{["namespace"] = "GenerateLayout", ["key"] = "Generate"}]
      741 SETTABLEKS                       R27 R26 K138 ["confirmButton"]
      743 NEWTABLE                         R27 4 0
      745 GETTABLEKS                       R28 R21 K350 ["Size"]
      747 DUPTABLE                         R29 K353 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      748 DUPTABLE                         R30 K355 [{["namespace"] = "GenerateLayout", ["key"] = "SceneSize"}]
      749 SETTABLEKS                       R30 R29 K148 ["label"]
      751 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      753 SETTABLEKS                       R30 R29 K351 ["liveChannelBridge"]
      755 SETTABLE                         R29 R27 R28
      756 GETTABLEKS                       R28 R21 K356 ["Position"]
      758 DUPTABLE                         R29 K353 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      759 DUPTABLE                         R30 K357 [{["namespace"] = "GenerateLayout", ["key"] = "Position"}]
      760 SETTABLEKS                       R30 R29 K148 ["label"]
      762 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      764 SETTABLEKS                       R30 R29 K351 ["liveChannelBridge"]
      766 SETTABLE                         R29 R27 R28
      767 GETTABLEKS                       R28 R21 K358 ["UseMeshGen"]
      769 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      770 DUPTABLE                         R30 K360 [{["namespace"] = "GenerateLayout", ["key"] = "Models"}]
      771 SETTABLEKS                       R30 R29 K148 ["label"]
      773 SETTABLEKS                       R24 R29 K149 ["optionLabels"]
      775 SETTABLE                         R29 R27 R28
      776 GETTABLEKS                       R28 R21 K361 ["Quality"]
      778 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      779 DUPTABLE                         R30 K362 [{["namespace"] = "GenerateLayout", ["key"] = "Quality"}]
      780 SETTABLEKS                       R30 R29 K148 ["label"]
      782 SETTABLEKS                       R25 R29 K149 ["optionLabels"]
      784 SETTABLE                         R29 R27 R28
      785 SETTABLEKS                       R27 R26 K141 ["rows"]
      787 SETTABLEKS                       R26 R20 K363 ["GenerateSceneBounds"]
      789 DUPTABLE                         R21 K377 [{["PromptMode"] = "promptMode", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["MaxTriangles"] = "maxTriangles", ["TextPartNames"] = "textPartNames", ["ImagePartNames"] = "imagePartNames", ["SuggestSegmentation"] = "suggestSegmentation", ["SelectedInstanceRef"] = "selectedInstanceRef"}]
      790 DUPTABLE                         R22 K77 [{["visible"] = True, ["enabled"] = True}]
      791 DUPTABLE                         R23 K79 [{["visible"] = False, ["enabled"] = False}]
      792 DUPTABLE                         R24 K382 [{["formId"] = "generate_mesh", ["heading"] = "/generate_mesh", ["row"], ["description"], ["confirmButton"], ["axisResolver"], ["imageSelection"], ["rows"]}]
      793 SETTABLEKS                       R21 R24 K137 ["row"]
      795 DUPTABLE                         R25 K384 [{["namespace"] = "MeshGen", ["key"] = "InputDisclaimer"}]
      796 SETTABLEKS                       R25 R24 K380 ["description"]
      798 DUPTABLE                         R25 K386 [{["namespace"] = "MeshGen", ["key"] = "InputGenerateMesh"}]
      799 SETTABLEKS                       R25 R24 K138 ["confirmButton"]
      801 DUPCLOSURE                       R25 K387 [PROTO_5]
      802 CAPTURE                          VAL R21
      803 CAPTURE                          VAL R14
      804 CAPTURE                          VAL R23
      805 CAPTURE                          VAL R22
      806 SETTABLEKS                       R25 R24 K140 ["axisResolver"]
      808 GETTABLEKS                       R26 R4 K388 ["EngineFeatureAssistantGen3dImagePreview"]
      810 JUMPIFNOT                        R26 ; [+31]
      811 DUPTABLE                         R25 K393 [{"promptKey", "wizardMode", "model", "segmentationFold"}]
      812 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      814 SETTABLEKS                       R26 R25 K389 ["promptKey"]
      816 GETTABLEKS                       R26 R4 K394 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
      818 SETTABLEKS                       R26 R25 K390 ["wizardMode"]
      820 GETTABLEKS                       R26 R4 K395 ["FStringAssistantMeshGenImageGenModelOverride"]
      822 SETTABLEKS                       R26 R25 K391 ["model"]
      824 DUPTABLE                         R26 K399 [{"kind", "partNamesKey", "suggestKey"}]
      825 GETTABLEKS                       R27 R3 K400 ["SEGMENTATION_FOLD_KIND"]
      827 GETTABLEKS                       R27 R27 K401 ["Gen3D"]
      829 SETTABLEKS                       R27 R26 K396 ["kind"]
      831 GETTABLEKS                       R27 R21 K369 ["TextPartNames"]
      833 SETTABLEKS                       R27 R26 K397 ["partNamesKey"]
      835 GETTABLEKS                       R27 R21 K373 ["SuggestSegmentation"]
      837 SETTABLEKS                       R27 R26 K398 ["suggestKey"]
      839 SETTABLEKS                       R26 R25 K392 ["segmentationFold"]
      841 JUMP                             ; [+1]
      842 LOADNIL                          R25
      843 SETTABLEKS                       R25 R24 K381 ["imageSelection"]
      845 NEWTABLE                         R25 8 0
      847 GETTABLEKS                       R26 R21 K29 ["PromptMode"]
      849 DUPTABLE                         R27 K403 [{"label", "optionLabels", "optionBadges"}]
      850 DUPTABLE                         R28 K405 [{["namespace"] = "MeshGen", ["key"] = "InputPromptModeTitle"}]
      851 SETTABLEKS                       R28 R27 K148 ["label"]
      853 NEWTABLE                         R28 2 0
      855 GETTABLEKS                       R29 R14 K406 ["Text"]
      857 DUPTABLE                         R30 K409 [{["namespace"] = "Gen3d", ["key"] = "PromptModeText"}]
      858 SETTABLE                         R30 R28 R29
      859 GETTABLEKS                       R29 R14 K410 ["Image"]
      861 DUPTABLE                         R30 K412 [{["namespace"] = "Gen3d", ["key"] = "PromptModeImage"}]
      862 SETTABLE                         R30 R28 R29
      863 SETTABLEKS                       R28 R27 K149 ["optionLabels"]
      865 NEWTABLE                         R28 2 0
      867 GETTABLEKS                       R29 R14 K406 ["Text"]
      869 MOVE                             R30 R15
      870 DUPTABLE                         R31 K416 [{"kind", "field", "cases", "default"}]
      871 GETTABLEKS                       R32 R12 K417 ["Branch"]
      873 SETTABLEKS                       R32 R31 K396 ["kind"]
      875 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      877 SETTABLEKS                       R32 R31 K413 ["field"]
      879 NEWTABLE                         R32 1 0
      881 GETTABLEKS                       R33 R14 K410 ["Image"]
      883 MOVE                             R34 R15
      884 DUPTABLE                         R35 K418 [{"kind", "field"}]
      885 GETTABLEKS                       R36 R12 K419 ["NonEmpty"]
      887 SETTABLEKS                       R36 R35 K396 ["kind"]
      889 GETTABLEKS                       R36 R21 K39 ["TextPrompt"]
      891 SETTABLEKS                       R36 R35 K413 ["field"]
      893 CALL                             R34 1 1
      894 SETTABLE                         R34 R32 R33
      895 SETTABLEKS                       R32 R31 K414 ["cases"]
      897 MOVE                             R32 R15
      898 DUPTABLE                         R33 K420 [{"kind"}]
      899 GETTABLEKS                       R34 R12 K421 ["Never"]
      901 SETTABLEKS                       R34 R33 K396 ["kind"]
      903 CALL                             R32 1 1
      904 SETTABLEKS                       R32 R31 K415 ["default"]
      906 CALL                             R30 1 1
      907 SETTABLE                         R30 R28 R29
      908 GETTABLEKS                       R29 R14 K410 ["Image"]
      910 MOVE                             R30 R15
      911 DUPTABLE                         R31 K416 [{"kind", "field", "cases", "default"}]
      912 GETTABLEKS                       R32 R12 K417 ["Branch"]
      914 SETTABLEKS                       R32 R31 K396 ["kind"]
      916 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      918 SETTABLEKS                       R32 R31 K413 ["field"]
      920 NEWTABLE                         R32 1 0
      922 GETTABLEKS                       R33 R14 K406 ["Text"]
      924 MOVE                             R34 R15
      925 DUPTABLE                         R35 K418 [{"kind", "field"}]
      926 GETTABLEKS                       R36 R12 K419 ["NonEmpty"]
      928 SETTABLEKS                       R36 R35 K396 ["kind"]
      930 GETTABLEKS                       R36 R21 K365 ["HintImage"]
      932 SETTABLEKS                       R36 R35 K413 ["field"]
      934 CALL                             R34 1 1
      935 SETTABLE                         R34 R32 R33
      936 SETTABLEKS                       R32 R31 K414 ["cases"]
      938 MOVE                             R32 R15
      939 DUPTABLE                         R33 K420 [{"kind"}]
      940 GETTABLEKS                       R34 R12 K421 ["Never"]
      942 SETTABLEKS                       R34 R33 K396 ["kind"]
      944 CALL                             R32 1 1
      945 SETTABLEKS                       R32 R31 K415 ["default"]
      947 CALL                             R30 1 1
      948 SETTABLE                         R30 R28 R29
      949 SETTABLEKS                       R28 R27 K402 ["optionBadges"]
      951 SETTABLE                         R27 R25 R26
      952 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      954 DUPTABLE                         R27 K422 [{["label"], ["multiLine"] = True, ["placeholder"]}]
      955 DUPTABLE                         R28 K314 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      956 SETTABLEKS                       R28 R27 K148 ["label"]
      958 DUPTABLE                         R28 K424 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
      959 SETTABLEKS                       R28 R27 K311 ["placeholder"]
      961 SETTABLE                         R27 R25 R26
      962 GETTABLEKS                       R26 R21 K365 ["HintImage"]
      964 DUPTABLE                         R27 K166 [{"label"}]
      965 DUPTABLE                         R28 K426 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
      966 SETTABLEKS                       R28 R27 K148 ["label"]
      968 SETTABLE                         R27 R25 R26
      969 GETTABLEKS                       R26 R21 K367 ["MaxTriangles"]
      971 DUPTABLE                         R27 K166 [{"label"}]
      972 DUPTABLE                         R28 K428 [{["namespace"] = "MeshGen", ["key"] = "InputTriangleCountTitle"}]
      973 SETTABLEKS                       R28 R27 K148 ["label"]
      975 SETTABLE                         R27 R25 R26
      976 GETTABLEKS                       R26 R21 K369 ["TextPartNames"]
      978 DUPTABLE                         R27 K430 [{"label", "suggestion"}]
      979 DUPTABLE                         R28 K432 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      980 SETTABLEKS                       R28 R27 K148 ["label"]
      982 DUPTABLE                         R28 K435 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "mesh"}]
      983 GETTABLEKS                       R29 R21 K39 ["TextPrompt"]
      985 SETTABLEKS                       R29 R28 K389 ["promptKey"]
      987 GETTABLEKS                       R29 R21 K373 ["SuggestSegmentation"]
      989 SETTABLEKS                       R29 R28 K398 ["suggestKey"]
      991 SETTABLEKS                       R28 R27 K429 ["suggestion"]
      993 SETTABLE                         R27 R25 R26
      994 GETTABLEKS                       R26 R21 K371 ["ImagePartNames"]
      996 DUPTABLE                         R27 K166 [{"label"}]
      997 DUPTABLE                         R28 K432 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      998 SETTABLEKS                       R28 R27 K148 ["label"]
     1000 SETTABLE                         R27 R25 R26
     1001 GETTABLEKS                       R26 R21 K373 ["SuggestSegmentation"]
     1003 DUPTABLE                         R27 K436 [{"renderer"}]
     1004 GETTABLEKS                       R28 R13 K373 ["SuggestSegmentation"]
     1006 SETTABLEKS                       R28 R27 K169 ["renderer"]
     1008 SETTABLE                         R27 R25 R26
     1009 GETTABLEKS                       R26 R21 K375 ["SelectedInstanceRef"]
     1011 DUPTABLE                         R27 K438 [{["label"], ["internal"] = True, ["instanceClasses"]}]
     1012 DUPTABLE                         R28 K440 [{["namespace"] = "MeshGen", ["key"] = "InputBoundingBox"}]
     1013 SETTABLEKS                       R28 R27 K148 ["label"]
     1015 NEWTABLE                         R28 0 1
     1017 GETTABLEKS                       R30 R5 K441 ["getFFlagGen3dSharedMeshGenOps"]
     1019 CALL                             R30 0 1
     1020 JUMPIFNOT                        R30 ; [+5]
     1021 GETTABLEKS                       R29 R5 K15 ["MeshGenConstants"]
     1023 GETTABLEKS                       R29 R29 K442 ["BOUNDING_BOX_INSTANCE_TYPE"]
     1025 JUMP                             ; [+2]
     1026 GETTABLEKS                       R29 R6 K442 ["BOUNDING_BOX_INSTANCE_TYPE"]
     1028 SETLIST                          R28 R29 1 [1]
     1030 SETTABLEKS                       R28 R27 K437 ["instanceClasses"]
     1032 SETTABLE                         R27 R25 R26
     1033 SETTABLEKS                       R25 R24 K141 ["rows"]
     1035 SETTABLEKS                       R24 R20 K14 ["MeshGen"]
     1037 DUPTABLE                         R21 K446 [{["Prompt"] = "prompt", ["HintImage"] = "hintImage", ["PartNames"] = "partNames", ["SuggestSegmentation"] = "suggestSegmentation"}]
     1038 DUPTABLE                         R22 K449 [{["formId"] = "generate_procedural_model", ["heading"] = "/generate_procedural_model", ["row"], ["imageSelection"], ["rows"]}]
     1039 SETTABLEKS                       R21 R22 K137 ["row"]
     1041 GETTABLEKS                       R24 R4 K388 ["EngineFeatureAssistantGen3dImagePreview"]
     1043 JUMPIFNOT                        R24 ; [+14]
     1044 DUPTABLE                         R23 K450 [{"promptKey", "wizardMode", "model"}]
     1045 GETTABLEKS                       R24 R21 K155 ["Prompt"]
     1047 SETTABLEKS                       R24 R23 K389 ["promptKey"]
     1049 GETTABLEKS                       R24 R4 K451 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
     1051 SETTABLEKS                       R24 R23 K390 ["wizardMode"]
     1053 GETTABLEKS                       R24 R4 K395 ["FStringAssistantMeshGenImageGenModelOverride"]
     1055 SETTABLEKS                       R24 R23 K391 ["model"]
     1057 JUMP                             ; [+1]
     1058 LOADNIL                          R23
     1059 SETTABLEKS                       R23 R22 K381 ["imageSelection"]
     1061 NEWTABLE                         R23 4 0
     1063 GETTABLEKS                       R24 R21 K155 ["Prompt"]
     1065 DUPTABLE                         R25 K422 [{["label"], ["multiLine"] = True, ["placeholder"]}]
     1066 DUPTABLE                         R26 K314 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
     1067 SETTABLEKS                       R26 R25 K148 ["label"]
     1069 DUPTABLE                         R26 K424 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
     1070 SETTABLEKS                       R26 R25 K311 ["placeholder"]
     1072 SETTABLE                         R25 R23 R24
     1073 GETTABLEKS                       R24 R21 K365 ["HintImage"]
     1075 DUPTABLE                         R25 K166 [{"label"}]
     1076 DUPTABLE                         R26 K426 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
     1077 SETTABLEKS                       R26 R25 K148 ["label"]
     1079 SETTABLE                         R25 R23 R24
     1080 GETTABLEKS                       R24 R21 K444 ["PartNames"]
     1082 DUPTABLE                         R25 K430 [{"label", "suggestion"}]
     1083 DUPTABLE                         R26 K453 [{["namespace"] = "PrimitiveGen", ["key"] = "InputPartNamesTitle"}]
     1084 SETTABLEKS                       R26 R25 K148 ["label"]
     1086 DUPTABLE                         R26 K455 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "procedural"}]
     1087 GETTABLEKS                       R27 R21 K155 ["Prompt"]
     1089 SETTABLEKS                       R27 R26 K389 ["promptKey"]
     1091 GETTABLEKS                       R27 R21 K373 ["SuggestSegmentation"]
     1093 SETTABLEKS                       R27 R26 K398 ["suggestKey"]
     1095 SETTABLEKS                       R26 R25 K429 ["suggestion"]
     1097 SETTABLE                         R25 R23 R24
     1098 GETTABLEKS                       R24 R21 K373 ["SuggestSegmentation"]
     1100 DUPTABLE                         R25 K436 [{"renderer"}]
     1101 GETTABLEKS                       R26 R13 K373 ["SuggestSegmentation"]
     1103 SETTABLEKS                       R26 R25 K169 ["renderer"]
     1105 SETTABLE                         R25 R23 R24
     1106 SETTABLEKS                       R23 R22 K141 ["rows"]
     1108 SETTABLEKS                       R22 R20 K452 ["PrimitiveGen"]
     1110 DUPTABLE                         R21 K460 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["Parts"] = "parts"}]
     1111 DUPTABLE                         R22 K463 [{["formId"] = "segment_mesh", ["heading"] = "/segment_mesh", ["row"], ["confirmButton"], ["rows"]}]
     1112 SETTABLEKS                       R21 R22 K137 ["row"]
     1114 DUPTABLE                         R23 K465 [{["namespace"] = "SegmentMesh", ["key"] = "ConfirmButton"}]
     1115 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
     1117 NEWTABLE                         R23 4 0
     1119 GETTABLEKS                       R24 R21 K375 ["SelectedInstanceRef"]
     1121 DUPTABLE                         R25 K467 [{"label", "validityBridge", "requirementMessage"}]
     1122 DUPTABLE                         R26 K469 [{["namespace"] = "SegmentMesh", ["key"] = "MeshInstanceLabel"}]
     1123 SETTABLEKS                       R26 R25 K148 ["label"]
     1125 GETTABLEKS                       R26 R16 K31 ["SegmentMesh"]
     1127 SETTABLEKS                       R26 R25 K466 ["validityBridge"]
     1129 DUPTABLE                         R26 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1130 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1132 SETTABLE                         R25 R23 R24
     1133 GETTABLEKS                       R25 R21 K375 ["SelectedInstanceRef"]
     1135 LOADK                            R26 K472 [".isValid"]
     1136 CONCAT                           R24 R25 R26
     1137 DUPTABLE                         R25 K473 [{"requirementMessage"}]
     1138 DUPTABLE                         R26 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1139 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1141 SETTABLE                         R25 R23 R24
     1142 GETTABLEKS                       R24 R21 K456 ["SelectedInstanceRefIsValid"]
     1144 DUPTABLE                         R25 K473 [{"requirementMessage"}]
     1145 DUPTABLE                         R26 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1146 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1148 SETTABLE                         R25 R23 R24
     1149 GETTABLEKS                       R24 R21 K458 ["Parts"]
     1151 DUPTABLE                         R25 K474 [{["label"], ["multiLine"] = False}]
     1152 DUPTABLE                         R26 K432 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
     1153 SETTABLEKS                       R26 R25 K148 ["label"]
     1155 SETTABLE                         R25 R23 R24
     1156 SETTABLEKS                       R23 R22 K141 ["rows"]
     1158 SETTABLEKS                       R22 R20 K31 ["SegmentMesh"]
     1160 DUPTABLE                         R21 K479 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["Mode"] = "mode", ["AutoSelectView"] = "autoSelectView"}]
     1161 GETTABLEKS                       R22 R5 K480 ["getFFlagGen3dTextureGenBatchedPreview"]
     1163 CALL                             R22 0 1
     1164 GETTABLEKS                       R23 R4 K481 ["FFlagAssistantTextureGenModelSelection"]
     1166 JUMPIFNOT                        R23 ; [+1]
     1167 NOT                              R23 R22
     1168 MOVE                             R24 R22
     1169 JUMPIFNOT                        R24 ; [+2]
     1170 GETTABLEKS                       R24 R4 K482 ["FFlagAssistantTextureGenAutoSelectView"]
     1172 DUPTABLE                         R25 K485 [{["formId"] = "generate_texture", ["heading"] = "/generate_texture", ["row"], ["description"], ["confirmButton"], ["imageSelection"], ["rows"]}]
     1173 SETTABLEKS                       R21 R25 K137 ["row"]
     1175 DUPTABLE                         R26 K486 [{["namespace"] = "TextureGen", ["key"] = "InputDisclaimer"}]
     1176 SETTABLEKS                       R26 R25 K380 ["description"]
     1178 DUPTABLE                         R26 K488 [{["namespace"] = "TextureGen", ["key"] = "InputGenerateTexture"}]
     1179 SETTABLEKS                       R26 R25 K138 ["confirmButton"]
     1181 GETTABLEKS                       R27 R4 K388 ["EngineFeatureAssistantGen3dImagePreview"]
     1183 JUMPIFNOT                        R27 ; [+43]
     1184 DUPTABLE                         R26 K494 [{["promptKey"], ["wizardMode"], ["model"], ["resolveSeedImageFromSelectedInstance"] = True, ["skipField"], ["skipValues"], ["useTexturePreview"], ["autoSelectViewField"]}]
     1185 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1187 SETTABLEKS                       R27 R26 K389 ["promptKey"]
     1189 GETTABLEKS                       R27 R4 K495 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
     1191 SETTABLEKS                       R27 R26 K390 ["wizardMode"]
     1193 GETTABLEKS                       R27 R4 K395 ["FStringAssistantMeshGenImageGenModelOverride"]
     1195 SETTABLEKS                       R27 R26 K391 ["model"]
     1197 JUMPIFNOT                        R23 ; [+3]
     1198 GETTABLEKS                       R27 R21 K475 ["Mode"]
     1200 JUMP                             ; [+1]
     1201 LOADNIL                          R27
     1202 SETTABLEKS                       R27 R26 K490 ["skipField"]
     1204 JUMPIFNOT                        R23 ; [+9]
     1205 NEWTABLE                         R27 0 1
     1207 GETTABLEKS                       R28 R9 K496 ["MODE"]
     1209 GETTABLEKS                       R28 R28 K361 ["Quality"]
     1211 SETLIST                          R27 R28 1 [1]
     1213 JUMP                             ; [+1]
     1214 LOADNIL                          R27
     1215 SETTABLEKS                       R27 R26 K491 ["skipValues"]
     1217 SETTABLEKS                       R22 R26 K492 ["useTexturePreview"]
     1219 JUMPIFNOT                        R24 ; [+3]
     1220 GETTABLEKS                       R27 R21 K477 ["AutoSelectView"]
     1222 JUMP                             ; [+1]
     1223 LOADNIL                          R27
     1224 SETTABLEKS                       R27 R26 K493 ["autoSelectViewField"]
     1226 JUMP                             ; [+1]
     1227 LOADNIL                          R26
     1228 SETTABLEKS                       R26 R25 K381 ["imageSelection"]
     1230 NEWTABLE                         R26 8 0
     1232 GETTABLEKS                       R27 R21 K375 ["SelectedInstanceRef"]
     1234 DUPTABLE                         R28 K497 [{"label", "instanceClasses", "validityBridge", "requirementMessage"}]
     1235 DUPTABLE                         R29 K499 [{["namespace"] = "TextureGen", ["key"] = "InputSelectedMesh"}]
     1236 SETTABLEKS                       R29 R28 K148 ["label"]
     1238 NEWTABLE                         R29 0 2
     1240 LOADK                            R30 K500 ["MeshPart"]
     1241 LOADK                            R31 K501 ["Model"]
     1242 SETLIST                          R29 R30 2 [1]
     1244 SETTABLEKS                       R29 R28 K437 ["instanceClasses"]
     1246 GETTABLEKS                       R29 R16 K21 ["TextureGen"]
     1248 SETTABLEKS                       R29 R28 K466 ["validityBridge"]
     1250 DUPTABLE                         R29 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1251 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1253 SETTABLE                         R28 R26 R27
     1254 GETTABLEKS                       R28 R21 K375 ["SelectedInstanceRef"]
     1256 LOADK                            R29 K472 [".isValid"]
     1257 CONCAT                           R27 R28 R29
     1258 DUPTABLE                         R28 K473 [{"requirementMessage"}]
     1259 DUPTABLE                         R29 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1260 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1262 SETTABLE                         R28 R26 R27
     1263 GETTABLEKS                       R27 R21 K456 ["SelectedInstanceRefIsValid"]
     1265 DUPTABLE                         R28 K473 [{"requirementMessage"}]
     1266 DUPTABLE                         R29 K471 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1267 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1269 SETTABLE                         R28 R26 R27
     1270 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1272 DUPTABLE                         R28 K422 [{["label"], ["multiLine"] = True, ["placeholder"]}]
     1273 DUPTABLE                         R29 K502 [{["namespace"] = "TextureGen", ["key"] = "InputPromptTitle"}]
     1274 SETTABLEKS                       R29 R28 K148 ["label"]
     1276 DUPTABLE                         R29 K503 [{["namespace"] = "TextureGen", ["key"] = "InputPromptPlaceholder"}]
     1277 SETTABLEKS                       R29 R28 K311 ["placeholder"]
     1279 SETTABLE                         R28 R26 R27
     1280 GETTABLEKS                       R27 R21 K365 ["HintImage"]
     1282 DUPTABLE                         R28 K166 [{"label"}]
     1283 DUPTABLE                         R29 K504 [{["namespace"] = "TextureGen", ["key"] = "InputHintImageTitle"}]
     1284 SETTABLEKS                       R29 R28 K148 ["label"]
     1286 SETTABLE                         R28 R26 R27
     1287 GETTABLEKS                       R27 R21 K475 ["Mode"]
     1289 DUPTABLE                         R28 K505 [{"label", "optionLabels", "infoPopover"}]
     1290 DUPTABLE                         R29 K507 [{["namespace"] = "TextureGen", ["key"] = "ModelSelectorTitle"}]
     1291 SETTABLEKS                       R29 R28 K148 ["label"]
     1293 NEWTABLE                         R29 2 0
     1295 GETTABLEKS                       R30 R9 K496 ["MODE"]
     1297 GETTABLEKS                       R30 R30 K508 ["Fast"]
     1299 DUPTABLE                         R31 K510 [{["namespace"] = "TextureGen", ["key"] = "ModelFast"}]
     1300 SETTABLE                         R31 R29 R30
     1301 GETTABLEKS                       R30 R9 K496 ["MODE"]
     1303 GETTABLEKS                       R30 R30 K361 ["Quality"]
     1305 DUPTABLE                         R31 K512 [{["namespace"] = "TextureGen", ["key"] = "ModelQuality"}]
     1306 SETTABLE                         R31 R29 R30
     1307 SETTABLEKS                       R29 R28 K149 ["optionLabels"]
     1309 GETTABLEKS                       R30 R4 K481 ["FFlagAssistantTextureGenModelSelection"]
     1311 JUMPIFNOT                        R30 ; [+8]
     1312 GETTABLEKS                       R30 R4 K513 ["FFlagTexture2ModelSupportBetaFeature"]
     1314 JUMPIFNOT                        R30 ; [+5]
     1315 DUPTABLE                         R29 K271 [{"body"}]
     1316 DUPTABLE                         R30 K515 [{["namespace"] = "TextureGen", ["key"] = "ModelQualityInfo"}]
     1317 SETTABLEKS                       R30 R29 K270 ["body"]
     1319 JUMP                             ; [+1]
     1320 LOADNIL                          R29
     1321 SETTABLEKS                       R29 R28 K267 ["infoPopover"]
     1323 SETTABLE                         R28 R26 R27
     1324 GETTABLEKS                       R27 R21 K477 ["AutoSelectView"]
     1326 DUPTABLE                         R28 K516 [{"label", "renderer"}]
     1327 DUPTABLE                         R29 K518 [{["namespace"] = "TextureGen", ["key"] = "AutoSelectViewLabel"}]
     1328 SETTABLEKS                       R29 R28 K148 ["label"]
     1330 GETTABLEKS                       R29 R13 K519 ["LabeledBoolean"]
     1332 SETTABLEKS                       R29 R28 K169 ["renderer"]
     1334 SETTABLE                         R28 R26 R27
     1335 SETTABLEKS                       R26 R25 K141 ["rows"]
     1337 SETTABLEKS                       R25 R20 K21 ["TextureGen"]
     1339 SETTABLEKS                       R20 R0 K520 ["Configs"]
     1341 SETTABLEKS                       R16 R0 K521 ["ValidityBridge"]
     1343 SETTABLEKS                       R17 R0 K522 ["ValueChangedAction"]
     1345 SETTABLEKS                       R18 R0 K523 ["LiveChannelBridge"]
     1347 NEWTABLE                         R21 0 0
     1349 GETIMPORT                        R22 K525 [pairs]
     1351 MOVE                             R23 R20
     1352 CALL                             R22 1 3
     1353 FORGPREP_NEXT                    R22
     1354 GETTABLEKS                       R27 R26 K132 ["formId"]
     1356 SETTABLE                         R26 R21 R27
     1357 FORGLOOP                         R22 2 ; [-4]
     1359 LOADNIL                          R22
     1360 NEWCLOSURE                       R23 P6
     1361 CAPTURE                          REF R22
     1362 CAPTURE                          VAL R21
     1363 SETTABLEKS                       R23 R0 K526 ["getForm"]
     1365 DUPCLOSURE                       R23 K527 [PROTO_7]
     1366 CAPTURE                          VAL R0
     1367 SETTABLEKS                       R23 R0 K528 ["getSubmittedFields"]
     1369 DUPCLOSURE                       R23 K529 [PROTO_8]
     1370 CAPTURE                          VAL R0
     1371 CAPTURE                          VAL R19
     1372 SETTABLEKS                       R23 R0 K530 ["getRowPresentation"]
     1374 NEWCLOSURE                       R23 P9
     1375 CAPTURE                          REF R22
     1376 SETTABLEKS                       R23 R0 K531 ["_registerTestConfig"]
     1378 NEWCLOSURE                       R23 P10
     1379 CAPTURE                          REF R22
     1380 SETTABLEKS                       R23 R0 K532 ["_clearTestConfigs"]
     1382 CLOSEUPVALS                      R22
     1383 RETURN                           R0 1
