PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["pickedSlotIndex"]
        2 JUMPIFNOT                        R2 ; [+6]
        3 GETTABLEKS                       R2 R0 K1 ["slots"]
        5 GETTABLEKS                       R3 R0 K0 ["pickedSlotIndex"]
        7 GETTABLE                         R1 R2 R3
        8 JUMP                             ; [+1]
        9 LOADNIL                          R1
       10 JUMPIFNOT                        R1 ; [+3]
       11 GETTABLEKS                       R2 R1 K2 ["imageId"]
       13 RETURN                           R2 1
       14 LOADNIL                          R2
       15 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["createNextOrder"]
       10 CALL                             R2 0 1
       11 GETTABLEKS                       R3 R0 K3 ["state"]
       13 GETTABLEKS                       R5 R3 K4 ["stage"]
       15 JUMPIFEQKS                       R5 K5 ["Failed"] ; [+2]
       17 LOADB                            R4 0 +1
       18 LOADB                            R4 1
       19 GETTABLEKS                       R6 R3 K4 ["stage"]
       21 JUMPIFNOTEQKS                    R6 K6 ["Inserting"] ; [+2]
       23 LOADB                            R5 0 +1
       24 LOADB                            R5 1
       25 GETTABLEKS                       R7 R3 K7 ["failureReason"]
       27 GETUPVAL                         R8 3
       28 GETTABLEKS                       R8 R8 K8 ["Gen3dTypes"]
       30 GETTABLEKS                       R8 R8 K9 ["Enums"]
       32 GETTABLEKS                       R8 R8 K10 ["FailureReason"]
       34 GETTABLEKS                       R8 R8 K11 ["GenerationModerated"]
       36 JUMPIFNOTEQ                      R7 R8 ; [+7]
       38 LOADK                            R8 K12 ["Common"]
       39 LOADK                            R9 K11 ["GenerationModerated"]
       40 NAMECALL                         R6 R1 K13 ["getText"]
       42 CALL                             R6 3 1
       43 JUMP                             ; [+8]
       44 GETTABLEKS                       R6 R3 K14 ["errorMessage"]
       46 JUMPIF                           R6 ; [+5]
       47 LOADK                            R8 K12 ["Common"]
       48 LOADK                            R9 K15 ["UnknownError"]
       49 NAMECALL                         R6 R1 K13 ["getText"]
       51 CALL                             R6 3 1
       52 GETUPVAL                         R7 0
       53 GETTABLEKS                       R7 R7 K16 ["createElement"]
       55 GETUPVAL                         R8 4
       56 GETTABLEKS                       R8 R8 K17 ["View"]
       58 DUPTABLE                         R9 K22 [{["testId"] = "TextureGenCompletion", ["tag"] = "col gap-medium size-full-0 auto-y"}]
       59 DUPTABLE                         R10 K26 [{"Header", "Body", "Actions"}]
       60 GETUPVAL                         R11 0
       61 GETTABLEKS                       R11 R11 K16 ["createElement"]
       63 GETUPVAL                         R12 4
       64 GETTABLEKS                       R12 R12 K17 ["View"]
       66 DUPTABLE                         R13 K29 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-small size-full-0 auto-y"}]
       67 MOVE                             R14 R2
       68 CALL                             R14 0 1
       69 SETTABLEKS                       R14 R13 K27 ["LayoutOrder"]
       71 DUPTABLE                         R14 K32 [{"Status", "Title"}]
       72 JUMPIFNOT                        R4 ; [+27]
       73 GETUPVAL                         R15 0
       74 GETTABLEKS                       R15 R15 K16 ["createElement"]
       76 GETUPVAL                         R16 4
       77 GETTABLEKS                       R16 R16 K33 ["Icon"]
       79 DUPTABLE                         R17 K37 [{["LayoutOrder"] = 1, ["name"], ["size"]}]
       80 GETUPVAL                         R18 4
       81 GETTABLEKS                       R18 R18 K9 ["Enums"]
       83 GETTABLEKS                       R18 R18 K38 ["IconName"]
       85 GETTABLEKS                       R18 R18 K39 ["TriangleExclamation"]
       87 SETTABLEKS                       R18 R17 K35 ["name"]
       89 GETUPVAL                         R18 4
       90 GETTABLEKS                       R18 R18 K9 ["Enums"]
       92 GETTABLEKS                       R18 R18 K40 ["IconSize"]
       94 GETTABLEKS                       R18 R18 K41 ["Small"]
       96 SETTABLEKS                       R18 R17 K36 ["size"]
       98 CALL                             R15 2 1
       99 JUMP                             ; [+17]
      100 GETUPVAL                         R15 0
      101 GETTABLEKS                       R15 R15 K16 ["createElement"]
      103 GETUPVAL                         R16 4
      104 GETTABLEKS                       R16 R16 K42 ["Loading"]
      106 DUPTABLE                         R17 K43 [{["LayoutOrder"] = 1, ["size"]}]
      107 GETUPVAL                         R18 4
      108 GETTABLEKS                       R18 R18 K9 ["Enums"]
      110 GETTABLEKS                       R18 R18 K40 ["IconSize"]
      112 GETTABLEKS                       R18 R18 K41 ["Small"]
      114 SETTABLEKS                       R18 R17 K36 ["size"]
      116 CALL                             R15 2 1
      117 SETTABLEKS                       R15 R14 K30 ["Status"]
      119 GETUPVAL                         R15 0
      120 GETTABLEKS                       R15 R15 K16 ["createElement"]
      122 GETUPVAL                         R16 4
      123 GETTABLEKS                       R16 R16 K44 ["Text"]
      125 DUPTABLE                         R17 K48 [{["LayoutOrder"] = 2, ["Text"], ["testId"] = "TextureGenCompletionTitle", ["tag"] = "auto-xy text-title-small content-emphasis"}]
      126 LOADK                            R20 K49 ["TextureGen"]
      127 JUMPIFNOT                        R4 ; [+2]
      128 LOADK                            R21 K50 ["BoxRestyleFailed"]
      129 JUMP                             ; [+1]
      130 LOADK                            R21 K51 ["BoxRestyling"]
      131 NAMECALL                         R18 R1 K13 ["getText"]
      133 CALL                             R18 3 1
      134 SETTABLEKS                       R18 R17 K44 ["Text"]
      136 CALL                             R15 2 1
      137 SETTABLEKS                       R15 R14 K31 ["Title"]
      139 CALL                             R11 3 1
      140 SETTABLEKS                       R11 R10 K23 ["Header"]
      142 JUMPIFNOT                        R4 ; [+15]
      143 GETUPVAL                         R11 0
      144 GETTABLEKS                       R11 R11 K16 ["createElement"]
      146 GETUPVAL                         R12 4
      147 GETTABLEKS                       R12 R12 K44 ["Text"]
      149 DUPTABLE                         R13 K54 [{["LayoutOrder"], ["Text"], ["testId"] = "TextureGenCompletionError", ["tag"] = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis"}]
      150 MOVE                             R14 R2
      151 CALL                             R14 0 1
      152 SETTABLEKS                       R14 R13 K27 ["LayoutOrder"]
      154 SETTABLEKS                       R6 R13 K44 ["Text"]
      156 CALL                             R11 2 1
      157 JUMP                             ; [+75]
      158 GETUPVAL                         R11 0
      159 GETTABLEKS                       R11 R11 K16 ["createElement"]
      161 GETUPVAL                         R12 5
      162 DUPTABLE                         R13 K64 [{["LayoutOrder"], ["prompt"], ["detailsText"], ["inputsTitle"], ["inputImage"], ["outputTitle"], ["outputStatusText"], ["outputText"], ["isOutputInProgress"] = True}]
      163 MOVE                             R14 R2
      164 CALL                             R14 0 1
      165 SETTABLEKS                       R14 R13 K27 ["LayoutOrder"]
      167 GETTABLEKS                       R14 R3 K55 ["prompt"]
      169 SETTABLEKS                       R14 R13 K55 ["prompt"]
      171 LOADK                            R16 K49 ["TextureGen"]
      172 GETTABLEKS                       R18 R3 K65 ["model"]
      174 GETUPVAL                         R19 6
      175 GETTABLEKS                       R19 R19 K66 ["RbxTexture2"]
      177 JUMPIFNOTEQ                      R18 R19 ; [+3]
      179 LOADK                            R17 K67 ["ModelQuality"]
      180 JUMP                             ; [+1]
      181 LOADK                            R17 K68 ["ModelFast"]
      182 NAMECALL                         R14 R1 K13 ["getText"]
      184 CALL                             R14 3 1
      185 SETTABLEKS                       R14 R13 K56 ["detailsText"]
      187 LOADK                            R16 K69 ["MeshGenPanel"]
      188 LOADK                            R17 K70 ["Inputs"]
      189 NAMECALL                         R14 R1 K13 ["getText"]
      191 CALL                             R14 3 1
      192 SETTABLEKS                       R14 R13 K57 ["inputsTitle"]
      194 GETTABLEKS                       R16 R3 K71 ["pickedSlotIndex"]
      196 JUMPIFNOT                        R16 ; [+6]
      197 GETTABLEKS                       R16 R3 K72 ["slots"]
      199 GETTABLEKS                       R17 R3 K71 ["pickedSlotIndex"]
      201 GETTABLE                         R15 R16 R17
      202 JUMP                             ; [+1]
      203 LOADNIL                          R15
      204 JUMPIFNOT                        R15 ; [+3]
      205 GETTABLEKS                       R14 R15 K73 ["imageId"]
      207 JUMP                             ; [+1]
      208 LOADNIL                          R14
      209 SETTABLEKS                       R14 R13 K58 ["inputImage"]
      211 LOADK                            R16 K69 ["MeshGenPanel"]
      212 LOADK                            R17 K74 ["Output"]
      213 NAMECALL                         R14 R1 K13 ["getText"]
      215 CALL                             R14 3 1
      216 SETTABLEKS                       R14 R13 K59 ["outputTitle"]
      218 LOADK                            R16 K69 ["MeshGenPanel"]
      219 LOADK                            R17 K75 ["StatusGenerating"]
      220 NAMECALL                         R14 R1 K13 ["getText"]
      222 CALL                             R14 3 1
      223 SETTABLEKS                       R14 R13 K60 ["outputStatusText"]
      225 LOADK                            R16 K49 ["TextureGen"]
      226 LOADK                            R17 K76 ["OutputRestyling"]
      227 NAMECALL                         R14 R1 K13 ["getText"]
      229 CALL                             R14 3 1
      230 SETTABLEKS                       R14 R13 K61 ["outputText"]
      232 CALL                             R11 2 1
      233 SETTABLEKS                       R11 R10 K24 ["Body"]
      235 GETUPVAL                         R11 0
      236 GETTABLEKS                       R11 R11 K16 ["createElement"]
      238 GETUPVAL                         R12 4
      239 GETTABLEKS                       R12 R12 K17 ["View"]
      241 DUPTABLE                         R13 K78 [{["LayoutOrder"], ["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y"}]
      242 MOVE                             R14 R2
      243 CALL                             R14 0 1
      244 SETTABLEKS                       R14 R13 K27 ["LayoutOrder"]
      246 DUPTABLE                         R14 K83 [{"Elapsed", "Spacer", "Edit", "Action"}]
      247 JUMPIF                           R4 ; [+14]
      248 GETTABLEKS                       R16 R3 K84 ["texturingStartTime"]
      250 JUMPIFNOT                        R16 ; [+11]
      251 GETUPVAL                         R15 0
      252 GETTABLEKS                       R15 R15 K16 ["createElement"]
      254 GETUPVAL                         R16 7
      255 DUPTABLE                         R17 K87 [{["LayoutOrder"] = 0, ["startTime"]}]
      256 GETTABLEKS                       R18 R3 K84 ["texturingStartTime"]
      258 SETTABLEKS                       R18 R17 K86 ["startTime"]
      260 CALL                             R15 2 1
      261 JUMP                             ; [+1]
      262 LOADNIL                          R15
      263 SETTABLEKS                       R15 R14 K79 ["Elapsed"]
      265 GETUPVAL                         R15 0
      266 GETTABLEKS                       R15 R15 K16 ["createElement"]
      268 GETUPVAL                         R16 4
      269 GETTABLEKS                       R16 R16 K17 ["View"]
      271 DUPTABLE                         R17 K89 [{["LayoutOrder"], ["tag"] = "fill"}]
      272 JUMPIFNOT                        R4 ; [+2]
      273 LOADN                            R18 3
      274 JUMP                             ; [+1]
      275 LOADN                            R18 1
      276 SETTABLEKS                       R18 R17 K27 ["LayoutOrder"]
      278 CALL                             R15 2 1
      279 SETTABLEKS                       R15 R14 K80 ["Spacer"]
      281 JUMPIFNOT                        R4 ; [+41]
      282 GETTABLEKS                       R16 R0 K90 ["onEdit"]
      284 JUMPIFNOT                        R16 ; [+38]
      285 GETUPVAL                         R15 0
      286 GETTABLEKS                       R15 R15 K16 ["createElement"]
      288 GETUPVAL                         R16 4
      289 GETTABLEKS                       R16 R16 K91 ["Button"]
      291 DUPTABLE                         R17 K96 [{["LayoutOrder"] = 1, ["text"], ["onActivated"], ["variant"], ["size"], ["testId"] = "TextureGenCompletionEdit"}]
      292 LOADK                            R20 K49 ["TextureGen"]
      293 LOADK                            R21 K97 ["EditPrompt"]
      294 NAMECALL                         R18 R1 K13 ["getText"]
      296 CALL                             R18 3 1
      297 SETTABLEKS                       R18 R17 K92 ["text"]
      299 GETTABLEKS                       R18 R0 K90 ["onEdit"]
      301 SETTABLEKS                       R18 R17 K93 ["onActivated"]
      303 GETUPVAL                         R18 4
      304 GETTABLEKS                       R18 R18 K9 ["Enums"]
      306 GETTABLEKS                       R18 R18 K98 ["ButtonVariant"]
      308 GETTABLEKS                       R18 R18 K99 ["Standard"]
      310 SETTABLEKS                       R18 R17 K94 ["variant"]
      312 GETUPVAL                         R18 4
      313 GETTABLEKS                       R18 R18 K9 ["Enums"]
      315 GETTABLEKS                       R18 R18 K100 ["InputSize"]
      317 GETTABLEKS                       R18 R18 K101 ["XSmall"]
      319 SETTABLEKS                       R18 R17 K36 ["size"]
      321 CALL                             R15 2 1
      322 JUMP                             ; [+1]
      323 LOADNIL                          R15
      324 SETTABLEKS                       R15 R14 K81 ["Edit"]
      326 JUMPIF                           R4 ; [+1]
      327 JUMPIFNOT                        R5 ; [+51]
      328 GETUPVAL                         R15 0
      329 GETTABLEKS                       R15 R15 K16 ["createElement"]
      331 GETUPVAL                         R16 4
      332 GETTABLEKS                       R16 R16 K91 ["Button"]
      334 DUPTABLE                         R17 K102 [{["LayoutOrder"] = 2, ["text"], ["onActivated"], ["variant"], ["size"], ["testId"]}]
      335 LOADK                            R20 K12 ["Common"]
      336 JUMPIFNOT                        R4 ; [+2]
      337 LOADK                            R21 K103 ["TryAgain"]
      338 JUMP                             ; [+1]
      339 LOADK                            R21 K104 ["Cancel"]
      340 NAMECALL                         R18 R1 K13 ["getText"]
      342 CALL                             R18 3 1
      343 SETTABLEKS                       R18 R17 K92 ["text"]
      345 JUMPIFNOT                        R4 ; [+3]
      346 GETTABLEKS                       R18 R0 K105 ["onRetry"]
      348 JUMP                             ; [+2]
      349 GETTABLEKS                       R18 R0 K106 ["onCancel"]
      351 SETTABLEKS                       R18 R17 K93 ["onActivated"]
      353 GETUPVAL                         R18 4
      354 GETTABLEKS                       R18 R18 K9 ["Enums"]
      356 GETTABLEKS                       R18 R18 K98 ["ButtonVariant"]
      358 GETTABLEKS                       R18 R18 K99 ["Standard"]
      360 SETTABLEKS                       R18 R17 K94 ["variant"]
      362 GETUPVAL                         R18 4
      363 GETTABLEKS                       R18 R18 K9 ["Enums"]
      365 GETTABLEKS                       R18 R18 K100 ["InputSize"]
      367 GETTABLEKS                       R18 R18 K101 ["XSmall"]
      369 SETTABLEKS                       R18 R17 K36 ["size"]
      371 JUMPIFNOT                        R4 ; [+2]
      372 LOADK                            R18 K107 ["TextureGenCompletionTryAgain"]
      373 JUMP                             ; [+1]
      374 LOADK                            R18 K108 ["TextureGenCompletionCancel"]
      375 SETTABLEKS                       R18 R17 K18 ["testId"]
      377 CALL                             R15 2 1
      378 JUMP                             ; [+1]
      379 LOADNIL                          R15
      380 SETTABLEKS                       R15 R14 K82 ["Action"]
      382 CALL                             R11 3 1
      383 SETTABLEKS                       R11 R10 K25 ["Actions"]
      385 CALL                             R7 3 -1
      386 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Components"]
       13 GETTABLEKS                       R2 R2 K8 ["CompletionContent"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Components"]
       22 GETTABLEKS                       R3 R3 K9 ["MeshGenPanel"]
       24 GETTABLEKS                       R3 R3 K10 ["ElapsedTime"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K5 [require]
       29 GETTABLEKS                       R4 R0 K11 ["Packages"]
       31 GETTABLEKS                       R4 R4 K12 ["Foundation"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K11 ["Packages"]
       38 GETTABLEKS                       R5 R5 K13 ["Gen3dCore"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K11 ["Packages"]
       45 GETTABLEKS                       R6 R6 K14 ["StudioFoundation"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R5 R5 K15 ["Contexts"]
       50 GETTABLEKS                       R5 R5 K16 ["Localization"]
       52 GETIMPORT                        R6 K5 [require]
       54 GETTABLEKS                       R7 R0 K11 ["Packages"]
       56 GETTABLEKS                       R7 R7 K17 ["React"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K11 ["Packages"]
       63 GETTABLEKS                       R8 R8 K18 ["ReactUtils"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Src"]
       70 GETTABLEKS                       R9 R9 K19 ["Types"]
       72 CALL                             R8 1 1
       73 GETTABLEKS                       R9 R4 K20 ["Constants"]
       75 GETTABLEKS                       R9 R9 K21 ["Enums"]
       77 GETTABLEKS                       R9 R9 K22 ["TextureGenModel"]
       79 DUPCLOSURE                       R10 K23 [PROTO_0]
       80 DUPCLOSURE                       R11 K24 [PROTO_1]
       81 CAPTURE                          VAL R6
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R4
       85 CAPTURE                          VAL R3
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R9
       88 CAPTURE                          VAL R2
       89 RETURN                           R11 1
