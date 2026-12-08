PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["context"]
        2 GETTABLEKS                       R1 R1 K1 ["kind"]
        4 JUMPIFNOTEQKS                    R1 K2 ["comment"] ; [+19]
        6 GETTABLEKS                       R2 R0 K0 ["context"]
        8 GETTABLEKS                       R2 R2 K3 ["hit"]
       10 JUMPIFNOT                        R2 ; [+11]
       11 LOADK                            R1 K4 ["Comment on %*"]
       12 GETTABLEKS                       R3 R0 K0 ["context"]
       14 GETTABLEKS                       R3 R3 K3 ["hit"]
       16 GETTABLEKS                       R3 R3 K5 ["name"]
       18 NAMECALL                         R1 R1 K6 ["format"]
       20 CALL                             R1 2 1
       21 RETURN                           R1 1
       22 LOADK                            R1 K7 ["Comment in empty space"]
       23 RETURN                           R1 1
       24 GETTABLEKS                       R1 R0 K0 ["context"]
       26 GETTABLEKS                       R1 R1 K1 ["kind"]
       28 JUMPIFNOTEQKS                    R1 K8 ["selection"] ; [+17]
       30 GETTABLEKS                       R2 R0 K0 ["context"]
       32 GETTABLEKS                       R2 R2 K9 ["objects"]
       34 LENGTH                           R1 R2
       35 LOADK                            R2 K10 ["%* %* selected"]
       36 MOVE                             R4 R1
       37 JUMPIFNOTEQKN                    R1 K11 [1] ; [+3]
       39 LOADK                            R5 K12 ["object"]
       40 JUMP                             ; [+1]
       41 LOADK                            R5 K9 ["objects"]
       42 NAMECALL                         R2 R2 K6 ["format"]
       44 CALL                             R2 3 1
       45 RETURN                           R2 1
       46 GETTABLEKS                       R1 R0 K0 ["context"]
       48 GETTABLEKS                       R1 R1 K1 ["kind"]
       50 JUMPIFNOTEQKS                    R1 K13 ["pen"] ; [+17]
       52 GETTABLEKS                       R2 R0 K0 ["context"]
       54 GETTABLEKS                       R2 R2 K14 ["strokes"]
       56 LENGTH                           R1 R2
       57 LOADK                            R2 K15 ["%* drawing %*"]
       58 MOVE                             R4 R1
       59 JUMPIFNOTEQKN                    R1 K11 [1] ; [+3]
       61 LOADK                            R5 K16 ["stroke"]
       62 JUMP                             ; [+1]
       63 LOADK                            R5 K14 ["strokes"]
       64 NAMECALL                         R2 R2 K6 ["format"]
       66 CALL                             R2 3 1
       67 RETURN                           R2 1
       68 GETIMPORT                        R1 K18 [error]
       70 LOADK                            R2 K19 ["Unsupported annotation kind"]
       71 CALL                             R1 1 0
       72 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToolChanged"]
        3 LOADK                            R1 K1 ["none"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R1 1
        1 JUMPIFEQKS                       R0 K0 ["none"] ; [+8]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["activeTool"]
        6 JUMPIFEQ                         R0 R2 ; [+2]
        8 LOADB                            R1 0 +1
        9 LOADB                            R1 1
       10 GETUPVAL                         R2 1
       11 MOVE                             R3 R1
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K2 ["stopCapture"]
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 GETUPVAL                         R2 3
       19 GETTABLEKS                       R2 R2 K3 ["onCancel"]
       21 CALL                             R2 0 0
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K4 ["onToolChanged"]
       25 MOVE                             R3 R0
       26 CALL                             R2 1 0
       27 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["activeTool"]
        3 JUMPIFNOTEQKS                    R1 K1 ["draw"] ; [+6]
        5 GETUPVAL                         R1 1
        6 GETTABLEKS                       R1 R1 K2 ["validate"]
        8 CALL                             R1 0 1
        9 JUMPIFNOT                        R1 ; [+5]
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K3 ["onSave"]
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETTABLEKS                       R2 R0 K0 ["acquirePointer"]
        4 JUMPIF                           R2 ; [+3]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["acquire"]
        8 GETUPVAL                         R3 2
        9 GETTABLEKS                       R3 R3 K2 ["useRef"]
       11 LOADNIL                          R4
       12 CALL                             R3 1 1
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K2 ["useRef"]
       16 LOADNIL                          R5
       17 CALL                             R4 1 1
       18 GETUPVAL                         R5 2
       19 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       21 NEWCLOSURE                       R6 P0
       22 CAPTURE                          VAL R1
       23 NEWTABLE                         R7 0 1
       25 GETTABLEKS                       R8 R1 K4 ["onToolChanged"]
       27 SETLIST                          R7 R8 1 [1]
       29 CALL                             R5 2 1
       30 GETUPVAL                         R6 3
       31 MOVE                             R7 R5
       32 GETTABLEKS                       R8 R0 K5 ["onSaveNote"]
       34 CALL                             R6 2 1
       35 GETUPVAL                         R7 4
       36 GETTABLEKS                       R8 R0 K6 ["plugin"]
       38 GETTABLEKS                       R9 R1 K7 ["activeTool"]
       40 GETTABLEKS                       R10 R6 K8 ["onCaptureChanged"]
       42 CALL                             R7 3 0
       43 GETUPVAL                         R7 5
       44 MOVE                             R8 R2
       45 GETTABLEKS                       R9 R0 K6 ["plugin"]
       47 GETTABLEKS                       R10 R1 K7 ["activeTool"]
       49 GETTABLEKS                       R12 R6 K9 ["draft"]
       51 JUMPIFNOTEQKNIL                  R12 ; [+2]
       53 LOADB                            R11 0 +1
       54 LOADB                            R11 1
       55 MOVE                             R12 R3
       56 GETTABLEKS                       R13 R6 K8 ["onCaptureChanged"]
       58 GETTABLEKS                       R14 R6 K10 ["onCancel"]
       60 CALL                             R7 7 2
       61 GETUPVAL                         R9 6
       62 MOVE                             R10 R2
       63 GETTABLEKS                       R11 R0 K6 ["plugin"]
       65 GETTABLEKS                       R12 R1 K7 ["activeTool"]
       67 GETTABLEKS                       R13 R6 K11 ["isSaving"]
       69 MOVE                             R14 R3
       70 MOVE                             R15 R4
       71 GETTABLEKS                       R16 R6 K8 ["onCaptureChanged"]
       73 GETTABLEKS                       R17 R6 K10 ["onCancel"]
       75 CALL                             R9 8 1
       76 GETUPVAL                         R10 2
       77 GETTABLEKS                       R10 R10 K3 ["useCallback"]
       79 NEWCLOSURE                       R11 P1
       80 CAPTURE                          VAL R1
       81 CAPTURE                          VAL R7
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R6
       84 NEWTABLE                         R12 0 5
       86 GETTABLEKS                       R13 R1 K7 ["activeTool"]
       88 MOVE                             R14 R7
       89 GETTABLEKS                       R15 R9 K12 ["stopCapture"]
       91 GETTABLEKS                       R16 R6 K10 ["onCancel"]
       93 GETTABLEKS                       R17 R1 K4 ["onToolChanged"]
       95 SETLIST                          R12 R13 5 [1]
       97 CALL                             R10 2 1
       98 GETUPVAL                         R11 2
       99 GETTABLEKS                       R11 R11 K3 ["useCallback"]
      101 NEWCLOSURE                       R12 P2
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R9
      104 CAPTURE                          VAL R6
      105 NEWTABLE                         R13 0 3
      107 GETTABLEKS                       R14 R1 K7 ["activeTool"]
      109 GETTABLEKS                       R15 R9 K13 ["validate"]
      111 GETTABLEKS                       R16 R6 K14 ["onSave"]
      113 SETLIST                          R13 R14 3 [1]
      115 CALL                             R11 2 1
      116 GETUPVAL                         R12 7
      117 GETUPVAL                         R13 2
      118 GETTABLEKS                       R13 R13 K15 ["Fragment"]
      120 LOADNIL                          R14
      121 DUPTABLE                         R15 K20 [{"Ink", "SurfaceRing", "Toolbar", "Composer"}]
      122 GETTABLEKS                       R17 R1 K7 ["activeTool"]
      124 JUMPIFNOTEQKS                    R17 K21 ["draw"] ; [+14]
      126 GETUPVAL                         R16 7
      127 GETUPVAL                         R17 8
      128 DUPTABLE                         R18 K24 [{"session", "onReady"}]
      129 GETTABLEKS                       R19 R9 K22 ["session"]
      131 SETTABLEKS                       R19 R18 K22 ["session"]
      133 GETTABLEKS                       R19 R9 K25 ["onRendererReady"]
      135 SETTABLEKS                       R19 R18 K23 ["onReady"]
      137 CALL                             R16 2 1
      138 JUMP                             ; [+1]
      139 LOADNIL                          R16
      140 SETTABLEKS                       R16 R15 K16 ["Ink"]
      142 GETTABLEKS                       R17 R1 K7 ["activeTool"]
      144 JUMPIFNOTEQKS                    R17 K26 ["comment"] ; [+39]
      146 GETUPVAL                         R16 7
      147 GETUPVAL                         R17 9
      148 DUPTABLE                         R18 K31 [{"pointerRef", "toolbarRef", "hasDraft", "hit"}]
      149 SETTABLEKS                       R8 R18 K27 ["pointerRef"]
      151 SETTABLEKS                       R3 R18 K28 ["toolbarRef"]
      153 GETTABLEKS                       R20 R6 K9 ["draft"]
      155 JUMPIFNOTEQKNIL                  R20 ; [+2]
      157 LOADB                            R19 0 +1
      158 LOADB                            R19 1
      159 SETTABLEKS                       R19 R18 K29 ["hasDraft"]
      161 GETTABLEKS                       R20 R6 K9 ["draft"]
      163 JUMPIFNOT                        R20 ; [+15]
      164 GETTABLEKS                       R20 R6 K9 ["draft"]
      166 GETTABLEKS                       R20 R20 K32 ["context"]
      168 GETTABLEKS                       R20 R20 K33 ["kind"]
      170 JUMPIFNOTEQKS                    R20 K26 ["comment"] ; [+8]
      172 GETTABLEKS                       R19 R6 K9 ["draft"]
      174 GETTABLEKS                       R19 R19 K32 ["context"]
      176 GETTABLEKS                       R19 R19 K30 ["hit"]
      178 JUMP                             ; [+1]
      179 LOADNIL                          R19
      180 SETTABLEKS                       R19 R18 K30 ["hit"]
      182 CALL                             R16 2 1
      183 JUMP                             ; [+1]
      184 LOADNIL                          R16
      185 SETTABLEKS                       R16 R15 K17 ["SurfaceRing"]
      187 GETUPVAL                         R16 7
      188 GETUPVAL                         R17 10
      189 DUPTABLE                         R18 K36 [{"isVisible", "toolbarRef", "activeTool", "onToolChanged", "availableTools"}]
      190 GETTABLEKS                       R20 R6 K11 ["isSaving"]
      192 NOT                              R19 R20
      193 SETTABLEKS                       R19 R18 K34 ["isVisible"]
      195 SETTABLEKS                       R3 R18 K28 ["toolbarRef"]
      197 GETTABLEKS                       R19 R1 K7 ["activeTool"]
      199 SETTABLEKS                       R19 R18 K7 ["activeTool"]
      201 SETTABLEKS                       R10 R18 K4 ["onToolChanged"]
      203 GETTABLEKS                       R19 R0 K35 ["availableTools"]
      205 SETTABLEKS                       R19 R18 K35 ["availableTools"]
      207 CALL                             R16 2 1
      208 SETTABLEKS                       R16 R15 K18 ["Toolbar"]
      210 GETTABLEKS                       R17 R6 K9 ["draft"]
      212 JUMPIFNOT                        R17 ; [+56]
      213 GETTABLEKS                       R17 R1 K7 ["activeTool"]
      215 JUMPIFNOTEQKS                    R17 K21 ["draw"] ; [+4]
      217 GETTABLEKS                       R17 R9 K37 ["isDrawing"]
      219 JUMPIF                           R17 ; [+49]
      220 GETUPVAL                         R16 7
      221 GETUPVAL                         R17 11
      222 DUPTABLE                         R18 K48 [{["anchor"], ["toolbarRef"], ["composerRef"], ["text"], ["contextLabel"], ["onTextChanged"], ["onSave"], ["onCancel"], ["canSave"], ["hideComposer"], ["saveError"], ["testId"] = "AnnotationsDraftMarker"}]
      223 GETTABLEKS                       R19 R6 K9 ["draft"]
      225 GETTABLEKS                       R19 R19 K38 ["anchor"]
      227 SETTABLEKS                       R19 R18 K38 ["anchor"]
      229 SETTABLEKS                       R3 R18 K28 ["toolbarRef"]
      231 SETTABLEKS                       R4 R18 K39 ["composerRef"]
      233 GETTABLEKS                       R19 R6 K9 ["draft"]
      235 GETTABLEKS                       R19 R19 K40 ["text"]
      237 SETTABLEKS                       R19 R18 K40 ["text"]
      239 GETUPVAL                         R19 12
      240 GETTABLEKS                       R20 R6 K9 ["draft"]
      242 CALL                             R19 1 1
      243 SETTABLEKS                       R19 R18 K41 ["contextLabel"]
      245 GETTABLEKS                       R19 R6 K42 ["onTextChanged"]
      247 SETTABLEKS                       R19 R18 K42 ["onTextChanged"]
      249 SETTABLEKS                       R11 R18 K14 ["onSave"]
      251 GETTABLEKS                       R19 R6 K10 ["onCancel"]
      253 SETTABLEKS                       R19 R18 K10 ["onCancel"]
      255 GETTABLEKS                       R19 R6 K43 ["canSave"]
      257 SETTABLEKS                       R19 R18 K43 ["canSave"]
      259 GETTABLEKS                       R19 R6 K11 ["isSaving"]
      261 SETTABLEKS                       R19 R18 K44 ["hideComposer"]
      263 GETTABLEKS                       R19 R6 K45 ["saveError"]
      265 SETTABLEKS                       R19 R18 K45 ["saveError"]
      267 CALL                             R16 2 1
      268 JUMP                             ; [+1]
      269 LOADNIL                          R16
      270 SETTABLEKS                       R16 R15 K19 ["Composer"]
      272 CALL                             R12 3 -1
      273 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Tools"]
       18 GETTABLEKS                       R3 R3 K9 ["UI"]
       20 GETTABLEKS                       R3 R3 K10 ["Toolbar"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Viewport"]
       27 GETTABLEKS                       R4 R4 K9 ["UI"]
       29 GETTABLEKS                       R4 R4 K12 ["WorldNote"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K13 ["Notes"]
       36 GETTABLEKS                       R5 R5 K14 ["Types"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Tools"]
       43 GETTABLEKS                       R6 R6 K14 ["Types"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K8 ["Tools"]
       50 GETTABLEKS                       R7 R7 K15 ["useActiveTool"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K8 ["Tools"]
       57 GETTABLEKS                       R8 R8 K16 ["Comment"]
       59 GETTABLEKS                       R8 R8 K17 ["useCommentCapture"]
       61 CALL                             R7 1 1
       62 GETIMPORT                        R8 K5 [require]
       64 GETTABLEKS                       R9 R0 K8 ["Tools"]
       66 GETTABLEKS                       R9 R9 K16 ["Comment"]
       68 GETTABLEKS                       R9 R9 K9 ["UI"]
       70 GETTABLEKS                       R9 R9 K18 ["CommentSurfaceRing"]
       72 CALL                             R8 1 1
       73 GETIMPORT                        R9 K5 [require]
       75 GETTABLEKS                       R10 R0 K8 ["Tools"]
       77 GETTABLEKS                       R10 R10 K19 ["Selection"]
       79 GETTABLEKS                       R10 R10 K20 ["useSelectionCapture"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K13 ["Notes"]
       86 GETTABLEKS                       R11 R11 K21 ["useNoteSession"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K8 ["Tools"]
       93 GETTABLEKS                       R12 R12 K22 ["Draw"]
       95 GETTABLEKS                       R12 R12 K23 ["useDrawCapture"]
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K5 [require]
      100 GETTABLEKS                       R13 R0 K8 ["Tools"]
      102 GETTABLEKS                       R13 R13 K22 ["Draw"]
      104 GETTABLEKS                       R13 R13 K9 ["UI"]
      106 GETTABLEKS                       R13 R13 K24 ["DrawingCanvas"]
      108 CALL                             R12 1 1
      109 GETIMPORT                        R13 K5 [require]
      111 GETTABLEKS                       R14 R0 K25 ["Adapters"]
      113 GETTABLEKS                       R14 R14 K26 ["Pointer"]
      115 GETTABLEKS                       R14 R14 K27 ["Studio"]
      117 CALL                             R13 1 1
      118 GETTABLEKS                       R14 R1 K28 ["createElement"]
      120 DUPCLOSURE                       R15 K29 [PROTO_0]
      121 DUPCLOSURE                       R16 K30 [PROTO_4]
      122 CAPTURE                          VAL R6
      123 CAPTURE                          VAL R13
      124 CAPTURE                          VAL R1
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R9
      127 CAPTURE                          VAL R7
      128 CAPTURE                          VAL R11
      129 CAPTURE                          VAL R14
      130 CAPTURE                          VAL R12
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R2
      133 CAPTURE                          VAL R3
      134 CAPTURE                          VAL R15
      135 RETURN                           R16 1
