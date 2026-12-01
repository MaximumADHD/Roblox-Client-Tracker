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
       46 GETIMPORT                        R1 K14 [error]
       48 LOADK                            R2 K15 ["Unsupported annotation kind"]
       49 CALL                             R1 1 0
       50 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToolChanged"]
        3 LOADK                            R1 K1 ["none"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOTEQKS                    R0 K0 ["select"] ; [+2]
        3 LOADB                            R2 0 +1
        4 LOADB                            R2 1
        5 CALL                             R1 1 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K1 ["onCancel"]
        9 CALL                             R1 0 0
       10 GETUPVAL                         R1 2
       11 GETTABLEKS                       R1 R1 K2 ["onToolChanged"]
       13 MOVE                             R2 R0
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useRef"]
        5 LOADNIL                          R3
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["useCallback"]
       10 NEWCLOSURE                       R4 P0
       11 CAPTURE                          VAL R1
       12 NEWTABLE                         R5 0 1
       14 GETTABLEKS                       R6 R1 K2 ["onToolChanged"]
       16 SETLIST                          R5 R6 1 [1]
       18 CALL                             R3 2 1
       19 GETUPVAL                         R4 2
       20 MOVE                             R5 R3
       21 GETTABLEKS                       R6 R0 K3 ["onSaveNote"]
       23 CALL                             R4 2 1
       24 GETUPVAL                         R5 3
       25 GETTABLEKS                       R6 R0 K4 ["plugin"]
       27 GETTABLEKS                       R7 R1 K5 ["activeTool"]
       29 GETTABLEKS                       R8 R4 K6 ["onCaptureChanged"]
       31 CALL                             R5 3 0
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R6 R0 K4 ["plugin"]
       35 GETTABLEKS                       R7 R1 K5 ["activeTool"]
       37 GETTABLEKS                       R9 R4 K7 ["draft"]
       39 JUMPIFNOTEQKNIL                  R9 ; [+2]
       41 LOADB                            R8 0 +1
       42 LOADB                            R8 1
       43 GETTABLEKS                       R9 R4 K6 ["onCaptureChanged"]
       45 GETTABLEKS                       R10 R4 K8 ["onCancel"]
       47 CALL                             R5 5 1
       48 GETUPVAL                         R6 1
       49 GETTABLEKS                       R6 R6 K1 ["useCallback"]
       51 NEWCLOSURE                       R7 P1
       52 CAPTURE                          VAL R5
       53 CAPTURE                          VAL R4
       54 CAPTURE                          VAL R1
       55 NEWTABLE                         R8 0 3
       57 MOVE                             R9 R5
       58 GETTABLEKS                       R10 R4 K8 ["onCancel"]
       60 GETTABLEKS                       R11 R1 K2 ["onToolChanged"]
       62 SETLIST                          R8 R9 3 [1]
       64 CALL                             R6 2 1
       65 GETUPVAL                         R7 5
       66 GETUPVAL                         R8 1
       67 GETTABLEKS                       R8 R8 K9 ["Fragment"]
       69 LOADNIL                          R9
       70 DUPTABLE                         R10 K13 [{"SurfaceRing", "Toolbar", "Composer"}]
       71 GETTABLEKS                       R12 R1 K5 ["activeTool"]
       73 JUMPIFNOTEQKS                    R12 K14 ["comment"] ; [+41]
       75 GETUPVAL                         R11 5
       76 GETUPVAL                         R12 6
       77 DUPTABLE                         R13 K18 [{"plugin", "toolbarRef", "hasDraft", "hit"}]
       78 GETTABLEKS                       R14 R0 K4 ["plugin"]
       80 SETTABLEKS                       R14 R13 K4 ["plugin"]
       82 SETTABLEKS                       R2 R13 K15 ["toolbarRef"]
       84 GETTABLEKS                       R15 R4 K7 ["draft"]
       86 JUMPIFNOTEQKNIL                  R15 ; [+2]
       88 LOADB                            R14 0 +1
       89 LOADB                            R14 1
       90 SETTABLEKS                       R14 R13 K16 ["hasDraft"]
       92 GETTABLEKS                       R15 R4 K7 ["draft"]
       94 JUMPIFNOT                        R15 ; [+15]
       95 GETTABLEKS                       R15 R4 K7 ["draft"]
       97 GETTABLEKS                       R15 R15 K19 ["context"]
       99 GETTABLEKS                       R15 R15 K20 ["kind"]
      101 JUMPIFNOTEQKS                    R15 K14 ["comment"] ; [+8]
      103 GETTABLEKS                       R14 R4 K7 ["draft"]
      105 GETTABLEKS                       R14 R14 K19 ["context"]
      107 GETTABLEKS                       R14 R14 K17 ["hit"]
      109 JUMP                             ; [+1]
      110 LOADNIL                          R14
      111 SETTABLEKS                       R14 R13 K17 ["hit"]
      113 CALL                             R11 2 1
      114 JUMP                             ; [+1]
      115 LOADNIL                          R11
      116 SETTABLEKS                       R11 R10 K10 ["SurfaceRing"]
      118 GETUPVAL                         R11 5
      119 GETUPVAL                         R12 7
      120 DUPTABLE                         R13 K21 [{"toolbarRef", "activeTool", "onToolChanged"}]
      121 SETTABLEKS                       R2 R13 K15 ["toolbarRef"]
      123 GETTABLEKS                       R14 R1 K5 ["activeTool"]
      125 SETTABLEKS                       R14 R13 K5 ["activeTool"]
      127 SETTABLEKS                       R6 R13 K2 ["onToolChanged"]
      129 CALL                             R11 2 1
      130 SETTABLEKS                       R11 R10 K11 ["Toolbar"]
      132 GETTABLEKS                       R12 R4 K7 ["draft"]
      134 JUMPIFNOT                        R12 ; [+45]
      135 GETUPVAL                         R11 5
      136 GETUPVAL                         R12 8
      137 DUPTABLE                         R13 K31 [{["anchor"], ["toolbarRef"], ["text"], ["contextLabel"], ["onTextChanged"], ["onSave"], ["onCancel"], ["canSave"], ["saveError"], ["testId"] = "AnnotationsDraftMarker"}]
      138 GETTABLEKS                       R14 R4 K7 ["draft"]
      140 GETTABLEKS                       R14 R14 K22 ["anchor"]
      142 SETTABLEKS                       R14 R13 K22 ["anchor"]
      144 SETTABLEKS                       R2 R13 K15 ["toolbarRef"]
      146 GETTABLEKS                       R14 R4 K7 ["draft"]
      148 GETTABLEKS                       R14 R14 K23 ["text"]
      150 SETTABLEKS                       R14 R13 K23 ["text"]
      152 GETUPVAL                         R14 9
      153 GETTABLEKS                       R15 R4 K7 ["draft"]
      155 CALL                             R14 1 1
      156 SETTABLEKS                       R14 R13 K24 ["contextLabel"]
      158 GETTABLEKS                       R14 R4 K25 ["onTextChanged"]
      160 SETTABLEKS                       R14 R13 K25 ["onTextChanged"]
      162 GETTABLEKS                       R14 R4 K26 ["onSave"]
      164 SETTABLEKS                       R14 R13 K26 ["onSave"]
      166 GETTABLEKS                       R14 R4 K8 ["onCancel"]
      168 SETTABLEKS                       R14 R13 K8 ["onCancel"]
      170 GETTABLEKS                       R14 R4 K27 ["canSave"]
      172 SETTABLEKS                       R14 R13 K27 ["canSave"]
      174 GETTABLEKS                       R14 R4 K28 ["saveError"]
      176 SETTABLEKS                       R14 R13 K28 ["saveError"]
      178 CALL                             R11 2 1
      179 JUMP                             ; [+1]
      180 LOADNIL                          R11
      181 SETTABLEKS                       R11 R10 K12 ["Composer"]
      183 CALL                             R7 3 -1
      184 RETURN                           R7 -1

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
       89 GETTABLEKS                       R11 R1 K22 ["createElement"]
       91 DUPCLOSURE                       R12 K23 [PROTO_0]
       92 DUPCLOSURE                       R13 K24 [PROTO_3]
       93 CAPTURE                          VAL R6
       94 CAPTURE                          VAL R1
       95 CAPTURE                          VAL R10
       96 CAPTURE                          VAL R9
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R11
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R2
      101 CAPTURE                          VAL R3
      102 CAPTURE                          VAL R12
      103 RETURN                           R13 1
