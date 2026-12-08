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
      568 DUPTABLE                         R21 K265 [{["TextPrompt"] = "textPrompt"}]
      569 DUPTABLE                         R22 K268 [{["formId"] = "generate_avatar", ["heading"] = "/generate_avatar", ["row"], ["confirmButton"], ["rows"]}]
      570 SETTABLEKS                       R21 R22 K137 ["row"]
      572 DUPTABLE                         R23 K271 [{["namespace"] = "AvatarGen", ["key"] = "InputGenerateAvatar"}]
      573 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
      575 NEWTABLE                         R23 1 0
      577 GETTABLEKS                       R24 R21 K39 ["TextPrompt"]
      579 DUPTABLE                         R25 K273 [{["label"], ["multiLine"] = True, ["placeholder"], ["requirementMessage"]}]
      580 DUPTABLE                         R26 K275 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      581 SETTABLEKS                       R26 R25 K148 ["label"]
      583 DUPTABLE                         R26 K277 [{["namespace"] = "AvatarGen", ["key"] = "InputPromptPlaceholder"}]
      584 SETTABLEKS                       R26 R25 K272 ["placeholder"]
      586 DUPTABLE                         R26 K279 [{["namespace"] = "AvatarGen", ["key"] = "PromptRequired"}]
      587 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
      589 SETTABLE                         R25 R23 R24
      590 SETTABLEKS                       R23 R22 K141 ["rows"]
      592 SETTABLEKS                       R22 R20 K269 ["AvatarGen"]
      594 GETTABLEKS                       R21 R8 K280 ["Row"]
      596 GETTABLEKS                       R22 R8 K281 ["ModelSegment"]
      598 GETTABLEKS                       R23 R5 K282 ["Constants"]
      600 GETTABLEKS                       R23 R23 K283 ["Enums"]
      602 GETTABLEKS                       R23 R23 K284 ["SceneQuality"]
      604 NEWTABLE                         R24 2 0
      606 GETTABLEKS                       R25 R22 K285 ["ProcModels"]
      608 DUPTABLE                         R26 K287 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModels"}]
      609 SETTABLE                         R26 R24 R25
      610 GETTABLEKS                       R25 R22 K288 ["ProcModelsAndMeshes"]
      612 DUPTABLE                         R26 K289 [{["namespace"] = "GenerateLayout", ["key"] = "ProcModelsAndMeshes"}]
      613 SETTABLE                         R26 R24 R25
      614 NEWTABLE                         R25 4 0
      616 GETTABLEKS                       R26 R23 K290 ["Minimal"]
      618 DUPTABLE                         R27 K292 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMinimal"}]
      619 SETTABLE                         R27 R25 R26
      620 GETTABLEKS                       R26 R23 K293 ["Low"]
      622 DUPTABLE                         R27 K295 [{["namespace"] = "GenerateLayout", ["key"] = "QualityLow"}]
      623 SETTABLE                         R27 R25 R26
      624 GETTABLEKS                       R26 R23 K296 ["Medium"]
      626 DUPTABLE                         R27 K298 [{["namespace"] = "GenerateLayout", ["key"] = "QualityMedium"}]
      627 SETTABLE                         R27 R25 R26
      628 GETTABLEKS                       R26 R23 K299 ["High"]
      630 DUPTABLE                         R27 K301 [{["namespace"] = "GenerateLayout", ["key"] = "QualityHigh"}]
      631 SETTABLE                         R27 R25 R26
      632 DUPTABLE                         R26 K304 [{["formId"], ["cancelInFooter"] = True, ["heading"] = "/generate_scene", ["row"], ["confirmButton"], ["rows"]}]
      633 GETTABLEKS                       R27 R8 K305 ["FormId"]
      635 SETTABLEKS                       R27 R26 K132 ["formId"]
      637 SETTABLEKS                       R21 R26 K137 ["row"]
      639 DUPTABLE                         R27 K307 [{["namespace"] = "GenerateLayout", ["key"] = "Generate"}]
      640 SETTABLEKS                       R27 R26 K138 ["confirmButton"]
      642 NEWTABLE                         R27 4 0
      644 GETTABLEKS                       R28 R21 K308 ["Size"]
      646 DUPTABLE                         R29 K311 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      647 DUPTABLE                         R30 K313 [{["namespace"] = "GenerateLayout", ["key"] = "SceneSize"}]
      648 SETTABLEKS                       R30 R29 K148 ["label"]
      650 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      652 SETTABLEKS                       R30 R29 K309 ["liveChannelBridge"]
      654 SETTABLE                         R29 R27 R28
      655 GETTABLEKS                       R28 R21 K314 ["Position"]
      657 DUPTABLE                         R29 K311 [{["label"], ["liveChannelBridge"], ["roundToWholeStud"] = True}]
      658 DUPTABLE                         R30 K315 [{["namespace"] = "GenerateLayout", ["key"] = "Position"}]
      659 SETTABLEKS                       R30 R29 K148 ["label"]
      661 GETTABLEKS                       R30 R18 K35 ["LayoutGenSceneBox"]
      663 SETTABLEKS                       R30 R29 K309 ["liveChannelBridge"]
      665 SETTABLE                         R29 R27 R28
      666 GETTABLEKS                       R28 R21 K316 ["UseMeshGen"]
      668 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      669 DUPTABLE                         R30 K318 [{["namespace"] = "GenerateLayout", ["key"] = "Models"}]
      670 SETTABLEKS                       R30 R29 K148 ["label"]
      672 SETTABLEKS                       R24 R29 K149 ["optionLabels"]
      674 SETTABLE                         R29 R27 R28
      675 GETTABLEKS                       R28 R21 K319 ["Quality"]
      677 DUPTABLE                         R29 K150 [{"label", "optionLabels"}]
      678 DUPTABLE                         R30 K320 [{["namespace"] = "GenerateLayout", ["key"] = "Quality"}]
      679 SETTABLEKS                       R30 R29 K148 ["label"]
      681 SETTABLEKS                       R25 R29 K149 ["optionLabels"]
      683 SETTABLE                         R29 R27 R28
      684 SETTABLEKS                       R27 R26 K141 ["rows"]
      686 SETTABLEKS                       R26 R20 K321 ["GenerateSceneBounds"]
      688 DUPTABLE                         R21 K335 [{["PromptMode"] = "promptMode", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["MaxTriangles"] = "maxTriangles", ["TextPartNames"] = "textPartNames", ["ImagePartNames"] = "imagePartNames", ["SuggestSegmentation"] = "suggestSegmentation", ["SelectedInstanceRef"] = "selectedInstanceRef"}]
      689 DUPTABLE                         R22 K77 [{["visible"] = True, ["enabled"] = True}]
      690 DUPTABLE                         R23 K79 [{["visible"] = False, ["enabled"] = False}]
      691 DUPTABLE                         R24 K340 [{["formId"] = "generate_mesh", ["heading"] = "/generate_mesh", ["row"], ["description"], ["confirmButton"], ["axisResolver"], ["imageSelection"], ["rows"]}]
      692 SETTABLEKS                       R21 R24 K137 ["row"]
      694 DUPTABLE                         R25 K342 [{["namespace"] = "MeshGen", ["key"] = "InputDisclaimer"}]
      695 SETTABLEKS                       R25 R24 K338 ["description"]
      697 DUPTABLE                         R25 K344 [{["namespace"] = "MeshGen", ["key"] = "InputGenerateMesh"}]
      698 SETTABLEKS                       R25 R24 K138 ["confirmButton"]
      700 DUPCLOSURE                       R25 K345 [PROTO_5]
      701 CAPTURE                          VAL R21
      702 CAPTURE                          VAL R14
      703 CAPTURE                          VAL R23
      704 CAPTURE                          VAL R22
      705 SETTABLEKS                       R25 R24 K140 ["axisResolver"]
      707 GETTABLEKS                       R26 R4 K346 ["EngineFeatureAssistantGen3dImagePreview"]
      709 JUMPIFNOT                        R26 ; [+31]
      710 DUPTABLE                         R25 K351 [{"promptKey", "wizardMode", "model", "segmentationFold"}]
      711 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      713 SETTABLEKS                       R26 R25 K347 ["promptKey"]
      715 GETTABLEKS                       R26 R4 K352 ["FFlagAssistantImageSelectionWizardModeMeshGen"]
      717 SETTABLEKS                       R26 R25 K348 ["wizardMode"]
      719 GETTABLEKS                       R26 R4 K353 ["FStringAssistantMeshGenImageGenModelOverride"]
      721 SETTABLEKS                       R26 R25 K349 ["model"]
      723 DUPTABLE                         R26 K357 [{"kind", "partNamesKey", "suggestKey"}]
      724 GETTABLEKS                       R27 R3 K358 ["SEGMENTATION_FOLD_KIND"]
      726 GETTABLEKS                       R27 R27 K359 ["Gen3D"]
      728 SETTABLEKS                       R27 R26 K354 ["kind"]
      730 GETTABLEKS                       R27 R21 K327 ["TextPartNames"]
      732 SETTABLEKS                       R27 R26 K355 ["partNamesKey"]
      734 GETTABLEKS                       R27 R21 K331 ["SuggestSegmentation"]
      736 SETTABLEKS                       R27 R26 K356 ["suggestKey"]
      738 SETTABLEKS                       R26 R25 K350 ["segmentationFold"]
      740 JUMP                             ; [+1]
      741 LOADNIL                          R25
      742 SETTABLEKS                       R25 R24 K339 ["imageSelection"]
      744 NEWTABLE                         R25 8 0
      746 GETTABLEKS                       R26 R21 K29 ["PromptMode"]
      748 DUPTABLE                         R27 K361 [{"label", "optionLabels", "optionBadges"}]
      749 DUPTABLE                         R28 K363 [{["namespace"] = "MeshGen", ["key"] = "InputPromptModeTitle"}]
      750 SETTABLEKS                       R28 R27 K148 ["label"]
      752 NEWTABLE                         R28 2 0
      754 GETTABLEKS                       R29 R14 K364 ["Text"]
      756 DUPTABLE                         R30 K367 [{["namespace"] = "Gen3d", ["key"] = "PromptModeText"}]
      757 SETTABLE                         R30 R28 R29
      758 GETTABLEKS                       R29 R14 K368 ["Image"]
      760 DUPTABLE                         R30 K370 [{["namespace"] = "Gen3d", ["key"] = "PromptModeImage"}]
      761 SETTABLE                         R30 R28 R29
      762 SETTABLEKS                       R28 R27 K149 ["optionLabels"]
      764 NEWTABLE                         R28 2 0
      766 GETTABLEKS                       R29 R14 K364 ["Text"]
      768 MOVE                             R30 R15
      769 DUPTABLE                         R31 K374 [{"kind", "field", "cases", "default"}]
      770 GETTABLEKS                       R32 R12 K375 ["Branch"]
      772 SETTABLEKS                       R32 R31 K354 ["kind"]
      774 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      776 SETTABLEKS                       R32 R31 K371 ["field"]
      778 NEWTABLE                         R32 1 0
      780 GETTABLEKS                       R33 R14 K368 ["Image"]
      782 MOVE                             R34 R15
      783 DUPTABLE                         R35 K376 [{"kind", "field"}]
      784 GETTABLEKS                       R36 R12 K377 ["NonEmpty"]
      786 SETTABLEKS                       R36 R35 K354 ["kind"]
      788 GETTABLEKS                       R36 R21 K39 ["TextPrompt"]
      790 SETTABLEKS                       R36 R35 K371 ["field"]
      792 CALL                             R34 1 1
      793 SETTABLE                         R34 R32 R33
      794 SETTABLEKS                       R32 R31 K372 ["cases"]
      796 MOVE                             R32 R15
      797 DUPTABLE                         R33 K378 [{"kind"}]
      798 GETTABLEKS                       R34 R12 K379 ["Never"]
      800 SETTABLEKS                       R34 R33 K354 ["kind"]
      802 CALL                             R32 1 1
      803 SETTABLEKS                       R32 R31 K373 ["default"]
      805 CALL                             R30 1 1
      806 SETTABLE                         R30 R28 R29
      807 GETTABLEKS                       R29 R14 K368 ["Image"]
      809 MOVE                             R30 R15
      810 DUPTABLE                         R31 K374 [{"kind", "field", "cases", "default"}]
      811 GETTABLEKS                       R32 R12 K375 ["Branch"]
      813 SETTABLEKS                       R32 R31 K354 ["kind"]
      815 GETTABLEKS                       R32 R21 K29 ["PromptMode"]
      817 SETTABLEKS                       R32 R31 K371 ["field"]
      819 NEWTABLE                         R32 1 0
      821 GETTABLEKS                       R33 R14 K364 ["Text"]
      823 MOVE                             R34 R15
      824 DUPTABLE                         R35 K376 [{"kind", "field"}]
      825 GETTABLEKS                       R36 R12 K377 ["NonEmpty"]
      827 SETTABLEKS                       R36 R35 K354 ["kind"]
      829 GETTABLEKS                       R36 R21 K323 ["HintImage"]
      831 SETTABLEKS                       R36 R35 K371 ["field"]
      833 CALL                             R34 1 1
      834 SETTABLE                         R34 R32 R33
      835 SETTABLEKS                       R32 R31 K372 ["cases"]
      837 MOVE                             R32 R15
      838 DUPTABLE                         R33 K378 [{"kind"}]
      839 GETTABLEKS                       R34 R12 K379 ["Never"]
      841 SETTABLEKS                       R34 R33 K354 ["kind"]
      843 CALL                             R32 1 1
      844 SETTABLEKS                       R32 R31 K373 ["default"]
      846 CALL                             R30 1 1
      847 SETTABLE                         R30 R28 R29
      848 SETTABLEKS                       R28 R27 K360 ["optionBadges"]
      850 SETTABLE                         R27 R25 R26
      851 GETTABLEKS                       R26 R21 K39 ["TextPrompt"]
      853 DUPTABLE                         R27 K380 [{["label"], ["multiLine"] = True, ["placeholder"]}]
      854 DUPTABLE                         R28 K275 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      855 SETTABLEKS                       R28 R27 K148 ["label"]
      857 DUPTABLE                         R28 K382 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
      858 SETTABLEKS                       R28 R27 K272 ["placeholder"]
      860 SETTABLE                         R27 R25 R26
      861 GETTABLEKS                       R26 R21 K323 ["HintImage"]
      863 DUPTABLE                         R27 K166 [{"label"}]
      864 DUPTABLE                         R28 K384 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
      865 SETTABLEKS                       R28 R27 K148 ["label"]
      867 SETTABLE                         R27 R25 R26
      868 GETTABLEKS                       R26 R21 K325 ["MaxTriangles"]
      870 DUPTABLE                         R27 K166 [{"label"}]
      871 DUPTABLE                         R28 K386 [{["namespace"] = "MeshGen", ["key"] = "InputTriangleCountTitle"}]
      872 SETTABLEKS                       R28 R27 K148 ["label"]
      874 SETTABLE                         R27 R25 R26
      875 GETTABLEKS                       R26 R21 K327 ["TextPartNames"]
      877 DUPTABLE                         R27 K388 [{"label", "suggestion"}]
      878 DUPTABLE                         R28 K390 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      879 SETTABLEKS                       R28 R27 K148 ["label"]
      881 DUPTABLE                         R28 K393 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "mesh"}]
      882 GETTABLEKS                       R29 R21 K39 ["TextPrompt"]
      884 SETTABLEKS                       R29 R28 K347 ["promptKey"]
      886 GETTABLEKS                       R29 R21 K331 ["SuggestSegmentation"]
      888 SETTABLEKS                       R29 R28 K356 ["suggestKey"]
      890 SETTABLEKS                       R28 R27 K387 ["suggestion"]
      892 SETTABLE                         R27 R25 R26
      893 GETTABLEKS                       R26 R21 K329 ["ImagePartNames"]
      895 DUPTABLE                         R27 K166 [{"label"}]
      896 DUPTABLE                         R28 K390 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
      897 SETTABLEKS                       R28 R27 K148 ["label"]
      899 SETTABLE                         R27 R25 R26
      900 GETTABLEKS                       R26 R21 K331 ["SuggestSegmentation"]
      902 DUPTABLE                         R27 K394 [{"renderer"}]
      903 GETTABLEKS                       R28 R13 K331 ["SuggestSegmentation"]
      905 SETTABLEKS                       R28 R27 K169 ["renderer"]
      907 SETTABLE                         R27 R25 R26
      908 GETTABLEKS                       R26 R21 K333 ["SelectedInstanceRef"]
      910 DUPTABLE                         R27 K396 [{["label"], ["internal"] = True, ["instanceClasses"]}]
      911 DUPTABLE                         R28 K398 [{["namespace"] = "MeshGen", ["key"] = "InputBoundingBox"}]
      912 SETTABLEKS                       R28 R27 K148 ["label"]
      914 NEWTABLE                         R28 0 1
      916 GETTABLEKS                       R30 R5 K399 ["getFFlagGen3dSharedMeshGenOps"]
      918 CALL                             R30 0 1
      919 JUMPIFNOT                        R30 ; [+5]
      920 GETTABLEKS                       R29 R5 K15 ["MeshGenConstants"]
      922 GETTABLEKS                       R29 R29 K400 ["BOUNDING_BOX_INSTANCE_TYPE"]
      924 JUMP                             ; [+2]
      925 GETTABLEKS                       R29 R6 K400 ["BOUNDING_BOX_INSTANCE_TYPE"]
      927 SETLIST                          R28 R29 1 [1]
      929 SETTABLEKS                       R28 R27 K395 ["instanceClasses"]
      931 SETTABLE                         R27 R25 R26
      932 SETTABLEKS                       R25 R24 K141 ["rows"]
      934 SETTABLEKS                       R24 R20 K14 ["MeshGen"]
      936 DUPTABLE                         R21 K404 [{["Prompt"] = "prompt", ["HintImage"] = "hintImage", ["PartNames"] = "partNames", ["SuggestSegmentation"] = "suggestSegmentation"}]
      937 DUPTABLE                         R22 K407 [{["formId"] = "generate_procedural_model", ["heading"] = "/generate_procedural_model", ["row"], ["imageSelection"], ["rows"]}]
      938 SETTABLEKS                       R21 R22 K137 ["row"]
      940 GETTABLEKS                       R24 R4 K346 ["EngineFeatureAssistantGen3dImagePreview"]
      942 JUMPIFNOT                        R24 ; [+14]
      943 DUPTABLE                         R23 K408 [{"promptKey", "wizardMode", "model"}]
      944 GETTABLEKS                       R24 R21 K155 ["Prompt"]
      946 SETTABLEKS                       R24 R23 K347 ["promptKey"]
      948 GETTABLEKS                       R24 R4 K409 ["FFlagAssistantImageSelectionWizardModePrimitiveGen"]
      950 SETTABLEKS                       R24 R23 K348 ["wizardMode"]
      952 GETTABLEKS                       R24 R4 K353 ["FStringAssistantMeshGenImageGenModelOverride"]
      954 SETTABLEKS                       R24 R23 K349 ["model"]
      956 JUMP                             ; [+1]
      957 LOADNIL                          R23
      958 SETTABLEKS                       R23 R22 K339 ["imageSelection"]
      960 NEWTABLE                         R23 4 0
      962 GETTABLEKS                       R24 R21 K155 ["Prompt"]
      964 DUPTABLE                         R25 K380 [{["label"], ["multiLine"] = True, ["placeholder"]}]
      965 DUPTABLE                         R26 K275 [{["namespace"] = "MeshGen", ["key"] = "InputPromptTitle"}]
      966 SETTABLEKS                       R26 R25 K148 ["label"]
      968 DUPTABLE                         R26 K382 [{["namespace"] = "Segmentation", ["key"] = "TextPrompt"}]
      969 SETTABLEKS                       R26 R25 K272 ["placeholder"]
      971 SETTABLE                         R25 R23 R24
      972 GETTABLEKS                       R24 R21 K323 ["HintImage"]
      974 DUPTABLE                         R25 K166 [{"label"}]
      975 DUPTABLE                         R26 K384 [{["namespace"] = "MeshGen", ["key"] = "InputHintImageTitle"}]
      976 SETTABLEKS                       R26 R25 K148 ["label"]
      978 SETTABLE                         R25 R23 R24
      979 GETTABLEKS                       R24 R21 K402 ["PartNames"]
      981 DUPTABLE                         R25 K388 [{"label", "suggestion"}]
      982 DUPTABLE                         R26 K411 [{["namespace"] = "PrimitiveGen", ["key"] = "InputPartNamesTitle"}]
      983 SETTABLEKS                       R26 R25 K148 ["label"]
      985 DUPTABLE                         R26 K413 [{["promptKey"], ["suggestKey"], ["modelFlow"] = "procedural"}]
      986 GETTABLEKS                       R27 R21 K155 ["Prompt"]
      988 SETTABLEKS                       R27 R26 K347 ["promptKey"]
      990 GETTABLEKS                       R27 R21 K331 ["SuggestSegmentation"]
      992 SETTABLEKS                       R27 R26 K356 ["suggestKey"]
      994 SETTABLEKS                       R26 R25 K387 ["suggestion"]
      996 SETTABLE                         R25 R23 R24
      997 GETTABLEKS                       R24 R21 K331 ["SuggestSegmentation"]
      999 DUPTABLE                         R25 K394 [{"renderer"}]
     1000 GETTABLEKS                       R26 R13 K331 ["SuggestSegmentation"]
     1002 SETTABLEKS                       R26 R25 K169 ["renderer"]
     1004 SETTABLE                         R25 R23 R24
     1005 SETTABLEKS                       R23 R22 K141 ["rows"]
     1007 SETTABLEKS                       R22 R20 K410 ["PrimitiveGen"]
     1009 DUPTABLE                         R21 K418 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["Parts"] = "parts"}]
     1010 DUPTABLE                         R22 K421 [{["formId"] = "segment_mesh", ["heading"] = "/segment_mesh", ["row"], ["confirmButton"], ["rows"]}]
     1011 SETTABLEKS                       R21 R22 K137 ["row"]
     1013 DUPTABLE                         R23 K423 [{["namespace"] = "SegmentMesh", ["key"] = "ConfirmButton"}]
     1014 SETTABLEKS                       R23 R22 K138 ["confirmButton"]
     1016 NEWTABLE                         R23 4 0
     1018 GETTABLEKS                       R24 R21 K333 ["SelectedInstanceRef"]
     1020 DUPTABLE                         R25 K425 [{"label", "validityBridge", "requirementMessage"}]
     1021 DUPTABLE                         R26 K427 [{["namespace"] = "SegmentMesh", ["key"] = "MeshInstanceLabel"}]
     1022 SETTABLEKS                       R26 R25 K148 ["label"]
     1024 GETTABLEKS                       R26 R16 K31 ["SegmentMesh"]
     1026 SETTABLEKS                       R26 R25 K424 ["validityBridge"]
     1028 DUPTABLE                         R26 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1029 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1031 SETTABLE                         R25 R23 R24
     1032 GETTABLEKS                       R25 R21 K333 ["SelectedInstanceRef"]
     1034 LOADK                            R26 K430 [".isValid"]
     1035 CONCAT                           R24 R25 R26
     1036 DUPTABLE                         R25 K431 [{"requirementMessage"}]
     1037 DUPTABLE                         R26 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1038 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1040 SETTABLE                         R25 R23 R24
     1041 GETTABLEKS                       R24 R21 K414 ["SelectedInstanceRefIsValid"]
     1043 DUPTABLE                         R25 K431 [{"requirementMessage"}]
     1044 DUPTABLE                         R26 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1045 SETTABLEKS                       R26 R25 K153 ["requirementMessage"]
     1047 SETTABLE                         R25 R23 R24
     1048 GETTABLEKS                       R24 R21 K416 ["Parts"]
     1050 DUPTABLE                         R25 K432 [{["label"], ["multiLine"] = False}]
     1051 DUPTABLE                         R26 K390 [{["namespace"] = "MeshGen", ["key"] = "InputPartNamesTitle"}]
     1052 SETTABLEKS                       R26 R25 K148 ["label"]
     1054 SETTABLE                         R25 R23 R24
     1055 SETTABLEKS                       R23 R22 K141 ["rows"]
     1057 SETTABLEKS                       R22 R20 K31 ["SegmentMesh"]
     1059 DUPTABLE                         R21 K437 [{["SelectedInstanceRef"] = "selectedInstanceRef", ["SelectedInstanceRefIsValid"] = "selectedInstanceRef.isValid", ["TextPrompt"] = "textPrompt", ["HintImage"] = "hintImage", ["Mode"] = "mode", ["AutoSelectView"] = "autoSelectView"}]
     1060 GETTABLEKS                       R22 R5 K438 ["getFFlagGen3dTextureGenBatchedPreview"]
     1062 CALL                             R22 0 1
     1063 GETTABLEKS                       R23 R4 K439 ["FFlagAssistantTextureGenModelSelection"]
     1065 JUMPIFNOT                        R23 ; [+1]
     1066 NOT                              R23 R22
     1067 MOVE                             R24 R22
     1068 JUMPIFNOT                        R24 ; [+2]
     1069 GETTABLEKS                       R24 R4 K440 ["FFlagAssistantTextureGenAutoSelectView"]
     1071 DUPTABLE                         R25 K443 [{["formId"] = "generate_texture", ["heading"] = "/generate_texture", ["row"], ["description"], ["confirmButton"], ["imageSelection"], ["rows"]}]
     1072 SETTABLEKS                       R21 R25 K137 ["row"]
     1074 DUPTABLE                         R26 K444 [{["namespace"] = "TextureGen", ["key"] = "InputDisclaimer"}]
     1075 SETTABLEKS                       R26 R25 K338 ["description"]
     1077 DUPTABLE                         R26 K446 [{["namespace"] = "TextureGen", ["key"] = "InputGenerateTexture"}]
     1078 SETTABLEKS                       R26 R25 K138 ["confirmButton"]
     1080 GETTABLEKS                       R27 R4 K346 ["EngineFeatureAssistantGen3dImagePreview"]
     1082 JUMPIFNOT                        R27 ; [+43]
     1083 DUPTABLE                         R26 K452 [{["promptKey"], ["wizardMode"], ["model"], ["resolveSeedImageFromSelectedInstance"] = True, ["skipField"], ["skipValues"], ["useTexturePreview"], ["autoSelectViewField"]}]
     1084 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1086 SETTABLEKS                       R27 R26 K347 ["promptKey"]
     1088 GETTABLEKS                       R27 R4 K453 ["FFlagAssistantImageSelectionWizardModeTextureGen"]
     1090 SETTABLEKS                       R27 R26 K348 ["wizardMode"]
     1092 GETTABLEKS                       R27 R4 K353 ["FStringAssistantMeshGenImageGenModelOverride"]
     1094 SETTABLEKS                       R27 R26 K349 ["model"]
     1096 JUMPIFNOT                        R23 ; [+3]
     1097 GETTABLEKS                       R27 R21 K433 ["Mode"]
     1099 JUMP                             ; [+1]
     1100 LOADNIL                          R27
     1101 SETTABLEKS                       R27 R26 K448 ["skipField"]
     1103 JUMPIFNOT                        R23 ; [+9]
     1104 NEWTABLE                         R27 0 1
     1106 GETTABLEKS                       R28 R9 K454 ["MODE"]
     1108 GETTABLEKS                       R28 R28 K319 ["Quality"]
     1110 SETLIST                          R27 R28 1 [1]
     1112 JUMP                             ; [+1]
     1113 LOADNIL                          R27
     1114 SETTABLEKS                       R27 R26 K449 ["skipValues"]
     1116 SETTABLEKS                       R22 R26 K450 ["useTexturePreview"]
     1118 JUMPIFNOT                        R24 ; [+3]
     1119 GETTABLEKS                       R27 R21 K435 ["AutoSelectView"]
     1121 JUMP                             ; [+1]
     1122 LOADNIL                          R27
     1123 SETTABLEKS                       R27 R26 K451 ["autoSelectViewField"]
     1125 JUMP                             ; [+1]
     1126 LOADNIL                          R26
     1127 SETTABLEKS                       R26 R25 K339 ["imageSelection"]
     1129 NEWTABLE                         R26 8 0
     1131 GETTABLEKS                       R27 R21 K333 ["SelectedInstanceRef"]
     1133 DUPTABLE                         R28 K455 [{"label", "instanceClasses", "validityBridge", "requirementMessage"}]
     1134 DUPTABLE                         R29 K457 [{["namespace"] = "TextureGen", ["key"] = "InputSelectedMesh"}]
     1135 SETTABLEKS                       R29 R28 K148 ["label"]
     1137 NEWTABLE                         R29 0 2
     1139 LOADK                            R30 K458 ["MeshPart"]
     1140 LOADK                            R31 K459 ["Model"]
     1141 SETLIST                          R29 R30 2 [1]
     1143 SETTABLEKS                       R29 R28 K395 ["instanceClasses"]
     1145 GETTABLEKS                       R29 R16 K21 ["TextureGen"]
     1147 SETTABLEKS                       R29 R28 K424 ["validityBridge"]
     1149 DUPTABLE                         R29 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1150 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1152 SETTABLE                         R28 R26 R27
     1153 GETTABLEKS                       R28 R21 K333 ["SelectedInstanceRef"]
     1155 LOADK                            R29 K430 [".isValid"]
     1156 CONCAT                           R27 R28 R29
     1157 DUPTABLE                         R28 K431 [{"requirementMessage"}]
     1158 DUPTABLE                         R29 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1159 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1161 SETTABLE                         R28 R26 R27
     1162 GETTABLEKS                       R27 R21 K414 ["SelectedInstanceRefIsValid"]
     1164 DUPTABLE                         R28 K431 [{"requirementMessage"}]
     1165 DUPTABLE                         R29 K429 [{["namespace"] = "SegmentMesh", ["key"] = "RequiresSingleMeshPart"}]
     1166 SETTABLEKS                       R29 R28 K153 ["requirementMessage"]
     1168 SETTABLE                         R28 R26 R27
     1169 GETTABLEKS                       R27 R21 K39 ["TextPrompt"]
     1171 DUPTABLE                         R28 K380 [{["label"], ["multiLine"] = True, ["placeholder"]}]
     1172 DUPTABLE                         R29 K460 [{["namespace"] = "TextureGen", ["key"] = "InputPromptTitle"}]
     1173 SETTABLEKS                       R29 R28 K148 ["label"]
     1175 DUPTABLE                         R29 K461 [{["namespace"] = "TextureGen", ["key"] = "InputPromptPlaceholder"}]
     1176 SETTABLEKS                       R29 R28 K272 ["placeholder"]
     1178 SETTABLE                         R28 R26 R27
     1179 GETTABLEKS                       R27 R21 K323 ["HintImage"]
     1181 DUPTABLE                         R28 K166 [{"label"}]
     1182 DUPTABLE                         R29 K462 [{["namespace"] = "TextureGen", ["key"] = "InputHintImageTitle"}]
     1183 SETTABLEKS                       R29 R28 K148 ["label"]
     1185 SETTABLE                         R28 R26 R27
     1186 GETTABLEKS                       R27 R21 K433 ["Mode"]
     1188 DUPTABLE                         R28 K463 [{"label", "optionLabels", "infoPopover"}]
     1189 DUPTABLE                         R29 K465 [{["namespace"] = "TextureGen", ["key"] = "ModelSelectorTitle"}]
     1190 SETTABLEKS                       R29 R28 K148 ["label"]
     1192 NEWTABLE                         R29 2 0
     1194 GETTABLEKS                       R30 R9 K454 ["MODE"]
     1196 GETTABLEKS                       R30 R30 K466 ["Fast"]
     1198 DUPTABLE                         R31 K468 [{["namespace"] = "TextureGen", ["key"] = "ModelFast"}]
     1199 SETTABLE                         R31 R29 R30
     1200 GETTABLEKS                       R30 R9 K454 ["MODE"]
     1202 GETTABLEKS                       R30 R30 K319 ["Quality"]
     1204 DUPTABLE                         R31 K470 [{["namespace"] = "TextureGen", ["key"] = "ModelQuality"}]
     1205 SETTABLE                         R31 R29 R30
     1206 SETTABLEKS                       R29 R28 K149 ["optionLabels"]
     1208 GETTABLEKS                       R30 R4 K439 ["FFlagAssistantTextureGenModelSelection"]
     1210 JUMPIFNOT                        R30 ; [+8]
     1211 GETTABLEKS                       R30 R4 K471 ["FFlagTexture2ModelSupportBetaFeature"]
     1213 JUMPIFNOT                        R30 ; [+5]
     1214 DUPTABLE                         R29 K248 [{"body"}]
     1215 DUPTABLE                         R30 K473 [{["namespace"] = "TextureGen", ["key"] = "ModelQualityInfo"}]
     1216 SETTABLEKS                       R30 R29 K247 ["body"]
     1218 JUMP                             ; [+1]
     1219 LOADNIL                          R29
     1220 SETTABLEKS                       R29 R28 K244 ["infoPopover"]
     1222 SETTABLE                         R28 R26 R27
     1223 GETTABLEKS                       R27 R21 K435 ["AutoSelectView"]
     1225 DUPTABLE                         R28 K474 [{"label", "renderer"}]
     1226 DUPTABLE                         R29 K476 [{["namespace"] = "TextureGen", ["key"] = "AutoSelectViewLabel"}]
     1227 SETTABLEKS                       R29 R28 K148 ["label"]
     1229 GETTABLEKS                       R29 R13 K477 ["LabeledBoolean"]
     1231 SETTABLEKS                       R29 R28 K169 ["renderer"]
     1233 SETTABLE                         R28 R26 R27
     1234 SETTABLEKS                       R26 R25 K141 ["rows"]
     1236 SETTABLEKS                       R25 R20 K21 ["TextureGen"]
     1238 SETTABLEKS                       R20 R0 K478 ["Configs"]
     1240 SETTABLEKS                       R16 R0 K479 ["ValidityBridge"]
     1242 SETTABLEKS                       R17 R0 K480 ["ValueChangedAction"]
     1244 SETTABLEKS                       R18 R0 K481 ["LiveChannelBridge"]
     1246 NEWTABLE                         R21 0 0
     1248 GETIMPORT                        R22 K483 [pairs]
     1250 MOVE                             R23 R20
     1251 CALL                             R22 1 3
     1252 FORGPREP_NEXT                    R22
     1253 GETTABLEKS                       R27 R26 K132 ["formId"]
     1255 SETTABLE                         R26 R21 R27
     1256 FORGLOOP                         R22 2 ; [-4]
     1258 LOADNIL                          R22
     1259 NEWCLOSURE                       R23 P6
     1260 CAPTURE                          REF R22
     1261 CAPTURE                          VAL R21
     1262 SETTABLEKS                       R23 R0 K484 ["getForm"]
     1264 DUPCLOSURE                       R23 K485 [PROTO_7]
     1265 CAPTURE                          VAL R0
     1266 SETTABLEKS                       R23 R0 K486 ["getSubmittedFields"]
     1268 DUPCLOSURE                       R23 K487 [PROTO_8]
     1269 CAPTURE                          VAL R0
     1270 CAPTURE                          VAL R19
     1271 SETTABLEKS                       R23 R0 K488 ["getRowPresentation"]
     1273 NEWCLOSURE                       R23 P9
     1274 CAPTURE                          REF R22
     1275 SETTABLEKS                       R23 R0 K489 ["_registerTestConfig"]
     1277 NEWCLOSURE                       R23 P10
     1278 CAPTURE                          REF R22
     1279 SETTABLEKS                       R23 R0 K490 ["_clearTestConfigs"]
     1281 CLOSEUPVALS                      R22
     1282 RETURN                           R0 1
