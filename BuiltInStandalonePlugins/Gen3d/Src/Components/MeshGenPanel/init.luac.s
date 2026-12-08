PROTO_0:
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

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["imageIds"]
        3 GETTABLE                         R1 R2 R0
        4 JUMPIFNOT                        R1 ; [+3]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R1
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["cancel"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K1 ["onClose"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["viewModel"]
        2 GETTABLEKS                       R2 R1 K1 ["generation"]
        4 GETTABLEKS                       R3 R1 K2 ["promptImages"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K3 ["useMemo"]
        9 NEWCLOSURE                       R5 P0
       10 CAPTURE                          VAL R3
       11 NEWTABLE                         R6 0 1
       13 GETTABLEKS                       R7 R3 K4 ["imageIds"]
       15 SETLIST                          R6 R7 1 [1]
       17 CALL                             R4 2 1
       18 GETTABLEKS                       R5 R1 K5 ["removePromptImage"]
       20 GETUPVAL                         R6 0
       21 GETTABLEKS                       R6 R6 K6 ["useCallback"]
       23 NEWCLOSURE                       R7 P1
       24 CAPTURE                          VAL R3
       25 CAPTURE                          VAL R5
       26 NEWTABLE                         R8 0 2
       28 GETTABLEKS                       R9 R3 K4 ["imageIds"]
       30 MOVE                             R10 R5
       31 SETLIST                          R8 R9 2 [1]
       33 CALL                             R6 2 1
       34 NEWTABLE                         R7 0 3
       36 DUPTABLE                         R8 K15 [{["name"] = "Prompt", ["hasCloseButton"] = True, ["content"], ["leadingActions"], ["secondaryAction"], ["primaryAction"]}]
       37 DUPTABLE                         R9 K17 [{"PromptImages", "Prompt"}]
       38 GETUPVAL                         R10 1
       39 GETUPVAL                         R11 0
       40 GETTABLEKS                       R11 R11 K18 ["createElement"]
       42 GETUPVAL                         R12 2
       43 DUPTABLE                         R13 K28 [{["images"], ["isLoading"], ["errorMessage"], ["onRemove"], ["thumbnailSize"], ["testId"] = "MeshGenPromptImage", ["LayoutOrder"] = 1}]
       44 SETTABLEKS                       R4 R13 K19 ["images"]
       46 GETTABLEKS                       R14 R3 K20 ["isLoading"]
       48 SETTABLEKS                       R14 R13 K20 ["isLoading"]
       50 GETTABLEKS                       R14 R3 K21 ["errorMessage"]
       52 SETTABLEKS                       R14 R13 K21 ["errorMessage"]
       54 SETTABLEKS                       R6 R13 K22 ["onRemove"]
       56 GETUPVAL                         R14 3
       57 SETTABLEKS                       R14 R13 K23 ["thumbnailSize"]
       59 CALL                             R11 2 -1
       60 CALL                             R10 -1 1
       61 SETTABLEKS                       R10 R9 K16 ["PromptImages"]
       63 GETUPVAL                         R10 1
       64 GETUPVAL                         R11 0
       65 GETTABLEKS                       R11 R11 K18 ["createElement"]
       67 GETUPVAL                         R12 4
       68 DUPTABLE                         R13 K32 [{["prompt"], ["onPromptChanged"], ["LayoutOrder"] = 2}]
       69 GETTABLEKS                       R14 R1 K29 ["prompt"]
       71 SETTABLEKS                       R14 R13 K29 ["prompt"]
       73 GETTABLEKS                       R14 R1 K33 ["setPrompt"]
       75 SETTABLEKS                       R14 R13 K30 ["onPromptChanged"]
       77 CALL                             R11 2 -1
       78 CALL                             R10 -1 1
       79 SETTABLEKS                       R10 R9 K8 ["Prompt"]
       81 SETTABLEKS                       R9 R8 K11 ["content"]
       83 DUPTABLE                         R9 K35 [{"Options"}]
       84 GETUPVAL                         R10 1
       85 GETUPVAL                         R11 0
       86 GETTABLEKS                       R11 R11 K18 ["createElement"]
       88 GETUPVAL                         R12 5
       89 DUPTABLE                         R13 K40 [{"options", "onOptionsChanged", "onAddImage", "isAddImageDisabled"}]
       90 GETTABLEKS                       R14 R1 K36 ["options"]
       92 SETTABLEKS                       R14 R13 K36 ["options"]
       94 GETTABLEKS                       R14 R1 K41 ["setOptions"]
       96 SETTABLEKS                       R14 R13 K37 ["onOptionsChanged"]
       98 GETTABLEKS                       R14 R1 K42 ["addPromptImage"]
      100 SETTABLEKS                       R14 R13 K38 ["onAddImage"]
      102 GETTABLEKS                       R14 R3 K20 ["isLoading"]
      104 JUMPIF                           R14 ; [+10]
      105 GETTABLEKS                       R16 R3 K4 ["imageIds"]
      107 LENGTH                           R15 R16
      108 GETUPVAL                         R16 6
      109 GETTABLEKS                       R16 R16 K43 ["MAX_PROMPT_IMAGES"]
      111 JUMPIFLE                         R16 R15 ; [+2]
      113 LOADB                            R14 0 +1
      114 LOADB                            R14 1
      115 SETTABLEKS                       R14 R13 K39 ["isAddImageDisabled"]
      117 CALL                             R11 2 -1
      118 CALL                             R10 -1 1
      119 SETTABLEKS                       R10 R9 K34 ["Options"]
      121 SETTABLEKS                       R9 R8 K12 ["leadingActions"]
      123 DUPTABLE                         R9 K48 [{["text"] = "Cancel", ["onActivated"], ["testId"] = "MeshGenCancel"}]
      124 GETTABLEKS                       R10 R0 K49 ["onClose"]
      126 SETTABLEKS                       R10 R9 K46 ["onActivated"]
      128 SETTABLEKS                       R9 R8 K13 ["secondaryAction"]
      130 DUPTABLE                         R9 K53 [{["text"] = "Preview", ["testId"] = "MeshGenPreview", ["isDisabled"], ["onActivated"]}]
      131 LOADB                            R10 1
      132 GETTABLEKS                       R11 R1 K29 ["prompt"]
      134 JUMPIFEQKS                       R11 K54 [""] ; [+3]
      136 GETTABLEKS                       R10 R3 K20 ["isLoading"]
      138 SETTABLEKS                       R10 R9 K52 ["isDisabled"]
      140 GETTABLEKS                       R10 R1 K55 ["generateReferences"]
      142 SETTABLEKS                       R10 R9 K46 ["onActivated"]
      144 SETTABLEKS                       R9 R8 K14 ["primaryAction"]
      146 DUPTABLE                         R9 K58 [{["name"] = "Reference", ["hasCloseButton"] = False, ["content"], ["secondaryAction"], ["primaryAction"]}]
      147 DUPTABLE                         R10 K59 [{"Reference"}]
      148 GETUPVAL                         R11 1
      149 GETUPVAL                         R12 0
      150 GETTABLEKS                       R12 R12 K18 ["createElement"]
      152 GETUPVAL                         R13 7
      153 DUPTABLE                         R14 K63 [{"slots", "selectedIndex", "onSelect"}]
      154 GETTABLEKS                       R15 R1 K64 ["referenceSlots"]
      156 SETTABLEKS                       R15 R14 K60 ["slots"]
      158 GETTABLEKS                       R15 R1 K65 ["selectedReferenceIndex"]
      160 SETTABLEKS                       R15 R14 K61 ["selectedIndex"]
      162 GETTABLEKS                       R15 R1 K66 ["selectReference"]
      164 SETTABLEKS                       R15 R14 K62 ["onSelect"]
      166 CALL                             R12 2 -1
      167 CALL                             R11 -1 1
      168 SETTABLEKS                       R11 R10 K56 ["Reference"]
      170 SETTABLEKS                       R10 R9 K11 ["content"]
      172 DUPTABLE                         R10 K48 [{["text"] = "Cancel", ["onActivated"], ["testId"] = "MeshGenCancel"}]
      173 GETTABLEKS                       R11 R0 K49 ["onClose"]
      175 SETTABLEKS                       R11 R10 K46 ["onActivated"]
      177 SETTABLEKS                       R10 R9 K13 ["secondaryAction"]
      179 DUPTABLE                         R10 K69 [{["text"] = "Generate", ["testId"] = "MeshGenGenerate", ["isDisabled"], ["onActivated"]}]
      180 GETTABLEKS                       R12 R1 K65 ["selectedReferenceIndex"]
      182 JUMPIFEQKNIL                     R12 ; [+2]
      184 LOADB                            R11 0 +1
      185 LOADB                            R11 1
      186 SETTABLEKS                       R11 R10 K52 ["isDisabled"]
      188 GETTABLEKS                       R11 R1 K70 ["generate"]
      190 SETTABLEKS                       R11 R10 K46 ["onActivated"]
      192 SETTABLEKS                       R10 R9 K14 ["primaryAction"]
      194 DUPTABLE                         R10 K73 [{["name"] = "Completion", ["hasCloseButton"] = True, ["hasBackButton"] = False, ["content"], ["leadingActions"], ["secondaryAction"]}]
      195 DUPTABLE                         R11 K74 [{"Completion"}]
      196 GETUPVAL                         R12 1
      197 GETUPVAL                         R13 0
      198 GETTABLEKS                       R13 R13 K18 ["createElement"]
      200 GETUPVAL                         R14 8
      201 DUPTABLE                         R15 K77 [{["prompt"], ["generation"], ["modelName"] = "Cube 3D"}]
      202 GETTABLEKS                       R16 R1 K29 ["prompt"]
      204 SETTABLEKS                       R16 R15 K29 ["prompt"]
      206 SETTABLEKS                       R2 R15 K1 ["generation"]
      208 CALL                             R13 2 -1
      209 CALL                             R12 -1 1
      210 SETTABLEKS                       R12 R11 K71 ["Completion"]
      212 SETTABLEKS                       R11 R10 K11 ["content"]
      214 DUPTABLE                         R11 K79 [{"Elapsed"}]
      215 JUMPIFNOT                        R2 ; [+19]
      216 GETUPVAL                         R13 6
      217 GETTABLEKS                       R13 R13 K80 ["isInProgress"]
      219 MOVE                             R14 R2
      220 CALL                             R13 1 1
      221 JUMPIFNOT                        R13 ; [+13]
      222 GETUPVAL                         R12 1
      223 GETUPVAL                         R13 0
      224 GETTABLEKS                       R13 R13 K18 ["createElement"]
      226 GETUPVAL                         R14 9
      227 DUPTABLE                         R15 K82 [{"startTime"}]
      228 GETTABLEKS                       R16 R2 K81 ["startTime"]
      230 SETTABLEKS                       R16 R15 K81 ["startTime"]
      232 CALL                             R13 2 -1
      233 CALL                             R12 -1 1
      234 JUMP                             ; [+1]
      235 LOADNIL                          R12
      236 SETTABLEKS                       R12 R11 K78 ["Elapsed"]
      238 SETTABLEKS                       R11 R10 K12 ["leadingActions"]
      240 DUPTABLE                         R11 K83 [{["text"] = "Cancel", ["testId"] = "MeshGenCancel", ["onActivated"]}]
      241 NEWCLOSURE                       R12 P2
      242 CAPTURE                          VAL R1
      243 CAPTURE                          VAL R0
      244 SETTABLEKS                       R12 R11 K46 ["onActivated"]
      246 SETTABLEKS                       R11 R10 K13 ["secondaryAction"]
      248 SETLIST                          R7 R8 3 [1]
      250 GETUPVAL                         R8 0
      251 GETTABLEKS                       R8 R8 K18 ["createElement"]
      253 GETUPVAL                         R9 10
      254 DUPTABLE                         R10 K89 [{["pages"], ["onClose"], ["closeTestId"] = "MeshGenClose", ["backTestId"] = "MeshGenBack", ["LayoutOrder"]}]
      255 SETTABLEKS                       R7 R10 K84 ["pages"]
      257 GETTABLEKS                       R11 R0 K49 ["onClose"]
      259 SETTABLEKS                       R11 R10 K49 ["onClose"]
      261 GETTABLEKS                       R11 R0 K26 ["LayoutOrder"]
      263 SETTABLEKS                       R11 R10 K26 ["LayoutOrder"]
      265 CALL                             R8 2 -1
      266 RETURN                           R8 -1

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
       91 DUPCLOSURE                       R13 K25 [PROTO_3]
       92 CAPTURE                          VAL R2
       93 CAPTURE                          VAL R3
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R12
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R9
      100 CAPTURE                          VAL R5
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R11
      103 RETURN                           R13 1
