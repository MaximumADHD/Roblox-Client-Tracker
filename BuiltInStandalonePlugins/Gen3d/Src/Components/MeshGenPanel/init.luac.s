PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["generation"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADK                            R1 K1 ["Completion"]
        4 RETURN                           R1 1
        5 GETTABLEKS                       R2 R0 K2 ["referenceSlots"]
        7 LENGTH                           R1 R2
        8 LOADN                            R2 0
        9 JUMPIFNOTLT                      R2 R1 ; [+3]
       11 LOADK                            R1 K3 ["Reference"]
       12 RETURN                           R1 1
       13 LOADK                            R1 K4 ["Prompt"]
       14 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["imageIds"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 MOVE                             R7 R0
        9 GETIMPORT                        R8 K3 [Content.fromUri]
       11 MOVE                             R9 R5
       12 CALL                             R8 1 -1
       13 FASTCALL                         TABLE_INSERT ; [+2]
       14 GETIMPORT                        R6 K6 [table.insert]
       16 CALL                             R6 -1 0
       17 FORGLOOP                         R1 2 ; [-10]
       19 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["imageIds"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R1
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["revert"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["accept"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["viewModel"]
        2 GETTABLEKS                       R2 R1 K1 ["generation"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["isFinished"]
        7 MOVE                             R4 R2
        8 CALL                             R3 1 1
        9 GETTABLEKS                       R4 R1 K3 ["promptImages"]
       11 GETUPVAL                         R5 1
       12 GETTABLEKS                       R5 R5 K4 ["useMemo"]
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          VAL R4
       16 NEWTABLE                         R7 0 1
       18 GETTABLEKS                       R8 R4 K5 ["imageIds"]
       20 SETLIST                          R7 R8 1 [1]
       22 CALL                             R5 2 1
       23 GETTABLEKS                       R6 R1 K6 ["removePromptImage"]
       25 GETUPVAL                         R7 1
       26 GETTABLEKS                       R7 R7 K7 ["useCallback"]
       28 NEWCLOSURE                       R8 P1
       29 CAPTURE                          VAL R4
       30 CAPTURE                          VAL R6
       31 NEWTABLE                         R9 0 2
       33 GETTABLEKS                       R10 R4 K5 ["imageIds"]
       35 MOVE                             R11 R6
       36 SETLIST                          R9 R10 2 [1]
       38 CALL                             R7 2 1
       39 NEWTABLE                         R8 0 3
       41 DUPTABLE                         R9 K16 [{["name"] = "Prompt", ["hasCloseButton"] = True, ["content"], ["leadingActions"], ["secondaryAction"], ["primaryAction"]}]
       42 DUPTABLE                         R10 K18 [{"PromptImages", "Prompt"}]
       43 GETUPVAL                         R11 2
       44 GETUPVAL                         R12 1
       45 GETTABLEKS                       R12 R12 K19 ["createElement"]
       47 GETUPVAL                         R13 3
       48 DUPTABLE                         R14 K29 [{["images"], ["isLoading"], ["errorMessage"], ["onRemove"], ["thumbnailSize"], ["testId"] = "MeshGenPromptImage", ["LayoutOrder"] = 1}]
       49 SETTABLEKS                       R5 R14 K20 ["images"]
       51 GETTABLEKS                       R15 R4 K21 ["isLoading"]
       53 SETTABLEKS                       R15 R14 K21 ["isLoading"]
       55 GETTABLEKS                       R15 R4 K22 ["errorMessage"]
       57 SETTABLEKS                       R15 R14 K22 ["errorMessage"]
       59 SETTABLEKS                       R7 R14 K23 ["onRemove"]
       61 GETUPVAL                         R15 4
       62 SETTABLEKS                       R15 R14 K24 ["thumbnailSize"]
       64 CALL                             R12 2 -1
       65 CALL                             R11 -1 1
       66 SETTABLEKS                       R11 R10 K17 ["PromptImages"]
       68 GETUPVAL                         R11 2
       69 GETUPVAL                         R12 1
       70 GETTABLEKS                       R12 R12 K19 ["createElement"]
       72 GETUPVAL                         R13 5
       73 DUPTABLE                         R14 K33 [{["prompt"], ["onPromptChanged"], ["LayoutOrder"] = 2}]
       74 GETTABLEKS                       R15 R1 K30 ["prompt"]
       76 SETTABLEKS                       R15 R14 K30 ["prompt"]
       78 GETTABLEKS                       R15 R1 K34 ["setPrompt"]
       80 SETTABLEKS                       R15 R14 K31 ["onPromptChanged"]
       82 CALL                             R12 2 -1
       83 CALL                             R11 -1 1
       84 SETTABLEKS                       R11 R10 K9 ["Prompt"]
       86 SETTABLEKS                       R10 R9 K12 ["content"]
       88 DUPTABLE                         R10 K36 [{"Options"}]
       89 GETUPVAL                         R11 2
       90 GETUPVAL                         R12 1
       91 GETTABLEKS                       R12 R12 K19 ["createElement"]
       93 GETUPVAL                         R13 6
       94 DUPTABLE                         R14 K41 [{"options", "onOptionsChanged", "onAddImage", "isAddImageDisabled"}]
       95 GETTABLEKS                       R15 R1 K37 ["options"]
       97 SETTABLEKS                       R15 R14 K37 ["options"]
       99 GETTABLEKS                       R15 R1 K42 ["setOptions"]
      101 SETTABLEKS                       R15 R14 K38 ["onOptionsChanged"]
      103 GETTABLEKS                       R15 R1 K43 ["addPromptImage"]
      105 SETTABLEKS                       R15 R14 K39 ["onAddImage"]
      107 GETTABLEKS                       R15 R4 K21 ["isLoading"]
      109 JUMPIF                           R15 ; [+10]
      110 GETTABLEKS                       R17 R4 K5 ["imageIds"]
      112 LENGTH                           R16 R17
      113 GETUPVAL                         R17 0
      114 GETTABLEKS                       R17 R17 K44 ["MAX_PROMPT_IMAGES"]
      116 JUMPIFLE                         R17 R16 ; [+2]
      118 LOADB                            R15 0 +1
      119 LOADB                            R15 1
      120 SETTABLEKS                       R15 R14 K40 ["isAddImageDisabled"]
      122 CALL                             R12 2 -1
      123 CALL                             R11 -1 1
      124 SETTABLEKS                       R11 R10 K35 ["Options"]
      126 SETTABLEKS                       R10 R9 K13 ["leadingActions"]
      128 DUPTABLE                         R10 K49 [{["text"] = "Cancel", ["onActivated"], ["testId"] = "MeshGenCancel"}]
      129 GETTABLEKS                       R11 R1 K50 ["discard"]
      131 SETTABLEKS                       R11 R10 K47 ["onActivated"]
      133 SETTABLEKS                       R10 R9 K14 ["secondaryAction"]
      135 DUPTABLE                         R10 K54 [{["text"] = "Preview", ["testId"] = "MeshGenPreview", ["isDisabled"], ["onActivated"]}]
      136 LOADB                            R11 1
      137 GETTABLEKS                       R12 R1 K30 ["prompt"]
      139 JUMPIFEQKS                       R12 K55 [""] ; [+3]
      141 GETTABLEKS                       R11 R4 K21 ["isLoading"]
      143 SETTABLEKS                       R11 R10 K53 ["isDisabled"]
      145 GETTABLEKS                       R11 R1 K56 ["generateReferences"]
      147 SETTABLEKS                       R11 R10 K47 ["onActivated"]
      149 SETTABLEKS                       R10 R9 K15 ["primaryAction"]
      151 DUPTABLE                         R10 K59 [{["name"] = "Reference", ["hasCloseButton"] = False, ["content"], ["secondaryAction"], ["primaryAction"]}]
      152 DUPTABLE                         R11 K60 [{"Reference"}]
      153 GETUPVAL                         R12 2
      154 GETUPVAL                         R13 1
      155 GETTABLEKS                       R13 R13 K19 ["createElement"]
      157 GETUPVAL                         R14 7
      158 DUPTABLE                         R15 K64 [{"slots", "selectedIndex", "onSelect"}]
      159 GETTABLEKS                       R16 R1 K65 ["referenceSlots"]
      161 SETTABLEKS                       R16 R15 K61 ["slots"]
      163 GETTABLEKS                       R16 R1 K66 ["selectedReferenceIndex"]
      165 SETTABLEKS                       R16 R15 K62 ["selectedIndex"]
      167 GETTABLEKS                       R16 R1 K67 ["selectReference"]
      169 SETTABLEKS                       R16 R15 K63 ["onSelect"]
      171 CALL                             R13 2 -1
      172 CALL                             R12 -1 1
      173 SETTABLEKS                       R12 R11 K57 ["Reference"]
      175 SETTABLEKS                       R11 R10 K12 ["content"]
      177 DUPTABLE                         R11 K49 [{["text"] = "Cancel", ["onActivated"], ["testId"] = "MeshGenCancel"}]
      178 GETTABLEKS                       R12 R1 K50 ["discard"]
      180 SETTABLEKS                       R12 R11 K47 ["onActivated"]
      182 SETTABLEKS                       R11 R10 K14 ["secondaryAction"]
      184 DUPTABLE                         R11 K70 [{["text"] = "Generate", ["testId"] = "MeshGenGenerate", ["isDisabled"], ["onActivated"]}]
      185 GETTABLEKS                       R13 R1 K66 ["selectedReferenceIndex"]
      187 JUMPIFEQKNIL                     R13 ; [+2]
      189 LOADB                            R12 0 +1
      190 LOADB                            R12 1
      191 SETTABLEKS                       R12 R11 K53 ["isDisabled"]
      193 GETTABLEKS                       R12 R1 K71 ["generate"]
      195 SETTABLEKS                       R12 R11 K47 ["onActivated"]
      197 SETTABLEKS                       R11 R10 K15 ["primaryAction"]
      199 DUPTABLE                         R11 K74 [{["name"] = "Completion", ["hasCloseButton"] = True, ["hasBackButton"] = False, ["content"], ["leadingActions"], ["secondaryAction"], ["primaryAction"]}]
      200 DUPTABLE                         R12 K75 [{"Completion"}]
      201 GETUPVAL                         R13 2
      202 GETUPVAL                         R14 1
      203 GETTABLEKS                       R14 R14 K19 ["createElement"]
      205 GETUPVAL                         R15 8
      206 DUPTABLE                         R16 K78 [{["prompt"], ["generation"], ["modelName"] = "Cube 3D"}]
      207 GETTABLEKS                       R17 R1 K30 ["prompt"]
      209 SETTABLEKS                       R17 R16 K30 ["prompt"]
      211 SETTABLEKS                       R2 R16 K1 ["generation"]
      213 CALL                             R14 2 -1
      214 CALL                             R13 -1 1
      215 SETTABLEKS                       R13 R12 K72 ["Completion"]
      217 SETTABLEKS                       R12 R11 K12 ["content"]
      219 DUPTABLE                         R12 K80 [{"Elapsed"}]
      220 JUMPIFNOT                        R2 ; [+19]
      221 GETUPVAL                         R14 0
      222 GETTABLEKS                       R14 R14 K81 ["isInProgress"]
      224 MOVE                             R15 R2
      225 CALL                             R14 1 1
      226 JUMPIFNOT                        R14 ; [+13]
      227 GETUPVAL                         R13 2
      228 GETUPVAL                         R14 1
      229 GETTABLEKS                       R14 R14 K19 ["createElement"]
      231 GETUPVAL                         R15 9
      232 DUPTABLE                         R16 K83 [{"startTime"}]
      233 GETTABLEKS                       R17 R2 K82 ["startTime"]
      235 SETTABLEKS                       R17 R16 K82 ["startTime"]
      237 CALL                             R14 2 -1
      238 CALL                             R13 -1 1
      239 JUMP                             ; [+1]
      240 LOADNIL                          R13
      241 SETTABLEKS                       R13 R12 K79 ["Elapsed"]
      243 SETTABLEKS                       R12 R11 K13 ["leadingActions"]
      245 JUMPIFNOT                        R3 ; [+7]
      246 DUPTABLE                         R12 K86 [{["text"] = "Revert", ["testId"] = "MeshGenRevert", ["onActivated"]}]
      247 NEWCLOSURE                       R13 P2
      248 CAPTURE                          VAL R1
      249 CAPTURE                          VAL R0
      250 SETTABLEKS                       R13 R12 K47 ["onActivated"]
      252 JUMP                             ; [+6]
      253 DUPTABLE                         R12 K87 [{["text"] = "Cancel", ["testId"] = "MeshGenCancel", ["onActivated"]}]
      254 NEWCLOSURE                       R13 P3
      255 CAPTURE                          VAL R1
      256 CAPTURE                          VAL R0
      257 SETTABLEKS                       R13 R12 K47 ["onActivated"]
      259 SETTABLEKS                       R12 R11 K14 ["secondaryAction"]
      261 JUMPIFNOT                        R3 ; [+7]
      262 DUPTABLE                         R12 K90 [{["text"] = "Accept", ["testId"] = "MeshGenAccept", ["onActivated"]}]
      263 NEWCLOSURE                       R13 P4
      264 CAPTURE                          VAL R1
      265 CAPTURE                          VAL R0
      266 SETTABLEKS                       R13 R12 K47 ["onActivated"]
      268 JUMP                             ; [+1]
      269 LOADNIL                          R12
      270 SETTABLEKS                       R12 R11 K15 ["primaryAction"]
      272 SETLIST                          R8 R9 3 [1]
      274 GETUPVAL                         R9 1
      275 GETTABLEKS                       R9 R9 K19 ["createElement"]
      277 GETUPVAL                         R10 10
      278 DUPTABLE                         R11 K98 [{["pages"], ["initialPageName"], ["onClose"], ["closeTestId"] = "MeshGenClose", ["backTestId"] = "MeshGenBack", ["LayoutOrder"]}]
      279 SETTABLEKS                       R8 R11 K91 ["pages"]
      281 GETTABLEKS                       R13 R1 K1 ["generation"]
      283 JUMPIFNOT                        R13 ; [+2]
      284 LOADK                            R12 K72 ["Completion"]
      285 JUMP                             ; [+9]
      286 GETTABLEKS                       R14 R1 K65 ["referenceSlots"]
      288 LENGTH                           R13 R14
      289 LOADN                            R14 0
      290 JUMPIFNOTLT                      R14 R13 ; [+3]
      292 LOADK                            R12 K57 ["Reference"]
      293 JUMP                             ; [+1]
      294 LOADK                            R12 K9 ["Prompt"]
      295 SETTABLEKS                       R12 R11 K92 ["initialPageName"]
      297 GETTABLEKS                       R12 R0 K93 ["onClose"]
      299 SETTABLEKS                       R12 R11 K93 ["onClose"]
      301 GETTABLEKS                       R12 R0 K27 ["LayoutOrder"]
      303 SETTABLEKS                       R12 R11 K27 ["LayoutOrder"]
      305 CALL                             R9 2 -1
      306 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Gen3dCore"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Util"]
       27 GETTABLEKS                       R4 R4 K11 ["as"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Util"]
       36 GETTABLEKS                       R5 R5 K12 ["MeshGenViewModel"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETIMPORT                        R6 K1 [script]
       43 GETTABLEKS                       R6 R6 K13 ["CompletionContent"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETIMPORT                        R7 K1 [script]
       50 GETTABLEKS                       R7 R7 K14 ["ElapsedTime"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETIMPORT                        R8 K1 [script]
       57 GETTABLEKS                       R8 R8 K15 ["PromptContent"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETIMPORT                        R9 K1 [script]
       64 GETTABLEKS                       R9 R9 K16 ["PromptOptions"]
       66 CALL                             R8 1 1
       67 GETIMPORT                        R9 K5 [require]
       69 GETTABLEKS                       R10 R0 K9 ["Src"]
       71 GETTABLEKS                       R10 R10 K17 ["Components"]
       73 GETTABLEKS                       R10 R10 K18 ["TextureGenPanel"]
       75 GETTABLEKS                       R10 R10 K19 ["ImagePreviewRow"]
       77 CALL                             R9 1 1
       78 GETTABLEKS                       R10 R1 K17 ["Components"]
       80 GETTABLEKS                       R10 R10 K20 ["ImageAttachments"]
       82 GETTABLEKS                       R11 R1 K17 ["Components"]
       84 GETTABLEKS                       R11 R11 K21 ["PageLayout"]
       86 GETIMPORT                        R12 K24 [UDim2.fromOffset]
       88 LOADN                            R13 96
       89 LOADN                            R14 96
       90 CALL                             R12 2 1
       91 DUPCLOSURE                       R13 K25 [PROTO_0]
       92 DUPCLOSURE                       R14 K26 [PROTO_6]
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R10
       97 CAPTURE                          VAL R12
       98 CAPTURE                          VAL R7
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R9
      101 CAPTURE                          VAL R5
      102 CAPTURE                          VAL R6
      103 CAPTURE                          VAL R11
      104 RETURN                           R14 1
