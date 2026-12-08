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
        0 NEWTABLE                         R2 1 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["ReduceTriangles"]
        5 GETUPVAL                         R6 0
        6 GETTABLEKS                       R6 R6 K1 ["SetupType"]
        8 GETTABLE                         R5 R0 R6
        9 JUMPIFNOTEQKS                    R5 K2 ["Development"] ; [+3]
       11 GETUPVAL                         R4 1
       12 JUMP                             ; [+1]
       13 GETUPVAL                         R4 2
       14 SETTABLE                         R4 R2 R3
       15 RETURN                           R2 1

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
      454 DUPTABLE                         R21 K222 [{["SelectedModelRef"] = "selectedModelRef", ["SetupType"] = "setup_type", ["R15Plus"] = "r15_plus", ["AlignFrontAngle"] = "align_front_angle", ["DecalToDynamicHead"] = "decal_to_dynamic_head", ["EnableAdditionalHeadProcessing"] = "enable_additional_head_processing", ["ReduceTriangles"] = "reduce_triangles"}]
      455 DUPTABLE                         R22 K225 [{["Platform"] = "Platform", ["Development"] = "Development"}]
      456 DUPTABLE                         R23 K77 [{["visible"] = True, ["enabled"] = True}]
      457 DUPTABLE                         R24 K79 [{["visible"] = False, ["enabled"] = False}]
      458 DUPTABLE                         R25 K228 [{["formId"] = "auto_setup_avatar", ["heading"] = "/auto_setup_avatar", ["row"], ["confirmButton"], ["axisResolver"], ["rows"]}]
      459 SETTABLEKS                       R21 R25 K137 ["row"]
      461 DUPTABLE                         R26 K231 [{["namespace"] = "AvatarAutoSetup", ["key"] = "InputSetUpAvatar"}]
      462 SETTABLEKS                       R26 R25 K138 ["confirmButton"]
      464 DUPCLOSURE                       R26 K232 [PROTO_4]
      465 CAPTURE                          VAL R21
      466 CAPTURE                          VAL R23
      467 CAPTURE                          VAL R24
      468 SETTABLEKS                       R26 R25 K140 ["axisResolver"]
      470 NEWTABLE                         R26 8 0
      472 GETTABLEKS                       R27 R21 K208 ["SelectedModelRef"]
      474 DUPTABLE                         R28 K233 [{["label"], ["shouldSelectModel"] = True, ["requirementMessage"]}]
      475 DUPTABLE                         R29 K235 [{["namespace"] = "AvatarAutoSetup", ["key"] = "InputModel"}]
      476 SETTABLEKS                       R29 R28 K148 ["label"]
      478 DUPTABLE                         R29 K237 [{["namespace"] = "AvatarAutoSetup", ["key"] = "ModelRequired"}]
      479 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
      481 SETTABLE                         R28 R26 R27
      482 GETTABLEKS                       R27 R21 K210 ["SetupType"]
      484 DUPTABLE                         R28 K150 [{"label", "optionLabels"}]
      485 DUPTABLE                         R29 K239 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "SetupType"}]
      486 SETTABLEKS                       R29 R28 K148 ["label"]
      488 NEWTABLE                         R29 2 0
      490 DUPTABLE                         R30 K241 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "PlatformAvatar"}]
      491 SETTABLEKS                       R30 R29 K223 ["Platform"]
      493 DUPTABLE                         R30 K243 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DevelopmentAvatar"}]
      494 SETTABLEKS                       R30 R29 K224 ["Development"]
      496 SETTABLEKS                       R29 R28 K149 ["optionLabels"]
      498 SETTABLE                         R28 R26 R27
      499 GETTABLEKS                       R27 R21 K212 ["R15Plus"]
      501 DUPTABLE                         R28 K245 [{"label", "infoPopover"}]
      502 DUPTABLE                         R29 K246 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "R15Plus"}]
      503 SETTABLEKS                       R29 R28 K148 ["label"]
      505 DUPTABLE                         R29 K248 [{"body"}]
      506 DUPTABLE                         R30 K250 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "R15PlusDescription"}]
      507 SETTABLEKS                       R30 R29 K247 ["body"]
      509 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
      511 SETTABLE                         R28 R26 R27
      512 GETTABLEKS                       R27 R21 K214 ["AlignFrontAngle"]
      514 DUPTABLE                         R28 K245 [{"label", "infoPopover"}]
      515 DUPTABLE                         R29 K252 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "AlignFront"}]
      516 SETTABLEKS                       R29 R28 K148 ["label"]
      518 DUPTABLE                         R29 K248 [{"body"}]
      519 DUPTABLE                         R30 K254 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "AlignFrontDescription"}]
      520 SETTABLEKS                       R30 R29 K247 ["body"]
      522 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
      524 SETTABLE                         R28 R26 R27
      525 GETTABLEKS                       R27 R21 K216 ["DecalToDynamicHead"]
      527 DUPTABLE                         R28 K245 [{"label", "infoPopover"}]
      528 DUPTABLE                         R29 K255 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DecalToDynamicHead"}]
      529 SETTABLEKS                       R29 R28 K148 ["label"]
      531 DUPTABLE                         R29 K248 [{"body"}]
      532 DUPTABLE                         R30 K257 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "DecalToDynamicHeadDescription"}]
      533 SETTABLEKS                       R30 R29 K247 ["body"]
      535 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
      537 SETTABLE                         R28 R26 R27
      538 GETTABLEKS                       R27 R21 K218 ["EnableAdditionalHeadProcessing"]
      540 DUPTABLE                         R28 K245 [{"label", "infoPopover"}]
      541 DUPTABLE                         R29 K259 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCaging"}]
      542 SETTABLEKS                       R29 R28 K148 ["label"]
      544 DUPTABLE                         R29 K248 [{"body"}]
      545 DUPTABLE                         R30 K261 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "FacialCagingDescription"}]
      546 SETTABLEKS                       R30 R29 K247 ["body"]
      548 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
      550 SETTABLE                         R28 R26 R27
      551 GETTABLEKS                       R27 R21 K220 ["ReduceTriangles"]
      553 DUPTABLE                         R28 K245 [{"label", "infoPopover"}]
      554 DUPTABLE                         R29 K262 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "ReduceTriangles"}]
      555 SETTABLEKS                       R29 R28 K148 ["label"]
      557 DUPTABLE                         R29 K248 [{"body"}]
      558 DUPTABLE                         R30 K264 [{["namespace"] = "AvatarAutoSetupOptions", ["key"] = "ReduceTrianglesDescription"}]
      559 SETTABLEKS                       R30 R29 K247 ["body"]
      561 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
      563 SETTABLE                         R28 R26 R27
      564 SETTABLEKS                       R26 R25 K141 ["rows"]
      566 SETTABLEKS                       R25 R20 K229 ["AvatarAutoSetup"]
      568 DUPTABLE                         R21 K267 [{["TextPrompt"] = "textPrompt", ["ReferenceImage"] = "referenceImage"}]
      569 DUPTABLE                         R22 K270 [{["formId"] = "generate_avatar", ["heading"] = "/generate_avatar", ["row"], ["confirmButton"], ["rows"]}]
      570 SETTABLEKS                       R21 R22 K137 ["row"]
      572 DUPTABLE                         R23 K273 [{["namespace"] = "AvatarGen", ["key"] = "InputGenerateAvatar"}]
      573 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
      575 NEWTABLE                         R23 2 0
      577 GETTABLEKS                       R24 R21 K39 ["TextPrompt"]
      579 DUPTABLE                         R25 K275 [{["label"], ["multiLine"] = True, ["placeholder"], ["requirementMessage"]}]
      580 DUPTABLE                         R26 K277 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      581 SETTABLEKS                       R26 R25 K148 ["label"]
      583 DUPTABLE                         R26 K279 [{["namespace"] = "AvatarGen", ["key"] = "InputPromptPlaceholder"}]
      584 SETTABLEKS                       R26 R25 K274 ["placeholder"]
      586 GETTABLEKS                       R27 R4 K280 ["FFlagAssistantAvatarGenReferenceImage"]
      588 JUMPIFNOT                        R27 ; [+2]
      589 LOADNIL                          R26
      590 JUMP                             ; [+1]
      591 DUPTABLE                         R26 K282 [{["namespace"] = "AvatarGen", ["key"] = "PromptRequired"}]
      592 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
      594 SETTABLE                         R25 R23 R24
      595 GETTABLEKS                       R24 R21 K265 ["ReferenceImage"]
      597 DUPTABLE                         R25 K166 [{"label"}]
      598 DUPTABLE                         R26 K284 [{["namespace"] = "AvatarGen", ["key"] = "InputReferenceImageTitle"}]
      599 SETTABLEKS                       R26 R25 K148 ["label"]
      601 SETTABLE                         R25 R23 R24
      602 SETTABLEKS                       R23 R22 K141 ["rows"]
      604 SETTABLEKS                       R22 R20 K271 ["AvatarGen"]
      606 GETTABLEKS                       R21 R8 K285 ["Row"]
      608 GETTABLEKS                       R22 R8 K286 ["ModelSegment"]
      610 GETTABLEKS                       R23 R5 K287 ["Constants"]
      612 GETTABLEKS                       R23 R23 K288 ["Enums"]
      614 GETTABLEKS                       R23 R23 K289 ["SceneQuality"]
      616 NEWTABLE                         R24 2 0
      618 GETTABLEKS                       R25 R22 K290 ["ProcModels"]
      620 DUPTABLE                         R26 K292 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModels"}]
      621 SETTABLE                         R26 R24 R25
      622 GETTABLEKS                       R25 R22 K293 ["ProcModelsAndMeshes"]
      624 DUPTABLE                         R26 K294 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModelsAndMeshes"}]
      625 SETTABLE                         R26 R24 R25
      626 NEWTABLE                         R25 4 0
      628 GETTABLEKS                       R26 R23 K295 ["Minimal"]
      630 DUPTABLE                         R27 K297 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMinimal"}]
      631 SETTABLE                         R27 R25 R26
      632 GETTABLEKS                       R26 R23 K298 ["Low"]
      634 DUPTABLE                         R27 K300 [{["namespace"] = "GenerateLayout", ["key"] = "QualityLow"}]
      635 SETTABLE                         R27 R25 R26
      636 GETTABLEKS                       R26 R23 K301 ["Medium"]
      638 DUPTABLE                         R27 K303 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMedium"}]
      639 SETTABLE                         R27 R25 R26
      640 GETTABLEKS                       R26 R23 K304 ["High"]
      642 DUPTABLE                         R27 K306 [{["namespace"] = "GenerateLayout", ["key"] = "QualityHigh"}]
      643 SETTABLE                         R27 R25 R26
      644 DUPTABLE                         R26 K309 [{["formId"], ["cancelInFooter"] = True, ["heading"] = "/generate_scene", ["row"], ["confirmButton"], ["rows"]}]
      645 GETTABLEKS                       R27 R8 K310 ["FormId"]
      647 SETTABLEKS                       R27 R26 K132 ["formId"]
      649 SETTABLEKS                       R21 R26 K137 ["row"]
      651 DUPTABLE                         R27 K312 [{["namespace"] = "GenerateLayout", ["key"] = "Generate"}]
      652 SETTABLEKS                       R27 R26 K138 ["confirmButton"]
      654 NEWTABLE                         R27 4 0
      656 GETTABLEKS                       R28 R21 K313 ["Size"]
      658 DUPTABLE                         R29 K316 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      659 DUPTABLE                         R30 K318 [{["namespace"] = "GenerateLayout", ["key"] = "SceneSize"}]
      660 SETTABLEKS                       R30 R29 K148 ["label"]
      662 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      664 SETTABLEKS                       R30 R29 K314 ["liveChannelBridge"]
      666 SETTABLE                         R29 R27 R28
      667 GETTABLEKS                       R28 R21 K319 ["Position"]
      669 DUPTABLE                         R29 K316 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      670 DUPTABLE                         R30 K320 [{["namespace"] = "GenerateLayout", ["key"] = "Position"}]
      671 SETTABLEKS                       R30 R29 K148 ["label"]
      673 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      675 SETTABLEKS                       R30 R29 K314 ["liveChannelBridge"]
      677 SETTABLE                         R29 R27 R28
      678 GETTABLEKS                       R28 R21 K321 ["UseMeshGen"]
      680 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      681 DUPTABLE                         R30 K323 [{["namespace"] = "GenerateLayout", ["key"] = "Models"}]
      682 SETTABLEKS                       R30 R29 K148 ["label"]
      684 SETTABLEKS                       R24 R29 K149 ["optionLabels"]
      686 SETTABLE                         R29 R27 R28
      687 GETTABLEKS                       R28 R21 K324 ["Quality"]
      689 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      690 DUPTABLE                         R30 K325 [{["namespace"] = "GenerateLayout", ["key"] = "Quality"}]
      691 SETTABLEKS                       R30 R29 K148 ["label"]
      693 SETTABLEKS                       R25 R29 K149 ["optionLabels"]
      695 SETTABLE                         R29 R27 R28
      696 SETTABLEKS                       R27 R26 K141 ["rows"]
      698 SETTABLEKS                       R26 R20 K326 ["GenerateSceneBounds"]
      700 DUPTABLE                         R21 K340 [{["PromptMode"] = "promptMode", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["MaxTriangles"] = "maxTriangles", ["TextPartNames"] = "textPartNames", ["ImagePartNames"] = "imagePartNames", ["SuggestSegmentation"] = "suggestSegmentation", ["SelectedInstanceRef"] = "selectedInstanceRef"}]
      701 DUPTABLE                         R22 K77 [{["visible"] = True, ["enabled"] = True}]
      702 DUPTABLE                         R23 K79 [{["visible"] = False, ["enabled"] = False}]
      703 DUPTABLE                         R24 K345 [{["formId"] = "generate_mesh", ["heading"] = "/generate_mesh", ["row"], ["description"], ["confirmButton"], ["axisResolver"], ["imageSelection"], ["rows"]}]
      704 SETTABLEKS                       R21 R24 K137 ["row"]
      706 DUPTABLE                         R25 K347 [{["namespace"] = "MeshGen", ["key"] = "InputDisclaimer"}]
      707 SETTABLEKS                       R25 R24 K343 ["description"]
      709 DUPTABLE                         R25 K349 [{["namespace"] = "MeshGen", ["key"] = "InputGenerateMesh"}]
      710 SETTABLEKS                       R25 R24 K138 ["confirmButton"]
      712 DUPCLOSURE                       R25 K350 [PROTO_5]
      713 CAPTURE                          VAL R21
      714 CAPTURE                          VAL R14
      715 CAPTURE                          VAL R23
      716 CAPTURE                          VAL R22
      717 SETTABLEKS                       R25 R24 K140 ["axisResolver"]
      719 GETTABLEKS                       R26 R4 K351 ["EngineFeatureAssistantGen3dImagePreview"]
      721 JUMPIFNOT                        R26 ; [+31]
      722 DUPTABLE                         R25 K356 [{"promptKey", "wizardMode", "model", "segmentationFold"}]
      723 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      725 SETTABLEKS                       R26 R25 K352 ["promptKey"]
      727 GETTABLEKS                       R26 R4 K357 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
      729 SETTABLEKS                       R26 R25 K353 ["wizardMode"]
      731 GETTABLEKS                       R26 R4 K358 ["FStringAssistantMeshGenImageGenModelOverride"]
      733 SETTABLEKS                       R26 R25 K354 ["model"]
      735 DUPTABLE                         R26 K362 [{"kind", "partNamesKey", "suggestKey"}]
      736 GETTABLEKS                       R27 R3 K363 ["SEGMENTATION_FOLD_KIND"]
      738 GETTABLEKS                       R27 R27 K364 ["Gen3D"]
      740 SETTABLEKS                       R27 R26 K359 ["kind"]
      742 GETTABLEKS                       R27 R21 K332 ["TextPartNames"]
      744 SETTABLEKS                       R27 R26 K360 ["partNamesKey"]
      746 GETTABLEKS                       R27 R21 K336 ["SuggestSegmentation"]
      748 SETTABLEKS                       R27 R26 K361 ["suggestKey"]
      750 SETTABLEKS                       R26 R25 K355 ["segmentationFold"]
      752 JUMP                             ; [+1]
      753 LOADNIL                          R25
      754 SETTABLEKS                       R25 R24 K344 ["imageSelection"]
      756 NEWTABLE                         R25 8 0
      758 GETTABLEKS                       R26 R21 K29 ["PromptMode"]
      760 DUPTABLE                         R27 K366 [{"label", "optionLabels", "optionBadges"}]
      761 DUPTABLE                         R28 K368 [{["namespace"] = "MeshGen", ["key"] = "InputPromptModeTitle"}]
      762 SETTABLEKS                       R28 R27 K148 ["label"]
      764 NEWTABLE                         R28 2 0
      766 GETTABLEKS                       R29 R14 K369 ["Text"]
      768 DUPTABLE                         R30 K372 [{["namespace"] = "Gen3d", ["key"] = "PromptModeText"}]
      769 SETTABLE                         R30 R28 R29
      770 GETTABLEKS                       R29 R14 K373 ["Image"]
      772 DUPTABLE                         R30 K375 [{["namespace"] = "Gen3d", ["key"] = "PromptModeImage"}]
      773 SETTABLE                         R30 R28 R29
      774 SETTABLEKS                       R28 R27 K149 ["optionLabels"]
      776 NEWTABLE                         R28 2 0
      778 GETTABLEKS                       R29 R14 K369 ["Text"]
      780 MOVE                             R30 R15
      781 DUPTABLE                         R31 K379 [{"kind", "field", "cases", "default"}]
      782 GETTABLEKS                       R32 R12 K380 ["Branch"]
      784 SETTABLEKS                       R32 R31 K359 ["kind"]
      786 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      788 SETTABLEKS                       R32 R31 K376 ["field"]
      790 NEWTABLE                         R32 1 0
      792 GETTABLEKS                       R33 R14 K373 ["Image"]
      794 MOVE                             R34 R15
      795 DUPTABLE                         R35 K381 [{"kind", "field"}]
      796 GETTABLEKS                       R36 R12 K382 ["NonEmpty"]
      798 SETTABLEKS                       R36 R35 K359 ["kind"]
      800 GETTABLEKS                       R36 R21 K39 ["TextPrompt"]
      802 SETTABLEKS                       R36 R35 K376 ["field"]
      804 CALL                             R34 1 1
      805 SETTABLE                         R34 R32 R33
      806 SETTABLEKS                       R32 R31 K377 ["cases"]
      808 MOVE                             R32 R15
      809 DUPTABLE                         R33 K383 [{"kind"}]
      810 GETTABLEKS                       R34 R12 K384 ["Never"]
      812 SETTABLEKS                       R34 R33 K359 ["kind"]
      814 CALL                             R32 1 1
      815 SETTABLEKS                       R32 R31 K378 ["default"]
      817 CALL                             R30 1 1
      818 SETTABLE                         R30 R28 R29
      819 GETTABLEKS                       R29 R14 K373 ["Image"]
      821 MOVE                             R30 R15
      822 DUPTABLE                         R31 K379 [{"kind", "field", "cases", "default"}]
      823 GETTABLEKS                       R32 R12 K380 ["Branch"]
      825 SETTABLEKS                       R32 R31 K359 ["kind"]
      827 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      829 SETTABLEKS                       R32 R31 K376 ["field"]
      831 NEWTABLE                         R32 1 0
      833 GETTABLEKS                       R33 R14 K369 ["Text"]
      835 MOVE                             R34 R15
      836 DUPTABLE                         R35 K381 [{"kind", "field"}]
      837 GETTABLEKS                       R36 R12 K382 ["NonEmpty"]
      839 SETTABLEKS                       R36 R35 K359 ["kind"]
      841 GETTABLEKS                       R36 R21 K328 ["HintImage"]
      843 SETTABLEKS                       R36 R35 K376 ["field"]
      845 CALL                             R34 1 1
      846 SETTABLE                         R34 R32 R33
      847 SETTABLEKS                       R32 R31 K377 ["cases"]
      849 MOVE                             R32 R15
      850 DUPTABLE                         R33 K383 [{"kind"}]
      851 GETTABLEKS                       R34 R12 K384 ["Never"]
      853 SETTABLEKS                       R34 R33 K359 ["kind"]
      855 CALL                             R32 1 1
      856 SETTABLEKS                       R32 R31 K378 ["default"]
      858 CALL                             R30 1 1
      859 SETTABLE                         R30 R28 R29
      860 SETTABLEKS                       R28 R27 K365 ["optionBadges"]
      862 SETTABLE                         R27 R25 R26
      863 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      865 DUPTABLE                         R27 K385 [{["label"], ["multiLine"] = True, ["placeholder"]}]
      866 DUPTABLE                         R28 K277 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      867 SETTABLEKS                       R28 R27 K148 ["label"]
      869 DUPTABLE                         R28 K387 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
      870 SETTABLEKS                       R28 R27 K274 ["placeholder"]
      872 SETTABLE                         R27 R25 R26
      873 GETTABLEKS                       R26 R21 K328 ["HintImage"]
      875 DUPTABLE                         R27 K166 [{"label"}]
      876 DUPTABLE                         R28 K389 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
      877 SETTABLEKS                       R28 R27 K148 ["label"]
      879 SETTABLE                         R27 R25 R26
      880 GETTABLEKS                       R26 R21 K330 ["MaxTriangles"]
      882 DUPTABLE                         R27 K166 [{"label"}]
      883 DUPTABLE                         R28 K391 [{["namespace"] = "MeshGen", ["key"] = "InputTriangleCountTitle"}]
      884 SETTABLEKS                       R28 R27 K148 ["label"]
      886 SETTABLE                         R27 R25 R26
      887 GETTABLEKS                       R26 R21 K332 ["TextPartNames"]
      889 DUPTABLE                         R27 K393 [{"label", "suggestion"}]
      890 DUPTABLE                         R28 K395 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      891 SETTABLEKS                       R28 R27 K148 ["label"]
      893 DUPTABLE                         R28 K398 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "mesh"}]
      894 GETTABLEKS                       R29 R21 K39 ["TextPrompt"]
      896 SETTABLEKS                       R29 R28 K352 ["promptKey"]
      898 GETTABLEKS                       R29 R21 K336 ["SuggestSegmentation"]
      900 SETTABLEKS                       R29 R28 K361 ["suggestKey"]
      902 SETTABLEKS                       R28 R27 K392 ["suggestion"]
      904 SETTABLE                         R27 R25 R26
      905 GETTABLEKS                       R26 R21 K334 ["ImagePartNames"]
      907 DUPTABLE                         R27 K166 [{"label"}]
      908 DUPTABLE                         R28 K395 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      909 SETTABLEKS                       R28 R27 K148 ["label"]
      911 SETTABLE                         R27 R25 R26
      912 GETTABLEKS                       R26 R21 K336 ["SuggestSegmentation"]
      914 DUPTABLE                         R27 K399 [{"renderer"}]
      915 GETTABLEKS                       R28 R13 K336 ["SuggestSegmentation"]
      917 SETTABLEKS                       R28 R27 K169 ["renderer"]
      919 SETTABLE                         R27 R25 R26
      920 GETTABLEKS                       R26 R21 K338 ["SelectedInstanceRef"]
      922 DUPTABLE                         R27 K401 [{["label"], ["internal"] = True, ["instanceClasses"]}]
      923 DUPTABLE                         R28 K403 [{["namespace"] = "MeshGen", ["key"] = "InputBoundingBox"}]
      924 SETTABLEKS                       R28 R27 K148 ["label"]
      926 NEWTABLE                         R28 0 1
      928 GETTABLEKS                       R30 R5 K404 ["getFFlagGen3dSharedMeshGenOps"]
      930 CALL                             R30 0 1
      931 JUMPIFNOT                        R30 ; [+5]
      932 GETTABLEKS                       R29 R5 K15 ["MeshGenConstants"]
      934 GETTABLEKS                       R29 R29 K405 ["BOUNDING_BOX_INSTANCE_TYPE"]
      936 JUMP                             ; [+2]
      937 GETTABLEKS                       R29 R6 K405 ["BOUNDING_BOX_INSTANCE_TYPE"]
      939 SETLIST                          R28 R29 1 [1]
      941 SETTABLEKS                       R28 R27 K400 ["instanceClasses"]
      943 SETTABLE                         R27 R25 R26
      944 SETTABLEKS                       R25 R24 K141 ["rows"]
      946 SETTABLEKS                       R24 R20 K14 ["MeshGen"]
      948 DUPTABLE                         R21 K409 [{["Prompt"] = "prompt", ["HintImage"] = "hintImage", ["PartNames"] = "partNames", ["SuggestSegmentation"] = "suggestSegmentation"}]
      949 DUPTABLE                         R22 K412 [{["formId"] = "generate_procedural_model", ["heading"] = "/generate_procedural_model", ["row"], ["imageSelection"], ["rows"]}]
      950 SETTABLEKS                       R21 R22 K137 ["row"]
      952 GETTABLEKS                       R24 R4 K351 ["EngineFeatureAssistantGen3dImagePreview"]
      954 JUMPIFNOT                        R24 ; [+14]
      955 DUPTABLE                         R23 K413 [{"promptKey", "wizardMode", "model"}]
      956 GETTABLEKS                       R24 R21 K155 ["Prompt"]
      958 SETTABLEKS                       R24 R23 K352 ["promptKey"]
      960 GETTABLEKS                       R24 R4 K414 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
      962 SETTABLEKS                       R24 R23 K353 ["wizardMode"]
      964 GETTABLEKS                       R24 R4 K358 ["FStringAssistantMeshGenImageGenModelOverride"]
      966 SETTABLEKS                       R24 R23 K354 ["model"]
      968 JUMP                             ; [+1]
      969 LOADNIL                          R23
      970 SETTABLEKS                       R23 R22 K344 ["imageSelection"]
      972 NEWTABLE                         R23 4 0
      974 GETTABLEKS                       R24 R21 K155 ["Prompt"]
      976 DUPTABLE                         R25 K385 [{["label"], ["multiLine"] = True, ["placeholder"]}]
      977 DUPTABLE                         R26 K277 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      978 SETTABLEKS                       R26 R25 K148 ["label"]
      980 DUPTABLE                         R26 K387 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
      981 SETTABLEKS                       R26 R25 K274 ["placeholder"]
      983 SETTABLE                         R25 R23 R24
      984 GETTABLEKS                       R24 R21 K328 ["HintImage"]
      986 DUPTABLE                         R25 K166 [{"label"}]
      987 DUPTABLE                         R26 K389 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
      988 SETTABLEKS                       R26 R25 K148 ["label"]
      990 SETTABLE                         R25 R23 R24
      991 GETTABLEKS                       R24 R21 K407 ["PartNames"]
      993 DUPTABLE                         R25 K393 [{"label", "suggestion"}]
      994 DUPTABLE                         R26 K416 [{["namespace"] = "PrimitiveGen", ["key"] = "InputPartNamesTitle"}]
      995 SETTABLEKS                       R26 R25 K148 ["label"]
      997 DUPTABLE                         R26 K418 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "procedural"}]
      998 GETTABLEKS                       R27 R21 K155 ["Prompt"]
     1000 SETTABLEKS                       R27 R26 K352 ["promptKey"]
     1002 GETTABLEKS                       R27 R21 K336 ["SuggestSegmentation"]
     1004 SETTABLEKS                       R27 R26 K361 ["suggestKey"]
     1006 SETTABLEKS                       R26 R25 K392 ["suggestion"]
     1008 SETTABLE                         R25 R23 R24
     1009 GETTABLEKS                       R24 R21 K336 ["SuggestSegmentation"]
     1011 DUPTABLE                         R25 K399 [{"renderer"}]
     1012 GETTABLEKS                       R26 R13 K336 ["SuggestSegmentation"]
     1014 SETTABLEKS                       R26 R25 K169 ["renderer"]
     1016 SETTABLE                         R25 R23 R24
     1017 SETTABLEKS                       R23 R22 K141 ["rows"]
     1019 SETTABLEKS                       R22 R20 K415 ["PrimitiveGen"]
     1021 DUPTABLE                         R21 K423 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["Parts"] = "parts"}]
     1022 DUPTABLE                         R22 K426 [{["formId"] = "segment_mesh", ["heading"] = "/segment_mesh", ["row"], ["confirmButton"], ["rows"]}]
     1023 SETTABLEKS                       R21 R22 K137 ["row"]
     1025 DUPTABLE                         R23 K428 [{["namespace"] = "SegmentMesh", ["key"] = "ConfirmButton"}]
     1026 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
     1028 NEWTABLE                         R23 4 0
     1030 GETTABLEKS                       R24 R21 K338 ["SelectedInstanceRef"]
     1032 DUPTABLE                         R25 K430 [{"label", "validityBridge", "requirementMessage"}]
     1033 DUPTABLE                         R26 K432 [{["namespace"] = "SegmentMesh", ["key"] = "MeshInstanceLabel"}]
     1034 SETTABLEKS                       R26 R25 K148 ["label"]
     1036 GETTABLEKS                       R26 R16 K31 ["SegmentMesh"]
     1038 SETTABLEKS                       R26 R25 K429 ["validityBridge"]
     1040 DUPTABLE                         R26 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1041 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1043 SETTABLE                         R25 R23 R24
     1044 GETTABLEKS                       R25 R21 K338 ["SelectedInstanceRef"]
     1046 LOADK                            R26 K435 [".isValid"]
     1047 CONCAT                           R24 R25 R26
     1048 DUPTABLE                         R25 K436 [{"requirementMessage"}]
     1049 DUPTABLE                         R26 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1050 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1052 SETTABLE                         R25 R23 R24
     1053 GETTABLEKS                       R24 R21 K419 ["SelectedInstanceRefIsValid"]
     1055 DUPTABLE                         R25 K436 [{"requirementMessage"}]
     1056 DUPTABLE                         R26 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1057 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1059 SETTABLE                         R25 R23 R24
     1060 GETTABLEKS                       R24 R21 K421 ["Parts"]
     1062 DUPTABLE                         R25 K437 [{["label"], ["multiLine"] = False}]
     1063 DUPTABLE                         R26 K395 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
     1064 SETTABLEKS                       R26 R25 K148 ["label"]
     1066 SETTABLE                         R25 R23 R24
     1067 SETTABLEKS                       R23 R22 K141 ["rows"]
     1069 SETTABLEKS                       R22 R20 K31 ["SegmentMesh"]
     1071 DUPTABLE                         R21 K442 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["Mode"] = "mode", ["AutoSelectView"] = "autoSelectView"}]
     1072 GETTABLEKS                       R22 R5 K443 ["getFFlagGen3dTextureGenBatchedPreview"]
     1074 CALL                             R22 0 1
     1075 GETTABLEKS                       R23 R4 K444 ["FFlagAssistantTextureGenModelSelection"]
     1077 JUMPIFNOT                        R23 ; [+1]
     1078 NOT                              R23 R22
     1079 MOVE                             R24 R22
     1080 JUMPIFNOT                        R24 ; [+2]
     1081 GETTABLEKS                       R24 R4 K445 ["FFlagAssistantTextureGenAutoSelectView"]
     1083 DUPTABLE                         R25 K448 [{["formId"] = "generate_texture", ["heading"] = "/generate_texture", ["row"], ["description"], ["confirmButton"], ["imageSelection"], ["rows"]}]
     1084 SETTABLEKS                       R21 R25 K137 ["row"]
     1086 DUPTABLE                         R26 K449 [{["namespace"] = "TextureGen", ["key"] = "InputDisclaimer"}]
     1087 SETTABLEKS                       R26 R25 K343 ["description"]
     1089 DUPTABLE                         R26 K451 [{["namespace"] = "TextureGen", ["key"] = "InputGenerateTexture"}]
     1090 SETTABLEKS                       R26 R25 K138 ["confirmButton"]
     1092 GETTABLEKS                       R27 R4 K351 ["EngineFeatureAssistantGen3dImagePreview"]
     1094 JUMPIFNOT                        R27 ; [+43]
     1095 DUPTABLE                         R26 K457 [{["promptKey"], ["wizardMode"], ["model"], ["resolveSeedImageFromSelectedInstance"] = True, ["skipField"], ["skipValues"], ["useTexturePreview"], ["autoSelectViewField"]}]
     1096 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1098 SETTABLEKS                       R27 R26 K352 ["promptKey"]
     1100 GETTABLEKS                       R27 R4 K458 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
     1102 SETTABLEKS                       R27 R26 K353 ["wizardMode"]
     1104 GETTABLEKS                       R27 R4 K358 ["FStringAssistantMeshGenImageGenModelOverride"]
     1106 SETTABLEKS                       R27 R26 K354 ["model"]
     1108 JUMPIFNOT                        R23 ; [+3]
     1109 GETTABLEKS                       R27 R21 K438 ["Mode"]
     1111 JUMP                             ; [+1]
     1112 LOADNIL                          R27
     1113 SETTABLEKS                       R27 R26 K453 ["skipField"]
     1115 JUMPIFNOT                        R23 ; [+9]
     1116 NEWTABLE                         R27 0 1
     1118 GETTABLEKS                       R28 R9 K459 ["MODE"]
     1120 GETTABLEKS                       R28 R28 K324 ["Quality"]
     1122 SETLIST                          R27 R28 1 [1]
     1124 JUMP                             ; [+1]
     1125 LOADNIL                          R27
     1126 SETTABLEKS                       R27 R26 K454 ["skipValues"]
     1128 SETTABLEKS                       R22 R26 K455 ["useTexturePreview"]
     1130 JUMPIFNOT                        R24 ; [+3]
     1131 GETTABLEKS                       R27 R21 K440 ["AutoSelectView"]
     1133 JUMP                             ; [+1]
     1134 LOADNIL                          R27
     1135 SETTABLEKS                       R27 R26 K456 ["autoSelectViewField"]
     1137 JUMP                             ; [+1]
     1138 LOADNIL                          R26
     1139 SETTABLEKS                       R26 R25 K344 ["imageSelection"]
     1141 NEWTABLE                         R26 8 0
     1143 GETTABLEKS                       R27 R21 K338 ["SelectedInstanceRef"]
     1145 DUPTABLE                         R28 K460 [{"label", "instanceClasses", "validityBridge", "requirementMessage"}]
     1146 DUPTABLE                         R29 K462 [{["namespace"] = "TextureGen", ["key"] = "InputSelectedMesh"}]
     1147 SETTABLEKS                       R29 R28 K148 ["label"]
     1149 NEWTABLE                         R29 0 2
     1151 LOADK                            R30 K463 ["MeshPart"]
     1152 LOADK                            R31 K464 ["Model"]
     1153 SETLIST                          R29 R30 2 [1]
     1155 SETTABLEKS                       R29 R28 K400 ["instanceClasses"]
     1157 GETTABLEKS                       R29 R16 K21 ["TextureGen"]
     1159 SETTABLEKS                       R29 R28 K429 ["validityBridge"]
     1161 DUPTABLE                         R29 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1162 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1164 SETTABLE                         R28 R26 R27
     1165 GETTABLEKS                       R28 R21 K338 ["SelectedInstanceRef"]
     1167 LOADK                            R29 K435 [".isValid"]
     1168 CONCAT                           R27 R28 R29
     1169 DUPTABLE                         R28 K436 [{"requirementMessage"}]
     1170 DUPTABLE                         R29 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1171 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1173 SETTABLE                         R28 R26 R27
     1174 GETTABLEKS                       R27 R21 K419 ["SelectedInstanceRefIsValid"]
     1176 DUPTABLE                         R28 K436 [{"requirementMessage"}]
     1177 DUPTABLE                         R29 K434 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1178 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1180 SETTABLE                         R28 R26 R27
     1181 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1183 DUPTABLE                         R28 K385 [{["label"], ["multiLine"] = True, ["placeholder"]}]
     1184 DUPTABLE                         R29 K465 [{["namespace"] = "TextureGen", ["key"] = "InputPromptTitle"}]
     1185 SETTABLEKS                       R29 R28 K148 ["label"]
     1187 DUPTABLE                         R29 K466 [{["namespace"] = "TextureGen", ["key"] = "InputPromptPlaceholder"}]
     1188 SETTABLEKS                       R29 R28 K274 ["placeholder"]
     1190 SETTABLE                         R28 R26 R27
     1191 GETTABLEKS                       R27 R21 K328 ["HintImage"]
     1193 DUPTABLE                         R28 K166 [{"label"}]
     1194 DUPTABLE                         R29 K467 [{["namespace"] = "TextureGen", ["key"] = "InputHintImageTitle"}]
     1195 SETTABLEKS                       R29 R28 K148 ["label"]
     1197 SETTABLE                         R28 R26 R27
     1198 GETTABLEKS                       R27 R21 K438 ["Mode"]
     1200 DUPTABLE                         R28 K468 [{"label", "optionLabels", "infoPopover"}]
     1201 DUPTABLE                         R29 K470 [{["namespace"] = "TextureGen", ["key"] = "ModelSelectorTitle"}]
     1202 SETTABLEKS                       R29 R28 K148 ["label"]
     1204 NEWTABLE                         R29 2 0
     1206 GETTABLEKS                       R30 R9 K459 ["MODE"]
     1208 GETTABLEKS                       R30 R30 K471 ["Fast"]
     1210 DUPTABLE                         R31 K473 [{["namespace"] = "TextureGen", ["key"] = "ModelFast"}]
     1211 SETTABLE                         R31 R29 R30
     1212 GETTABLEKS                       R30 R9 K459 ["MODE"]
     1214 GETTABLEKS                       R30 R30 K324 ["Quality"]
     1216 DUPTABLE                         R31 K475 [{["namespace"] = "TextureGen", ["key"] = "ModelQuality"}]
     1217 SETTABLE                         R31 R29 R30
     1218 SETTABLEKS                       R29 R28 K149 ["optionLabels"]
     1220 GETTABLEKS                       R30 R4 K444 ["FFlagAssistantTextureGenModelSelection"]
     1222 JUMPIFNOT                        R30 ; [+8]
     1223 GETTABLEKS                       R30 R4 K476 ["FFlagTexture2ModelSupportBetaFeature"]
     1225 JUMPIFNOT                        R30 ; [+5]
     1226 DUPTABLE                         R29 K248 [{"body"}]
     1227 DUPTABLE                         R30 K478 [{["namespace"] = "TextureGen", ["key"] = "ModelQualityInfo"}]
     1228 SETTABLEKS                       R30 R29 K247 ["body"]
     1230 JUMP                             ; [+1]
     1231 LOADNIL                          R29
     1232 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
     1234 SETTABLE                         R28 R26 R27
     1235 GETTABLEKS                       R27 R21 K440 ["AutoSelectView"]
     1237 DUPTABLE                         R28 K479 [{"label", "renderer"}]
     1238 DUPTABLE                         R29 K481 [{["namespace"] = "TextureGen", ["key"] = "AutoSelectViewLabel"}]
     1239 SETTABLEKS                       R29 R28 K148 ["label"]
     1241 GETTABLEKS                       R29 R13 K482 ["LabeledBoolean"]
     1243 SETTABLEKS                       R29 R28 K169 ["renderer"]
     1245 SETTABLE                         R28 R26 R27
     1246 SETTABLEKS                       R26 R25 K141 ["rows"]
     1248 SETTABLEKS                       R25 R20 K21 ["TextureGen"]
     1250 SETTABLEKS                       R20 R0 K483 ["Configs"]
     1252 SETTABLEKS                       R16 R0 K484 ["ValidityBridge"]
     1254 SETTABLEKS                       R17 R0 K485 ["ValueChangedAction"]
     1256 SETTABLEKS                       R18 R0 K486 ["LiveChannelBridge"]
     1258 NEWTABLE                         R21 0 0
     1260 GETIMPORT                        R22 K488 [pairs]
     1262 MOVE                             R23 R20
     1263 CALL                             R22 1 3
     1264 FORGPREP_NEXT                    R22
     1265 GETTABLEKS                       R27 R26 K132 ["formId"]
     1267 SETTABLE                         R26 R21 R27
     1268 FORGLOOP                         R22 2 ; [-4]
     1270 LOADNIL                          R22
     1271 NEWCLOSURE                       R23 P6
     1272 CAPTURE                          REF R22
     1273 CAPTURE                          VAL R21
     1274 SETTABLEKS                       R23 R0 K489 ["getForm"]
     1276 DUPCLOSURE                       R23 K490 [PROTO_7]
     1277 CAPTURE                          VAL R0
     1278 SETTABLEKS                       R23 R0 K491 ["getSubmittedFields"]
     1280 DUPCLOSURE                       R23 K492 [PROTO_8]
     1281 CAPTURE                          VAL R0
     1282 CAPTURE                          VAL R19
     1283 SETTABLEKS                       R23 R0 K493 ["getRowPresentation"]
     1285 NEWCLOSURE                       R23 P9
     1286 CAPTURE                          REF R22
     1287 SETTABLEKS                       R23 R0 K494 ["_registerTestConfig"]
     1289 NEWCLOSURE                       R23 P10
     1290 CAPTURE                          REF R22
     1291 SETTABLEKS                       R23 R0 K495 ["_clearTestConfigs"]
     1293 CLOSEUPVALS                      R22
     1294 RETURN                           R0 1
